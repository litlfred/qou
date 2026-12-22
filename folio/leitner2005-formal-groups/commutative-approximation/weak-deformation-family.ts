import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-deformation-family",
  title: "Proposition 6.2.9 (The family $B_\\lambda$)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistWeakFamily.weak_deformation_family", validation: "leanok" },
  proofs: ["prf:weak-deformation-family"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistWeakFamily.weak_deformation_family` (`Leitner2005/Thesis/DistWeakFamily.lean`) proves the corrected statement, over a nontrivial commutative ring of characteristic $p$, for $G$ in 1-geometric coordinates with commutative one-parameter subgroups (`IsOneGeometric`). `Fam G p S t` is the algebra with relations $\\eta^p = R_<(\\eta)$ and $\\eta\\zeta - \\zeta\\eta = t\\,\\iota_<\\pi_<(\\eta,\\zeta)$ over any commutative $R$-algebra $S$; $B_\\lambda$ is the case $S = R[[\\lambda]]$, $t = \\lambda$. `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
  ],
  tags: ["weak-deformation", "commutative-approximation"],
  uses: ["prop:skew-poisson-from-group", "def:weak-deformation", "def:weak-deformation-data", "prop:ug-first-order", "prop:dist-presentation"],
  provedIn: { cite: "leitner2005", locator: "§6.2, Prop. 6.2.9" },
  cites: ["leitner2005"],
});
