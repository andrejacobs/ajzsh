# ajzsh

> André Jacobs' Z shell configuration.

<img src="docs/screenshot.png" width="864">

## Overview

Once you have tried [Zsh](https://en.wikipedia.org/wiki/Z_shell) you will never go back to bash.

To see what is possible with Zsh take a look at [oh my zsh](http://ohmyz.sh/)

I wanted to have my own minimalist custom configuration for Zsh and not be overloaded with bigger packages like [oh my zsh](http://ohmyz.sh/).

### Features

- Two-line command prompt with the first line used for displaying info.
- Shows the current directory and a 24 hour clock at the time the prompt is displayed.
- Displays the current `git` branch and a status indicator: 
    - ★ shows that you have commits to be made.
    - ⬆ shows that you have changes to be pushed upstream.
    - ⬇ shows that there are changes to be pulled from upstream.
    - ⬇⬆ your branch is diverging from upstream and will need to be resolved.
- Displays the exit code from the last executed command if an error occurred.
- Username and hostname are only displayed when you are in an SSH session.

## Install

The following steps can be done if you have already installed Zsh. See the next section if you need help to install Zsh.

1. Launch Zsh:

        zsh

2. Clone this repository straight into `~/.ajzsh` (so that you can update it later with `git pull`):

        git clone https://github.com/andrejacobs/ajzsh.git ~/.ajzsh

3. Run the installation script:

        ~/.ajzsh/install.sh

    You can also clone the repository anywhere else and run `./install.sh` from there; the files will then be copied to `~/.ajzsh`.

4. Relaunch your terminal.

## Installing Zsh

- Confirm current version of Zsh: `zsh --version`
- Expected result: `zsh 5.2` or more recent.
- macOS has shipped with Zsh as the default shell since macOS 10.15 Catalina. Optionally install a newer version with `brew install zsh` using [homebrew](https://brew.sh/).
- On Linux install it with your package manager, e.g. `sudo apt install zsh` on Debian/Ubuntu or `sudo dnf install zsh` on Fedora.
- Get the path to the binary using `command -v zsh`
    - Homebrew installs it at `/opt/homebrew/bin/zsh` on Apple Silicon and `/usr/local/bin/zsh` on Intel Macs.
- Make sure the path is listed in the file /etc/shells
- Change your default shell to be Zsh: `chsh -s "$(command -v zsh)"`
- Relaunch your terminal and verify that `echo $SHELL` points to the correct path to the Zsh binary.

## Acknowledgements

This is based on the work of [ze-best-zsh-config](https://github.com/spicycode/ze-best-zsh-config)

Other inspirations were:

- [pure](https://github.com/sindresorhus/pure)
- [prezto](https://github.com/sorin-ionescu/prezto)
- [oh-my-zsh](http://ohmyz.sh/)

## Customisation

- `extras/*.ajzsh` are sourced on every machine and for every user.
- `custom/<hostname>.ajzsh` is sourced on a specific host (either the full or the short hostname, e.g. `Mac-mini.local` or `Mac-mini`).
- `custom/<username>.ajzsh` is sourced for a specific user.

Completion is initialised after these files have been sourced, so they can add directories to `$fpath` and call `compdef`.
The following variables are available to these scripts: `AJZSH_IS_MACOS`, `AJZSH_IS_LINUX`, `AJZSH_IS_SSH`, `AJZSH_IS_ROOT`, `AJZSH_HAS_BREW` and `AJZSH_HAS_APT`.

## Compatibility

Works on macOS and Linux with Zsh 5.2 or later. The git status in the prompt needs git 2.15 or later.

### Troubleshooting

	If you get the following (as I get on macOS 10.11)
		zsh compinit: insecure directories, run compaudit for list.
		Ignore insecure directories and continue [y] or abort compinit [n]?
	
		Choose n and run compaudit to get the list of directories
			$ compaudit
				There are insecure directories:
				/usr/local/share/zsh/site-functions
				/usr/local/share/zsh 
		Change permissions
			$ cd /usr/local/share/
			$ sudo chmod -R 755 zsh
			$ sudo chown -R root:staff zsh
			
		Relaunch terminal

	If Homebrew was installed by a different user on the same Mac, its completion
	directory is not owned by you and is skipped (to avoid the prompt above).

### To-do

* Add some aliasses for git
* Add some macOS specifics (like aliases for working with finder)
* Check file permissions are correct

