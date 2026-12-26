import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Sites and walls: what a connection on functions of sites allows

Ring-first: `R` is any commutative ring, `V` a finite set of sites.

* `derivation_functions_eq_zero`: a derivation of `V → R` into a module, with functions acting the
  same way on both sides, is zero. There is then no hopping between sites.
* To have hopping one must add a rule: a one-form on the bond `(x, y)` is multiplied by `a x` from
  the left and by `a y` from the right (`IsBondConnection`). This is extra data.
* With that rule added, the connection that sees the empty sites (`hard`) and the one that sees only
  bonds inside the region (`free`) both satisfy the same Leibniz rule (`hard_isBondConnection`,
  `free_isBondConnection`). Their contractions differ by the weight of the bonds leaving the region
  (`contract_free_sub_hard`), and they are different (`exists_hard_ne_free`). So the rule does not
  choose between them.
-/

set_option autoImplicit false

namespace QOU.Nuclear.SiteRegionWall

open Finset

variable {R V : Type*} [CommRing R] [Fintype V] [DecidableEq V]

omit [Fintype V] in
/-- A derivation into a symmetric module kills every idempotent. -/
theorem derivation_idempotent {A M : Type*} [CommRing A] [Algebra R A] [AddCommGroup M]
    [Module A M] [Module R M] (D : Derivation R A M) {e : A} (he : e * e = e) : D e = 0 := by
  have h : D e = e • D e + e • D e := by rw [← D.leibniz, he]
  have h1 : e • D e = 0 := by
    have := congrArg (e • ·) h
    simp only [smul_add, smul_smul, he] at this
    exact left_eq_add.mp this
  rw [h, h1, add_zero]

/-- **No hopping between sites**: a derivation of the functions on a finite set of sites into a
module with one action is zero. -/
theorem derivation_functions_eq_zero {M : Type*} [AddCommGroup M] [Module (V → R) M] [Module R M]
    (D : Derivation R (V → R) M) [IsScalarTower R (V → R) M] : D = 0 := by
  ext f
  have hf : f = ∑ x, f x • (Pi.single x (1 : R) : V → R) := by
    ext y; simp [Finset.sum_apply, Pi.single_apply]
  have hx (x : V) : D (Pi.single x (1 : R)) = 0 :=
    derivation_idempotent D (by rw [← Pi.single_mul, one_mul])
  rw [hf, map_sum]
  simp [hx]

/-- The **bond rule** for a connection on functions supported in `S`: at a bond `(x, y)` that starts
in `S`, `T(aψ) = (a y - a x) ψ y + a x · T(ψ)`. -/
def IsBondConnection (S : Finset V) (T : (V → R) → V → V → R) : Prop :=
  ∀ (a ψ : V → R), (∀ x, x ∉ S → ψ x = 0) → ∀ x ∈ S, ∀ y,
    T (a * ψ) x y = (a y - a x) * ψ y + a x * T ψ x y

/-- The connection of the whole graph, applied to functions that vanish off the region. -/
def hard (ψ : V → R) (x y : V) : R := ψ y - ψ x

/-- The connection of the graph of the region alone. -/
def free (S : Finset V) (ψ : V → R) (x y : V) : R := if y ∈ S then ψ y - ψ x else 0

omit [Fintype V] [DecidableEq V] in
theorem hard_isBondConnection (S : Finset V) : IsBondConnection S (hard (R := R)) := by
  intro a ψ _ x _ y
  simp only [hard, Pi.mul_apply]; ring

omit [Fintype V] in
theorem free_isBondConnection (S : Finset V) : IsBondConnection S (free (R := R) S) := by
  intro a ψ hψ x _ y
  by_cases hy : y ∈ S
  · simp only [free, if_pos hy, Pi.mul_apply]; ring
  · simp [free, if_neg hy, hψ y hy]

/-- Contraction with bond weights `c`: minus the graph Laplacian for `hard`. -/
def contract (c : V → V → R) (T : (V → R) → V → V → R) (ψ : V → R) (x : V) : R :=
  ∑ y, c x y * T ψ x y

/-- **The two walls differ by the bonds that leave the region.** -/
theorem contract_free_sub_hard (S : Finset V) (c : V → V → R) (ψ : V → R)
    (hψ : ∀ x, x ∉ S → ψ x = 0) (x : V) :
    contract c (free S) ψ x - contract c hard ψ x = (∑ y ∈ Sᶜ, c x y) * ψ x := by
  rw [contract, contract, ← Finset.sum_sub_distrib, Finset.sum_mul,
    ← Finset.sum_add_sum_compl S]
  have h1 : ∑ y ∈ S, (c x y * free S ψ x y - c x y * hard ψ x y) = 0 :=
    Finset.sum_eq_zero fun y hy => by simp [free, hard, hy]
  rw [h1, zero_add]
  refine Finset.sum_congr rfl fun y hy => ?_
  have hy' := Finset.mem_compl.mp hy
  simp [free, hard, hy', hψ y hy']

/-- **The bond rule does not choose the wall**: on two sites joined by one bond, with one site
occupied, both connections satisfy the rule and their contractions differ. -/
theorem exists_hard_ne_free [Nontrivial R] :
    ∃ (S : Finset Bool) (c : Bool → Bool → R) (ψ : Bool → R), (∀ x, x ∉ S → ψ x = 0) ∧
      IsBondConnection S (hard (R := R)) ∧ IsBondConnection S (free (R := R) S) ∧
      contract c hard ψ ≠ contract c (free S) ψ := by
  have hψ : ∀ x, x ∉ ({true} : Finset Bool) → (Pi.single true 1 : Bool → R) x = 0 := by
    intro x hx; simpa [Pi.single_apply] using hx
  refine ⟨{true}, fun _ _ => 1, Pi.single true 1, hψ, hard_isBondConnection _,
    free_isBondConnection _, fun h => ?_⟩
  have := contract_free_sub_hard {true} (fun _ _ => (1 : R)) _ hψ true
  rw [← h, sub_self] at this
  have hc : ({true} : Finset Bool)ᶜ = {false} := by decide
  simp [hc] at this

end QOU.Nuclear.SiteRegionWall
