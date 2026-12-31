{
  mkDerivation,
  compatIfNeeded,
  libifconfig,
  lib80211,
  libjail,
  libnv,
}:
mkDerivation {
  path = "sbin/ifconfig";

  buildInputs = compatIfNeeded ++ [
    libifconfig
    lib80211
    libjail
    libnv
  ];

  NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-global";

  # ifconfig believes libifconfig is internal and thus PIE.
  # We build libifconfig as an external library
  MK_PIE = "no";

  MK_TESTS = "no";
}
