import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-twisted-koszul-and-generic-bsm-pullback",
  of: "thm:photon-twisted-koszul-and-generic-bsm-pullback",
  title:
    "Symmetric inverse-sum expansion, commutator right-cancellation, and parametric Weinberg square completion",
  uses: [
    "thm:photon-twisted-koszul-and-generic-bsm-pullback",
    "meqou-foundations:thm:twisted-koszul-and-parametric-width-pullback",
    "rem:sm-lagrangian-selection-rules",
  ],
  lean: {
    ref: "qou:QOU.Core.GenericBSMDeformationAndPhotonKoszulBridge.photon_twisted_koszul_and_generic_bsm_package",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked item-by-item over associative algebras, commutative rings, and strict linearly ordered commutative rings in `QOU/Core/GenericBSMDeformationAndPhotonKoszulBridge.lean` (`photon_twisted_koszul_and_generic_bsm_package`; `0` `sorry`, `0` custom axioms, `0` `[Field]` binders, `0` `ℝ`/`ℂ`/`ℚ`).",
    },
  ],
});
