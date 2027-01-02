import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:frobenius-gram-matrix",
  label: "rem:frobenius-gram-matrix-spectra",
  title: "Rank, spectra and signatures of the $H_3(q)$ Gram matrix",
  renamedFrom: ["meqou-standard-model:prop:gram-matrix-h3-symbolic"],
  lean: { ref: "qou:QOU.BraidKnot.ThreeStrandGram.gram_spectrum_every_item", validation: "validated" },
  uses: ["prop:frobenius-gram-matrix", "prop:markov-gram-star-positive"],
  computation: {
    engine: "sympy",
    // The file is hyphenated on disk. The underscored spelling this field
    // carried until 2026-08-23 resolves to nothing — a dead producer path.
    script: "computations/gram-matrix-dual.py",
    witness: [
      "computations/gram-matrix-dual.witness.json",
      "computations/gram-h3-symbolic-regression.witness.json",
      "computations/probes/gram-h3-convention-frame-probe.witness.json",
    ],
    consumers: [
      "computations/lp_dual_solver.py",
    ],
    status: "verified",
    // Was "verified" -> "failed" -> "verified" over 2026-08-23, and the round
    // trip is not a wobble: each step was a different fact.
    //
    //  1. "verified" was UNEARNED. The cited witness's own `allPassed` was
    //     false (gram_h3_symbolic_matches_pyhecke, red at 0.17218519049094
    //     against 1e-14). Nothing had ever compared the two until
    //     scripts/check-computation-status.py.
    //  2. "failed" was correct AS OF THEN, and per ComputationStatus is what a
    //     non-matching witness means.
    //  3. "verified" again once the guard was REPAIRED — not re-baselined.
    //     Diagnosis in gram_h3_convention_frame_probe.py: the red number was
    //     never drift. The guard transcribed the Lean `gramEntry` definitions,
    //     which are convention C, and differenced them against a reference
    //     regenerated under convention D on 2026-08-15; 0.17218519049094 is
    //     exactly the C-D gap and nothing else. Both sides were internally
    //     exact the whole time. The guard now transcribes `gramEntryD` and
    //     compares canonical against canonical, which is the drift check it
    //     was written to be, and it passes at 2.27e-16 — the float64 floor of
    //     the strings the reference stores. The C-D gap is retained in the
    //     witness as `data`, explicitly NOT as an assertion, so the number
    //     stays visible without posing as a drift measurement.
    //
    // No tolerance was widened and no baseline was touched; what changed is
    // which two things are being compared.
  },
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The two characteristic polynomials, the radical, the signs of a and b and the two values that show indefiniteness are proved over a commutative ring in QOU.BraidKnot.ThreeStrandGram.gram_spectrum_every_item (BraidKnotOctonion/ThreeStrandGramSpectrum.lean). Axioms propext, Classical.choice, Quot.sound at most. The decimals at q_0 are evaluations and stay outside Lean. Issue #21366." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of prop:frobenius-gram-matrix (owner standing rule 2026-12-11, rules 3 and 4: keep the proved part, unproved trailing claims become a remark): the rank consequence, the two characteristic polynomials, the eigenvalues and signatures, and the decimal spectrum at q_0. The Lean of the proposition proves the entries, the determinant, the kernel vector and the leading minor; the characteristic polynomials are not formalised. The positivity of the star pairing is proved separately in prop:markov-gram-star-positive.",
    },
    { kind: "note", date: "2027-01-02", body: "Takes over the Lean and the computation of prop:gram-matrix-h3-symbolic (nuclear chapter), which repeated prop:frobenius-gram-matrix. The Lean proves the exact rank 5, the radical and the roots of the determinant; it does not cover the characteristic polynomials." },
    { kind: "note", date: "2026-12-14", body: "The characteristic polynomials and decimals are not formalised (moved from prose)." },
  ],
  tags: ["gram-matrix", "markov-trace", "signature", "star-pairing"],
});
