import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:demazure-fiber-principal-specialisation",
  renamedFrom: ["prop:demazure-fiber-markov-trace"],
  title: "Demazure-fiber functional under principal specialisation and saturation at the longest word",
  lean: {
    ref: "qou:Demazure.fiber_trace",
    validation: "leanok",
  },
  computation: {
    engine: "sympy",
    script: "computations/demazure_markov_trace.py",
    witness: "computations/demazure-markov-trace.witness.json",
    status: "verified",
    requires: ["sympy"],
  },
  uses: ["prop:macdonald-hook-content-telescope"],
  proofs: ["prf:demazure-fiber-principal-specialisation"],
  cites: ["lecouvey2007", "macdonald1995"],
  tags: ["demazure", "markov-trace", "schur-polynomial", "tableaux"],
});
