import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-term-range-active-orbitals",
  of: "prop:wigner-term-range-active-orbitals",
  title: "Proof: The range of the Wigner term is set by the active orbitals",
  uses: ["prop:wigner-term-range-active-orbitals"],
  lean: { ref: "qou:QOU.Nuclear.WignerRangeFromPairStrength.localized_iff_deep_strength_zero" },
});
