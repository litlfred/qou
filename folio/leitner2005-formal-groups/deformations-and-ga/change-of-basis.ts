import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:change-of-basis",
  title: "Proposition 5.1.3 (Change of basis)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistMultBasis.multiplicativeBasis", validation: "leanok" },
  proofs: ["prf:change-of-basis"],
  authorNotes: [
    { kind: "note", date: "2026-12-04", body: "Lean (compiled 2026-12-04 with `lean` 4.24.0; no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`): over any commutative ring of characteristic $p$, for an ordered coordinate list `xs` naming every coordinate once, the ordered products $\\delta^I_<$ (`mulBasis`) form a basis of $\\mathrm{Dist}(G)$ (`multiplicativeBasis`, with `multiplicativeBasis_apply`). The proof is the one the thesis cites from Dieudonné: `mulBasis_hasLead` shows $\\delta^I_< = I!_p\\,\\delta_{x^I}$ plus terms of total degree $< |I|$, using (5.1.1.1.2) and Lucas' theorem, and `triangularBasis` shows that such a family, with unit diagonal, is a basis. The leading coefficient $J!_p$ is the divisor of the corrected line 4 (Erratum E5.5). The algorithm itself, as a procedure, is not formalised; its correctness is the triangularity used in `span_eq_top_of_hasLead`." },
  ],
  tags: ["multiplicative-basis", "change-of-basis", "algorithm"],
  uses: ["def:multiplicative-basis", "def:additive-basis"],
  provedIn: { cite: "dieudonne1973", locator: "Ch. II, §2" },
  tracking: ["qou-l513"],
  cites: ["leitner2005", "dieudonne1973"],
});
