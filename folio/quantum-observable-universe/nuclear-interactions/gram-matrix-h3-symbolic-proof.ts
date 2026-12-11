import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gram-matrix-h3-symbolic",
  title: "Proof of the symbolic Gram determinant of the Markov trace on $H_3(q)$",
  uses: ["prop:gram-matrix-h3-symbolic", "def:hecke-normal-form", "thm:jones-markov-trace"],
});
