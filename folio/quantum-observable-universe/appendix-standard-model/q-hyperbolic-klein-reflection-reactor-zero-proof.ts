import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hyperbolic-klein-reflection-reactor-zero",
  of: "prop:q-hyperbolic-klein-reflection-reactor-zero",
  title: "Proof of the q-hyperbolic normalisation of a Hecke generator is a bar-invariant involution, and a vector fixed by such a reflection and by the rest of a lift is orthogonal to the reflection's odd vector",
  lean: { ref: "qou:QOU.StandardModel.QHyperbolicKlein.qHyperbolic_sq" },
  uses: ["prop:q-hyperbolic-klein-reflection-reactor-zero"],
});
