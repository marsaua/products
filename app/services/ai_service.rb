class AiService
    def self.search(query, products)
      products_context = products.map do |p|
        "ID: #{p.id}, Name: #{p.name}, Description: #{p.description}, Price: #{p.price}"
      end.join("\n")
  
        prompt = <<~PROMPT
            You are a strict product search assistant. 
            Here are the available products:
            #{products_context}
            
            User query: #{query}
            
            Rules:
            - Return ONLY IDs of products that CLEARLY match the query
            - Do NOT include products that are loosely related
            - If a product does not directly match, exclude it
            - Respond with ONLY a JSON array, nothing else
            - Example: [1, 3, 5]
            - If nothing matches: []
        PROMPT
        
      ask(prompt)  
    end
  
    def self.ask(prompt)
      conn = Faraday.new("https://api.groq.com") do |f|
        f.request :json
        f.response :json
      end
  
      response = conn.post("/openai/v1/chat/completions") do |req|
        req.headers["Authorization"] = "Bearer #{ENV['GROQ_API_KEY']}"
        req.body = {
            model: "llama-3.1-8b-instant",
          messages: [{ role: "user", content: prompt }]
        }
      end
        puts "GROQ RESPONSE: #{response.status}"
        puts "GROQ BODY: #{response.body.inspect}"    
  
      response.body.dig("choices", 0, "message", "content")
    end
  end