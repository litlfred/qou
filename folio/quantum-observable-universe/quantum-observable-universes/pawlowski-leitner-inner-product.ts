import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:pawlowski-leitner-inner-product",
  title: "Inner product on intertwiner spaces",
  proofs: ["prf:pawlowski-leitner-inner-product"],
  lean: { ref: "qou:QOU.PawLeiInnerProduct.pawLei_pos_def",
    validation: "not_checked",
  },
  uses: [
    "prop:pawlowski-leitner-basis",
    "rem:adjoint-trace",
    "rem:spin-half-representation",
  ],
  authorNotes: [
    { kind: "caveat", body: "The proved statement takes the orthogonality of the family $T_{\\lambda}$ as a hypothesis (`pl_gt`). That the Gelfand--Tsetlin intertwiners satisfy it, and that they form a basis, is the Remark, argued by Schur's lemma and the Clebsch--Gordan count rather than formalised." },
  ],
  tags: ["inner-product", "intertwiner", "orthogonality", "pawlowski-leitner"],
  cites: [
    "leitnerpawloski2004",
    "okounkov-vershik1996",
    "kassel1995",
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/pawlowski-leitner-inner-product-0.svg", blockIndex: 0, hash: "8e1ade416d27" },
  ],

});
