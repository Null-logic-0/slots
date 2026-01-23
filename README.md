# Ruby Slots

**Ruby Slots** is a Ruby on Rails application designed to simulate a slot machine experience. This project demonstrates
the implementation of game logic, state management, and user interaction within a Rails environment.

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Ruby Version](https://img.shields.io/badge/Ruby-4.0.0-red.svg)](https://www.ruby-lang.org/)
[![Rails Version](https://img.shields.io/badge/Rails-8.1.2-red.svg)](https://rubyonrails.org/)

## 🚀 Features

* **Slot Machine Logic:** Core mechanics for spinning reels and calculating payout lines.
* **Web Interface:** Responsive UI for user interaction.
* **Modern Asset Management:** Utilizes modern Rails frontend tools.

https://github.com/user-attachments/assets/f2ed1298-5bcd-4a06-a16c-f68ea66beb4b

## 🛠 Tech Stack

* **Backend:** Ruby on Rails
* **Database:** PostgreSQL
* **Frontend:** HTML5, tailwindcss, JavaScript

## 📋 Prerequisites

Before you begin, ensure you have the following installed on your machine:

* [Ruby](https://www.ruby-lang.org/en/documentation/installation/) (Version specified in `.ruby-version`)
* [PostgreSQL](https://www.postgresql.org/download/)

Alternatively, you can use **Docker** to run the application without installing these dependencies locally.

## ⚙️ Installation & Setup

### Option 1: Local Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/Null-logic-0/slots.git
   cd slots
   ```

2. **Install Ruby dependencies:**
   ```bash
   bundle install
   ```

3. **Create .env file:**

         PG_PASSWORD=your-local-db-password

         DATABASE_URL=your-production-db-password


4. **Setup the database:**
    ```bash
    rails db:create
    rails db:migrate
    ```

5. **Start the development server:**
   Since a `Procfile.dev` is present, use the provided bin script for the most robust development experience:
    ```bash
    rails s
    ```

6. **Visit the app:**
   Open your browser and navigate to `http://localhost:3000`


