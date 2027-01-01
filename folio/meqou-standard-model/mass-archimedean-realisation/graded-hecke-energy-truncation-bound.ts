import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:graded-hecke-energy-degree-bound",
  proofs: ["prf:graded-hecke-energy-degree-bound"],
  renamedFrom: [
    "prop:graded-hecke-energy-truncation-bound",
    "conj:graded-hecke-energy-truncation-bound",
  ],
  title:
    "Graded Hecke energy bound: $P_K(q)$ has at most as many nonzero grades as its module has degrees of generators",
  lean: {
    ref: "qou:MathlibExt.KLR.IsGradedModule.hom_degrees_bound",
    validation: "validated",
  },
  uses: [
    "rem:mass-spectrum-generating-function",
    "thm:hecke-level-one-klr",
  ],
  cites: ["khovanovlauda2009", "brundankleshchev2009"],
  tags: [
    "graded-hecke-energy",
    "truncation",
    "computational-bound",
    "klr-module",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Bean qou-51qt; owner card tap 01:48:49Z, option \"Replace both and merge\". Lean: `hom_degrees_bound` for the number of nonzero terms, over any commutative ring; the indecomposable case and the realisation of every finite set of degrees are in the same file, `MathlibExt/KLR/Grading.lean`. The module of a knot is read as a graded module over one level-one algebra. The former bound by the confinement level and its table are in the Recycle Bin, retired-blocks/mass-theory." },
  ],
});
