{
  description = "My NixOS Machines Configuration";

  inputs = {
    nixpkgs = {
      #url = "github:NixOS/nixpkgs/nixos-unstable";
      url = "github:NixOS/nixpkgs/nixos-26.11";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # agenix, encrypt decrypt sensitive data
    ragenix = {
      url = "github:yaxitech/ragenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    microvm = {
      url = "github:microvm-nix/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agentvm = {
      url = "github:judiantara/agentvm";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.microvm.follows = "microvm";
    };

#     mms = {
#       url = "github:mkaito/nixos-modded-minecraft-servers";
#       inputs.nixpkgs.follows = "nixpkgs";
#     };
  };

  outputs = { self, nixpkgs, ... }@inputs:
  let
    systemModules = [
      inputs.disko.nixosModules.disko
      inputs.ragenix.nixosModules.default
    ];

    containerModules = [
      inputs.ragenix.nixosModules.default
    ];

    cloudjumper  = systemModules ++ [ ./modules/cloudjumper  ];
    fern         = systemModules ++ [ ./modules/fern         ];
    hookfang     = systemModules ++ [ ./modules/hookfang     ];
    meatlug      = systemModules ++ [ ./modules/meatlug      ];
    rumbletail   = systemModules ++ [ ./modules/rumbletail   ];
    skullcrusher = systemModules ++ [ ./modules/skullcrusher ];
    stormfly     = systemModules ++ [ ./modules/stormfly     ];
    talonwhip    = systemModules ++ [ ./modules/talonwhip    ];
    tigress      = systemModules ++ [ ./modules/tigress      ];
    toothless    = systemModules ++ [ ./modules/toothless    ];
    windwalker   = systemModules ++ [ ./modules/windwalker   ];

    doomhorn     = containerModules ++ [ ./modules/doomhorn   ];
    hasufel      = containerModules ++ [ ./modules/hasufel    ];
    razorback    = containerModules ++ [ ./modules/razorback  ];
    seiryu       = containerModules ++ [ ./modules/seiryu     ];
    shadowfax    = containerModules ++ [ ./modules/shadowfax  ];
    shenlong     = containerModules ++ [ ./modules/shenlong   ];
    windfola     = containerModules ++ [ ./modules/windfola   ];
  in {
    nixosModules = {
      cloudjumper  = cloudjumper;
      doomhorn     = doomhorn;
      fern         = fern;
      hasufel      = hasufel;
      hookfang     = hookfang;
      meatlug      = meatlug;
      razorback    = razorback;
      rumbletail   = rumbletail;
      seiryu       = seiryu;
      shadowfax    = shadowfax;
      shenlong     = shenlong;
      skullcrusher = skullcrusher;
      stormfly     = stormfly;
      talonwhip    = talonwhip;
      tigress      = tigress;
      toothless    = toothless;
      windfola     = windfola;
      windwalker   = windwalker;
    };

    templates = {
      cloudjumper = {
        path = ./machines/cloudjumper;
        description = "CloudJumper NixOS Machine Configuration";
      };
      fern = {
        path = ./machines/fern;
        description = "Fern NixOS Machine Configuration";
      };
      hasufel = {
        path = ./machines/hasufel;
        description = "Hasufel NixOS Machine Configuration";
      };
      hookfang = {
        path = ./machines/hookfang;
        description = "Hookfang NixOS Machine Configuration";
      };
      meatlug = {
        path = ./machines/meatlug;
        description = "Meatlug NixOS Machine Configuration";
      };
      rumbletail = {
        path = ./machines/rumbletail;
        description = "RumbleTail NixOS Machine Configuration";
      };
      shadowfax = {
        path = ./machines/shadowfax;
        description = "Shadowfax NixOS Machine Configuration";
      };
      skullcrusher = {
        path = ./machines/skullcrusher;
        description = "SkullCrusher NixOS Machine Configuration";
      };
      stormfly = {
        path = ./machines/stormfly;
        description = "StormFly NixOS Machine Configuration";
      };
      talonwhip = {
        path = ./machines/talonwhip;
        description = "Talonwhip NixOS Machine Configuration";
      };
      tigress = {
        path = ./machines/tigress;
        description = "Tigress NixOS Machine Configuration";
      };
      toothless = {
        path = ./machines/toothless;
        description = "Toothless NixOS Machine Configuration";
      };
      windfola = {
        path = ./machines/windfola;
        description = "Windfola NixOS Machine Configuration";
      };
      windwalker = {
        path = ./machines/windwalker;
        description = "WindWalker NixOS Machine Configuration";
      };
    };
  };
}
