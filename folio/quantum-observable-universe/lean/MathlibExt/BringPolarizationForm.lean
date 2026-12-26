import MathlibExt.SiegelUpperHalfSpace
import Mathlib.Algebra.Star.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-!
# The polarization form of Bring's period matrix

Riera–Rodríguez [riera-rodriguez-1992] show that Bring's curve has period matrix `Z = τ₀ C`, with
`C` the integer form of diagonal `4` and off-diagonal entries `±1` below, and that the
`S₅`-symmetric locus of the Siegel half-space `𝔥₄` is the line `Z = τC`, `Im τ > 0` (their
Theorem 1). Braden–Disney-Hogg [braden-disney-hogg-2022] fix `τ₀` by `j(τ₀) = −121945/32` and
`j(5τ₀) = −25/2`. This file proves the algebraic side, over a commutative ring and without
matrices (`C` is `polEnd`, an endomorphism of `R⁴`):

* `polC_eq`, `polEnd_sq`, `polC_eOne`, `polC_of_orth`: `C = 5 − e eᵀ` with `e = (1, −1, −1, 1)`,
  `e·e = 4`, so `C² − 6C + 5 = 0`, `Ce = e` and `C = 5` on `e^⊥`: the eigenvalues are
  `(1, 5, 5, 5)`, the isogeny tuple of `Jac(Bring) ~ E⁴`;
* `dot4_polC`, `dot4_polC_self`, `dot4_polC_pos`: `C` is symmetric, `v·Cv` is an explicit sum of
  ten squares, and `C` is positive definite over any ordered ring;
* `smul_mem_siegelSet_iff`, `smul_polEnd_mem_siegelSet_iff`: `Z = τC` lies in the Siegel set of
  `MathlibExt.SiegelUpperHalfSpace` exactly when `ι(τ̄ − τ)·h(v, Cv) > 0` for `v ≠ 0`, and
  `stdH_polC_self` writes `h(v, Cv)` as a Hermitian sum of squares. Over `ℂ` with `ι = i` this
  is `Im τ > 0`.

The value of `τ₀` is transcendental and is not used here (it is checked at 80 digits by
`computations/alpha_em_b2_bring_period_matrix_probe.py`). That the `S₅`-symmetric period
matrices are exactly `{τC : Im τ > 0}`, in an explicit integer symplectic basis, is
`MathlibExt.BringPeriodMatrixLine`.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200, Theorems 1–2.
-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new (2024), §2.2.
-/

set_option autoImplicit false

namespace BringPolarizationForm

open SiegelUpperHalfSpace

/-! ## Scalar multiples of a self-adjoint operator in the Siegel set -/

section Generic

variable {K V : Type*} [CommRing K] [StarRing K] [PartialOrder K] [AddCommGroup V] [Module K V]

/-- **Riemann's relations for `Z = τC`.** If `C` is self-adjoint for both `s` and `h`, then
`τC` lies in the Siegel set exactly when `ι(τ̄ − τ) h(v, Cv) > 0` for every `v ≠ 0`. -/
theorem smul_mem_siegelSet_iff (s : V →ₗ[K] V →ₗ[K] K) (h : V →ₗ⋆[K] V →ₗ[K] K) (ι τ : K)
    (C : Module.End K V) (hs : ∀ x y, s (C x) y = s x (C y))
    (hh : ∀ x y, h (C x) y = h x (C y)) :
    τ • C ∈ siegelSet s h ι ↔ ∀ v, v ≠ 0 → 0 < ι * ((star τ - τ) * h v (C v)) := by
  have key : ∀ v, h ((τ • C) v) v - h v ((τ • C) v) = (star τ - τ) * h v (C v) := fun v => by
    simp only [LinearMap.smul_apply, LinearMap.map_smulₛₗ₂, map_smul, smul_eq_mul,
      starRingEnd_apply, hh]
    ring
  constructor
  · rintro ⟨-, hpos⟩ v hv
    rw [← key]; exact hpos v hv
  · intro hpos
    refine ⟨fun x y => ?_, fun v hv => by rw [key]; exact hpos v hv⟩
    simp only [LinearMap.smul_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, hs]

end Generic

/-! ## The Riera–Rodríguez polarization form `C` -/

section Form

variable {R : Type*} [CommRing R]

/-- The Riera–Rodríguez form `C` (diagonal `4`, off-diagonal `±1`) acting on `R⁴`. -/
def polC (v : Fin 4 → R) : Fin 4 → R :=
  ![4 * v 0 + v 1 + v 2 - v 3, v 0 + 4 * v 1 - v 2 + v 3, v 0 - v 1 + 4 * v 2 + v 3,
    -v 0 + v 1 + v 2 + 4 * v 3]

/-- `C` as an endomorphism of `R⁴`. -/
def polEnd : Module.End R (Fin 4 → R) where
  toFun := polC
  map_add' v w := by ext i; fin_cases i <;> simp [polC] <;> ring
  map_smul' c v := by ext i; fin_cases i <;> simp [polC] <;> ring

/-- The `1`-eigenvector `e = (1, −1, −1, 1)`. -/
def eOne : Fin 4 → R := ![1, -1, -1, 1]

/-- The standard pairing `Σ vᵢwᵢ`. -/
def dot4 (v w : Fin 4 → R) : R := v 0 * w 0 + v 1 * w 1 + v 2 * w 2 + v 3 * w 3

/-- **`C = 5 − e eᵀ`**: `Cv = 5v − (e·v) e`, with `e·e = 4`. -/
theorem polC_eq (v : Fin 4 → R) : polC v = 5 • v - dot4 eOne v • eOne := by
  ext i; fin_cases i <;> simp [polC, dot4, eOne] <;> ring

theorem dot4_eOne_self : dot4 (eOne : Fin 4 → R) eOne = 4 := by
  simp [dot4, eOne]; norm_num

/-- **Minimal polynomial**: `C² − 6C + 5 = 0`, so the eigenvalues of `C` lie in `{1, 5}`. -/
theorem polEnd_sq : (polEnd : Module.End R (Fin 4 → R)) * polEnd - 6 • polEnd + 5 • 1 = 0 := by
  ext v i
  fin_cases i <;> simp [polEnd, polC] <;> ring

/-- `e` spans the `1`-eigenline: `Ce = e`. -/
theorem polC_eOne : polC (eOne : Fin 4 → R) = eOne := by
  ext i; fin_cases i <;> simp [polC, eOne] <;> norm_num

/-- `C` acts as `5` on `e^⊥`, a free rank-`3` complement: `C v = 5 v` when `e · v = 0`. -/
theorem polC_of_orth {v : Fin 4 → R} (hv : dot4 eOne v = 0) : polC v = 5 • v := by
  rw [polC_eq, hv, zero_smul, sub_zero]

/-- `C` is symmetric for the standard pairing. -/
theorem dot4_polC (v w : Fin 4 → R) : dot4 (polC v) w = dot4 v (polC w) := by
  simp [dot4, polC]; ring

/-- **Sum of squares**: `v·Cv = Σ vᵢ² + Σ_{i<j} (εᵢvᵢ − εⱼvⱼ)²` with `ε = e`. -/
theorem dot4_polC_self (v : Fin 4 → R) :
    dot4 v (polC v) = v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 +
      ((v 0 + v 1) ^ 2 + (v 0 + v 2) ^ 2 + (v 0 - v 3) ^ 2 + (v 1 - v 2) ^ 2 +
        (v 1 + v 3) ^ 2 + (v 2 + v 3) ^ 2) := by
  simp [dot4, polC]; ring

/-- **`C` is positive definite** over any ordered ring. -/
theorem dot4_polC_pos [LinearOrder R] [IsStrictOrderedRing R] {v : Fin 4 → R} (hv : v ≠ 0) :
    0 < dot4 v (polC v) := by
  rw [dot4_polC_self]
  have hsq : 0 < v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2 + v 3 ^ 2 := by
    obtain ⟨i, hi⟩ := Function.ne_iff.1 hv
    have h0 := sq_nonneg (v 0); have h1 := sq_nonneg (v 1)
    have h2 := sq_nonneg (v 2); have h3 := sq_nonneg (v 3)
    have hp : 0 < v i ^ 2 := sq_pos_of_ne_zero hi
    fin_cases i <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at hp <;> linarith
  have hB : 0 ≤ (v 0 + v 1) ^ 2 + (v 0 + v 2) ^ 2 + (v 0 - v 3) ^ 2 + (v 1 - v 2) ^ 2 +
      (v 1 + v 3) ^ 2 + (v 2 + v 3) ^ 2 := by positivity
  linarith

end Form

/-! ## `Z = τC` and the Siegel half-space `𝔥₄` -/

section Siegel

variable {K : Type*} [CommRing K] [StarRing K]

/-- The standard symmetric pairing on `K⁴`. -/
def stdS : (Fin 4 → K) →ₗ[K] (Fin 4 → K) →ₗ[K] K :=
  LinearMap.mk₂ K dot4 (fun _ _ _ => by simp [dot4]; ring) (fun _ _ _ => by simp [dot4]; ring)
    (fun _ _ _ => by simp [dot4]; ring) (fun _ _ _ => by simp [dot4]; ring)

/-- The standard Hermitian pairing `Σ v̄ᵢwᵢ` on `K⁴`. -/
def stdH : (Fin 4 → K) →ₗ⋆[K] (Fin 4 → K) →ₗ[K] K :=
  LinearMap.mk₂'ₛₗ (starRingEnd K) (RingHom.id K) (fun v w => dot4 (star v) w)
    (fun _ _ _ => by simp [dot4]; ring)
    (fun _ _ _ => by simp [dot4, star_mul', starRingEnd_apply]; ring)
    (fun _ _ _ => by simp [dot4]; ring) (fun _ _ _ => by simp [dot4]; ring)

theorem polC_star (v : Fin 4 → K) : polC (star v) = star (polC v) := by
  ext i; fin_cases i <;> simp [polC]

/-- **Hermitian sum of squares**: `h(v, Cv) = Σ v̄ᵢvᵢ + Σ_{i<j} w̄ᵢⱼwᵢⱼ`, `wᵢⱼ = εᵢvᵢ − εⱼvⱼ`. -/
theorem stdH_polC_self (v : Fin 4 → K) :
    stdH v (polEnd v) = star (v 0) * v 0 + star (v 1) * v 1 + star (v 2) * v 2 +
      star (v 3) * v 3 + (star (v 0 + v 1) * (v 0 + v 1) + star (v 0 + v 2) * (v 0 + v 2) +
        star (v 0 - v 3) * (v 0 - v 3) + star (v 1 - v 2) * (v 1 - v 2) +
        star (v 1 + v 3) * (v 1 + v 3) + star (v 2 + v 3) * (v 2 + v 3)) := by
  simp [stdH, polEnd, polC, dot4]; ring

/-- **Riera–Rodríguez, Theorem 1, algebraic part**: `Z = τC` lies in the Siegel half-space
(`Z` symmetric, `ι(Z̄ − Z)` positive) exactly when `ι(τ̄ − τ) h(v, Cv) > 0` for all `v ≠ 0`.
Over `ℂ` with `ι = i`, `ι(τ̄ − τ) = 2 Im τ` and `h(v, Cv) > 0` by `stdH_polC_self`, so this is
`Im τ > 0`. -/
theorem smul_polEnd_mem_siegelSet_iff [PartialOrder K] (ι τ : K) :
    τ • (polEnd : Module.End K (Fin 4 → K)) ∈ siegelSet stdS stdH ι ↔
      ∀ v, v ≠ 0 → 0 < ι * ((star τ - τ) * stdH v (polEnd v)) :=
  smul_mem_siegelSet_iff stdS stdH ι τ polEnd (fun x y => dot4_polC x y)
    (fun x y => by
      show dot4 (star (polC x)) y = dot4 (star x) (polC y)
      rw [← polC_star, dot4_polC])

end Siegel

end BringPolarizationForm
