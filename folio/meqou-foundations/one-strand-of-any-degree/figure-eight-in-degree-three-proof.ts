import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-in-degree-three",
  title: "Proof of the solution in degree three",
  uses: ["prop:figure-eight-in-degree-three", "thm:solutions-from-representations"],
});
