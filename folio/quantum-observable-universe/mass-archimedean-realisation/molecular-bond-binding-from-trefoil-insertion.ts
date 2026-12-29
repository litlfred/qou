import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:molecular-bond-binding-from-trefoil-insertion",
  title: "Molecular bond binding energy from inverse-trefoil insertion",
  lean: {
    ref: "qou:QOU.BraidKnot.bondEnergy_n_scaling",
    validation: "trivial",
  },
  uses: ["prop:confined-knot-binding"],
  proofs: ["prf:molecular-bond-binding-from-trefoil-insertion"],
  cites: ["adams1985hyperbolic"],
  tags: [
    "binding-mechanism",
    "molecular-bond",
    "covalent-bond",
    "inverse-trefoil",
    "hartree-energy",
    "wedderburn",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-12-29", body: "The Lean `bondEnergy_n_scaling` is linearity of the weighted channel sum in a common factor `n`, proved by `ring`; the identification of the sum with a bond energy and of the per-channel shifts with trefoil insertions is not derived. Marked trivial under the owner ruling of 2026-12-22 (RT-3 rank 3, owner card 2026-12-29); bean qou-da6d." },
  ],
});
