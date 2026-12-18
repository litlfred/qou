import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperelliptic-z5-classification",
  lean: { ref: "qou:QOU.BringsSurface.BolzaHyperellipticZ5.bolza_hyperelliptic_z5_classification", validation: "leanok" },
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
      kind: "note",
      date: "2026-12-16",
      body: "Lean (bean qou-fou3): `QOU.BringsSurface.BolzaHyperellipticZ5.bolza_hyperelliptic_z5_classification` (`QOU/BringsSurface/BolzaHyperellipticZ5Classification.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) proves the prime-order $\\mathbb{Z}_5$ branch-orbit decomposition $|B| = 5a + b$ ($b \\le 2$), refutes genus $1$ ($|B| = 4$), derives minimal genus $g \\ge 2$ and uniqueness of the $g = 2$ split ($a = 1, b = 1$), proves the cyclotomic branch-orbit product $\\prod_{k=0}^4 (X - \\zeta^k a) = X^5 - a^5$ in `R[X]` and commuting $\\mathbb{Z}_5 \\times \\mathbb{Z}_2$ invariance of $\\mathcal{X}_5 : y^2 = x^5 - 1$, and identifies the $c = \\infty$ and $c = 0$ fixed-point charts by projective swap and affine inversion.",
    },
    {
      kind: "status",
      date: "2026-12-09",
      body: "Minimal genus $g(X) = 2$ and uniqueness of the isomorphism class $\\mathcal{X}_5 : y^2 = x^5 - 1$ for hyperelliptic Riemann surfaces carrying a faithful $\\mathbb{Z}_5$ automorphism commuting with the hyperelliptic involution are cited (`provedIn`) to Bolza §6, pp. 66--69.",
    },
    { kind: "caveat", date: "2026-11-29", body: "(Resolved 2026-12-16: `lean.ref` now points at `QOU.BringsSurface.BolzaHyperellipticZ5.bolza_hyperelliptic_z5_classification`.) Previously `minimal_z5_classification` took $g = 2$ as a hypothesis and proved only $2g + 2 = 6$." },
  ],
});
