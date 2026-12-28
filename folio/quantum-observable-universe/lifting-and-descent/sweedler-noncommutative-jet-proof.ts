import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sweedler-noncommutative-jet",
  title: "Proof: Sweedler's algebra is the noncommutative jet of $k[\\mathbb{Z}/2]$",
  uses: ["prop:sweedler-noncommutative-jet"],
  lean: { ref: "qou:QOU.LiftingDescent.Sweedler.sweedler_jet_every_item" },
});
