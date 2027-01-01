import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cosmological-chirality-flip",
  title: "Chirality reversal at cosmological extremes",
  interprets: "meqou-foundations:def:quantum-observable-universe",
  uses: [
    "meqou-foundations:ex:cosmological-limits",
    "meqou-empirics:sec:cp-violation-evidence",
    "meqou-foundations:prop:u1-equivariant-reduction",
    "rem:symmetry-preserving-leptons",
    "rem:calibration-inputs",
    "meqou-geometry-and-mass:thm:descartes",
    "meqou-geometry-and-mass:rem:brings-is-qou-passage",
  ],
  tags: [
    "big-bang", "heat-death", "chirality", "cosmological",
    "observability", "frobenius-degeneration", "aeon",
  ],
});
