#include "model_manager.h"
#include "llama_cpp_client.h"
#include <yaml-cpp/yaml.h>

class ModelManager {
public:
    static ModelManager& getInstance() {
        static ModelManager instance;
        return instance;
    }
    
    std::shared_ptr<AIClient> getClientForRole(const std::string& role) {
        // Lazy load clients
        if (clients_.find(role) == clients_.end()) {
            clients_[role] = createClientForRole(role);
        }
        return clients_[role];
    }
    
private:
    ModelManager() {
        loadConfig("config/models/local_models.yaml");
    }
    
    void loadConfig(const std::string& path) {
        YAML::Node config = YAML::LoadFile(path);
        config_ = config;
    }
    
    std::shared_ptr<AIClient> createClientForRole(const std::string& role) {
        auto role_config = config_["models"][role];
        
        bool use_server = config_["local_inference"]["enabled"].as<bool>() &&
                         config_["local_inference"]["backend"].as<std::string>() == "llama_cpp_server";
        
        if (use_server) {
            std::string server_url = config_["local_inference"]["server_url"].as<std::string>();
            return std::make_shared<LlamaCppClient>(
                LlamaCppClient::Mode::SERVER, 
                server_url
            );
        } else {
            std::string model_path = role_config["model_path"].as<std::string>();
            return std::make_shared<LlamaCppClient>(
                LlamaCppClient::Mode::LIBRARY,
                model_path
            );
        }
    }
    
    YAML::Node config_;
    std::map<std::string, std::shared_ptr<AIClient>> clients_;
};
