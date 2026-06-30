ghproxy(){
  #alias ghproxy='sed "s|https://github.com|https://gh-proxy.com/github.com|g" | xargs -I {}  -n1 curl -LO {}'
  echo "$@" | sed "s|https://github.com|https://gh-proxy.com/github.com|g" | xargs -I {}  -n1 curl -LO {}
}
