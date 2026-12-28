import { proof } from "../../schema/builders";

export default proof({
  label: "prf:side-by-side-least",
  of: "prop:side-by-side-least",
  title: "Without a joining condition two nucleons are cheapest side by side",
  uses: ["prop:side-by-side-least", "thm:borromean-word-minimal"],
  lean: { ref: "qou:QOU.JoiningCost.apart_least" },
});
