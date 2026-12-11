import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (\"Fix errors + stale (Recommended)\"), after the tie-break review (agent:tiebreak-2026-12-11); metadata only. The lean.ref is `QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.cl3_orbit_sum_real` (`QOU/Transcendental/BraidKnotOctonion/CyclotomicCl3OrbitSumReal.lean`). For every N ≥ 1 it proves Σ_{k=1}^{N−1} Σ'_m cos(2πkm/N)/m³ = cl3OrbitSumPredicted N (Σ'_m 1/m³): ζ(3) enters as the series itself, not as a free argument, so the conclusion is the real identity and not a tautology. The notes below of 2026-11-21 (which names `cl3_orbit_sum`) and 2026-08-08 (which name `orbit_sum_general`, a free argument `zeta3 : ℝ`, and an `rfl` conclusion with a `TheoremB` class) describe declarations that are no longer the ref; the `rfl` caveat no longer applies. The ℝ codomain is still correct by meaning (ζ(3) and the cosine series are real quantities; the file sits in the Transcendental layer)." },
    {
      kind: "status",
      date: "2026-11-21",
      body: "(Superseded 2026-12-11: the ref is now `cl3_orbit_sum_real`; see the 2026-12-11 note.) Lean proof added (owner card, 2026-11-21): `cl3_orbit_sum` proves the identity for every N >= 1, with Cl_3(theta) the series sum over m of cos(m theta)/m^3 and zeta(3) the series sum of 1/m^3. The Lean route is the roots-of-unity character sum (sum over k of cos(2 pi k m/N) is N or 0) plus summing over multiples of N, the same content as the multiplication formula in the prose proof.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "(Superseded 2026-12-11; see the 2026-12-11 note.) **§7c base-ring note.** The Lean sibling's only `ℝ` is the argument " +
        "`zeta3 : ℝ` of `orbit_sum_general`, fed to " +
        "`cl3OrbitSumPredicted N zeta3`. That argument is **ζ(3)** — Apéry's " +
        "constant, a transcendental period with no generic-ring counterpart — " +
        "and the closed form `-(N²-1)/N² · ζ(3)` is a statement about a real " +
        "number. `ℝ` is correct by meaning, not gratuitous.",
    },
    {
      kind: "caveat",
      date: "2026-08-08",
      body:
        "(Superseded 2026-12-11: no longer applies; the current ref `cl3_orbit_sum_real` proves the real identity.) **Flagged for the vacuity queue, not fixed here.** The declaration " +
        "concludes `cl3OrbitSumPredicted N zeta3 = cl3OrbitSumPredicted N " +
        "zeta3`, closed by `rfl` — a tautology under §\"Strict Lean " +
        "Discipline\" item 5. The substantive identification with the actual " +
        "orbit sum is the `TheoremB` class. Recorded while triaging the " +
        "base-ring queue; deliberately left for the vacuity drain rather " +
        "than silently patched.",
    },
  ],
  label: "prop:cyclotomic-cl3-orbit-sum-general",
  title:
    "General orbit-sum identity: $\\sum_k \\mathrm{Cl}_3(2\\pi k/N) = -(N^2-1)/N^2 \\cdot \\zeta(3)$ at every $N \\geq 2$",
  lean: {
    ref: "qou:QOU.Transcendental.BraidKnotOctonion.CyclotomicCl3OrbitSumReal.cl3_orbit_sum_real",
    validation: "not_checked",
  },
  computation: {
    engine: "mpmath",
    script: "computations/cyclotomic_trilog_imaginary.py",
    witness:
      "computations/cyclotomic-trilog-imaginary.witness.json",
    status: "verified",
  },
  uses: [
    "prop:cyclotomic-trilog-imaginary-closed-form",
    "prop:cl3-zeta5-pslq-independence",
  ],
  cites: ["bloch2000", "zagier1986"],
  tags: [
    "multiplication-formula",
    "orbit-sum",
    "trilogarithm",
    "cyclotomic",
    "zeta-3",
    "closed-form",
    "depth-3",
    "graded-mikusinski",
    "theorem-level",
  ],
});
