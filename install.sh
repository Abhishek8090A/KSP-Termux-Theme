#!/bin/bash

# Color Setup
G='\e[1;32m'
R='\e[1;31m'
Y='\e[1;33m'
C='\e[1;36m'
W='\e[0m'

clear
echo -e "${C}=================================================${W}"
echo -e "${C}[+] KSP Cyber Security Theme Setup Started...${W}"
echo -e "${C}=================================================${W}"
sleep 2

# 1. System update and package installation
echo -e "\n${Y}[*] Updating system and installing required packages...${W}"
echo -e "${R}(This might take some time, please wait...)${W}"
pkg update -y && pkg upgrade -y
pkg install git zsh figlet ruby ncurses-utils wget -y

# 2. Installing Lolcat (for rainbow colors)
echo -e "\n${Y}[*] Installing Lolcat (for rainbow colors)...${W}"
gem install lolcat

# 3. Installing ZSH Plugins (Autosuggestions & Syntax Highlighting)
echo -e "\n${Y}[*] Installing Hacker Plugins...${W}"
rm -rf ~/.zsh
mkdir -p ~/.zsh
git clone https://github.com/zsh-users/zsh-autosuggestions ~/.zsh/zsh-autosuggestions
git clone https://github.com/zsh-users/zsh-syntax-highlighting ~/.zsh/zsh-syntax-highlighting

# 4. Setting up KSP Hacker Theme in .zshrc
echo -e "\n${Y}[*] Setting up KSP Hacker Theme...${W}"

cat << 'EOF' > ~/.zshrc
# Enable plugins
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
source ~/.zsh/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

clear
echo ""
# 3D KSP CYBER text
figlet -f slant "KSP CYBER" | lolcat
echo -e "\e[1;31m      [ SYSTEM PROTECTED BY KSP SECURITY ] \e[0m"
echo ""

# Hacker prompt
PROMPT=$'%F{red}┌─[%F{green}KSP_HACKER%F{red}]─[%F{cyan}%~%F{red}]\n└──> %F{green}$ %f'
EOF

# Auto-start ZSH when Termux opens
cat << 'EOF' > ~/.bashrc
exec zsh
EOF

# 5. Changing default shell to ZSH
echo -e "\n${Y}[*] Changing default shell to ZSH...${W}"
chsh -s zsh

echo -e "\n${G}=================================================${W}"
echo -e "${G}[+] KSP Theme Setup Completed Successfully!${W}"
echo -e "${G}=================================================${W}"
echo -e "${R}[!] Please completely close Termux and open it again to see the magic.${W}\n"
