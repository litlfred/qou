import { proof } from "../../schema/builders";

export default proof({
  label: "prf:embeddability-closure",
  of: "thm:embeddability-closure",
  title: "Proof of embeddability closure",
  uses: [
    "thm:embeddability-closure",
    "prop:torus-knot-generators",
  ],
  cites: ["seifert1935"],
});
