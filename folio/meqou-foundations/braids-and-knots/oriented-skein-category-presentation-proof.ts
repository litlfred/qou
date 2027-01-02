import { proof } from "../../schema/builders";

export default proof({
  label: "prf:oriented-skein-category-presentation",
  of: "prop:oriented-skein-category-presentation",
  title: "Proof: The oriented skein category by generators and relations",
  uses: ["prop:oriented-skein-category-presentation"],
  cites: ["reshetikhin-turaev1990", "turaev1994"],
  lean: { ref: "qou:QOU.OrientedSkein.Diagram.oriented_skein_presentation" },
});
