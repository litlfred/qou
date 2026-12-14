import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-seminormal-form",
  title: "Proof of Hoefsmit seminormal matrices as $R$-matrix evaluations in $H_n(q)$",
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["hoefsmit1974", "ram1997", "wenzl1988", "young1901", "rutherford1948"],
});
