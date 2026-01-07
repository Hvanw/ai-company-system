# AI Company System

Hệ thống tự động xây dựng ứng dụng từ prompt bằng cách mô phỏng một công ty phần mềm với các AI agents.

## Ý tưởng

User đưa yêu cầu → Hệ thống AI phân tích, thiết kế, code, test, deploy → Output hoàn chỉnh

Mỗi AI đảm nhận 1 role trong công ty (CEO, PO, Dev, QA...) và làm việc theo quy trình Agile.

## Cấu trúc

```
src/
├── core/          # Orchestrator, state management, communication
├── roles/         # Các AI agents (CEO, PO, SM, SA, Dev, QA, DevOps)
├── workflows/     # Luồng xử lý (happy path, feedback loops)
├── prompts/       # Template prompts cho từng role
└── api/           # REST/WebSocket interface

config/            # Cấu hình roles, models, workflows
data/              # Dữ liệu runtime (projects, outputs)
docs/              # Chi tiết về architecture, workflow
tests/             # Unit, integration, end-to-end tests
```

## Workflow

```
User Request
    ↓
CEO/CTO AI → Strategic direction
    ↓
PO AI → User stories + priorities
    ↓
SM AI → Sprint planning + task breakdown
    ↓
SA AI → Architecture design
    ↓
Dev AI → Implementation
    ↓
QA AI → Testing & validation
    ↓
DevOps AI → Deployment
    ↓
Output to User
```

## Quick Start

```bash
# Build
mkdir build && cd build
cmake ..
make

# Run
./ai-company-system --config ../config/app_config.yaml

# Test với example
./ai-company-system --input ../examples/todo_app/user_prompt.txt
```

## Cấu hình

Chỉnh sửa `config/app_config.yaml`:
- API keys cho AI models
- Role assignments
- Workflow rules
- Output preferences

## Tech Stack

- C++ 17+
- CMake
- JSON/YAML parsing
- HTTP/WebSocket
- AI APIs (Claude, GPT, etc.)

## Documentation

- [Architecture](docs/architecture/system_design.md) - Chi tiết thiết kế hệ thống
- [Workflow](docs/architecture/workflow.md) - Luồng xử lý chi tiết
- [File Structure](docs/architecture/file_structure.md) - Giải thích cấu trúc thư mục
- [Adding Roles](docs/guides/adding_new_roles.md) - Hướng dẫn thêm role mới

## Examples

Xem thư mục `examples/` để biết cách sử dụng:
- `todo_app/` - Ứng dụng đơn giản
- `blog_platform/` - Ứng dụng phức tạp

## License

MIT
