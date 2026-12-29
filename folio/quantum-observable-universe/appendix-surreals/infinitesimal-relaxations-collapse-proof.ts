import { proof } from "../../schema/builders";

export default proof({
  label: "prf:infinitesimal-relaxations-collapse",
  title: "Proof that axioms relaxed by an infinitesimal are the strict axioms",
  uses: ["prop:infinitesimal-relaxations-collapse"],
  lean: { ref: "qou:QOU.AppendixSurreals.RelaxationsCollapse.infinitesimal_relaxations_collapse" },
});
