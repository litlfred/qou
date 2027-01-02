import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadron-q-self-correction",
  of: "prop:hadron-q-self-correction-sign",
  title: "Net signed crossing and magnitude of the self-deformation",
  uses: ["prop:hadron-q-self-correction-sign", "def:hadron-q-self-correction", "meqou-foundations:def:quantum-planck-constant"],
});
