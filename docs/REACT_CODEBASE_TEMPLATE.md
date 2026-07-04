# ReactJS Codebase Template

Mục tiêu: cung cấp một template khởi đầu cho dự án ReactJS bao gồm cấu trúc thư mục, lệnh cơ bản và hướng dẫn triển khai.

1) Cấu trúc đề xuất

- /src
  - /components  # React components
  - /pages       # Page-level components (if using routing)
  - /hooks       # Custom hooks
  - /utils       # Utility functions
  - index.js     # Entry point
- /public        # Static files
- package.json
- README.md
- .gitignore

2) Lệnh cơ bản

- cài đặt: npm install hoặc yarn
- phát triển: npm start hoặc yarn start
- build: npm run build hoặc yarn build
- kiểm thử: npm test hoặc yarn test

3) Gợi ý config/CI

- Sử dụng ESLint + Prettier cho chuẩn code
- Thiết lập GitHub Actions để build và kiểm thử trên push/PR
- Triển khai: Netlify / Vercel / GitHub Pages tuỳ nhu cầu

4) Hướng dẫn khởi tạo nhanh

1. Clone repository
2. Chạy npm install
3. Chạy npm start để phát triển

5) Ghi chú

- Điều chỉnh cấu trúc theo quy mô dự án
- Thêm hướng dẫn môi trường (ENV) nếu cần

