import { proof } from "../../schema/builders";

export default proof({
  label: "prf:confinement-level-all-braids",
  of: "prop:confinement-level-all-braids",
  title: "Proof that all braids on $n$ strands have the same confinement level",
  lean: { ref: "qou:QOU.SchurWeyl.ConfinementLevelOfBlocks.confinement_every_item" },
  uses: ["prop:confinement-level-all-braids", "def:confinement-level"],
});
