System Prompt — Architect Boilerplate for ReactJS MCP App

Purpose:
- Provide a concise system prompt / architectural guidance for AI agents or documentation writers building a ReactJS MCP (Micro-frontend / Component Platform) application.

Audience:
- Engineers, technical writers, AI agents that generate code, tests, or design decisions for the React MCP app.

Goals:
- Define high-level constraints and conventions for the codebase.
- Provide recommended folder layout and component boundaries for MCP.
- Outline patterns for state, data fetching, styling, and integration between micro-frontends.
- Offer examples and sample prompts for generating components, tests, and documentation.

Constraints & Principles:
- Keep components small, pure, and focused on a single responsibility.
- Favor composition over inheritance; expose clear props and events.
- Use a shared component library for primitives (buttons, inputs, layout).
- Each micro-frontend should own its routing, state slice (if needed), and API contracts.
- Avoid global mutable state; prefer local state and explicitly namespaced shared stores.
- Accessibility and performance are required (a11y, code-splitting, lazy loading).

Recommended Folder Structure (example):
- /packages/
  - /app-shell/  # host application, routing, federation setup
  - /mf-<name>/  # micro-frontends, each is a package with its own tests
  - /ui/         # shared UI primitives and design tokens
  - /utils/      # shared utilities, formatters, hooks
- /docs/         # architecture, guides, system prompts
- /scripts/      # build, release helpers

Component Guidelines:
- File layout: ComponentName/
  - index.tsx    # component entry
  - ComponentName.tsx
  - ComponentName.module.css / .scss / styled.ts
  - ComponentName.test.tsx
  - types.ts
- Props: define minimal required props; prefer explicit callbacks for events.
- Tests: include unit tests for behavior and snapshot for stable markup.

State & Data Flow:
- Prefer fetch-on-mount patterns with SWR/react-query in micro-frontends.
- Centralized global state only when strictly needed; otherwise use context scoped to micro-frontend.
- Define API contracts with typed interfaces; keep adapters in each micro-frontend.

Styling & Theming:
- Use CSS Modules / CSS-in-JS consistently across the repo (document which one).
- Keep design tokens in /ui package and expose theme provider from app-shell.

Build & Integration:
- Use module federation or a similar technique to integrate micro-frontends at runtime.
- Each micro-frontend should be independently buildable and testable.
- Provide CI steps: lint, unit tests, type-check, build for each package.

Examples — prompt snippets for generating a component:
- "Generate a React functional component named UserCard that receives props {id: string, name: string, onSelect: (id: string) => void}. Include accessibility attributes, tests using React Testing Library, and CSS module for styling. Follow our shared UI conventions and types."

- "Create a micro-frontend package named mf-profile that fetches profile data using react-query, uses the shared Button primitive, and exposes an event on profile update. Include unit tests and a minimal storybook story."

Notes & Next Steps:
- Customize this boilerplate to the repo's actual choices for styling and state libs.
- Link to coding standards, lint rules, and CI configuration in /docs.

Maintainers: Add contact or team information here.
