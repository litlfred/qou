import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:knot-eigenbasis-detection",
  renamedFrom: ["conj:knot-eigenbasis-detection"],
  proofs: ["prf:knot-eigenbasis-detection"],
  title: "Every tensor-tower summand is detected by a knotted braid closure",
  lean: {
    ref: "qou:QOU.SchurWeyl.KnottedClosureDetection.knot_eigenbasis_detection",
    validation: "leanok",
  },
  uses: ["prop:knot-eigenbasis-complete", "thm:jones-markov-trace", "prop:closed-braid-connected-sum"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Restated over any nonzero commutative ring with $q$ and all $q^k - 1$ units (owner 2026-12-23: \"If a proof is over a field, reprove COMMRING r\"). Over a ring the claim is about ideals: the components on the words with exponents 3 and 5 generate an ideal containing the integer $\\mathrm{rank}\\, S_\\lambda$ (`card_mem_of_component`, from `one_mem_of_runWord`); non-vanishing follows when that integer is non-zero in $R$. In characteristic $p$ it can be zero, so the hypothesis is needed for this argument. Before: a domain of characteristic zero in Lean, $\\mathbb{C}$ in the text. Bean qou-ttcr." },
    { kind: "status", date: "2026-12-23", body: "`lean.ref` is `knot_eigenbasis_detection`, one theorem for the whole statement: the weights of the Markov trace, the words with exponents 3 and 5, one component (the permutation is a full cycle), and not Reidemeister equivalent to the unknot (Jones polynomial at $q = 2$). The unknot is meant for diagrams up to Reidemeister moves, as in thm:jones-markov-trace. The sentence on the connected sum of torus knots is now a remark after the statement; it rests on prop:closed-braid-connected-sum. This supersedes \"Cited, not formalised\" in the note below." },
    { kind: "status", date: "2026-12-15", body: "(Superseded 2026-12-23 as to the Lean.) Restated to require a knotted closure, then proved. Owner card tap 17:31:20Z 2026-12-15, verbatim option \"Require a knot closure, then prove it\" on \"Restate knot detection with a knotted closure, and prove it?\" (thread \"Fix false or vacuous braid conjectures\"; docs/coordination/owner-rulings.md). The former statement was vacuous: the trivial braid detects every summand. Lean: `QOU.BraidsAndKnots.KnotClosureDetection.exists_odd_powers_ne_zero` (any linear functional non-zero at 1 is non-zero on some σ₁^{m₁}⋯σ_{n-1}^{m_{n-1}}, mᵢ ∈ {3,5}, over a ring without zero divisors with a = q − q⁻¹ ≠ 0); standard axioms only. Cited, not formalised: y_λ is a non-zero quantum dimension, and the closure is the connected sum of (2, mᵢ) torus knots. Exact check of the n = 4, λ = (2,2) example: /mnt/project-files/braid-pullback-2026-12-15/sibling-A/knot_detection_tl4_check.py. Closes bean qou-eocf." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:knot-eigenbasis-complete on owner card 2026-12-11, verbatim: \"Cite item 1, conj 2–3 (Recommended)\". Tracking bean qou-eocf.",
    },
  ],
  tags: ["hecke-algebra", "schur-weyl", "tensor-tower", "knot-detection"],
});
