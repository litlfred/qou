import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-laplacian-spectral-tower",
  title:
    "The $q$-Laplacian spectral tower $[k]_q^2$ and its " +
    "root-of-unity (Verlinde/ADE) truncation",
  uses: ["def:q-harmonic-form"],
  cites: ["verlinde1988", "reshetikhin1991", "kassel1995", "kazhdan-lusztig1993-tensor-i"],
  computation: {
    engine: "sympy",
    script:
      "computations/q_spectral_truncation_tower.py",
    witness:
      "computations/q-spectral-truncation-tower.witness.json",
    status: "verified",
  },
  proofs: ["prf:q-laplacian-spectral-tower"],
  lean: {
    ref:
      "qou:QOU.QLaplacianSpectralTower.q_laplacian_spectral_tower_statement",
  },
  tags: [
    "q-laplacian",
    "q-integer",
    "spectral-tower",
    "root-of-unity",
    "verlinde",
    "ade-quantum-dimension",
    "fibre-level",
    "unifying",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-08",
      body:
        "The Lean reference q_laplacian_spectral_tower_statement concludes, for a primitive 2r-th root of unity q in an integral domain (r ≥ 2): the monomial eigenvalue (q − q⁻¹)[k]_q of σ − τ and its square; [r]_q = 0; truncation of every [k]_q² to some [j]_q² with j < r; [k]_q ≠ 0 for 0 < k < r (qint_ne_zero_of_primitive); and the set equality of the nonzero tower values with {[1]_q², …, [r−1]_q²}. Kazhdan–Lusztig and the cyclotomic-field remark remain cited.",
    },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "(Resolved 2026-12-07: the Lean module is now ring-first (q, q⁻¹ with qq⁻¹ = 1, no Real.pi or Complex); QOU.QLaplacianSpectralTower.q_laplacian_spectral_tower proves the truncation for any q with q^{2r} = 1.) **§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`quantum-observable-universes/q-laplacian-spectral-tower.lean` " +
        "uses `Real.pi`, `Complex.*`. These are real-analytic constructs " +
        "with no generic-`CommRing` counterpart, so the `ℝ` " +
        "specialisation is forced by the statement itself rather than " +
        "chosen. The block therefore sits on the archimedean side of the " +
        "§7c wall by construction.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «These identifications are cited; their Lean statements are pending.»" },
  ],
});
