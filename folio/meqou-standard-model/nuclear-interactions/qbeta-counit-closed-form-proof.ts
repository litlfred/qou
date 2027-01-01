import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qbeta-counit-closed-form",
  title: "Proof of the coordinate-sum closed form of the neutron-proton difference",
  uses: ["prop:qbeta-counit-closed-form", "def:typed-crossing-operator", "rem:energy-scale-planck"],
});
