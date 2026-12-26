import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:koide-from-fibre-dimension",
  title: "Koide's quotient from the dimension assigned to the spin-one-half fibre: two thirds exactly when the dimension squared is four",
  lean: { ref: "qou:QOU.StandardModel.KoideFibreDimension.koide_from_dimension" },
  uses: ["prop:koide-fibre-generation-weight", "prop:spin-labels"],
  tags: ["koide", "fibre-functor", "schur-weyl"],
  proofs: ["prf:koide-from-fibre-dimension"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers KoideFibreDimension (front F3e, epic qou-mfx2). Commutative ring with the stated units. Sorry-free, no measured value." },
  ],
});
