have() { command -v "$1" >/dev/null 2>&1; }

pkg_install() {
	if have yay; then
		yay -S --needed --noconfirm "$@"
	elif have paru; then
		paru -S --needed --noconfirm "$@"
	elif have pacman; then
		sudo pacman -S --needed --noconfirm "$@"
	elif have dnf; then
		sudo dnf install -y "$@"
	elif have port; then
		sudo port install "$@"
	elif have brew; then
		brew install "$@"
	elif have zypper; then
		sudo zypper install -y "$@"
	elif have apt; then
		sudo apt update
		sudo apt install -y "$@"
	else
		echo "no supported package manager found" >&2
		return 1
	fi
}

install_rustup() {
	if have rustup; then
		return 0
	fi

	if have pacman; then
		pkg_install rustup || return 1
		rustup default stable || return 1
	elif have brew; then
		pkg_install rustup || return 1
		export PATH="$(brew --prefix rustup)/bin:$PATH"
		rustup-init -y || return 1
		. "$HOME/.cargo/env"
	elif have port; then
		pkg_install rustup || return 1
		rustup-init -y || return 1
		. "$HOME/.cargo/env" # posix source = .
	else
		have curl || pkg_install curl || return 1
		curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y || return 1
		. "$HOME/.cargo/env"
	fi
}

install_rust() {
	pkg_install rust
}

setup_rust() {
	if have rustc || have cargo || have rustup || [ -x "$HOME/.cargo/bin/rustup" ]; then
		echo "rust already present, nothing to do"
		return 0
	fi

	echo "installing rustup..."
	if install_rustup; then
		return 0
	fi

	echo "rustup failed, falling back to rust..."
	install_rust
}

setup_rust
