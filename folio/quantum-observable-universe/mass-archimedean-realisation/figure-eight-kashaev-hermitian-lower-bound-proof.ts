import { proof } from "../../schema/builders";

export default proof({
  label: "prf:figure-eight-kashaev-hermitian-lower-bound",
  of: "cor:figure-eight-kashaev-hermitian-lower-bound",
  title: "Proof: the figure-eight Kashaev invariant is at least $N^2 + (N-1)^2$",
  uses: [
    "cor:figure-eight-kashaev-hermitian-lower-bound",
    "prop:figure-eight-kashaev-habiro-reading",
  ],
});
