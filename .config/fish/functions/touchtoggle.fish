function touchtoggle
    if [ "$TOUCH_ENABLED" = "true" ]
        set -U TOUCH_ENABLED "false"
        hyprctl keyword device[htix5288:00-347d:7640-touchpad]:enabled false
    else
        set -U TOUCH_ENABLED "true"
        hyprctl keyword device[htix5288:00-347d:7640-touchpad]:enabled true
    end
end
