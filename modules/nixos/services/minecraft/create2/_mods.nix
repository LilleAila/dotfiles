pkgs:
let
  inherit (pkgs) fetchurl;
in
pkgs.linkFarmFromDrvs "mods" (
  builtins.attrValues {
    # ==== Modrinth mods ====
    # (generated from mods.csv using generate.py)
    "Aeronautics: simulated copycats" = fetchurl {
      url = "https://cdn.modrinth.com/data/NYBH9vVY/versions/6zbD44Qe/sim_copycats-1.3.2.jar";
      sha512 = "ee11cfd6f3616effd4dc2ec5c5cb3532e4f5155eb0684c07976ca11bfc673e7844b3834360d389db74e225cff4934f5ab0bb550f09adcfb39726e98ce889689c";
    };

    # Using curseforce instead
    # "Alex's Delight" = fetchurl {
    #   url = "https://cdn.modrinth.com/data/iY124w4e/versions/1wR7GVQk/amcdelight-1.0.1-neoforge%2B1.21.1.jar";
    #   sha512 = "875dd0dd5c703128063e593e87ad3fd3191c428176f70ca8ebf31450661c1a1695bcc8f927e21afc41aa0976dbfec423dd71b4c9f625c591996449554e145614";
    # };

    "Alex's Mobs (Unofficial Port)" = fetchurl {
      url = "https://cdn.modrinth.com/data/EmNhnNnt/versions/KSgki4uc/alexsmobs-1.22.17.jar";
      sha512 = "9f57f20693bb187c54f6d68dc34592b87d0e55a5a4628ad097b0aa39afe165f4a834b83b6590d803e64bac0b1230a8f46369bfe45851a3cc964cf3d88f235277";
    };

    "Ametrin API" = fetchurl {
      url = "https://cdn.modrinth.com/data/MDff90bf/versions/NmNgA0OX/ametrin-1.21.1-1.2.3.jar";
      sha512 = "c583657ff5ab2124d341f832b541c80b4ccb314c4d87f266b4c1a031a264772b2f02d2c5a4703b641b76ee75926d3c570b6193e5d78f72dff10ab819675abae9";
    };

    "Architectury API" = fetchurl {
      url = "https://cdn.modrinth.com/data/lhGA9TYQ/versions/xGfBrBzj/architectury-13.0.12-neoforge.jar";
      sha512 = "286127f99708d1e2723e1dcc9104ebcab258f04db92040fc2394e5b7faf36d731ef3b84e592d94ec0d0f7f899eca84f806b1e012223da4894d4d8af5030ffe0f";
    };

    "Areas" = fetchurl {
      url = "https://cdn.modrinth.com/data/NWvsqJ2Z/versions/9eVnwLoS/areas-1.21.1-8.1.jar";
      sha512 = "3f26a88915c7210d92da88daa293132ec5a7c0ee591f5c594ba9613e471063a85e2abc23cb68ec2eb210549108b2299382e36d39bd142b9554bfd221f405cb40";
    };

    "Aquaculture" = fetchurl {
      url = "https://cdn.modrinth.com/data/Vl1uNAuy/versions/EVDXfAI9/Aquaculture-1.21.1-2.7.22.jar";
      sha512 = "f595a94cb5caf683ceebc01dc5265df934ecb0e6e0e01aec8934bc79193150eb198de56f9e5638561252cbc9a8f39ae3fcffdfe26cef72858c30c6e94dd24d2c";
    };

    "Aquaculture Delight" = fetchurl {
      url = "https://cdn.modrinth.com/data/U9GJqWrI/versions/VFpyJiVp/aquaculturedelight-1.2.0-neoforge-1.21.1.jar";
      sha512 = "ef13ec67b0af25a94015d5dcd7a549b3a7759026cd3689923b107e92700f09cc0826f0c98d22fdeef37f2f8d5f1219f6d6edabb5f026b5fec9d347b5e1c23231";
    };

    "Athena" = fetchurl {
      url = "https://cdn.modrinth.com/data/b1ZV3DIJ/versions/dJgL278E/athena-neoforge-1.21.1-4.0.6.jar";
      sha512 = "ab40a306a26ce834daae921a1e87768cd2538a4bfe27a4480f97af854084cc334e7416b1bd0b7583834a32a86951283f29fd4b1df7b98a967a6b26a3ec05e2cf";
    };

    "Azimuth API" = fetchurl {
      url = "https://cdn.modrinth.com/data/RpH8tmT1/versions/dxtZVosY/azimuth-1.4.10.jar";
      sha512 = "29d2ee1b146d91047bc265a4902d43c20a825005921aeb9c7c4e96be0ae880b1bc842ca5e2b9c607dc46bede744ab023dc5ba8876ac8892f06d3550637819349";
    };

    "BaguetteLib" = fetchurl {
      url = "https://cdn.modrinth.com/data/OfKzpbRU/versions/5RiJQA1Z/baguettelib-1.21.1-NeoForge-2.0.7.jar";
      sha512 = "1597bd4c6b610a3d9c2d01bacc94a34133b25ec0e3897771155a988cb0c6908289953f8f9ab86156ce8ad9b1dcf71751f1c10fabdc400b0cac0c4ea6b5c9e274";
    };

    "Better Library" = fetchurl {
      url = "https://cdn.modrinth.com/data/2x0ULgTj/versions/Tj8g4uLA/better_lib-neoforge-1.21.1-1.0.113.jar";
      sha512 = "21f6fa0d15c603a44468da04d5490910d706dea2553782a2f72ab516c834d37c8774d807b60ace0362c5350b4bcb842bc5fb7beb4c5ac93e864a522f2755e91f";
    };

    "Biomes O' Plenty" = fetchurl {
      url = "https://cdn.modrinth.com/data/HXF82T3G/versions/BtZKRp69/BiomesOPlenty-neoforge-1.21.1-21.1.0.14.jar";
      sha512 = "1569d9ed5b619f99d61a7cf1b2d886b278df2905b3ce9324f8e7a17c5c960312ec681cc06f1ad96644bde2cdc60440d8be9952f0ee0f84f7937210f46fbb21d7";
    };

    "Block Variants" = fetchurl {
      url = "https://cdn.modrinth.com/data/mjzL9n6c/versions/FoEC4xbN/block_variants-1.21.1-6.1.2.jar";
      sha512 = "c38dc1b731bdaf7c1990d82acaa81f74766da5479c7d4de9237f85060bd5b6146603b4ea7b88a73fe0ce89d22e11aeaf97921295f6d14b5d110f19c88ebc54fb";
    };

    "Block Variants - Biomes O' Plenty" = fetchurl {
      url = "https://cdn.modrinth.com/data/KOd7pM7X/versions/5i7xPP4X/block_variants_bop-1.21.1-1.0.3.jar";
      sha512 = "5f93a0871dc52b6138bc0816139b2c9e30b490ef2db33719f36af4c3b3c060e40adc17284eb7065cd184677b74fa03d96ad7eb0c5fa2d3fd96e590e20e7895ac";
    };

    "Bookshelf" = fetchurl {
      url = "https://cdn.modrinth.com/data/uy4Cnpcm/versions/1sdJl7J1/bookshelf-neoforge-1.21.1-21.1.81.jar";
      sha512 = "78d4577a8e8fbb241216968475dd73f5b9e5efeb7da802b18a4e6c290e49af6cb4a5676e9855d0d8ff3613f967812e4bd363bbb9196c17c954d19454f84b2214";
    };

    "Chipped" = fetchurl {
      url = "https://cdn.modrinth.com/data/BAscRYKm/versions/eqVowbGc/chipped-neoforge-1.21.1-4.0.2.jar";
      sha512 = "f3083b01267e7c674c4b42f45a317c93ee7723443cba2051fe5bc593638b533b0fe90699e2101661c934dff458eab693cce4e188533bfe977778c249563a2fa5";
    };

    "Citadel (Unofficial Port)" = fetchurl {
      url = "https://cdn.modrinth.com/data/XjY0RcQj/versions/mIylVpkN/citadel-1.21.1-2.7.6.jar";
      sha512 = "81fd425d8910da30d9ce130213e518ed3acf6d6b63c98396668126e17f99f4d8e17348de7f6147ed3639ca59a3d3d79e1f0d78937972732fda04b7ac8a886547";
    };

    "Cloth Config API (Fabric/Forge/NeoForge)" = fetchurl {
      url = "https://cdn.modrinth.com/data/9s6osm5g/versions/hKRoaPL6/cloth-config-15.0.166-neoforge.jar";
      sha512 = "4060291c22073df88e5f79e5f458dc9f3b98ac70d4ea4f13f18bf774a8b18edba7e4c2cb7d9a6ecde28e688164fac9d4e61296f1fc1df28ac80576337392e1ac";
    };

    "Clumps" = fetchurl {
      url = "https://cdn.modrinth.com/data/Wnxd13zP/versions/jo7lDoK4/Clumps-neoforge-1.21.1-19.0.0.1.jar";
      sha512 = "314d8d8e640d73041f27e0f3f2cad7aad8b4c77dbd7fb31700ef7760362261f77085eed5289555c725d99c3f47a114e7290cd608f39c9f0f12ef74958463bdcc";
    };

    "Collective" = fetchurl {
      url = "https://cdn.modrinth.com/data/e0M1UDsY/versions/hfalPvOI/collective-1.21.1-9.2.jar";
      sha512 = "45455cafb2be775d6e44dc79ad3dda6b30947754d8b73dae69338ec79361f38cc3095a64bbc2e0d61b4b6e05fa77b1c9705bd8562789bd3a5e751b6097892170";
    };

    "Concurrent Chunk Management Engine" = fetchurl {
      url = "https://cdn.modrinth.com/data/COlSi5iR/versions/VACgDPOc/c2me-neoforge-mc1.21.1-0.4.0-alpha.0.124.jar";
      sha512 = "ad5675893a856663659b4d73285d154615e6c1924fef0f52513e3f07895ba474e3629778087aa8ec0edcfd802c21ee773f6483397bde858ff30a2b62887b208b";
    };

    "Continents" = fetchurl {
      url = "https://cdn.modrinth.com/data/bQ5TJA1E/versions/bVXaqvWr/Continents_26.2_v1.1.14.jar";
      sha512 = "c6ce875302ae2dc7962480135af970e64e70c19f28fffb2bdabc6d7cb9ea832d36c9a31cd5a1a71346b95dd23c033843702f4688ca4f533f7890a5757bd3ec82";
    };

    "Copycats+ aeronautics weight" = fetchurl {
      url = "https://cdn.modrinth.com/data/wjpmYU1u/versions/wsXjRa7l/aerocopycats-1.1.1.jar";
      sha512 = "4f48c03a25a6f4ec022398cece20e5aa8d51f00951a0f568980e6e5419c1af2f12c8bb652500721afef119ecc455e4c5b1bc4bb7bef38d88846759f0e4c39e8c";
    };

    "Corpse" = fetchurl {
      url = "https://cdn.modrinth.com/data/WrpuIfhw/versions/SElnDbg1/corpse-neoforge-1.21.1-1.1.22.jar";
      sha512 = "22261271a46bdbbf8b27bf34304abe69561612d5c3b56947170910948426566b812b3f72153880b64a223fff5858b5ae1e8290d46deb9271ecf6dc88b0ba3f9b";
    };

    "Corpse x Curios API Compat" = fetchurl {
      url = "https://cdn.modrinth.com/data/pJGcKPh1/versions/hTWoiitP/corpsecurioscompat-1.21.1-NeoForge-4.2.1.jar";
      sha512 = "4f6d25bc63d3881ef77ee2adc0d5e776c85707be301b41e7a41c324389e4c9f2ccde144f5904617d2bb072016d63cc2633e0781a1b0607d6f2a6062fb7e3e848";
    };

    "CraftTweaker" = fetchurl {
      url = "https://cdn.modrinth.com/data/Xg35A4rS/versions/BVOSHJwc/CraftTweaker-neoforge-1.21.1-21.0.38.jar";
      sha512 = "2534b0914b3323799410dc246c10376e8172f4f01694094831f9beacd202d4244e6cf788a5dfcad09608977df2afdacd2704bdd96e49eb36c9cc0d75ea42fef1";
    };

    "Create" = fetchurl {
      url = "https://cdn.modrinth.com/data/LNytGWDc/versions/UjX6dr61/create-1.21.1-6.0.10.jar";
      sha512 = "11cc8fc049d2f67f6548c7abfada6b82a3adb5c7ca410a742de04bbca76e03862c518721b88d806f6e6d768a4d68531fdb903a85859b25d1484d550cc7bafd4b";
    };

    "Create  Deep Seas [BETA]" = fetchurl {
      url = "https://cdn.modrinth.com/data/mva5q4qZ/versions/ZL3n46XL/create_submarine-3.4.8.jar";
      sha512 = "5e573aee265da263ddf183dc809c5ccb4fdd2b9d66663ba1edde17df8152ee3cae65d7c89f756282bdf4bdce4d87c607df8eeccd20354a069aef95ca3ee2e6c7";
    };

    "Create Aeronautics" = fetchurl {
      url = "https://cdn.modrinth.com/data/oWaK0Q19/versions/demX2roU/create-aeronautics-bundled-1.21.1-1.3.3.jar";
      sha512 = "e28026fd6447b997f2c9b81c1d939094cf26c5c8572c6194b65282106f17257729efaecec670d0f2c84c6d7b2160102b08abb4e5822cf0fc01a4f4c74e5640a8";
    };

    "Create Aeronautics x Curios API Compat" = fetchurl {
      url = "https://cdn.modrinth.com/data/XdeUdp2p/versions/vE0e9VSi/createaeronauticscurios-neoforge-1.21.1-2.3.jar";
      sha512 = "8a95c0fb08e85b9e0696765fcb9c18991bede5567a314711a166ee85f55d9f70e3c66374566cc74de658cf526f1468f3fe6e878033069cf5656a9ff066dbc8e1";
    };

    "Create Aeronautics: Automated Logistics" = fetchurl {
      url = "https://cdn.modrinth.com/data/73ZXeRfx/versions/ESwTkggq/create_aeronautics_automated_logistics-0.7.0.jar";
      sha512 = "7a3e7e2942bf076e545dc7abf258b0e014244bf14aae84134f31d4e27b8d50da525ff41d23eaebcd24483c6f1206f269931038b18e7be04606fccc6c752ef103";
    };

    "Create Aeronautics: Compatibility" = fetchurl {
      url = "https://cdn.modrinth.com/data/aLVC5usA/versions/j10zlI9h/aeronauticscompat-1.1.3.jar";
      sha512 = "405b7d581a967181c9de1289e0e6b2469b510e5a486cef5225f8b64cbdec37bd7786f9d598ef29b26587d5f7a390823708552bab6ab0163c7bae36a29d5e77fc";
    };

    # "Create Aeronautics: Gadgets & Gizmos" = fetchurl {
    #   url = "https://cdn.modrinth.com/data/Sza3GgEL/versions/5qRPqMbp/gadgets-and-gizmos-bundled-2.2.3.jar";
    #   sha512 = "ad3f7dd1aa430f01d0a35d4d0afd0241deb53e66140b582a92f30750e390ba97bd373c2af8c9fee66c821928d86daa0d2fb577e2f60b956aab17f8c761e2e412";
    # };

    "Create Aeronautics: Gadgets & Gizmos" = fetchurl {
      url = "https://cdn.modrinth.com/data/Sza3GgEL/versions/w3qG0M47/gadgets-and-gizmos-bundled-2.2.4.jar";
      sha512 = "fea955b19d45bc977a8b75805dce31825475b6ea243e7eb15b51c7fdde4d60c348077f5378f3b9eb34de804bb2af3f038b4e24ad2f7b423101b5756cdb41b649";
    };

    "Create Aeronautics: Transmission & Linkage" = fetchurl {
      url = "https://cdn.modrinth.com/data/Y1dq5ioE/versions/WoUjC6d4/create_aeronautics_transmission_linkage-0.2.9.jar";
      sha512 = "da593d7462f100abe6b5ce2ddb661228433890dda1c66d87cbf0eff4f97637c102cd9f12be1d9e40e967e17b35a28d10a41fdfea571c2dc64be8d28eb2d5ace5";
    };

    "Create Big Cannons" = fetchurl {
      url = "https://cdn.modrinth.com/data/GWp4jCJj/versions/bOiDu0LS/createbigcannons-5.11.7%2Bmc.1.21.1.jar";
      sha512 = "24f414dfbb973a0f4d9c9b2aa059edc7bed4d23b4f39eb1f7d23a1d6b437e3b5d64cca6e4b85ff7eb2815743fa711d54ad652bffe96d1eb1234544716006440d";
    };

    "Create Crafts & Additions" = fetchurl {
      url = "https://cdn.modrinth.com/data/kU1G12Nn/versions/hsjVajlP/createaddition-1.7.2.jar";
      sha512 = "f3a3ddb5600189da818fc71ea659d17f0d1097c5ad664433eed400b3ecc67d0f9305b348e5b7c5fd872d7a6e51330c7158b3181e77192c576c205a74dd0298ff";
    };

    "Create Deco" = fetchurl {
      url = "https://cdn.modrinth.com/data/sMvUb4Rb/versions/qrcMVoBD/createdeco-2.1.3.jar";
      sha512 = "c536662f9d47ad57a37419165ded14835b23ad6c3e82a920298ecd7ee074244b0b6062ef9cc7ea4501ddd35919a840faccd7fc64e43eb8df31e12076681c3c0d";
    };

    "Create Encased" = fetchurl {
      url = "https://cdn.modrinth.com/data/hSSqdyU1/versions/tFR79nyG/Create%20Encased-1.21.1-1.10.1-fix1.jar";
      sha512 = "3d0b98164205c6621bf4f3cbbf9b56c232ab760dbc9ddeaa90401c4fb5afdcef4e6bfe69c4f797d3895ee7b4c82bf1b890cfe5923bc1c927b3f5ef5308b81af4";
    };

    "Create Propulsion: Simulated" = fetchurl {
      url = "https://cdn.modrinth.com/data/ApkoHNO9/versions/wejNGLcX/createpropulsion-2.1.jar";
      sha512 = "a5f71c53f3e030084f9e6362ce325524bc5c78e7e8fe8a66783fb4ead9a641f7f14d5b9ef88b70e2ba12b4974e48e0f0cbcfa09df04b717d7162184531e4ed2c";
    };

    "Create Railways Navigator" = fetchurl {
      url = "https://cdn.modrinth.com/data/Dq3STxps/versions/yutkbx5l/createrailwaysnavigator-0.10.1-beta%2Bmc1.21.1-neoforge.jar";
      sha512 = "a8382196254eb9ec60c2eaacdd7519c715e925222c4f938db0ebad18644a1e7e798b02605c81a19d3daff2ec5c63c0f0d018362002cd948f90f47c07e7a46ee5";
    };

    "Create Slice & Dice" = fetchurl {
      url = "https://cdn.modrinth.com/data/GmjmRQ0A/versions/D6mQaFRW/sliceanddice-4.3.4-neoforge.jar";
      sha512 = "18fc9c70d2958ad6a0e7106ca2a5659d664fe9d5001a02afbd0c7d6980749764fcd90203abb2b9c6d7b1c8e564e421be04dfca1aeb25974371d7deeabf4b96a3";
    };

    # "Create Train Parts" = fetchurl {
    #   url = "https://cdn.modrinth.com/data/h0bu4oDk/versions/KSmAPzBl/create_train_parts-0.7.0-1.21.1-6.0.10-281.jar";
    #   sha512 = "9284b4fbd94af348e390a20cc1723b218535961980440889be91c25986048761a425038e5d6979921152c655e585f77044c9a5d58c32847c0bb2d140420e146d";
    # };

    "Create Train Parts" = fetchurl {
      url = "https://cdn.modrinth.com/data/h0bu4oDk/versions/NAN106Pt/create_train_parts-0.7.1-1.21.1-6.0.10-281.jar";
      sha512 = "86b4d33f76aab9007b3aab6ba2a9825ac3e919d4a777bca1bb454c0be0380b73d9c45ffa2a52c12a7cc7aacc4785c202115743da2bd1eee9c0a3c81051d01d50";
    };

    "Create: Aero Cables" = fetchurl {
      url = "https://cdn.modrinth.com/data/AHTfty0S/versions/Wn81ihHo/aerocables-0.4.0.jar";
      sha512 = "3c4fc5ef77ca99c34b97a9249b4e5def572d9d9314c75b9a4105950486900582c2f2e1919f829e13de6231b5a8f2d885f6425de61aa93c892c9212addb2c2310";
    };

    "Create: Aeroworks" = fetchurl {
      url = "https://cdn.modrinth.com/data/P26k79kP/versions/6kk7ruR3/aeroworks-1.5.0.jar";
      sha512 = "d79435aaf9c8d8697d1cb5a95b2189ab00ac1387dcbcdc0fbd701a25a22678eba2107e55b8da47bf0089282280ee2b3ff36418d9d7bda744b210d5fa5f4ca697";
    };

    "Create: Better Villager (Fabric/Forge/NeoForge)" = fetchurl {
      url = "https://cdn.modrinth.com/data/kS90mr4y/versions/TXkrwOJQ/create_better_villagers-1.3.2.jar";
      sha512 = "3655f126663332ab96c2c18760bfed24f73a2419a6967352352078271953ad165227829b76180307675567a53f93a0af47c3dc29180a2321c8cb017ff4287bd1";
    };

    "Create: Bits 'n' Bobs" = fetchurl {
      url = "https://cdn.modrinth.com/data/T8bvmqVZ/versions/g9Lmjjc5/bits_n_bobs-2.3.5.jar";
      sha512 = "33aaa835f1b1774a2b2f14ed6015efdf47a5b3827e702814c651ccde08ef5fda7572f6734c3b0f136795b45972a153c8dfe330df708b6487e58e18a29c689cb8";
    };

    "Create: Blocks & Bogies" = fetchurl {
      url = "https://cdn.modrinth.com/data/j4ARnQwY/versions/nC19ZMKK/create_bb-1.0.8-1.21.1.jar";
      sha512 = "9f40b8c13f3acad65c479ae763c9cb1d27edf8c391746719409b72f01b1d7396a0d39db907fb7e5c3d97b57b24a27b6b5e2f16cc454c3d73e874dd30ec548e1b";
    };

    "Create: Central Kitchen" = fetchurl {
      url = "https://cdn.modrinth.com/data/btq68HMO/versions/qZxkZR8W/create-central-kitchen-2.6.2b.jar";
      sha512 = "d4d0a383b5288a7272392ae475d67bc947cd019bc627612bd01992f5ecd702bda078fe75302b83c9619eb26a754195e9ef5f2212cb200eef802bb7d49c255358";
    };

    "Create: Connected" = fetchurl {
      url = "https://cdn.modrinth.com/data/Vg5TIO6d/versions/nu0SRAzo/create_connected-1.3.4-mc1.21.1.jar";
      sha512 = "05dd0871ae5813b4cc395be5a667e93ffd85e50a86543744331257dd65ea9ba3b801486c557d1687bf114fe446e5265ab10fce606c499f25b313d8af561641f4";
    };

    "Create: Copper & Zinc" = fetchurl {
      url = "https://cdn.modrinth.com/data/aqYNR6rI/versions/1Z1LCW5Z/create_copper_and_zinc-2.0.0-neoforge-1.21.1.jar";
      sha512 = "c7aa3c1c35ff7aa232c0627fc9552b845f834c0319c24bf313539bac755c2f3e3a7454f34b7fd6114b7738598b3aaeb0018775914d3bcbc03f68b797060d3fa9";
    };

    "Create: Copycats+" = fetchurl {
      url = "https://cdn.modrinth.com/data/UT2M39wf/versions/zLlVJXf0/copycats-3.0.11%2Bmc.1.21.1-neoforge.jar";
      sha512 = "2487a341060483e670a9fe5f5b4994470c6a9b048c7be061451f859b1861eae4cd15dc75e693a4588942b7c07f56f67b689c8fc8a99de93cc8cf531536684c84";
    };

    "Create: Create O' Plenty (Create + Biomes O' Plenty Mod compat)" = fetchurl {
      url = "https://cdn.modrinth.com/data/HgWaxodv/versions/k7AAVyW3/CreateOPlenty-NeoForge-Create%2B6.0.7-3.0.jar";
      sha512 = "758ef597ea2f1767d6f7a17bc6ea43c3a441b15fb8ff48d2bdcf71a7168f28e903d19c47547ac7fda3a02cd7c324ea7baab8ead18593b17a3799ae15642d77ec";
    };

    "Create: Deployer API" = fetchurl {
      url = "https://cdn.modrinth.com/data/OZhUIuou/versions/XbXzZKZG/deployer-1.2.0.jar";
      sha512 = "a2597a2a311210d6ae39a34995a2e5a7116e1d5f5cce81bcd176bad7c9e10c70af7376c8bf58a92b894265877a5ec38c5a9a38170ff91d7186e37782025b95d5";
    };

    "Create: Diesel Generators" = fetchurl {
      url = "https://cdn.modrinth.com/data/ZM3tt6p1/versions/yzsE99E2/createdieselgenerators-1.21.1-1.3.16.jar";
      sha512 = "af43bdbceb4b3443833ee8e97ff7b516516c3bd785efb7e4fd6befb436f65964e53ead3bec77a45ef86ebb2d8057f9cd6c85fda2eff87707c2c7becd0e3c85fb";
    };

    "Create: Dragons Plus" = fetchurl {
      url = "https://cdn.modrinth.com/data/dzb1a5WV/versions/b0u9vk8C/CreateDragonsPlus-1.11.9.jar";
      sha512 = "43299e49afe7132515aa8ad545b8c9566d90f12cfb39456b3d6e1ebc8e03f05787fbc420e7cc9495df4d6b585d13e7a4c4c7385f82f20aeb829c9491b725af53";
    };

    "Create: Enchantment Industry" = fetchurl {
      url = "https://cdn.modrinth.com/data/JWGBpFUP/versions/L6VSDdC4/create-enchantment-industry-2.5.4b.jar";
      sha512 = "c3d8511f5eec5a4ec7240f69cf6952038d72d4e32b48a0ace7b10d729a4073c1181e6dbcb2f1a1841480e5fc7bc7da3833b8ed4793dd0c3cc057eb8ac488eb3d";
    };

    "Create: Escalated" = fetchurl {
      url = "https://cdn.modrinth.com/data/LyOBYG8Q/versions/vJ49zRJl/escalated-1.3.2%2Bmc.1.21.1.jar";
      sha512 = "6989262104ab83d79c14fef15a19c7bcdbfb46ef7659f3c41a8421df57c6754e3bd8ce20de37b9200bfb7cb84da0977001385cfa489803efc02273419f248429";
    };

    "Create: Extra Gauges" = fetchurl {
      url = "https://cdn.modrinth.com/data/6YJgomwt/versions/4cPNISPk/extra_gauges-2.3.0.jar";
      sha512 = "8b988307ee5dd2df6ac3c76573f4100a0775faff060b0eeba2bdc072169db1137ca53304fe76aee2441f1449ac0476584219b8643428d30d69171a739061f92a";
    };

    "Create: Integrated Farming" = fetchurl {
      url = "https://cdn.modrinth.com/data/9k1pAsfR/versions/3WTN4xaW/create-integrated-farming-1.4.4.jar";
      sha512 = "0c3dc2f79cb6f8f10c0b2eaf8dda384db4b22d775d7bdc8d9a18397dfa462f342e01e97972d3ba87de12771926f1f78709116da95d7321c94f321cd989a10546";
    };

    "Create: Interiors" = fetchurl {
      url = "https://cdn.modrinth.com/data/r4Knci2k/versions/gBrfZy6S/interiors-1.21.1-neoforge-0.6.1.jar";
      sha512 = "68b0d915e41fb0ce9d12a8c580d688a604770ded2b21e963058aa6d80cbc5661c481416d051a541395b5c79f461edcb658046e53cfcfb405179a450662ed01b5";
    };

    "Create: Linear Bearing" = fetchurl {
      url = "https://cdn.modrinth.com/data/ZTwCjE7O/versions/8SJdnoXS/linearbearing-1.3.5.jar";
      sha512 = "c9862f34cac34c09109dec8257056f88228d0d751cf1c4f57627eff4cecfecae4c6685f8a06786b7a17f6ed21164a285b4b7242fd68dba0e22d2ad53d35eed78";
    };

    "Create: Modern Train Parts" = fetchurl {
      url = "https://cdn.modrinth.com/data/YlOA6mdQ/versions/l2cuppxH/moderntrainparts-0.2.5-neoforge-mc1.21.1-cr6.0.10.jar";
      sha512 = "24714dd2ef837333bab65abe264f8fcd6d9341d7e61aea90cf2c430117e50fe85e749024af7f12016f326fa779fa16606c33cd588dc1cd060c374dc39230fc01";
    };

    "Create: Numismatics" = fetchurl {
      url = "https://cdn.modrinth.com/data/Jdbbtt0i/versions/kVi3TESX/CreateNumismatics-1.1.0%2Bneoforge-mc1.21.1.jar";
      sha512 = "f0a8e65828f4a36c500f4f2cad99dce89f4899711f3ebe4b8a691bf26a8be9ac8f83386507f87aaead712ab8c5f8a847cd06befb1927cb1f81de95f6cb6b7754";
    };

    "Create: Numismatics Utils" = fetchurl {
      url = "https://cdn.modrinth.com/data/8kRKVjUw/versions/m1OImld3/numismaticsutils-2.4-1.21.1.jar";
      sha512 = "dd0ce8e07697efeadc952f72b8a69b5354e2c21b5f69e587aed38f232201773914db6ecaddc25c3878c97b1addfda1b42238a1c9c3edb09d2e80697ef0def467";
    };

    "Create: Radars" = fetchurl {
      url = "https://cdn.modrinth.com/data/BLu2Yqfq/versions/ayKJWhGv/create_radar-5.1.3-1.21.1.jar";
      sha512 = "ec7901d75bf16ca6c1f0507840a0d8e65629e67940b4959401d776b68e45ef3c4e07c329a2507cb9ec70eb1ea4e1bbaf84435585e28e04acc40ce08f0313802a";
    };

    "Create: Threaded Trains" = fetchurl {
      url = "https://cdn.modrinth.com/data/RYJzdkDr/versions/ry1hvo4l/createthreadedtrains-neoforge-1.21.1-1.0.0.jar";
      sha512 = "93511d32e8c7484fdcfd90646d48f297ba3188788e0ea6412900be38ae6b82e69bc131bbb011519b52ac0728a7dfd531c0ac356a7935335c06f691ad20e38c69";
    };

    "Create: Tracks" = fetchurl {
      url = "https://cdn.modrinth.com/data/iPv9VoMI/versions/V4hhNZeU/tracks-neoforge-1.21.1-1.0.1.jar";
      sha512 = "4875d0e5f2e6561451341ea13d6f8edea0158971b851b7e8c2c2901f128c73ee9393d4615be9950f2bfe057e7e5121d460c30a23828290917658c9dee0cd3552";
    };

    "Create: Winery" = fetchurl {
      url = "https://cdn.modrinth.com/data/zBuk6egG/versions/mbnef0lU/create_winery-2.0.3-neoforge-1.21.1.jar";
      sha512 = "f27194287c41172e5f4f3c497c032537945f03e22b84993527b3efe3a6c60cf0371a7bc4121e0c7024ee0d3484d42e70996900d5d8b4b113135097120d4846ca";
    };

    "Curios API" = fetchurl {
      url = "https://cdn.modrinth.com/data/vvuO3ImH/versions/8lywiRts/curios-neoforge-9.6.1%2B1.21.1.jar";
      sha512 = "da2b98fac6c9c01cddbc37e35392f9ba4ef430b580549297bfbff2f04632d31b63da66f5db281e28bc7828f7a0f31672c0a71008ac8f2f530fe43e78ae0c4bc0";
    };

    "Deimos Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/WQaxNzFg/versions/HZWf6D78/deimos-1.21.1-neoforge-2.9.jar";
      sha512 = "5008054fe21199b7f6e9c65d91b31760e82968f5e2b5b4d12abfaedc75931363177bd7e3726a93c13ac14c432ea66b5c6a315fc9735e8cbc0aafdad3a76094ad";
    };

    "DragonLib" = fetchurl {
      url = "https://cdn.modrinth.com/data/sbIsGaOV/versions/GLpFIQD9/dragonlib-3.1.0-beta.2%2Bmc1.21.1-neoforge.jar";
      sha512 = "0345b052cc38f5e36e3a4fb174ff3a0350f28dcf0a36d88b436088cf2d46a3970c6e1fe82813acd62206cfc2710f9bd569781b78c25729dc8bc1e7793b8ec907";
    };

    "Easy CraftTweaker" = fetchurl {
      url = "https://cdn.modrinth.com/data/uFnl8Tqw/versions/HBsfFlr6/Easy_Tweaker-neoforge-1.21.1-1.0.5.jar";
      sha512 = "fe432200cb70b6b165e8f3014add385d049451ab5179ba54906598c9ef529871d6e92d6f523d4388331b0ccabc6dfd65537df3b25d21c7749335753c8ccfadd2";
    };

    "Eternal Nether" = fetchurl {
      url = "https://cdn.modrinth.com/data/s6R4jmL8/versions/wfHip7bI/EternalNether-v21.1.3-1.21.1-NeoForge.jar";
      sha512 = "9e01797c9af3b9c4083199342793990ca65e3af69806a886743ec69f7d6edb9123b33d4ad14ce3367be2537985af3585f56886c468fe3aa3af70982c590024d8";
    };

    "Farmer's Cutting: Biomes O' Plenty" = fetchurl {
      url = "https://cdn.modrinth.com/data/QWfaJXEc/versions/iCt2qwi3/farmers-cutting-biomes-o-plenty-2.0.0.jar";
      sha512 = "4d7858662524b9e7369c9266e1a5c2c0f6847d86aafe40db016cbd2cee729b9eaf2e3e482942e96992d1a57a173d5c7449774dc30f38a1531c364cad179d6e93";
    };

    "Farmer's Cutting: Twilight Forest" = fetchurl {
      url = "https://cdn.modrinth.com/data/DiojkUaV/versions/iPd8b6KU/farmers-cutting-twilight-forest-1.21.1-1.0.jar";
      sha512 = "6deb171d97c6db093024f4789e6b30f3e990a8e124fb130f2af2cae3f7fb9502d4e4bc2b2a55d58e459a95303258d7bf5b982bfb71965b5347bd84a38901e9ac";
    };

    "Farmer's Delight" = fetchurl {
      url = "https://cdn.modrinth.com/data/R2OftAxM/versions/XTVZDOol/FarmersDelight-1.21.1-1.3.4.jar";
      sha512 = "1f6f8796469f747cff36f477b4f589a3d69613882399f9ee7f86db36c7bca9aa4828731f43db15dc6c7f5a4c1bbe3d4092a232e8cef010b09cec0581848fda90";
    };

    "FerriteCore" = fetchurl {
      url = "https://cdn.modrinth.com/data/uXXizFIs/versions/x7kQWVju/ferritecore-7.0.3-neoforge.jar";
      sha512 = "19af89a2075bb10a63884fa853ebf84b02c79dc3242430ecdad056fd764fdcde367a7303276b329df01b0736e2ef264c5d80c7dc92c6aebd244f556a230bb417";
    };

    "Fusion (Connected Textures)" = fetchurl {
      url = "https://cdn.modrinth.com/data/p19vrgc2/versions/bMsje0Q7/fusion-1.3.17-neoforge-mc1.21.1.jar";
      sha512 = "1d7d353816c092b6eab640dc63c7a52615a71572cfecde593d3790b0b47160008b938f50955ff4308fceee67308badcdd215aa8936a1cf2388db0dec9015c986";
    };

    "GlitchCore" = fetchurl {
      url = "https://cdn.modrinth.com/data/s3dmwKy5/versions/S2TfWrZR/GlitchCore-neoforge-1.21.1-2.1.0.2.jar";
      sha512 = "7a009ed163d03536fdfaee7b37cb1ec3073204dffcb06a683369aa88da8dbc3780b0ac69d466bb32a3ad9394c97b698d0fda676e1b4dd4edfc50ac5aa2283c32";
    };

    "Horseman" = fetchurl {
      url = "https://cdn.modrinth.com/data/qIv5FhAA/versions/DIRZhymX/horseman-neoforge-1.21.1-1.5.15.jar";
      sha512 = "e41956a2b0f0e6f1ccd6078502799c11fab694546fea3ace4a2a8dfa1303e3ca89f70031ccfbc99bd6055389a37ce4ff9f597c46c3e79413b4be7213decfc43a";
    };

    "I'm sorry but the Elytra is in another End City" = fetchurl {
      url = "https://cdn.modrinth.com/data/xGmalenI/versions/ZgP8dEP9/NoElytrasMod-NeoForge-1.21.1-1.1.jar";
      sha512 = "2fdf6ca157d7542a70871b43493251e85d5976a95a608a33e583571b85f0afcc9fe0a991c0cab8ad88fe0bbaa4aa8203a1489ea934e755d8b7563f938ec75663";
    };

    "Jade 🔍" = fetchurl {
      url = "https://cdn.modrinth.com/data/nvQzSEkH/versions/j3kLnyzH/Jade-1.21.1-NeoForge-15.11.0.jar";
      sha512 = "c26cc015e2282eaad9e8810e78bbb418cdfeb4393734ef7bcfeafa8217769fdf297b03e11613457a34f06350f8ef6984c118dfb7324f8dd22a95cbc65db4ddf4";
    };

    "JourneyMap" = fetchurl {
      url = "https://cdn.modrinth.com/data/lfHFW1mp/versions/qolm27Hq/journeymap-neoforge-1.21.1-6.0.11.jar";
      sha512 = "0e8b530c9b3f9ef0bceb1b2fe2aff00c3d52b8bc1834e697f3bea926fc9d76463ed11f1ab15c6fc2ddcdb7e0010a3e9b7cb858bf56d811db768d318ff63ae7b5";
    };

    "Just Enough Items (JEI)" = fetchurl {
      url = "https://cdn.modrinth.com/data/u6dRKJwZ/versions/Eynzc0hl/jei-1.21.1-neoforge-19.76.1.484.jar";
      sha512 = "ba1534370217b888f4cec4381139029745ff99339fe8b0a787c10d9aa1544d178fa621766a26b01a4ea6503a249e1a3ae20275de5787aa107dff4ac007d9a9e8";
    };

    "Kotlin for Forge" = fetchurl {
      url = "https://cdn.modrinth.com/data/ordsPcFz/versions/9ZlVvei8/kotlinforforge-5.13.0-all.jar";
      sha512 = "64a26f73e3299ad09b350d3421e3f97a5ccd158d1936fb50fc57f3c88bf6fd33814568bf43a0886f79ada4be65d65d232d9e20a901833150ec5b89a01c46d459";
    };

    "KubeJS" = fetchurl {
      url = "https://cdn.modrinth.com/data/umyGl7zF/versions/GDXCpKlp/kubejs-neoforge-2101.7.2-build.381.jar";
      sha512 = "f8286f9f371d0c1fb2b37e56b1dbb359dcfc5a9064a7384cbf6722450f5b5a77f05f55688d7a338b500a6f49590d51e3d3541664dfc0296e50fe573a34e5a529";
    };

    "KubeJS Create" = fetchurl {
      url = "https://cdn.modrinth.com/data/T38eAZQC/versions/1qmcLagN/kubejs-create-neoforge-2101.3.1-build.18.jar";
      sha512 = "b2c3064a06f7a06aa479c38daa72fcf88e31e753cb16c53435690b2472f71acea49fe3fcab09a1e5d6fed88b289941f9ecf3f71ba9a7b8b84397cab2b8d9801d";
    };

    "Lithium" = fetchurl {
      url = "https://cdn.modrinth.com/data/gvQqBUqZ/versions/DDUrRVCA/lithium-neoforge-0.15.4%2Bmc1.21.1.jar";
      sha512 = "2735da2088b88a8bdcd4ad02a2b6fffbfd3925557cefd4fa54b5477dfb9e582ea7f521300c060f57dff1325dd21bff276b7333363ad3371ed6893e3de9eca9cd";
    };

    "Macaw's Holidays" = fetchurl {
      url = "https://cdn.modrinth.com/data/rH20L2Lp/versions/2mO9Xhpt/mcw-holidays-1.1.2-mc1.21.1neoforge.jar";
      sha512 = "439c93fe0a8ca363898b3d3d85e0413d7988927ae0a2716e2c4deed9a4097607087abc09a7dc60ac726d7cab9491d444e296ee57e5f0708ddb8951df2ac911a2";
    };

    "MezzConfig" = fetchurl {
      url = "https://cdn.modrinth.com/data/7tEfOcA7/versions/EhHegHg5/mezz_config-1.21.1-neoforge-0.7.4-standalone.jar";
      sha512 = "ed1f44d0e87f5a29b1f8af4b24a93346c5377ae01849d1ec3b5ff9017ea23c2325fd589a9b133b630be73c1fd255f64852f96827d938bc682b9d7ed3fc24cfc3";
    };

    "ModernFix" = fetchurl {
      url = "https://cdn.modrinth.com/data/nmDcB62a/versions/bxqTIGhS/modernfix-neoforge-5.28.0%2Bmc1.21.1.jar";
      sha512 = "360e6f10ca3c88c65d3a579a17990bb9a385221376948e69b07856f71400b283815b746b7e8c844a1cb53830a2bf34fb7d4f2f060fda46a8355f45b3a2b88d90";
    };

    "Moonlight Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/twkfQtEc/versions/JOhA6oZd/moonlight-1.21.1-3.5.0-neoforge.jar";
      sha512 = "fb33b378bb8fa9f24cd9ba93dbf41f4a948352761d2ffbbd86bca2e1d37124bd68bc9a37faf72eaeaa3884002fa294b5e0f36f2d05e8cf4c95179a2e4a9a90b4";
    };

    "More MobGriefing Options" = fetchurl {
      url = "https://cdn.modrinth.com/data/423SG4Jc/versions/ElBlQzD1/MoreMobGriefingOptions-1.21.1-3.0.2.jar";
      sha512 = "f06876b786c69d435a21185490aee56e5dd32df3b25931f96b7230afe95e1d3468c88db55f6e98e7adbfdd4f4822da7d83c6f1dd64d615ca4062f19e1c921115";
    };

    "Music Maker" = fetchurl {
      url = "https://cdn.modrinth.com/data/qQpWCN75/versions/g201f9kL/xercamusic-neoforge-1.21.1-2.0.0.jar";
      sha512 = "181a9ea4ea9e7101062cfeb22c99d8c37d697aca6ce71cde462ff3e386cb2fffc320fe92069c3e7a6d8e59c10605a5bca94326de465f21c392c543eb786bfee3";
    };

    "Nature's Compass" = fetchurl {
      url = "https://cdn.modrinth.com/data/fPetb5Kh/versions/nFniEtJV/NaturesCompass-1.21.1-3.4.0-neoforge.jar";
      sha512 = "5314b536bcb9a594a9cf2bbd46c82468d17e1559bd6c00da9d91e96c0814f50416799a011705f0d184bd731dac3f03dec009c76fea3d02b3556a6013f9649014";
    };

    "Not Enough Recipe Book [NERB]" = fetchurl {
      url = "https://cdn.modrinth.com/data/bQh7xzFq/versions/xYoXxIVs/nerb-neoforge-0.6.2.1%2B1.21.1.jar";
      sha512 = "d3cb9bd1190d57ca1b8d831903ab43ec76a4ea9ce12edc762de5a84ea28d326e11c3b9bc7bbc470554ec0ecc051b612c764c7368eeabd0bedcd746a37bd45c26";
    };

    "Paxi" = fetchurl {
      url = "https://cdn.modrinth.com/data/CU0PAyzb/versions/CLZfFbCx/Paxi-1.21.1-NeoForge-5.1.3.jar";
      sha512 = "ed6a33eb9a4ac6ce4dd0cd03a45aba6068536121ab89cd4040d8c53964d59a7a8ceaee2f3bae13a3df3813eaf8d4fc4f82883e28ac4577b53aa26b750a181699";
    };

    "Polymorph" = fetchurl {
      url = "https://cdn.modrinth.com/data/tagwiZkJ/versions/9yWvrF5o/polymorph-neoforge-1.2.0%2B1.21.1.jar";
      sha512 = "dce77fffebae80532fec39d35c9c8b5817ba756bb03569022cc0854a8a6cf1868690f91451b587bd60d813e8403b5de91adbc324796bc423ef28deecfb13c775";
    };

    "Prickle" = fetchurl {
      url = "https://cdn.modrinth.com/data/aaRl8GiW/versions/EE1FHDyD/prickle-neoforge-1.21.1-21.1.11.jar";
      sha512 = "154d42795ccf1f3e07714775cdb82fd5db17574319286ced13d86b0456b64e4cf5bb89ffbcbfcefce67b73ed0b83e4e2944e493d79d9a385ff9de23006ee7bf5";
    };

    "Puzzles Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/QAGBst4M/versions/kmN5PWk9/puzzleslib-v21.1.66-mc1.21.1%2Bneoforge.jar";
      sha512 = "d265016586d39d7e0ac63b064fcad6fd64df79ce885ae81aa1d7a51ba32b4c6849c4b3021b563667eb392599512fe193adfa52b40d99a101ab411dd0b5c5d484";
    };

    "Rechiseled" = fetchurl {
      url = "https://cdn.modrinth.com/data/B0g2vT6l/versions/khGc65S0/rechiseled-1.3.0-neoforge-mc1.21.jar";
      sha512 = "1d5e2c6e45641f6f9fb8277bc1454a3d119433dc203939cafe9a2fc30560847d2fc7e548395b17cb4c81e7179271466354fe8d907664aadd03518040246290e2";
    };

    "Rechiseled: Chipped" = fetchurl {
      url = "https://cdn.modrinth.com/data/ryYcxeeA/versions/UEdISMbk/rechiseled_chipped-2.0-1.21.1.jar";
      sha512 = "4cd04802d016f1751e5388f878954ad278a3f453e54b09354efc306ded7bbd99002f3db88fcf470d57c5e918e1486426a9014e7c9ed99ff4187276567615d4d0";
    };

    "Rechiseled: Create" = fetchurl {
      url = "https://cdn.modrinth.com/data/E6867niZ/versions/VnOezhJR/rechiseledcreate-1.1.1-neoforge-mc1.21.jar";
      sha512 = "ca77dea4dd3276105176578855b0ffd9f48256bed58701a86171b05db1116a29592871ca7d6d5acc9a023270a45654feb4ab7153026eb751d567e7bf892ca560";
    };

    "Reliable Recipes" = fetchurl {
      url = "https://cdn.modrinth.com/data/Hl4ARA1z/versions/sWMLwEgX/reliable_recipes-3.9.1%2B1.21.1-neoforge.jar";
      sha512 = "d982b6453662f835613064677415ca91b63665f79bf891593b754dfd9883d2fd0c998eaa5ceebb10fdf97323a83b1c0735b3876c9d4dfaa711ad8be6eb76ae76";
    };

    "Reliable Remover" = fetchurl {
      url = "https://cdn.modrinth.com/data/pLxsKvNt/versions/yZjD469w/reliable_remover-3.10.1%2B1.21.1-neoforge.jar";
      sha512 = "26cd6f776766e00a3d1b8140e8cacd7187bd9c5ef2fea990338ad376af9a8e84fac7fc159c612c2acf5a263dd86746c2fb7d2b6c596d8be9d35e3726da273b90";
    };

    "Reliable Replacer" = fetchurl {
      url = "https://cdn.modrinth.com/data/swDAEYpN/versions/ueDzQMXR/reliable_replacer-1.10.0%2B1.21.1-neoforge.jar";
      sha512 = "331c53acc7b3b544fabab2dadbb00f1332a82937593ffab7ba4c58be23a04fc6093056865444070800fe039798aa3846f3ac571d9a5fec648112675a19dd41df";
    };

    "Resourceful Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/G1hIVOrD/versions/x99nCLTm/resourcefullib-neoforge-1.21-3.0.12.jar";
      sha512 = "a9d20e345faa9bcb297bd95ac9524205834804d1bb13518397dd4f7f62b352b08c3339ee7f7870d3669078ceeb33d5c31ea527aecce4b31d62ec1ff7d8b562c8";
    };

    "Rhino" = fetchurl {
      url = "https://cdn.modrinth.com/data/sk9knFPE/versions/SqkDvOLG/rhino-2101.2.8-build.91.jar";
      sha512 = "e3d92f663bc07872a83b0a6474b30a75230e9f92a2844fd98da1842ec9a79712bcb7d8e76574cc11ae3aeceb47f2933c60ddd6cf41f3ad7027bd573623730945";
    };

    "Ritchie's Projectile Library" = fetchurl {
      url = "https://cdn.modrinth.com/data/B3pb093D/versions/hZ6B2Z0x/ritchiesprojectilelib-2.1.2%2Bmc.1.21.1-neoforge.jar";
      sha512 = "6d64c84505a5a8fbb96d106603065465c5a2314ec09636900c5c1a31014c12fa68f1a41e758313cbf0d6f95d9a1f53bd67339020f7d8db0e184c23f66aee0330";
    };

    "Sable" = fetchurl {
      url = "https://cdn.modrinth.com/data/T9PomCSv/versions/fg9dTRz9/sable-neoforge-1.21.1-2.0.6.jar";
      sha512 = "76d293ce751a01cb9c095a3659b0a41e03e005480bc9d76dfdc73ec7c2eabf7923740c7b077921d42616673c496cd5143569f2085ddcebe174fd91d81e2a04b8";
    };

    "ShatterLib | OctoLib" = fetchurl {
      url = "https://cdn.modrinth.com/data/RH2KUdKJ/versions/aIleBDMN/OctoLib-NEOFORGE-0.6.3.3%2B1.21.jar";
      sha512 = "f7b2b16890a5c4cc361f2b8352643d29a7608c57099136f27b3320bed0b90ec8013bc2a1ae20a165cf207f980b32557c7f770007fce44ea1cdae50b679478a8e";
    };

    "Simple Voice Chat" = fetchurl {
      url = "https://cdn.modrinth.com/data/9eGKb6K1/versions/1xbK8gcD/voicechat-neoforge-1.21.1-2.6.28.jar";
      sha512 = "65d9f51d263928a670d8dda07b0240d4463a57bb40acc9758921f7adbaa3b32c2963d9dd6fabbee13307a887bdba691f0b52761395f31d664fc5680fedc3ef2f";
    };

    "Sophisticated Backpacks" = fetchurl {
      url = "https://cdn.modrinth.com/data/TyCTlI4b/versions/vhkbiwCN/sophisticatedbackpacks-1.21.1-3.26.27.2292.jar";
      sha512 = "cfeccf7af77b0fa6143d7f6371e22f4eb0901d5b05e774bc59e31ffc2ab2463e392d685ee7d3b857bd546916f51b7a065152b4bb1c7420d8ec1a9935e7cc0afc";
    };

    "Sophisticated Core" = fetchurl {
      # Incorrect version in csv
      url = "https://cdn.modrinth.com/data/nmoqTijg/versions/MeaGiakb/sophisticatedcore-1.21.1-1.5.51.2541.jar";
      sha512 = "e12b8815b7f29e917c13556f8a8aad852cbb9512463ae7c2ac5171bce8d41935c76a39d4531a67c8ee12ba469c2b4f219343b2363f166cf24540ef97b20d4d26";
    };

    "Structurify - Structure Control" = fetchurl {
      url = "https://cdn.modrinth.com/data/yz7AM2zx/versions/KDqZzIc2/structurify-neoforge-2.0.43%2Bmc1.21.1.jar";
      sha512 = "2a7ee8d9776c9d9557b0de931d9680e3b99b79b0648799f0314a97e2a10067e05fe0ae8a7059cb53a68e1786e057d2d37dcd6bbaaca6f688f22ebb31b057d2e5";
    };

    "Strut Your Stuff (Struts)" = fetchurl {
      url = "https://cdn.modrinth.com/data/sHO3MhQx/versions/BOTN7zzN/struts-1.3.1.jar";
      sha512 = "f7c9c3b66c926c163a8c747d3b50c45589f1796711bc9de0e3bb3f024cb18a552e9b7df6e667b813d12aba50377a39a1cd80a493925f164deb89c8a9dc709f49";
    };

    "SuperMartijn642's Config Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/LN9BxssP/versions/qKL9jM75/supermartijn642configlib-1.1.8-neoforge-mc1.21.jar";
      sha512 = "768d8ca178c5e653986f5131b7aeb7fa57ce7d32c16ed399ced01b273565a2b640130c55c7092747efeff40dbb0348876b18b415f59b0d16dd2c7f32f1798ce2";
    };

    "SuperMartijn642's Core Lib" = fetchurl {
      url = "https://cdn.modrinth.com/data/rOUBggPv/versions/mjli3ZvV/supermartijn642corelib-1.1.28.1-neoforge-mc1.21.jar";
      sha512 = "de52fb47370ccfd68756af214ad0f71b32b96a41340fa1bdbf8279b6918bb1f7d6cf038144a79c5382131661f0d4c6c439ff481b62335c627bb1920b13da35a0";
    };

    "TerraBlender (NeoForge)" = fetchurl {
      url = "https://cdn.modrinth.com/data/kkmrDlKT/versions/6e8GCrLb/TerraBlender-neoforge-1.21.1-4.1.0.8.jar";
      sha512 = "9d4b2a1be5139c0fb2fad92ed21805b17d9e83b6ea48e637e018bb14063c1823a206390755dbfe8d025c20fd62ac11cdd84db53ddb956dabaeda01bff57bac50";
    };

    # "Torchmaster" = fetchurl {
    #   url = "https://cdn.modrinth.com/data/Tl8ESrhX/versions/1QmeQ2Zl/torchmaster-neoforge-1.21.1-21.0.1-alpha.jar";
    #   sha512 = "c11d944e03d6df1137bb6f25ebc9009e9b98dde2289bcc0766c76130c5ef18d3d9cf6c0377c9091abdfab8c6ba16bc4c82eba95aec28a6091f04a8b4c06fb0ad";
    # };

    "Torchmaster" = fetchurl {
      url = "https://cdn.modrinth.com/data/Tl8ESrhX/versions/JmlakQNo/torchmaster-neoforge-1.21.1-21.1.13.jar";
      sha512 = "bfd009d48bef914c200b37395773372cec9bd2686eb8c726d2071d9799a13382f0c588c06caadfd5fce165eb9c34ddc38c91c890463e2dd9ae42b40b82feeeda";
    };

    "Trample No More" = fetchurl {
      url = "https://cdn.modrinth.com/data/Bc9bwujS/versions/W15ZbWlR/tramplenomore-neoforge-1.21.1-21.1.2.jar";
      sha512 = "73852b6c788cb1aba99f18dc62c8b4ff0da784a2cf3f9c090eb91d071b838dc757fff83bb85f376b31cde5f5a1a33ec9cf8e5bdf86796cbc72c3958057a4a77e";
    };

    "Twilight's Flavors & Delight" = fetchurl {
      url = "https://cdn.modrinth.com/data/d6cSefpO/versions/b2486HNY/twilightdelight-3.2.10.jar";
      sha512 = "4db94405726ff381699101b683a2d68540327ccd7cff611cf0c62a4b99751e2d4753ca57e1c5b2fa93c2ae5ed65e366418ded7abb0197241f34964707baddd84";
    };

    "Wishful Recipes" = fetchurl {
      url = "https://cdn.modrinth.com/data/qmHOufqN/versions/ItbXwVjX/wishfulrecipes-1.21.1-neoforge-2.jar";
      sha512 = "3bd55901f9f7e855b5915435ad6228108003d2f3462a4008b6122c0d18fc9a24ba070544cd527ba4604b905a4b684b8b8f0c75d0a9d99d3a196e0b1b5064906c";
    };

    "WITS (What Is This Structure?)" = fetchurl {
      url = "https://cdn.modrinth.com/data/AVo2esap/versions/XbM2TRNR/wits-neoforge-1.3.1.jar";
      sha512 = "8bf6da87a6fc62d74b77c78a2e261d078109fb9faf1da55efd89ab0e559d5b8d6fe12670e2622ba73e510c7d90f711005f5d48f88a8af21b211fd0e314117ba1";
    };

    "YetAnotherConfigLib" = fetchurl {
      url = "https://cdn.modrinth.com/data/1eAoo2KR/versions/7TVdVtxF/yet_another_config_lib_v3-3.8.2%2B1.21.1-neoforge.jar";
      sha512 = "583de19b927ce8050c2b7d5e60b75accc69e325e5aac85c27994c82a9dec2e4e078343fa1d4c3a10d4bd7e0e524e0b3b246a18cf03db01e363a1e6f865adcf48";
    };

    "YUNG's API" = fetchurl {
      url = "https://cdn.modrinth.com/data/Ua7DFN59/versions/2prKITKh/YungsApi-1.21.1-NeoForge-5.1.9.jar";
      sha512 = "7e3cf0b429e8a1c51dca094c2d8eabf12245bb42cbcd8b6e3e54959f931bef93201b81a08d200b417059aaa438e8eb445c3978a09568597bfb588199b7775967";
    };

    # Missing modrinth mods that weren't in the csv
    "CodxLib" = fetchurl {
      url = "https://cdn.modrinth.com/data/6oyMM4yX/versions/MMcDASmX/codxlib-1.6.1-neoforge%2B1.21.1.jar";
      sha512 = "11e1404f14eefd5483fcc17e681c619a1f5c7e45f11f2ea5bb53b672917511add06cfdf5ad97869769d3db3124a3fdc88e7883fa30bfe88304e56d75f2fabcbd";
    };

    "Linear Bearings Fix" = fetchurl {
      url = "https://cdn.modrinth.com/data/xLxyRluH/versions/MQ6XuOMQ/linearbearingsfix-1.0.3.jar";
      sha512 = "a468de73f1cd009cd7ad522e7c998d68ad2cdb397359e42e9872a172a1dbcbd0117c712d6ed7ed6fc94b6a9f5788e5cb9234b553f0f018269855844e1c2b00e9";
    };

    # ==== Curseforce mods ====
    "Biomes O Plenty: Chipped" = fetchurl {
      name = "chips_o_plenty-1.0.1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1607966/files/8453159/download";
      sha256 = "1p48imvdch1hj6haxqlyr5xkk25zaf6z6amf5zv3ldasafs02sdg";
    };

    "Configured" = fetchurl {
      name = "configured-neoforge-1.21.1-2.6.3.jar";
      url = "https://www.curseforge.com/api/v1/mods/457570/files/7276577/download";
      sha256 = "059a51wsbq15v95mnkgq7y7x59xq3ifyplc4naypqj5m0hkgs7s2";
    };

    "Create Extra Recipes" = fetchurl {
      name = "extra_create_recipes_1.21.1_v1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1266786/files/7370449/download";
      sha256 = "08ragvqil1fw8bv23yv8zqn77z4n51y467pjs8ck7y5ysdbh5cj0";
    };

    "Create:  Chipped" = fetchurl {
      name = "create_chipped-1.2.0-neoforge-1.21.1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1321045/files/7985040/download";
      sha256 = "1i0cpmf604qs6mwp6im1ral55ba6kbjvn0mziy0bp2mkk3732i23";
    };

    "Create: High Seas" = fetchurl {
      name = "highseas-0.2.2.jar";
      url = "https://www.curseforge.com/api/v1/mods/1539377/files/8741659/download";
      sha256 = "0qvnr8w4nfyk5bwmsbvcbxnw2450dzhls14n3q14flxf7dq89h41";
    };

    "Create: Shimmer" = fetchurl {
      name = "create-shimmer-1.3.1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1289504/files/8640618/download";
      sha256 = "147rsigr1anwjg24r78cln51hdn1pm1cr3dlwy16i6gavqfms850";
    };

    "One To One Nether Travel" = fetchurl {
      name = "onetoonenethertravel-0.1.0.jar";
      url = "https://www.curseforge.com/api/v1/mods/1235340/files/6383951/download";
      sha256 = "1lmif3lbz3782swnb4mxldm5ia60w0l2y1ccnnizlxm0ppp6r44w";
    };

    "Steam 'n' Rails Neoforge" = fetchurl {
      name = "railways-0.2.1+neoforge-mc1.21.1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1414670/files/8243336/download";
      sha256 = "051r342hb81y9pd1rv83i302ykjppgw6gzhd2cdfslh33f5nqqxp";
    };

    "The Twilight Forest" = fetchurl {
      name = "twilightforest-1.21.1-4.8.3345-universal.jar";
      url = "https://www.curseforge.com/api/v1/mods/227639/files/7797302/download";
      sha256 = "0ddskayn4ic97ishshpf2r0b3saarf7ksfy3ld9ry3r121ns2ga9";
    };

    "Titam Library" = fetchurl {
      name = "titamlib-neoforge-1.21.1-1.0.4.jar";
      url = "https://www.curseforge.com/api/v1/mods/1862541/files/10400882/download";
      sha256 = "0y41jgqmwab3c3di494xdwq3j8f81fg453b0fkmhfxziyf9n3506";
    };

    "Underground Villages, Stoneholm (Fabric/Forge/NeoForge)" = fetchurl {
      name = "underground_village-neoforge-3.1.2-1.21.1.jar";
      url = "https://www.curseforge.com/api/v1/mods/1123746/files/9838844/download";
      sha256 = "0r6gxp7lzg7mnh0gz2qr4w3bbg6i5piiy9a6aj3cvqw9l7a9i3vg";
    };

    "Alex's Delignt" = fetchurl {
      name = "alexsdelight-1.6.jar";
      url = "https://www.curseforge.com/api/v1/mods/556448/files/7612806/download";
      sha256 = "1nsj61426b7f3i4k3xvywzdzpn798qxy9hqbrc8gk6wfmycakay2";
    };
  }
)
