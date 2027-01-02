import QOU.MassTheory.GammaGammaFrobeniusSelection

/-!
# Where in `q` the three-strand nucleon is confined, and where it is not

Owner 2026-11-28 ("Exclusion then helium ratio", thread "Model JWST little red dots as aeon
relics"). The proved `H₃` selection results (`frobeniusSelected_borromean`, `…_ten`, `…_all`)
all carry `1 < q ≤ 23/20`. This file leaves that interval and asks, for every `q > 1`, which
vertex powers `V^k = (σ₀σ₁⁻¹)^k` pass reading 3 (`FrobeniusFeasible`) on the Hoefsmit `(2,1)`
block. Write `x = h² = (q − q⁻¹)²`.

## What is proved (sorry-free)

* `trace_pow_add_two` — for any `2 × 2` matrix with `M² = t·M − 1`,
  `tr M^(k+2) = t · tr M^(k+1) − tr M^k`.
* `trace_pow_sign_of_le_neg_two` — if moreover `t ≤ −2`, then `(−1)^k tr M^k ≥ 2` for all `k`.
* `borromean_feasible_iff` — **the nucleon threshold.** For every `q > 1` and every weight with
  `y_(2,1) > 0`, `V³ = β_Bor` is feasible iff `x² + 2x ≤ 2`, i.e. iff `h² ≤ √3 − 1`
  (`q ≲ 1.51546`). Above it the three-strand nucleon is not a confined endpoint.
* `vertexPow_feasible_iff_even` — **the large-`q` regime.** If `h² ≥ 1` (i.e. `q − q⁻¹ ≥ 1`,
  `q ≥ φ`, the golden ratio), then `V^k` is feasible iff `k` is even. No odd power, so no
  three-strand nucleon, is confined there.

## What is NOT proved here, and is measured instead

* That for every `q > 1` the `3 ∣ k` pattern fails at some finite `k` (it is `cos kθ ≥ 0` with
  `2 cos θ = −1 − h²`, `θ > 2π/3`), and the `q`-edge `q_K → 1⁺` of the clean pattern up to
  word length `K`. Measured in the thread's band scan, not formalised.
* Anything about two-nucleon bonded states (the `H₆` `(5,1)` block decides those). Measured:
  the bonded pair `(3,3,m)`, `m ≤ 40`, stops being confined near `q ≈ 1.4937`, below the
  single-nucleon threshold. Not formalised.

Nothing here reads a measured value. Mathematics only.
-/

namespace QOU.Mass.GammaGammaNucleonThreshold

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection

section Generic

variable {R : Type*} [CommRing R]

/-- Three-term trace recurrence from Cayley–Hamilton with determinant one. -/
theorem trace_pow_add_two (M : Matrix (Fin 2) (Fin 2) R) (t : R) (hM : M * M = t • M - 1)
    (k : ℕ) : (M ^ (k + 2)).trace = t * (M ^ (k + 1)).trace - (M ^ k).trace := by
  have hp : M ^ (k + 2) = t • M ^ (k + 1) - M ^ k := by
    rw [pow_add, sq, hM, mul_sub, mul_smul_comm, mul_one, pow_succ]
  rw [hp, Matrix.trace_sub, Matrix.trace_smul, smul_eq_mul]

end Generic

section Sign

/-- If `M² = t·M − 1` with `t ≤ −2`, the signed traces `(−1)^k tr M^k` are at least `2`
and non-decreasing. -/
theorem signed_trace_mono (M : Matrix (Fin 2) (Fin 2) ℝ) (t : ℝ) (hM : M * M = t • M - 1)
    (htr : M.trace = t) (ht : t ≤ -2) (k : ℕ) :
    2 ≤ (-1) ^ k * (M ^ k).trace ∧
      (-1) ^ k * (M ^ k).trace ≤ (-1) ^ (k + 1) * (M ^ (k + 1)).trace := by
  induction k with
  | zero =>
    simp [Matrix.trace_one, htr]
    linarith
  | succ k ih =>
    obtain ⟨h1, h2⟩ := ih
    have hrec := trace_pow_add_two M t hM k
    refine ⟨by linarith, ?_⟩
    have e : (-1 : ℝ) ^ (k + 1 + 1) * (M ^ (k + 1 + 1)).trace =
        (-t) * ((-1) ^ (k + 1) * (M ^ (k + 1)).trace) - (-1) ^ k * (M ^ k).trace := by
      rw [show k + 1 + 1 = k + 2 by ring, hrec]
      ring
    rw [e]
    nlinarith

theorem trace_pow_sign_of_le_neg_two (M : Matrix (Fin 2) (Fin 2) ℝ) (t : ℝ)
    (hM : M * M = t • M - 1) (htr : M.trace = t) (ht : t ≤ -2) (k : ℕ) :
    2 ≤ (-1) ^ k * (M ^ k).trace :=
  (signed_trace_mono M t hM htr ht k).1

end Sign

section Hoefsmit

theorem hoefsmitVtx_sq {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    hoefsmitVtx q b * hoefsmitVtx q b = (-1 - hOf q ^ 2) • hoefsmitVtx q b - 1 := by
  obtain ⟨hqinv, hh, ha, ha', hb, hq21⟩ := hoefsmit_relations hq1 hbr
  rw [← Ring.inverse_eq_inv'] at hqinv hh
  exact vtx_sq hqinv hh ha ha' hb hq21

theorem hoefsmitVtx_trace {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b) :
    (hoefsmitVtx q b).trace = -1 - hOf q ^ 2 := by
  obtain ⟨hqinv, hh, ha, ha', _, hq21⟩ := hoefsmit_relations hq1 hbr
  rw [← Ring.inverse_eq_inv'] at hqinv hh
  exact vtx_trace hqinv hh ha ha' hq21

/-- **The nucleon threshold**: for every `q > 1`, `β_Bor = V³` passes reading 3 iff
`x² + 2x ≤ 2` with `x = h²`, i.e. iff `h² ≤ √3 − 1`. -/
theorem borromean_feasible_iff {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (y : H3Block → ℝ) (hy : 0 < y .std) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 3) ↔
      (hOf q ^ 2) ^ 2 + 2 * hOf q ^ 2 ≤ 2 := by
  have hq : 0 < q := by linarith
  obtain ⟨_, _, t3, _, _⟩ := hoefsmitVtx_traces hq1 hbr
  rw [hoefsmitH3_vertexPow_iff hq y 3, t3]
  have hx : 0 ≤ hOf q ^ 2 := sq_nonneg _
  constructor
  · intro hf
    have := hf hy
    nlinarith
  · intro hle _
    nlinarith

/-- **The large-`q` regime**: when `h² ≥ 1` (`q − q⁻¹ ≥ 1`), `V^k` is feasible iff `k` is even;
in particular no odd power, and so not the three-strand nucleon, is confined. -/
theorem vertexPow_feasible_iff_even {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hbig : 1 ≤ hOf q ^ 2) (y : H3Block → ℝ) (hy : 0 < y .std) (k : ℕ) :
    FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow k) ↔ Even k := by
  have hq : 0 < q := by linarith
  rw [hoefsmitH3_vertexPow_iff hq y k]
  have hs := trace_pow_sign_of_le_neg_two (hoefsmitVtx q b) (-1 - hOf q ^ 2)
    (hoefsmitVtx_sq hq1 hbr) (hoefsmitVtx_trace hq1 hbr) (by linarith) k
  rcases Nat.even_or_odd k with he | ho
  · rw [he.neg_one_pow, one_mul] at hs
    exact ⟨fun _ => he, fun _ _ => by linarith⟩
  · rw [ho.neg_one_pow] at hs
    constructor
    · intro hf
      have := hf hy
      linarith
    · intro he
      exact absurd he (Nat.not_even_iff_odd.mpr ho)

theorem borromean_not_feasible_of_big {q b : ℝ} (hq1 : 1 < q) (hbr : HoefsmitRoot q b)
    (hbig : 1 ≤ hOf q ^ 2) (y : H3Block → ℝ) (hy : 0 < y .std) :
    ¬ FrobeniusFeasible (hoefsmitH3 q b) y (vertexPow 3) := by
  rw [vertexPow_feasible_iff_even hq1 hbr hbig y hy 3]
  decide

end Hoefsmit

end QOU.Mass.GammaGammaNucleonThreshold
