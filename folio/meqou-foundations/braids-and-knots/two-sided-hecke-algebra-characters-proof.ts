import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-sided-hecke-algebra-characters",
  of: "prop:two-sided-hecke-algebra-characters",
  title: "Proof: The characters of the two-sided Hecke algebra",
  uses: ["prop:two-sided-hecke-algebra-characters"],
  cites: ["geckpfeiffer2000", "halverson1995", "ram1991"],
  lean: { ref: "qou:QOU.SchurWeyl.MixedTensor.chi_std_eq_tableaux" },
});
