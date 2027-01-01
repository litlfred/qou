import { proof } from "../../schema/builders";

export default proof({
  label: "prf:crystal-isospin-degeneracy",
  renamedFrom: ["rem:crystal-isospin-degeneracy-sketch"],
  of: "prop:crystal-isospin-degeneracy",
  title: "Proof that the sign twist exchanges conjugate Wedderburn blocks",
  uses: ["prop:crystal-isospin-degeneracy", "meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks"],
  lean: {
    ref: "qou:QOU.BraidKnot.CentralIdempotentInvolution.hashMap_centralIdem",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: hashMap_σInv." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "Rewritten for the sign-twist restatement (PR #14954). The earlier crystal-model sketch is in fsh-guts at retired-blocks/mass-archimedean-realisation/crystal-isospin-degeneracy-proof.md.",
    },
  ],
});
