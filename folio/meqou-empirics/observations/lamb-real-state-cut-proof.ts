import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lamb-real-state-cut",
  of: "thm:lamb-real-state-cut",
  title: "Proof that the real states give the literature cut",
  uses: ["thm:lamb-real-state-cut", "prop:lamb-literature-cut-moment"],
  lean: { ref: "qou:QOU.StandardModel.LambRealStateCut.realStateCut_eq_litCut" },
});
