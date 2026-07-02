llm_chat(){
  # Read from environment variables
  OPENAI_BASE_URL="${OPENAI_BASE_URL}"
  OPENAI_API_KEY="${OPENAI_API_KEY}"
  OPENAI_MODEL="${OPENAI_MODEL}"

  # Validate required variables
  if [ -z "$OPENAI_BASE_URL" ]; then
    echo "Error: OPENAI_BASE_URL is not set" >&2
    return
  fi
  if [ -z "$OPENAI_API_KEY" ]; then
    echo "Error: OPENAI_API_KEY is not set" >&2
    return
  fi
  if [ -z "$OPENAI_MODEL" ]; then
    echo "Error: OPENAI_MODEL is not set" >&2
    return
  fi

  # System prompt from environment, with fallback default
  OPENAI_DEFAULT_SYSTEM_PROMPT="${CHATLLM_OPENAI_DEFAULT_SYSTEM_PROMPT:-You are a helpful assistant.}"

  # User query from first positional argument
  if [ -z "$1" ]; then
    echo "Error: please provide a question as the first argument" >&2
    return
  fi
  USER_QUERY="$1"

  curl -s -X POST "${OPENAI_BASE_URL}" \
  -H 'Content-Type: application/json' \
  -H "Authorization: Bearer ${OPENAI_API_KEY}" \
  -d "{
    \"model\": \"${OPENAI_MODEL}\",
    \"messages\": [
      {
        \"role\": \"system\",
        \"content\": \"${OPENAI_DEFAULT_SYSTEM_PROMPT}\"
      },
      {
        \"role\": \"user\",
        \"content\": \"${USER_QUERY}\"
      }
    ]
  }"

}

