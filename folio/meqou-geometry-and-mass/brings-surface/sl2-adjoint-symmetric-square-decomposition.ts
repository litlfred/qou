import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:sl2-adjoint-symmetric-square-decomposition",
  renamedFrom: ["prop:sym2-adjoint-traceless-spin-two"],
  title: "Symmetric square of the adjoint $\\mathfrak{sl}_2$ triplet: $\\mathrm{Sym}^2(V_1) \\cong V_0 \\oplus V_2$",
  lean: {
    ref: "qou:SL2.unitary_sym2_adjoint",
    validation: "leanok",
  },
  uses: ["meqou-foundations:thm:su2-emergence", "meqou-foundations:prop:spin-labels", "meqou-foundations:prop:su2-clebsch-gordan", "meqou-foundations:ex:spin-labels-su2"],
  proofs: ["prf:sl2-adjoint-symmetric-square-decomposition"],
  cites: ["fulton-harris1991"],
  tags: ["sl2-representation", "symmetric-square", "clebsch-gordan"],
});
