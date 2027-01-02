import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Lean `trace_collapse` proves the partition-count bound (at most $n/2 + 1$ partitions), the finiteness clause that makes this definition well posed; its docstring describes the definition and says that only this clause is proved there." },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** The collapse is stated in " +
        "`lean/QOU/FeynmanPathIntegrals.lean` via " +
        "`class MarkovIdentification (sumWeightedTraces markovTrace : ℝ)`, " +
        "whose surrounding content is the `q → 1` degeneration expressed as " +
        "ε–δ limits (`speed_diverges_at_one`, `planck_limit`). The block's " +
        "own arithmetic — `planck_at_one : (1 : ℝ) - (1 : ℝ)⁻¹ = 0` closed by " +
        "`ring`, and `q_energy_classical_limit` — is generic in shape, but it " +
        "exists to feed those limits, and the numeric constants it collapses " +
        "to are the archimedean aether values. Placed after the wall " +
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
