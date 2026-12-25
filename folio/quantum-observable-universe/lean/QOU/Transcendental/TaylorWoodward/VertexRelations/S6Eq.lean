/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.QuantumSixJ.TetrahedronLabels
import MathlibExt.QuantumSixJ.RacahPentagon
import QOU.Transcendental.TaylorWoodward.NormStep
import QOU.Transcendental.TaylorWoodward.SixJPermutation

set_option autoImplicit false

/-!
# Relations between `6j` symbols with neighbouring labels at one vertex

The symbol of `(n₁₂, n₁₃)` in terms of two symbols of `(n₁₂ + 1, n₁₃ ± 1)`, with `n₀₁` changed by `± 1`.
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open MathlibExt.QuantumSixJ

noncomputable section

/-- the symbol with these labels at `q = exp h` -/
def S6 (h : ℝ) (x f a b c d : ℕ) : ℝ := sixJ (Real.exp h) (six x f a b c d)

/-- `Δ²` of the face with the half-sums `p, q, r` -/
def tri (δ : ℝ) (p q r : ℕ) : ℝ := qFact δ q * qFact δ p * qFact δ r / qFact δ (p + q + r + 1)

/-- the Racah sum with these face numbers and pair numbers -/
theorem S6_eq {h : ℝ} {x f a b c d p q r p' q' r' s t u α P Q S : ℕ} (hh : 0 < h) (e1 : x = p + q) (e2 : b = q + r) (e3 : a = p + r)
    (e4 : x = p' + q') (e5 : d = q' + r') (e6 : c = p' + r') (e7 : b = s + t) (e8 : f = t + u) (e9 : d = s + u)
    (hα : 2 * α = a + f + c) (hP : 2 * P = x + f + b + c) (hQ : 2 * Q = x + f + a + d) (hS : 2 * S = b + c + a + d) :
    S6 h x f a b c d = √(tri (Real.exp h + (Real.exp h)⁻¹) p q r * tri (Real.exp h + (Real.exp h)⁻¹) p' q' r' *
      (triNum (Real.exp h + (Real.exp h)⁻¹) a f c / triDen (Real.exp h + (Real.exp h)⁻¹) a f c) *
      tri (Real.exp h + (Real.exp h)⁻¹) s t u) *
      rSum (Real.exp h + (Real.exp h)⁻¹) α (p + q + r : ℕ) (p' + q' + r' : ℕ) (s + t + u : ℕ) P Q S := by
  have hu : ∀ n : ℕ, IsUnit (qInt (Real.exp h + (Real.exp h)⁻¹) (n + 1)) := fun n => (qInt_qFact_pos hh n).1.ne'.isUnit
  rw [← racahSum_eq_rSum hu (by omega)]
  have h1 : triNum (Real.exp h + (Real.exp h)⁻¹) x b a =
      qFact (Real.exp h + (Real.exp h)⁻¹) q * qFact (Real.exp h + (Real.exp h)⁻¹) p * qFact (Real.exp h + (Real.exp h)⁻¹) r := by
    rw [e1, e2, e3]; exact triNum_param (Real.exp h + (Real.exp h)⁻¹) p q r
  have h2 : triNum (Real.exp h + (Real.exp h)⁻¹) x d c =
      qFact (Real.exp h + (Real.exp h)⁻¹) q' * qFact (Real.exp h + (Real.exp h)⁻¹) p' * qFact (Real.exp h + (Real.exp h)⁻¹) r' := by
    rw [e4, e5, e6]; exact triNum_param (Real.exp h + (Real.exp h)⁻¹) p' q' r'
  have h3 : triNum (Real.exp h + (Real.exp h)⁻¹) b f d =
      qFact (Real.exp h + (Real.exp h)⁻¹) t * qFact (Real.exp h + (Real.exp h)⁻¹) s * qFact (Real.exp h + (Real.exp h)⁻¹) u := by
    rw [e7, e8, e9]; exact triNum_param (Real.exp h + (Real.exp h)⁻¹) s t u
  have k1 : triDen (Real.exp h + (Real.exp h)⁻¹) x b a = qFact (Real.exp h + (Real.exp h)⁻¹) (p + q + r + 1) := by
    rw [e1, e2, e3]; exact triDen_param (Real.exp h + (Real.exp h)⁻¹) p q r
  have k2 : triDen (Real.exp h + (Real.exp h)⁻¹) x d c = qFact (Real.exp h + (Real.exp h)⁻¹) (p' + q' + r' + 1) := by
    rw [e4, e5, e6]; exact triDen_param (Real.exp h + (Real.exp h)⁻¹) p' q' r'
  have k3 : triDen (Real.exp h + (Real.exp h)⁻¹) b f d = qFact (Real.exp h + (Real.exp h)⁻¹) (s + t + u + 1) := by
    rw [e7, e8, e9]; exact triDen_param (Real.exp h + (Real.exp h)⁻¹) s t u
  have n1 : tetraNum (Real.exp h + (Real.exp h)⁻¹) (six x f a b c d) = triNum (Real.exp h + (Real.exp h)⁻¹) x b a *
    triNum (Real.exp h + (Real.exp h)⁻¹) x d c * triNum (Real.exp h + (Real.exp h)⁻¹) a f c *
    triNum (Real.exp h + (Real.exp h)⁻¹) b f d := rfl
  have n2 : tetraDen (Real.exp h + (Real.exp h)⁻¹) (six x f a b c d) = triDen (Real.exp h + (Real.exp h)⁻¹) x b a *
    triDen (Real.exp h + (Real.exp h)⁻¹) x d c * triDen (Real.exp h + (Real.exp h)⁻¹) a f c *
    triDen (Real.exp h + (Real.exp h)⁻¹) b f d := rfl
  have n3 : tetraSum (Real.exp h + (Real.exp h)⁻¹) (six x f a b c d) = racahSum (Real.exp h + (Real.exp h)⁻¹)
      ![(x + b + a) / 2, (x + d + c) / 2, (a + f + c) / 2, (b + f + d) / 2]
      ![(x + f + b + c) / 2, (x + f + a + d) / 2, (b + c + a + d) / 2] := rfl
  unfold S6 sixJ tri
  rw [n1, n2, n3, h1, h2, h3, k1, k2, k3, mul_div_mul_comm, mul_div_mul_comm, mul_div_mul_comm]
  congr 1
  rw [show (x + b + a) / 2 = p + q + r by omega, show (x + d + c) / 2 = p' + q' + r' by omega,
    show (a + f + c) / 2 = α by omega, show (b + f + d) / 2 = s + t + u by omega,
    show (x + f + b + c) / 2 = P by omega, show (x + f + a + d) / 2 = Q by omega, show (b + c + a + d) / 2 = S by omega]
  refine racahSum_perm _ (Equiv.swap 0 1 * Equiv.swap 1 2) 1 _ _ _ _ ?_ ?_ <;> funext i <;> fin_cases i <;> rfl

end

end QOU.TaylorWoodward
