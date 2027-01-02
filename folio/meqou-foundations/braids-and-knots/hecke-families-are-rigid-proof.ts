import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-families-are-rigid",
  of: "prop:hecke-families-are-rigid",
  title: "Proof: Two families of Hecke generators that agree modulo an ideal are conjugate",
  uses: ["prop:hecke-families-are-rigid"],
  lean: { ref: "qou:QOU.Hecke.CoxeterCasimir.exists_conj_of_congr" },
});
