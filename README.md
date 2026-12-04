<div align="center">

# SpirosApp

**A record-label management desktop app running on a PostgreSQL client driver written from scratch in C.**

SpirosApp is two things at once: a clean, usable tool for running the day-to-day of a record label, and underneath it, a PostgreSQL client built by hand, with no database library, talking to the server over a raw socket.

This README has two halves. The first walks through the app as you'd actually use it. The second opens it up and shows how it's built, all the way down to the bytes on the wire.

[Walk through the app](#a-walk-through-the-app) · [Under the hood](#under-the-hood) · [Build & run](#the-build--run) · [Status](#the-status--roadmap)

![Dashboard](docs/screenshots/dashboard.png)

</div>

---

# A walk through the app.

SpirosApp is a desktop application for record labels. It keeps track of the people the label works with, the songs they release, where each song is live, and the contracts behind them all in one place, with a quiet interface that stays out of the way.

### Signing in

You open Spiros to a login screen. You sign in with your database account, and you're in. (Behind that simple screen is a full cryptographic handshake; more on that in the second half:)

![Login](docs/screenshots/auth.png)

### The dashboard.

The first thing you see is the state of the label at a glance: how many artists, songs and contracts you have, how your catalog is spread across streaming platforms, and a heads-up when a contract is about to expire; so nothing lapses without you noticing.

### Colaboratori. Everyone you work with.

This is where the people live: artists, session collaborators, and the companies (SRLs) behind them, all in one searchable list. You can filter by type or by whether they're still active, and open anyone to see their detail overview.

![Colaboratori](docs/screenshots/colaboratori.png)

Each kind of party has its own detail page:

- An **artist** shows their songs, their contracts, their stage names (aliases), and any companies they represent.
- A **company** shows its representatives. The people who sign on its behalf(which you can add or remove later).
- Everyone can be **edited inline**, **archived** when they're no longer active (rather than deleted and lost), and only truly **deleted** when nothing depends on them; the app won't let you erase someone still tied to songs or contracts.

![Artist detail](docs/screenshots/colaboratordetail2.png)
![Colaborator detail](docs/screenshots/colaboratordetail3.png)
![SRL detail](docs/screenshots/colaboratordetail1.png)

### Piese. The song catalog.

The heart of SpirosApp. Every song, with the information a label actually needs to see:

- **Where it's live.** Each song shows an icon for each major platform: full color when it's public, dimmed when it's private, grey when it isn't posted yet. You can spot a gap across your whole catalog in seconds.
- **Whether it's under contract.** A marker on each row shows the contract value, or flags a song that has no contract behind it.
- **Fast filtering.** Four summary cards at the top (total songs, fully distributed, missing somewhere, no contract) sit above a combined platform and status filter, a contract filter, and a search box that matches titles, artists, stage names, albums and compilations.

![Piese](docs/screenshots/piese.png)

Open a song and you get its full page. This is where you *manage* it, not just view it:

- **Credits**, each showing the exact stage name the artist used on that track. Add a performer by picking the person, then picking which of their aliases (or their real name) belongs on the song.
- **Distribution, edited right here.** Every platform is a row you can open inline to set its status and paste its link. Change a song from private to public and its icon lights up immediately.
- **Context** — the contracts that cover the song, and the albums and compilations it belongs to, shown alongside.

![Song detail](docs/screenshots/piesa-detail.png)

Everything moves with small transitions,  nothing snaps and the whole app shares one visual style, so moving between sections feels like one tool rather than a stack of screens.

---

# Under the hood.

The part worth reading the source for. SpirosApp reaches PostgreSQL with **no `libpq`, no database library of any kind** — it implements the protocol itself.

## The Architecture.

Three layers, each with one job.

```
┌───────────────────────────────────────────────┐
│  QML — the interface                          │
│  Auth · Dashboard · Colaboratori · Piese      │
└───────────────▲───────────────────────────────┘
                │  properties & Q_INVOKABLE calls
┌───────────────┴───────────────────────────────┐
│  C++ layer — the bridge                       │
│  Database · QueryLoader · Repository pattern  │
└───────────────▲───────────────────────────────┘
                │  C API (connect, query)
┌───────────────┴───────────────────────────────┐
│  C PostgreSQL driver — the wire               │
│  sockets · SCRAM · config                     │
└───────────────▲───────────────────────────────┘
                │  TCP Connection
          ┌─────┴───────────────┐
          │ PostgreSQL Database │
          └─────────────────────┘
```

**The C driver** owns the connection: opens the socket, runs the startup and authentication handshake, sends parameterized queries, and parses rows back out.

**The C++ layer** wraps that driver for Qt:
- `Database` — login, `runQuery`, `runQueryParams`, graceful disconnect.
- `QueryLoader` — loads SQL from compiled-in resources, so queries live in their own `.sql` files rather than as string literals in code.
- `Repository` — a base class providing `queryRows`, `queryRowsParams` and `executeParams`; categorized subclasses (`ColaboratorRepository`, `PieseRepository`, …) expose domain methods to QML through `Q_INVOKABLE`.

**The QML front-end** binds to those repositories and renders everything from the first half of this document.

SQL is organized by entity (`queries/piese/…`, `queries/artisti/…`). One file per query, each next to the repository that runs it.

## The PostgreSQL driver.

Everything here is implemented by hand, no external libraries:

- **Sockets & framing** — prefixed-length messages, a `read_exact` loop that keeps reading until a full message has arrived, and big-endian ↔ little-endian conversion for every integer on the wire.
- **Startup** — builds and sends the PostgreSQL startup packet (protocol version, user, database).
- **SCRAM-SHA-256 authentication** — the complete exchange: a random client nonce from `/dev/urandom`, `client-first`, parsing `server-first` (combined nonce, salt, iteration count), deriving the salted password, computing the client proof, and verifying the server's signature before the connection is trusted.
- **Hand-rolled crypto** — SCRAM needs primitives, so those are from scratch too: **SHA-256**, **HMAC-SHA-256**, **PBKDF2** and **Base64**.
- **Extended query protocol** — parameterized queries, so values cross the wire as data and are never concatenated into SQL strings, making it resilient to SQL Injection.
- **Result parsing** — reads `RowDescription` and `DataRow` messages into a structure the C++ layer turns into something QML can bind to.
- **Config** — a small `database.conf` parser (host, port, user, database) keeps connection settings out of the binary.

## The Data model.

The schema is built around a **unified person model**. Instead of separate tables for artists and collaborators, everyone the label deals with is a *party*:

- **`Parti`** — a person (`persoana`) or a company (`SRL`). "Artist" is *derived*, not stored: a party becomes an artist the moment they have a song.
- **`Aliasuri`** — stage names; a party can have many.
- **`Reprezentanti`** — who represents which company, enforced by a trigger (the company must be an SRL, the representative must be a person).
- **`Piese`** / **`Piese_Persoane`** — songs and their performers, where each credit records the specific alias used on that track.
- **`Album`**, **`Compilatii`** and their junction tables(a song can belong to several).
- **`Platforme`** — distribution platforms, flagged major or not-so-important platforms.
- **`Contracte`** — internal or external, with value, currency, invoice reference, and links to the songs, albums, compilations and parties they cover.
- **`Distribuire`** — a song on a platform: how it was posted, its status (public / private / none) and its link.

The full schema lives in [`schema.sql`](schema.sql).

## The Tech stack.

| Layer | Technology |
|---|---|
| Database driver | C (sockets, from-scratch SCRAM & crypto) |
| Application layer | C++17, Qt 6 |
| Interface | QML / Qt Quick |
| Database | PostgreSQL 17 / 18 |
| Build | Make (driver) · CMake / Qt (GUI) |

---

# The Build & run.

### Prerequisites
- A C/C++ compiler
- Qt v6.11+
- PostgreSQL 17 or 18

### 1. Set up the database
```bash
createdb db1
psql db1 -f schema.sql
```

### 2. Configure the connection
Create `database.conf`:
```
host=127.0.0.1
port=5432
user=your_user
database=db1
```

### 3. Build and run
```bash
make gui
./spiros_gui
```
---

# The Status & roadmap.

Working today:

- ✅ SCRAM-SHA-256 login over the from-scratch driver
- ✅ Dashboard with stats, distribution overview and expiry alerts
- ✅ **Colaboratori** — full CRUD for artists, collaborators and SRLs (aliases, representatives, archive/restore, safe delete)
- ✅ **Piese** — full catalog and per-song detail (credits, distribution editing, contract/album/compilation links)

Coming Up:
- ⬜ **Contracte** — dedicated contracts view
- ⬜ **Distribuție** — label-wide distribution board
- ⬜ Biometric unlock (Touch ID)
- ⬜ Security hardening — TLS, zeroing credential buffers, constant-time comparisons

---

<!-- <div align="center">

Built by **Alexandru Gabriel Chelariu**

</div> -->