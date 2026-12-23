import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pieri-photon-shift",
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the four-term photon step is the Lean lemma `commute_photon_of_commute` in the sibling file." },
  ],
  title: "Proof of Multiplication by a degree-one Hecke element is a non-commutative Fourier shift (Pieri rule)",
  uses: [
    "prop:pieri-photon-shift",
    "prop:hoefsmit-seminormal-form",
    "prop:quantum-schur-weyl-duality",
  ],
});
