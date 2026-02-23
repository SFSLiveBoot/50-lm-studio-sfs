
: "${lbu:=/opt/LiveBootUtils}"
. "$lbu/scripts/common.func"

: "${latest_redir:=https://lmstudio.ai/download/latest/linux/x64?format=deb}"

latest_url() {
	curl -sfI "$latest_redir" | awk '/^[lL]ocation: /{print $2}' | tr -d '\r'
}

