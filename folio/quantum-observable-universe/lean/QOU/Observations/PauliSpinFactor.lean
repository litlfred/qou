import Mathlib.Tactic.Module
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.Algebra.Basic
import QOU.Observations.TwistedCellDirac

/-!
# The spin factor `g = 2` and the orbital factor `1` from one Dirac square

In an algebra `A` over a commutative ring `R`, take positions `x_a` and momenta `p_a`
(`a = 0, 1, 2`) with `[p_a, x_b] = c δ_ab`, `[x_a, x_b] = [p_a, p_b] = 0`, a constant field
`B ∈ R³`, and a half `h` (`2h = 1`).  The covariant momentum in the symmetric gauge is
`∇_a = p_a − h (B × x)_a`.

* `cov_curvature`: the curvature of `∇` is the field, `[∇_a, ∇_b] = −c ε_abk B_k`.
* `L_algebra`, `spin_algebra`: `L = x × p` and `S = c h (γ₁γ₂, γ₂γ₀, γ₀γ₁)` satisfy the same
  relations `[J₀, J₁] = −c J₂` (cyclically), so they carry one normalisation.
* `pauli_square`: for Clifford generators `γ_a` commuting with `x` and `p`,
  `(Σ γ_a ∇_a)² = Σ ∇_a² − 2 Σ_k B_k S_k`.
* `kinetic_expansion`: `Σ ∇_a² = Σ p_a² − Σ_k B_k L_k + h² Σ (B × x)_a²`.

Together: in one operator `𝔇²` the field couples to `L` with coefficient `1` and to `S` with
coefficient `2`.  The ratio `2` is `g_s / g_ℓ`.  No physical constant enters: `c` stands for
the canonical commutator and the reading `c = −iħ`, with the factor `e/(2m)`, is not used.
-/

namespace QOU.Observations.PauliSpinFactor

open Finset QOU.Observations.TwistedCellDirac

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The commutator `[y, z] = y z − z y`. -/
def brk (y z : A) : A := y * z - z * y

omit [Algebra R A] in
@[simp] lemma brk_sub_left (y z w : A) : brk (y - z) w = brk y w - brk z w := by
  unfold brk; noncomm_ring
omit [Algebra R A] in
@[simp] lemma brk_sub_right (y z w : A) : brk y (z - w) = brk y z - brk y w := by
  unfold brk; noncomm_ring
@[simp] lemma brk_smul_left (r : R) (y z : A) : brk (r • y) z = r • brk y z := by
  unfold brk; rw [smul_mul_assoc, mul_smul_comm, smul_sub]
@[simp] lemma brk_smul_right (r : R) (y z : A) : brk y (r • z) = r • brk y z := by
  unfold brk; rw [smul_mul_assoc, mul_smul_comm, smul_sub]
omit [Algebra R A] in
lemma brk_mul_right (y z w : A) : brk y (z * w) = brk y z * w + z * brk y w := by
  unfold brk; noncomm_ring
omit [Algebra R A] in
lemma brk_mul_left (y z w : A) : brk (y * z) w = y * brk z w + brk y w * z := by
  unfold brk; noncomm_ring
omit [Algebra R A] in
lemma brk_anti (y z : A) : brk y z = -brk z y := by unfold brk; noncomm_ring

/-- Canonical data: positions `x`, momenta `p` with `[p_a, x_b] = c δ_ab`, a constant field
`B` and the half `h` (`2h = 1`), all scalars in `R`. -/
structure Canonical (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  x : Fin 3 → A
  p : Fin 3 → A
  B : Fin 3 → R
  c : R
  h : R
  two_h : 2 * h = 1
  xx : ∀ a b, brk (x a) (x b) = 0
  pp : ∀ a b, brk (p a) (p b) = 0
  px : ∀ a b, brk (p a) (x b) = if a = b then c • (1 : A) else 0

variable (D : Canonical R A)

/-- Doubled symmetric-gauge potential `B × x` with scalar field. -/
def pot (D : Canonical R A) : Fin 3 → A :=
  ![D.B 1 • D.x 2 - D.B 2 • D.x 1, D.B 2 • D.x 0 - D.B 0 • D.x 2, D.B 0 • D.x 1 - D.B 1 • D.x 0]

/-- Covariant momentum `∇_a = p_a − h (B × x)_a = p_a − A_a`. -/
def cov (D : Canonical R A) (a : Fin 3) : A := D.p a - D.h • pot D a

/-- Orbital angular momentum `L = x × p`. -/
def L (D : Canonical R A) : Fin 3 → A :=
  ![D.x 1 * D.p 2 - D.x 2 * D.p 1, D.x 2 * D.p 0 - D.x 0 * D.p 2, D.x 0 * D.p 1 - D.x 1 * D.p 0]

lemma xp (a b : Fin 3) : brk (D.x a) (D.p b) = -(if b = a then D.c • (1 : A) else 0) := by
  rw [brk_anti, D.px]

/-- **Curvature of the covariant momentum.**  `[∇₀,∇₁] = −c B₂`, `[∇₀,∇₂] = c B₁`,
`[∇₁,∇₂] = −c B₀`. -/
theorem cov_curvature :
    brk (cov D 0) (cov D 1) = -(D.c * D.B 2) • (1 : A)
      ∧ brk (cov D 0) (cov D 2) = (D.c * D.B 1) • (1 : A)
      ∧ brk (cov D 1) (cov D 2) = -(D.c * D.B 0) • (1 : A) := by
  have h2 := D.two_h
  have key : ∀ a b, brk (cov D a) (cov D b) = brk (D.p a) (D.p b)
      - D.h • (brk (D.p a) (pot D b) - brk (D.p b) (pot D a))
      + (D.h * D.h) • brk (pot D a) (pot D b) := by
    intro a b
    simp only [cov, brk_sub_left, brk_sub_right, brk_smul_left, brk_smul_right]
    rw [brk_anti (pot D a) (D.p b)]
    module
  refine ⟨?_, ?_, ?_⟩
  · rw [key]
    simp only [pot, Matrix.cons_val_zero, Matrix.cons_val_one, brk_sub_left, brk_sub_right,
      brk_smul_left, brk_smul_right, D.pp, D.px, D.xx]
    simp
    linear_combination (norm := module) h2 • (-(D.B 2 * D.c) • (1 : A))
  · rw [key]
    simp only [pot, Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, brk_sub_left, brk_sub_right, brk_smul_left,
      brk_smul_right, D.pp, D.px, D.xx]
    simp
    linear_combination (norm := module) h2 • ((D.B 1 * D.c) • (1 : A))
  · rw [key]
    simp only [pot, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, brk_sub_left, brk_sub_right, brk_smul_left,
      brk_smul_right, D.pp, D.px, D.xx]
    simp
    linear_combination (norm := module) h2 • (-(D.B 0 * D.c) • (1 : A))

/-- **Orbital angular momentum is normalised by `c`.**  `[L₀, L₁] = −c L₂` and cyclically. -/
theorem L_algebra :
    brk (L D 0) (L D 1) = -D.c • L D 2 ∧ brk (L D 1) (L D 2) = -D.c • L D 0
      ∧ brk (L D 2) (L D 0) = -D.c • L D 1 := by
  refine ⟨?_, ?_, ?_⟩ <;>
  · simp only [L, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.head_cons, Matrix.tail_cons, brk_sub_left, brk_sub_right, brk_mul_left,
      brk_mul_right, D.pp, D.px, D.xx, xp]
    simp only [Fin.isValue, Fin.reduceEq, if_true, if_false, zero_mul, mul_zero, add_zero,
      zero_add, neg_zero, neg_mul, neg_neg, smul_mul_assoc, mul_smul_comm, one_mul,
      mul_one, sub_zero, zero_sub]
    module

section Spin

variable (γ : Fin 3 → A) (hg : ∀ a, γ a * γ a = 1)
  (hanti : ∀ a b, a ≠ b → γ a * γ b = -(γ b * γ a))

include hg hanti in
omit [Algebra R A] in
lemma clifford_cyc (a b c : Fin 3) (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) :
    brk (γ a * γ b) (γ b * γ c) = γ a * γ c + γ a * γ c := by
  unfold brk
  have h1 : γ a * γ b * (γ b * γ c) = γ a * γ c := by
    rw [show γ a * γ b * (γ b * γ c) = γ a * (γ b * γ b) * γ c by noncomm_ring, hg, mul_one]
  have h2 : γ b * γ c * (γ a * γ b) = -(γ a * γ c) := by
    rw [show γ b * γ c * (γ a * γ b) = γ b * (γ c * γ a) * γ b by noncomm_ring,
      hanti c a hca, show γ b * -(γ a * γ c) * γ b = -((γ b * γ a) * (γ c * γ b)) by noncomm_ring,
      hanti b a hab.symm, hanti c b hbc.symm, neg_mul_neg]
    rw [show γ a * γ b * (γ b * γ c) = γ a * (γ b * γ b) * γ c by noncomm_ring, hg, mul_one]
  rw [h1, h2]; noncomm_ring

/-- The spin vector `S = c h (γ₁γ₂, γ₂γ₀, γ₀γ₁)`, i.e. `c Σ̃` with `Σ_ab = ½ γ_a γ_b`. -/
def spin (c h : R) : Fin 3 → A :=
  ![(c * h) • (γ 1 * γ 2), (c * h) • (γ 2 * γ 0), (c * h) • (γ 0 * γ 1)]

include hg hanti in
/-- **The spin generators carry the same normalisation as `L`.**  `[S₀, S₁] = −c S₂` and
cyclically, the relations `L_algebra` proves for `L`. -/
theorem spin_algebra :
    brk (spin γ D.c D.h 0) (spin γ D.c D.h 1) = -D.c • spin γ D.c D.h 2
      ∧ brk (spin γ D.c D.h 1) (spin γ D.c D.h 2) = -D.c • spin γ D.c D.h 0
      ∧ brk (spin γ D.c D.h 2) (spin γ D.c D.h 0) = -D.c • spin γ D.c D.h 1 := by
  have h2 := D.two_h
  simp only [spin, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons, brk_smul_left, brk_smul_right]
  rw [clifford_cyc γ hg hanti 1 2 0 (by decide) (by decide) (by decide),
    clifford_cyc γ hg hanti 2 0 1 (by decide) (by decide) (by decide),
    clifford_cyc γ hg hanti 0 1 2 (by decide) (by decide) (by decide),
    hanti 1 0 (by decide), hanti 2 1 (by decide), hanti 0 2 (by decide)]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (norm := module) h2 • (-(D.c * D.c * D.h) • (γ 0 * γ 1))
  · linear_combination (norm := module) h2 • (-(D.c * D.c * D.h) • (γ 1 * γ 2))
  · linear_combination (norm := module) h2 • (-(D.c * D.c * D.h) • (γ 2 * γ 0))

include hg hanti in
/-- **Pauli square of the covariant Dirac operator.**  If the `γ_a` square to `1`, anticommute
pairwise and commute with positions and momenta, then for `𝔇 = Σ γ_a ∇_a`,
`𝔇² = Σ ∇_a² − 2 Σ_k B_k S_k`: the field couples to the spin `S` with coefficient `2`. -/
theorem pauli_square (hcx : ∀ a b, Commute (γ a) (D.x b)) (hcp : ∀ a b, Commute (γ a) (D.p b)) :
    (∑ a, γ a * cov D a) * (∑ a, γ a * cov D a)
      = ∑ a, cov D a * cov D a - (2 : R) • ∑ k, D.B k • spin γ D.c D.h k := by
  have h2 := D.two_h
  have hc : ∀ a b, γ a * cov D b = cov D b * γ a := by
    intro a b
    have hpot : Commute (γ a) (pot D b) := by
      fin_cases b <;>
        simp only [pot, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
          Matrix.head_cons, Matrix.tail_cons, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;>
        exact ((hcx a _).smul_right _).sub_right ((hcx a _).smul_right _)
    exact ((hcp a b).sub_right (hpot.smul_right _)).eq
  obtain ⟨c01, c02, c12⟩ := cov_curvature D
  unfold brk at c01 c02 c12
  rw [dirac_sq_clifford γ (cov D) hg hanti hc, c01, c02, c12]
  simp only [spin, Fin.sum_univ_three, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_smul_comm, mul_one]
  rw [hanti 2 0 (by decide)]
  linear_combination (norm := module) h2 • ((D.c * D.B 0) • (γ 1 * γ 2)
    - (D.c * D.B 1) • (γ 0 * γ 2) + (D.c * D.B 2) • (γ 0 * γ 1))

end Spin

/-! ## Orbital coupling -/

lemma p_x_comm (a b : Fin 3) (hab : a ≠ b) : D.p a * D.x b = D.x b * D.p a := by
  have := D.px a b
  rw [if_neg hab] at this
  unfold brk at this
  exact sub_eq_zero.mp this

/-- **The orbital cross term is `2 B · L`.** -/
theorem orbital_cross :
    ∑ a, (D.p a * pot D a + pot D a * D.p a) = (2 : R) • ∑ k, D.B k • L D k := by
  simp only [Fin.sum_univ_three, pot, L, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, mul_sub, sub_mul,
    mul_smul_comm, smul_mul_assoc]
  rw [p_x_comm D 0 1 (by decide), p_x_comm D 0 2 (by decide), p_x_comm D 1 0 (by decide),
    p_x_comm D 1 2 (by decide), p_x_comm D 2 0 (by decide), p_x_comm D 2 1 (by decide)]
  module

/-- **Kinetic expansion: the orbital coupling has coefficient `1`.**
`Σ ∇_a² = Σ p_a² − Σ_k B_k L_k + h² Σ (B × x)_a²`. -/
theorem kinetic_expansion :
    ∑ a, cov D a * cov D a
      = ∑ a, D.p a * D.p a - ∑ k, D.B k • L D k + (D.h * D.h) • ∑ a, pot D a * pot D a := by
  have h2 := D.two_h
  have hx := orbital_cross D
  simp only [Fin.sum_univ_three] at hx ⊢
  simp only [cov, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
  linear_combination (norm := module) (-D.h) • hx
    - h2 • (D.B 0 • L D 0 + D.B 1 • L D 1 + D.B 2 • L D 2)

/-- **Bundle: `g_ℓ = 1`, `g_s = 2` in one Dirac square.**  With one covariant momentum `∇`,
`𝔇² = Σ p_a² − Σ_k B_k L_k − 2 Σ_k B_k S_k + h² Σ (B × x)_a²`, and `L`, `S` obey the same
commutation relations. -/
theorem g_factor_statement (γ : Fin 3 → A) (hg : ∀ a, γ a * γ a = 1)
    (hanti : ∀ a b, a ≠ b → γ a * γ b = -(γ b * γ a))
    (hcx : ∀ a b, Commute (γ a) (D.x b)) (hcp : ∀ a b, Commute (γ a) (D.p b)) :
    (∑ a, γ a * cov D a) * (∑ a, γ a * cov D a)
        = ∑ a, D.p a * D.p a - ∑ k, D.B k • L D k - (2 : R) • ∑ k, D.B k • spin γ D.c D.h k
          + (D.h * D.h) • ∑ a, pot D a * pot D a
      ∧ (brk (L D 0) (L D 1) = -D.c • L D 2 ∧ brk (L D 1) (L D 2) = -D.c • L D 0
          ∧ brk (L D 2) (L D 0) = -D.c • L D 1)
      ∧ (brk (spin γ D.c D.h 0) (spin γ D.c D.h 1) = -D.c • spin γ D.c D.h 2
          ∧ brk (spin γ D.c D.h 1) (spin γ D.c D.h 2) = -D.c • spin γ D.c D.h 0
          ∧ brk (spin γ D.c D.h 2) (spin γ D.c D.h 0) = -D.c • spin γ D.c D.h 1) := by
  refine ⟨?_, L_algebra D, spin_algebra D γ hg hanti⟩
  rw [pauli_square D γ hg hanti hcx hcp, kinetic_expansion D]
  abel

end QOU.Observations.PauliSpinFactor
