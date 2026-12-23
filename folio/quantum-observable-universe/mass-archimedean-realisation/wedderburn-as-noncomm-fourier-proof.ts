import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-as-noncomm-fourier",
  title: "Proof that the Wedderburn–Artin mass sum is the inverse non-commutative Fourier transform",
  uses: [
    "prop:wedderburn-as-noncomm-fourier",
    "prop:hoefsmit-seminormal-form",
    "thm:jones-markov-trace",
    "thm:markov-trace-product",
    "thm:wedderburn-mass-formula",
  ],
  cites: ["jones1987", "geck2000", "kassel1995"],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The splitting into matrix blocks is `QOU.SchurWeyl.heckeProduct_bijective`." },
  ],
});
