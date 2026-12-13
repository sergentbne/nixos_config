.PHONY: build-vm 

update:
	nix flake update --impure

build-vm:
	nixos-rebuild build-vm --flake .#workstation --impure

run-vm: build-vm
	./result/bin/run-workstation-vm

switch:
	sudo nixos-rebuild switch --flake .#workstation --impure

update-and-switch: update switch

