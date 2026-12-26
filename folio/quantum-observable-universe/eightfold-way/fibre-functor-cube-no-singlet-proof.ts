import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fibre-functor-cube-no-singlet",
  of: "prop:fibre-functor-cube-no-singlet",
  title: "Proof that no fibre functor gives the singlet",
  uses: ["prop:fibre-functor-cube-no-singlet"],
  lean: { ref: "qou:QOU.Eightfold.FibreFunctorDimension.dimSeq_succ_ge_n" },
});
