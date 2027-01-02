import CompactQuantumMetrics.DatumSharedCentre

/-!
# The shared centre of the Standard Model is `ℤ/6`

A datum with two strands: `i` of degree three and `j` of degree two, and a line `L` of charge `g`. Strand `i` carries the
charge `x` and strand `j` the charge `y`, so the matter is `Y i ⊗ L^x`, `Y j ⊗ L^y` and the duals. The charges balance,
`3 x + 2 y = 0`, and are coprime, so that the charge of `L` is the unit of charge.

* `order_eq_six`: the order of the shared centre is six.
* `line_occurs_iff`: **the line `L^m` occurs, without a strand, exactly if `m` is a multiple of six.**
* `shared_centre_roots`: the shared centre, with values in a commutative group, is the group of sixth roots of one.
* `six_dvd_charge`: let `m` be the charge of `L` on an object that occurs, `n` its number of strands of degree three, and `t` an
  integer with the parity of its number of strands of degree two. Then `3 t + m` is `x n` modulo six.
* `charge_whole`: so if `n` is a multiple of three, `3 t + m` is a multiple of six.

These two are arithmetic. They are about the electric charge once `t` is read as twice the third component of isospin and
`± m / 6` as the hypercharge, which are choices and not results.

The degrees two and three are put in.
-/

set_option autoImplicit false

open CategoryTheory MathlibExt.StrandsSplit MathlibExt.ForceOfAStrand MathlibExt.SharedCentre QOU.QuantumUniverse

namespace QOU.StandardModel.SharedCentre

universe u

section Numbers

variable {ι : Type*} [Fintype ι] {k : ι → ℕ} {c : ι → ℤ} {i j : ι} (hall : ∀ l, l = i ∨ l = j) (hi : k i = 3) (hj : k j = 2)
  (hb : 3 * c i + 2 * c j = 0) (hc : IsCoprime (c i) (c j))

omit [Fintype ι] in
include hb hc in
/-- Balanced coprime charges are `∓ 2` and `± 3`. -/
theorem charges : c i = -2 ∧ c j = 3 ∨ c i = 2 ∧ c j = -3 := by
  obtain ⟨t, ht⟩ : ∃ t, c i = -2 * t ∧ c j = 3 * t := ⟨-(c i / 2), by omega, by omega⟩
  have h1 : IsUnit t := hc.isUnit_of_dvd' ⟨-2, by rw [ht.1]; ring⟩ ⟨3, by rw [ht.2]; ring⟩
  rcases Int.isUnit_iff.1 h1 with h | h <;> subst h
  · exact .inl ⟨ht.1, ht.2⟩
  · exact .inr ⟨ht.1, ht.2⟩

include hall hi hj hb hc in
/-- **The order is six.** -/
theorem order_eq_six : order k c = 6 := by
  refine Nat.dvd_antisymm ?_ ((order_dvd_iff k c).2 fun l => ?_)
  · have h1 := (order_dvd_iff k c).1 dvd_rfl i
    rw [hi] at h1
    rcases charges hb hc with h | h <;> rw [h.1] at h1 <;> exact Int.natCast_dvd_natCast.1 (by simpa using h1)
  · rcases hall l with rfl | rfl
    · rw [hi]; rcases charges hb hc with h | h <;> rw [h.1] <;> decide
    · rw [hj]; rcases charges hb hc with h | h <;> rw [h.2] <;> decide

include hall hi hj hb hc in
/-- The shared centre, with values in a commutative group `A`, is the group of sixth roots of one in `A`. -/
theorem shared_centre_roots (A : Type*) [CommGroup A] :
    Nonempty (sharedCentre k c A ≃* (powMonoidHom 6 : A →* A).ker) :=
  order_eq_six hall hi hj hb hc ▸ ⟨sharedCentreRoots k c A⟩

include hall hi hj hb hc in
/-- **The arithmetic of the electric charge.** Let `m` be a charge that occurs with `n l` strands of each kind, and let `t` have the parity of the number of
strands of degree two. Then `3 t + m` is `n i * c i` modulo six. -/
theorem six_dvd_charge [DecidableEq ι] (hij : i ≠ j) (n : ι → ℤ) (m t : ℤ)
    (h : ((fun l => ((n l : ℤ) : ZMod (k l))), m) ∈ matter k c) (ht : (2 : ℤ) ∣ t - n j) : (6 : ℤ) ∣ 3 * t + m - n i * c i := by
  rw [mem_matter_int, order_eq_six hall hi hj hb hc] at h
  have e : ∑ l, n l * c l = n i * c i + n j * c j := by
    rw [← Finset.sum_pair (f := fun l => n l * c l) hij]
    exact (Finset.sum_subset (Finset.subset_univ _) fun l _ hl => absurd (hall l) (by simpa using hl)).symm
  rw [e] at h
  obtain ⟨a, ha⟩ := h
  obtain ⟨b, hb'⟩ := ht
  push_cast at ha
  rcases charges hb hc with h1 | h1 <;> rw [h1.1, h1.2] at ha <;> rw [h1.1] <;> omega

include hall hi hj hb hc in
/-- If the number of strands of degree three is a multiple of three, then `3 t + m` is a multiple of six. -/
theorem charge_whole [DecidableEq ι] (hij : i ≠ j) (n : ι → ℤ) (m t : ℤ)
    (h : ((fun l => ((n l : ℤ) : ZMod (k l))), m) ∈ matter k c) (ht : (2 : ℤ) ∣ t - n j) (h3 : (3 : ℤ) ∣ n i) :
    (6 : ℤ) ∣ 3 * t + m := by
  have h1 := six_dvd_charge hall hi hj hb hc hij n m t h ht
  obtain ⟨a, ha⟩ := h3
  rcases charges hb hc with h2 | h2 <;> rw [h2.1, ha] at h1 <;> omega

end Numbers

/-- **Which lines occur in the universe that the matter generates**: those whose charge is a multiple of six. -/
theorem line_occurs_iff {R : Type u} [CommRing R] [Nontrivial R] (D : UniverseDatum R) (hg : ∀ l, (D.strand l).Generic)
    {i j : Fin D.n} (hall : ∀ l, l = i ∨ l = j) (hi : (D.strand i).k = 3) (hj : (D.strand j).k = 2) {c : Fin D.n → ℤ}
    (hb : 3 * c i + 2 * c j = 0) (hc : IsCoprime (c i) (c j)) {g : D.G} (hg1 : ∀ m : ℤ, g ^ m = 1 → m = 0) (m : ℤ) :
    Generated (IsMatter D.Y D.Y' D.line fun l => g ^ c l) (D.line (g ^ m)) ↔ (6 : ℤ) ∣ m := by
  rw [UniverseDatum.linePow_of_matter_iff hg hg1, order_eq_six (k := fun l => (D.strand l).k) hall hi hj hb hc]
  rfl

end QOU.StandardModel.SharedCentre
