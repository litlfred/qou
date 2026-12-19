import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mi-sw-abelianisation",
  sketch: true,
  title: "Abelianisation of the MI integral on exceptional divisors (not a proof; the claim is a conjecture)",
  uses: [
    "conj:mi-sw-abelianisation",
    "lem:mi-sw-abelianisation-cartan",
    "rem:mi-sw-cartan-seiberg-witten",
    "prop:jet-prolongation",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration takes the equality of the multiplicative integral and the period at every jet level as the single field of a class for which no instance is constructed, and returns that field." },
  ],
});
