import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demazure-fiber-markov-trace",
  title: "Proof of the Demazure-fiber Markov-trace functional properties",
  uses: ["prop:demazure-fiber-markov-trace", "prop:macdonald-hook-telescope"],
  cites: ["fulton-harris1991", "macdonald1995"],
});
