import { proof } from "../../schema/builders";

export default proof({
  label: "prf:dist-presentation",
  title: "Proof of Proposition 5.2.2",
  of: "prop:dist-presentation",
  uses: ["prop:dist-presentation", "prop:field-normal-forms", "prop:field-gs-criterion"],
  cites: ["leitner2005"],
});
