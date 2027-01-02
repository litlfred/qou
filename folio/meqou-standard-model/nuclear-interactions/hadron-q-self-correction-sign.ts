import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hadron-q-self-correction-sign",
  proofs: ["prf:hadron-q-self-correction"],
  title:
    "Sign of the hadron self-deformation of $q$",
  tags: [
    "effective-q",
    "hadron",
    "linking-number",
    "beta-decay",
  ],
  lean: { ref: "qou:QOU.Archimedean.qEff_sign",
    validation: "not_checked",
  },
  uses: ["def:hadron-q-self-correction", "meqou-foundations:def:quantum-planck-constant"],
});
