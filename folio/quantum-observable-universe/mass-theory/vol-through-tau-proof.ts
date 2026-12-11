import { proof } from "../../schema/builders";

export default proof({
  label: "prf:vol-through-tau",
  title: "Proof of the factorisation of the knot volume through the fibre functor",
  uses: [
    "prop:vol-through-tau",
    "conj:kashaev-volume-conjecture",
    "def:archimedean-realization-functor",
    "def:algebraic-quantum-volume",
    "rem:kashaev-as-archimedean-realization",
  ],
  cites: ["kashaev1997", "murakami-murakami2001"],
});
