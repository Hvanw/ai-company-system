#include "llama_cpp_client.h"
#include <curl/curl.h>
#include <nlohmann/json.hpp>
#include <iostream>

using json = nlohmann::json;

LlamaCppClient::LlamaCppClient(Mode mode, const std::string& config) 
    : mode_(mode), llama_ctx_(nullptr) {
    
    if (mode_ == Mode::SERVER) {
        // Parse config để lấy server URL
        server_url_ = "http://localhost:8081";  // From config
    } else {
        // Initialize llama.cpp library
        model_path_ = config;  // Path to .gguf file
        // TODO: Load model với llama.cpp API
    }
}

std::string LlamaCppClient::generate(const std::string& prompt) {
    if (mode_ == Mode::SERVER) {
        return sendHttpRequest(prompt);
    } else {
        // TODO: Direct library call
        return "Not implemented yet";
    }
}

std::string LlamaCppClient::sendHttpRequest(const std::string& prompt) {
    CURL* curl = curl_easy_init();
    if (!curl) {
        throw std::runtime_error("Failed to initialize CURL");
    }
    
    // Prepare JSON payload
    json payload = {
        {"prompt", prompt},
        {"temperature", 0.7},
        {"max_tokens", 2048},
        {"stop", std::vector<std::string>{"</s>", "Human:", "Assistant:"}}
    };
    
    std::string payload_str = payload.dump();
    std::string response_data;
    
    // Setup CURL
    curl_easy_setopt(curl, CURLOPT_URL, (server_url_ + "/completion").c_str());
    curl_easy_setopt(curl, CURLOPT_POSTFIELDS, payload_str.c_str());
    
    struct curl_slist* headers = nullptr;
    headers = curl_slist_append(headers, "Content-Type: application/json");
    curl_easy_setopt(curl, CURLOPT_HTTPHEADER, headers);
    
    // Callback để nhận response
    curl_easy_setopt(curl, CURLOPT_WRITEFUNCTION, 
        +[](void* contents, size_t size, size_t nmemb, void* userp) -> size_t {
            ((std::string*)userp)->append((char*)contents, size * nmemb);
            return size * nmemb;
        });
    curl_easy_setopt(curl, CURLOPT_WRITEDATA, &response_data);
    
    // Perform request
    CURLcode res = curl_easy_perform(curl);
    curl_easy_cleanup(curl);
    curl_slist_free_all(headers);
    
    if (res != CURLE_OK) {
        throw std::runtime_error("CURL request failed: " + std::string(curl_easy_strerror(res)));
    }
    
    // Parse response
    json response = json::parse(response_data);
    return response["content"].get<std::string>();
}

bool LlamaCppClient::isAvailable() const {
    if (mode_ == Mode::SERVER) {
        // Ping server
        CURL* curl = curl_easy_init();
        if (!curl) return false;
        
        curl_easy_setopt(curl, CURLOPT_URL, (server_url_ + "/health").c_str());
        curl_easy_setopt(curl, CURLOPT_NOBODY, 1L);
        
        CURLcode res = curl_easy_perform(curl);
        curl_easy_cleanup(curl);
        
        return res == CURLE_OK;
    }
    return llama_ctx_ != nullptr;
}
