import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-qou-discrete-symmetry-cpt-exhaustion",
  title:
    "Generic $\\mathbb{Z}_2^3$ involutive grading, $A_d^*$ central-inversion parity, noncommutative $q$-plane anti-automorphism, and unitary rephasing phase counts",
  lean: {
    ref: "qou:QOU.Foundations.GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge.generic_qou_discrete_symmetry_cpt_exhaustion_package",
    validation: "leanok",
  },
  uses: [
    "prop:symmetric-point-channel-collapse",
    "def:aether-parameter",
  ],
  cites: [
    "wick-wightman-wigner1952",
    "kobayashi-maskawa1973",
  ],
  proofs: ["prf:generic-qou-discrete-symmetry-cpt-exhaustion"],
  tags: [
    "discrete-symmetry",
    "cpt",
    "central-inversion",
    "quantum-plane",
    "rephasing",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Machine-checked over any ring `A` and any strict linearly ordered commutative ring `R` (`0 sorry`, `0` `[Field]` or `Matrix` binders, zero global premise instances, standard axioms `[propext, Classical.choice, Quot.sound]`) in `QOU/Foundations/GenericQOUDiscreteSymmetryCPTAndUnwantedOperatorExhaustionBridge.lean` (`generic_qou_discrete_symmetry_cpt_exhaustion_package`). Kept strictly particle-free in Volume IA (`models-of-qous`); the dual 135/125-dps audit and physical operator-fate table live in Volume II (`rem:generic-qou-discrete-symmetry-cpt-exhaustion-comparison`).",
    },
  ],
});
