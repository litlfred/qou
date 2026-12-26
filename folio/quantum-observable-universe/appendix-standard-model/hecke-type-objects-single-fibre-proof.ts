import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-type-objects-single-fibre",
  of: "prop:hecke-type-objects-single-fibre",
  title: "Proof of a braided object whose self-braiding has two Hecke eigenvalues does not split, and among the spins of the single-fibre category only 0 and 1/2 have this property",
  lean: { ref: "qou:QOU.StandardModel.HeckeTypeColourExclusion.heckeType_indecomposable" },
  uses: ["prop:hecke-type-objects-single-fibre"],
});
