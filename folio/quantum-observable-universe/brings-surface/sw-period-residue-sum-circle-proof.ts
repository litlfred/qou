import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sw-period-residue-sum-circle",
  title: "Proof of the residue sum on a circle",
  of: "prop:sw-period-residue-sum-circle",
  uses: ["prop:sw-period-residue-sum-circle"],
  cites: ["ahlfors1979", "forster1981"],
});
