import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weak-deformation-family",
  title: "Proposition 6.2.9 (The family $B_\\lambda$)",
  lean: { ref: "leitner2005:Leitner2005.Thesis.DistWeakFamily.weak_deformation_family", validation: "leanok" },
  proofs: ["prf:weak-deformation-family"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "`provedIn` removed: the corrected statement is proved here. Its proof is written out under the statement, and the Lean theorem in `lean.ref` proves it over any nontrivial commutative ring of characteristic $p$." },
    { kind: "note", date: "2026-12-22", body: "Lean: `Leitner2005.Thesis.DistWeakFamily.weak_deformation_family` (`Leitner2005/Thesis/DistWeakFamily.lean`) proves the corrected statement, over a nontrivial commutative ring of characteristic $p$, for $G$ in 1-geometric coordinates with commutative one-parameter subgroups (`IsOneGeometric`). `Fam G p S t` is the algebra with relations $\\eta^p = R_<(\\eta)$ and $\\eta\\zeta - \\zeta\\eta = t\\,\\iota_<\\pi_<(\\eta,\\zeta)$ over any commutative $R$-algebra $S$; $B_\\lambda$ is the case $S = R[[\\lambda]]$, $t = \\lambda$. `#print axioms` gives only `propext`, `Classical.choice`, `Quot.sound`." },
    { kind: "note", date: "2026-12-22", body: "Lean, flatness of $B_\\lambda$: `Leitner2005.Thesis.DistFlatness.blam_flat_tfae` proves the five equivalent conditions, `affine_blam_not_flat` and `affine_isGS_and_not_isGS` the affine example (`Leitner2005/Thesis/DistFlatness.lean`). The same file proves that $\\mathrm{Dist}(G)$ is free over any base ring and commutes with change of base ring (`baseChangeEquiv`)." },
  ],
  tags: ["weak-deformation", "commutative-approximation"],
  uses: ["prop:skew-poisson-from-group", "def:weak-deformation", "def:weak-deformation-data", "prop:ug-first-order", "prop:dist-presentation"],
  cites: ["leitner2005"],
});
