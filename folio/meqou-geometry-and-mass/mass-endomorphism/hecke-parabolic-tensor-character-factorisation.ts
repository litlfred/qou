import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:hecke-parabolic-tensor-character-factorisation",
  renamedFrom: ["cor:lr-tensor-character-bridge"],
  title: "Parabolic tensor-product Hecke character factorisation over commutative rings",
  lean: {
    ref: "qou:QOU.SchurWeyl.CharTableRing.char_parabolic",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-separable-quantum-integers", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  proofs: ["prf:hecke-parabolic-tensor-character-factorisation"],
  cites: ["wenzl1988", "macdonald1995", "geckpfeiffer2000", "ram1991"],
  tags: ["littlewood-richardson", "hecke-character", "parabolic-subalgebra"],
});
