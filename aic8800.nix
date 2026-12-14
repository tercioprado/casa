  GNU nano 9.3                      aic8800.nix                                   
{ config, pkgs, lib, ... }:

let
  kernel = config.boot.kernelPackages.kernel;
  kernelBuild = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";

  aic8800-src = pkgs.fetchFromGitHub {
    owner = "shenmintao";
    repo = "aic8800d80";
    rev = "main";
    sha256 = "sha256-Q5fRVvE7lDRzgeFxK1/2DCUxC6fCCGvdSZ37KLsS35c=";
  };

  aic8800-driver = pkgs.stdenv.mkDerivation {
    pname = "aic8800d80";
    version = "git-${kernel.version}";
    src = aic8800-src;

    nativeBuildInputs = kernel.moduleBuildDependencies;

    buildPhase = ''
      runHook preBuild
      make -C ${kernelBuild} M=$(pwd)/drivers/aic8800 modules
      runHook postBuild
    '';

    installPhase = ''
      runHook preInstall
      make -C ${kernelBuild} M=$(pwd)/drivers/aic8800 \
                               [ 52 linhas lidas ]
^G Ajuda     ^O Gravar    ^F Onde está?^K Recortar  ^T Executar  ^C Local
^X Sair      ^R Ler o arq ^\ Substituir^U Colar     ^J Justificar^/ Ir p/ linha
