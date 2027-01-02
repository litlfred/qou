import { proof } from "../../schema/builders";

export default proof({
  label: "prf:solutions-from-representations",
  title: "Proof that representations solve the equations",
  uses: ["thm:solutions-from-representations"],
});
