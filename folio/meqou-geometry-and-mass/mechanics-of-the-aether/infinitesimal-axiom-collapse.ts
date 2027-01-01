import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:infinitesimal-axiom-collapse",
  title: "Infinitesimal relaxations of the categorical axioms collapse to the strict axioms",
  lean: { ref: "qou:QOU.AppendixSurreals.RelaxationsCollapse.infinitesimal_relaxations_collapse" },
  uses: ["meqou-foundations:def:quantum-observable-universe"],
  tags: ["surreal-numbers", "infinitesimal", "frobenius-algebra", "observability"],
});
