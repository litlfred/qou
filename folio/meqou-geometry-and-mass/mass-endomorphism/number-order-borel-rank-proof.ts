import { proof } from "../../schema/builders";

export default proof({
  label: "prf:number-order-borel-rank",
  renamedFrom: ["prf:borel-rank-theorem"],
  title: "Proof of Borel's rational $K$-theory rank theorem for number orders",
  of: "thm:number-order-borel-rank",
  uses: ["thm:number-order-borel-rank"],
  cites: ["borel1974"],
});
