import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:sw-period-residue-sum",
  label: "rem:sw-period-residue-sum-body-order",
  title: "Body-order reading of the residue sum",
  uses: ["prop:sw-period-residue-sum", "conj:mi-sw-abelianisation"],
});
