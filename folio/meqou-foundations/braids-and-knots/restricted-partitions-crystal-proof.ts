import { proof } from "../../schema/builders";

export default proof({
  label: "prf:restricted-partitions-crystal",
  lean: { ref: "qou:QOU.BraidKnot.MurphyRestricted.restricted_partitions_crystal" },
  of: "prop:restricted-partitions-crystal",
  title: "Proof that the restricted partitions are the crystal component of the empty partition",
  uses: ["prop:restricted-partitions-crystal", "prop:hecke-simple-modules-restricted"],
});
