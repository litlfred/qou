/-
  QOU.Observations.CrystalPhotonCollision

  A photon colliding with a three-site crystal: a coherent structure that lives
  on the powers of `q`, is invariant under every elastic photon collision, and
  is not determined by the observable.

  **The crystal.** One excitation hopping on three lattice sites `e₀, e₁, e₂`.
  This is the permutation module of the Hecke algebra `H₃(R, q)` with the
  corpus's eigenvalues `q` (symmetric) and `-q⁻¹` (antisymmetric):

      σᵢ eᵢ = eᵢ₊₁,   σᵢ eᵢ₊₁ = eᵢ + h·eᵢ₊₁,   σᵢ eⱼ = q·eⱼ (j ∉ {i, i+1}),

  with `h = q - q⁻¹`. The translation by one site is `T = σ₀σ₁`.

  **The photon** is the ruled form (owner ruling 2026-11-20, `def:photon`):

      γ(φ₀, φ₁, φ₀₁) = 1 + φ₀·σ₀ + φ₁·σ₁ + φ₀₁·σ₀σ₁⁻¹.

  **Collisions.** An elastic collision is conjugation `ψ ↦ γ ψ γ⁻¹` of the
  crystal's state operator `ψ`, as in `def:probe-increment` (`QOU.Core.Intent`),
  where an observation acts by conjugation. An absorption is `x ↦ γ x` on a
  state vector.

  **The observable** is the trace `tr ψ`. For a diagonal state with site
  occupations `n₀, n₁, n₂` it is the total occupation `n₀ + n₁ + n₂`.

  **Results** (all sorry-free; no measured value enters any statement):

  * `zeroMode = (1, q, q²)` is a common eigenvector of `σ₀`, `σ₁` and of every
    photon, with eigenvalue `c(γ) = 1 + q φ₀ + q φ₁ + φ₀₁`
    (`photon_mulVec_zeroMode`). Its shape, amplitude `q^j` at site `j`, is
    untouched by every photon.
  * The hidden invariant `𝓘(ψ) = tr(N ψ)`, with `N = v vᵀ` for `v = zeroMode`,
    is preserved by every elastic photon collision (`hidden_collision_invariant`),
    exactly, to all orders.
  * It is not a function of the observable (`hidden_not_observable`): on
    diagonal states it is `n₀ + q² n₁ + q⁴ n₂`, and
    `𝓘 − tr = h · (q n₁ + q(1 + q²) n₂)` (`hidden_sub_observable_diagonal`).
    The structure the observable misses starts at order `h¹` and reaches `h²`
    on three sites.
  * The energy bound: a photon whose character `c(γ)` vanishes annihilates the
    coherent mode and admits no inverse, so it defines no elastic collision
    (`no_elastic_collision_of_character_zero`). Below the bound, in the
    truncated tower (`h` nilpotent) every photon with couplings in `h·R` is
    invertible (`photon_isUnit_of_small`).
  * Resonance: `T v = q² v` and `(T − q²)(T² + T + 1) = 0`. The zero mode's
    Bloch phase `q²` coincides with a band momentum exactly when
    `d = 1 + q² + q⁴ = 0`, and then `N² = 0`: the coherent mode becomes null
    and no longer splits off (`resonance_iff`, `N_sq_eq_zero_of_resonance`).
  * Lattice momentum within the band is NOT conserved by the photon:
    `vertex_not_commute_translation` (honest negative, at `q = 2` over `ℚ`).
-/
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Trace
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

set_option linter.unusedSimpArgs false
set_option linter.unnecessarySeqFocus false

namespace QOU.Observations.CrystalPhotonCollision

open Finset

variable {R : Type*} [CommRing R] (q qi : R)

/-! ## Operators from kernels

A coordinate kernel `M : m → n → R` gives the operator `kop M : (n → R) →ₗ[R] (m → R)`;
`ent X i j` reads an entry back. -/

section Kernel

set_option linter.unusedSectionVars false

variable {m n p m' n' : Type*} [Fintype n] [Fintype p] [Fintype n']

/-- The operator with kernel `M`: `(kop M v) a = Σ_b M a b · v b`. -/
def kop (M : m → n → R) : (n → R) →ₗ[R] (m → R) :=
  LinearMap.pi fun a => ∑ b, M a b • LinearMap.proj b

theorem kop_apply (M : m → n → R) (v : n → R) (a : m) : kop M v a = ∑ b, M a b * v b := by
  simp [kop, LinearMap.sum_apply]

variable [DecidableEq n] [DecidableEq p] [DecidableEq n']

/-- The `(i, j)` entry of an operator on coordinate spaces: the `i`-th coordinate of `X eⱼ`. -/
def ent (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) : R := X (Pi.single j 1) i

theorem ent_kop (M : m → n → R) (i : m) (j : n) : ent (kop M) i j = M i j := by
  simp [ent, kop_apply, Pi.single_apply]

theorem single_eq_smul (k : n) (c : R) :
    (Pi.single k c : n → R) = c • (Pi.single k (1 : R) : n → R) := by
  ext i; simp [Pi.single_apply]

/-- Every operator is the operator of its entries. -/
theorem apply_eq_sum (X : (n → R) →ₗ[R] (m → R)) (v : n → R) (i : m) :
    X v i = ∑ k, ent X i k * v k := by
  conv_lhs => rw [← Finset.univ_sum_single v, map_sum]
  rw [Finset.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [single_eq_smul, LinearMap.map_smul, Pi.smul_apply, smul_eq_mul, mul_comm, ent]

/-- Two operators with the same entries are equal. -/
theorem ext_ent {X Y : (n → R) →ₗ[R] (m → R)} (h : ∀ i j, ent X i j = ent Y i j) : X = Y :=
  LinearMap.ext fun v => funext fun i => by rw [apply_eq_sum, apply_eq_sum]; simp only [h]

theorem ent_comp (X : (n → R) →ₗ[R] (m → R)) (Y : (p → R) →ₗ[R] (n → R)) (i : m) (j : p) :
    ent (X ∘ₗ Y) i j = ∑ k, ent X i k * ent Y k j := by
  rw [ent, LinearMap.comp_apply, apply_eq_sum]; rfl

theorem ent_add (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X + Y) i j = ent X i j + ent Y i j := rfl

theorem ent_sub (X Y : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (X - Y) i j = ent X i j - ent Y i j := rfl

theorem ent_neg (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (-X) i j = -ent X i j := rfl

theorem ent_smul (c : R) (X : (n → R) →ₗ[R] (m → R)) (i : m) (j : n) :
    ent (c • X) i j = c * ent X i j := rfl

theorem ent_zero (i : m) (j : n) : ent (0 : (n → R) →ₗ[R] (m → R)) i j = 0 := rfl

theorem ent_one (i j : n) : ent (1 : Module.End R (n → R)) i j = if i = j then 1 else 0 := by
  simp [ent, Pi.single_apply]

theorem ent_mul (X Y : Module.End R (n → R)) (i j : n) :
    ent (X * Y) i j = ∑ k, ent X i k * ent Y k j :=
  ent_comp X Y i j

/-- The trace is the sum of the diagonal entries. -/
theorem trace_eq_sum (X : Module.End R (n → R)) : LinearMap.trace R _ X = ∑ i, ent X i i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R n), LinearMap.toMatrix_eq_toMatrix']
  change ∑ i, LinearMap.toMatrix' X i i = _
  refine Finset.sum_congr rfl fun i _ => ?_
  have hs : (fun j' => if j' = i then (1 : R) else 0) = Pi.single i 1 := by
    funext j; simp [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, ent, hs]

end Kernel


/-- First generator on the three-site crystal. -/
def sig0 : Module.End R (Fin 3 → R) := kop ![![0, 1, 0], ![1, q - qi, 0], ![0, 0, q]]

/-- Second generator on the three-site crystal. -/
def sig1 : Module.End R (Fin 3 → R) := kop ![![q, 0, 0], ![0, 0, 1], ![0, 1, q - qi]]

/-- The inverse of `σ₁`, from the quadratic relation `σ(σ − h) = 1`. -/
def sig1inv : Module.End R (Fin 3 → R) := sig1 q qi - (q - qi) • (1 : Module.End R (Fin 3 → R))

/-- The chiral vertex `σ₀σ₁⁻¹`. -/
def vertex : Module.End R (Fin 3 → R) := sig0 q qi * sig1inv q qi

/-- The photon `γ(φ₀, φ₁, φ₀₁) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` acting on the crystal. -/
def photon (φ₀ φ₁ φ₀₁ : R) : Module.End R (Fin 3 → R) :=
  1 + φ₀ • sig0 q qi + φ₁ • sig1 q qi + φ₀₁ • vertex q qi

/-- The translation by one lattice site, `T = σ₀σ₁`. -/
def translation : Module.End R (Fin 3 → R) := sig0 q qi * sig1 q qi

/-- The coherent zero mode: amplitude `q^j` at site `j`. -/
def zeroMode : Fin 3 → R := ![1, q, q ^ 2]

/-- The rank-one operator `N = v vᵀ` on the zero mode. -/
def N : Module.End R (Fin 3 → R) := kop fun i j => zeroMode q i * zeroMode q j

/-- The photon's character on the zero mode. -/
def character (φ₀ φ₁ φ₀₁ : R) : R := 1 + q * φ₀ + q * φ₁ + φ₀₁

/-- The observable: the trace of the state operator. -/
noncomputable def observable (ψ : Module.End R (Fin 3 → R)) : R := LinearMap.trace R _ ψ

/-- The hidden invariant `𝓘(ψ) = tr(N ψ)`. -/
noncomputable def hidden (ψ : Module.End R (Fin 3 → R)) : R := LinearMap.trace R _ (N q * ψ)

/-- The diagonal operator with entries `n`. -/
def diagonal (n : Fin 3 → R) : Module.End R (Fin 3 → R) := kop fun i j => if i = j then n i else 0

/-- The resonance discriminant `d = 1 + q² + q⁴ = vᵀ v`. -/
def disc : R := 1 + q ^ 2 + q ^ 4

variable {q qi}

section Hecke

variable (hq : q * qi = 1)
include hq

theorem sig0_sq : sig0 q qi * sig0 q qi = (q - qi) • sig0 q qi + 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig0, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> grind

theorem sig1_sq : sig1 q qi * sig1 q qi = (q - qi) • sig1 q qi + 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> grind

theorem braid :
    sig0 q qi * sig1 q qi * sig0 q qi = sig1 q qi * sig0 q qi * sig1 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> grind

theorem sig1_mul_sig1inv : sig1 q qi * sig1inv q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig1inv, ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_add, Fin.sum_univ_three] <;> grind

theorem sig1inv_mul_sig1 : sig1inv q qi * sig1 q qi = 1 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig1inv, ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_add, Fin.sum_univ_three] <;> grind

/-! ### The coherent zero mode is a common eigenvector of every photon -/

theorem sig0_mulVec_zeroMode : sig0 q qi (zeroMode q) = q • zeroMode q := by
  ext i; fin_cases i <;>
    simp [sig0, zeroMode, kop_apply, Fin.sum_univ_three] <;> grind

theorem sig1_mulVec_zeroMode : sig1 q qi (zeroMode q) = q • zeroMode q := by
  ext i; fin_cases i <;>
    simp [sig1, zeroMode, kop_apply, Fin.sum_univ_three] <;> grind

theorem sig1inv_mulVec_zeroMode : sig1inv q qi (zeroMode q) = qi • zeroMode q := by
  rw [sig1inv, LinearMap.sub_apply, sig1_mulVec_zeroMode hq, LinearMap.smul_apply,
    Module.End.one_apply, ← sub_smul]
  congr 1; ring

theorem vertex_mulVec_zeroMode : vertex q qi (zeroMode q) = zeroMode q := by
  rw [vertex, Module.End.mul_apply, sig1inv_mulVec_zeroMode hq, LinearMap.map_smul,
    sig0_mulVec_zeroMode hq, smul_smul, mul_comm, hq, one_smul]

/-- **Every photon preserves the shape of the coherent zero mode**: it only
rescales it by the character `c(γ) = 1 + qφ₀ + qφ₁ + φ₀₁`. -/
theorem photon_mulVec_zeroMode (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ (zeroMode q) = character q φ₀ φ₁ φ₀₁ • zeroMode q := by
  simp only [photon, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply,
    sig0_mulVec_zeroMode hq, sig1_mulVec_zeroMode hq, vertex_mulVec_zeroMode hq,
    smul_smul, character, add_smul, one_smul]
  ring_nf

/-- The dual statement: the zero-mode amplitude `vᵀ x` of any state `x` is
multiplied by `c(γ)` under absorption, whatever `x` is. -/
theorem zeroMode_dot_photon (φ₀ φ₁ φ₀₁ : R) (x : Fin 3 → R) :
    zeroMode q ⬝ᵥ (photon q qi φ₀ φ₁ φ₀₁ x) =
      character q φ₀ φ₁ φ₀₁ * (zeroMode q ⬝ᵥ x) := by
  have h0 : ∀ y, zeroMode q ⬝ᵥ sig0 q qi y = q * (zeroMode q ⬝ᵥ y) := fun y => by
    simp [sig0, zeroMode, kop_apply, dotProduct, Fin.sum_univ_three]; grind
  have h1 : ∀ y, zeroMode q ⬝ᵥ sig1 q qi y = q * (zeroMode q ⬝ᵥ y) := fun y => by
    simp [sig1, zeroMode, kop_apply, dotProduct, Fin.sum_univ_three]; grind
  have h1i : ∀ y, zeroMode q ⬝ᵥ sig1inv q qi y = qi * (zeroMode q ⬝ᵥ y) := fun y => by
    rw [sig1inv, LinearMap.sub_apply, dotProduct_sub, h1, LinearMap.smul_apply,
      Module.End.one_apply, dotProduct_smul, smul_eq_mul]
    ring
  have hv : ∀ y, zeroMode q ⬝ᵥ vertex q qi y = zeroMode q ⬝ᵥ y := fun y => by
    rw [vertex, Module.End.mul_apply, h0, h1i, ← mul_assoc, hq, one_mul]
  simp only [photon, LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply,
    dotProduct_add, dotProduct_smul, smul_eq_mul, h0, h1, hv, character]
  ring

/-! ### The hidden invariant -/

theorem sig0_comm_N : sig0 q qi * N q = N q * sig0 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig0, N, zeroMode, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> grind

theorem sig1_comm_N : sig1 q qi * N q = N q * sig1 q qi := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [sig1, N, zeroMode, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> grind

theorem photon_comm_N (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ * N q = N q * photon q qi φ₀ φ₁ φ₀₁ := by
  have h1 : sig1inv q qi * N q = N q * sig1inv q qi := by
    simp only [sig1inv, sub_mul, mul_sub, sig1_comm_N hq, smul_mul_assoc,
      mul_smul_comm, one_mul, mul_one]
  have hv : vertex q qi * N q = N q * vertex q qi := by
    rw [vertex, mul_assoc, h1, ← mul_assoc, sig0_comm_N hq, mul_assoc]
  simp only [photon, add_mul, mul_add, one_mul, mul_one,
    smul_mul_assoc, mul_smul_comm, sig0_comm_N hq, sig1_comm_N hq, hv]

end Hecke

/-- Conjugation by any unit commuting with `N` preserves `tr(N ψ)`. -/
theorem hidden_conj_invariant (u ui ψ : Module.End R (Fin 3 → R))
    (hu : ui * u = 1) (hc : u * N q = N q * u) :
    hidden q (u * ψ * ui) = hidden q ψ := by
  unfold hidden
  simp only [← mul_assoc]
  rw [← hc, LinearMap.trace_mul_comm R]
  simp only [← mul_assoc]
  rw [hu, one_mul]

/-- The observable is also preserved by conjugation. -/
theorem observable_conj_invariant (u ui ψ : Module.End R (Fin 3 → R)) (hu : ui * u = 1) :
    observable (u * ψ * ui) = observable ψ := by
  unfold observable
  rw [LinearMap.trace_mul_comm R, ← mul_assoc, hu, one_mul]

/-- **Main theorem.** Every elastic photon collision `ψ ↦ γ ψ γ⁻¹` preserves the
hidden invariant `tr(N ψ)`, exactly, for every coupling and every state. -/
theorem hidden_collision_invariant (hq : q * qi = 1) (φ₀ φ₁ φ₀₁ : R)
    (γinv ψ : Module.End R (Fin 3 → R)) (hγ : γinv * photon q qi φ₀ φ₁ φ₀₁ = 1) :
    hidden q (photon q qi φ₀ φ₁ φ₀₁ * ψ * γinv) = hidden q ψ :=
  hidden_conj_invariant _ _ _ hγ (photon_comm_N hq φ₀ φ₁ φ₀₁)

/-- On a diagonal state (site occupations `n`), the hidden invariant is the
`q²`-weighted occupation `n₀ + q² n₁ + q⁴ n₂`. -/
theorem hidden_diagonal (n : Fin 3 → R) :
    hidden q (diagonal n) = n 0 + q ^ 2 * n 1 + q ^ 4 * n 2 := by
  simp [hidden, N, zeroMode, diagonal, trace_eq_sum, ent_mul, ent_kop, Fin.sum_univ_three]
  ring

theorem observable_diagonal (n : Fin 3 → R) :
    observable (diagonal n) = n 0 + n 1 + n 2 := by
  simp [observable, diagonal, trace_eq_sum, ent_kop, Fin.sum_univ_three]

/-- **The hidden part lives at order `h¹` and above.** -/
theorem hidden_sub_observable_diagonal (hq : q * qi = 1) (n : Fin 3 → R) :
    hidden q (diagonal n) - observable (diagonal n) =
      (q - qi) * (q * n 1 + q * (1 + q ^ 2) * n 2) := by
  rw [hidden_diagonal, observable_diagonal]
  linear_combination (n 1 + (1 + q ^ 2) * n 2) * hq

/-- **The hidden invariant is not a function of the observable.** One
excitation on site 0 and one on site 1 have the same observable but hidden
invariants `1` and `q²`. -/
theorem hidden_not_observable (hq2 : q ^ 2 ≠ 1) :
    observable (diagonal (![1, 0, 0] : Fin 3 → R)) =
        observable (diagonal (![0, 1, 0] : Fin 3 → R)) ∧
      hidden q (diagonal (![1, 0, 0] : Fin 3 → R)) ≠
        hidden q (diagonal (![0, 1, 0] : Fin 3 → R)) := by
  refine ⟨by simp [observable_diagonal], ?_⟩
  rw [hidden_diagonal, hidden_diagonal]
  simpa [eq_comm] using hq2

/-! ### The energy bound -/

/-- A photon with vanishing character annihilates the coherent mode. -/
theorem photon_kills_zeroMode (hq : q * qi = 1) {φ₀ φ₁ φ₀₁ : R}
    (h0 : character q φ₀ φ₁ φ₀₁ = 0) :
    photon q qi φ₀ φ₁ φ₀₁ (zeroMode q) = 0 := by
  rw [photon_mulVec_zeroMode hq, h0, zero_smul]

/-- **Above the bound there is no elastic collision**: a photon with vanishing
character has no left inverse. -/
theorem no_elastic_collision_of_character_zero [Nontrivial R] (hq : q * qi = 1)
    {φ₀ φ₁ φ₀₁ : R} (h0 : character q φ₀ φ₁ φ₀₁ = 0) :
    ¬ ∃ γinv : Module.End R (Fin 3 → R), γinv * photon q qi φ₀ φ₁ φ₀₁ = 1 := by
  rintro ⟨γinv, hγ⟩
  have h := congrArg (fun T => T (zeroMode q)) hγ
  simp only [Module.End.mul_apply, photon_kills_zeroMode hq h0, map_zero,
    Module.End.one_apply] at h
  have := congrFun h 0
  simp [zeroMode] at this

/-- The worked threshold: the pure-vertex photon `γ(0, 0, −1)` has character 0. -/
theorem threshold_example : character q 0 0 (-1 : R) = 0 := by
  simp [character]

/-- **Below the bound, in the truncated tower, every photon is invertible**:
if `h^M = 0` and the couplings are `h`-small, `γ` is a unit. -/
theorem photon_isUnit_of_small (M : ℕ) (hM : (q - qi) ^ M = 0) (c₀ c₁ c₀₁ : R) :
    IsUnit (photon q qi ((q - qi) * c₀) ((q - qi) * c₁) ((q - qi) * c₀₁)) := by
  set Y : Module.End R (Fin 3 → R) := c₀ • sig0 q qi + c₁ • sig1 q qi + c₀₁ • vertex q qi
  have hY : photon q qi ((q - qi) * c₀) ((q - qi) * c₁) ((q - qi) * c₀₁) =
      1 + (q - qi) • Y := by
    simp only [photon, Y, smul_add, smul_smul, add_assoc]
  have hnil : IsNilpotent ((q - qi) • Y) := ⟨M, by rw [smul_pow, hM, zero_smul]⟩
  rw [hY]
  exact hnil.isUnit_one_add

/-! ### Resonance -/

section Resonance

variable (hq : q * qi = 1)
include hq

theorem translation_mulVec_zeroMode :
    translation q qi (zeroMode q) = q ^ 2 • zeroMode q := by
  rw [translation, Module.End.mul_apply, sig1_mulVec_zeroMode hq, LinearMap.map_smul,
    sig0_mulVec_zeroMode hq, smul_smul, sq]

/-- The translation's minimal polynomial: Bloch phase `q²` on the zero mode,
and the band momenta are the roots of `x² + x + 1`. -/
theorem translation_minpoly :
    (translation q qi - q ^ 2 • 1) *
        (translation q qi * translation q qi + translation q qi + 1) = 0 := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [translation, sig0, sig1, ent_mul, ent_kop, ent_sub, ent_smul, ent_one, ent_add, ent_zero, Fin.sum_univ_three] <;> grind

end Resonance

/-- `N² = d · N`, with `d = 1 + q² + q⁴`. -/
theorem N_mul_self : N q * N q = disc q • N q := by
  refine ext_ent fun i j => ?_; fin_cases i <;> fin_cases j <;>
    simp [N, disc, zeroMode, ent_mul, ent_kop, ent_smul, ent_add, ent_one, Fin.sum_univ_three] <;> ring

/-- **Resonance**: the zero mode's Bloch phase `q²` is a band momentum (a root of
`x² + x + 1`) exactly when `d = 0`. -/
theorem resonance_iff : (q ^ 2) ^ 2 + q ^ 2 + 1 = 0 ↔ disc q = 0 := by
  unfold disc
  constructor <;> intro h <;> linear_combination h

/-- At resonance the coherent mode is null: `N² = 0`. -/
theorem N_sq_eq_zero_of_resonance (h : disc q = 0) : N q * N q = 0 := by
  rw [N_mul_self, h, zero_smul]

/-- The Borromean core `V³ = γ(0,0,qh)·γ(0,0,−q⁻¹h)` acts trivially on the coherent
mode: the two photons' characters are `q²` and `q⁻²`. -/
theorem borromean_pair_character (hq : q * qi = 1) :
    character q 0 0 (q * (q - qi)) * character q 0 0 (-(qi * (q - qi))) = 1 := by
  simp only [character, mul_zero, add_zero]
  linear_combination (-(q - qi) ^ 2) * hq

/-! ### Honest negative: the photon does not conserve band momentum -/

/-- The chiral vertex does not commute with the lattice translation (at `q = 2`
over `ℚ`), so lattice momentum within the band is not conserved by photons;
only the zero-mode/band split is. -/
theorem vertex_not_commute_translation :
    vertex (2 : ℚ) (1 / 2) * translation 2 (1 / 2) ≠
      translation 2 (1 / 2) * vertex (2 : ℚ) (1 / 2) := by
  intro h
  have := congrArg (fun T => ent T 0 0) h
  simp [vertex, translation, sig0, sig1, sig1inv, ent_mul, ent_kop, ent_sub, ent_smul,
    ent_one, Fin.sum_univ_three] at this
  norm_num at this

/-- **`prop:crystal-photon-collision-invariant`, parts 1–5.** Over a commutative
ring with `q * qi = 1`:
1. every photon has the zero mode `v = (1, q, q²)` as an eigenvector with
   eigenvalue `c(γ)`;
2. every elastic collision `ψ ↦ γ ψ γ⁻¹` preserves `𝓘 = tr(N ψ)`;
3. on diagonal states `𝓘 − tr ψ = h (q n₁ + q(1 + q²) n₂)`, and if `q² ≠ 1`
   two states with equal trace have different `𝓘`;
4. a photon with `c(γ) = 0` has no left inverse (when `R` is nontrivial), and
   if `h^M = 0` every photon with couplings in `hR` is a unit;
5. `T v = q² v`, `(T − q²)(T² + T + 1) = 0`, `q²` is a root of `t² + t + 1`
   iff `1 + q² + q⁴ = 0`, and then `N² = 0`. -/
theorem crystal_photon_collision_invariant [Nontrivial R] (hq : q * qi = 1) :
    (∀ φ₀ φ₁ φ₀₁ : R,
      photon q qi φ₀ φ₁ φ₀₁ (zeroMode q) = character q φ₀ φ₁ φ₀₁ • zeroMode q) ∧
    (∀ (φ₀ φ₁ φ₀₁ : R) (γinv ψ : Module.End R (Fin 3 → R)),
      γinv * photon q qi φ₀ φ₁ φ₀₁ = 1 →
        hidden q (photon q qi φ₀ φ₁ φ₀₁ * ψ * γinv) = hidden q ψ) ∧
    ((∀ n : Fin 3 → R, hidden q (diagonal n) - observable (diagonal n) =
        (q - qi) * (q * n 1 + q * (1 + q ^ 2) * n 2)) ∧
      (q ^ 2 ≠ 1 →
        observable (diagonal (![1, 0, 0] : Fin 3 → R)) =
            observable (diagonal (![0, 1, 0] : Fin 3 → R)) ∧
          hidden q (diagonal (![1, 0, 0] : Fin 3 → R)) ≠
            hidden q (diagonal (![0, 1, 0] : Fin 3 → R)))) ∧
    ((∀ φ₀ φ₁ φ₀₁ : R, character q φ₀ φ₁ φ₀₁ = 0 →
        ¬ ∃ γinv : Module.End R (Fin 3 → R), γinv * photon q qi φ₀ φ₁ φ₀₁ = 1) ∧
      (∀ (M : ℕ), (q - qi) ^ M = 0 → ∀ c₀ c₁ c₀₁ : R,
        IsUnit (photon q qi ((q - qi) * c₀) ((q - qi) * c₁) ((q - qi) * c₀₁)))) ∧
    (translation q qi (zeroMode q) = q ^ 2 • zeroMode q ∧
      (translation q qi - q ^ 2 • 1) *
        (translation q qi * translation q qi + translation q qi + 1) = 0 ∧
      ((q ^ 2) ^ 2 + q ^ 2 + 1 = 0 ↔ disc q = 0) ∧
      (disc q = 0 → N q * N q = 0)) :=
  ⟨photon_mulVec_zeroMode hq,
   fun φ₀ φ₁ φ₀₁ γinv ψ hγ => hidden_collision_invariant hq φ₀ φ₁ φ₀₁ γinv ψ hγ,
   ⟨hidden_sub_observable_diagonal hq, hidden_not_observable⟩,
   ⟨fun _ _ _ h0 => no_elastic_collision_of_character_zero hq h0,
    fun M hM c₀ c₁ c₀₁ => photon_isUnit_of_small M hM c₀ c₁ c₀₁⟩,
   translation_mulVec_zeroMode hq, translation_minpoly hq, resonance_iff,
   N_sq_eq_zero_of_resonance⟩

end QOU.Observations.CrystalPhotonCollision
