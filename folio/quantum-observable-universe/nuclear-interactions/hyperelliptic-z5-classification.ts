import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperelliptic-z5-classification",
  lean: { ref: "qou:QOU.X5Classification.minimal_z5_classification_core", validation: "not_checked" },
  title: "Minimal-genus hyperelliptic curves with faithful $\\mathbb{Z}_5$-symmetry",
  tags: ["riemann-hurwitz", "hyperelliptic", "z5", "classification", "minimal-genus"],
  uses: [
    "def:hyperelliptic-quintic",
  ],
  cites: ["bolza1887"],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration minimal_z5_classification takes $g = 2$ as a hypothesis and proves that the branch count $2g + 2$ is then $6$; the minimality of genus $2$ and the isomorphism with $y^2 = x^5 - 1$ are not formalised." },
  ],
});
