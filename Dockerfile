FROM gcc:12

WORKDIR /app

# Install dependencies
RUN apt-get update && apt-get install -y \
    cmake \
    make \
    git

# Copy source
COPY . .

# Build
RUN mkdir build && cd build && cmake .. && make

CMD ["./build/ai-company-system"]
