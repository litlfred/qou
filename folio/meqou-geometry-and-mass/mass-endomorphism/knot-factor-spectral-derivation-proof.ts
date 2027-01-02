import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-factor-spectral-form",
  title: "Proof of Knot factor $a_K$ as a central Gram pairing",
  uses: ["prop:knot-factor-spectral-form", "meqou-foundations:prop:hecke-semisimple-criterion", "prop:markov-trace-recursive-reducer"],
});
