{
	description = "La configuracion del sistema";
	inputs = {
		nixpkgs = {
			url = "github:nixos/nixpkgs/nixos-unstable";
		};

		nix-flatpak = {
		  url = "github:gmodena/nix-flatpak/?ref=latest";
		};

		nixos-hardware = {
		  url = "github:NixOS/nixos-hardware/master";
		};
		
		nix-cachyos = {
		  url = "github:xddxdd/nix-cachyos-kernel/release";
		};

		};

	outputs ={ self, nixpkgs, nix-flatpak, nixos-hardware, nix-cachyos, ... }: {
		nixosConfigurations.Artemisa = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [ ./Personal_PC/HP-Victus.nix
			nix-flatpak.nixosModules.nix-flatpak
			nixos-hardware.nixosModules.common-cpu-intel
			nixos-hardware.nixosModules.common-pc-laptop
			nix-cachyos.nixosModules.cachyos-eac
			nix-cachyos.nixosModules.epic-eac
			{ nixpkgs.overlays = [ nix-cachyos.overlays.pinned ]; }
			 ];
		};
	};
}
