# Event Management System

Event listing application with real-time Billetto API integration, built using **Domain-Driven Design (DDD)** and **Command Query Responsibility Segregation (CQRS)**.

---

## Environment & Tools

| Component | Version |
|-----------|---------|
| Ruby | 4.0.2 |
| Rails | 8.1.3 |
| PostgreSQL | 14+ |
| Redis | Latest |
| Faraday | 2.14 (HTTP client) |
| RSpec | 7.0 (Testing) |

---

## Architecture

### Design Patterns

#### 1. **Command Pattern**

- **Command**: `Events::ImportEvents` — encapsulates the intent to import events
- **Handler**: `Events::Service` — executes the import logic
- **Registry**: Automatically maps commands to handlers via `Command::Handler` and `Command::Executable` mixins

#### 2. **CQRS (Read/Write Separation)**

| Model | Purpose | Fields |
|-------|---------|--------|
| **Event** (Write) | Complete event data, transactions | 15 fields (all data from API) |
| **EventReadModel** (Read) | Fast queries, denormalized | 9 fields (only published events) |

- One-way sync: `Event` → `EventReadModel` (published only)
- Read model optimized for speed; write model for consistency

---

## Setup

```bash
bundle install
bin/rails db:create db:migrate
EDITOR=nano bin/rails credentials:edit  # Add billetto.api_key

redis-server --port 6379
bin/dev
```

Access: `http://localhost:3000`

---

## Key Features

- **Import Handler** — `Events::Service` class orchestrates real-time event imports from the Billetto API
- **Write Model** — Events persisted to `Event` table via command pattern, ensuring transactional consistency
- **Read Model with Caching** — Denormalized `EventReadModel` (published events only) cached in Redis for fast queries and reduced DB load
- **Test Adapter** — `Billetto::TestAdapter` provides deterministic mock data, enabling fast and reliable tests without external API dependencies

---

## Project Structure

```
app/
├── domain/events/      # Command handlers (business logic)
├── integrations/       # Billetto API (adapter pattern)
├── models/             # Event, EventReadModel
├── controllers/        # EventsController (read-only)
├── views/events/       # Responsive grid UI

lib/command/           # Command pattern infrastructure
spec/                  # RSpec tests
```

---

## Testing

```bash
bundle exec rspec                           # All tests
bundle exec rspec spec/domain/events/      # Service tests
```

Uses `Billetto::TestAdapter` in test environment (4 sample events).

---

## Assumption

A scheduler job (`ImportEventsJob`) is configured to trigger event imports in every 5 minutes.


---

## Why This Architecture?

| Pattern | Benefit |
|---------|---------|
| **DDD** | Clear domain boundaries; easier to test and maintain |
| **CQRS** | Reads (EventReadModel) are fast; writes (Event) are consistent |
| **Command** | Encapsulates intent |
| **Redis Cache** | Reduces DB queries; 5-min TTL keeps data fresh |

## AI Assistance Used

1. **Command Pattern Setup** — AI helped understand and implement the command handler pattern with registry-based dispatch
2. **Frontend Design** — AI generated the responsive grid CSS layout.

---

**Built with DDD + CQRS**
