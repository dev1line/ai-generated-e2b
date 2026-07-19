# Architect - ReactJS MCP Application

Mục đích: tài liệu kiến trúc boilerplate cho một ReactJS MCP (Micro-Frontend / Component Platform) app — làm mẫu để đội phát triển nhanh chóng hiểu cấu trúc, ranh giới, và các quyết định thiết kế chính.

1. Tóm tắt mục tiêu
- Ứng dụng được thiết kế như một platform cho Micro Components / Micro Frontends (MCP) để tái sử dụng, phát triển độc lập và triển khai độc lập.
- Tối ưu cho tốc độ tải, phân tách trách nhiệm giữa UI components, container/feature modules và integration layer.

2. Thành phần chính
- shell (host): khung bao bọc, điều phối tải micro-apps, routing chung, auth/global state.
- micro-frontends / packages: các domain-specific feature hoặc component library được đóng gói dưới dạng package (monorepo) hoặc remote bundles.
- shared libs: utils, design-system (UI components), api-client, hooks, types.
- runtime integration: module federation / dynamic import / iframe nếu cần isolation.

3. Quy ước cấu trúc thư mục (gợi ý)
- /src
  - /app - entry app (shell)
  - /features - domain features (micro-frontends as folders)
  - /components - shared presentational components
  - /services - API clients, adapters
  - /state - global state (Redux / Zustand / Recoil)
  - /routes - route definitions
  - /styles - global styles, tokens
- /packages (nếu monorepo)
  - /ui - design system
  - /auth - authentication package
  - /utils - shared utilities

4. State management
- Nếu cần global cross-micro communication -> lightweight store (Zustand) hoặc Redux with clear slice boundaries.
- Micro-frontends nên hạn chế trực tiếp truy cập global state; expose events hoặc adapters.

5. API & Contracts
- Thực thi API client chung (axios/fetch wrapper) trong /services.
- Định nghĩa types/DTOs trong shared types để tránh mismatch giữa micro apps.
- Thỏa thuận versioning cho API và contracts giữa micro apps.

6. Module loading & bundling
- Sử dụng Module Federation (Webpack 5) hoặc dynamic imports để tải micro-frontends khi cần.
- Thiết lập shared dependencies (react, react-dom) để tránh duplicate bundles.
- Nếu cần isolation mạnh hơn, cân nhắc iframe hoặc web components.

7. Build & CI/CD
- Mỗi micro app/package có thể có pipeline riêng hoặc chung nếu monorepo.
- Artifacts: static bundles hosted trên CDN or static hosting (S3, Netlify, Vercel).
- Canary/preview deployments cho feature branches trước khi merge.

8. Testing strategy
- Unit tests cho components và utils (Jest + React Testing Library).
- Integration tests cho flows giữa micro-apps (Cypress / Playwright).
- Contract tests cho API (Pact hoặc schema validation).

9. Observability & Performance
- Logging: centralized client-side logs (Sentry / LogRocket).
- Metrics: page load, bundle size, first contentful paint.
- Bundle analysis during CI to enforce budget.

10. Security & Auth
- Centralized auth service in shell; tokens passed to micro-frontends through secure mechanisms (secure storage, short-lived tokens).
- Avoid exposing secrets in frontend bundles.
- CSP, XSS hardening, dependency scanning.

11. Developer DX
- Local dev: script to run shell + micro apps together (concurrently or via proxy).
- Storybook for component development and QA.
- Linting & formatting: ESLint, Prettier, commit hooks.

12. Migration & Versioning
- SemVer for packages.
- Backwards-compatible changes; deprecation policies for shared contracts.

13. Appendices
- Example routing approach: host routes to mount micro-app at /features/{name}.
- Example data flow: host fetches auth->passes token to micro-app via props or context adapter.

Ghi chú: Đây là boilerplate tổng quát. Điều chỉnh chi tiết (tooling, state lib, bundler) theo nhu cầu đội và constraints hạ tầng.
