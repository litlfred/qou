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
  crystal's state operator `ψ`, as in `def:observation` (`QOU.Core.Intent`),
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
import Mathlib.RingTheory.Nilpotent.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

namespace QOU.Observations.CrystalPhotonCollision

open Matrix

variable {R : Type*} [CommRing R] (q qi : R)

/-- First generator on the three-site crystal. -/
def sig0 : Matrix (Fin 3) (Fin 3) R := !![0, 1, 0; 1, q - qi, 0; 0, 0, q]

/-- Second generator on the three-site crystal. -/
def sig1 : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, 0, 1; 0, 1, q - qi]

/-- The inverse of `σ₁`, from the quadratic relation `σ(σ − h) = 1`. -/
def sig1inv : Matrix (Fin 3) (Fin 3) R := sig1 q qi - (q - qi) • (1 : Matrix (Fin 3) (Fin 3) R)

/-- The chiral vertex `σ₀σ₁⁻¹`. -/
def vertex : Matrix (Fin 3) (Fin 3) R := sig0 q qi * sig1inv q qi

/-- The photon `γ(φ₀, φ₁, φ₀₁) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` acting on the crystal. -/
def photon (φ₀ φ₁ φ₀₁ : R) : Matrix (Fin 3) (Fin 3) R :=
  1 + φ₀ • sig0 q qi + φ₁ • sig1 q qi + φ₀₁ • vertex q qi

/-- The translation by one lattice site, `T = σ₀σ₁`. -/
def translation : Matrix (Fin 3) (Fin 3) R := sig0 q qi * sig1 q qi

/-- The coherent zero mode: amplitude `q^j` at site `j`. -/
def zeroMode : Fin 3 → R := ![1, q, q ^ 2]

/-- The rank-one operator `N = v vᵀ` on the zero mode. -/
def N : Matrix (Fin 3) (Fin 3) R := vecMulVec (zeroMode q) (zeroMode q)

/-- The photon's character on the zero mode. -/
def character (φ₀ φ₁ φ₀₁ : R) : R := 1 + q * φ₀ + q * φ₁ + φ₀₁

/-- The observable: the trace of the state operator. -/
def observable (ψ : Matrix (Fin 3) (Fin 3) R) : R := ψ.trace

/-- The hidden invariant `𝓘(ψ) = tr(N ψ)`. -/
def hidden (ψ : Matrix (Fin 3) (Fin 3) R) : R := (N q * ψ).trace

/-- The resonance discriminant `d = 1 + q² + q⁴ = vᵀ v`. -/
def disc : R := 1 + q ^ 2 + q ^ 4

variable {q qi}

section Hecke

variable (hq : q * qi = 1)
include hq

theorem sig0_sq : sig0 q qi * sig0 q qi = (q - qi) • sig0 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig0, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem sig1_sq : sig1 q qi * sig1 q qi = (q - qi) • sig1 q qi + 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem braid :
    sig0 q qi * sig1 q qi * sig0 q qi = sig1 q qi * sig0 q qi * sig1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig0, sig1, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem sig1_mul_sig1inv : sig1 q qi * sig1inv q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig1inv, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;> grind

theorem sig1inv_mul_sig1 : sig1inv q qi * sig1 q qi = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, sig1inv, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;> grind

/-! ### The coherent zero mode is a common eigenvector of every photon -/

theorem sig0_mulVec_zeroMode : sig0 q qi *ᵥ zeroMode q = q • zeroMode q := by
  ext i; fin_cases i <;>
    simp [sig0, zeroMode, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> grind

theorem sig1_mulVec_zeroMode : sig1 q qi *ᵥ zeroMode q = q • zeroMode q := by
  ext i; fin_cases i <;>
    simp [sig1, zeroMode, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;> grind

theorem sig1inv_mulVec_zeroMode : sig1inv q qi *ᵥ zeroMode q = qi • zeroMode q := by
  rw [sig1inv, Matrix.sub_mulVec, sig1_mulVec_zeroMode hq, Matrix.smul_mulVec,
    Matrix.one_mulVec, ← sub_smul]
  congr 1; ring

theorem vertex_mulVec_zeroMode : vertex q qi *ᵥ zeroMode q = zeroMode q := by
  rw [vertex, ← Matrix.mulVec_mulVec, sig1inv_mulVec_zeroMode hq, Matrix.mulVec_smul,
    sig0_mulVec_zeroMode hq, smul_smul, mul_comm, hq, one_smul]

/-- **Every photon preserves the shape of the coherent zero mode**: it only
rescales it by the character `c(γ) = 1 + qφ₀ + qφ₁ + φ₀₁`. -/
theorem photon_mulVec_zeroMode (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ *ᵥ zeroMode q = character q φ₀ φ₁ φ₀₁ • zeroMode q := by
  simp only [photon, Matrix.add_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec,
    sig0_mulVec_zeroMode hq, sig1_mulVec_zeroMode hq, vertex_mulVec_zeroMode hq,
    smul_smul, character, add_smul, one_smul]
  ring_nf

/-- The dual statement: the zero-mode amplitude `vᵀ x` of any state `x` is
multiplied by `c(γ)` under absorption, whatever `x` is. -/
theorem zeroMode_dot_photon (φ₀ φ₁ φ₀₁ : R) (x : Fin 3 → R) :
    zeroMode q ⬝ᵥ (photon q qi φ₀ φ₁ φ₀₁ *ᵥ x) =
      character q φ₀ φ₁ φ₀₁ * (zeroMode q ⬝ᵥ x) := by
  have h0 : zeroMode q ᵥ* sig0 q qi = q • zeroMode q := by
    ext i; fin_cases i <;>
      simp [sig0, zeroMode, Matrix.vecMul, dotProduct, Fin.sum_univ_three] <;> grind
  have h1 : zeroMode q ᵥ* sig1 q qi = q • zeroMode q := by
    ext i; fin_cases i <;>
      simp [sig1, zeroMode, Matrix.vecMul, dotProduct, Fin.sum_univ_three] <;> grind
  have h1i : zeroMode q ᵥ* sig1inv q qi = qi • zeroMode q := by
    rw [sig1inv, Matrix.vecMul_sub, h1, Matrix.vecMul_smul, Matrix.vecMul_one, ← sub_smul]
    congr 1; ring
  have hv : zeroMode q ᵥ* vertex q qi = zeroMode q := by
    rw [vertex, ← Matrix.vecMul_vecMul, h0, Matrix.smul_vecMul, h1i, smul_smul, hq, one_smul]
  have hγ : zeroMode q ᵥ* photon q qi φ₀ φ₁ φ₀₁ = character q φ₀ φ₁ φ₀₁ • zeroMode q := by
    simp only [photon, Matrix.vecMul_add, Matrix.vecMul_one, Matrix.vecMul_smul, h0, h1, hv,
      smul_smul, character, add_smul, one_smul]
    ring_nf
  rw [Matrix.dotProduct_mulVec, hγ, smul_dotProduct, smul_eq_mul]

/-! ### The hidden invariant -/

theorem sig0_comm_N : sig0 q qi * N q = N q * sig0 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig0, N, zeroMode, vecMulVec, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem sig1_comm_N : sig1 q qi * N q = N q * sig1 q qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [sig1, N, zeroMode, vecMulVec, Matrix.mul_apply, Fin.sum_univ_three] <;> grind

theorem photon_comm_N (φ₀ φ₁ φ₀₁ : R) :
    photon q qi φ₀ φ₁ φ₀₁ * N q = N q * photon q qi φ₀ φ₁ φ₀₁ := by
  have h1 : sig1inv q qi * N q = N q * sig1inv q qi := by
    simp only [sig1inv, Matrix.sub_mul, Matrix.mul_sub, sig1_comm_N hq, Matrix.smul_mul,
      Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one]
  have hv : vertex q qi * N q = N q * vertex q qi := by
    rw [vertex, Matrix.mul_assoc, h1, ← Matrix.mul_assoc, sig0_comm_N hq, Matrix.mul_assoc]
  simp only [photon, Matrix.add_mul, Matrix.mul_add, Matrix.one_mul, Matrix.mul_one,
    Matrix.smul_mul, Matrix.mul_smul, sig0_comm_N hq, sig1_comm_N hq, hv]

end Hecke

/-- Conjugation by any unit commuting with `N` preserves `tr(N ψ)`. -/
theorem hidden_conj_invariant (u ui ψ : Matrix (Fin 3) (Fin 3) R)
    (hu : ui * u = 1) (hc : u * N q = N q * u) :
    hidden q (u * ψ * ui) = hidden q ψ := by
  unfold hidden
  simp only [← Matrix.mul_assoc]
  rw [← hc, Matrix.trace_mul_comm]
  simp only [← Matrix.mul_assoc]
  rw [hu, Matrix.one_mul]

/-- The observable is also preserved by conjugation. -/
theorem observable_conj_invariant (u ui ψ : Matrix (Fin 3) (Fin 3) R) (hu : ui * u = 1) :
    observable (u * ψ * ui) = observable ψ := by
  unfold observable
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, hu, Matrix.one_mul]

/-- **Main theorem.** Every elastic photon collision `ψ ↦ γ ψ γ⁻¹` preserves the
hidden invariant `tr(N ψ)`, exactly, for every coupling and every state. -/
theorem hidden_collision_invariant (hq : q * qi = 1) (φ₀ φ₁ φ₀₁ : R)
    (γinv ψ : Matrix (Fin 3) (Fin 3) R) (hγ : γinv * photon q qi φ₀ φ₁ φ₀₁ = 1) :
    hidden q (photon q qi φ₀ φ₁ φ₀₁ * ψ * γinv) = hidden q ψ :=
  hidden_conj_invariant _ _ _ hγ (photon_comm_N hq φ₀ φ₁ φ₀₁)

/-- On a diagonal state (site occupations `n`), the hidden invariant is the
`q²`-weighted occupation `n₀ + q² n₁ + q⁴ n₂`. -/
theorem hidden_diagonal (n : Fin 3 → R) :
    hidden q (diagonal n) = n 0 + q ^ 2 * n 1 + q ^ 4 * n 2 := by
  simp [hidden, N, zeroMode, vecMulVec, Matrix.trace, Matrix.mul_apply, Fin.sum_univ_three,
    Matrix.diagonal_apply]
  ring

theorem observable_diagonal (n : Fin 3 → R) :
    observable (diagonal n) = n 0 + n 1 + n 2 := by
  simp [observable, Matrix.trace, Fin.sum_univ_three]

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
    photon q qi φ₀ φ₁ φ₀₁ *ᵥ zeroMode q = 0 := by
  rw [photon_mulVec_zeroMode hq, h0, zero_smul]

/-- **Above the bound there is no elastic collision**: a photon with vanishing
character has no left inverse. -/
theorem no_elastic_collision_of_character_zero [Nontrivial R] (hq : q * qi = 1)
    {φ₀ φ₁ φ₀₁ : R} (h0 : character q φ₀ φ₁ φ₀₁ = 0) :
    ¬ ∃ γinv : Matrix (Fin 3) (Fin 3) R, γinv * photon q qi φ₀ φ₁ φ₀₁ = 1 := by
  rintro ⟨γinv, hγ⟩
  have h := congrArg (· *ᵥ zeroMode q) hγ
  simp only [← Matrix.mulVec_mulVec, photon_kills_zeroMode hq h0, Matrix.mulVec_zero,
    Matrix.one_mulVec] at h
  have := congrFun h 0
  simp [zeroMode] at this

/-- The worked threshold: the pure-vertex photon `γ(0, 0, −1)` has character 0. -/
theorem threshold_example : character q 0 0 (-1 : R) = 0 := by
  simp [character]

/-- **Below the bound, in the truncated tower, every photon is invertible**:
if `h^M = 0` and the couplings are `h`-small, `γ` is a unit. -/
theorem photon_isUnit_of_small (M : ℕ) (hM : (q - qi) ^ M = 0) (c₀ c₁ c₀₁ : R) :
    IsUnit (photon q qi ((q - qi) * c₀) ((q - qi) * c₁) ((q - qi) * c₀₁)) := by
  set Y : Matrix (Fin 3) (Fin 3) R := c₀ • sig0 q qi + c₁ • sig1 q qi + c₀₁ • vertex q qi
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
    translation q qi *ᵥ zeroMode q = q ^ 2 • zeroMode q := by
  rw [translation, ← Matrix.mulVec_mulVec, sig1_mulVec_zeroMode hq, Matrix.mulVec_smul,
    sig0_mulVec_zeroMode hq, smul_smul, sq]

/-- The translation's minimal polynomial: Bloch phase `q²` on the zero mode,
and the band momenta are the roots of `x² + x + 1`. -/
theorem translation_minpoly :
    (translation q qi - q ^ 2 • 1) *
        (translation q qi * translation q qi + translation q qi + 1) = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [translation, sig0, sig1, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply,
      Matrix.sub_apply] <;> grind

end Resonance

/-- `N² = d · N`, with `d = 1 + q² + q⁴`. -/
theorem N_mul_self : N q * N q = disc q • N q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [N, disc, zeroMode, vecMulVec, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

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
  have := congrFun (congrFun h 0) 0
  norm_num [vertex, translation, sig0, sig1, sig1inv, Matrix.mul_apply,
    Fin.sum_univ_three, Matrix.vecMul, dotProduct, Matrix.sub_apply, Matrix.one_apply,
    Matrix.cons_val_two, Matrix.cons_val_one, Matrix.cons_val_zero, Matrix.tail_cons,
    Matrix.head_cons] at this
  all_goals exact absurd this (by decide)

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
      photon q qi φ₀ φ₁ φ₀₁ *ᵥ zeroMode q = character q φ₀ φ₁ φ₀₁ • zeroMode q) ∧
    (∀ (φ₀ φ₁ φ₀₁ : R) (γinv ψ : Matrix (Fin 3) (Fin 3) R),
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
        ¬ ∃ γinv : Matrix (Fin 3) (Fin 3) R, γinv * photon q qi φ₀ φ₁ φ₀₁ = 1) ∧
      (∀ (M : ℕ), (q - qi) ^ M = 0 → ∀ c₀ c₁ c₀₁ : R,
        IsUnit (photon q qi ((q - qi) * c₀) ((q - qi) * c₁) ((q - qi) * c₀₁)))) ∧
    (translation q qi *ᵥ zeroMode q = q ^ 2 • zeroMode q ∧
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
