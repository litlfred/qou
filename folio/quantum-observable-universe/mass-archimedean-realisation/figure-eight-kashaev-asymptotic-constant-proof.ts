import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-kashaev-asymptotic-constant",
  of: "thm:figure-eight-kashaev-asymptotic-constant",
  title: "Proof: the constant in the asymptotics of the figure-eight Kashaev invariant",
  uses: [
    "thm:figure-eight-kashaev-asymptotic-constant",
    "prop:figure-eight-kashaev-habiro-reading",
    "thm:volume-conjecture-figure-eight-borromean",
  ],
});
