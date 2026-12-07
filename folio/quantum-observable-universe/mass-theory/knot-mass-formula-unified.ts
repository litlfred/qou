import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-mass-formula-unified",
  renamedFrom: ["thm:knot-mass-formula-unified"],
  authorNotes: [
    { kind: "status", date: "2026-12-01", body: "Demoted from theorem to conjecture: uses `conj:knot-factor-frobenius-pairing` (owner: propagation runs both ways; owner card 2026-12-01, \"fix remainign\"). The block has no proof, and its Lean assumes the formula as a structure field. Flip back when `conj:knot-factor-frobenius-pairing` is proved and the formula is derived rather than assumed." },
  ],
  title:
    "Unified mass formula: tower + Frobenius co-Casimir correction",
  lean: {
    ref: "qou:BraidKnotOctonion.knot_mass_unified",
    validation: "not_checked",
  },
  uses: [
    "thm:frobenius-codim-universal",
    "conj:knot-factor-frobenius-pairing",
    "prop:atomic-mass-gb-nf",
  ],
  cites: ["kassel1995"],
  tags: [
    "mass",
    "knot",
    "vortex",
    "frobenius",
    "co-casimir",
    "tower",
    "unified-formula",
    "universal",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/mass_formula_6term_mpfr_50dps.py",
    witness: [
      "computations/mass-formula-6term-mpfr-50dps.witness.json",
    ],
    status: "experimental",
  },
});
