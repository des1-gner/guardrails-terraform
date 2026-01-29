variable "aws_region" {
  description = "AWS region where the guardrail will be created"
  type        = string
  default     = "us-east-2"
}

variable "guardrail_name" {
  description = "Name of the Bedrock guardrail"
  type        = string
  default     = "langchain-guardrail"
}

variable "guardrail_description" {
  description = "Description of the guardrail"
  type        = string
  default     = "Guardrail for LangChain Agents #AII-234"
}

variable "blocked_input_messaging" {
  description = "Message to return when the guardrail blocks a prompt"
  type        = string
  default     = "Sorry, the model cannot answer this question."
}

variable "blocked_outputs_messaging" {
  description = "Message to return when the guardrail blocks a model response"
  type        = string
  default     = "Sorry, the model cannot answer this question."
}

variable "tags" {
  description = "Tags to apply to the guardrail"
  type        = map(string)
  default = {
    Environment = "production"
    ManagedBy   = "terraform"
    Project     = "LangChain-Agents"
    TicketRef   = "AII-234"
  }
}