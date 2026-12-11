import MathlibExt.Electrical.NonabelianKron
import Mathlib.RingTheory.DividedPowers.Basic

/-!
# Kirchhoff networks over a commutative ring

The files `Kirchhoff.lean`, `Kron.lean`, … work over an ordered field. Here the conductances take
values in an arbitrary commutative ring `R` (the coefficient ring of the category: `ℤ[q^{±1}]`,
`R[[t]]`, a truncation `R[t]/t^{k+1}`, …). There is no order, no positivity and no `½`.

* `kcl`, `current_antisymm`: the current law and Ohm's law.
* `sum_lap`: `∑ₓ Δφ(x) = 0`, so `∑ J = 0` is necessary for `Δφ = J`.
* `green`, `green_symm`: Green's identity and the symmetry `⟨ψ, Δφ⟩ = ⟨φ, Δψ⟩`, with no `½`.
* `sum_sum_eq_of_swap`: two double sums agree when they agree on each unordered pair. The proof
  orders the vertices; the statement does not mention an order.
* `green_self_order`: `⟨φ, Δφ⟩ = ∑_{x<y} c(x,y)(φx − φy)²`, the energy as a sum over edges.
* `green_self_gamma`, `green_self_dpow`: **with divided powers** `γ₂` (`2γ₂(t) = t²`, from a
  `DividedPowers` structure on an ideal containing the voltage drops),
  `⟨φ, Δφ⟩ = ∑_{x,y} c(x,y) γ₂(φx − φy)`, the ordered-pair form with `γ₂` in place of `½ t²`.
* `starMesh_lap`: **star–mesh at the level of potentials.** If `d_u` is a unit and `ψ u` is the
  harmonic value `d_u⁻¹ ∑ c(u,y) ψ y`, the Laplacian of the star–mesh network on `V ∖ {u}` agrees
  with the Laplacian of `ψ` at every vertex. This is Kron reduction of one vertex over `R`,
  with "connected" replaced by "the pivot is a unit".
* `ofNetwork`, `ofNetwork_lap`: every network over an ordered field is a network over that field
  viewed as a ring, with the same Laplacian, so the ordered-field results are instances.
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {R : Type*} [CommRing R]

/-- **Two double sums that agree on each unordered pair agree.** -/
theorem sum_sum_eq_of_swap {M : Type*} [AddCommGroup M] (F G : V → V → M)
    (h : ∀ x y, F x y + F y x = G x y + G y x) (hd : ∀ x, F x x = G x x) :
    ∑ x, ∑ y, F x y = ∑ x, ∑ y, G x y := by
  classical
  letI : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  set H : V → V → M := fun x y => F x y - G x y
  have hH : ∀ x y, H x y = - H y x := by
    intro x y; simp only [H]; have := h x y
    rw [neg_sub, eq_sub_iff_add_eq, sub_add_eq_add_sub, this, add_sub_cancel_left]
  have hHd : ∀ x, H x x = 0 := fun x => by simp [H, hd x]
  have split : ∀ x y, H x y = (if x < y then H x y else 0) + (if y < x then H x y else 0) := by
    intro x y
    rcases lt_trichotomy x y with hxy | rfl | hxy
    · simp [hxy, hxy.not_gt]
    · simp [hHd]
    · simp [hxy, hxy.not_gt]
  have key : ∑ x, ∑ y, H x y = 0 := by
    have e1 : ∑ x, ∑ y, H x y = ∑ x, ∑ y, (if x < y then H x y else 0)
        + ∑ x, ∑ y, (if y < x then H x y else 0) := by
      rw [← sum_add_distrib]
      exact sum_congr rfl fun x _ => by
        rw [← sum_add_distrib]; exact sum_congr rfl fun y _ => split x y
    have e2 : ∑ x, ∑ y, (if y < x then H x y else 0)
        = - ∑ x, ∑ y, (if x < y then H x y else 0) := by
      rw [sum_comm, ← sum_neg_distrib]
      refine sum_congr rfl fun x _ => ?_
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun y _ => ?_
      split_ifs <;> simp [hH y x]
    rw [e1, e2, add_neg_cancel]
  have : ∑ x, ∑ y, H x y = ∑ x, ∑ y, F x y - ∑ x, ∑ y, G x y := by
    simp [H, sum_sub_distrib]
  rw [this] at key
  exact sub_eq_zero.1 key

/-- A network with conductances in a commutative ring: symmetric, otherwise arbitrary. -/
structure RNetwork (V R : Type*) [CommRing R] where
  c : V → V → R
  symm : ∀ x y, c x y = c y x

namespace RNetwork

variable (N : RNetwork V R)

def lap (φ : V → R) (x : V) : R := ∑ y, N.c x y * (φ x - φ y)

def current (φ : V → R) (x y : V) : R := N.c x y * (φ x - φ y)

theorem current_antisymm (φ : V → R) (x y : V) : N.current φ x y = - N.current φ y x := by
  simp only [current, N.symm x y]; ring

/-- **The current law.** -/
theorem kcl (φ : V → R) (x : V) : ∑ y, N.current φ x y = N.lap φ x := rfl

/-- The total of a Laplacian is zero. -/
theorem sum_lap (φ : V → R) : ∑ x, N.lap φ x = 0 := by
  have h : ∑ x, ∑ y, N.c x y * φ y = ∑ x, ∑ y, N.c x y * φ x := by
    rw [sum_comm]; simp_rw [N.symm]
  simp only [lap, mul_sub, sum_sub_distrib, h, sub_self]

/-- **Green's identity.** -/
theorem green (φ ψ : V → R) :
    ∑ x, ψ x * N.lap φ x = ∑ x, ∑ y, N.c x y * (φ x - φ y) * ψ x := by
  simp only [lap, mul_sum]
  refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => by ring

/-- **Symmetry of the Laplacian**, with no `½`. -/
theorem green_symm (φ ψ : V → R) : ∑ x, ψ x * N.lap φ x = ∑ x, φ x * N.lap ψ x := by
  have h : ∑ x, ∑ y, N.c x y * φ y * ψ x = ∑ x, ∑ y, N.c x y * ψ y * φ x := by
    rw [sum_comm]
    refine sum_congr rfl fun x _ => sum_congr rfl fun y _ => ?_
    rw [N.symm]; ring
  rw [N.green, N.green]
  have e1 : ∀ x y, N.c x y * (φ x - φ y) * ψ x = N.c x y * φ x * ψ x - N.c x y * φ y * ψ x :=
    fun _ _ => by ring
  have e2 : ∀ x y, N.c x y * (ψ x - ψ y) * φ x = N.c x y * φ x * ψ x - N.c x y * ψ y * φ x :=
    fun _ _ => by ring
  simp_rw [e1, e2, sum_sub_distrib, h]

/-- **Energy from Green, ordered-pair form with any half-square `g`.** -/
theorem green_self_gamma (φ : V → R) (g : V → V → R)
    (hg : ∀ x y, g x y + g y x = (φ x - φ y) ^ 2) (hg0 : ∀ x, g x x = 0) :
    ∑ x, φ x * N.lap φ x = ∑ x, ∑ y, N.c x y * g x y := by
  rw [N.green]
  refine sum_sum_eq_of_swap _ _ (fun x y => ?_) (fun x => by simp [hg0])
  rw [N.symm y x]; linear_combination (-(N.c x y)) * hg x y

/-- **Energy as a sum over edges**, for any order on the vertices. -/
theorem green_self_order [LinearOrder V] (φ : V → R) :
    ∑ x, φ x * N.lap φ x = ∑ x, ∑ y ∈ univ.filter (fun y => x < y), N.c x y * (φ x - φ y) ^ 2 := by
  rw [N.green_self_gamma φ (fun x y => if x < y then (φ x - φ y) ^ 2 else 0)]
  · simp only [mul_ite, mul_zero, sum_filter]
  · intro x y
    rcases lt_trichotomy x y with hxy | rfl | hxy
    · simp [hxy, hxy.not_gt]
    · simp
    · simp [hxy, hxy.not_gt]; ring
  · intro x; simp

/-- **Energy with divided powers.** If the voltage drops lie in an ideal `I` with divided powers,
`⟨φ, Δφ⟩ = ∑_{x,y} c(x,y) γ₂(φx − φy)`. -/
theorem green_self_dpow {I : Ideal R} (hI : DividedPowers I) (φ : V → R)
    (hφ : ∀ x y, φ x - φ y ∈ I) :
    ∑ x, φ x * N.lap φ x = ∑ x, ∑ y, N.c x y * hI.dpow 2 (φ x - φ y) := by
  refine N.green_self_gamma φ _ (fun x y => ?_) (fun x => by simp [hI.dpow_eval_zero two_ne_zero])
  have hneg : φ y - φ x = (-1) * (φ x - φ y) := by ring
  rw [hneg, hI.dpow_mul (hφ x y)]
  have h2 := hI.mul_dpow (m := 1) (n := 1) (hφ x y)
  rw [hI.dpow_one (hφ x y)] at h2
  norm_num at h2
  linear_combination -h2

end RNetwork

/-- **Star–mesh at the level of potentials, over a commutative ring.** -/
theorem starMesh_lap (c : V → V → R) (u : V) {dinv : R} (hd : degree c u * dinv = 1)
    (ψ : V → R) (hψ : ψ u = dinv * ∑ y ∈ univ.erase u, c u y * ψ y) (x : V) :
    ∑ y ∈ univ.erase u, starMesh c u dinv x y * (ψ x - ψ y) = ∑ y, c x y * (ψ x - ψ y) := by
  rw [← add_sum_erase univ _ (mem_univ u)]
  have e : ∀ y, starMesh c u dinv x y * (ψ x - ψ y)
      = c x y * (ψ x - ψ y) + c x u * dinv * (c u y * ψ x - c u y * ψ y) := by
    intro y; simp only [starMesh]; ring
  simp_rw [e, sum_add_distrib, ← mul_sum, sum_sub_distrib, ← sum_mul]
  rw [show ∑ y ∈ univ.erase u, c u y = degree c u from rfl, hψ]
  linear_combination (c x u * ψ x) * hd

namespace Network

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A network over an ordered field, forgetting the order. -/
def ofNetwork (N : Network V K) : RNetwork V K := ⟨N.c, N.symm⟩

theorem ofNetwork_lap (N : Network V K) (φ : V → K) : (ofNetwork N).lap φ = N.lap φ := rfl

end Network

end MathlibExt.Electrical
