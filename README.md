# Heroku Deployment Project

Project Description
This is an educational project created to learn about distributed systems and continuous deployment (CD) using GitHub Actions and Heroku.

What is the application about?
This application is a very small Node/Express app that demonstrates:

- Basic Web Development: Simple HTML, CSS, and JavaScript served by an Express server.
- Continuous Integration/Continuous Deployment (CI/CD): Automation with GitHub Actions building and pushing a Docker image to Heroku Container Registry.
- Hosting Platform: Deployment to Heroku using the Container Registry and releases.

Project Structure
Heroku/
├── server.js # Express server that serves static files and /api/hello
├── public/
│   └── index.html # Site homepage and client JS
├── package.json # Node metadata and scripts
├── Dockerfile # Docker configuration for production
├── Dockerfile.dev # Docker configuration for development
├── .dockerignore # Files excluded from Docker builds
├── README.md # This file
└── .github/
    └── workflows/
        └── deploy.yml # GitHub Actions workflow for build and Heroku deploy

Components
1. `public/index.html`
   - Simple webpage titled "Hello World"
   - Displays a greeting that comes from the server via `/api/hello`
   - Includes an interactive button that triggers a client-side alert

2. Server (`server.js`)
   - Express server that serves static files and returns `{ message: 'Hello, World!' }` from `/api/hello`.

3. `Dockerfile`
   - Minimal production Dockerfile using `node:18-alpine` to build a lean image and run the server.

4. GitHub Actions Workflow (`.github/workflows/deploy.yml`)
   - Trigger: Executes automatically when pushing to the `main` branch.
   - Build: Installs dependencies and runs tests (if present).
   - Container Registry: Logs in to Heroku Container Registry using the `HEROKU_API_KEY` secret.
   - Deployment: Builds and pushes the Docker image to `registry.heroku.com/$HEROKU_APP_NAME/web` and releases it.

Deployment Flow

Automatic Deployment to Heroku (CI/CD)

1. The developer pushes changes to the `main` branch.
2. GitHub Actions is automatically triggered.
3. The workflow validates the repository, installs dependencies, and runs tests.
4. The action logs into the Heroku Container Registry using `HEROKU_API_KEY` and builds and pushes the Docker image.
5. The action runs `heroku container:release web --app $HEROKU_APP_NAME` to release the new image to production.

Local Deployment with Docker

Option 1: Docker (production image)

```powershell
docker build -t heroku-hello:latest .
docker run -p 3000:3000 heroku-hello:latest
```

Open http://localhost:3000

Option 2: Docker Compose (recommended for multi-service setups)

```powershell
docker compose up -d

# To stop:
docker compose down
```

Educational Purpose
This project was created for educational purposes to learn about:

- Basic web development (HTML/CSS/JavaScript)
- Version control with Git and GitHub
- Automation with GitHub Actions
- Containerization with Docker
- Deployment to Heroku using Container Registry

Docker Requirements

- Docker installed (version 20.10 or higher)
- Docker Compose (included in Docker Desktop)

Notes

- Heroku: The workflow uses the Heroku Container Registry and requires two repository secrets in GitHub: `HEROKU_API_KEY` and `HEROKU_APP_NAME`.
- GitHub Actions: Deployment is fully automatic when pushing to `main` if the secrets are configured.
- The project uses a small Node server (Express) to demonstrate server + static client deployment.
