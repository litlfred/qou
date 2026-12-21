import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Group.Commute.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import MathlibExt.CategoryTheory.OddDiracCurvature

/-!
# QOU.Observations.TwistedCellDirac — a U(1) twist, its curvature, and g = 2

Paper block `prop:twisted-plaquette-curvature`; the joint form of
`prop:dirac-square-spin-factor` is in `PauliSpinFactor`.  Ring-first, no measured value.

The categorical Dirac operator takes any connection.  Its coordinate readings so far use the
uncharged one.  A U(1) twist puts a unit phase on every edge.  This file proves:

1. *Curvature of a twisted plaquette* (`plaquette_curvature`, `plaquette_flat_iff`): on a
   face whose boundary is a cycle of `k` edges with phases `u₀, …, u_{k−1}`, the twisted
   coboundary followed by the transported face map is multiplication by `H − 1`, where
   `H = u₀ ⋯ u_{k−1}` is the holonomy.  It vanishes for every cochain exactly when `H = 1`.
   With `MathlibExt.OddDirac.oddDirac_hodge_sq_curved`, `H − 1` is the curvature block of the
   square of the twisted cellular Dirac operator.
2. *Spin couples to curvature with factor 2* (`dirac_sq_clifford`, `dirac_sq_spin`): in any
   ring, if `γ₀, γ₁, γ₂` square to `1`, anticommute pairwise and commute with the covariant
   derivatives `∇₀, ∇₁, ∇₂`, then for `𝔇 = Σ γ_a ∇_a`
   `𝔇² = Σ ∇_a² + Σ_{a<b} γ_a γ_b F_ab`, `F_ab = ∇_a ∇_b − ∇_b ∇_a`.
   With the spin generators `Σ_ab = ½ γ_a γ_b`, this is `𝔇² = Σ ∇_a² + 2 Σ_{a<b} Σ_ab F_ab`:
   the curvature couples to spin with coefficient `2`.  Here the `2` enters through the
   definition `Σ_ab = ½ γ_a γ_b`.
3. *Orbital motion couples with factor 1* (`orbital_cross_term`): if `p_a` commutes with `x_b`
   for `a ≠ b` and the field components `B_c` are central, then for the doubled potential
   `A = B × x` the cross term of `Σ (p_a − A_a/2)²` is
   `Σ (p_a A_a + A_a p_a) = 2 B · L`, `L = x × p`.  Halved, it is `B · L`: coefficient `1`,
   which is `g_ℓ`.

Items 2 and 3 do not share one connection.  The statement that earns `g_s / g_ℓ = 2`, with one
covariant momentum, the curvature computed from the field, and `L` and `S` in one
normalisation, is `QOU.Observations.PauliSpinFactor.g_factor_statement`.
-/

namespace QOU.Observations.TwistedCellDirac

open Finset

/-! ## 1. Curvature of a twisted plaquette -/

section Plaquette

variable {R : Type*} [CommRing R]

/-- Transport along the first `i` edges of the boundary: `T_i = u₀ ⋯ u_{i−1}`. -/
def transport (u : ℕ → R) (i : ℕ) : R := ∏ j ∈ range i, u j

/-- **Curvature of a twisted plaquette.**  For a cochain `φ` on the vertices of a `k`-cycle
(`φ k = φ 0`), the transported sum of twisted edge differences
`Σ_{i<k} T_i (u_i φ_{i+1} − φ_i)` equals `(H − 1) φ₀`, `H = T_k` the holonomy. -/
theorem plaquette_curvature (u φ : ℕ → R) (k : ℕ) (hφ : φ k = φ 0) :
    ∑ i ∈ range k, transport u i * (u i * φ (i + 1) - φ i) = (transport u k - 1) * φ 0 := by
  have hterm : ∀ i, transport u i * (u i * φ (i + 1) - φ i)
      = transport u (i + 1) * φ (i + 1) - transport u i * φ i := by
    intro i; simp only [transport, prod_range_succ]; ring
  simp_rw [hterm]
  rw [sum_range_sub (fun i => transport u i * φ i) k, hφ]
  simp [transport]; ring

/-- **Flat exactly when the holonomy is trivial.**  The plaquette curvature vanishes on every
cochain iff `H = 1`. -/
theorem plaquette_flat_iff (u : ℕ → R) (k : ℕ) :
    (∀ φ : ℕ → R, φ k = φ 0 →
        ∑ i ∈ range k, transport u i * (u i * φ (i + 1) - φ i) = 0) ↔ transport u k = 1 := by
  constructor
  · intro h
    have := h (fun _ => 1) rfl
    rw [plaquette_curvature u (fun _ => 1) k rfl] at this
    linear_combination this
  · intro hH φ hφ
    rw [plaquette_curvature u φ k hφ, hH, sub_self, zero_mul]

end Plaquette

/-! ## 2. The square of a Clifford Dirac operator: spin couples to curvature with factor 2 -/

section Clifford

variable {A : Type*} [Ring A]

lemma clifford_term (g n : Fin 3 → A) (hc : ∀ a b, g a * n b = n b * g a) (a b : Fin 3) :
    g a * n a * (g b * n b) = g a * g b * (n a * n b) := by
  rw [mul_assoc, ← mul_assoc (n a), ← hc b a, mul_assoc, ← mul_assoc]

/-- **The square of `𝔇 = Σ γ_a ∇_a`.**  If the `γ_a` square to `1`, anticommute pairwise and
commute with the `∇_b`, then `𝔇² = Σ ∇_a² + Σ_{a<b} γ_a γ_b (∇_a ∇_b − ∇_b ∇_a)`. -/
theorem dirac_sq_clifford (g n : Fin 3 → A) (hg : ∀ a, g a * g a = 1)
    (hanti : ∀ a b, a ≠ b → g a * g b = -(g b * g a)) (hc : ∀ a b, g a * n b = n b * g a) :
    (∑ a, g a * n a) * (∑ a, g a * n a)
      = ∑ a, n a * n a
        + (g 0 * g 1 * (n 0 * n 1 - n 1 * n 0) + g 0 * g 2 * (n 0 * n 2 - n 2 * n 0)
          + g 1 * g 2 * (n 1 * n 2 - n 2 * n 1)) := by
  rw [sum_mul_sum]
  simp_rw [clifford_term g n hc]
  simp only [Fin.sum_univ_three, hg, one_mul]
  rw [hanti 1 0 (by decide), hanti 2 0 (by decide), hanti 2 1 (by decide)]
  noncomm_ring

/-- **Spin form: the coefficient is 2.**  With spin generators `Σ_ab`, `γ_a γ_b = 2 Σ_ab`,
`𝔇² = Σ ∇_a² + 2 (Σ₀₁ F₀₁ + Σ₀₂ F₀₂ + Σ₁₂ F₁₂)`. -/
theorem dirac_sq_spin (g n : Fin 3 → A) (S : Fin 3 → Fin 3 → A) (hg : ∀ a, g a * g a = 1)
    (hanti : ∀ a b, a ≠ b → g a * g b = -(g b * g a)) (hc : ∀ a b, g a * n b = n b * g a)
    (hS : ∀ a b, g a * g b = 2 * S a b) :
    (∑ a, g a * n a) * (∑ a, g a * n a)
      = ∑ a, n a * n a
        + 2 * (S 0 1 * (n 0 * n 1 - n 1 * n 0) + S 0 2 * (n 0 * n 2 - n 2 * n 0)
          + S 1 2 * (n 1 * n 2 - n 2 * n 1)) := by
  rw [dirac_sq_clifford g n hg hanti hc, hS 0 1, hS 0 2, hS 1 2]
  noncomm_ring

end Clifford

/-! ## 3. Orbital coupling: coefficient 1 -/

section Orbital

variable {A : Type*} [Ring A]

/-- The doubled symmetric-gauge potential `B × x`. -/
def potential2 (B x : Fin 3 → A) : Fin 3 → A :=
  ![B 1 * x 2 - B 2 * x 1, B 2 * x 0 - B 0 * x 2, B 0 * x 1 - B 1 * x 0]

/-- Orbital angular momentum `L = x × p`. -/
def angMom (x p : Fin 3 → A) : Fin 3 → A :=
  ![x 1 * p 2 - x 2 * p 1, x 2 * p 0 - x 0 * p 2, x 0 * p 1 - x 1 * p 0]

lemma potential2_0 (B x : Fin 3 → A) : potential2 B x 0 = B 1 * x 2 - B 2 * x 1 := rfl
lemma potential2_1 (B x : Fin 3 → A) : potential2 B x 1 = B 2 * x 0 - B 0 * x 2 := rfl
lemma potential2_2 (B x : Fin 3 → A) : potential2 B x 2 = B 0 * x 1 - B 1 * x 0 := rfl
lemma angMom_0 (x p : Fin 3 → A) : angMom x p 0 = x 1 * p 2 - x 2 * p 1 := rfl
lemma angMom_1 (x p : Fin 3 → A) : angMom x p 1 = x 2 * p 0 - x 0 * p 2 := rfl
lemma angMom_2 (x p : Fin 3 → A) : angMom x p 2 = x 0 * p 1 - x 1 * p 0 := rfl

/-- **Orbital cross term.**  If `p_a` commutes with `x_b` for `a ≠ b` and every `B_c` is
central, then `Σ_a (p_a (B×x)_a + (B×x)_a p_a) = 2 B · L`. -/
theorem orbital_cross_term (B x p : Fin 3 → A) (hB : ∀ c (y : A), Commute (B c) y)
    (hpx : ∀ a b, a ≠ b → Commute (p a) (x b)) :
    ∑ a, (p a * potential2 B x a + potential2 B x a * p a)
      = 2 * ∑ c, B c * angMom x p c := by
  have hpA : ∀ a, p a * potential2 B x a = potential2 B x a * p a := by
    intro a
    fin_cases a
    · show p 0 * (B 1 * x 2 - B 2 * x 1) = (B 1 * x 2 - B 2 * x 1) * p 0
      exact (Commute.sub_right ((hB 1 (p 0)).symm.mul_right (hpx 0 2 (by decide)))
        ((hB 2 (p 0)).symm.mul_right (hpx 0 1 (by decide)))).eq
    · show p 1 * (B 2 * x 0 - B 0 * x 2) = (B 2 * x 0 - B 0 * x 2) * p 1
      exact (Commute.sub_right ((hB 2 (p 1)).symm.mul_right (hpx 1 0 (by decide)))
        ((hB 0 (p 1)).symm.mul_right (hpx 1 2 (by decide)))).eq
    · show p 2 * (B 0 * x 1 - B 1 * x 0) = (B 0 * x 1 - B 1 * x 0) * p 2
      exact (Commute.sub_right ((hB 0 (p 2)).symm.mul_right (hpx 2 1 (by decide)))
        ((hB 1 (p 2)).symm.mul_right (hpx 2 0 (by decide)))).eq
  simp_rw [hpA]
  simp only [Fin.sum_univ_three, potential2_0, potential2_1, potential2_2, angMom_0, angMom_1,
    angMom_2]
  noncomm_ring

end Orbital

/-! ## The two coupling factors together -/

/-- **The two coupling factors, side by side.**  The square of the Clifford Dirac operator
couples curvature to `Σ_ab = ½ γ_a γ_b` with coefficient `2`, and the orbital cross term couples
the field to `L` with coefficient `1` (after halving the doubled potential).  The two items do
not share a connection; `prop:dirac-square-spin-factor` rests on the joint form
`QOU.Observations.PauliSpinFactor.g_factor_statement`. -/
theorem spin_orbit_factors {A : Type*} [Ring A] (g n : Fin 3 → A) (S : Fin 3 → Fin 3 → A)
    (hg : ∀ a, g a * g a = 1) (hanti : ∀ a b, a ≠ b → g a * g b = -(g b * g a))
    (hc : ∀ a b, g a * n b = n b * g a) (hS : ∀ a b, g a * g b = 2 * S a b)
    (B x p : Fin 3 → A) (hB : ∀ c (y : A), Commute (B c) y)
    (hpx : ∀ a b, a ≠ b → Commute (p a) (x b)) :
    (∑ a, g a * n a) * (∑ a, g a * n a)
        = ∑ a, n a * n a
          + 2 * (S 0 1 * (n 0 * n 1 - n 1 * n 0) + S 0 2 * (n 0 * n 2 - n 2 * n 0)
            + S 1 2 * (n 1 * n 2 - n 2 * n 1))
      ∧ ∑ a, (p a * potential2 B x a + potential2 B x a * p a)
          = 2 * ∑ c, B c * angMom x p c :=
  ⟨dirac_sq_spin g n S hg hanti hc hS, orbital_cross_term B x p hB hpx⟩

end QOU.Observations.TwistedCellDirac
