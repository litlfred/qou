import { proof } from "../../schema/builders";

export default proof({
  label: "prf:trace-locality-meets-gs-non-locality",
  title: "Proof of the locality / non-locality reconciliation",
  lean: { ref: "qou:QOU.SchurWeyl.MarkovLocality.markov_locality_every_item" },
  uses: ["prop:trace-locality-meets-gs-non-locality"],
});
