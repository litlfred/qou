import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:deturck-gluck-biot-savart-sphere-hyperbolic",
  title:
    "DeTurck–Gluck Theorem 2: the Biot–Savart operator on the 3-sphere and, for fields without divergence, in hyperbolic 3-space",
  lean: {
    ref: "qou:QOU.FluidDynamics.DeTurckGluck.biotSavartIntegrals",
    validation: "not_checked",
  },
  cites: ["deturck-gluck2008", "deturck-gluck-electrodynamics2008"],
  proofs: ["prf:deturck-gluck-biot-savart-sphere-hyperbolic"],
  tags: ["biot-savart", "curl", "three-sphere", "hyperbolic-space", "vector-calculus", "deturck-gluck"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body:
        "New block for a QOU.Core Lean module with no block (bean qou-whlc, epic qou-qm2d). " +
        "Module: lean/QOU/Core/ConeQuadraticBounds.lean (lower, pos, le_one: (1 − max m 0)/2 ≤ ρ² + (1−ρ)² − 2ρ(1−ρ)c ≤ 1 " +
        "for c ≤ m, −1 ≤ c, 0 ≤ ρ ≤ 1, over an ordered commutative ring), no sorry and no axiom; also " +
        "lean/QOU/Core/HalfSpaceGroup.lean (the half-space group acting on the hyperboloid coordinates), counted in shard 2. " +
        "Both are in the import tree of the lean.ref. lean.ref: theorem biotSavartIntegrals : BiotSavartIntegrals " +
        "(lean/QOU/Transcendental/FluidDynamics/DeTurckGluckS3H3/Hyp/Main/BiotSavartIntegrals.lean) := ⟨biotSavartS3, biotSavartH3⟩; " +
        "the Props BiotSavartS3, BiotSavartH3 and the operators S3.BS, S3.leftBS, S3.pot, H3.BS, H3.pot are in " +
        "DeTurckGluckS3H3/BiotSavart/Defs.lean, the kernel in FluidDynamics/DeTurckGluckHelicityBound.lean (kernel, biotSavartM). " +
        "Import tree (676 local modules) has no sorry, admit, axiom or native_decide. The two facts on H³ that show why the H³ part is restricted to divergence-free fields " +
        "(as the full paper deturck-gluck-electrodynamics2008, §3, already notes) are QOU.FluidDynamics.H3.exists_infinite_energy (Hyp/Infinite/ExistsInfiniteEnergy.lean) and " +
        "QOU.FluidDynamics.H3.exists_other_operator (Hyp/NotUnique/ExistsOtherOperator.lean), both sorry-free; they are " +
        "stated in the last paragraph of the block. Real-analytic (T3 archimedean) statement over ℝ.",
    },
  ],
});
