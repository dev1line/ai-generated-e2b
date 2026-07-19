# Architect: ReactJS MCP Application

Mục đích: cung cấp boilerplate kiến trúc cho một ReactJS "Multi-Consumer Platform" (MCP) ứng dụng.

1) Overview
- Mục tiêu: cấu trúc dự án, các thành phần chính (shell, micro-frontends / modules), routing, state management và CICD.

2) Project layout (suggested)
- /public
- /src
  - /apps       # shell or host app
  - /modules    # micro frontends or feature modules
  - /components # shared UI components
  - /hooks
  - /services   # API clients, auth
  - /store      # redux/valtio/zustand stores
  - /utils
  - index.js

3) Tech choices (boilerplate)
- React 18+
- Vite or Create React App (prefer Vite for speed)
- Module Federation (or micro frontends via build/deploy per module)
- TypeScript recommended (optional)
- State: Redux Toolkit or zustand
- Styling: CSS Modules / Tailwind CSS
- Testing: Jest + React Testing Library
- Linting: ESLint + Prettier

4) Dev & Run (local)
- Install dependencies: npm install
- Start dev server (Vite): npm run dev (default port 3000)
- If using CRA: npm start (runs on 3000 by default)

5) Environment & Config
- .env.development, .env.production
- API_BASE_URL, AUTH_URL, FEATURE_FLAGS

6) CI/CD suggestions
- Build job: npm ci && npm run build
- Test job: npm test
- Publish static build to CDN or host per module

7) Deployment notes for MCP
- Each module can be built and deployed independently
- Host app loads module bundles dynamically (Module Federation or remote scripts)
- Version and contract management for remote components

8) Checklist for scaffolding
- [ ] package.json scripts (dev, build, test, lint)
- [ ] TypeScript configuration (if TS)
- [ ] Shared component library
- [ ] E2E test harness (Cypress)

9) Quick start (Vite + React)
- npm create vite@latest app-name -- --template react
- cd app-name && npm install && npm run dev
- Open http://localhost:3000

10) Notes
- This file is a starting point. Tùy chỉnh theo yêu cầu MCP cụ thể của bạn.
