import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Positivity

/-!
# A Markov Hecke carrier on a closed surface sits at q = 1 (route B* item (iv), carrier (3))

Audit: `docs/audits/2026-11-30-qns-nu-q-b-star-iv-multispecies.md` §9 (pre-registration)
and §10 (results). Exact companion: `computations/qns_nu_q_b_star_surface_braid_probe.py`.

A Markov carrier represents each generator as a positive scalar times a
column-stochastic matrix. The row vector `1ᵀ` is then a common left eigenvector, and
the eigenvalue map is a group homomorphism `χ : G →* Kˣ` with positive values
(`K` the ordered field of matrix entries). The
Hecke crossing is `σ = q·T`, with `T` stochastic, so `χ σ = q`.

This file proves the pure-group steps:

* `chi_conj`: conjugate elements have the same character value. The braid relation
  makes adjacent crossings conjugate, so every `σᵢ` has `χ σᵢ = q`
  (`chi_braid_eq`).
* `chi_commutator`: a commutator maps to `1`.
* `torus_forces_one`: if a positive power `σ ^ k` equals a commutator `[a, b]`, then
  `χ σ = 1`, provided `χ σ > 0`.

On the torus, the boundary-word relation of `B_n(T²)` identifies `[a, b⁻¹]` with the
strand encircling the other `n − 1` strands. That element is `σ₁ ⋯ σ_{n−1}² ⋯ σ₁`, and
its character value is `q ^ (2(n−1))`. The presentation is Bellingeri 2004, cited
from its record and not formalised here. It enters as the hypothesis `hrel`.
Nothing here selects a value of `ν_q`.

Base ring (§7c): the character lemmas hold for units of any commutative ring `K`;
`torus_forces_one` needs `K` ordered. No `ℝ`.
-/

namespace QOU.FluidDynamics.SurfaceBraidMarkovCharacter

variable {G : Type*} [Group G] {K : Type*} [CommRing K]

theorem chi_conj (χ : G →* Kˣ) (g x : G) : χ (g * x * g⁻¹) = χ x := by
  simp [map_mul, map_inv]

theorem chi_commutator (χ : G →* Kˣ) (a b : G) : χ (a * b * a⁻¹ * b⁻¹) = 1 := by
  simp [map_mul, map_inv]

/-- The braid relation `s t s = t s t` makes `s` and `t` conjugate, so they have the
same character value. -/
theorem chi_braid_eq (χ : G →* Kˣ) (s t : G) (h : s * t * s = t * s * t) : χ s = χ t := by
  have h' := congrArg χ h
  simp only [map_mul] at h'
  have : χ s * χ t * χ s = χ s * χ t * χ t := by
    rw [h', mul_comm (χ t) (χ s)]
  exact mul_left_cancel this

theorem torus_forces_one [LinearOrder K] [IsStrictOrderedRing K] (χ : G →* Kˣ) (σ a b : G) (k : ℕ) (hk : k ≠ 0)
    (hrel : σ ^ k = a * b * a⁻¹ * b⁻¹) (hpos : 0 < ((χ σ : Kˣ) : K)) :
    ((χ σ : Kˣ) : K) = 1 := by
  have h1 : χ σ ^ k = 1 := by
    rw [← map_pow, hrel, chi_commutator]
  have h2 : ((χ σ : Kˣ) : K) ^ k = 1 := by
    have := congrArg (fun u : Kˣ => (u : K)) h1
    simpa using this
  exact (pow_eq_one_iff_of_nonneg hpos.le hk).mp h2

end QOU.FluidDynamics.SurfaceBraidMarkovCharacter
