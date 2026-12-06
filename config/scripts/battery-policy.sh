# On battery: power-saver. On AC: performance. Only AC transitions (and startup)
# apply a profile, so a manual choice survives until the next plug event.
# The panel stays at 120 Hz: switching to 60 Hz on unplug is a full modeset that
# blanks the screen for a second.

online() {
	cat /sys/class/power_supply/ADP1/online 2>/dev/null || printf '1\n'
}

apply() {
	if [[ "$(online)" == "1" ]]; then
		echo "AC connected: performance profile"
		powerprofilesctl set performance || true
	else
		echo "On battery: power-saver profile"
		powerprofilesctl set power-saver || true
	fi
}

# upower reports every battery and peripheral update, several a minute. Act only
# when AC state changes, so a profile picked by hand survives until the next plug
# event.
last=""
check() {
	local now
	now="$(online)"
	[[ "$now" == "$last" ]] && return
	last="$now"
	apply
}

check
while read -r _; do
	check
done < <(upower --monitor)
