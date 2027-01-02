import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Powerset
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.Algebra.Category.ModuleCat.Basic
import Mathlib.Tactic

/-!
# One-photon vertices for general strands, a general line and a general vacuum

A state of a universe of strands and lines has a charge in an abelian group `A`: the weights of its strands and the powers of its lines.
A one-photon vertex is an additive map `f` from `A`, since a composite emits from each of its parts.

* `vertex_through_quotient`: a vertex that vanishes on the charge `h` of the vacuum is a vertex on `A` modulo `h`.
* `vertex_rank_two`: for one weight and one line, and `h` with coprime entries, it is the determinant charge `det (h, x)` times one
  constant.
* `screened_rank_two`: any symmetric exchange of the two, minus its part along `h`, is `det (h, x) det (h, y)` times one factor, the
  determinant of the exchange.
* `blind_to_weights`: a vertex that is equal on the `k` letters of a strand of degree `k`, whose weights add to zero, is zero on
  them after multiplication by `k`. Only the lines are left.
* `pair_total`, `pair_loops`: a state together with its antimatter partner has total charge zero. The loops on each of the two add, and the
  exchange between them cancels their sum.
* `sum_sq_exterior`: the sum of the squared charges over all exterior states of `n` letters, matter and antimatter.
* `matter_eq_antimatter`: for an odd number of letters with total charge zero the two halves have the same sum.

The Standard Model is the substitution at the end.
-/

set_option autoImplicit false

open Finset

namespace QOU.Electromagnetism.GenericChargeVertex

section Vertex

variable {A M : Type*} [AddCommGroup A] [AddCommGroup M]

/-- **A vertex that vanishes on the vacuum's charge is a vertex on the charges modulo that charge**, and only one. -/
theorem vertex_through_quotient (f : A →+ M) (h : A) (hf : f h = 0) :
    ∃! g : A ⧸ AddSubgroup.zmultiples h →+ M, ∀ x : A, g x = f x := by
  refine ⟨QuotientAddGroup.lift _ f (((AddSubgroup.zmultiples_le_of_mem (H := f.ker) (f.mem_ker.2 hf)))), fun x => rfl, fun g hg => ?_⟩
  ext x
  exact hg x

/-- The charge that is left when the vacuum has the charge `h`. -/
def detCharge (h x : ℤ × ℤ) : ℤ := h.1 * x.2 - h.2 * x.1

lemma detCharge_self (h : ℤ × ℤ) : detCharge h h = 0 := by rw [detCharge]; ring

/-- **One weight and one line**: for a vacuum charge with coprime entries every vertex that vanishes on it is one constant times
`det (h, x)`. -/
theorem vertex_rank_two (f : ℤ × ℤ →+ M) (h : ℤ × ℤ) (hc : IsCoprime h.1 h.2) (hf : f h = 0) :
    ∃ c : M, ∀ x, f x = detCharge h x • c := by
  have ex : ∀ x : ℤ × ℤ, f x = x.1 • f (1, 0) + x.2 • f (0, 1) := fun x => by
    rw [← map_zsmul, ← map_zsmul, ← map_add]; congr 1; ext <;> simp
  obtain ⟨a, b, hab⟩ := hc
  rw [ex] at hf
  refine ⟨a • f (0, 1) - b • f (1, 0), fun x => ?_⟩
  have h1 : x.1 • f (1, 0) + x.2 • f (0, 1) - detCharge h x • (a • f (0, 1) - b • f (1, 0)) =
      (a * x.1 + b * x.2) • (h.1 • f (1, 0) + h.2 • f (0, 1)) + (1 - (a * h.1 + b * h.2)) • f x := by
    rw [ex x, detCharge]
    module
  rw [ex x]
  refine sub_eq_zero.1 (h1.trans ?_)
  rw [hf, hab, smul_zero, sub_self, zero_smul, add_zero]

/-- **A rule from morphisms sees only the lines.** If a vertex is equal on the letters of a strand, and their weights add to zero, then
`k` times it is zero on each letter. -/
theorem blind_to_weights {ι : Type*} [Fintype ι] (f : A →+ M) (w : ι → A) (hw : ∑ a, w a = 0)
    (hb : ∀ a b, f (w a) = f (w b)) (a : ι) : Fintype.card ι • f (w a) = 0 := by
  have h : ∑ b, f (w b) = 0 := by rw [← map_sum, hw, map_zero]
  rw [Finset.sum_congr rfl fun b _ => hb b a, sum_const, card_univ] at h
  exact h

/-- A state with its antimatter partner has total charge zero, so a vertex on the whole is zero. -/
theorem pair_total (f : A →+ M) (x : A) : f (x + -x) = 0 := by rw [add_neg_cancel, map_zero]

/-- **The loops on the state and on its partner are equal**, and the exchange between the two cancels their sum. -/
theorem pair_loops {R : Type*} [CommRing R] (f : A →+ R) (x : A) :
    f (-x) ^ 2 = f x ^ 2 ∧ f x ^ 2 + f (-x) ^ 2 = 2 * f x ^ 2 ∧
      f x ^ 2 + f (-x) ^ 2 + 2 * (f x * f (-x)) = 0 := by
  rw [map_neg]
  refine ⟨by ring, by ring, by ring⟩

end Vertex

/-- **Any symmetric exchange with the vacuum's direction removed.** `a` and `b` are the exchanges of the weight and of the line, `m` the one
between them. -/
theorem screened_rank_two {R : Type*} [CommRing R] (a b m h₁ h₂ x₁ x₂ y₁ y₂ : R) :
    (a * h₁ * h₁ + m * (h₁ * h₂ + h₂ * h₁) + b * h₂ * h₂) * (a * x₁ * y₁ + m * (x₁ * y₂ + x₂ * y₁) + b * x₂ * y₂) -
      (a * x₁ * h₁ + m * (x₁ * h₂ + x₂ * h₁) + b * x₂ * h₂) * (a * h₁ * y₁ + m * (h₁ * y₂ + h₂ * y₁) + b * h₂ * y₂) =
    (a * b - m ^ 2) * ((h₁ * x₂ - h₂ * x₁) * (h₁ * y₂ - h₂ * y₁)) := by
  ring

section Sum

variable {ι R : Type*} [DecidableEq ι] [CommRing R] (c : ι → R)

/-- The sum of the charges over all exterior states. -/
theorem sum_exterior (s : Finset ι) : 2 * ∑ t ∈ s.powerset, ∑ a ∈ t, c a = 2 ^ s.card * ∑ a ∈ s, c a := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    have h : ∑ t ∈ s.powerset, ∑ a ∈ insert i t, c a = 2 ^ s.card * c i + ∑ t ∈ s.powerset, ∑ a ∈ t, c a := by
      rw [Finset.sum_congr rfl fun t ht => sum_insert fun h => hi (mem_powerset.1 ht h), sum_add_distrib, sum_const,
        card_powerset, nsmul_eq_mul]
      push_cast; ring
    rw [sum_powerset_insert hi, h, card_insert_of_notMem hi, sum_insert hi]
    linear_combination 2 * ih

/-- **The sum of the squared charges over all exterior states of the letters in `s`**, matter and antimatter together:
`4 Σ Q² = 2ⁿ (Σ c² + (Σ c)²)`. -/
theorem sum_sq_exterior (s : Finset ι) :
    4 * ∑ t ∈ s.powerset, (∑ a ∈ t, c a) ^ 2 = 2 ^ s.card * (∑ a ∈ s, c a ^ 2 + (∑ a ∈ s, c a) ^ 2) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    have h : ∑ t ∈ s.powerset, (∑ a ∈ insert i t, c a) ^ 2 =
        2 ^ s.card * c i ^ 2 + 2 * c i * ∑ t ∈ s.powerset, ∑ a ∈ t, c a + ∑ t ∈ s.powerset, (∑ a ∈ t, c a) ^ 2 := by
      have : ∀ t ∈ s.powerset, (∑ a ∈ insert i t, c a) ^ 2 =
          c i ^ 2 + 2 * c i * ∑ a ∈ t, c a + (∑ a ∈ t, c a) ^ 2 := fun t ht => by
        rw [sum_insert fun h => hi (mem_powerset.1 ht h)]; ring
      rw [Finset.sum_congr rfl this, sum_add_distrib, sum_add_distrib, sum_const, card_powerset, nsmul_eq_mul, ← mul_sum]
      push_cast; ring
    rw [sum_powerset_insert hi, h, card_insert_of_notMem hi, sum_insert hi, sum_insert hi]
    linear_combination 2 * ih + 4 * c i * sum_exterior c s

/-- **Matter and antimatter have the same sum**: for an odd number of letters with total charge zero, taking the complement exchanges the
even and the odd states and changes the sign of the charge. -/
theorem matter_eq_antimatter [Fintype ι] (hn : Odd (Fintype.card ι)) (h0 : ∑ a, c a = 0) :
    ∑ t : Finset ι with Even t.card, (∑ a ∈ t, c a) ^ 2 = ∑ t : Finset ι with ¬ Even t.card, (∑ a ∈ t, c a) ^ 2 := by
  have hp : ∀ t : Finset ι, Even tᶜ.card ↔ ¬ Even t.card := fun t => by
    have := card_add_card_compl t
    rw [← this, Nat.odd_add] at hn
    rw [← hn, Nat.not_even_iff_odd]
  refine sum_nbij' (·ᶜ) (·ᶜ) ?_ ?_ (fun t _ => compl_compl t) (fun t _ => compl_compl t) fun t _ => ?_
  · intro t ht
    simp only [mem_filter, mem_univ, true_and] at ht ⊢
    rw [hp]; exact not_not.2 ht
  · intro t ht
    simp only [mem_filter, mem_univ, true_and] at ht ⊢
    exact (hp t).2 ht
  · have := sum_add_sum_compl t c
    rw [h0] at this
    rw [eq_neg_of_add_eq_zero_left this, neg_sq]

end Sum

/-! ### States of one object -/

section OneObject

open CategoryTheory

variable {R C : Type*} [CommRing R] [Category C]

/-- **No rule built from morphisms separates states of one object.** `F` is a fibre and `g` an automorphism of the space of states that commutes
with every process of the object. A rule reads a state `x` through a process `f` and a functional that `g` does not change. Then it gives `x` and
`g x` the same number. -/
theorem same_reading (F : C ⥤ ModuleCat R) {X : C} (g : F.obj X ≃ₗ[R] F.obj X)
    (hg : ∀ (f : X ⟶ X) (x : F.obj X), (F.map f).hom (g x) = g ((F.map f).hom x))
    (ρ : F.obj X → R) (hρ : ∀ x, ρ (g x) = ρ x) (f : X ⟶ X) (x : F.obj X) :
    ρ ((F.map f).hom (g x)) = ρ ((F.map f).hom x) := by
  rw [hg, hρ]

/-- **If the processes of the object are numbers, one number serves all states**, with no symmetry assumed. -/
theorem one_number [Preadditive C] [Linear R C] (F : C ⥤ ModuleCat R) [F.Additive] [F.Linear R] {X : C}
    (hX : ∀ f : X ⟶ X, ∃ r : R, f = r • 𝟙 X) (f : X ⟶ X) : ∃ r : R, ∀ x : F.obj X, (F.map f).hom x = r • x := by
  obtain ⟨r, rfl⟩ := hX f
  exact ⟨r, fun x => by rw [F.map_smul, F.map_id]; rfl⟩

/-- **A chosen direction separates.** On two letters, the volume with a chosen state `h` is zero on the multiples of `h` only, if `h` has an
entry that is a unit. -/
theorem direction_separates {h₁ h₂ : R} (hu : IsUnit h₁) (x₁ x₂ : R) :
    h₁ * x₂ - h₂ * x₁ = 0 ↔ ∃ r, x₁ = r * h₁ ∧ x₂ = r * h₂ := by
  obtain ⟨v, hv⟩ := hu.exists_left_inv
  constructor
  · intro e
    exact ⟨v * x₁, by linear_combination (-x₁) * hv, by linear_combination v * e - x₂ * hv⟩
  · rintro ⟨r, rfl, rfl⟩
    ring

end OneObject

/-! ### The common factor -/

/-- **Two free data.** Multiplying both exchanges by `t`, the scale of the action, multiplies the common factor by `t`. With `factor_free` of
`PhotonLoopCharges`, where the first exchange is kept and the second changes, the scale and the ratio are two data and neither replaces the
other. -/
theorem factor_scales {R : Type*} [CommRing R] (a b e t : R) (h : (a + b) * e = a * b) :
    (t * a + t * b) * (t * e) = (t * a) * (t * b) := by
  linear_combination t ^ 2 * h

/-- **One action with one trace leaves the scale only.** If the inverse exchanges are `f n` and `f m`, with one scale `f` and the traces `n`, `m`
of the squared weight and line charge, the inverse common factor is `f (n + m)`. -/
theorem factor_of_one_trace {R : Type*} [CommRing R] (a b e f n m : R) (ha : a * (f * n) = 1) (hb : b * (f * m) = 1)
    (he : e * (f * (n + m)) = 1) : (a + b) * e = a * b := by
  linear_combination (-(b * e)) * ha - a * e * hb + a * b * he

section Trace

variable {ι R : Type*} [DecidableEq ι] [CommRing R] (c d : ι → R)

/-- The sum of the product of two charges over all exterior states. -/
theorem sum_mul_exterior (s : Finset ι) :
    4 * ∑ t ∈ s.powerset, (∑ a ∈ t, c a) * ∑ a ∈ t, d a =
      2 ^ s.card * (∑ a ∈ s, c a * d a + (∑ a ∈ s, c a) * ∑ a ∈ s, d a) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert i s hi ih =>
    have h : ∑ t ∈ s.powerset, (∑ a ∈ insert i t, c a) * ∑ a ∈ insert i t, d a =
        2 ^ s.card * (c i * d i) + c i * ∑ t ∈ s.powerset, ∑ a ∈ t, d a + d i * ∑ t ∈ s.powerset, ∑ a ∈ t, c a +
          ∑ t ∈ s.powerset, (∑ a ∈ t, c a) * ∑ a ∈ t, d a := by
      have : ∀ t ∈ s.powerset, (∑ a ∈ insert i t, c a) * ∑ a ∈ insert i t, d a =
          c i * d i + c i * ∑ a ∈ t, d a + d i * ∑ a ∈ t, c a + (∑ a ∈ t, c a) * ∑ a ∈ t, d a := fun t ht => by
        rw [sum_insert fun h => hi (mem_powerset.1 ht h), sum_insert fun h => hi (mem_powerset.1 ht h)]; ring
      rw [Finset.sum_congr rfl this, sum_add_distrib, sum_add_distrib, sum_add_distrib, sum_const, card_powerset,
        nsmul_eq_mul, ← mul_sum, ← mul_sum]
      push_cast; ring
    rw [sum_powerset_insert hi, h, card_insert_of_notMem hi, sum_insert hi, sum_insert hi, sum_insert hi]
    linear_combination 2 * ih + 2 * c i * sum_exterior d s + 2 * d i * sum_exterior c s

end Trace

/-! ### The Standard Model as a substitution -/

/-- With the vacuum `(2 T, 6 Y) = (-1, 3)` the charge `det (h, x)` is `-6 Q`. -/
theorem standard_charge (x : ℤ × ℤ) : detCharge (-1, 3) x = -(3 * x.1 + x.2) := by rw [detCharge]; ring

/-- Three times the electric charges of the five letters: three colours of `W ⊗ L^(-2)`, and the two components of `V ⊗ L^3`. -/
def letters : Fin 5 → ℤ := ![-1, -1, -1, 3, 0]

/-- **One generation**: nine times the sum of `Q²` is `48` over the matter and `48` over the antimatter, so the sums of `Q²` are
`16/3` and `16/3`. -/
theorem one_generation :
    ∑ a, letters a = 0 ∧ (∑ t : Finset (Fin 5) with Even t.card, (∑ a ∈ t, letters a) ^ 2 = 48) ∧
      ∑ t : Finset (Fin 5) with ¬ Even t.card, (∑ a ∈ t, letters a) ^ 2 = 48 := by
  have h0 : ∑ a, letters a = 0 := by decide
  have h1 := matter_eq_antimatter letters (by decide) h0
  have h2 := sum_sq_exterior letters univ
  have h3 : ∑ a, letters a ^ 2 = 12 := by decide
  rw [h0, h3, powerset_univ, ← sum_filter_add_sum_filter_not univ (fun t : Finset (Fin 5) => Even t.card), ← h1,
    card_univ, Fintype.card_fin] at h2
  refine ⟨h0, ?_, ?_⟩ <;> linarith

end QOU.Electromagnetism.GenericChargeVertex
