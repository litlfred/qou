import { proof } from "../../schema/builders";

export default proof({
  label: "prf:core-valence-koszul-hybridization-and-bond-angles",
  of: "thm:core-valence-koszul-hybridization-and-bond-angles",
  title:
    "Schur spin-1 core subtraction, Coulson difference factorization, and squared-step cooperativity positivity",
  uses: [
    "thm:core-valence-koszul-hybridization-and-bond-angles",
    "prop:shell-capacity-self-square",
    "prop:kutzelnigg-hybridization-and-zero-fit-lvap",
  ],
  lean: {
    ref: "qou:QOU.Molecular.CoreValenceKoszulHybridizationAndBondAnglesBridge.core_valence_koszul_hybridization_and_cooperativity_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over arbitrary commutative rings and strict linearly ordered commutative rings in `QOU/Molecular/CoreValenceKoszulHybridizationAndBondAnglesBridge.lean` (`core_valence_koszul_hybridization_and_cooperativity_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
