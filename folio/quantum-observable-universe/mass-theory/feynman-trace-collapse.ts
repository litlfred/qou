import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from lemma to definition with the owner's approval (group B statement fixes): the collapse of the path integral needs a measure on paths that the corpus does not construct, so the block now defines the amplitude on the eigenbasis as the weighted block sum; only the finiteness is a theorem. The label prefix changed from lem: to def: because the definition builder requires def:; the file name is unchanged. The proof block was retired to fsh-guts. Lean: trace_collapse still carries the lemma's docstring and proves only the partition count bound (at most n/2 + 1 partitions), which is the finiteness clause here." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration trace_collapse proves that the number of partitions in a SchurWeylDecomposition is at most $n/2 + 1$; the collapse of the path integral to a finite weighted sum over the summands $V_\\lambda \\otimes S_\\lambda$ is not formalised." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The collapse is stated in " +
        "`lean/QOU/FeynmanPathIntegrals.lean` via " +
        "`class MarkovIdentification (sumWeightedTraces markovTrace : ℝ)`, " +
        "whose surrounding content is the `q → 1` degeneration expressed as " +
        "ε–δ limits (`speed_diverges_at_one`, `planck_limit`). The lemma's " +
        "own arithmetic — `planck_at_one : (1 : ℝ) - (1 : ℝ)⁻¹ = 0` closed by " +
        "`ring`, and `q_energy_classical_limit` — is generic in shape, but it " +
        "exists to feed those limits, and the numeric constants it collapses " +
        "to are the archimedean substrate values. Placed after the wall " +
        "deliberately.",
    },
  ],
  label: "def:feynman-trace-collapse",
  lean: { ref: "qou:QOU.FeynmanPathIntegrals.trace_collapse",
    validation: "not_checked",
  },
  title: "Path-integral amplitude on the eigenbasis as a finite sum",
  tags: ["feynman", "path-integral", "trace-collapse", "semisimplicity"],
  uses: ["lem:feynman-eigenbasis-decomposition"],
});
