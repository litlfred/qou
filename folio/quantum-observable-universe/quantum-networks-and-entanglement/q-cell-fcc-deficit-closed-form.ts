import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-cell-fcc-deficit-closed-form",
  lean: {
    ref: "qou:QOU.Nuclear.QTetFccDeficitClosedForm.one_sub_cos_half_deficit_q",
  },
  title:
    "Closed form for the FCC edge deficit of regular hyperbolic $q$-cells",
  uses: ["prop:tetrahedral-simplicial-network-saturation"],
  cites: ["ratcliffe", "taylor-woodward2005", "costantino2007", "bonzom-dupuis-girelli-livine2014", "charles-livine2015"],
  proofs: ["prf:q-cell-fcc-deficit-closed-form"],
  tags: ["fcc-lattice", "hyperbolic-geometry", "q-tetrahedron", "closed-form"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Lean, sorry-free: `QOU/Transcendental/Nuclear/QTetFccDeficitClosedForm.lean`. The angle closed forms and `key_identity` are over a generic field / commutative ring; the deficit identity is over `ℝ`. The vertex-figure formulas (hyperbolic law of cosines, Napier's rule) are cited and encoded as definitions. The edge reading `ℓ = 2 ln q` is a reading (audit `docs/audits/2026-12-03-q-tetra-fcc-deficit.md`), not derived here. Supersedes that audit's numerical observation `δ/ℓ² → 1/(2√2)` with a proof of the exact identity. 2026-12-07: `halfDeficit_q_pos` proves the angle itself positive, `δ/2 > 0` for real `q ≠ 0` with `q² ≠ 1` (axioms propext/Classical.choice/Quot.sound).",
    },
  ],
});
