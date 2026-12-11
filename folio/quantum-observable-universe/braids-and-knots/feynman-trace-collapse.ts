import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Lean (revised 2026-12-11): `twoRowPartitions n` is the set of pairs $(\\lambda_1, \\lambda_2)$ with $\\lambda_1 \\ge \\lambda_2$ and $\\lambda_1 + \\lambda_2 = n$; `eigenbasisAmplitude` is the weighted sum over it in any commutative ring, with the sector traces $\\mathrm{tr}_{S_\\lambda}(\\rho(\\beta))$ entering as data because the braid action on $S_\\lambda$ is not formalised; `trace_collapse` proves the index set has exactly $\\lfloor n/2 \\rfloor + 1$ elements, derived rather than read off a structure field as before. The Schur--Weyl decomposition itself stays a hypothesis, as in the statement." },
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
