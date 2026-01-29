# AWS Configuration
aws_region = "us-east-2"

# Guardrail Configuration
guardrail_name        = "langchain-guardrail"
guardrail_description = "Guardrail for LangChain Agents #AII-234"

# Messaging
blocked_input_messaging   = "Sorry, the model cannot answer this question."
blocked_outputs_messaging = "Sorry, the model cannot answer this question."

# Tags
tags = {
  Environment = "production"
  ManagedBy   = "terraform"
  Project     = "LangChain-Agents"
  TicketRef   = "AII-234"
  Owner       = "CloudOpsDev"
}