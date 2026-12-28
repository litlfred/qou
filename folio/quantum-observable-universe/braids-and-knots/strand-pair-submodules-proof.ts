import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strand-pair-submodules",
  of: "prop:strand-pair-submodules",
  title: "Proof that two coloured strands split into two simple parts",
  uses: ["prop:strand-pair-submodules"],
  lean: { ref: "qou:MathlibExt.QuantumTensorSquare.strand_pair_submodules_every_item" },
});
