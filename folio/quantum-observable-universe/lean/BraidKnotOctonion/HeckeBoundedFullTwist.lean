import BraidKnotOctonion.HeckeBoundedJucysMurphy
import BraidKnotOctonion.HeckeFullTwistProduct

/-!
# `∏ Lᵢ = Δ²` on the bounded presentation

`HeckeGeneratorsBelow R A q n` asks for the relations of `H_n(q)` only: the generators
`σ₀, …, σ_{n−2}`. The general theorem `BraidMonoidTwist.ascPow_eq_murphyProd` takes the number of
generators as a parameter, so it applies here directly: for every `k < n`,

  `L₀ L₁ ⋯ L_k = (σ₀ ⋯ σ_{k−1})^{k+1}`   (`jmProdB_eq_deltaB_pow`).

The bound matters: the 2-dimensional representation of `H₃(q)` satisfies the bounded presentation
and not the unbounded one (`stdTwoBelow3_jmProd_eq_fullTwist`). Each statement is followed by the
recovery of its unbounded counterpart through `HeckeGenerators.toBelow`.
-/

namespace QOU.BraidKnot.Hecke

open QOU.SchurWeyl

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A] {q : R} {n : ℕ}

/-! ## §1  Ascending words -/

/-- **Ascending word** `deltaB k = σ₀ σ₁ ⋯ σ_{k−1}`. -/
def deltaB (H : HeckeGeneratorsBelow R A q n) : ℕ → A := BraidMonoidTwist.asc H.σ

@[simp] theorem deltaB_zero (H : HeckeGeneratorsBelow R A q n) : deltaB H 0 = 1 := rfl

theorem deltaB_succ (H : HeckeGeneratorsBelow R A q n) (k : ℕ) :
    deltaB H (k + 1) = deltaB H k * H.σ k := rfl

@[simp] theorem deltaB_toBelow (H : HeckeGenerators R A q) (n : ℕ) :
    ∀ k, deltaB (H.toBelow n) k = delta H k
  | 0 => rfl
  | (k + 1) => by rw [deltaB_succ, delta_succ, deltaB_toBelow H n k, toBelow_σ]

/-! ## §2  `∏ Lᵢ = Δ²` -/

/-- The Murphy recursion of a monoid, at the bounded generators. -/
theorem murphy_eq_jmRawB (H : HeckeGeneratorsBelow R A q n) :
    ∀ k, BraidMonoidTwist.murphy H.σ k = jmRawB H k
  | 0 => rfl
  | k + 1 => by rw [jmRawB_succ, ← murphy_eq_jmRawB H k]; rfl

/-- The ordered product `L₀L₁⋯L_{k−1}`. -/
def jmProdB (H : HeckeGeneratorsBelow R A q n) : ℕ → A := BraidMonoidTwist.murphyProd H.σ

@[simp] theorem jmProdB_zero (H : HeckeGeneratorsBelow R A q n) : jmProdB H 0 = 1 := rfl

theorem jmProdB_succ (H : HeckeGeneratorsBelow R A q n) (k : ℕ) :
    jmProdB H (k + 1) = jmProdB H k * jmRawB H k := by
  rw [← murphy_eq_jmRawB]; rfl

/-- **`∏Lᵢ = Δ²` on the bounded presentation.**  `L₀⋯L_k = (deltaB k)^{k+1}`, the full twist of
`B_{k+1}`, for every `k < n`.  At `n = 3`, `k = 2` this is `L₀L₁L₂ = (σ₀σ₁)³`. -/
theorem jmProdB_eq_deltaB_pow (H : HeckeGeneratorsBelow R A q n) (k : ℕ) (hk : k < n) :
    jmProdB H (k + 1) = deltaB H k ^ (k + 1) :=
  (BraidMonoidTwist.ascPow_eq_murphyProd (N := n - 1) (fun i hi => H.braid i (by omega))
    (fun i j h hi => (H.far j i (by omega) (by omega)).symm) k (by omega)).symm

/-! ## §3  Recovery of the unbounded statements -/

@[simp] theorem jmProdB_toBelow (H : HeckeGenerators R A q) (n : ℕ) :
    ∀ k, jmProdB (H.toBelow n) k = jmProd H k
  | 0 => rfl
  | (k + 1) => by rw [jmProdB_succ, jmProd_succ, jmProdB_toBelow H n k, jmRawB_toBelow]

/-- Recovers `jmProd_eq_delta_pow` from the bounded form: take `n` past `k`. -/
theorem jmProd_eq_delta_pow_of_below (H : HeckeGenerators R A q) (k : ℕ) :
    jmProd H (k + 1) = delta H k ^ (k + 1) := by
  have := jmProdB_eq_deltaB_pow (H.toBelow (k + 1)) k (by omega)
  rwa [jmProdB_toBelow, deltaB_toBelow] at this

/-! ## §4  The full twist on the 2-dimensional representation -/

section StdThree

variable {K : Type*} [CommRing K]

theorem stdTwoBelow3_deltaB_two (q : K) (hq : IsUnit q) :
    deltaB (stdTwoBelow3 q hq) 2 = stdTwo0 q * stdTwo1 q := by
  rw [deltaB_succ, deltaB_succ, deltaB_zero, one_mul]
  rfl

/-- **What the port bought.**  `L₀L₁L₂ = (σ₀σ₁)³` — the full twist of `B₃` — holds on the
2-dimensional `(2,1)` representation of `H₃(q)`.

`HeckeStableScalarCascade.stdTwo_no_stable_extension` proves the *unbounded* presentation cannot
host this representation at all, so this instance of `∏Lᵢ = Δ²` is unreachable from
`jmProd_eq_delta_pow`.  It is exactly the content the bounded port adds. -/
theorem stdTwoBelow3_jmProd_eq_fullTwist (q : K) (hq : IsUnit q) :
    jmProdB (stdTwoBelow3 q hq) 3 = (stdTwo0 q * stdTwo1 q) ^ 3 := by
  have h := jmProdB_eq_deltaB_pow (stdTwoBelow3 q hq) 2 (by omega)
  rwa [stdTwoBelow3_deltaB_two] at h

end StdThree

end QOU.BraidKnot.Hecke
