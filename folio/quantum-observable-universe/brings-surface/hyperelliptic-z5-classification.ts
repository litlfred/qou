import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperelliptic-z5-classification",
  tracking: ["qou-fou3"],
  lean: { ref: "qou:QOU.HyperellipticQuintic.minimal_z5_classification", validation: "not_checked" },
  title: "Minimal-genus hyperelliptic curves with faithful $\\mathbb{Z}_5$-symmetry",
  tags: ["riemann-hurwitz", "hyperelliptic", "z5", "classification", "minimal-genus"],
  uses: [
    "def:hyperelliptic-quintic",
  ],
  cites: ["bolza1887"],
  provedIn: {
    cite: "bolza1887",
    locator:
      "§6, pp. 66–69 (classification of genus-2 hyperelliptic Riemann surfaces admitting an order-5 automorphism commuting with the hyperelliptic involution: unique isomorphism class y^2 = x^5 - 1, minimal genus g = 2 since hyperellipticity requires g ≥ 2)",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Cited result (owner card 2026-12-11, verbatim option \"Cite + Lean bean (Recommended)\"): the result is proved in bolza1887 (see provedIn), and this paper does not re-prove it in Lean. The lean.ref, now `QOU.HyperellipticQuintic.minimal_z5_classification` (the previous `BraidKnotOctonion.` prefix named no namespace), takes $g = 2$ as a hypothesis and proves that the branch count $2g + 2$ is $6$; it is a wrapper around the cited theorem. Formalising the cited theorem in Lean is bean qou-fou3." },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Minimal genus $g(X) = 2$ and uniqueness of the isomorphism class $\\mathcal{X}_5 : y^2 = x^5 - 1$ for hyperelliptic Riemann surfaces carrying a faithful $\\mathbb{Z}_5$ automorphism commuting with the hyperelliptic involution are cited (`provedIn`) to Bolza §6, pp. 66--69.",
    },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration minimal_z5_classification takes $g = 2$ as a hypothesis and proves that the branch count $2g + 2$ is then $6$; the minimality of genus $2$ and the isomorphism with $y^2 = x^5 - 1$ are not formalised." },
  ],
});
