import { definition } from "../../schema/builders";

export default definition({
  label: "def:bar-even-vertex-conjugate-mass",
  renamedFrom: ["conj:bar-even-vertex-conjugate-mass"],
  lean: {
    ref: "qou:QOU.StandardModel.BarEvenVertexConjugateMass.BarEvenVertexConjugateMass",
  },
  title:
    "Premise B, a choice: the mass squared of a Yukawa vertex is its coupling times the coupling of its conjugate block, and is bar-even",
  uses: [
    "meqou-foundations:def:bar-involution",
    "meqou-standard-model:def:antiparticle",
    "meqou-geometry-and-mass:prop:t-from-trace-cyclicity",
    "meqou-foundations:prop:q-integers-over-vacuum-ring",
  ],
  cites: ["georgi-jarlskog1979"],
  tags: [
    "appendix",
    "standard-model",
    "quarks",
    "yukawa-couplings",
    "georgi-jarlskog",
    "conditional-hypothesis",
    "bar-involution",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated under the owner's card tap of 2027-01-01 19:55:52Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQM7i4tTQWFrcaxQJYDjdHaW8, option \"Yes, all twelve\"). Kind conjecture -> definition: the statement is a choice of the model. The Lean class is kept as the formal statement of the choice and has no instance. No number changed. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-sm-annex-eightfold/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body:
        "Adopted as a named hypothesis by the owner, card cmsg_01CLiYvjTLE97k3bqmy2GDQMYC4wdzs8kvnK8yzyuSXFK2 (15:43Z 2026-12-18, thread \"Attack the quark mass conditionals\"), verbatim option \"Adopt as named hypothesis\". Lean: zero-instance class `BarEvenVertexConjugateMass` in `QOU/StandardModel/BarEvenVertexConjugateMass.lean` over `[CommRing R]` with `q * qinv = 1` and a ring endomorphism `bar` (fields `q_mul_qinv`, `bar_q`, `bar_qinv`, `bar_bar`, `partner`, `mass_sq_eq`, `mass_sq_bar_even`); non-vacuity witness `barEvenVertexConjugateMass_consistent` over `ℚ × ℚ` with `bar` the swap and `q = (2, 1/2)`. The two partner readings come from the D3 computation (exact over ℚ at q ∈ {2, 3, 1/2, 7}): the dual-weight image at fixed leg order (Route A ruling 2026-12-05, Lean `QOU.StandardModel.AntiparticleDualWeightTrace`) and leg-order reversal (`QOU.BraidsAndKnots.TwoTimeReversals`) each give the bar image; doing both gives g again. Retires named factor F11. Lean not built in the authoring container (no toolchain); every proof is `ring` / `linear_combination` with certificates checked in sympy.",
    },
  ],
});
