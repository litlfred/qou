import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-mass-formula-unified",
  renamedFrom: ["thm:knot-mass-formula-unified"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Conjecture because it uses `conj:knot-factor-frobenius-pairing`. It has no proof, and its Lean assumes the formula as a structure field; it becomes a theorem when that conjecture is proved and the formula is derived rather than assumed.",
    },
  ],
  title:
    "Unified mass formula: tower + Frobenius co-Casimir correction",
  lean: {
    ref: "qou:QOU.BraidKnot.knot_mass_unified",
    validation: "not_checked",
  },
  uses: [
    "thm:frobenius-codim-universal",
    "conj:knot-factor-frobenius-pairing",
    "def:atomic-mass-gb-nf",
    "def:six-term-mass-expression",
    "meqou-geometry-and-mass:prop:braid-trace-never-zero",
  ],
  cites: ["kassel1995", "codata2022"],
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
