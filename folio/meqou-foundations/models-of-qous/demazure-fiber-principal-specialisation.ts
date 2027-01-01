import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:demazure-fiber-principal-specialisation",
  title: "Demazure-fiber functional under principal specialisation and saturation at the longest word",
  lean: {
    ref: "qou:Demazure.fiber_trace",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:demazure-fiber-principal-specialisation"],
  cites: ["lecouvey2007", "macdonald1995"],
  tags: ["demazure", "markov-trace", "schur-polynomial", "tableaux"],
});
