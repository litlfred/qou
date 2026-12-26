import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-type-objects-single-fibre",
  title: "A braided object whose self-braiding has two Hecke eigenvalues does not split, and among the spins of the single-fibre category only 0 and 1/2 have this property",
  lean: { ref: "qou:QOU.StandardModel.HeckeTypeColourExclusion.heckeType_spin_iff" },
  uses: ["prop:sm-colour-schur-weyl-commutant"],
  tags: ["colour", "hecke-type", "braiding", "spin-bound"],
  proofs: ["prf:hecke-type-objects-single-fibre"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers HeckeTypeColourExclusion (bean qou-ni4b, corrected statement with the scale z). Preadditive braided monoidal category linear over a commutative ring for part 1; s a unit of a commutative ring with s^16 and s^24 not 1 for parts 2 and 3. The braiding eigenvalues on V_j tensor V_j and the decomposition into the V_j are cited inputs. Sorry-free, no measured value." },
  ],
});
