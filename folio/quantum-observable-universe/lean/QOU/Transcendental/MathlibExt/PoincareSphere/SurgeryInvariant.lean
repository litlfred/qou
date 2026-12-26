/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.PoincareSphere.SurgerySum
import QOU.Transcendental.MathlibExt.PoincareSphere.RootOfUnity
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The Reshetikhin-Turaev invariant of a surgery on a star of four unknots

Let `L` be an unknot with framing `0` and three meridians with framings `p`, `q`, `r`. The surgery on `L`
is a Seifert fibred space over the sphere with at most three exceptional fibres, of orders `|p|`, `|q|`,
`|r|`; for `(p, q, r) = (-2, 3, 5)` it is the Poincaré sphere `Σ(2, 3, 5)`.

At the root `e^{2πi/N}` the colours are `1, …, N - 1`, the quantum integer is
`[x] = sin (πx/N) / sin (π/N)`, a framing `p` of a component with colour `k` gives the factor
`e^{πi p (k² - 1)/(2N)}`, and the coloured Jones polynomial of the star, without framing, is
`[l a][l b][l c] / [l]²`. The invariant is

`τ_N = (√(2/N) sin (π/N))⁴ ∑_{l, a, b, c} [l][a][b][c] · framing factors · [l a][l b][l c] / [l]²`.

The first factor is one power of `√(2/N) sin (π/N)` for each component. There is no further factor for
the signature: for `(-2, 3, 5)` the linking matrix has two positive and two negative eigenvalues.
In this normalization the invariant of the three-sphere is `1`.

Archimedean step: T3 surgeryInvariant_poincare (values of the sine and of the exponential function).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Complex Finset

/-- The quantum integer `[x] = sin (πx/N) / sin (π/N)`. -/
noncomputable def qint (N x : ℕ) : ℝ := Real.sin (Real.pi * x / N) / Real.sin (Real.pi / N)

/-- The factor of a framing `p` on a component of colour `k`. -/
noncomputable def framing (N : ℕ) (p : ℤ) (k : ℕ) : ℂ :=
  cexp (Real.pi * I * p * ((k : ℂ) ^ 2 - 1) / (2 * N))

/-- The coloured Jones polynomial at `e^{2πi/N}` of an unknot of colour `l` with three meridians of
colours `a`, `b`, `c`. -/
noncomputable def jonesStar (N l a b c : ℕ) : ℝ :=
  qint N (l * a) * qint N (l * b) * qint N (l * c) / qint N l ^ 2

/-- The Reshetikhin-Turaev invariant at `e^{2πi/N}` of the surgery on an unknot with framing `0` and
three meridians with framings `p`, `q`, `r`, for a linking matrix of signature `0`. -/
noncomputable def surgeryInvariant (N : ℕ) (p q r : ℤ) : ℂ :=
  ((√(2 / N) * Real.sin (Real.pi / N) : ℝ) : ℂ) ^ 4 *
    ∑ l ∈ Ico 1 N, ∑ a ∈ Ico 1 N, ∑ b ∈ Ico 1 N, ∑ c ∈ Ico 1 N,
      framing N p a * framing N q b * framing N r c *
        ((qint N l * qint N a * qint N b * qint N c * jonesStar N l a b c : ℝ) : ℂ)

/-- The invariant of the Poincaré sphere in terms of the surgery sum over the ring. -/
theorem surgeryInvariant_poincare {N : ℕ} (hN : 2 ≤ N) :
    cexp (2 * Real.pi * I / N) * (cexp (2 * Real.pi * I / N) - 1) * surgeryInvariant N (-2) 3 5
      = surgerySum N (root N) / (4 * N ^ 2) := by
  obtain ⟨h, hE⟩ := isRoot_root (show 0 < N by omega)
  have hN0 : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN0.ne'
  obtain ⟨s, hs⟩ : ∃ s, s = Real.sin (Real.pi / N) := ⟨_, rfl⟩
  have hs0 : s ≠ 0 := by
    rw [hs]
    refine (Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_).ne'
    exact div_lt_self Real.pi_pos (by exact_mod_cast (show 1 < N by omega))
  have hsc : (s : ℂ) ≠ 0 := ofReal_ne_zero.mpr hs0
  have hsin : ∀ x : ℕ, E (root N) (60 * x) - E (root N) (-(60 * x))
      = 2 * I * (s * qint N x : ℝ) := fun x => by
    rw [qint, ← hs, mul_div_cancel₀ _ hs0, ofReal_sin, Complex.sin, hE, hE]
    have e1 : (Real.pi * I * ((60 * x : ℤ) : ℂ) / (60 * N) : ℂ) = ((Real.pi * x / N : ℝ) : ℂ) * I := by
      push_cast; field_simp
    have e2 : (Real.pi * I * ((-(60 * x) : ℤ) : ℂ) / (60 * N) : ℂ)
        = -((Real.pi * x / N : ℝ) : ℂ) * I := by
      push_cast; field_simp
    rw [e1, e2]
    linear_combination (cexp (((Real.pi * x / N : ℝ) : ℂ) * I)
      - cexp (-((Real.pi * x / N : ℝ) : ℂ) * I)) * I_sq
  -- one leg
  have hleg : ∀ (q : ℤ) (l : ℕ), leg N (root N) q l = -4 * (s : ℂ) ^ 2 * E (root N) (30 * q) *
      ∑ k ∈ Ico 1 N, framing N q k * ((qint N k * qint N (l * k) : ℝ) : ℂ) := fun q l => by
    rw [leg, mul_sum]
    refine sum_congr rfl fun k _ => ?_
    have h1 := hsin (l * k)
    push_cast at h1
    have h2 : E (root N) (30 * q * k ^ 2) = E (root N) (30 * q) * framing N q k := by
      rw [hE, hE, framing, ← Complex.exp_add]
      congr 1
      push_cast
      field_simp
      ring
    rw [hsin k, h1, h2]
    push_cast
    linear_combination (4 * E (root N) (30 * q) * framing N q k * s ^ 2 * qint N k *
      qint N (l * k)) * I_sq
  -- the sum over the three meridians
  have hstar : ∀ l ∈ Ico 1 N, ∑ a ∈ Ico 1 N, ∑ b ∈ Ico 1 N, ∑ c ∈ Ico 1 N,
      framing N (-2) a * framing N 3 b * framing N 5 c *
        ((qint N l * qint N a * qint N b * qint N c * jonesStar N l a b c : ℝ) : ℂ)
      = 2 * I * s * invSin N (root N) l *
        ((∑ k ∈ Ico 1 N, framing N (-2) k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) *
          (∑ k ∈ Ico 1 N, framing N 3 k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) *
          ∑ k ∈ Ico 1 N, framing N 5 k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) := fun l hl => by
    have hl' := mem_Ico.mp hl
    have hnd : ¬ (N : ℤ) ∣ l := fun hd => by
      have := Nat.le_of_dvd (by omega) (Int.natCast_dvd_natCast.mp hd)
      omega
    have h1 := h.mul_invSin hnd
    rw [hsin l] at h1
    have hq0 : (qint N l : ℂ) ≠ 0 := fun h0 => by
      push_cast at h1
      rw [h0] at h1
      simp at h1
    rw [sum_mul_sum, sum_mul, mul_sum]
    refine sum_congr rfl fun a _ => ?_
    rw [sum_mul, mul_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [mul_sum, mul_sum]
    refine sum_congr rfl fun c _ => ?_
    have h2 : (qint N l : ℂ) / (qint N l : ℂ) ^ 2 = 2 * I * s * invSin N (root N) l := by
      rw [div_eq_iff (pow_ne_zero 2 hq0)]
      push_cast at h1
      linear_combination -(qint N l : ℂ) * h1
    rw [← h2, jonesStar]
    push_cast
    ring
  have hsum : surgerySum N (root N) = -64 * (s : ℂ) ^ 6 * E (root N) 180 *
      ∑ l ∈ Ico 1 N, invSin N (root N) l *
        ((∑ k ∈ Ico 1 N, framing N (-2) k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) *
          (∑ k ∈ Ico 1 N, framing N 3 k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) *
          ∑ k ∈ Ico 1 N, framing N 5 k * ((qint N k * qint N (l * k) : ℝ) : ℂ)) := by
    rw [surgerySum, mul_sum]
    refine sum_congr rfl fun l _ => ?_
    have h1 : E (root N) 180 = E (root N) (30 * -2) * E (root N) (30 * 3) * E (root N) (30 * 5) := by
      rw [← E_add, ← E_add]; norm_num
    rw [hleg, hleg, hleg, h1]
    ring
  have hroot : ((√(2 / N) * Real.sin (Real.pi / N) : ℝ) : ℂ) ^ 4 = 4 / N ^ 2 * s ^ 4 := by
    have h1 : (√(2 / N)) ^ 4 = 4 / (N : ℝ) ^ 2 := by
      rw [show (√(2 / N)) ^ 4 = (√(2 / N) ^ 2) ^ 2 by ring, Real.sq_sqrt (by positivity)]
      ring
    rw [← hs, ← ofReal_pow, mul_pow, h1]
    push_cast; rfl
  have hpref : cexp (2 * Real.pi * I / N) * (cexp (2 * Real.pi * I / N) - 1)
      = E (root N) 180 * (2 * I * s) := by
    have h1 : cexp (2 * Real.pi * I / N) = E (root N) 120 := by
      rw [hE]; congr 1; push_cast; field_simp; ring
    have h2 := hsin 1
    have h3 : qint N 1 = 1 := by
      rw [qint, Nat.cast_one, mul_one, ← hs, div_self hs0]
    rw [h3, mul_one, Nat.cast_one, mul_one] at h2
    rw [h1, ← h2, mul_sub, mul_sub, ← E_add, ← E_add, ← E_add]
    norm_num
  rw [hpref, surgeryInvariant, hroot, sum_congr rfl hstar, hsum, mul_sum]
  simp only [mul_assoc (2 * I * (s : ℂ))]
  rw [← mul_sum, ← mul_sum]
  have h6 : (s : ℂ) ^ 6 = s ^ 5 * s := by ring
  field_simp
  ring_nf
  simp only [I_sq]
  ring

end MathlibExt.PoincareSphere
