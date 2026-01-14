# Vue 3 Modular Architecture (Git Submodules)

This project demonstrates a modular frontend architecture using **Git Submodules** to manage sub-applications within a central **Host Application**.

## Tech Stack

- **Core**: Vue 3, Vite, TypeScript
- **UI Framework**: Element Plus (with Auto Import)
- **State Management**: Pinia
- **Routing**: Vue Router
- **CSS Preprocessor**: Sass
- **HTTP Client**: Axios
- **Architecture**: Git Submodules for module separation

## Architecture Overview

The project consists of a **Host Application** (Base) and multiple **Sub-Applications**.

### Host Application (`host-app`)
- Acts as the "Container" or "Base".
- Manages **Infrastructure**:
  - Global Layout (Sidebar, Header)
  - **RBAC** (Role-Based Access Control) & Authentication
  - Global Routing configuration
  - Global Store (Pinia)
  - Dependency Management
- Imports sub-applications at build time.

### Sub-Applications (`src/sub-apps/*`)
- Contain **Business Logic** only.
- Export their routes to be consumed by the Host App.
- Managed as independent Git repositories linked via `git submodule`.
- Current Sub-apps:
  - **User App**: User management table.
  - **Order App**: Order tracking and status.
  - **Product App**: Product catalog.

## Directory Structure

```
host-app/
├── src/
│   ├── layout/          # Global Layout (MainLayout.vue)
│   ├── router/          # Global Router (integrates sub-app routes)
│   ├── store/           # Global Store (User/RBAC)
│   ├── sub-apps/        # Submodules mount point
│   │   ├── app-user/    # Git Submodule: User App
│   │   ├── app-order/   # Git Submodule: Order App
│   │   └── app-product/ # Git Submodule: Product App
│   ├── views/           # Host views (Login, Dashboard)
│   ├── main.ts          # Entry point
│   └── ...
├── .gitmodules          # Submodule configuration
├── vite.config.ts       # Vite config (Auto-imports)
└── ...
```

## Setup & Installation

1. **Clone the repository**:
   ```bash
   git clone <repo-url> host-app
   cd host-app
   ```

2. **Initialize Submodules**:
   IMPORTANT: You must pull the submodule code.
   ```bash
   git submodule update --init --recursive
   ```

3. **Install Dependencies**:
   ```bash
   npm install
   ```

4. **Run Development Server**:
   ```bash
   npm run dev
   ```

## Usage

### RBAC (Role-Based Access Control)
The application simulates a login system with RBAC.
- **Login Page**: `/login`
- **Default Credentials**:
  - Username: `admin` (Role: `admin`) - Has full access.
  - Username: `user` (Role: `user`) - Can be configured for limited access.

### Adding a New Sub-App
1. Create a new independent Git repository for the sub-app.
2. Add it as a submodule:
   ```bash
   git submodule add <sub-app-repo-url> src/sub-apps/<app-name>
   ```
3. Export routes from the sub-app (e.g., `src/routes.ts`).
4. Import and register the routes in `host-app/src/router/index.ts`.

## Development Notes
- **Auto Imports**: Element Plus components and Vue APIs (`ref`, `computed`, etc.) are automatically imported. You don't need to manually import them.
- **Git Submodules**: Remember to commit changes in sub-apps separately and then update the reference in the host app.
