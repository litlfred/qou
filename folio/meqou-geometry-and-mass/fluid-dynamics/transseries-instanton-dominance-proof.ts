import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transseries-instanton-dominance",
  title: "Proof of beyond-all-orders dominance in lexicographic depth-one transseries",
  of: "prop:transseries-instanton-dominance",
  uses: ["prop:transseries-instanton-dominance"],
});
