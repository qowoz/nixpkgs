{
  mkDerivation,
  compatIfNeeded,
  libjail,
}:
mkDerivation {
  path = "sbin/route";
  buildInputs = compatIfNeeded ++ [ libjail ];
  MK_TESTS = "no";

  NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-global";
}
