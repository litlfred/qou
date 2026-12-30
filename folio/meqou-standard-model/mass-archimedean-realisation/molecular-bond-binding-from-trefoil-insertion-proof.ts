import { proof } from "../../schema/builders";

export default proof({
  label: "prf:molecular-bond-binding-from-trefoil-insertion",
  title: "Proof of the $1:2:3$ bond-order scaling of the inverse-trefoil bond energy",
  uses: ["prop:molecular-bond-binding-from-trefoil-insertion", "prop:confined-knot-binding"],
});
