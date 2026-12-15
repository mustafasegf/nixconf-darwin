{
  pkgs,
  lib,
  inputs,
  ...
}:

let
  sshKeygen = pkgs.writeShellScriptBin "ssh-keygen" ''
    keygen=1
    hasType=0
    while getopts ':ABHKLQUXceghiklopquvyb:C:D:E:F:I:M:N:O:P:R:V:Y:Z:a:f:m:n:r:s:t:w:z:' opt; do
      case $opt in
        t) hasType=1 ;;
        A | B | D | F | H | K | L | M | Q | R | Y | c | e | i | k | l | p | r | s | y) keygen=0 ;;
      esac
    done
    if [ "$keygen" = 1 ] && [ "$hasType" = 0 ]; then
      exec ${pkgs.openssh}/bin/ssh-keygen -t mldsa44-ed25519 "$@"
    fi
    exec ${pkgs.openssh}/bin/ssh-keygen "$@"
  '';
in
{
  environment.systemPackages = with pkgs; [
    (lib.hiPrio sshKeygen)
    hello
    wget
    fzf
    zip
    unzip
    htop
    gnused
    gnugrep
    # atuin - moved to HM for catppuccin theming
    cowsay

    fd
    ripgrep
    jq
    yq-go
    yaml-language-server
    file
    rmw
    colordiff

    man
    man-pages
    man-pages-posix
    iotop

    # lazygit, yazi, eza - moved to HM for catppuccin theming
    mosh
    p7zip
    dust
    hexyl
    w3m
    zellij

    comma
    direnv
    nix-direnv
    nix-index

    python3
    vault
    # wakatime-cli

    inputs.opencode.packages.${pkgs.stdenv.hostPlatform.system}.default

    inputs.herdr.packages.${pkgs.stdenv.hostPlatform.system}.default
    oh-my-pi
  ];
}
