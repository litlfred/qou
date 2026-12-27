import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-integers-vanish-only-at-roots-of-unity",
  of: "prop:quantum-integers-vanish-only-at-roots-of-unity",
  title: "Proof: A quantum integer vanishes at a root of unity and never at real q > 1",
  uses: ["prop:quantum-integers-vanish-only-at-roots-of-unity"],
  lean: { ref: "qou:QOU.EightfoldWay.WritheIndependenceGluonObjectiveAndFreezeOutDichotomy.root_of_unity_clearedQInt_vanishes" },
});
