import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-one-loop-asymptotics",
  title: "Proof that the leading constant of the figure-eight Kashaev invariant is $(2|\\tau|)^{-1/2}$",
  uses: ["prop:figure-eight-one-loop-asymptotics"],
});
