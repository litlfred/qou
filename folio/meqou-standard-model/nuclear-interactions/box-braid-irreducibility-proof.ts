import { proof } from "../../schema/builders";

export default proof({
  label: "prf:box-braid-irreducibility",
  title: "Proof that positive closed braids with a full twist are minimal",
  cites: ["franks1987", "morton1986", "freyd-etal1985", "przytycki-traczyk1987"],
  uses: ["prop:box-braid-irreducibility", "meqou-foundations:def:polygonal-link-type", "meqou-foundations:prop:markov-theorem", "rem:unmapped-torus-knots"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward link #rem:box-braid-irreducibility-interpretation" },
  ],
});
