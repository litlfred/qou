import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-jones-polynomial",
  of: "prop:torus-link-jones-polynomial",
  title: "Proof: The Jones polynomial of every torus link",
  uses: ["prop:torus-link-jones-polynomial", "prop:rosso-jones-hecke-canonical-bilinear-form"],
  lean: { ref: "qou:QOU.Archimedean.RossoJonesClosed.markov_torusLink_closed" },
});
