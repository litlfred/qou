import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:dirac-propagator",
  title: "The Dirac propagator from the square of the Dirac operator",
  tags: ["dirac", "propagator", "laplacian", "green-function", "ring-level"],
  cites: ["bjorkendrell1964", "connes1994"],
  lean: {
    ref: "qou:MathlibExt.DiracPropagator.dirac_propagator",
    validation: "not_checked",
  },
  uses: ["def:odd-dirac-operator", "thm:odd-dirac-square-laplacian"],
  proofs: ["prf:dirac-propagator"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.DiracPropagator.dirac_propagator. Axioms propext, Classical.choice, Quot.sound at most. Issue #21094." },
  ],
});
