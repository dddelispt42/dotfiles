# shellcheck disable=2148
CACHEDIR="${XDG_CACHE_HOME:-$HOME/.cache}"
SSHDIR="$HOME/.ssh"
# pgrep exits 1 on no match; without 2>/dev/null that error lands on the terminal of every
# new shell. fd may not be installed at all - the same applies to it below.
if [ -z "$(pgrep -u "${UID:-$USER}" ssh-agent 2>/dev/null)" ]; then
	test -e "$CACHEDIR/sshagent.sh" && rm -f "$CACHEDIR/sshagent.sh"
	ssh-agent | grep -v echo >"$CACHEDIR/sshagent.sh"
	# shellcheck source=/home/heiko/.cache/sshagent.sh
	source "$CACHEDIR/sshagent.sh"
	for key in $(fd 'id_*' -a --exclude '*.pub' "$SSHDIR" 2>/dev/null); do
		# already added?
		if ! ssh-add -L | grep "$(awk '{print $2};' "${key}.pub")" >/dev/null; then
			# only load unencrypted keys
			if [ "$(wc -l "${key}" | awk '{print $1;}')" -lt "8" ]; then
				ssh-add "$key"
			fi
		fi
	done
fi
if [ -e "$CACHEDIR/sshagent.sh" ]; then
	# shellcheck source=/home/heiko/.cache/sshagent.sh
	source "$CACHEDIR/sshagent.sh"
fi

keyadd() {
	local selected
	if selected="$(for key in $(fd 'id_*' -a --exclude '*.pub' "$SSHDIR" 2>/dev/null); do if ! ssh-add -L | grep "$(awk '{print $2};' "$key.pub")" >/dev/null; then echo "$key"; fi; done | fzf -x -0)"; then
		echo "$selected" | while read -r line; do
			SSH_ASKPASS_REQUIRE=never ssh-add "$line"
		done
	fi
}
keyremove() {
	ssh-add -d "$(ssh-add -L | sed -e 's/.* //' | fzf -x)"
}
keynew() {
	ssh-keygen -t ed25519 -C "$(whoami)@$(cat /etc/hostname)-$(date -I)" -a 100
}
alias keylist="ssh-add -L"
