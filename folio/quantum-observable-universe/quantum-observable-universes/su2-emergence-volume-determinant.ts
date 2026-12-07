import { lemma } from "../../schema/builders";

export default lemma({
  authorNotes: [
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** The $2\\times 2$ setting takes the rank from `thm:su2-emergence`, hence from the rank-naturality hypothesis. Nothing here is Derived; no instance of the rank-naturality class is asserted for the framework. See litlfred/qou#12554." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `su2_emergence_volume_determinant` proves that a $2 \\times 2$ complex matrix of determinant $1$ lies in $\\mathrm{SL}(2,\\mathbb{C})$; that every tensor automorphism of the fibre functor satisfies $\\det(g_V) = 1$ is a hypothesis and is not formalised." },
  ],
  label: "lem:su2-emergence-volume-determinant",
  lean: { ref: "qou:QOU.StandardModel.su2_emergence_volume_determinant",
    validation: "not_checked",
  },
  title: "Volume constraint forces $\\det(g_V) = 1$",
  tags: ["tannaka-krein", "volume-constraint", "determinant", "sl2"],
  uses: ["conj:fibre-rank-naturality", "thm:su2-emergence"],
  proofs: ["prf:su2-emergence-volume-determinant"],
});
