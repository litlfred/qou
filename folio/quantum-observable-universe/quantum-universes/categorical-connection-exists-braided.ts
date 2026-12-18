import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-connection-exists-braided",
  title: "Existence of the universal categorical connection in a braided abelian setting",
  tracking: ["qou-wsqv"],
  uses: ["def:categorical-connection", "prop:categorical-connection-exists"],
  cites: ["beggs-majid2020"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split from prop:categorical-connection-exists (owner standing rule 2026-12-11, rule 1). The old statement claimed every quantum universe admits a categorical connection; its Lean witness (CategoricalConnection.exists: Ω¹ := 𝟙, leibniz := rfl) was vacuous because the QOU.CategoricalConnection structure takes the right side of the Leibniz rule as a free field, and a quantum universe imposes no additive structure in which the Leibniz sum can be written. The proposition keeps the commutative case, proved in Lean. This conjecture carries the braided, non-commutative case, with the additive hypotheses the Leibniz rule needs. Bean qou-wsqv: state the Leibniz triangle in Lean for an algebra object of an abelian monoidal category and construct the universal calculus." },
  ],
  tags: ["existence", "connection", "universal-calculus", "braided-monoidal-category"],
});
