import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pn-averaging-uniqueness",
  title: "Bar-invariant p-n interface averagings",
  cites: ["jones1987", "wenzl1988"],
  uses: [],
  proofs: ["prf:pn-averaging-uniqueness"],
  defines: [],
  tags: ["normalization", "frobenius", "no-fitting", "uniqueness"],
  lean: { ref: "qou:QOU.BraidKnot.pn_averaging_bar_statement" },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Owner card tap 2026-12-27 10:59:48Z, option \"Correct text, add proofs\" on \"Correct the passage on the n = 10 colour weight?\". The Bring resolvent F_10 is no longer named as the colour weight: prop:bring-resolvent-not-average-weight shows that it is not normalised for q > 1, and no binding computation uses it (pyhecke constants use 1/2 - delta/4). The statement and the Lean proof now hold over a commutative ring instead of a field. Previous wording of the last section:\n\n**The closed-form weight**\n\nThe weight $w(t, t', q) = 1/(1 - h_q \\cdot q^{10})$ is the [Bring resolvent](#def:bring-resolvent) $F_{10}$. It is chosen, not derived; the exponent is read off as follows:\n- Bring's surface has genus $g = 4$.\n- The genus-4 force-carrier pair is $\\{T(2,9), T(3,5)\\}$.\n- $\\alpha_{\\text{shift}}(T_{p,k}) = k \\cdot (p-1)$. For $T(3,5)$, $\\alpha_{\\text{shift}}(T(3,5)) = 10$.\n- The Bring color-tube weight uses this exponent, $q^{10}$.\n\nThe following are proved: $\\overline{z} = z - h$ for $z = q^{3}/(q^{2}+1)$,\nthe bar-invariance criterion, the uniqueness among constant coefficients, and\nthe bar-invariance of $z - h/2$. In addition, two averagings with the same\n9-pair colour weight agree. Choosing that weight is open.\n" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## Lean structure\n\n- `pnZD_inv`: $\\overline{z} = z - h$ under convention D.\n- `pn_averaging_bar_iff`: the bar-invariance criterion $(c + \\overline{c} - 1)h = 0$.\n- `pn_averaging_unique`: constant $c$ and $h \\neq 0$ force $2c = 1$.\n- `pn_averaging_uniform_bar`: $z - h/2$ is bar-invariant.\n- `pn_averaging_unique_via_weight`: two averagings with the same 9-pair colour weight agree. Choosing that weight is open.\n\nAll are sorry-free." },
    {
      kind: "caveat",
      date: "2026-11-15",
      body: "The statement used to assume (c) σ_pn = z and conclude that the canonical averaging is unique. The Lean proof was a rewrite by that hypothesis, so the uniqueness was the hypothesis. Under convention D, z is not bar-invariant (z̄ = z − h), so (a) and (c) could not both hold and the theorem was vacuous. Restated as the bar-invariance criterion for z − c·h, with uniqueness only among constant c. No number moves.",
    },
    {
      kind: "caveat",
      body: "An earlier version of the scope paragraph stated that both candidates satisfy bar-invariance — a conditional hypothesis reported as a settled fact. Only the uniform form does; verified exactly in computations/probes/pn_interface_bar_structure_probe.py.",
    },
    {
      kind: "note",
      date: "2026-05-30",
      body: "The closed-form-weight derivation chain was established 2026-05-30.",
    },
  ],
});
