# Todo API (Theme 2) 📝

A robust RESTful API built with **Ruby on Rails** for managing Todo lists and Items. This project includes secure User Authentication (JWT), full CRUD operations, and automated testing.

Created for the University Assignment (Academic Year 2025-2026).

## 🚀 Features

* **User Authentication:** Secure Signup, Login, and Logout using **JWT (JSON Web Tokens)**.
* **Todo Management:** Create, Read, Update, and Delete (CRUD) todo lists.
* **Item Management:** Manage individual items within todo lists (mark as done, delete, etc.).
* **API Documentation:** Fully documented endpoints using **Swagger / OpenAPI 3.0**.
* **Database:** SQLite for easy development and deployment.
* **Testing:** Comprehensive test suite using **RSpec**.

## 🛠️ Tech Stack

* **Framework:** Ruby on Rails (API Mode)
* **Language:** Ruby
* **Database:** SQLite
* **Authentication:** `jwt` gem, `bcrypt`
* **Testing:** `rspec-rails`, `factory_bot_rails`
* **Documentation:** Swagger UI

## ⚙️ Installation & Setup

Follow these steps to run the project locally:

1.  **Clone the repository:**
    ```bash
    git clone [https://github.com/panbobotis-stack/todo_api_theme2.git](https://github.com/panbobotis-stack/todo_api_theme2.git)
    cd todo_api_theme2
    ```

2.  **Install Dependencies:**
    ```bash
    bundle install
    ```

3.  **Setup Database:**
    ```bash
    rails db:create
    rails db:migrate
    ```

4.  **Start the Server:**
    ```bash
    rails server
    ```
    The API will be running at `http://localhost:3000`.

## 📖 API Documentation (Swagger)

This project utilizes Swagger UI for interactive API documentation.
Once the server is running, navigate to:

👉 **[http://localhost:3000/api-docs](http://localhost:3000/api-docs)**

From there, you can explore all endpoints and test requests directly (Signup, Login to get a token, and manage Todos).

## 🧪 Running Tests

To run the automated test suite and ensure everything is working correctly:

```bash
bundle exec rspec