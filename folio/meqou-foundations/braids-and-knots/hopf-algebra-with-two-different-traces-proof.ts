import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hopf-algebra-with-two-different-traces",
  of: "prop:hopf-algebra-with-two-different-traces",
  title: "Proof: A Hopf algebra with two different traces",
  uses: ["prop:hopf-algebra-with-two-different-traces"],
  lean: { ref: "qou:QOU.BraidsAndKnots.BarrettWestburyBorel.example_3_5" },
});
