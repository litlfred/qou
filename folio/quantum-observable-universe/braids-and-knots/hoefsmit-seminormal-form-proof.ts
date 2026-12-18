import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hoefsmit-seminormal-form",
  title: "Proof of Hoefsmit's seminormal representations of $H_n(q)$, checked on $H_3(q)$",
  uses: ["prop:hoefsmit-seminormal-form"],
  cites: ["hoefsmit1974", "ram1997", "wenzl1988", "young1901", "rutherford1948"],
});
