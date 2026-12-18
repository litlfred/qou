import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-product-from-alt-sketch",
  renamedFrom: ["rem:baryon-product-from-alt-proof-sketch"],
  sketch: true,
  of: "conj:baryon-product-from-alt",
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the commutative-ring identity is `QOU.Archimedean.baryonProductFromAlt`." },
  ],
  title: "Proof sketch: baryon product from alt",
  uses: ["conj:baryon-product-from-alt"],
});
