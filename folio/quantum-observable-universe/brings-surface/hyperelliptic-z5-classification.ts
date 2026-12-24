import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperelliptic-z5-classification",
  lean: { ref: "qou:BraidKnotOctonion.HyperellipticZ5.hyperelliptic_z5_classification", validation: "leanok" },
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
    {
      kind: "status",
      date: "2026-12-22",
      body: "Lean (bean 9dai): `hyperelliptic_z5_classification` proves, over any algebraically closed field where $2$ and $5$ are nonzero, that the least genus is $2$, that $y^2 = x^5 - 1$ has genus $2$ and a faithful $\\mathbb{Z}_5$-symmetry, and that every genus-2 curve $y^2 = F(x, z)$ with such a symmetry is isomorphic to it. That a hyperelliptic Riemann surface has such an equation, and its automorphisms commuting with $\\iota$ such a form, is cited.",
    },
    {
      kind: "note",
      date: "2026-12-16",
      body: "Branch-orbit count in Lean (bean qou-fou3): `QOU.BringsSurface.BolzaHyperellipticZ5.bolza_hyperelliptic_z5_classification` (`QOU/BringsSurface/BolzaHyperellipticZ5Classification.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) proves the prime-order $\\mathbb{Z}_5$ branch-orbit decomposition $|B| = 5a + b$ ($b \\le 2$), refutes genus $1$ ($|B| = 4$), derives minimal genus $g \\ge 2$ and uniqueness of the $g = 2$ split ($a = 1, b = 1$), proves the cyclotomic branch-orbit product $\\prod_{k=0}^4 (X - \\zeta^k a) = X^5 - a^5$ in `R[X]` and commuting $\\mathbb{Z}_5 \\times \\mathbb{Z}_2$ invariance of $\\mathcal{X}_5 : y^2 = x^5 - 1$, and identifies the $c = \\infty$ and $c = 0$ fixed-point charts by projective swap and affine inversion.",
    },
  ],
});
