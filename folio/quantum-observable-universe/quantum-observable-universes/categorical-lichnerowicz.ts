import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qDirac rewrites with the Weitzenböck and Cartan--Clifford identities, which are fields of its input structure; the identity $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac14\\mathrm{Sc}_q$ and the vanishing of $\\mathrm{Sc}_q$ on the Bring background are not derived." },
  ],
  label: "prop:categorical-lichnerowicz",
  title:
    "Categorical Lichnerowicz: $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac{1}{4}\\,\\mathrm{Sc}_q$",
  tags: [
    "lichnerowicz",
    "weitzenbock",
    "q-laplacian",
    "categorical-dirac",
    "spin-geometry",
    "self-duality",
    "clifford",
  ],
  uses: [
    "def:categorical-dirac-operator",
    "rem:hodge-laplacian-relation",
    "rem:q-laplacian-expansion",
    "def:q-hodge-star",
    "def:categorical-instanton",
    "thm:categorical-reeb-exists",
    "ex:categorical-reeb-brings",
    "prop:reeb-u1-chart-swap",
  ],
  cites: [
    "lichnerowicz1963",
    "woronowicz1989",
  ],
  lean: {
    ref: "qou:QOU.Lichnerowicz.qDirac",
    validation: "not_checked",
  },
});
