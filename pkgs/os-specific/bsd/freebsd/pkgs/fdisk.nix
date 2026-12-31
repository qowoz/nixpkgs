{ mkDerivation, libgeom }:
mkDerivation {
  path = "sbin/fdisk";

  buildInputs = [ libgeom ];

  NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-global";
}
