import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:proton-second-mass-functional",
  title: "The proton identity is a second mass functional",
  lean: { ref: "qou:QOU.MassTheory.MTower.ProtonSecondFunctional.identity_split" },
  uses: [
    "conj:proton-borromean-assembly",
    "def:f-bor-borromean-observable",
    "rem:mtower-assumed-principles",
  ],
  tags: ["proton-mass", "mass-tower", "pole-order"],
  proofs: ["prf:proton-second-mass-functional"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-15",
      body: "Bean qou-kpja, Option B of docs/audits/2026-12-07-proton-identity-second-functional.md §4 (owner card in thread \"Work the strangler and mass-formula beans\"). States only what the Lean proves; no number moves. The integer 12 is not computed here.",
    },
  ],
});
