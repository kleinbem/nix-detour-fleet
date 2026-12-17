# 1.0.1 can't decrypt age 1.4's p256tagv2 stanzas; the upstream fix also bumps
# go.mod, hence the vendorHash. Only while nixpkgs' 1.0.1 is still marked
# broken, so a nixpkgs fix is left alone. upstream: Foxboron/age-plugin-tpm#52 (tracking: Foxboron/age-plugin-tpm#51)
{ pkgs, package }:
if package.version != "1.0.1" || !(package.meta.broken or false) then
  package
else
  package.overrideAttrs (old: {
    patches = old.patches or [ ] ++ [
      (pkgs.fetchpatch {
        name = "age-plugin-tpm-p256tagv2.patch";
        url = "https://github.com/Foxboron/age-plugin-tpm/compare/v1.0.1...e0a4714cc446448ca03f8a00f2d9f1568cf9ddf7.diff";
        hash = "sha256-DBpSkoRaA/m3KW7/ubVJ8TbeR07eqWoE49+Df6+mtEw=";
      })
    ];
    vendorHash = "sha256-3mowMNt8brgxyxagoDRZpO2CFlyG2FbyPhTXnWBbWmU=";
    # nixpkgs marks it broken for age >= 1.4, which this patch fixes.
    meta = old.meta // {
      broken = false;
    };
  })
