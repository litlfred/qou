import { introduction } from "../../schema/builders";

export default introduction({
  label: "sec:bsd-framing-intro",
  uses: [
    "conj:adelic-critical-line-persistence",
    "rem:rh-cech-patching",
    "meqou-foundations:def:categorical-invariant-hom-group",
    "meqou-foundations:prop:bring-frobenius-traces",
    "meqou-geometry-and-mass:prop:descartes-elliptic-curve",
  ],
  cites: ["tate1974", "leitner2026", "ulmer2002", "ulmer2011"],
  tags: ["birch-swinnerton-dyer", "elliptic-curve", "brings-surface", "rung-2b"],
});
