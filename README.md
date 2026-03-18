# Thoughtful Package Sorter

A robotic automation factory package sorting application. Dispatches packages to the correct stack (**STANDARD**, **SPECIAL**, or **REJECTED**) based on their volume, dimensions, and mass.

## Sorting Rules

| Condition | Stack |
|-----------|-------|
| Not bulky and not heavy | **STANDARD** |
| Bulky **or** heavy | **SPECIAL** |
| Bulky **and** heavy | **REJECTED** |

- **Bulky**: volume ≥ 1,000,000 cm³ or any dimension ≥ 150 cm
- **Heavy**: mass ≥ 20 kg

## Prerequisites

- **Ruby** 3.3.0+ (`ruby --version`)
- **Rails** 7.1+ (`rails --version`)
- **PostgreSQL** 12+ (`pg_config --version`)
- **Node.js** 18+ (`node --version`)
- **npm** (`npm --version`)

## Setup & Run

### 1. Backend (Rails API — port 3000)

```bash
cd backend
bundle install
rails db:create db:migrate
rails server
```

The API is now running at `http://localhost:3000`.

### 2. Frontend (React — port 3001)

In a **separate terminal**:

```bash
cd frontend
npm install
PORT=3001 npm start
```

The app opens automatically at `http://localhost:3001`.

### 3. Use the App

- Enter package dimensions (width, height, length in cm) and mass (kg).
- **Sort Only** — classifies the package without saving.
- **Sort & Save** — classifies and persists to the database; appears in the table below.

## Running Tests

### Backend (RSpec)

```bash
cd backend
bundle exec rspec
```

### API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET`  | `/api/v1/packages` | List all saved packages |
| `POST` | `/api/v1/packages` | Sort and persist a package |
| `POST` | `/api/v1/sort` | Sort without persisting |

#### Example: Sort a package

```bash
curl -X POST http://localhost:3000/api/v1/sort \
  -H "Content-Type: application/json" \
  -d '{"width": 100, "height": 100, "length": 100, "mass": 5}'
# => {"stack":"SPECIAL"}
```

#### Example: Sort and save

```bash
curl -X POST http://localhost:3000/api/v1/packages \
  -H "Content-Type: application/json" \
  -d '{"package": {"width": 50, "height": 50, "length": 50, "mass": 5}}'
# => {"id":1,"width":50.0,"height":50.0,"length":50.0,"mass":5.0,"stack":"STANDARD",...}
```

## Project Structure

```
thoughtful/
├── backend/          # Rails 7.1 API
│   ├── app/
│   │   ├── controllers/api/v1/packages_controller.rb
│   │   ├── models/package.rb
│   │   └── services/package_sorter.rb
│   └── spec/         # RSpec tests
└── frontend/         # React app
    └── src/App.js    # Main UI component
```
