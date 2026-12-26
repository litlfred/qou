import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-cell-fcc-deficit-closed-form",
  lean: {
    ref: "qou:QOU.Nuclear.QTetFccDeficitClosedForm.q_cell_fcc_deficit_closed_form_full",
  },
  title:
    "Closed form for the FCC edge deficit of regular hyperbolic $q$-cells",
  cites: ["ratcliffe", "taylor-woodward2005", "costantino2007", "bonzom-dupuis-girelli-livine2014", "charles-livine2015"],
  proofs: ["prf:q-cell-fcc-deficit-closed-form"],
  tags: ["fcc-lattice", "hyperbolic-geometry", "q-tetrahedron", "closed-form"],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "2026-12-23: the expansion `δ = h²/(2√2) + O(h⁴)` is replaced by the exact `δ = 4 arcsin(h²/(2√D([3]_q)))`, `deficit_eq_four_arcsin` in `QOU/Transcendental/Nuclear/QTetFccDeficitClosedForm/DeficitArcsin.lean`, now a conjunct of `q_cell_fcc_deficit_closed_form_full`." },
    { kind: "note", date: "2026-12-14", body: "Relocated from the block prose by the jargon/voice drain (2026-12-14): this expansion is read off the identity and is not separately formalised." },
    {
      kind: "status",
      date: "2026-12-03",
      body:
        "Lean, sorry-free: `QOU/Transcendental/Nuclear/QTetFccDeficitClosedForm.lean`. The angle closed forms and `key_identity` are over a generic field / commutative ring; the deficit identity is over `ℝ`. The vertex-figure formulas are definitions there; they are proved for the cells in `MathlibExt/HyperbolicDihedral.lean` (2026-12-23), from the vertices in the hyperboloid model: `IsTetrahedron.dihedral`, `IsOctahedron.dihedral` (the distance of opposite vertices, `IsOctahedron.opposite`, is derived from twelve equal edges and dimension three), `dihedral_star` for the vertex figure over a commutative ring, and existence of both cells. The angles as real numbers and Napier's rule are in `QOU/Transcendental/MathlibExt/HyperbolicAngle.lean` and its `Napier` module. The edge reading `ℓ = 2 ln q` is a reading (audit `docs/audits/2026-12-03-q-tetra-fcc-deficit.md`), not derived here. Supersedes that audit's numerical observation `δ/ℓ² → 1/(2√2)` with a proof of the exact identity. 2026-12-07: `halfDeficit_q_pos` proves the angle itself positive, `δ/2 > 0` for real `q ≠ 0` with `q² ≠ 1` (axioms propext/Classical.choice/Quot.sound). The sibling `q-cell-fcc-deficit-closed-form.lean` states the whole proposition as one theorem, `q_cell_fcc_deficit_closed_form_full` (existence of the cells and their dihedral angles, dihedral cosines from the vertex figure, `[3]_q − 3 = h²`, `key_identity`, the deficit identity in `x` and in `q`, `D_three`, `halfDeficit_q_pos`).",
    },
  ],
});
