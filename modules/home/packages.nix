{
  pkgs,
  lib,
  ...
}: let
  golangToolCompletion = pkgs.buildGo126Module {
    pname = "golang-tool-completion";
    version = "unstable";
    src = pkgs.fetchFromGitHub {
      owner = "koct9i";
      repo = "golang-tool-completion";
      rev = "8b08f94a7b00453ed67700f96cf774ffd194a88c";
      hash = "sha256-GbUqkSK4IwhjH2BYz/aEY+H7Ck7reYCnKBKI6VA2/pI=";
    };
    vendorHash = "sha256-/SVIMDMovtpb8ZMJ/kQ91NrdjYXIJZ5gQSoqsGZx2Bg=";
    doCheck = false;
    postInstall = ''
      export HOME=$(mktemp -d)
      mkdir -p $out/share/zsh/site-functions
      $out/bin/golang-tool-completion completion zsh > $out/share/zsh/site-functions/_go
      substituteInPlace $out/share/zsh/site-functions/_go \
        --replace-fail '"''${words[@]:1:$((CURRENT-1))}"' '"''${words[@]:0:$CURRENT}"'
    '';
  };
in {
  home.packages = [golangToolCompletion];

  programs.zsh.initContent = lib.mkMerge [
    (lib.mkOrder 500 ''
      fpath=(${golangToolCompletion}/share/zsh/site-functions $fpath)
    '')
    ''
      autoload -Uz _go
      compdef _go go
      go() {
        golang-tool-completion "$@"
      }
    ''
  ];
}
