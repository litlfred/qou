import { proof } from "../../schema/builders";

export default proof({
  label: "prf:observable-mtc-modular",
  of: "prop:observable-mtc-modular",
  title: "Proof that the truncated category at $q = e^{i\\pi/N}$ is modular",
  uses: ["prop:observable-mtc-modular", "def:observable-mtc"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLGluedBraided.isModularFamily_of_isPrimitiveRoot" },
});
