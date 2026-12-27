import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quantum-dilogarithm-volume",
  of: "conj:quantum-dilogarithm-binding-energy",
  title: "Derivation of the quantum dilogarithm volume from the topological mass formula",
  uses: ["conj:quantum-dilogarithm-binding-energy", "def:quantum-dilogarithm-volume", "conj:topological-mass-formula", "thm:markov-trace-factorization", "prop:transient-trace-not-dilogarithm", "prf:topological-mass"],
});
