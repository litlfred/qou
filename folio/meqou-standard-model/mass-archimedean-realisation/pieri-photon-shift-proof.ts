import { proof } from "../../schema/builders";

export default proof({
  label: "prf:pieri-photon-shift",
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Moved out of the prose by the voice-leak drain (qou-d4kh, W14b, 2026-11-21): the four-term photon step is the Lean lemma `commute_photon_of_commute` in the sibling file." },
  ],
  title: "Proof that multiplication by a photon is a non-commutative Fourier shift (Pieri rule)",
  uses: [
    "prop:pieri-photon-shift",
    "meqou-foundations:prop:hecke-semisimple-criterion",
    "meqou-foundations:prop:quantum-schur-weyl-duality",
    "lem:degree-one-braid-trivial-volume",
  ],
});
