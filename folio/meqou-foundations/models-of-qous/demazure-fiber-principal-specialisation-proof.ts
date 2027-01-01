import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demazure-fiber-principal-specialisation",
  title: "Proof of prop:demazure-fiber-principal-specialisation",
  proves: "prop:demazure-fiber-principal-specialisation",
  uses: ["prop:demazure-fiber-principal-specialisation", "prop:macdonald-hook-content-telescope"],
  cites: ["macdonald1995"],
  tags: ["demazure", "markov-trace", "schur-polynomial", "tableaux"],
});
