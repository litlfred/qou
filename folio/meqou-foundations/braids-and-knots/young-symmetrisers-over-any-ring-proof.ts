import { proof } from "../../schema/builders";

export default proof({
  label: "prf:young-symmetrisers-over-any-ring",
  of: "prop:young-symmetrisers-over-any-ring",
  title: "Proof: Young symmetrisers of the Hecke algebra over any commutative ring",
  uses: ["prop:young-symmetrisers-over-any-ring", "prop:murphy-basis", "prop:hecke-semisimple-criterion"],
  lean: { ref: "qou:QOU.BraidKnot.AistonMorton.aiston_morton_theorem_5_5" },
});
