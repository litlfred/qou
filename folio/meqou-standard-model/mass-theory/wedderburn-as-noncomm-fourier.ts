import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:wedderburn-as-noncomm-fourier",
  uses: ["meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:hecke-semisimple-criterion"],
  proofs: ["prf:wedderburn-as-noncomm-fourier"],
  title:
    "The Markov trace is an inverse non-commutative Fourier transform on $H_n(q)$",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.WedderburnAsNoncommFourier.hecke_inverse_fourier",
    validation: "not_checked",
  },
  tags: [
    "wedderburn-artin",
    "peter-weyl",
    "non-commutative-fourier",
    "hecke-algebra",
    "plancherel",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "Restated as a precise claim about $H_n(q)$. The statement was: \"The character expansion driving the three-invariant mass formula operates identically to the inverse non-commutative Fourier transform on the semisimple Hecke algebra $H_n(q)$.\" `lean.ref` is `hecke_inverse_fourier`, for every Markov trace on $H_{n+1}(q)$ over $\\mathbb{C}$; `markov_trace_inverse_fourier` is the same without division over any commutative ring in which the blocks separate. The last step of the proof said that $(n-1,1)$ carries a datum of the mass formula; `thm:wedderburn-mass-formula` reads only the two one-dimensional blocks, and the sentence is corrected.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "(Superseded 2026-12-23: this describes the sibling file, not `lean.ref`.) **§7c base-ring note (archimedean specialisation).** " +
        "`NonCommFourierData` types the trace `tr`, the characters `chi`, the " +
        "quantum dimensions `dim` and the Plancherel weights `weight` over " +
        "`ℝ`. The decomposition divides by `dim lam` (guarded by " +
        "`dim_ne_zero`), so the ground object must at minimum be a field; `ℝ` " +
        "is the evaluation target because the Plancherel measure and the " +
        "Markov trace are read as *numerical* weights feeding the mass sum. " +
        "The purely algebraic Wedderburn–Artin content this file re-labels " +
        "lives upstream in `QOU.WedderburnMass`.",
    },
  ],
});
