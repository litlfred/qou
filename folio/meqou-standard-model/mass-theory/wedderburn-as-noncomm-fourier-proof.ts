import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wedderburn-as-noncomm-fourier",
  title: "Proof that the Markov trace is an inverse non-commutative Fourier transform",
  uses: [
    "prop:wedderburn-as-noncomm-fourier",
    "meqou-foundations:prop:hecke-semisimple-criterion",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-geometry-and-mass:thm:markov-trace-product",
    "thm:wedderburn-mass-formula",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The splitting into matrix blocks is `QOU.SchurWeyl.heckeProduct_bijective`." },
  ],
});
