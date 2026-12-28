import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pilot-waves-joined",
  title: "Joining two pilot waves gives the pairing",
  uses: ["def:pilot-wave", "prop:categorical-pairing-forms"],
});
