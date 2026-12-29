import { proof } from "../../schema/builders";

export default proof({
  label: "prf:real-q-from-lepton-relation",
  of: "prop:real-q-from-lepton-relation",
  title: "Proof that the lepton relation makes $q$ real",
  uses: ["prop:real-q-from-lepton-relation"],
});
