#!/usr/bin/env zsh
# Installation script for ajzsh

# Directory containing this script, so that it can be run from anywhere
SOURCE_DIR=${0:A:h}

source "${SOURCE_DIR}/utils/terminal.ajzsh"
source "${SOURCE_DIR}/utils/banner.ajzsh"

clear
ajzsh_banner

printf "This is the installation process for $fg_bold[magenta]aj$fg_bold[green]zsh${reset_color}:\n\n"
printf " $fg_bold[magenta]*${reset_color} Files will be installed at ~/.ajzsh\n"
printf " $fg_bold[magenta]*${reset_color} Will backup and replace ~/.zshrc\n"
echo ''

# Confirm user want to continue
if ! ajzsh_confirmWithUser "$fg[yellow]Did you want to continue with the installation"; then
	>&2 echo "$fg[red]Installation was aborted.${reset_color}"
	exit 1
fi

# Determine paths
INSTALL_DIR=${HOME}/.ajzsh
ZSHRC_PATH=${ZDOTDIR:-${HOME}}/.zshrc

# Check if a copy of ajzsh already exists (and isn't this copy)
if [[ ${SOURCE_DIR} == ${INSTALL_DIR:A} ]]; then
	echo "Running from ${INSTALL_DIR}, no files need to be copied."
elif [[ -d ${INSTALL_DIR} ]]; then
	echo "$fg[yellow]It seems a copy of ajzsh already exists at ${INSTALL_DIR}.${reset_color}"
	if ! ajzsh_confirmWithUser "$fg[red]Did you want to override the existing install"; then
		>&2 echo "$fg[red]Installation was aborted.${reset_color}"
		exit 1
	fi	
fi

# Copy files to installation directory
if [[ ${SOURCE_DIR} != ${INSTALL_DIR:A} ]]; then
	echo "Installing files at ${INSTALL_DIR}"
	mkdir -p "${INSTALL_DIR}"
	cp -pR "${SOURCE_DIR}"/* "${INSTALL_DIR}/"
fi

# Check if .zshrc need to be backed up
if [[ -f "${ZSHRC_PATH}" ]]; then
	if ajzsh_confirmWithUser "$fg[yellow]Did you want to backup the existing ${ZSHRC_PATH}"; then
		# Timestamped, so that running the installer again never overwrites an older backup
		BACKUP_PATH="${ZSHRC_PATH}.$(date +%Y%m%d-%H%M%S).bak"
		cp "${ZSHRC_PATH}" "${BACKUP_PATH}"
		if [[ $? -eq 0 ]]; then
			echo "Made a backup to ${BACKUP_PATH}"
		else
			>&2 echo "$fg[red]Failed to make a backup, installation was aborted.${reset_color}"
			exit 1
		fi
	fi
fi

# Copy the .zshrc file
cp "${SOURCE_DIR}/templates/zshrc.ajzsh" "${ZSHRC_PATH}"
if ! [[ $? -eq 0 ]]; then
	>&2 echo "$fg[red]Failed to install ${ZSHRC_PATH}!${reset_color}"
	exit 1
fi

echo ''
echo "$fg_bold[green]Voila! Installation was a success.${reset_color}"
echo "$fg_bold[magenta]Please relaunch your terminal to confirm.${reset_color}"
