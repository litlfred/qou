import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:mueger-centre-spin-label-model",
  title: "In the spin-label model the Müger centre is trivial at generic q, everything at q equal to one, and at level k the simple current is Tannakian exactly when four divides k",
  lean: { ref: "qou:QOU.StandardModel.FreezeOut.not_both_trivial_of_generic" },
  uses: ["conj:sm-gauge-truncation"],
  tags: ["mueger-centre", "ribbon-twist", "freeze-out", "de-equivariantisation"],
  proofs: ["prf:mueger-centre-spin-label-model"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 1). Covers FreezeOutMuegerCentre. The conjecture class FreezeOutIsMuegerDeequivariantisation (freeze-out is de-equivariantisation by the Müger centre) has no instance and is not adopted here. . Sorry-free, no measured value." },
  ],
});
