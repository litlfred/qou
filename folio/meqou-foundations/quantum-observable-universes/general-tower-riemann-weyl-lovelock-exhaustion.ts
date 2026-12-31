import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:general-tower-riemann-weyl-lovelock-exhaustion",
  title:
    "General-tower Riemann--Weyl--Ricci curvature decomposition and Lovelock uniqueness of spatial dimension $d = 3$",
  lean: {
    ref: "qou:QOU.Geometry.GeneralTowerRiemannWeylLovelock.general_tower_riemann_weyl_lovelock_package",
    validation: "leanok",
  },
  uses: [
    "thm:generic-qou-completeness",
    "def:quantum-observable-universe",
  ],
  cites: [
    "weyl1923",
    "witten1988gravity",
  ],
  proofs: ["prf:general-tower-riemann-weyl-lovelock-exhaustion"],
  tags: [
    "curvature",
    "weyl-tensor",
    "lovelock",
    "dimension-selection",
    "general-tower",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any strictly ordered commutative ring `R` and natural dimensions `D, d` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Geometry/GeneralTowerRiemannWeylLovelockGravityExhaustionBridge.lean` (`general_tower_riemann_weyl_lovelock_package`). Kept strictly particle-free in Volume IA (`quantum-observable-universes`); the dual 135/130-dps atlas across `d = 1..9` and Tier-2 continuum Lovelock-variational quarantine live in Volume IB (`rem:general-tower-riemann-weyl-lovelock-exhaustion-comparison`).",
    },
  ],
});
