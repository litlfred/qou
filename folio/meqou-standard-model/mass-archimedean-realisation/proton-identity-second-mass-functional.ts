import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-identity-second-mass-functional",
  title: "The proton identity is a second mass functional",
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonSecondFunctional.proton_identity_second_mass_functional" },
  uses: [
    "conj:proton-borromean-assembly",
    "meqou-foundations:def:f-bor-borromean-observable",
    "rem:calibration-inputs",
  ],
  tags: ["proton-mass", "muon-mass", "mass-tower"],
  proofs: ["prf:proton-identity-second-mass-functional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-18",
      body: "Owner card tap 15:28:49Z, \"Option B now + R2 as hypothesis\" (thread \"Derive the 12 in the proton mass formula\"): record the proton identity as a second mass functional with the 12 Selected; state the tetrahedron-vacuum reading as a named Lean class with no instance (`QOU/MassTheory/HadronTetrahedronVacuum.lean`). Beans qou-kpja, qou-694w. Audit docs/audits/2026-12-18-proton-twelve-history-and-arithmetic-readings.md §7.",
    },
  ],
});
