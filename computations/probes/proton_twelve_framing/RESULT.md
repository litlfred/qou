# Result: the framing-anomaly reading fails (negative)

The run follows PREREGISTRATION.md (commit 4df279473). Script `probe.py`, data `result.json`.

- **Gate:** m004 gives Im S₂ = 11/(72√3) = 0.0882… on every triangulation tried, which is DG's value.
- **A1 fails (structural).** The flattening term fᵀB⁻¹Af/8 is real and rational, and it is the only place the ℤ/24 ambiguity enters. For real q (ħ_DG = ±iħ), the mass constant is ∓i·S₂, so the ambiguity moves the mass constant in the **imaginary** direction. The framing freedom therefore cannot supply a real 12.
- **A2 fails.** Im S₂(M_{Vⁿ}) for n = 1..4 is 0.15236, 0.25734, 0.38223, 0.51467. Here n = 1 is 19/(72√3) and n = 3 is 0.66204/√3. The value |Im S₂(M_{V³})| = 0.382 is not 6. The steps between consecutive n are 0.105, 0.125 and 0.132, which approach a constant per letter, as Garoufalidis–Yoon arXiv:2211.00270 predict. Agreement between triangulations is about 10⁻¹⁸, limited by double-precision shape input, which is enough for this verdict.
- **A3 fails, as stated before the run:** Im S₂(4₁) ≠ 0, while the muon law has no constant.

Neither part of S₂ carries the 12. The well-defined part is the wrong size, and the free part points the wrong way.
