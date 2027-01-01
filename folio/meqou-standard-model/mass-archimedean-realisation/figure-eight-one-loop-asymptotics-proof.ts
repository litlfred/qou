import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-one-loop-asymptotics",
  title: "Proof that the leading constant of the figure-eight Kashaev invariant is $(2|\\tau|)^{-1/2}$",
  uses: ["prop:figure-eight-one-loop-asymptotics"],
  citedSteps: [{ cite: "garoufalidis-yoon-2024" }, { cite: "dimofte-garoufalidis-2013" }],
});
