import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sign-of-q-from-lepton-relation",
  of: "prop:sign-of-q-from-lepton-relation",
  title: "Proof of what distinguishes $q$ from $-q$",
  uses: ["prop:sign-of-q-from-lepton-relation"],
});
