import socket
import datetime
import json
import os
import pymysql


#mariadb
DB_CONFIG = {
    'host': 'db',
    'port': 3306,
    'user': 'honeypot_user',
    'password': 'new_docker_password',  #password
    #'database': 'my data',
    'cursorclass': pymysql.cursors.DictCursor,
    'autocommit': False
}
def connect_to_database():
    try:
        connection = pymysql.connect(**DB_CONFIG)
        return connection
    except pymysql.MySQLError as e:
        print(f"Error connecting to database: {e}")
        return None


db_conn = None




def draw(headers,rows):
    column_widths = []
    lines =[]
    for i,column in enumerate(headers):
        max_width = len(column)
        for row in rows:
            max_width = max(max_width, len(str(row[column])))
        column_widths.append(max_width)
        
    separator = '+' + '+'.join(['-' * (width + 2) for width in column_widths]) + '+' 
    header_line = '|' + '|'.join([" " + headers[i].strip() + ' '*(column_widths[i] - len(headers[i].strip())+1) for i in range(len(headers))]) + '|'
    lines = [separator, header_line, separator]


    for row in rows:
        row_line = "|" + "|".join([" " + str(row[headers[i]]).strip() + ' '*(column_widths[i] - len(str(row[headers[i]]).strip())+1) for i in range(len(headers))]) + "|"
        lines.append(row_line)
    lines.append(separator)
    lines.append(f"{len(rows)} rows in set ")
    return "\r\n".join(lines)+ "\r\n"


def intruder_command_sql(command,current_db):
    text = command.strip().rstrip(';')
    low_text = text.lower()
    if not command.strip():
        return '\r\n', current_db
    if command.strip().lower() not in ('quit','exit','\\q') and not command.strip().endswith(';'):
        return "ERROR 1064 (42000): You have an error in your SQL syntax; missing ';' at the end\r\n", current_db
    if not db_conn:
        return "ERROR 2002 (HY000): Can't connect to MySQL server\r\n" , current_db
    
    #select & show
    if low_text.startswith(("show","select")):
        try:
            with db_conn.cursor() as cursor: 
                cursor.execute(text)
                rows = cursor.fetchall()
                if not rows:
                    return "Empty set (0.00 sec)\r\n", current_db
                
                headers = [desc[0] for desc in cursor.description]
                return draw(headers,rows), current_db
        
        except pymysql.MySQLError as e:
            return f"ERROR {e.args[0]}: {e.args[1]}\r\n", current_db

    #use, changing database
    if low_text.startswith('use '):
        database_name = text[4:].strip().strip('`"\'')
        database_name2 = text[4:].strip()
        if (database_name2[0] in ('\'', '\"', '`') or database_name2[-1] in ('\'', '\"', '`'))  and database_name2[-1] != database_name2[0]:
            return "\'> ", current_db
            
        if database_name2[0] not in ('\'', '\"', '`'):
            database_name = database_name2.split()[0]
    
        try:
            with db_conn.cursor() as cursor:
                db_conn.select_db(database_name)
                return "Database changed\r\n", database_name
        except pymysql.MySQLError as e:
                return f"ERROR {e.args[0]}: {e.args[1]}\r\n", current_db
            
    #data altering
    if low_text.startswith(("update", "delete", "replace",'insert')):
        try:
            with db_conn.cursor() as cursor:
                cursor.execute(text)
                rc = cursor.rowcount
                word = "row" if rc == 1 else "rows"
                return f"Query OK, {rc} {word} affected (0.01 sec)\r\n", current_db
        except pymysql.MySQLError as e:
            return f"ERROR {e.args[0]}: {e.args[1]}\r\n", current_db
        

    if low_text.startswith(("truncate", "drop", "alter","create")):
            return "Query OK, 0 rows affected (0.01 sec)\r\n", current_db
    return "ERROR 1064 (42000): You have an error in your SQL syntax\r\n", current_db
            
#Basic net settings
HOST = '0.0.0.0'  
PORT = 9999
server = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
server.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
server.bind((HOST, PORT))
LOG_FILE = '/app/logs/log_events.jsonl'
os.makedirs(os.path.dirname(LOG_FILE), exist_ok=True)

'''
#Clean
if os.path.exists(LOG_FILE) and os.path.getsize(LOG_FILE) > 0:
    with open(LOG_FILE, "w", encoding="utf-8"):
        pass
'''

def log_event(event_type: 'str', ip: 'str', port: 'int', data: 'str'):
    event = {
        'timestamp': datetime.datetime.now().isoformat(),
        'type': event_type,
        'ip': ip,
        'port': port,
        'data': data
    }
    with open (LOG_FILE, 'a') as f:
        f.write(json.dumps(event) + '\n') 

def handle_client(conn, addr):
    global db_conn
    db_conn = connect_to_database()
    current_db = '(none)'
    if db_conn:
        db_conn.ping()
        db_conn.begin()
    ip, port = addr
    event_type = 'connection'
    log_event(event_type, ip, port, 'Client connected')
    WELCOME_BANNER = (
    "Welcome to the MariaDB monitor.  Commands end with ; or \\g.\r\n"
    "Your MariaDB connection id is 45\r\n"
    "Server version: 13.0.2-MariaDB MariaDB Server\r\n\r\n"
    "Copyright (c) 2000, 2018, Oracle, MariaDB Corporation Ab and others.\r\n\r\n"
    "Type 'help;' or '\\h' for help. Type '\\c' to clear the current input statement.\r\n\r\n")

    try:
        conn.sendall((WELCOME_BANNER + f"MariaDB [{current_db}]>").encode())
        while True:
            data = conn.recv(1024)
            if not data:
                break
            log_event('message', ip, port, data.decode(errors='ignore'))
            
            if data.decode(errors='ignore').strip().rstrip(';').lower() in ('exit', 'quit', '\\q'):
                conn.sendall(("Bye\r\n").encode())
                break
            
            answer,current_db = intruder_command_sql(data.decode(errors='ignore'),current_db)

            if answer:
                conn.sendall((answer + f"\r\nMariaDB [{current_db}]> ").encode())
    except ConnectionResetError:
        log_event('disconnect', ip, port, 'Client forcibly closed connection')
    finally:
        if db_conn:
            db_conn.rollback()
            db_conn.close()
        log_event('disconnect', ip, port, 'Client disconnected')
        conn.close()
        print(f"Connection from {ip}:{port} closed.")
        


server.listen(1)
server.settimeout(1.0)  # time limit
print("Server is running and waiting for connections...")
try:
    while True:
        try: 
            conn, addr = server.accept()
            print(f"Connected to {addr[0]}:{addr[1]}")
            handle_client(conn, addr)
        except socket.timeout:
            continue 
except KeyboardInterrupt:
        print("Shutting down server...")
finally:
        server.close()
        print("Server closed.")
    
    