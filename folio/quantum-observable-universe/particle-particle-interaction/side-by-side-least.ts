import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:side-by-side-least",
  title: "Without a joining condition two nucleons are cheapest side by side",
  lean: { ref: "qou:QOU.JoiningCost.apart_least" },
  uses: ["def:joined-pair", "thm:borromean-word-minimal"],
  proofs: ["prf:side-by-side-least"],
  tags: ["crossing-number", "joining"],
});
