sleep 5
waybar &
while true; do
  Y_POS=$(hyprctl cursorpos | awk -F',' '{print $2}' | tr -d ' ')
  if [ "$Y_POS" -gt 5 ]; then
    killall waybar
  fi
  if [ "$Y_POS" -lt 30 ]; then
    waybar &
    while [ "$Y_POS" -lt 30 ]; do
      sleep 0.2
      Y_POS=$(hyprctl cursorpos | awk -F',' '{print $2}' | tr -d ' ')
    done
  fi

  sleep 0.2
done
