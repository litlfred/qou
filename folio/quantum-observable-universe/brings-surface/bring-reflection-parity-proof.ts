import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-reflection-parity",
  title: "Proof of the reflection parity of the harmonics of Bring's surface",
  lean: { ref: "qou:QOU.BraidKnotOctonion.BringReflection.bring_reflection_parity_every_item" },
  uses: ["prop:bring-reflection-parity", "prop:bring-weierstrass-point-orbits"],
});
