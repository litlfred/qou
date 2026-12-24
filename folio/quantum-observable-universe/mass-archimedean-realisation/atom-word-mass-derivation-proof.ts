import { proof } from "../../schema/builders";

export default proof({
  label: "prf:atom-word-mass-derivation-sketch",
  renamedFrom: ["rem:atom-word-mass-derivation-proof-sketch"],
  sketch: true,
  of: "conj:atom-word-mass-derivation",
  title: "Proof sketch: the end-to-end mass derivation $B = m_e \\cdot \\nu_{\\mathrm{SDP}} \\cdot \\mathrm{tr}_M(T_w)|_{q_0}$",
  uses: [
    "conj:atom-word-mass-derivation",
    "def:archimedean-realization-functor",
    "thm:jones-markov-trace",
  ],
  cites: [
    "gromov1982",
    "kashaev1997",
    "mostow1968",
    "murakami-murakami2001",
    "thurston1978",
    "ame2020",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-23", body: "Bean qsb4: the argument concluded B = m_e ν tr_M(T_w), which leaves out the tower and co-Casimir terms of the conjecture; it now says which term it gives. The section on the volume used the Jones polynomial where the volume conjecture has the coloured Jones polynomials at roots of unity, and concluded that the number at q_0 \"coincides with ν m_e Vol(K) via the volume conjecture\", which does not follow. The closing sentence on a spectral sequence that recovers Wedderburn \"after one nontrivial differential\" is replaced: the trace is a finite sum by Wedderburn alone, and the conjecture itself records d_4 ≠ 0 at H_3." },
    { kind: "status", date: "2026-12-18", body: "Missing step (bean qou-skf0 triage, 2026-12-18): it relies on the confinement SDP certificate and on the archimedean realisation, and there is no argument for the exact finite-sum mass identity." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The principled atlas\n ([def:recursive-atom-atlas](#def:recursive-atom-atlas))\n admits no such entry." },
    { kind: "note", date: "2026-11-20", body: "**$E_2$-collapse claims removed (owner, 2026-11-20, bean `qou-6qbv`).** The sketch said the braid and Hecke relations are the only $E_2$-differentials of the GB spectral sequence and that it collapses at $E_2$ for semisimple $H_n(q)$. Both are false: the rewriting map is not a differential (`QOU.BraidKnot.GBRewriteDifferential`), and the length-filtered Hochschild sequence of $H_3$ has $d_2, d_4 \\neq 0$ (`computations/probes/gb_spectral_sequence_h3_probe.py`). The finiteness the sketch draws from it already follows from the Wedderburn decomposition two paragraphs on, which it now cites." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): The principled atlas\n ([def:recursive-atom-atlas](#def:recursive-atom-atlas))\n admits no such entry." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): by the canonical formalism\nand locked in [`gb-filtration-jet-order.witness.json`](../../../computations/gb-filtration-jet-order.witness.json))." },
  ],
});
