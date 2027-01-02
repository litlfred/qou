import { proof } from "../../schema/builders";

export default proof({
  label: "prf:coxeter-tits-residue-collapse",
  of: "prop:coxeter-tits-residue-collapse",
  title: "Proof that the dihedral cell word is reduced exactly when the simple reflections differ",
  uses: ["prop:coxeter-tits-residue-collapse", "prop:coxeter-strong-exchange"],
  lean: { ref: "qou:QOU.Machinery.CoxeterParabolic.isReduced_iji_iff" },
});
