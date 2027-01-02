import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-traces-at-roots-of-unity",
  of: "prop:markov-traces-at-roots-of-unity",
  title: "Proof: At a root of unity only finitely many Markov traces are positive",
  uses: ["prop:markov-traces-at-roots-of-unity"],
  cites: ["wenzl1988"],
  lean: { ref: "qou:QOU.WenzlPath.Alcove.wenzl_theorem_3_6_b" },
});
