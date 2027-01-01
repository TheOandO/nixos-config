{ config, pkgs, inputs, lib,  ... }:
{
	environment.systemPackages = with pkgs; [
		# for kde stuff
		kdePackages.dolphin
		kdePackages.ark
		kdePackages.kate
		kdePackages.ktexteditor
		kdePackages.konsole
		kdePackages.gwenview
		kdePackages.qtsvg
		kdePackages.kio
		kdePackages.kio-fuse
		kdePackages.kio-extras
		kdePackages.kio-admin
		kdePackages.kservice
		kdePackages.kcalc
		kdePackages.qtwayland
		kdePackages.kcoreaddons
		kdePackages.kiconthemes
		kdePackages.dolphin-plugins
		kdePackages.ffmpegthumbs
		kdePackages.krdp
		kdePackages.kimageformats # provides Qt plugins
		kdePackages.qtimageformats # provides optional image formats such as .webp and .avif
		kdePackages.kdeplasma-addons
		kdePackages.kfilemetadata
		kdePackages.qt6ct
		kdePackages.plasma-workspace
		kdePackages.plasma-desktop
		kdePackages.kde-cli-tools
		kdePackages.qtstyleplugin-kvantum
		kdePackages.kdegraphics-thumbnailers
		
		libsForQt5.qt5ct
		libsForQt5.qtstyleplugin-kvantum

		lmms-full
		kurve
		cava
	  	(python3.withPackages (ps: with ps; [
	    	websockets
	  	]))
		qt6.qtwebsockets
		
		desktop-file-utils
  		xdg-utils

		(bottles.override { removeWarningPopup = true; })
		inputs.freesmlauncher.packages.${pkgs.stdenv.hostPlatform.system}.default

		clinfo
		(fluent-icon-theme.override {
			colorVariants = [ "green" "orange" ];
		})
		(fluent-gtk-theme.overrideAttrs (old: {
		  installPhase = ''
		    bash install.sh \
		      --dest $out/share/themes \
		      --theme green orange \
		      --color dark \
		      --size standard
		  '';
		}))
		(import inputs.creamlinux-installer { inherit pkgs; })
		inputs.compose2nix.packages.x86_64-linux.default

		#virtualisation
# 		OVMFFull
# 		qemu
# 		dnsmasq
# 		edk2
# 		(writeShellScriptBin "qemu-system-x86_64-uefi" ''
# 			qemu-system-x86_64 \
# 			-bios ${pkgs.OVMFFull.fd}/FV/OVMF.fd \
# 			"$@"
# 		'')
# 		python313Packages.virt-firmware

	];

	programs = {
# 		hyprland = {
# 			enable = true;
# 			xwayland.enable = true;
# 			withUWSM = true;
# 		};
# 		virt-manager.enable = true;
	};
	virtualisation = {
		docker = {
			rootless = {
				enable = true;
				setSocketVariable = true;
			};
		};

# 		spiceUSBRedirection.enable = true;
# 		libvirtd = {
# 			enable = true;
# 			qemu = {
# 				package = pkgs.qemu_kvm;
# 				runAsRoot = true;
# 				swtpm.enable = true;
# 			};
#
# 		};
	};
}
