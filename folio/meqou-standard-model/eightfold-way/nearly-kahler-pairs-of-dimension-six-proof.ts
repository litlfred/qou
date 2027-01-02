import { proof } from "../../schema/builders";

export default proof({
  label: "prf:nearly-kahler-pairs-of-dimension-six",
  of: "prop:nearly-kahler-pairs-of-dimension-six",
  title: "Proof: Nearly Kähler pairs of dimension six",
  uses: ["prop:nearly-kahler-pairs-of-dimension-six"],
  lean: { ref: "qou:MathlibExt.ThreeSymmetric.IsNearlyKahlerPair.classification" },
});
