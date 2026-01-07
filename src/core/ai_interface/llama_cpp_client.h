#ifndef LLAMA_CPP_CLIENT_H
#define LLAMA_CPP_CLIENT_H

#include <string>
#include <memory>
#include "ai_client.h"

class LlamaCppClient : public AIClient {
public:
    enum class Mode {
        SERVER,     // Gọi qua HTTP server
        LIBRARY     // Dùng library trực tiếp
    };

    LlamaCppClient(Mode mode, const std::string& config);
    ~LlamaCppClient();
    
    std::string generate(const std::string& prompt) override;
    bool isAvailable() const override;
    
private:
    Mode mode_;
    std::string server_url_;
    std::string model_path_;
    
    // HTTP request helper
    std::string sendHttpRequest(const std::string& prompt);
    
    // Direct library call (nếu dùng mode LIBRARY)
    void* llama_ctx_;  // llama_context pointer
};

#endif
