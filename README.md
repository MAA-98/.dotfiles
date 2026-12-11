# Set up 

## 0. From factory settings:

Install basic developer tools:
```bash
xcode-select --install
```

## 1. Clone .dotfiles

```bash
cd ~
git clone https://github.com/MAA-98/.dotfiles
```

## 2. Run debloat_mac.sh script

```bash
cd ~/.dotfiles/scripts
chmod +x debloat_mac.sh
./debloat_mac.sh
```

## 3. Install brew and Brewfile apps 

```bash
cd .dotfiles/scripts
chmod +x install_deps.sh
./install_deps.sh
```

## Run setup.sh script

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

#### Make hidden files automatically show in Finder: 

```bash
 defaults write com.apple.finder AppleShowAllFiles -bool true
killall Finder
```

#### Authenticate to GitHub
Set up SSH keys and PATs and save to ~/.my_secrets.

