{ config, lib, pkgs, ... }:
{
  imports = [
    ./dotfiles/btop.nix
    ./dotfiles/tmux.nix
    ./dotfiles/fish.nix
  ];
	home = {
		packages = with pkgs; [
			hello
		];

# This needs to actually be set to your username
		username = "duc";
		homeDirectory = "/home/duc";

# You do not need to change this if you're reading this in the future.
# Don't ever change this after the first build.  Don't ask questions.
		stateVersion = "26.05";
	};
}
