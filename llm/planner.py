import requests

class LLMPlanner:
    def __init__(self, cfg):
        self.ollama_url = cfg["ollama_endpoint"]

    def plan(self):
        prompt = "Given a WPA3 network with PMF enabled, suggest an attack sequence."
        res = requests.post(f"{self.ollama_url}/api/generate", json={"model":"llama3","prompt":prompt})
        print(res.json()["response"])
