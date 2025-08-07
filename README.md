# Blog Application

A simple Ruby on Rails blog application that allows creating, reading, updating, and deleting blog posts. It is styled with Tailwind CSS and follows a standard Rails MVC structure. The app includes models for blog posts and corresponding views and controllers for basic CRUD functionality.

## Ruby and Rails Versions

This project is built with **Ruby (3.x)** and **Ruby on Rails (7.x)**. The exact versions are specified in the project SQLite3 by default

## Setup Instructions

1. **Install Ruby gems:**  
  ```bash
  bundle install
  ```

2. **Install Node packages (if needed):**  
  ```bash
  yarn install  # or npm install
  ```

3. **Database setup:**  
  ```bash
  bin/rails db:create
  bin/rails db:migrate
  ```

4. **Build Tailwind CSS assets:**  
  ```bash
  bin/rails tailwindcss:build
  ```

5. **Start the Rails server:**  
  ```bash
  bin/rails server
  ```

## Tailwind CSS

Tailwind CSS is integrated via the `tailwindcss-rails` gem. To compile or watch CSS changes:

```bash
bin/rails tailwindcss:build   # One-time build
bin/rails tailwindcss:watch   # Watch changes during development
```

## Deployment

For production deployments (e.g., Heroku):

```bash
RAILS_ENV=production bin/rails assets:precompile
```

## Notes

- This is a basic blog app intended for learning and small-scale usage.
- No test suite is currently included.
