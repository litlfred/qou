import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-hodge-star-exists",
  title: "Existence of the categorical Hodge star",
  lean: { ref: "qou:QOU.CategoricalHodgeStar.exists_of_duality",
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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration CategoricalHodgeStar.exists proves only that an involution on an object exists, witnessed by the identity; the Hodge star $\\Omega^k(A) \\to \\Omega^{n-k}(A)$ built from the volume form, with $\\star^2 = \\mathrm{id}$, is not formalised." },
  ],
});
