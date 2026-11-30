# BizStock — Inventory and Sales Management System

BizStock is a web-based system for small and medium-sized shops, stores and wholesalers. It records every item that comes in, goes out or moves between locations, and links that stock to purchase orders, sales, invoices, payments, VAT and profit. Everyone uses it in a web browser; the data stays on the computer that runs it.

**Built with:** Node.js · Express · SQLite (better-sqlite3) · HTML, CSS and JavaScript (no framework)

---

## Contents

1. [What you need](#1-what-you-need)
2. [Run it in VS Code (recommended)](#2-run-it-in-vs-code-recommended)
3. [Other ways to start it](#3-other-ways-to-start-it)
4. [First login and first-time setup](#4-first-login-and-first-time-setup)
5. [Can I use XAMPP?](#5-can-i-use-xampp)
6. [Using it from other phones and computers](#6-using-it-from-other-phones-and-computers)
7. [Everyday use: starting, stopping and where the data is](#7-everyday-use-starting-stopping-and-where-the-data-is)
8. [User roles](#8-user-roles)
9. [Features](#9-features)
10. [Backups, restoring and moving to another PC](#10-backups-restoring-and-moving-to-another-pc)
11. [Settings you can change](#11-settings-you-can-change)
12. [Troubleshooting](#12-troubleshooting)
13. [Project structure](#13-project-structure)
14. [Importing products from a spreadsheet](#14-importing-products-from-a-spreadsheet)
15. [Technical notes](#15-technical-notes)

---

## 1. What you need

| Item | Needed? | Notes |
|---|---|---|
| **Node.js 20 LTS or newer** | **Yes** | Free from https://nodejs.org — download the **LTS** version and install with the default options. This is what runs the system. |
| **Visual Studio Code** | Recommended | Free from https://code.visualstudio.com. Lets you open the project and start it with one key (F5). Not needed if you use `start.bat`. |
| **A web browser** | Yes | Chrome, Edge or Firefox. |
| **Internet** | First run only | The first start downloads the libraries (about 20 MB). After that the system works offline (internet is only used for email alerts). |
| **Computer** | Any ordinary laptop or desktop | Windows 10/11, macOS or Linux; about 4 GB RAM and 300 MB free disk space. |
| XAMPP, MySQL, phpMyAdmin | **No** | Not used — see [section 5](#5-can-i-use-xampp). The database is built in. |

To check that Node.js is installed, open Command Prompt and type `node --version`. It should show `v20.x.x` or higher.

---

## 2. Run it in VS Code (recommended)

1. **Extract** the zip you received (right-click → *Extract All…*), for example to the Desktop. Do not run it from inside the zip.
2. Open **VS Code** → **File → Open Folder…** → select the project folder (the folder that contains `package.json` and `server.js`) → **Select Folder**.
3. If VS Code asks *"Do you trust the authors of the files in this folder?"*, click **Yes, I trust the authors**.
4. Press **F5** (or **Run → Start Debugging**).
   - The first time, VS Code runs `npm install` to download the libraries. Wait for it to finish.
   - When the terminal shows `BizStock running at http://localhost:3000`, the browser opens the login page automatically.
   - If the browser does not open, go to **http://localhost:3000** yourself.
5. Log in with **admin / admin123** (see [section 4](#4-first-login-and-first-time-setup)).

**To stop the system:** press **Shift+F5** or click the red square ■ at the top of VS Code.
**To start it again later:** open the same folder in VS Code and press **F5**.

> If you installed Node.js while VS Code was open, close VS Code and open it again so it can find Node.js.

---

## 3. Other ways to start it

**Windows, without VS Code** — double-click **`start.bat`** in the project folder. It checks Node.js, installs the libraries if needed, starts the system and opens the browser. Keep the black window open while you use the system; close it to stop.

**From a terminal** (VS Code: **Terminal → New Terminal**, or Command Prompt in the project folder):

```bash
npm install
npm start
```

Then open http://localhost:3000. Press **Ctrl+C** in the terminal to stop. (`npm install` is only needed the first time.)

**macOS / Linux** — open a terminal in the project folder and run the same two commands.

---

## 4. First login and first-time setup

On the very first start the system creates its database (`inventory.db`), a default location called **Main Store**, a few sample products and movements, and the main admin account:

| Username | Password |
|---|---|
| `admin` | `admin123` |

Then, as the admin:

1. **Change the password** — bottom-left of the screen → **Change password**.
2. **Admin → Settings** — company name, currency (e.g. KES), address, phone, email and KRA PIN.
3. **Admin → Invoices & tax** — VAT rate (e.g. 16%), whether prices include VAT, invoice prefix and footer.
4. **Admin → Locations** — add your other shops, stores or branches.
5. **Admin → Users** — create an account for each staff member. There is no public sign-up page; the admin creates every account, and the new user can log in straight away.
6. **Products** — delete or edit the sample products, then add your own (or import them, see [section 14](#14-importing-products-from-a-spreadsheet)) and record your opening stock.

---

## 5. Can I use XAMPP?

**No — BizStock does not run in XAMPP, and you do not need XAMPP for it.**

XAMPP is for **PHP** websites that use a **MySQL** database: you put the files in `C:\xampp\htdocs`, start Apache and MySQL, and import a database in phpMyAdmin. BizStock is built differently:

| | A XAMPP (PHP) project | BizStock |
|---|---|---|
| Program that runs it | Apache + PHP (from XAMPP) | **Node.js** |
| Database | MySQL — must be started in XAMPP and imported with phpMyAdmin | **SQLite** — a single file, `inventory.db`, created automatically |
| Where the files go | `C:\xampp\htdocs\...` | **Anywhere** (Desktop, Documents, …) |
| How to start | Start Apache and MySQL in the XAMPP Control Panel | Press **F5** in VS Code, or double-click `start.bat` |
| Address in the browser | `http://localhost/project-name` | **`http://localhost:3000`** |

What this means in practice:

- **Do not** copy the project into `htdocs` — Apache cannot run Node.js code, so the page will not work.
- **Do not** create or import a database in phpMyAdmin — there is nothing to import.
- **If the laptop already has XAMPP**, you can keep it. XAMPP uses ports 80/443 (Apache) and 3306 (MySQL); BizStock uses port 3000, so both can run at the same time without clashing.
- Just install Node.js and follow [section 2](#2-run-it-in-vs-code-recommended).

---

## 6. Using it from other phones and computers

While the system is running on one computer (the "server"), any device on the **same Wi-Fi or office network** can use it:

1. On the server computer, open Command Prompt and type `ipconfig`. Note the **IPv4 Address**, e.g. `192.168.1.20`.
2. On the other device, open the browser and go to `http://192.168.1.20:3000` (use your own address).
3. If Windows asks whether to allow **Node.js** through the firewall, click **Allow** for private networks.

The server computer must stay on, with the system running, for others to use it.

---

## 7. Everyday use: starting, stopping and where the data is

- **All data** (products, stock, sales, users, settings) is saved in **`inventory.db`** in the project folder, as soon as it is entered. Stopping the system or restarting the computer does not lose data.
- **Backups** are saved automatically once a day in the **`backups`** folder (the newest 14 are kept). See [section 10](#10-backups-restoring-and-moving-to-another-pc).
- **Logins** are remembered across restarts. A user is signed out after 8 hours without using the system.
- Do **not** delete or edit `inventory.db`, `inventory.db-wal` or `inventory.db-shm` while the system is running.

---

## 8. User roles

| Role | What they can do |
|---|---|
| **Staff** | Record stock in and out, make sales and print invoices, record payments, transfer stock between locations, create and receive purchase orders, manage products and contacts, view the dashboard and reports. |
| **Admin** | Everything staff can do, plus: adjust stock (with a reason), void sales, create staff accounts, reset passwords, delete users, manage locations, invoice/VAT settings, email alerts and backups. |
| **Main admin** | The first `admin` account. Everything an admin can do, plus: create, demote and delete other admins. The main admin cannot be deleted or demoted. |

---

## 9. Features

**Dashboard** — sales today, profit and sales for the last 30 days, unpaid invoices, active products, units on hand, stock value, low-stock count, stock in/out for 30 days, open purchase orders, a 14-day movement chart, the low-stock list and recent movements with their location.

**Products** — add, edit and search products with SKU, name, category, unit, cost price, selling price and reorder level; see stock per location; import and export CSV; print barcode labels. Products that already have history are archived instead of deleted so the records stay complete.

**Stock movements** — stock in, stock out, admin adjustments (a reason is required) and transfers between locations. Stock can never go below zero at any location. Every movement records the date, user, location, supplier/customer, reference, note, cost at the time and the balance left — a complete audit trail. Filter by type, location, product, party, date or text, and export to CSV.

**Locations** — keep stock in several shops or warehouses (Admin → Locations). Each product has its own quantity at each location; **Transfer** moves units between them. A location can only be closed once it is empty.

**Sales & invoices** — record a sale (customer or walk-in, location, products, quantities, discount); the items leave stock automatically and a numbered invoice is created (INV-00001, …). Payments can be cash, M-Pesa, card, bank, cheque or other, in full, in part or later; unpaid and overdue invoices appear on the dashboard and in alerts. Invoices print with your business details, KRA PIN and VAT. Admins can void a sale with a reason, which returns the goods to stock.

**Profit** — each sale stores the cost of the goods sold, so reports show sales, cost, gross profit and margin.

**Purchase orders** — order from a supplier for a chosen location, receive the goods in one or several deliveries (each delivery becomes a stock-in), cancel or print. Overdue orders appear in alerts.

**Suppliers & customers** — contact details, history and totals for each one; new names typed on a movement are added automatically; admins can merge duplicates.

**Reports** — stock value by category and location, monthly in/out, top movers, slow and dead stock, top suppliers and customers, sales and profit by month, most profitable products, payments by method and sales by location — for any date range, printable and exportable to CSV.

**Alerts** — the 🔔 in the sidebar shows low-stock items, overdue purchase orders and overdue invoices. A warning also pops up when a stock-out takes an item down to its reorder level.

**Email alerts** — Admin → Email alerts: enter your mail server (for Gmail: `smtp.gmail.com`, port 587, STARTTLS, with an *App password*), a From address and who should receive alerts. You get one email when items reach their reorder level (grouped, at most once a day per item) and, optionally, a daily summary. **Send test email** checks the settings.

**Barcodes** — print Code 128 labels of the SKU; scan with any USB barcode scanner into the *Scan / type SKU* box, or with the device camera in browsers that support it (e.g. Chrome on Android).

**Accounts & security** — passwords are stored only as salted scrypt hashes; every request checks the user's login and role; there is no public sign-up; the activity log records changes to products, contacts, orders, users and settings.

---

## 10. Backups, restoring and moving to another PC

**Automatic backups** — once a day a copy of the database is saved in the `backups` folder; the newest 14 are kept. Admins can also make a backup now and download any backup from the **Admin** page. Copy backups to a flash disk or cloud storage from time to time.

**Restoring a backup**

1. Stop the system.
2. Delete `inventory.db`, `inventory.db-wal` and `inventory.db-shm` from the project folder.
3. Copy the backup file into the project folder and rename it to `inventory.db`.
4. Start the system.

**Moving the system with its data to another PC**

1. Stop the system on the old PC.
2. Copy the project folder to the new PC (you can leave out `node_modules`; it is downloaded again).
3. Make sure `inventory.db` is in the folder (if `inventory.db-wal` exists next to it, copy that too).
4. Install Node.js on the new PC and start the system as in [section 2](#2-run-it-in-vs-code-recommended).

A copy of the project **without** `inventory.db` starts fresh, with sample data and the `admin` / `admin123` account.

---

## 11. Settings you can change

Most settings are changed inside the system on the **Admin** page. A few technical settings can be set before starting the system:

| Setting | Default | What it does |
|---|---|---|
| `PORT` | `3000` | The port in the web address (`http://localhost:3000`) |
| `DB_PATH` | `./inventory.db` | Where the database file is kept |
| `ADMIN_PASSWORD` | `admin123` | Password given to `admin` when the database is first created |
| `BACKUP_DIR` | `./backups` | Where backups are saved (another drive is safer) |
| `BACKUP_KEEP` | `14` | How many daily backups to keep |
| `SESSION_SECRET` | created automatically | Key used to sign login cookies |

Example — run on port 4000 instead of 3000:

```bash
# Command Prompt
set PORT=4000
npm start

# PowerShell
$env:PORT=4000; npm start
```

---

## 12. Troubleshooting

| Problem | What to do |
|---|---|
| `'node' is not recognized` or `'npm' is not recognized` | Node.js is not installed, or VS Code/Command Prompt was open while you installed it. Install Node.js 20 LTS, then close and reopen VS Code or the terminal. |
| `running scripts is disabled on this system` (in the VS Code terminal) | The terminal is PowerShell. Use **F5** (it uses Command Prompt), or in the terminal click the ⌄ next to **+** → **Command Prompt**, then run `npm install` and `npm start` again. |
| `EADDRINUSE: address already in use :::3000` | The system (or another program) is already using port 3000. Close the other window running it, or just open http://localhost:3000. To use another port, see [section 11](#11-settings-you-can-change). |
| `npm install` fails or is very slow | Check the internet connection and try again. Behind a school or office proxy, try another network. |
| Error mentioning `better-sqlite3` or `was compiled against a different Node.js version` | Delete the `node_modules` folder and run `npm install` again (or press F5). |
| The page does not open on another device | Use the server's IPv4 address, make sure both are on the same network, and allow Node.js through the Windows firewall. |
| *"This account is not active. Ask the admin to activate it."* | An admin must activate the account on the **Admin** page. |
| A user forgot their password | An admin resets it on the **Admin** page. |
| The main admin forgot the password | Stop the system, open a terminal in the project folder and run the command below, then start the system and log in with `admin123`. |

Reset the `admin` password to `admin123`:

```bash
node -e "const {db,hashPassword}=require('./db'); db.prepare('UPDATE users SET password_hash=? WHERE username=?').run(hashPassword('admin123'),'admin'); console.log('admin password reset')"
```

---

## 13. Project structure

```
BizStock/
├── server.js            Starts the web server, logins, routes, daily backups and alerts
├── db.js                Database tables, upgrades, sample data, password hashing, stock logic
├── session-store.js     Keeps logins in the database so they survive restarts
├── backup.js            Daily and on-demand database backups
├── package.json         Project details and the libraries it needs
├── package-lock.json    Exact library versions
├── start.bat            One-click start on Windows
├── .vscode/             VS Code settings: F5 installs the libraries and starts the system
├── routes/              Server API, one file per area
│   ├── auth.js              login, logout, change password
│   ├── admin.js             users, settings, activity log, backups
│   ├── dashboard.js         dashboard figures, alerts, shared settings
│   ├── products.js          products and CSV import
│   ├── movements.js         stock in/out, adjustments, transfers, CSV export
│   ├── locations.js         shops, stores and branches
│   ├── parties.js           suppliers and customers
│   ├── purchase-orders.js   purchase orders and receiving
│   ├── sales.js             sales, invoices, payments, voids
│   ├── reports.js           reports
│   └── email.js             email alert settings
├── lib/
│   ├── http.js              login/role checks, local-time handling, CSV output
│   ├── mailer.js            sending email
│   └── alerts.js            low-stock emails and the daily summary
└── public/              What runs in the browser
    ├── index.html           page layout
    ├── styles.css           design (light and dark)
    └── js/                  one file per page; core.js holds shared helpers

Created when the system runs (not part of the code):
├── node_modules/        downloaded libraries (npm install)
├── inventory.db         the database — your data
└── backups/             daily database backups
```

---

## 14. Importing products from a spreadsheet

Save your spreadsheet as **CSV**, then go to **Products → Import CSV**.

Columns (header names are matched loosely): `sku`, `name`, `category`, `unit`, `unit_cost`, `sell_price`, `reorder_level`, `opening_stock`.

- New SKUs are added, and their opening stock is recorded as a stock-in.
- Existing SKUs have their details updated, but their stock is never changed by an import.
- Numbers like `2,5`, `1,234.50` and `$3` are understood.
- Rows with problems are skipped and listed after the import.

---

## 15. Technical notes

- **Architecture:** a three-tier web application — browser (HTML/CSS/JS single-page app) → Node.js/Express REST API under `/api` → SQLite database file.
- **Reliability:** every change to stock (movement, transfer, sale, receipt, void) runs in a database transaction, so it is saved completely or not at all.
- **Libraries:** `express`, `express-session`, `better-sqlite3`, `nodemailer`, `jsbarcode`.
- `better-sqlite3` is pinned to **12.4.1** because newer versions have no prebuilt binary for Node 20 on Windows.
- The project report (Chapters 1–5) is supplied as a Word document with the project.
