import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:change-of-basis",
  title: "Proposition 5.1.3 (Change of basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.ChangeOfBasis.change_of_basis", validation: "leanok" },
  proofs: ["prf:change-of-basis"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "`provedIn` (dieudonne1973) removed: the basis and the algorithm are proved here, in the proof block and in Lean over any commutative ring of characteristic $p$. The citation stays as the source of the multiplicative basis." },
    { kind: "note", date: "2026-12-04", body: "Lean (compiled 2026-12-04 with `lean` 4.24.0; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`): over any commutative ring of characteristic $p$, for an ordered coordinate list `xs` naming every coordinate once, the ordered products $\\delta^I_<$ (`mulBasis`) form a basis of $\\mathrm{Dist}(G)$ (`multiplicativeBasis`, with `multiplicativeBasis_apply`). The proof is the one the thesis cites from Dieudonné: `mulBasis_hasLead` shows $\\delta^I_< = I!_p\\,\\delta_{x^I}$ plus terms of total degree $< |I|$, using (5.1.1.1.2) and Lucas' theorem, and `triangularBasis` shows that such a family, with unit diagonal, is a basis. The leading coefficient $J!_p$ is the divisor of the corrected line 4 (Erratum E5.5)." },
    { kind: "note", date: "2026-12-22", body: "Lean `Leitner2005.Thesis.ChangeOfBasis.change_of_basis` adds the algorithm: for every total order on multi-indices that refines the degree, the loop with the divisor $J!_p$ of Erratum E5.5 ends, and its output is the coordinate vector of the input in the basis $\\{\\delta^J_<\\}$. The loop is `reduce`, by recursion on the leading monomial, which one pass makes strictly smaller (`reduce_step_lt`). The graded lexicographic order on $p$-adic digits is one such order (`padicOrder`), with the pair $(i, r)$ ordered by $i$ and then $r$ and the largest pair compared first. No `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["multiplicative-basis", "change-of-basis", "algorithm"],
  uses: ["def:multiplicative-basis", "def:additive-basis"],
  cites: ["leitner2005", "dieudonne1973"],
});
