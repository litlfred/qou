import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mi-sw-abelianisation",
  title: "Proof that the multiplicative integral of a Cartan-valued connection is an exponential",
  uses: ["prop:mi-sw-abelianisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Lean: `QOU/Transcendental/BringsSurface/CartanAbelianisation.lean`, which combines `tendsto_orderedProd_cartan`, `tendsto_orderedProd_circle` and `exp_cartan_eq_iff`." },
  ],
});
