import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hyperelliptic-z5-classification",
  lean: { ref: "qou:RiemannRoch.Hyperelliptic.hyperelliptic_z5_curves", validation: "leanok" },
  title: "Minimal-genus hyperelliptic curves with faithful $\\mathbb{Z}_5$-symmetry",
  tags: ["riemann-hurwitz", "hyperelliptic", "z5", "classification", "minimal-genus"],
  uses: [
    "def:hyperelliptic-quintic",
  ],
  cites: ["bolza1887"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-24",
      body: "Lean, nothing cited (issue #18698, bean qou-9dai): `RiemannRoch.Hyperelliptic.hyperelliptic_z5_curves` (QOU/MathlibExt/Hyperelliptic/Classification.lean) bundles, over any algebraically closed field with $2, 5 \\neq 0$: the least genus and the model $y^2 = x^5z - z^6$ (`BraidKnotOctonion.HyperellipticZ5.hyperelliptic_z5_classification`); every function field of degree 2 over $k(x)$ with an automorphism of order 5 preserving $k(x)$ is $y^2 = G(x, 1)$ with $G$ a curve of its genus with a faithful $\\mathbb{Z}_5$-symmetry (`exists_z5`, from `exists_hyperelliptic_eq`, `genus_hyperelliptic`, `exists_mobius`, `exists_curveIso`); and every function field of genus 2 with an automorphism of order 5 is $k(x', y')$, $y'^2 = x'^5 - 1$ (`bolza_of_genus_two`). Axioms propext, Classical.choice, Quot.sound.",
    },
    {
      kind: "note",
      date: "2026-12-16",
      body: "Branch-orbit count in Lean (bean qou-fou3): `QOU.BringsSurface.BolzaHyperellipticZ5.bolza_hyperelliptic_z5_classification` (`QOU/BringsSurface/BolzaHyperellipticZ5Classification.lean`, Stage T2 over generic `[CommRing R]`, axioms propext, Classical.choice, Quot.sound only) proves the prime-order $\\mathbb{Z}_5$ branch-orbit decomposition $|B| = 5a + b$ ($b \\le 2$), refutes genus $1$ ($|B| = 4$), derives minimal genus $g \\ge 2$ and uniqueness of the $g = 2$ split ($a = 1, b = 1$), proves the cyclotomic branch-orbit product $\\prod_{k=0}^4 (X - \\zeta^k a) = X^5 - a^5$ in `R[X]` and commuting $\\mathbb{Z}_5 \\times \\mathbb{Z}_2$ invariance of $\\mathcal{X}_5 : y^2 = x^5 - 1$, and identifies the $c = \\infty$ and $c = 0$ fixed-point charts by projective swap and affine inversion.",
    },
  ],
});
