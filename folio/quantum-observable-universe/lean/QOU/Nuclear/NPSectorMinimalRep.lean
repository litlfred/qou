import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NoncommRing

/-!
# The nucleon sector split is well defined on minimal 3-braid representatives

Audit `docs/audits/2026-12-14-np-n-braid-pullback.md` (tests B2, B4), preregistration
`computations/probes/np_c3_proof/PREREGISTRATION-braid-pullback.md` (commit `2f045b137`).

The per-state sector difference is `ε(β) = (tr(P_n K β) − tr(P_p K β))/3`, with `K = K^{⊗3}` and `P_p`, `P_n` the
projections onto the `uud` and `udd` weight sectors. A braid acts by an operator that commutes with `K` and with
every weight projection (the R-matrix preserves total weight).

* `sector_conj_invariant` (B2): a sector trace is unchanged by conjugating `β` by `g` when `g⁻¹ g = 1` and `g⁻¹`
  commutes with `P` and `K`. Only cyclicity of the trace is used.
* `reversed_is_conj`, `mirror_is_conj`: the reversed word `(σ₁⁻¹σ₀)³` is `σ₁⁻¹ V³ σ₁`, and the mirror
  `(σ₀⁻¹σ₁)³` is the `Δ`-conjugate of the reversed word; the flip `(σ₁σ₀⁻¹)³` is the `Δ`-conjugate of `V³`.
  Pure monoid identities.
* `eps_minimal_reps` (B4): hence `ε` takes the same value on all four representatives.

This is stated in any ring `A` with a cyclic functional to an additive group `R`; no fractions (the `1/3` is cleared), no
measured value. The probe checks the same facts on the Jimbo weight space.
-/

namespace QOU.Nuclear.NPSectorMinimalRep

variable {A R : Type*} [Ring A]

/-- **B2.** Conjugation `β ↦ g β g⁻¹`, with `g⁻¹ g = 1` and `g⁻¹` commuting with the projection `P` and the pivot
`K`, leaves the sector trace `tr(P K β)` unchanged. -/
theorem sector_conj_invariant (tr : A → R) (htr : ∀ a b : A, tr (a * b) = tr (b * a))
    {P K g gi β : A} (hg : gi * g = 1) (hPi : gi * P = P * gi) (hKi : gi * K = K * gi) :
    tr (P * K * (g * β * gi)) = tr (P * K * β) := by
  have h1 : P * K * (g * β * gi) = (P * K * g * β) * gi := by noncomm_ring
  rw [h1, htr]
  have h2 : gi * (P * K * g * β) = P * K * (gi * g) * β := by
    calc gi * (P * K * g * β) = (gi * P) * K * g * β := by noncomm_ring
      _ = P * (gi * K) * g * β := by rw [hPi]; noncomm_ring
      _ = P * K * gi * g * β := by rw [hKi]; noncomm_ring
      _ = P * K * (gi * g) * β := by noncomm_ring
  rw [h2, hg, mul_one]

/-- The cleared sector difference `3ε(β) = tr(P_n K β) − tr(P_p K β)`. -/
def eps3 [AddCommGroup R] (tr : A → R) (Pn Pp K β : A) : R := tr (Pn * K * β) - tr (Pp * K * β)

/-- **B2 for ε.** -/
theorem eps3_conj [AddCommGroup R] (tr : A → R) (htr : ∀ a b : A, tr (a * b) = tr (b * a))
    {Pn Pp K g gi β : A} (hg : gi * g = 1)
    (hni : gi * Pn = Pn * gi) (hpi : gi * Pp = Pp * gi) (hKi : gi * K = K * gi) :
    eps3 tr Pn Pp K (g * β * gi) = eps3 tr Pn Pp K β := by
  unfold eps3
  rw [sector_conj_invariant tr htr hg hni hKi, sector_conj_invariant tr htr hg hpi hKi]

/-- **The reversed word is a conjugate.** `(σ₁⁻¹σ₀)³ = σ₁⁻¹ (σ₀σ₁⁻¹)³ σ₁`. -/
theorem reversed_is_conj {s0 s1 s1i : A} (h : s1i * s1 = 1) :
    (s1i * s0) ^ 3 = s1i * (s0 * s1i) ^ 3 * s1 := by
  simp only [pow_succ, pow_zero, one_mul]
  calc s1i * s0 * (s1i * s0) * (s1i * s0)
      = s1i * s0 * (s1i * s0) * (s1i * s0) * (s1i * s1) := by rw [h, mul_one]
    _ = s1i * (s0 * s1i * (s0 * s1i) * (s0 * s1i)) * s1 := by noncomm_ring

/-- Intertwining passes to powers: `D x = y D` gives `D xⁿ = yⁿ D`. -/
theorem conj_pow {D x y : A} (h : D * x = y * D) : ∀ n : ℕ, D * x ^ n = y ^ n * D
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ, pow_succ, ← mul_assoc, conj_pow h n, mul_assoc, h, ← mul_assoc]

/-- **Flip and mirror are `Δ`-conjugates.** With `Δ σ₀ = σ₁ Δ` and `Δ σ₁⁻¹ = σ₀⁻¹ Δ`, `Δ` carries
`(σ₀σ₁⁻¹)³` to the flip `(σ₁σ₀⁻¹)³` and the reversed word `(σ₁⁻¹σ₀)³` to the mirror `(σ₀⁻¹σ₁)³`. -/
theorem flip_is_conj {s0 s1 s0i s1i D Di : A} (hD' : D * Di = 1)
    (h0 : D * s0 = s1 * D) (h1i : D * s1i = s0i * D) :
    D * (s0 * s1i) ^ 3 * Di = (s1 * s0i) ^ 3 := by
  have hw : D * (s0 * s1i) = (s1 * s0i) * D := by
    rw [← mul_assoc, h0, mul_assoc, h1i, ← mul_assoc]
  rw [conj_pow hw 3, mul_assoc, hD', mul_one]

theorem mirror_is_conj {s0 s1 s0i s1i D Di : A} (hD' : D * Di = 1)
    (h1i : D * s1i = s0i * D) (h0 : D * s0 = s1 * D) :
    D * (s1i * s0) ^ 3 * Di = (s0i * s1) ^ 3 := by
  have hw : D * (s1i * s0) = (s0i * s1) * D := by
    rw [← mul_assoc, h1i, mul_assoc, h0, ← mul_assoc]
  rw [conj_pow hw 3, mul_assoc, hD', mul_one]

/-- **B4.** On the four minimal 3-braid representatives of the Borromean rings, `(σ₀σ₁⁻¹)³`, the flip
`(σ₁σ₀⁻¹)³`, the reversed word `(σ₁⁻¹σ₀)³` and the mirror `(σ₀⁻¹σ₁)³`, the sector difference is the same, provided
the braid operators `σ₁` and `Δ⁻¹` commute with the two weight projections and the pivot. -/
theorem eps_minimal_reps [AddCommGroup R] (tr : A → R) (htr : ∀ a b : A, tr (a * b) = tr (b * a))
    {Pn Pp K s0 s1 s0i s1i D Di : A}
    (hs1 : s1i * s1 = 1) (hs1' : s1 * s1i = 1) (hD : Di * D = 1) (hD' : D * Di = 1)
    (h0 : D * s0 = s1 * D) (h1i : D * s1i = s0i * D)
    (c1n : s1 * Pn = Pn * s1) (c1p : s1 * Pp = Pp * s1) (c1K : s1 * K = K * s1)
    (cDin : Di * Pn = Pn * Di) (cDip : Di * Pp = Pp * Di) (cDiK : Di * K = K * Di) :
    eps3 tr Pn Pp K ((s1 * s0i) ^ 3) = eps3 tr Pn Pp K ((s0 * s1i) ^ 3) ∧
    eps3 tr Pn Pp K ((s1i * s0) ^ 3) = eps3 tr Pn Pp K ((s0 * s1i) ^ 3) ∧
    eps3 tr Pn Pp K ((s0i * s1) ^ 3) = eps3 tr Pn Pp K ((s0 * s1i) ^ 3) := by
  have hflip := flip_is_conj hD' h0 h1i
  have hrev := reversed_is_conj (s0 := s0) hs1
  have hmir := mirror_is_conj hD' h1i h0
  have eD : ∀ β, eps3 tr Pn Pp K (D * β * Di) = eps3 tr Pn Pp K β := fun β =>
    eps3_conj tr htr hD cDin cDip cDiK
  have e1 : eps3 tr Pn Pp K ((s1i * s0) ^ 3) = eps3 tr Pn Pp K ((s0 * s1i) ^ 3) := by
    rw [hrev]; exact eps3_conj tr htr hs1' c1n c1p c1K
  refine ⟨?_, e1, ?_⟩
  · rw [← hflip, eD]
  · rw [← hmir, eD, e1]

end QOU.Nuclear.NPSectorMinimalRep
