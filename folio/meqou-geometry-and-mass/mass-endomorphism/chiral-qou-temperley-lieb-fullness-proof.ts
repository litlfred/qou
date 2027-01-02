import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chiral-qou-temperley-lieb-fullness",
  title: "Proof of prop:chiral-qou-temperley-lieb-fullness",
  proves: "prop:chiral-qou-temperley-lieb-fullness",
  uses: ["prop:chiral-qou-temperley-lieb-fullness"],
  tags: ["temperley-lieb", "wenzl-bridge", "markov-trace", "qou-axioms"],
});
