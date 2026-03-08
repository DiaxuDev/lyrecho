{
  stdenv,
  lib,
  buildGoModule,
  installShellFiles,
  versionCheckHook,
}:
buildGoModule (finalAttrs: {
  pname = "lyrecho";
  version = "1.0.0";

  src =
    let
      fs = lib.fileset;
      root = ./..;
    in
    fs.toSource {
      inherit root;
      fileset = fs.unions [
        (root + /cmd/lyrecho)
        (root + /internal)
        (root + /go.mod)
        (root + /go.sum)
      ];
    };

  vendorHash = "sha256-BiBIv02YIg66GtAnK6vZPMYOCRTU6NjpflAw4eSkoPA=";
  nativeBuildInputs = [ installShellFiles ];

  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd lyrecho \
      --bash <($out/bin/lyrecho completion bash) \
      --fish <($out/bin/lyrecho completion fish) \
      --zsh <($out/bin/lyrecho completion zsh)
  '';

  nativeInstallCheckInputs = [ versionCheckHook ];
  doInstallCheck = true;

  meta = {
    description = "Terminal-based synchronized lyrics viewer for linux music players";
    homepage = "https://github.com/karol-broda/lyrecho";
    license = lib.licenses.unlicense;
    platform = lib.platforms.linux;
    mainProgram = "lyrecho";
  };
})
