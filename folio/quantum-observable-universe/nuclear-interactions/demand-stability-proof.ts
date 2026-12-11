import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demand-stability",
  title: "Proof of the demand characterisation of nuclear and atomic stability",
  uses: ["prop:demand-stability", "def:demand-profile", "def:derived-atom", "rem:periodic-table-demand"],
});
