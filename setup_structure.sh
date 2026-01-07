#!/bin/bash

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BLUE}=== AI Company System - Project Structure Setup ===${NC}\n"

# Function to create directory if not exists
create_dir() {
    if [ ! -d "$1" ]; then
        mkdir -p "$1"
        echo -e "${GREEN}✓${NC} Created: $1"
    else
        echo -e "${YELLOW}○${NC} Exists:  $1"
    fi
}

# Function to create file if not exists
create_file() {
    if [ ! -f "$1" ]; then
        touch "$1"
        echo -e "${GREEN}✓${NC} Created: $1"
        if [ ! -z "$2" ]; then
            echo "$2" > "$1"
        fi
    else
        echo -e "${YELLOW}○${NC} Exists:  $1"
    fi
}

# Create main directories
echo -e "\n${BLUE}[1/8] Creating core directories...${NC}"
create_dir "src/core/orchestrator"
create_dir "src/core/state"
create_dir "src/core/communication"
create_dir "src/core/ai_interface"

echo -e "\n${BLUE}[2/8] Creating role directories...${NC}"
create_dir "src/roles/base"
create_dir "src/roles/level1"
create_dir "src/roles/level2"
create_dir "src/roles/level3"
create_dir "src/roles/level4"
create_dir "src/roles/level5"

echo -e "\n${BLUE}[3/8] Creating workflow directories...${NC}"
create_dir "src/workflows/feedback_loops"
create_dir "src/prompts/templates"
create_dir "src/parsers"
create_dir "src/storage/database/migrations"
create_dir "src/storage/cache"
create_dir "src/storage/file_storage"
create_dir "src/monitoring"
create_dir "src/api/rest/routes"
create_dir "src/api/rest/middleware"
create_dir "src/api/websocket"
create_dir "src/agile"

echo -e "\n${BLUE}[4/8] Creating config directories...${NC}"
create_dir "config/roles"
create_dir "config/models"
create_dir "config/workflows/custom_flows"
create_dir "config/environment"
create_dir "config/agile"

echo -e "\n${BLUE}[5/8] Creating data directories...${NC}"
create_dir "data/projects"
create_dir "data/templates"
create_dir "data/knowledge_base"

echo -e "\n${BLUE}[6/8] Creating test directories...${NC}"
create_dir "tests/unit/core"
create_dir "tests/unit/roles"
create_dir "tests/unit/workflows"
create_dir "tests/integration/end_to_end"
create_dir "tests/integration/role_interaction"
create_dir "tests/fixtures"
create_dir "tests/benchmarks"

echo -e "\n${BLUE}[7/8] Creating tools directories...${NC}"
create_dir "tools/scripts"
create_dir "tools/cli/commands"
create_dir "tools/debug"

echo -e "\n${BLUE}[8/8] Creating docs & examples directories...${NC}"
create_dir "docs/architecture/decision_records"
create_dir "docs/api"
create_dir "docs/guides"
create_dir "docs/examples"
create_dir "docs/diagrams"
create_dir "examples/todo_app/expected_output"
create_dir "examples/blog_platform/expected_output"
create_dir "third_party"

# Create essential files
echo -e "\n${BLUE}Creating essential files...${NC}"

# Core files
create_file "src/core/orchestrator/orchestrator.cpp"
create_file "src/core/orchestrator/message_router.cpp"
create_file "src/core/orchestrator/workflow_engine.cpp"
create_file "src/core/state/project_state.cpp"
create_file "src/core/communication/message.h"
create_file "src/core/ai_interface/ai_client.cpp"

# Role files
create_file "src/roles/base/ai_role.h"
create_file "src/roles/base/ai_role.cpp"
create_file "src/roles/level1/ceo_ai.cpp"
create_file "src/roles/level1/cto_ai.cpp"
create_file "src/roles/level2/product_owner_ai.cpp"
create_file "src/roles/level3/scrum_master_ai.cpp"
create_file "src/roles/level4/solution_architect_ai.cpp"
create_file "src/roles/level4/developer_ai.cpp"
create_file "src/roles/level4/qa_ai.cpp"
create_file "src/roles/level5/devops_ai.cpp"

# Workflow files
create_file "src/workflows/happy_path.cpp"
create_file "src/workflows/feedback_loops/technical_impediment.cpp"
create_file "src/workflows/feedback_loops/quality_issue.cpp"
create_file "src/workflows/feedback_loops/requirement_clarification.cpp"

# Prompt templates
create_file "src/prompts/templates/ceo_prompts.yaml"
create_file "src/prompts/templates/cto_prompts.yaml"
create_file "src/prompts/templates/po_prompts.yaml"
create_file "src/prompts/templates/sm_prompts.yaml"
create_file "src/prompts/templates/sa_prompts.yaml"
create_file "src/prompts/templates/dev_prompts.yaml"
create_file "src/prompts/templates/qa_prompts.yaml"
create_file "src/prompts/templates/devops_prompts.yaml"
create_file "src/prompts/prompt_loader.cpp"

# API files
create_file "src/api/rest/server.cpp"
create_file "src/api/rest/routes/project_routes.cpp"
create_file "src/api/websocket/ws_server.cpp"

# Agile files
create_file "src/agile/sprint_manager.cpp"
create_file "src/agile/backlog_manager.cpp"

# Config files
create_file "config/roles/role_hierarchy.yaml"
create_file "config/roles/role_permissions.yaml"
create_file "config/models/model_mapping.yaml"
create_file "config/models/model_config.yaml"
create_file "config/workflows/standard_flow.yaml"
create_file "config/app_config.yaml"
create_file "config/environment/development.yaml"
create_file "config/environment/staging.yaml"
create_file "config/environment/production.yaml"
create_file "config/agile/sprint_config.yaml"
create_file "config/agile/dod_dor.yaml"

# Knowledge base
create_file "data/knowledge_base/coding_standards.md"
create_file "data/knowledge_base/architecture_patterns.md"
create_file "data/knowledge_base/best_practices.md"

# Test files
create_file "tests/integration/end_to_end/simple_project_test.cpp"
create_file "tests/fixtures/sample_projects.json"

# Tools
create_file "tools/scripts/setup.sh"
create_file "tools/scripts/migrate_db.sh"
create_file "tools/cli/cli_main.cpp"
create_file "tools/debug/prompt_debugger.cpp"

# Documentation
create_file "docs/architecture/system_design.md"
create_file "docs/architecture/file_structure.md"
create_file "docs/architecture/workflow.md"
create_file "docs/architecture/data_flow.md"
create_file "docs/api/rest_api.md"
create_file "docs/api/websocket_api.md"
create_file "docs/guides/getting_started.md"
create_file "docs/guides/creating_prompts.md"
create_file "docs/guides/adding_new_roles.md"

# Examples
create_file "examples/todo_app/user_prompt.txt" "Build a simple TODO list REST API with CRUD operations"
create_file "examples/blog_platform/user_prompt.txt" "Create a blog platform with user authentication and post management"

# Root files
create_file "CMakeLists.txt" "cmake_minimum_required(VERSION 3.15)
project(AICompanySystem)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Add subdirectories
add_subdirectory(src)
add_subdirectory(tests)
add_subdirectory(tools)

# Main executable
add_executable(ai-company-system src/main.cpp)"

create_file ".gitignore" "# Build
build/
cmake-build-*/
*.o
*.a
*.so

# IDE
.vscode/
.idea/
*.swp
*.swo

# Data
data/projects/*/
*.log

# Config
config/models/model_config.yaml
*.secret

# OS
.DS_Store
Thumbs.db"

create_file "README.md" "# AI Company System

Hệ thống tự động xây dựng ứng dụng từ prompt bằng cách mô phỏng một công ty phần mềm với các AI agents.

## Quick Start

\`\`\`bash
# Setup structure
./setup_structure.sh

# Build
mkdir build && cd build
cmake ..
make

# Run
./ai-company-system --config ../config/app_config.yaml
\`\`\`

## Documentation

See \`docs/\` directory for detailed documentation."

create_file "CHANGELOG.md" "# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Added
- Initial project structure
- Core orchestrator system
- AI role definitions
- Agile workflow support"

create_file "LICENSE" "MIT License

Copyright (c) 2024

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the \"Software\"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE."

create_file "Dockerfile" "FROM gcc:12

WORKDIR /app

# Install dependencies
RUN apt-get update && apt-get install -y \\
    cmake \\
    make \\
    git

# Copy source
COPY . .

# Build
RUN mkdir build && cd build && cmake .. && make

CMD [\"./build/ai-company-system\"]"

create_file "docker-compose.yml" "version: '3.8'

services:
  ai-company-system:
    build: .
    volumes:
      - ./config:/app/config
      - ./data:/app/data
    ports:
      - \"8080:8080\"
    environment:
      - ENV=production"

# Create main.cpp
create_file "src/main.cpp" "#include <iostream>

int main(int argc, char* argv[]) {
    std::cout << \"AI Company System - Starting...\" << std::endl;
    
    // TODO: Initialize orchestrator
    // TODO: Load configuration
    // TODO: Start API server
    
    return 0;
}"

echo -e "\n${GREEN}✓ Project structure created successfully!${NC}"
echo -e "\n${BLUE}Next steps:${NC}"
echo "1. Review config files in config/"
echo "2. Add your AI API keys to config/models/model_config.yaml"
echo "3. Start implementing core components in src/"
echo "4. Run: mkdir build && cd build && cmake .. && make"
echo -e "\n${BLUE}Documentation:${NC}"
echo "- Architecture: docs/architecture/"
echo "- Guides: docs/guides/"
echo "- Examples: examples/"
