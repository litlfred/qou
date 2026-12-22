import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:skew-poisson-from-group",
  title: "Proposition 6.2.5 (The skew Poisson structure $\\pi_<$ on $C_x$)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistSkewPoisson.skew_poisson_from_group", validation: "leanok" },
  proofs: ["prf:skew-poisson-from-group"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistSkewPoisson.skew_poisson_from_group` (`Leitner2005/Thesis/DistSkewPoisson.lean`), over a nontrivial commutative ring of characteristic $p$, for $G$ in 1-geometric coordinates with commutative one-parameter subgroups. The bracket is `piLt`; `piLt_basis` is the defining formula, with $I_i^r$ the digit `dig p I (i, r)`. Skew Poisson is `IsSkewPoisson` (Definition 6.2.4, 6.2.4.1). The left-slot law `piLt_mul_left` and the right-slot law `piLt_mul_right` hold against every element of $C_x$; the step from $\\binom{I+J}{I}\\ne 0$ to $\\delta^I\\cdot\\delta^J = \\delta^{I+J}$ is Kummer's no-carry statement (`dig_add`). `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["skew-poisson", "commutative-approximation"],
  uses: ["prop:commutative-model", "def:skew-poisson", "rem:dist-quotient-setup"],
  provedIn: { cite: "leitner2005", locator: "§6.2, Prop. 6.2.5" },
  cites: ["leitner2005"],
});
