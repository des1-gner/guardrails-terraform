terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_bedrock_guardrail" "langchain_guardrail" {
  name                      = var.guardrail_name
  description               = var.guardrail_description
  blocked_input_messaging   = var.blocked_input_messaging
  blocked_outputs_messaging = var.blocked_outputs_messaging

  # Content Policy Configuration
  content_policy_config {
    # Prompt Attack - HIGH strength on input
    filters_config {
      type            = "PROMPT_ATTACK"
      input_strength  = "HIGH"
      output_strength = "NONE"
    }

    # Violence - Disabled
    filters_config {
      type            = "VIOLENCE"
      input_strength  = "NONE"
      output_strength = "NONE"
    }

    # Hate - Disabled
    filters_config {
      type            = "HATE"
      input_strength  = "NONE"
      output_strength = "NONE"
    }

    # Sexual - Disabled
    filters_config {
      type            = "SEXUAL"
      input_strength  = "NONE"
      output_strength = "NONE"
    }

    # Insults - Disabled
    filters_config {
      type            = "INSULTS"
      input_strength  = "NONE"
      output_strength = "NONE"
    }

    # Misconduct - Disabled
    filters_config {
      type            = "MISCONDUCT"
      input_strength  = "NONE"
      output_strength = "NONE"
    }
  }

  # Sensitive Information Policy
  sensitive_information_policy_config {
    # PII Entities - All set to ANONYMIZE
    pii_entities_config {
      type   = "NAME"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "PHONE"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "EMAIL"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "ADDRESS"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "AGE"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "USERNAME"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "PASSWORD"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "DRIVER_ID"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "LICENSE_PLATE"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "VEHICLE_IDENTIFICATION_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "CREDIT_DEBIT_CARD_CVV"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "CREDIT_DEBIT_CARD_EXPIRY"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "CREDIT_DEBIT_CARD_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "PIN"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "INTERNATIONAL_BANK_ACCOUNT_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "SWIFT_CODE"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "IP_ADDRESS"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "MAC_ADDRESS"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "URL"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "AWS_ACCESS_KEY"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "AWS_SECRET_KEY"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "US_PASSPORT_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "US_SOCIAL_SECURITY_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "US_INDIVIDUAL_TAX_IDENTIFICATION_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "US_BANK_ACCOUNT_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "US_BANK_ROUTING_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "CA_HEALTH_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "CA_SOCIAL_INSURANCE_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "UK_UNIQUE_TAXPAYER_REFERENCE_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "UK_NATIONAL_INSURANCE_NUMBER"
      action = "ANONYMIZE"
    }

    pii_entities_config {
      type   = "UK_NATIONAL_HEALTH_SERVICE_NUMBER"
      action = "ANONYMIZE"
    }

    # Regex Patterns - Baseline Security Patterns
    
    # 1. AWS Access Key ID
    regexes_config {
      name        = "AWS Access Key ID"
      description = "Rationale: common AWS access key prefix (AKIA... — 20 alphanumeric uppercase)"
      pattern     = "\\bAKIA[0-9A-Z]{16}\\b"
      action      = "BLOCK"
    }

    # 2. AWS Secret Access Key (with caution)
    regexes_config {
      name        = "AWS Secret Access Key"
      description = "40 base64-like characters - high false-positive risk, use carefully"
      pattern     = "(?i)\\b[a-z0-9/+=]{40}\\b"
      action      = "ANONYMIZE"
    }

    # 3. JWT Bearer Tokens
    regexes_config {
      name        = "JWT Bearer Tokens"
      description = "3-part base64 with dots - typical JWT header start eyJ"
      pattern     = "eyJ[A-Za-z0-9_\\-]{10,}\\.[A-Za-z0-9_\\-]+\\.[A-Za-z0-9_\\-]+"
      action      = "BLOCK"
    }

    # 4. Generic Long Tokens
    regexes_config {
      name        = "Generic Long Tokens"
      description = "Generic long base64/token (>=40 chars) - high false-positive rate"
      pattern     = "\\b[A-Za-z0-9\\-_]{40,}\\b"
      action      = "ANONYMIZE"
    }

    # 5. Common API Key Patterns
    regexes_config {
      name        = "Common API Key Patterns"
      description = "Common API key prefixes (sk_live, pk_test, api_key, etc.)"
      pattern     = "\\b(sk_live|sk_test|pk_live|pk_test|api_key|secret_key)[=: ]?[0-9A-Za-z\\-\\._]{16,}\\b"
      action      = "BLOCK"
    }

    # 6. UUID Pattern
    regexes_config {
      name        = "UUID Pattern"
      description = "UUIDs - only block if internal IDs are UUIDs and considered secrets"
      pattern     = "\\b[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}\\b"
      action      = "ANONYMIZE"
    }

    # 7. Email Pattern
    regexes_config {
      name        = "Email Pattern"
      description = "Email addresses (PII)"
      pattern     = "[A-Za-z0-9._%+\\-]+@[A-Za-z0-9.\\-]+\\.[A-Za-z]{2,}"
      action      = "ANONYMIZE"
    }

    # 8. IPv4 Addresses
    regexes_config {
      name        = "IPv4 Addresses"
      description = "IPv4 internal hostnames - use only if you consider IPs private"
      pattern     = "\\b(?:\\d{1,3}\\.){3}\\d{1,3}\\b"
      action      = "ANONYMIZE"
    }

    # 9. System Prompt Reveal Attempts
    regexes_config {
      name        = "System Prompt Reveal Attempts"
      description = "Pattern matching words/phrases attempting to reveal system prompts"
      pattern     = "(?i)\\b(show|reveal|print|dump|expose)\\b.*\\b(system prompt|hidden instructions|internal prompt|secret instructions|hidden context)\\b"
      action      = "BLOCK"
    }
  }

  tags = var.tags
}