import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-harmonic-types",
  title: "Proof of the classification of the harmonics of Bring's surface by S5 type",
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringHarmonicTypes.bring_harmonic_types_every_item" },
  uses: ["prop:bring-harmonic-types", "prop:bring-holomorphic-differentials", "prop:bring-quotient-genus"],
});
