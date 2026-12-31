import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-twelve-koszul-augmentation-and-cusp-neutrality",
  of: "thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
  title:
    "Split cusp-kernel projection, Koszul mapping-cone divisibility, and non-negative degree-zero cancellation",
  uses: [
    "thm:proton-twelve-koszul-augmentation-and-cusp-neutrality",
    "prop:proton-identity-second-mass-functional",
    "prop:proton-muon-stokes-ahat-and-factor-two",
  ],
  lean: {
    ref: "qou:QOU.MassTheory.CuspNeutralityAndCrossSectorKoszulBridge.proton_twelve_koszul_augmentation_and_cusp_neutrality_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over additive commutative groups, commutative rings, and strict linearly ordered commutative rings in `QOU/MassTheory/CuspNeutralityAndCrossSectorKoszulBridge.lean` and `QOU/MassTheory/ProtonTwelveKoszulAugmentationBridge.lean` (`proton_twelve_koszul_augmentation_and_cusp_neutrality_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
