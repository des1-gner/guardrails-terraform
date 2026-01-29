output "guardrail_id" {
  description = "The ID of the created Bedrock guardrail"
  value       = aws_bedrock_guardrail.langchain_guardrail.guardrail_id
}

output "guardrail_arn" {
  description = "The ARN of the created Bedrock guardrail"
  value       = aws_bedrock_guardrail.langchain_guardrail.guardrail_arn
}

output "guardrail_version" {
  description = "The version of the guardrail"
  value       = aws_bedrock_guardrail.langchain_guardrail.version
}

output "guardrail_status" {
  description = "The status of the guardrail"
  value       = aws_bedrock_guardrail.langchain_guardrail.status
}

output "created_at" {
  description = "Unix epoch timestamp when the guardrail was created"
  value       = aws_bedrock_guardrail.langchain_guardrail.created_at
}