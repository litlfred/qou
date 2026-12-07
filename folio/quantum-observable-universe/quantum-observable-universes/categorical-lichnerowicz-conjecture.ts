import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:categorical-lichnerowicz",
  title:
    "Categorical Lichnerowicz conjecture: $\\Delta_\\nabla^q = \\mathfrak{D}_\\nabla^2 + \\tfrac{1}{4}\\,\\mathrm{Sc}_q$",
  uses: [
    "prop:categorical-lichnerowicz",
    "def:categorical-dirac-operator",
    "def:q-hodge-star",
    "def:categorical-instanton",
    "ex:categorical-reeb-brings",
    "conj:categorical-dq-squared-curvature",
  ],
  cites: ["lichnerowicz1963"],
  tags: ["lichnerowicz", "weitzenbock", "q-laplacian", "categorical-dirac", "spin-geometry"],
});
