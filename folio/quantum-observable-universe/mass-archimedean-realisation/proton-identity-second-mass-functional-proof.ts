import { proof } from "../../schema/builders";

export default proof({
  label: "prf:proton-identity-second-mass-functional",
  title: "Proof that the proton identity is a second mass functional",
  of: "prop:proton-identity-second-mass-functional",
  uses: ["prop:proton-identity-second-mass-functional", "conj:proton-borromean-assembly"],
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonSecondFunctional.identity_split" },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: ProtonTowerPoleOrder.identity_ne_tower_mass, identity_exceeds_paired_bound, twelve_tower_sized, identity_split." },
  ],
});
