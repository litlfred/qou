import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confinement ILP as lattice points of a dual cone (candidate, pre-transcription)

Issue #13852, audit `docs/audits/2026-12-12-basis-free-confinement-level-literature-and-statement.md`
§4, §9, §10. Scope (a): this file states the *form* of the candidate and proves only what is
elementary; nothing is wired, no instance of any conjecture class is produced.

The candidate: the confinement ILP `G x ≥ 0` is membership of an integer vector `x` in the dual
cone of a finite family of constraint rows. Nothing here refers to a monomial basis, a ground
ring beyond `ℤ`, or the Hecke algebra; the index type `ι` stands for the simple objects (or the
vertices of a network) and `κ` for the constraints.

* `feasible_zero`, `feasible_add`, `feasible_smul`: the feasible set is closed under `0`, `+` and
  scaling by a natural number, so it is a cone and its integer points form a semigroup.
* `feasible_of_rows`: adding constraints can only shrink the set, which is the monotonicity of
  `N_ℓ` under refining the level.
* `lapForm_nonneg`, `lapForm_add`: an electrical network with nonnegative integer conductances
  has a nonnegative Laplacian form, and the form is additive in the conductances, so the
  conductance vectors of such networks form a cone as well.
* `ydelta_not_integral`, `ydelta_integral_example`: the star-triangle move preserves the cone but
  not integrality: the numerators `a*b` over `a+b+c` give `1/3` at `(1,1,1)` and `1` at `(3,3,3)`.
  So integer conductances as lattice points need a cleared-denominator sublattice.

Not shown: that the corpus Frobenius-positivity data `G(q)` is of this shape, or any relation to
Hecke cells. Classifier stage per the strangler audit: `ℤ` appears, so `T2`; no `T3`/`T4` token.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.PreTranscription.ConfinementConeILP

open Finset

variable {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- `x` lies in the dual cone of the rows `g`: every row pairs nonnegatively with `x`. -/
def Feasible (g : κ → ι → ℤ) (x : ι → ℤ) : Prop :=
  ∀ k, 0 ≤ ∑ i, g k i * x i

theorem feasible_zero (g : κ → ι → ℤ) : Feasible g 0 := by
  intro k
  simp

theorem feasible_add (g : κ → ι → ℤ) {x y : ι → ℤ} (hx : Feasible g x) (hy : Feasible g y) :
    Feasible g (x + y) := by
  intro k
  have h : ∑ i, g k i * (x + y) i = ∑ i, g k i * x i + ∑ i, g k i * y i := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    simp [mul_add]
  rw [h]
  exact add_nonneg (hx k) (hy k)

theorem feasible_smul (g : κ → ι → ℤ) {x : ι → ℤ} (hx : Feasible g x) (n : ℕ) :
    Feasible g (fun i => (n : ℤ) * x i) := by
  intro k
  have h : ∑ i, g k i * ((n : ℤ) * x i) = (n : ℤ) * ∑ i, g k i * x i := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    ring
  rw [h]
  exact mul_nonneg (by positivity) (hx k)

/-- Pulling back along a map of constraint indices: more constraints, fewer feasible points. -/
theorem feasible_of_rows {κ' : Type*} [Fintype κ'] (g : κ → ι → ℤ) (g' : κ' → ι → ℤ)
    (f : κ → κ') (hf : ∀ k, g' (f k) = g k) {x : ι → ℤ} (hx : Feasible g' x) : Feasible g x := by
  intro k
  have := hx (f k)
  rwa [hf k] at this

variable {ε : Type*} [Fintype ε]

/-- Laplacian quadratic form of a network with edges `ε`, endpoints `src tgt` and conductances `c`. -/
def lapForm (src tgt : ε → ι) (c : ε → ℤ) (x : ι → ℤ) : ℤ :=
  ∑ e, c e * (x (src e) - x (tgt e)) ^ 2

theorem lapForm_nonneg (src tgt : ε → ι) (c : ε → ℤ) (hc : ∀ e, 0 ≤ c e) (x : ι → ℤ) :
    0 ≤ lapForm src tgt c x := by
  unfold lapForm
  exact Finset.sum_nonneg (fun e _ => mul_nonneg (hc e) (sq_nonneg _))

theorem lapForm_add (src tgt : ε → ι) (c c' : ε → ℤ) (x : ι → ℤ) :
    lapForm src tgt (c + c') x = lapForm src tgt c x + lapForm src tgt c' x := by
  unfold lapForm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl (fun e _ => ?_)
  simp [add_mul]


/-- A constant potential has zero Laplacian energy. -/
theorem lapForm_const (src tgt : ε → ι) (c : ε → ℤ) (a : ℤ) :
    lapForm src tgt c (fun _ => a) = 0 := by
  unfold lapForm
  simp

/-- Cone membership is closed under every `ℕ`-linear combination of two points. -/
theorem feasible_lincomb (g : κ → ι → ℤ) {x y : ι → ℤ} (hx : Feasible g x) (hy : Feasible g y)
    (m n : ℕ) : Feasible g (fun i => (m : ℤ) * x i + (n : ℤ) * y i) :=
  feasible_add g (feasible_smul g hx m) (feasible_smul g hy n)

/-- Star-triangle with unit conductances: the triangle edge `a*b/(a+b+c)` is `1/3`, not an integer. -/
theorem ydelta_not_integral : ¬ ∃ n : ℤ, n * (1 + 1 + 1) = 1 * 1 := by
  rintro ⟨n, hn⟩
  omega

/-- On the sublattice `(3,3,3)` the triangle edge `9/9 = 1` is integral. -/
theorem ydelta_integral_example : ∃ n : ℤ, n * (3 + 3 + 3) = 3 * 3 :=
  ⟨1, by norm_num⟩

/-- **The confinement ILP is a cone; network conductances form a cone; Y–Δ breaks integrality.**
Bundles the statements above: the feasible set contains `0` and every `ℕ`-combination of two
feasible points; adding rows (a finer level) only shrinks it; nonnegative integer conductances give
a nonnegative Laplacian form, additive in the conductances; and the unit star-triangle edge `1/3`
is not an integer. -/
theorem confinement_ilp_cone (g : κ → ι → ℤ) :
    Feasible g 0
      ∧ (∀ x y : ι → ℤ, Feasible g x → Feasible g y → ∀ m n : ℕ,
          Feasible g (fun i => (m : ℤ) * x i + (n : ℤ) * y i))
      ∧ (∀ {κ' : Type*} [Fintype κ'] (g' : κ' → ι → ℤ) (f : κ → κ'),
          (∀ k, g' (f k) = g k) → ∀ x, Feasible g' x → Feasible g x)
      ∧ (∀ (src tgt : ε → ι) (c c' : ε → ℤ) (x : ι → ℤ), (∀ e, 0 ≤ c e) →
          0 ≤ lapForm src tgt c x
            ∧ lapForm src tgt (c + c') x = lapForm src tgt c x + lapForm src tgt c' x)
      ∧ ¬ ∃ n : ℤ, n * (1 + 1 + 1) = 1 * 1 :=
  ⟨feasible_zero g, fun _ _ hx hy m n => feasible_lincomb g hx hy m n,
    fun g' f hf _ hx => feasible_of_rows g g' f hf hx,
    fun src tgt c c' x hc => ⟨lapForm_nonneg src tgt c hc x, lapForm_add src tgt c c' x⟩,
    ydelta_not_integral⟩

end QOU.PreTranscription.ConfinementConeILP
