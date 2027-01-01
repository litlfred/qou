import { proof } from "../../schema/builders";

export default proof({
  label: "prf:content-scaling-correspondence",
  title: "Proof that box content is the $q$-Jucys--Murphy eigenvalue exponent",
  uses: ["prop:content-scaling-correspondence", "meqou-foundations:rem:hecke-algebra-from-braiding"],
  cites: ["ram1997", "mathas1999"],
});
