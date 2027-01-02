import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-doublet-one-strand",
  title: "The Higgs doublet is one strand of the bidoublet",
  lean: { ref: "qou:QOU.Confinement.HiggsDoubletStrand.higgs_doublet_one_strand", validation: "not_checked" },
  uses: ["def:higgs-bidoublet-vacuum"],
  tags: ["categorical-higgs", "weak-isospin", "bidoublet", "torus-link"],
});
