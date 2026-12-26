import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twist-family-volume-quadratic-law",
  title:
    "Quadratic law for the Bloch–Wigner volume along the Whitehead deformation curve: $\\lvert V(x) - V(0) + \\lvert x\\rvert^2 \\rvert \\le 16 \\lvert x \\rvert^4$ for $\\lvert x \\rvert \\le 1/4$",
  lean: {
    ref: "qou:QOU.Transcendental.TwistFillingNZ.volume_quadratic_bound",
    validation: "not_checked",
  },
  cites: ["neumann-zagier1985", "thurston1978", "rolfsen"],
  proofs: ["prf:twist-family-volume-quadratic-law"],
  tags: [
    "hyperbolic-volume",
    "bloch-wigner",
    "dilogarithm",
    "twist-knots",
    "neumann-zagier",
    "dehn-filling",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). Module: lean/QOU/Transcendental/BraidKnotOctonion/TwistFillingNZ/VolumeQuadraticBound.lean (`volume_quadratic_bound`), no sorry and no axiom. Proof route: `hasDerivAt_Vx_ray` (the derivative along the ray), `norm_ell_sub_le`, `norm_sch_sub_one_le`, then the mean value inequality; `Vx_zero` gives $V(0) = 4\\,\\mathrm{Cl}_2(\\pi/2)$. Core modules covered (shard 2, W4): FillingContraction (the filling map is a contraction, `fillGen`), TwistFillingNZAlgebra, TwistFillingQr, TwistFillingQuadratic, WhiteheadDeformationCurve (shapes along the curve; `TwistFillingVolume.curveVolume_eq`). The twist-knot reading $V(x_k) = \\mathrm{Vol}(K_n)$ rests on Thurston's hyperbolic Dehn filling theorem, cited and not formalised; it is a remark, not part of the statement.",
    },
  ],
});
