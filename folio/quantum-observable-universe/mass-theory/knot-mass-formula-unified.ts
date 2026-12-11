import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:knot-mass-formula-unified",
  tracking: ["qou-963q"],
  renamedFrom: ["thm:knot-mass-formula-unified"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding assumed the mass formula as a structure field, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-963q." },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Conjecture: it has no proof, and its Lean assumes the formula as a structure field; it becomes a theorem when the formula is derived rather than assumed.",
    },
  ],
  title:
    "Unified mass formula: tower + Frobenius co-Casimir correction",
  uses: [
    "thm:frobenius-codim-universal",
    "prop:knot-factor-frobenius-pairing",
    "def:atomic-mass-gb-nf",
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
