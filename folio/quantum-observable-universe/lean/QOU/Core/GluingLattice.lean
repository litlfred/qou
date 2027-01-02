import QOU.Core.AlternatingSquare
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The lattice of gluing equations

A gluing equation for the shapes `z_i` is a product `∏_i z_i ^ a_i (1 − z_i) ^ b_i = 1`. Its exponents are a
vector `(a, b)` of the lattice `ExpVec ι = ℤ^ι × ℤ^ι`. A system of equations is a homomorphism
`ρ : L → ExpVec ι` from an abelian group `L`, for example the group on the edges and the cusp curves of an
ideal triangulation. Two properties of `ρ` are used:

* `Isotropic ρ`: the integer pairing `ω((a, b), (a', b')) = ∑_i (a_i b'_i − b_i a'_i)` is zero on the
  equations. This is the symplectic property of Neumann and Zagier.
* `Clears ρ m`: for each `i` there is an equation whose second part is `m` times the unit vector at `i`.
  The integer `m` is a common denominator for solving the equations for the symbols `log (1 − z_i)`. The
  determinant of the second part is one such `m`, and a proper divisor of it can be another.

**Theorem** (`smul_sum_eq_zero`). If `ρ` is isotropic and `m` clears it, then `m · ∑_i β(e_i, f_i) = 0` for
every alternating pairing `β` and all families `e, f` that satisfy the equations.

The proof takes, for each `i`, an equation `x_i` with second part `m` at `i`. It gives
`m f_i = −∑_j a(x_i)_j e_j`, and isotropy says that the coefficients `a(x_i)_j` are symmetric.

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-- Ref: [neumann1992] Neumann, Combinatorics of triangulations and the Chern-Simons invariant for hyperbolic 3-manifolds, Topology '90 (1992) 243-271.
-/

set_option autoImplicit false

namespace QOU.Core.GluingLattice

open QOU.Core.AlternatingSquare

variable {ι L E A : Type*} [Fintype ι] [AddCommGroup L] [AddCommGroup E] [AddCommGroup A]

/-- The exponents of `z_i` and of `1 − z_i` in a gluing equation. -/
abbrev ExpVec (ι : Type*) : Type _ := (ι → ℤ) × (ι → ℤ)

/-- The integer symplectic pairing of two exponent vectors. -/
def omega (v w : ExpVec ι) : ℤ := ∑ j, (v.1 j * w.2 j - v.2 j * w.1 j)

/-- **The symplectic property** of a system of equations. -/
def Isotropic (ρ : L →+ ExpVec ι) : Prop := ∀ x y, omega (ρ x) (ρ y) = 0

/-- **`m` is a common denominator** of the system for the second coordinates. -/
def Clears [DecidableEq ι] (ρ : L →+ ExpVec ι) (m : ℤ) : Prop := ∀ i, ∃ x, (ρ x).2 = Pi.single i m

/-- The combination `∑_j (a_j e_j + b_j f_j)` for an exponent vector `(a, b)`. -/
def combo (e f : ι → E) : ExpVec ι →+ E :=
  AddMonoidHom.mk' (fun v => ∑ j, (v.1 j • e j + v.2 j • f j)) fun v w => by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Prod.fst_add, Prod.snd_add, Pi.add_apply, Pi.add_apply, add_zsmul, add_zsmul]
    abel

theorem combo_apply (e f : ι → E) (v : ExpVec ι) :
    combo e f v = ∑ j, (v.1 j • e j + v.2 j • f j) := rfl

theorem map_combo (φ : E →+ A) (e f : ι → E) (v : ExpVec ι) :
    φ (combo e f v) = combo (fun i => φ (e i)) (fun i => φ (f i)) v := by
  simp only [combo_apply, map_sum, map_add, map_zsmul]

/-- A double sum of an antisymmetric family with zero diagonal is zero. -/
theorem sum_sum_eq_zero [DecidableEq ι] (g : ι → ι → A) (h : ∀ i j, g j i = -g i j) (h0 : ∀ i, g i i = 0) :
    ∑ i, ∑ j, g i j = 0 := by
  have key : ∀ s : Finset ι, ∑ i ∈ s, ∑ j ∈ s, g i j = 0 := fun s => by
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih =>
      rw [Finset.sum_insert ha, Finset.sum_insert ha, h0]
      simp only [Finset.sum_insert ha, Finset.sum_add_distrib, ih, h a, Finset.sum_neg_distrib]
      abel
  exact key Finset.univ

/-- **The class of an isotropic system has no Dehn invariant, up to a common denominator.** -/
theorem smul_sum_eq_zero [DecidableEq ι] (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0)
    {ρ : L →+ ExpVec ι} (hI : Isotropic ρ) {m : ℤ} (hm : Clears ρ m) {e f : ι → E}
    (h : ∀ x, combo e f (ρ x) = 0) : m • ∑ i, β (e i) (f i) = 0 := by
  by_cases hm0 : m = 0
  · rw [hm0, zero_zsmul]
  choose x hx using hm
  have hsym : ∀ i j, (ρ (x i)).1 j = (ρ (x j)).1 i := fun i j => by
    have h1 := hI (x i) (x j)
    rw [omega, Finset.sum_sub_distrib, hx, hx] at h1
    simp only [Pi.single_apply, mul_ite, mul_zero, ite_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true] at h1
    exact mul_right_cancel₀ hm0 (by linear_combination h1)
  have hf : ∀ i, m • f i = -∑ j, (ρ (x i)).1 j • e j := fun i => by
    have h1 := h (x i)
    rw [combo_apply, Finset.sum_add_distrib, hx] at h1
    simp only [Pi.single_apply, ite_smul, zero_smul, Finset.sum_ite_eq', Finset.mem_univ,
      ite_true] at h1
    exact eq_neg_of_add_eq_zero_right h1
  have step : ∀ i, m • β (e i) (f i) = -∑ j, (ρ (x i)).1 j • β (e i) (e j) := fun i => by
    rw [← map_zsmul, hf, map_neg, map_sum]
    simp only [map_zsmul]
  rw [show m • ∑ i, β (e i) (f i) = ∑ i, m • β (e i) (f i) from map_sum (zsmulAddGroupHom m) _ _]
  simp only [step, Finset.sum_neg_distrib, neg_eq_zero]
  refine sum_sum_eq_zero _ (fun i j => ?_) (fun i => ?_)
  · rw [antisymm_of_alternating hβ (e i) (e j), zsmul_neg, hsym]
  · rw [hβ, zsmul_zero]

end QOU.Core.GluingLattice
