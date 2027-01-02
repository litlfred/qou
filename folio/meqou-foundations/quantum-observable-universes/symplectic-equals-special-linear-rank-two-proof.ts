import { proof } from "../../schema/builders";

export default proof({
  label: "prf:symplectic-equals-special-linear-rank-two",
  of: "prop:symplectic-equals-special-linear-rank-two",
  title: "Proof: In rank two, symplectic means determinant one",
  uses: ["prop:symplectic-equals-special-linear-rank-two"],
  lean: { ref: "qou:QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.symplectic_eq_special_linear" },
});
