import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-casimir-centre",
  title: "Proof of the description of the centre",
  uses: ["prop:q-casimir-centre", "prop:q-casimir-exists"],
});
