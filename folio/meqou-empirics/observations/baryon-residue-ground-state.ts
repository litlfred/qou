import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:baryon-residue-ground-state",
  title: "The proton is lowest in its baryon residue class, from a mass floor per baryon",
  lean: { ref: "qou:QOU.StandardModel.BaryonSector.baryonMod_of_floor", validation: "leanok" },
  proofs: ["prf:baryon-residue-ground-state"],
  tags: ["proton-decay"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "The proved part of conj:baryon-number-superselection, which stays open: conditions 1 to 3 are hypotheses about the physical spectrum. `floor_of_total_binding` proves that the earlier hypothesis, one ceiling on the total binding of every state, implies condition 3. Bean qou-ga9g." },
  ],
});
