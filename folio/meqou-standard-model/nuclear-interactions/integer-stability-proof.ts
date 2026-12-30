import { proof } from "../../schema/builders";

export default proof({
  label: "prf:integer-stability",
  title: "Proof of integer stability of the proton number",
  uses: ["prop:integer-stability", "prop:beta-stability"],
});
