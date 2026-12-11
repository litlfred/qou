import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:skewed-cohomologous",
  title: "Lemma 2.2.4",
  lean: { ref: "leitner2005:Leitner2005.Thesis.lem_2_2_4", validation: "leanok" },
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Lean (compiled 2026-11-28 with `lean` 4.24.0 against Mathlib `f897ebc` and the cached ugb oleans; `#print axioms` shows no `sorryAx`): `lem_2_2_4` in `Leitner2005/Algebra/Lie/SkewedPoisson.lean`: for an alternating bracket and $2$ invertible in $k$, there is a $k$-linear $\\varphi$ with $\\pi_<(a,b) - \\tfrac12\\{a,b\\} = \\varphi(ab) - a\\varphi(b) - \\varphi(a)b$. The cochain is $\\varphi = \\tfrac12\\sum_{\\alpha,\\beta} d_{\\alpha\\beta}\\,\\partial_\\alpha\\partial_\\beta$, as in the editor's check (erratum E2.8). The thesis assumes a $\\mathbb{Q}$-algebra; only the invertibility of $2$ is used." },
  ],
  proofs: ["prf:skewed-cohomologous"],
  tags: ["hochschild-cohomology", "kks-bracket"],
  uses: ["prop:skewed-biderivation", "rem:hochschild"],
  cites: ["leitner2005"],
});
