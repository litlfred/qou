import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-hodge-star-exists",
  title: "Existence of the categorical Hodge star",
  lean: { ref: "qou:QOU.CategoricalHodgeStar.existsUnique_of_exactPairing",
    validation: "not_checked",
  },
  uses: [
    "def:categorical-hodge-star",
    "def:frobenius-pairing",
    "def:snake-identity",
  ],
  proofs: ["prf:categorical-hodge-star-exists"],
  tags: ["existence", "hodge-star"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The involutivity $\\star^2 = \\mathrm{id}$ is no longer claimed here: the classical Hodge star squares to $(-1)^{k(n-k)}$ on $k$-forms, and no computation of $\\star \\circ \\star$ on $\\Omega^k(A)$ is available. The definition and remark that assert $\\star^2 = \\mathrm{id}$ await that computation." },
    { kind: "note", date: "2026-12-11", body: "The Lean declaration `CategoricalHodgeStar.existsUnique_of_exactPairing` proves the statement in a monoidal category: hypotheses 1 and 2 are an `ExactPairing` of $\\Omega^{n-k}(A)$ and $\\Omega^k(A)$ (evaluation the wedge pairing, coevaluation $\\eta$, the snake identities), and for every pairing $g$ on $\\Omega^k(A)$ there is exactly one $\\star$ with $\\varepsilon \\circ (\\mathrm{id} \\otimes \\star) = g$, the mate of $g$. The module-model `exists_of_duality` and the identity-witness `CategoricalHodgeStar.exists` stay in the file and are no longer the linked declaration." },
  ],
});
