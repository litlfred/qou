import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import QOU.Electromagnetism.PairEnergy

/-!
# The form of the photon field's energy, and the Coulomb pair term

Ref: [leitner2026] `thm:bring-s5-isotropy-and-lattice-greens-pole` (the hyperplane `W₄ ⊂ R⁵` of
sum zero with its permutations) and row 1 of the Standard-Model list (`−¼ B²`).

A field strength on `W₄` is an antisymmetric family `F i j` on five indices whose rows sum to zero.

* `energy_unique`: a quadratic form in `F` that is invariant under all permutations of the five
  coordinates is one constant times `∑ F i j ²`. No other term is possible, and nothing is divided.
* `curl_sq`: for `F = k ∧ A` this is `2 (|k|² |A|² − (k·A)²)`.
* `static_isotropic`: a potential `φ t` along any time direction `t`, with `k ⊥ t`, costs
  `2 φ² |t|² |k|²`: the static energy is isotropic in space for every choice of `t`.
* `wick_sign`: with `i² = −1`, the potential `i φ t` gives the opposite sign.
* `quartic_excluded`: among the invariants `|k|²|A|²`, `(k·A)²`, `∑ k²A²` of second order in each
  argument, gauge invariance removes the anisotropic one.
* `charge_product`: for point charges `Q₁`, `Q₂` and Green function `G`, the pair term of the
  Lagrangian is `−2 Q₁ Q₂ G`, for the action with twice the usual normalisation.

Not claimed: that the model contains such a field, the size of the constant, or the charges.
-/

namespace QOU.Electromagnetism.FieldEnergyForm

open Finset

variable {R : Type*} [CommRing R]

/-- The general quadratic form in the field strength. -/
def energy (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R) (F : Fin 5 → Fin 5 → R) : R :=
  ∑ i, ∑ j, F i j * ∑ k, ∑ l, c i j k l * F k l

/-- The one constant that the symmetry leaves. -/
def strength (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R) : R :=
  c 0 1 0 1 - c 0 1 1 0 - c 0 1 0 2 - c 0 1 2 1 + c 0 1 2 0 + c 0 1 1 2

/-- A permutation that carries four distinct indices to four given distinct ones. -/
theorem exists_perm {i j k l : Fin 5} (hij : i ≠ j) (hik : i ≠ k) (hil : i ≠ l) (hjk : j ≠ k)
    (hjl : j ≠ l) (hkl : k ≠ l) :
    ∃ σ : Equiv.Perm (Fin 5), σ 0 = i ∧ σ 1 = j ∧ σ 2 = k ∧ σ 3 = l := by
  let s₁ := Equiv.swap 0 i
  let s₂ := s₁.trans (Equiv.swap (s₁ 1) j)
  let s₃ := s₂.trans (Equiv.swap (s₂ 2) k)
  refine ⟨s₃.trans (Equiv.swap (s₃ 3) l), ?_⟩
  revert i j k l; decide

/-- Three distinct indices leave room for a fourth. -/
theorem exists_fourth (i j k : Fin 5) : ∃ l, i ≠ l ∧ j ≠ l ∧ k ≠ l := by
  revert i j k; decide

/-- **One constant.** A permutation-invariant quadratic form in the field strength on `W₄` is a
multiple of `∑ F i j ²`. -/
theorem energy_unique (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R)
    (hc : ∀ (σ : Equiv.Perm (Fin 5)) i j k l, c (σ i) (σ j) (σ k) (σ l) = c i j k l)
    (F : Fin 5 → Fin 5 → R) (hF : ∀ i j, F j i = -F i j) (hd : ∀ i, F i i = 0)
    (hs : ∀ i, ∑ j, F i j = 0) :
    energy c F = strength c * ∑ i, ∑ j, F i j ^ 2 := by
  have hs' : ∀ j, ∑ i, F i j = 0 := fun j => by
    rw [sum_congr rfl fun i _ => hF j i, sum_neg_distrib, hs, neg_zero]
  have key : ∀ i j, i ≠ j → ∑ k, ∑ l, c i j k l * F k l = strength c * F i j := by
    intro i j hij
    have hg : ∀ k l, c i j k l * F k l =
        c 0 1 2 3 * F k l
        + (if k = i then (c 0 1 0 2 - c 0 1 2 3) * F i l else 0)
        + (if k = j then (c 0 1 1 2 - c 0 1 2 3) * F j l else 0)
        + (if l = j then (c 0 1 2 1 - c 0 1 2 3) * F k j else 0)
        + (if l = i then (c 0 1 2 0 - c 0 1 2 3) * F k i else 0)
        + (if k = i then if l = j then
            (c 0 1 0 1 - c 0 1 0 2 - c 0 1 2 1 + c 0 1 2 3) * F i j else 0 else 0)
        + (if k = j then if l = i then
            (c 0 1 1 0 - c 0 1 1 2 - c 0 1 2 0 + c 0 1 2 3) * F j i else 0 else 0) := by
      intro k l
      by_cases hkl : k = l
      · subst hkl
        by_cases h1 : k = i
        · subst h1; simp [hd, hij]
        · by_cases h2 : k = j
          · subst h2; simp [hd, h1]
          · simp [hd, h1, h2]
      have three : ∀ m, i ≠ m → j ≠ m → ∃ σ : Equiv.Perm (Fin 5), σ 0 = i ∧ σ 1 = j ∧ σ 2 = m := by
        intro m him hjm
        obtain ⟨n, h1, h2, h3⟩ := exists_fourth i j m
        obtain ⟨σ, a, b, d, _⟩ := exists_perm hij him h1 hjm h2 h3
        exact ⟨σ, a, b, d⟩
      by_cases hki : k = i
      · subst hki
        by_cases hlj : l = j
        · subst hlj
          obtain ⟨m, h1, h2, _⟩ := exists_fourth k l l
          obtain ⟨σ, a, b, _⟩ := three m h1 h2
          have := hc σ 0 1 0 1
          rw [a, b] at this
          simp [hij, hij.symm, this]; ring
        · obtain ⟨σ, a, b, d⟩ := three l hkl (Ne.symm hlj)
          have := hc σ 0 1 0 2
          rw [a, b, d] at this
          simp [hij, hlj, Ne.symm hkl, this]; ring
      by_cases hkj : k = j
      · subst hkj
        by_cases hli : l = i
        · subst hli
          obtain ⟨m, h1, h2, _⟩ := exists_fourth l k k
          obtain ⟨σ, a, b, _⟩ := three m h1 h2
          have := hc σ 0 1 1 0
          rw [a, b] at this
          simp [hij, hij.symm, this]; ring
        · obtain ⟨σ, a, b, d⟩ := three l (Ne.symm hli) hkl
          have := hc σ 0 1 1 2
          rw [a, b, d] at this
          simp [hki, hli, Ne.symm hkl, this]; ring
      by_cases hlj : l = j
      · subst hlj
        obtain ⟨σ, a, b, d⟩ := three k (Ne.symm hki) (Ne.symm hkj)
        have := hc σ 0 1 2 1
        rw [a, b, d] at this
        simp [hki, hkj, hij.symm, this]; ring
      by_cases hli : l = i
      · subst hli
        obtain ⟨σ, a, b, d⟩ := three k (Ne.symm hki) (Ne.symm hkj)
        have := hc σ 0 1 2 0
        rw [a, b, d] at this
        simp [hki, hkj, hij, this]; ring
      obtain ⟨σ, a, b, d, e⟩ := exists_perm hij (Ne.symm hki) (Ne.symm hli) (Ne.symm hkj)
        (Ne.symm hlj) hkl
      have := hc σ 0 1 2 3
      rw [a, b, d, e] at this
      simp [hki, hkj, hli, hlj, this]
    have row : ∀ (a : R) m, ∑ l, a * F m l = 0 := fun a m => by rw [← mul_sum, hs, mul_zero]
    have col : ∀ (a : R) m, ∑ k, a * F k m = 0 := fun a m => by rw [← mul_sum, hs', mul_zero]
    have ite_row : ∀ (a : R) m, ∑ k, ∑ l, (if k = m then a * F m l else 0) = 0 := fun a m => by
      rw [sum_comm]; simp only [sum_ite_eq', mem_univ, if_true, row]
    have ite_col : ∀ (a : R) m, ∑ k, ∑ l, (if l = m then a * F k m else 0) = 0 := fun a m => by
      simp only [sum_ite_eq', mem_univ, if_true, col]
    have ite_two : ∀ (a : R) (m n : Fin 5), ∑ k, ∑ l, (if k = m then if l = n then a else 0 else 0) = a :=
      fun a m n => by
        rw [sum_eq_single m (fun b _ hb => by simp [hb]) (by simp)]; simp
    simp only [hg, sum_add_distrib, row, ite_row, ite_col, ite_two, sum_const_zero, hF i j]
    rw [strength]; ring
  rw [energy, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [mul_sum]
  refine sum_congr rfl fun j _ => ?_
  by_cases hij : i = j
  · subst hij; rw [hd]; ring
  · rw [key i j hij]; ring

/-! ## The field of a potential -/

/-- The scalar product of `R⁵`, restricted to `W₄`. -/
def dot (x y : Fin 5 → R) : R := ∑ i, x i * y i

/-- The field strength of the potential `A` at wave vector `k`. -/
def curl (k A : Fin 5 → R) (i j : Fin 5) : R := k i * A j - k j * A i

theorem curl_antisymm (k A : Fin 5 → R) (i j : Fin 5) : curl k A j i = -curl k A i j := by
  simp only [curl]; ring

theorem curl_diag (k A : Fin 5 → R) (i : Fin 5) : curl k A i i = 0 := by
  simp only [curl]; ring

theorem curl_row {k A : Fin 5 → R} (hk : ∑ i, k i = 0) (hA : ∑ i, A i = 0) (i : Fin 5) :
    ∑ j, curl k A i j = 0 := by
  simp only [curl, sum_sub_distrib, ← mul_sum, ← sum_mul, hk, hA]; ring

/-- **Gauge invariance.** -/
theorem curl_gauge (k A : Fin 5 → R) (r : R) : curl k (fun i => A i + r * k i) = curl k A := by
  funext i j; simp only [curl]; ring

/-- **Lagrange's identity.** -/
theorem curl_sq (k A : Fin 5 → R) :
    ∑ i, ∑ j, curl k A i j ^ 2 = 2 * (dot k k * dot A A - dot k A ^ 2) := by
  simp only [curl, dot, Fin.sum_univ_five]; ring

/-- **The energy of a potential** for every invariant form. -/
theorem energy_curl (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R)
    (hc : ∀ (σ : Equiv.Perm (Fin 5)) i j k l, c (σ i) (σ j) (σ k) (σ l) = c i j k l)
    {k A : Fin 5 → R} (hk : ∑ i, k i = 0) (hA : ∑ i, A i = 0) :
    energy c (curl k A) = strength c * (2 * (dot k k * dot A A - dot k A ^ 2)) := by
  rw [energy_unique c hc _ (curl_antisymm k A) (curl_diag k A) (curl_row hk hA), curl_sq]

/-- **The static energy is isotropic**, whatever the direction `t` of time. -/
theorem static_isotropic (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R)
    (hc : ∀ (σ : Equiv.Perm (Fin 5)) i j k l, c (σ i) (σ j) (σ k) (σ l) = c i j k l)
    {k t : Fin 5 → R} (hk : ∑ i, k i = 0) (ht : ∑ i, t i = 0) (hkt : dot k t = 0) (φ : R) :
    energy c (curl k fun i => φ * t i) = 2 * strength c * dot t t * (φ ^ 2 * dot k k) := by
  have hA : ∑ i, φ * t i = 0 := by rw [← mul_sum, ht, mul_zero]
  have h1 : dot (fun i => φ * t i) (fun i => φ * t i) = φ ^ 2 * dot t t := by
    simp only [dot, mul_sum]; exact sum_congr rfl fun i _ => by ring
  have h2 : dot k (fun i => φ * t i) = φ * dot k t := by
    simp only [dot, mul_sum]; exact sum_congr rfl fun i _ => by ring
  rw [energy_curl c hc hk hA, h1, h2, hkt]; ring

/-- **The sign of time.** For real time the potential along `t` carries a factor `i` with
`i² = −1`; its energy term changes sign against the terms along space. -/
theorem wick_sign (c : Fin 5 → Fin 5 → Fin 5 → Fin 5 → R)
    (hc : ∀ (σ : Equiv.Perm (Fin 5)) i j k l, c (σ i) (σ j) (σ k) (σ l) = c i j k l)
    {k t : Fin 5 → R} (hk : ∑ i, k i = 0) (ht : ∑ i, t i = 0) (hkt : dot k t = 0) (φ : R)
    {I : R} (hI : I ^ 2 = -1) :
    energy c (curl k fun i => (I * φ) * t i) = -energy c (curl k fun i => φ * t i) := by
  rw [static_isotropic c hc hk ht hkt, static_isotropic c hc hk ht hkt, mul_pow, hI]; ring

/-- **Gauge invariance removes the anisotropic invariant.** If
`a |k|²|A|² + b (k·A)² + d ∑ kᵢ²Aᵢ²` vanishes on every pure gauge `A = k` of `W₄`, then `4 d = 0`
and `8 (a + b) = 0`. -/
theorem quartic_excluded (a b d : R)
    (h : ∀ k : Fin 5 → R, ∑ i, k i = 0 →
      a * (dot k k * dot k k) + b * dot k k ^ 2 + d * ∑ i, k i ^ 2 * k i ^ 2 = 0) :
    4 * d = 0 ∧ 8 * (a + b) = 0 := by
  have h1 := h (fun i => if i = 0 then 1 else if i = 1 then -1 else 0) (by simp [Fin.sum_univ_five])
  have h2 := h (fun i => if i = 4 then 0 else if i = 0 ∨ i = 2 then 1 else -1)
    (by simp [Fin.sum_univ_five])
  simp [dot, Fin.sum_univ_five] at h1 h2
  constructor
  · linear_combination 4 * h1 - h2
  · linear_combination h2 - 2 * h1

/-! ## Two point charges -/

/-- **The Coulomb pair term.** Let `B` be the static quadratic form on potentials `V → R` and `G x`
the potential of a unit charge at `x`. For charges `Q₁` at `x` and `Q₂` at `y` the stationary value
is the two separate values minus `2 Q₁ Q₂ G y x`: the product of the charges, times one function of
the two places, with a minus sign in the Lagrangian. -/
theorem charge_product {V : Type*} {B : (V → R) →+ (V → R) →+ R} (hB : ∀ u v, B u v = B v u)
    (hl : ∀ (r : R) u v, B (fun z => r * u z) v = r * B u v) {G : V → V → R}
    (hG : ∀ x v, B (G x) v = v x) (x y : V) (Q₁ Q₂ : R) (J : V → R → (V → R) →+ R)
    (hJ : ∀ x Q v, J x Q v = Q * v x) :
    PairEnergy.action B (J x Q₁ + J y Q₂) ((fun z => Q₁ * G x z) + fun z => Q₂ * G y z) =
      PairEnergy.action B (J x Q₁) (fun z => Q₁ * G x z)
        + PairEnergy.action B (J y Q₂) (fun z => Q₂ * G y z) - 2 * (Q₁ * Q₂ * G y x) := by
  have hs : ∀ x Q, PairEnergy.Solves B (J x Q) fun z => Q * G x z := fun x Q => by
    ext v; rw [hl, hG, hJ]
  rw [(PairEnergy.pair_energy hB (hs x Q₁) (hs y Q₂)).2, hJ]; ring

end QOU.Electromagnetism.FieldEnergyForm
