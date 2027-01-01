import { proof } from "../../schema/builders";

export default proof({
  label: "prf:habiro-tail-star-identity",
  renamedFrom: ["meqou-annexes:prf:habiro-tail-star-identity"],
  title: "Proof of the Habiro-tail star identity",
  uses: ["prop:habiro-tail-star-identity"],
  cites: ["masbaum2003"],
  tags: ["habiro-tail", "masbaum", "gaussian-binomial", "bar-involution"],
  citedSteps: [{ cite: "masbaum2003" }],
});
