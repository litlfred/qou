# Result: the framing-anomaly reading fails (negative)

The run follows PREREGISTRATION.md (commit 4df279473). Script `probe.py`, data `result.json`.

- **Gate:** m004 gives Im S₂ = 11√3/216 = 11/(72√3) exactly, on every triangulation tried, which is DG's value.
- **A1 fails (structural).** The flattening term fᵀB⁻¹Af/8 is real and rational, and it is the only place the ℤ/24 ambiguity enters. For real q (ħ_DG = ±iħ), the mass constant is ∓i·S₂, so the ambiguity moves the mass constant in the **imaginary** direction. The framing freedom therefore cannot supply a real 12.
- **A2 fails.** Exactly in Q(√−3), and the same on every triangulation tried, Im S₂(M_{Vⁿ}) for n = 1..4 is 19√3/216, 3145√3/21168, 143√3/648 and 314497√3/1058400 (≈ 0.152, 0.257, 0.382, 0.515). The value |Im S₂(M_{V³})| = 143√3/648 is not 6. The steps between consecutive n approach a constant per letter, as Garoufalidis–Yoon arXiv:2211.00270 predict.
- **A3 fails, as stated before the run:** Im S₂(4₁) ≠ 0, while the muon law has no constant.

Neither part of S₂ carries the 12. The well-defined part is the wrong size, and the free part points the wrong way.

The computation is exact: shapes are verified to be ζ₆ against every gluing equation, and the arithmetic is in Q(√−3) (`../proton_twelve_regular_exact.py`).
