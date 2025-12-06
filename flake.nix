{
  description = "A very basic flake - following gemini 3.0 guide";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-25.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    # Home Manager (Matched to stable)
    home-manager = {
    	url = "github:nix-community/home-manager/release-25.11";
	inputs.nixpkgs.follows = "nixpkgs";
    };
    compose2nix = {
        url = "github:aksiksi/compose2nix";
        inputs.nixpkgs.follows = "nixpkgs";
    };
    #antigravity-nix = {
    #  url = "github:jacopone/antigravity-nix";
    #  inputs.nixpkgs.follows = "nixpkgs-unstable";
    #};
  };

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, compose2nix, ... }@inputs: 
    let
      system = "x86_64-linux";
      # 1. Create a custom variable for the unstable package set
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
	config.allowUnfree = true; # Allow unfree packages in unstable if needed
      };
    in
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        # Pass inputs to modules so you can use them if needed
	specialArgs = { inherit inputs; };
	modules = [
	  ./configuration.nix
	  # Home Manager Module
	  home-manager.nixosModules.home-manager
	  {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;

	    # 2. CRITICAL STEP: Pass 'pkgs-unstable' to Home Manager
	    home-manager.extraSpecialArgs = { inherit pkgs-unstable; };

	    home-manager.users.pokkew = import ./home.nix;
	  }
	  #{
          #  environment.systemPackages = [
          #    antigravity-nix.packages.x86_64-linux.default
          #  ];
          #}
          {
            environment.systemPackages = [
                  inputs.compose2nix.packages.x86_64-linux.default
            ];
          }
	];
      };
    };
}
