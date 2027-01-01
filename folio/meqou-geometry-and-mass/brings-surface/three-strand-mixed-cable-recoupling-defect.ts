import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strand-mixed-cable-recoupling-defect",
  renamedFrom: ["prop:mixed-cable-recoupling-defect"],
  title: "Three-strand $(2,1)$ recoupling trace identity and multiplicativity defect criterion",
  lean: {
    ref: "qou:QOU.StandardModel.N18Recoupling.mixed_cable_multiplicative_iff",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:aether-parameter"],
  proofs: ["prf:three-strand-mixed-cable-recoupling-defect"],
  cites: ["kirillov-reshetikhin1989", "kauffman-lins1994", "temperley-lieb1971"],
  tags: ["temperley-lieb", "recoupling", "three-strand", "multiplicativity-defect"],
});
