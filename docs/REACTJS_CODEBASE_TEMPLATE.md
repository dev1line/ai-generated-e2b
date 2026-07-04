# ReactJS Codebase Template

Mục tiêu: cung cấp bộ khởi tạo (starter) cho dự án ReactJS cùng hướng dẫn triển khai nhanh.

1. Cấu trúc thư mục đề xuất

- /public - static assets
- /src
  - /components - components tái sử dụng
  - /pages - trang (if using router)
  - /hooks - custom hooks
  - /utils - utilities và helpers
  - /services - API clients
  - /styles - global styles, theme
  - index.js / main.jsx - entry point
- package.json
- .env.example
- README.md

2. Nội dung package.json (gợi ý)

- react, react-dom
- bundler: Vite (recommended) hoặc Create React App
- lint: ESLint + Prettier
- testing: Vitest / Jest + React Testing Library

3. Commands cơ bản

- dev: khởi động dev server
- build: build production
- preview: preview production build
- lint: chạy eslint
- test: chạy test

4. Environment

- .env.example ghi các biến cần thiết (REACT_APP_API_URL, etc.)

5. CI/CD

- Thiết lập workflow để chạy lint/test/build trên push/PR

6. Hướng dẫn nhanh

- Cài đặt: npm install hoặc yarn
- Chạy dev: npm run dev
- Build: npm run build

7. Vận hành

- Sử dụng Dockerfile nhẹ hoặc hosting tĩnh (Netlify, Vercel) cho SPA

8. Tiếp theo

- Thêm template component, global state (zustand / redux-toolkit), và pattern cho form (react-hook-form)
