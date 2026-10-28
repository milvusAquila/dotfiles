#!/bin/bash
#
# Keyboard layout
gsettings set org.gnome.desktop.input-sources sources "[('xkb', 'fr')]"
# Theme
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark'
gsettings set org.gnome.desktop.interface cursor-theme 'breeze_cursors'
# Night light
gsettings set org.gnome.settings-daemon.plugins.color night-light-temperature 3700
gsettings set org.gnome.settings-daemon.plugins.color night-light-enabled true


gsettings set org.gnome.desktop.privacy remember-recent-files false
gsettings set org.gnome.desktop.privacy remove-old-trash-files true
gsettings set org.gnome.desktop.search-providers disable-external true
# Inteface
gsettings set org.gnome.desktop.interface enable-hot-corners false
gsettings set org.gnome.desktop.interface clock-format '24h'
gsettings set org.gnome.desktop.interface clock-show-weekday true
gsettings set org.gnome.desktop.interface clock-show-seconds true
gsettings set org.gnome.settings-daemon.plugins.power ambient-enabled false
gsettings set org.gnome.desktop.wm.preferences audible-bell false

# Nautilus
gsettings set org.gnome.nautilus.list-view default-zoom-level 'small'
gsettings set org.gnome.nautilus.list-view use-tree-view true
gsettings set org.gnome.nautilus.preferences default-folder-viewer 'list-view'
gsettings set org.gtk.Settings.FileChooser show-hidden true

# Window managment
gsettings set org.gnome.desktop.wm.preferences button-layout ':minimize,maximize,close'
gsettings set org.gnome.shell favorite-apps \
    "['firefox.desktop', 'org.gnome.Nautilus.desktop',
    'org.gnome.Ptyxis.desktop', 'org.mozilla.Thunderbird.desktop',
    'org.gnome.Calculator.desktop', 'org.gnome.TextEditor.desktop',
    'org.zealdocs.zeal.desktop', 'anki.desktop',
    'com.github.flxzt.rnote.desktop', 'com.github.flxzt.rnote.desktop',
    'homebank.desktop', 'org.localsend.localsend_app.desktop']"
gsettings set org.gnome.desktop.wm.keybindings switch-windows "['<Alt>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-windows-backward "['<Shift><Alt>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications "['<Super>Tab']"
gsettings set org.gnome.desktop.wm.keybindings switch-applications-backward "['<Shift><Super>Tab']"
for i in {1..9}; do
    gsettings set org.gnome.shell.keybindings switch-to-application-"$i" "[]"
    gsettings set org.gnome.desktop.wm.keybindings switch-to-workspace-"$i" "['<Super>$i']"
    gsettings set org.gnome.desktop.wm.keybindings move-to-workspace-"$i" "['<Shift><Super>$i']"
done

key="org.gnome.settings-daemon.plugins.media-keys"
custom_key="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/"
gsettings set "$key" volume-step 5
gsettings set "$key" calculator "['<Super>c']"
gsettings set "$key" home "['<Super>e']"
gsettings set "$key" www "['<Super>z']"
gsettings set "$key" email "['<Super>t']"
gsettings set "$key" custom-keybindings "['${custom_key}custom0/', '${custom_key}custom1/', '${custom_key}custom2/', '${custom_key}custom3/', '${custom_key}custom4/']"
gsettings set "$key".custom-keybinding:"$custom_key"custom0/ name 'Ptyxis'
gsettings set "$key".custom-keybinding:"$custom_key"custom0/ command 'ptyxis --new-window'
gsettings set "$key".custom-keybinding:"$custom_key"custom0/ binding '<Super>r'
gsettings set "$key".custom-keybinding:"$custom_key"custom1/ name 'Ptyxis'
gsettings set "$key".custom-keybinding:"$custom_key"custom1/ command 'ptyxis --new-window'
gsettings set "$key".custom-keybinding:"$custom_key"custom1/ binding '<Super>Return'
gsettings set "$key".custom-keybinding:"$custom_key"custom2/ name 'Foot'
gsettings set "$key".custom-keybinding:"$custom_key"custom2/ command 'foot -m'
gsettings set "$key".custom-keybinding:"$custom_key"custom2/ binding '<Super>f'
gsettings set "$key".custom-keybinding:"$custom_key"custom3/ name 'Wifi'
gsettings set "$key".custom-keybinding:"$custom_key"custom3/ command '/home/maelien/.config/scripts/wifi.sh'
gsettings set "$key".custom-keybinding:"$custom_key"custom3/ binding '<Shift><Super>w'
gsettings set "$key".custom-keybinding:"$custom_key"custom4/ name 'Bluetooth'
gsettings set "$key".custom-keybinding:"$custom_key"custom4/ command '/home/maelien/.config/scripts/bluetooth.sh'
gsettings set "$key".custom-keybinding:"$custom_key"custom4/ binding '<Shift><Super>b'
gsettings set "$key" play "['Insert']"

gsettings set org.gnome.desktop.interface show-battery-percentage true
gsettings set org.gnome.desktop.input-sources xkb-options "['compose:caps']"
#gsettings set org.gtk.gtk4.settings.file-chooser sort-directories-first true

gsettings set org.gnome.Ptyxis use-system-font false
gsettings set org.gnome.Ptyxis font-name 'Monospace 10'
gsettings set org.gnome.Ptyxis audible-bell false
gsettings set org.gnome.Ptyxis.Shortcuts move-previous-tab '<Shift><Control>Tab'
gsettings set org.gnome.Ptyxis.Shortcuts move-next-tab '<Control>Tab'
