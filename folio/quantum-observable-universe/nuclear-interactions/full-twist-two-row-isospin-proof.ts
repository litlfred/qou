import { proof } from "../../schema/builders";

export default proof({
  label: "prf:full-twist-two-row-isospin",
  of: "prop:full-twist-two-row-isospin",
  title: "Proof: Among two-row blocks with the same number of boxes the full twist varies as $q^{2T(T+1)}$ with the isospin $T$",
  uses: ["prop:full-twist-two-row-isospin"],
  lean: { ref: "qou:QOU.Nuclear.IsospinCasimirTwist.seminormalRep_murphyProd_twoRow" },
});
