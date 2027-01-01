import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:habiro-coloured-jones-root-value",
  title: "The colour-$N$ cyclotomic sum at a root of $\\Phi_N$ is the value of one Habiro element",
  lean: { ref: "qou:QCalculus.HabiroSeries.evalRoot_coloredJones",
    validation: "not_checked",
  },
  uses: ["prop:habiro-cyclotomic-series", "meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion"],
  cites: ["habiro2008", "lovejoy-osburn"],
  proofs: ["prf:habiro-coloured-jones-root-value"],
  tags: ["habiro-ring", "cyclotomic-expansion", "coloured-jones", "kashaev-invariant", "root-of-unity", "commutative-ring"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "New block for a QCalculus Lean module with no block (bean qou-3cqv, epic qou-qm2d). Module: lean/QCalculus/HabiroColoredJones.lean, no sorry and no axiom. The equality $\\mathrm{ev}_\\zeta(J_N(C)) = \\mathrm{ev}_\\zeta(K(C))$ is evalRoot_coloredJones (named by lean.ref; coloredJones_eq_coloredJonesAt is rfl and is not used as the reference). The vanishing of $(q^{1-N};q)_n$ for $n \\ge N$ is jonesNeg_eq_zero, the longer cut is coloredJones_eq_sum_of_le, $J_1(C) = C_0$ is coloredJones_one, and the remark on families is CyclotomicExpansion.evalRoot_eq. The ring map $\\mathrm{ev}_\\zeta$ and the finite-sum value of a cyclotomic series are evalRoot and evalRoot_series of lean/QCalculus/HabiroCyclotomicSeries.lean. Habiro's existence theorem for the coefficients of a knot is QOU.BraidKnot.HabiroEveryKnot.cyclotomic_expansion (thm:knot-cyclotomic-expansion)." },
  ],
});
