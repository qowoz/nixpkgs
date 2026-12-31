{ lib, mkDerivation }:
mkDerivation {
  path = "sbin/fsck";
  extraPaths = [ "sbin/mount" ];

  NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-global";
}
