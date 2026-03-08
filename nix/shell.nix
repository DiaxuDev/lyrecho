{
  mkShell,
  go_1_25,
  gopls,
}:
mkShell {
  name = "go";

  packages = [
    go_1_25
    gopls
  ];

  GOTOOLCHAIN = "local";

  shellHook = ''
    	echo "go toolchain: $(go version)"
  '';
}
