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

llm_chat2(){
  # --- Parse named arguments ---
  local base_url=""
  local api_key=""
  local model=""
  local system_prompt=""

  while [ $# -gt 0 ]; do
    case "$1" in
      --url)      base_url="$2";      shift 2 ;;
      --api-key)  api_key="$2";       shift 2 ;;
      --model)    model="$2";         shift 2 ;;
      --prompt)   system_prompt="$2"; shift 2 ;;
      --help|-h)
        echo "Usage: chatllm [OPTIONS] <question>"
        echo ""
        echo "Options:"
        echo "  --url URL        API base URL (env: OPENAI_BASE_URL)"
        echo "  --api-key KEY    API key (env: OPENAI_API_KEY)"
        echo "  --model MODEL    Model name (env: OPENAI_MODEL)"
        echo "  --prompt PROMPT  System prompt (env: CHATLLM_SYSTEM_PROMPT)"
        echo "  --help, -h       Show this help message"
        echo ""
        echo "Examples:"
        echo '  chatllm --model qwen3.6-flash "what is 1+1"'
        echo '  OPENAI_API_KEY=sk-xxx chatllm "hello"'
        return
        ;;

      -*)         echo "Error: unknown option: $1" >&2; return ;;
      *)          break ;;
    esac
  done

  # --- Fall back to environment variables (lower priority) ---
  base_url="${base_url:-${OPENAI_BASE_URL}}"
  api_key="${api_key:-${OPENAI_API_KEY}}"
  model="${model:-${OPENAI_MODEL}}"
  system_prompt="${system_prompt:-${OPENAI_DEFAULT_SYSTEM_PROMPT:-You are a helpful assistant.}}"

  # --- Validate required fields ---
  if [ -z "$base_url" ]; then
    echo "Error: --url or OPENAI_BASE_URL is required" >&2
    return
  fi
  if [ -z "$api_key" ]; then
    echo "Error: --api-key or OPENAI_API_KEY is required" >&2
    return
  fi
  if [ -z "$model" ]; then
    echo "Error: --model or OPENAI_MODEL is required" >&2
    return 
  fi

  # --- User query from first positional argument ---
  if [ -z "$1" ]; then
    echo "Error: please provide a question as the first argument" >&2
    return 
  fi
  local user_query="$1"

  # --- Build request (use jq if available, else manual JSON) ---
  local json_body
  if command -v jq >/dev/null 2>&1; then
    json_body=$(jq -n \
      --arg model "$model" \
      --arg sys "$system_prompt" \
      --arg usr "$user_query" \
      '{model: $model, messages: [{role: "system", content: $sys}, {role: "user", content: $usr}]}')
  else
    json_body="{
    \"model\": \"${model}\",
    \"messages\": [
      {
        \"role\": \"system\",
        \"content\": \"${system_prompt}\"
      },
      {
        \"role\": \"user\",
        \"content\": \"${user_query}\"
      }
    ]
  }"
  fi

  curl -s -X POST "$base_url" \
    -H 'Content-Type: application/json' \
    -H "Authorization: Bearer $api_key" \
    -d "$json_body"
}

