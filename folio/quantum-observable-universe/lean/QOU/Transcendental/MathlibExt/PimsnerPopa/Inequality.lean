import QOU.Transcendental.MathlibExt.PimsnerPopa.QuadFormLe
import QOU.Transcendental.MathlibExt.PimsnerPopa.Factor

/-!
# The Pimsner–Popa inequality for a finite-dimensional inclusion

Part of the proof of the Pimsner–Popa inequality; overview in
`QOU.Transcendental.MathlibExt.PimsnerPopa`.

Archimedean step: T3 `condExp_ge_smul`
-/

namespace MathlibExt.PimsnerPopa

open Finset

variable {L K : Type*} [Fintype L] [Fintype K] [DecidableEq L] [DecidableEq K]
  {a : K → L → ℕ} {n : K → ℕ}

/-- The large algebra `⊕_l M_{d_l}`: kernels that are zero between different blocks `l`. -/
def bigAlgebra (a : K → L → ℕ) (n : K → ℕ) : Set (Idx a n → Idx a n → ℝ) :=
  {Z | ∀ p q, p.big ≠ q.big → Z p q = 0}

/-- The conditional expectation as a linear map. -/
def condExpL (w : K → L → ℝ) :
    (Idx a n → Idx a n → ℝ) →ₗ[ℝ] (Idx a n → Idx a n → ℝ) where
  toFun Z := condExp w Z
  map_add' Y Z := by
    funext p q
    simp only [condExp, incl, partialTrace, Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' c Z := by
    funext p q
    simp only [condExp, incl, partialTrace, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => sum_congr rfl fun x _ =>
      sum_congr rfl fun x' _ => sum_congr rfl fun v _ => by ring

/-- **Pimsner–Popa, Theorem 6.1, the inequality**: for `Z ⪰ 0` in the large algebra,
`E(Z) ⪰ λ Z` whenever `λ Σ_k min(a_kl, n_k) s_k ≤ t_l` for every block `l`, that is, for every
`λ ≤ (max_l Σ_k min(a_kl, n_k) s_k / t_l)⁻¹`. Both `⪰` are written out: `E(Z) − λ Z` is symmetric
and its quadratic form is nonnegative.

-- Ref: [pimsner-popa-1986] Theorem 6.1 -/
theorem condExp_ge_smul {lam : ℝ} {t : L → ℝ} {s : K → ℝ} (ht : ∀ l, 0 < t l)
    (hs : ∀ k, 0 < s k) (hlam : 0 ≤ lam)
    (h : ∀ l, lam * ∑ k, ((min (a k l) (n k) : ℕ) : ℝ) * s k ≤ t l)
    {Z : Idx a n → Idx a n → ℝ} (hZ : Z ∈ bigAlgebra a n) (hsym : ∀ p q, Z q p = Z p q)
    (hpos : ∀ y : Idx a n → ℝ, 0 ≤ ∑ p, ∑ q, y p * y q * Z p q) :
    (∀ p q, condExpL (fun k l => t l / s k) Z q p - lam * Z q p
      = condExpL (fun k l => t l / s k) Z p q - lam * Z p q) ∧
    ∀ y : Idx a n → ℝ,
      0 ≤ ∑ p, ∑ q, y p * y q * (condExpL (fun k l => t l / s k) Z p q - lam * Z p q) := by
  obtain ⟨m, B, hB⟩ := kernel_factor hsym hpos
  refine ⟨fun p q => ?_, fun y => ?_⟩
  · rw [hsym p q]
    congr 1
    simp only [condExpL, LinearMap.coe_mk, AddHom.coe_mk, condExp, incl]
    refine sum_congr rfl fun k _ => sum_congr rfl fun u _ => ?_
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun x' _ => ?_
    have : partialTrace (fun k l => t l / s k) Z k x' x
        = partialTrace (fun k l => t l / s k) Z k x x' :=
      sum_congr rfl fun v _ => by rw [hsym]
    rw [this]; ring
  · have key := quadForm_le ht hs hlam h B Z hB hZ y
    refine (sub_nonneg.2 key).trans (le_of_eq ?_)
    simp only [mul_sub, sum_sub_distrib, mul_sum, condExpL, LinearMap.coe_mk, AddHom.coe_mk]
    congr 1
    exact sum_congr rfl fun p _ => sum_congr rfl fun q _ => by ring

end MathlibExt.PimsnerPopa
