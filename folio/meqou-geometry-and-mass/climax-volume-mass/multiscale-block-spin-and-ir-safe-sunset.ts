import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:multiscale-block-spin-and-ir-safe-sunset",
  title:
    "Momentum-shifted Plancherel sunset suppression, dyadic shell intrinsic-dimension bounds, noncommutative block-spin Schur inversion, and contraction-window quarantine",
  lean: {
    ref: "qou:QOU.StandardModel.MultiscaleBlockSpinAndIRSafeSunsetBridge.multiscale_block_spin_and_ir_safe_sunset_package",
  },
  uses: [
    "def:knot-operator-energy",
    "thm:adstar-generic-homology-rhombus-and-small-t-window",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: [
    "glimm1981",
    "wilson1971",
    "schur1911",
    "amelunxen-lotz-mccoy-tropp2014",
  ],
  proofs: ["prf:multiscale-block-spin-and-ir-safe-sunset"],
  tags: [
    "block-spin",
    "schur-complement",
    "dyadic-shells",
    "sunset-bound",
    "spectral-bounds",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` and any associative ring `A` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` or `Matrix` binders) in `QOU/StandardModel/MultiscaleBlockSpinAndIRSafeSunsetBridge.lean` (`multiscale_block_spin_and_ir_safe_sunset_package`). Kept strictly particle-free in Volume IB (`climax-volume-mass`); 120-dps lattice-torus sunset, dyadic-shell, and Lieb--Tropp comparisons live in Volume III (`rem:multiscale-block-spin-and-ir-safe-sunset-comparison`).",
    },
  ],
});
