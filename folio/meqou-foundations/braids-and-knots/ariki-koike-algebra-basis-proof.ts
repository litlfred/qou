import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ariki-koike-algebra-basis",
  of: "prop:ariki-koike-algebra-basis",
  title: "Proof: A basis of the Ariki–Koike algebra over every ring",
  uses: ["prop:ariki-koike-algebra-basis"],
  lean: { ref: "qou:ArikiKoike.words_independent" },
});
