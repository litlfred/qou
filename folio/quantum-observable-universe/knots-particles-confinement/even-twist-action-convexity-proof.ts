import { proof } from "../../schema/builders";

export default proof({
  label: "prf:even-twist-action-convexity",
  title: "Proof that the even-twist trace is convex",
  uses: ["prop:even-twist-action-convexity"],
});
