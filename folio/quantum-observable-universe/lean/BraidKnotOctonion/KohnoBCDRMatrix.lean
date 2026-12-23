import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Jimbo's R-matrix for so(N) and sp(N): Hecke part, inverse, skein relation

Stage 1b of Kohno's Theorem 1.2.8 in types B, C, D.

-/

namespace QOU.KohnoBCD.RMatrix

open Finset

section AntiBlock

variable {K I : Type*} [CommRing K] [LinearOrder I] [Fintype I]
variable (ι : I → I) (q qi : K)

/-- The kernel `K_{i,a}`. -/
def kf (i a : I) : K :=
  (if a = ι i then qi else 0) - (if ι i < a then q - qi else 0)

/-- Strict suffix sum `G x = Σ_{a > x} r a`. -/
def sfx (r : I → K) (x : I) : K := ∑ a ∈ univ.filter (fun a => x < a), r a

/-- The anti-block kernel in the rescaled basis. -/
def tf (r β : I → K) (i a : I) : K :=
  r a * kf ι q qi i a + if i = a then β a else 0

variable {ι}

omit [Fintype I] in
lemma iota_lt_iff (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (a b : I) :
    ι a < b ↔ ι b < a := by
  constructor
  · intro h; have := hlt _ _ h; rwa [hι] at this
  · intro h; have := hlt _ _ h; rwa [hι] at this

omit [Fintype I] [LinearOrder I] in
lemma iota_eq_iff (hι : ∀ a, ι (ι a) = a) (a b : I) : b = ι a ↔ a = ι b := by
  constructor <;> rintro rfl <;> simp [hι]

omit [Fintype I] in
lemma kf_eq (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (a b : I) :
    kf ι q qi a b = (if a = ι b then qi else 0) - (if ι b < a then q - qi else 0) := by
  unfold kf
  simp only [iota_eq_iff hι b a, iota_lt_iff hι hlt a b]

/-- The double sum `Σ_a r a K_{i,a} K_{a,b}`. -/
lemma sum_kf_kf (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (r : I → K)
    (i b : I) :
    ∑ a, r a * kf ι q qi i a * kf ι q qi a b =
      (if ι i = ι b then qi * qi * r (ι i) else 0)
      - (if ι b < ι i then qi * (q - qi) * r (ι i) else 0)
      - (if ι i < ι b then (q - qi) * qi * r (ι b) else 0)
      + (q - qi) * (q - qi) * sfx r (max (ι i) (ι b)) := by
  simp_rw [kf_eq q qi hι hlt _ b]
  unfold kf sfx
  have e : ∀ a, r a * ((if a = ι i then qi else 0) - (if ι i < a then q - qi else 0)) *
      ((if a = ι b then qi else 0) - (if ι b < a then q - qi else 0)) =
      (if a = ι i then (if a = ι b then qi * qi * r a else 0) else 0)
      - (if a = ι i then (if ι b < a then qi * (q - qi) * r a else 0) else 0)
      - (if a = ι b then (if ι i < a then (q - qi) * qi * r a else 0) else 0)
      + (if max (ι i) (ι b) < a then (q - qi) * (q - qi) * r a else 0) := by
    intro a
    simp only [max_lt_iff]
    by_cases h1 : a = ι i <;> by_cases h2 : a = ι b <;> by_cases h3 : ι i < a <;>
      by_cases h4 : ι b < a <;> simp only [h1, h2, h3, h4, if_true, if_false,
        and_true, and_false] <;>
      first | ring1 | (subst_vars; simp_all; done) | (subst_vars; simp_all; ring1) |
        (subst_vars; split_ifs <;> simp_all <;> ring1)
  simp_rw [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, if_true, ← Finset.sum_filter, Finset.mul_sum]

/-- **The square of the anti-block kernel.** Under the suffix-sum recurrence `hG`, with `β` the
diagonal of the Hecke part and `r a r (ι a) = 1`, the anti-block kernel satisfies
`T² = 1 + (q − q⁻¹) T − (q − q⁻¹) z 𝟙 rᵀ`, entrywise. -/
theorem sum_tf_tf (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (r β : I → K)
    (z : K) (hq : q * qi = 1)
    (hβ : ∀ a, β a = if ι a < a then q - qi else if ι a = a then 1 - qi else 0)
    (hmid : ∀ a, ι a = a → r a = 1) (hr : ∀ a, r a * r (ι a) = 1)
    (hG : ∀ x, (q - qi) * sfx r x - qi * r x = β (ι x) - z) (i b : I) :
    ∑ a, tf ι q qi r β i a * tf ι q qi r β a b =
      (if i = b then 1 else 0) + (q - qi) * tf ι q qi r β i b - (q - qi) * z * r b := by
  have expand : ∑ a, tf ι q qi r β i a * tf ι q qi r β a b =
      r b * (∑ a, r a * kf ι q qi i a * kf ι q qi a b)
      + (β b + β i) * r b * kf ι q qi i b + (if i = b then β i * β b else 0) := by
    have e : ∀ a, tf ι q qi r β i a * tf ι q qi r β a b =
        r b * (r a * kf ι q qi i a * kf ι q qi a b)
        + (if a = b then β b * r b * kf ι q qi i b else 0)
        + (if i = a then (β i * r b * kf ι q qi i b + if i = b then β i * β b else 0)
            else 0) := by
      intro a; unfold tf
      by_cases h1 : a = b <;> by_cases h2 : i = a <;> by_cases h3 : i = b <;>
        simp only [h1, h2, h3, if_true, if_false] <;> subst_vars <;>
        first | ring1 | (simp_all; done) | (simp_all; ring1)
    simp only [e, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq, Finset.mem_univ, if_true,
      ← Finset.mul_sum]
    ring
  have il := iota_lt_iff hι hlt
  have β_lt : ∀ a, ι a < a → β a = q - qi := fun a h => by rw [hβ a, if_pos h]
  have β_eq : ∀ a, ι a = a → β a = 1 - qi := fun a h => by
    rw [hβ a, if_neg (by rw [h]; exact lt_irrefl a), if_pos h]
  have β_gt : ∀ a, a < ι a → β a = 0 := fun a h => by
    rw [hβ a, if_neg (not_lt.mpr h.le), if_neg (ne_of_gt h)]
  rw [expand, sum_kf_kf q qi hι hlt]
  unfold tf kf
  rcases lt_trichotomy i b with hib | rfl | hib
  · have h1 : ι b < ι i := hlt _ _ hib
    have hGi := hG (ι i); rw [hι] at hGi
    simp only [if_neg h1.ne', if_pos h1, if_neg (not_lt.mpr h1.le), max_eq_left h1.le,
      if_neg hib.ne]
    rcases lt_trichotomy b (ι i) with h2 | rfl | h2
    · have hi : i < ι i := hib.trans h2
      simp only [if_neg h2.ne, if_neg (not_lt.mpr h2.le), β_gt i hi] at hGi ⊢
      linear_combination (q - qi) * r b * hGi
    · simp only [if_true, lt_irrefl, if_false, β_gt i hib, β_lt (ι i) (by rw [hι]; exact hib)]
        at hGi ⊢
      linear_combination (q - qi) * r (ι i) * hGi
    · have hb : ι b < b := ((il i b).mp h2).trans hib
      simp only [if_neg h2.ne', if_pos h2, β_lt b hb]
      linear_combination (q - qi) * r b * hGi
  · have hGb := hG (ι i); rw [hι] at hGb
    simp only [if_true, lt_irrefl, if_false, max_self]
    rcases lt_trichotomy (ι i) i with h2 | h2 | h2
    · simp only [if_neg h2.ne, if_neg h2.ne', if_pos h2, β_lt i h2] at hGb ⊢
      linear_combination (q - qi) * r i * hGb + r i * r (ι i) * hq + hr i
    · have hri := hmid i h2
      simp only [β_eq i h2, h2, hri, lt_irrefl, if_true, if_false] at hGb ⊢
      linear_combination (q - qi) * hGb
    · simp only [if_neg h2.ne', if_neg h2.ne, if_neg (not_lt.mpr h2.le), β_gt i h2] at hGb ⊢
      linear_combination (q - qi) * r i * hGb + r i * r (ι i) * hq + hr i
  · have h1 : ι i < ι b := hlt _ _ hib
    have hGb := hG (ι b); rw [hι] at hGb
    simp only [if_neg h1.ne, if_neg (not_lt.mpr h1.le), if_pos h1, max_eq_right h1.le,
      if_neg hib.ne']
    rcases lt_trichotomy b (ι i) with h2 | rfl | h2
    · have h3 : i < ι b := by have := hlt _ _ h2; rwa [hι] at this
      simp only [if_neg h2.ne, if_neg (not_lt.mpr h2.le), β_gt b (hib.trans h3)] at hGb ⊢
      linear_combination (q - qi) * r b * hGb
    · simp only [if_true, lt_irrefl, if_false, β_lt i hib, β_gt (ι i) (by rw [hι]; exact hib),
        hι] at hGb ⊢
      linear_combination (q - qi) * r (ι i) * hGb
    · simp only [if_neg h2.ne', if_pos h2, β_lt i (h2.trans hib)] at hGb ⊢
      linear_combination (q - qi) * r b * hGb

/-- **`𝟙` is an eigenvector of the anti-block kernel**, with eigenvalue `z`. -/
theorem sum_tf (hι : ∀ a, ι (ι a) = a) (r β : I → K) (z : K)
    (hG : ∀ x, (q - qi) * sfx r x - qi * r x = β (ι x) - z) (i : I) :
    ∑ a, tf ι q qi r β i a = z := by
  have hGi := hG (ι i); rw [hι] at hGi
  unfold tf kf sfx at *
  simp only [mul_sub, mul_ite, mul_zero, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    Finset.sum_ite_eq', Finset.sum_ite_eq, Finset.mem_univ, if_true, ← Finset.sum_filter,
    ← Finset.sum_mul] at hGi ⊢
  linear_combination -hGi

/-- **`r` is a left eigenvector of the anti-block kernel**, with eigenvalue `z`. -/
theorem sum_r_tf (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (r β : I → K)
    (z : K) (hG : ∀ x, (q - qi) * sfx r x - qi * r x = β (ι x) - z) (b : I) :
    ∑ i, r i * tf ι q qi r β i b = z * r b := by
  have hGb := hG (ι b); rw [hι] at hGb
  unfold tf
  simp_rw [kf_eq q qi hι hlt _ b]
  unfold sfx at hGb
  simp only [mul_add, mul_sub, mul_ite, mul_zero, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq, Finset.mem_univ, if_true,
    ← Finset.sum_filter] at hGb ⊢
  rw [← Finset.sum_mul, ← Finset.sum_mul]
  linear_combination -(r b) * hGb

end AntiBlock

end QOU.KohnoBCD.RMatrix
