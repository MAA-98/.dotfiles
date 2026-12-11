# Set up 

## Initial Dev Setup

### Install dev tools:

Install basic developer tools:
```bash
xcode-select --install
```

### Clone .dotfiles:

```bash
cd ~
git clone https://github.com/MAA-98/.dotfiles
```

### Run minimal dock and stock apps:

```bash
cd ~/.dotfiles/scripts
chmod +x debloat_mac.sh
./debloat_mac.sh
```

### Install brew and Brewfile apps: 

```bash
chmod +x install_brew.sh
./install_brew.sh
```

### Symlink configs

```bash
chmod +x setup.sh
./setup.sh
```

## Suggested Next Steps

### System Settings

#### Rebind Caps Lock to Escape:
*System Settings>Keyboard>Keyboard Shortcuts…>Modifier Keys>Caps Lock Key>Escape*

#### Show pathnames in Finder:
*FinderMenu>View>Show Path Bar & Show Menu Bar*

#### Open new windows with cmd+n, not new tabs:
*System Settings>Desktop & Dock>Windows - Prefer tabs when opening documents>Never*

#### Add US keyboard
*System Settings>Keyboard>Input Sources>English>US*

#### Increase Lock Screen Timeout
*System Settings>Lock Screen>Turn display off on battery when inactive>For 10 mins*
*Turn display off on power adapter when inactive>For 20 mins*

#### Make hidden files automatically show in Finder: 

```bash
 defaults write com.apple.finder AppleShowAllFiles -bool true
killall Finder
```

### Authenticate to GitHub
Set up SSH keys and PATs and save to ~/.my_secrets.

