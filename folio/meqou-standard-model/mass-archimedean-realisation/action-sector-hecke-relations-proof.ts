import { proof } from "../../schema/builders";

export default proof({
  label: "prf:action-sector-hecke-relations",
  of: "prop:action-sector-hecke-relations",
  title: "One loop value gives the relation on every pair of strands",
  uses: ["prop:action-sector-hecke-relations", "meqou-foundations:thm:crossing-from-loop-value"],
});
