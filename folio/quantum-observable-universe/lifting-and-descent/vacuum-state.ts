import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "lean.ref moved from `invariant_functional_unique`, which takes the Schur property as a hypothesis, to `vacuum_functional_unique`, which takes the statement's hypothesis (level 0 spanned by the identity) and the normalisation and derives equality with the trace family." },
    { kind: "refined-framing", date: "2026-12-07", body: "Statement corrected (owner: \"Fix all as proposed\", 2026-12-07). $G_q$ acts trivially by conjugation on each $\\mathrm{End}_{\\mathbf{C}}(A_n)$, so every functional is invariant and invariance cannot single one out; uniqueness now holds among descent-compatible functionals, given $\\mathrm{End}_{\\mathbf{C}}(A_0) = R \\cdot \\mathrm{id}$. The previous text read: \"There exists a unique $R$-linear functional $\\varphi \\colon \\mathcal{A}_\\infty \\to R$ with $\\varphi(\\mathrm{id}) = 1$ that is $G_q$-invariant [...] In the archimedean realisation, $G_q = \\mathrm{SU}_q(2)$ and $\\varphi$ is the unique normalised $\\mathrm{SU}(2)$-invariant state on the $C^*$-algebraic direct limit.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration invariant_functional_unique proves that a descent-compatible family of linear functionals is a scalar multiple of the Frobenius trace, given a Schur-type condition at level zero as hypothesis; existence of the state, its normalisation and positivity, and $G_q$-invariance are not formalised." },
  ],
  label: "prop:vacuum-state",
  examples: ["ex:vacuum-state-su2"],
  title: "Existence and Uniqueness of the Vacuum State",
  tags: ["vacuum-state", "invariant", "frobenius-trace"],
  lean: { ref: "qou:QOU.Torsion.vacuum_functional_unique",
    validation: "not_checked",
  },
  uses: [
    "def:direct-limit-algebra",
    "def:quantum-gauge-group",
    "lem:descent",
  ],
  proofs: ["prf:vacuum-state"],
});
