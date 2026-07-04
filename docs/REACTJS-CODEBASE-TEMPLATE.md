# ReactJS Codebase Template

Mục đích: hướng dẫn khởi tạo và cấu trúc một project ReactJS mẫu để làm cơ sở phát triển.

## Mô tả tổng quan
File này mô tả cấu trúc thư mục, các lệnh thiết lập, best practices và gợi ý triển khai cho một codebase ReactJS giản đơn.

## Cấu trúc đề xuất
- /public
  - index.html
- /src
  - /components    # React components tái sử dụng
  - /pages         # Các trang (route targets)
  - /hooks         # Custom hooks
  - /services      # API calls, business logic
  - /styles        # Global styles, variables
  - App.jsx
  - index.jsx
- .env.example
- package.json
- README.md

## Thiết lập nhanh
1. Clone repo
2. Cài dependencies:
   - npm install
3. Chạy dev server:
   - npm start
4. Build production:
   - npm run build
5. Chạy linter / tests (nếu có):
   - npm test
   - npm run lint

## Best practices
- Sử dụng functional components + hooks
- Tách components nhỏ, có thể tái sử dụng
- Dùng một thư mục services cho API và business logic
- Lưu config môi trường trong .env, commit .env.example
- Thực hiện unit tests cho logic quan trọng

## CI / CD (gợi ý)
- Kiểm tra lint và test trên mỗi PR
- Dùng GitHub Actions để build và deploy (Netlify / Vercel / GH Pages)

## Mẫu package.json scripts (gợi ý)
```
{
  "scripts": {
    "start": "react-scripts start",
    "build": "react-scripts build",
    "test": "react-scripts test --env=jsdom",
    "lint": "eslint src --ext .js,.jsx"
  }
}
```

## Notes
- Tùy theo framework (CRA / Vite / Next.js) điều chỉnh scripts và cấu trúc.
- Đây là tài liệu khởi đầu để đồng bộ hóa cách tổ chức codebase React trong dự án.
