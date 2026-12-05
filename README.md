# MariaDB Honeypot

A simple TCP honeypot written in Python that pretends to be a MariaDB server (`13.0.2-MariaDB`). It runs attacker SQL queries inside a temporary transaction (rolling back all changes on disconnect) and logs every connection and command to a `.jsonl` file.

## Current Features
- **MariaDB Look & Feel:** Mimics the real MariaDB welcome banner, command prompt (`MariaDB [(none)]>`), and ASCII table formatting.
- **Safe Query Execution:** Runs `SELECT`, `SHOW`, `USE`, `INSERT`, `UPDATE`, and `DELETE` queries inside a transaction and automatically triggers a `ROLLBACK` when the client disconnects, so no real data gets changed.
- **Fake Destructive Queries:** Pretends that commands like `DROP`, `TRUNCATE`, `ALTER`, and `CREATE` worked (`Query OK`) without actually touching the database structure.
- **Event Logging:** Saves timestamps, IP addresses, ports, and all typed SQL queries into `log_events.jsonl`.

## To-Do
- [ ] **Multiple Connections:** Use `threading` or `asyncio` so the server can handle several clients at the same time instead of one by one.
  [✔] **Better Isolation & Security:** Run the honeypot and database inside Docker containers, and switch from the `root` user to a restricted database account with limited permissions.
- [ ] **Config via `.env`:** Move the database password and host settings out of the main script into a `.env` file.
- [ ] **Real Query Timer:** Measure the actual query execution time using `time.perf_counter()` instead of always showing `(0.01 sec)`.
  [✔] **Fake Decoy Database:** Create a realistic-looking database to keep attackers interested longer and log more queries.
- [ ] **Fake Login Screen:** Simulate MariaDB authentication to capture usernames and passwords from brute-force attacks.
- [ ] **Client Timeouts:** Add a `settimeout` on client sockets (`conn`) so idle connections automatically drop instead of hanging the server.
