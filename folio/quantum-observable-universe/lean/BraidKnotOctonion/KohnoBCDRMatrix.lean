import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Module.Pi
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Data.Fin.Rev
import BraidKnotOctonion.KohnoBCDRMatrixBraid
import Mathlib.Algebra.Group.Units.Hom
import Mathlib.Algebra.Group.Int.Defs
import Mathlib.Algebra.Group.Basic

/-!
# Jimbo's R-matrix for so(N) and sp(N): square, inverse, skein and cubic relations

Stage 1b of Kohno's Theorem 1.2.8 in types B, C, D (Jimbo 1986). On `V ⊗ V`, with a basis
`v_a` indexed by a finite linear order `I` with an order-reversing involution `a ↦ a'`, unit
weights `d`, `c(y, a) = d_y / d_a` and `h = q − q⁻¹`, Jimbo's `Ř` is

* `Ř(v_a ⊗ v_a) = q v_a ⊗ v_a` for `a ≠ a'`;
* `Ř(v_a ⊗ v_b) = v_b ⊗ v_a + [a < b] h v_a ⊗ v_b` for `b ≠ a, a'`;
* on `v_a ⊗ v_{a'}`: the same, with `q⁻¹ v_{a'} ⊗ v_a` (or `v_a ⊗ v_a` at the middle) in place
  of the flip, minus `h Σ_{y > a} c(y, a) v_{y'} ⊗ v_y`.

`E` is the rank-one map `E(v_a ⊗ v_{a'}) = d_a⁻¹ Σ_y d_y v_{y'} ⊗ v_y`.

**Main results**, for every such `I`, over any commutative ring, whenever the weights
`r_a = d_a / d_{a'}` satisfy one suffix-sum recurrence (`hG`):

* `rCheck_sq`: `Ř² = 1 + h Ř − h z E`;
* `rCheck_comp_eOp`, `eOp_comp_rCheck`: `ŘE = EŘ = zE`;
* `rCheck_mul_rInv`, `rInv_mul_rCheck`: `Ř⁻¹ = Ř − h + h E`;
* `skein`: `Ř − Ř⁻¹ = h (1 − E)`; `cubic`: `(Ř − q)(Ř + q⁻¹)(Ř − z) = 0`;
* `eOp_sq`: `E² = (Σ_a r_a) E`;
* the same on `(I → K) ⊗ (I → K)` (`rCheckT`, `eT`), with `rCheckT_tmul` on basis vectors.

`hG_so` and `hG_sp` prove the recurrence for Jimbo's weights `d_i = ε_i s^{2ρ_i}` on `Fin N`,
for `so(N)` (every `N ≥ 2`, `z = q^{1−N}`) and `sp(N)` (every even `N ≥ 2`,
`z = −q^{−1−N}`); `so_rCheckT_cubic` and `sp_rCheckT_cubic` are the resulting statements.

The proof needs no induction on `N`: on the anti-diagonal block, in the basis rescaled by `d`,
`Ř` is the kernel `T_{ia} = r_a (q⁻¹ [i = a'] − h [i > a']) + β_a [i = a]`, and `T²` is
computed entrywise from the recurrence (`sum_tf_tf`). The braid relation is in
`KohnoBCDRMatrixBraid.lean`.

## Base ring (§7c)

Any commutative ring, with `q, q⁻¹` given as elements of product `1` and `s` a unit.
-/

namespace QOU.KohnoBCD.RMatrix

open Finset
open scoped TensorProduct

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
        (subst_vars; split_ifs <;> simp_all)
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
    · simp only [if_neg h2.ne', if_pos h2, β_lt i h2] at hGb ⊢
      linear_combination (q - qi) * r i * hGb + r i * r (ι i) * hq + hr i
    · have hri := hmid i h2
      simp only [β_eq i h2, h2, hri, lt_irrefl, if_true, if_false] at hGb ⊢
      linear_combination (q - qi) * hGb
    · simp only [if_neg h2.ne, if_neg (not_lt.mpr h2.le), β_gt i h2] at hGb ⊢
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
    Finset.sum_sub_distrib, Finset.sum_ite_eq', Finset.mem_univ, if_true,
    ← Finset.sum_filter] at hGb ⊢
  rw [← Finset.sum_mul, ← Finset.sum_mul]
  linear_combination -(r b) * hGb

end AntiBlock

section Full

variable {K I : Type*} [CommRing K] [LinearOrder I] [Fintype I]
variable (ι : I → I) (q qi : K) (d : I → Kˣ)

/-- The weights of the anti-block, `r k = d_k / d_{ι k}`. -/
def rW (k : I) : K := (d k : K) * ((d (ι k))⁻¹ : Kˣ)

/-- The diagonal of the Hecke part on the anti-block. -/
def betaC (a : I) : K := if ι a < a then q - qi else if ι a = a then 1 - qi else 0

/-- **Jimbo's `Ř` on `V ⊗ V`**, written on coordinates `g : I × I → K`, `g (a, b)` the
coefficient of `v_a ⊗ v_b`. With `c(y, a) = d_y / d_a` and `h = q − q⁻¹`:
`Ř(v_a ⊗ v_a) = q v_a ⊗ v_a` (`a ≠ a'`), `Ř(v_a ⊗ v_b) = v_b ⊗ v_a + [a < b] h v_a ⊗ v_b`
(`b ≠ a, a'`), and on `v_a ⊗ v_{a'}` the coefficient of `v_{y'} ⊗ v_y` receives
`− h c(y, a)` for every `y > a`. -/
def rCheckFun (g : I × I → K) (p : I × I) : K :=
  (if p.1 = p.2 then (if ι p.1 = p.1 then g (p.1, p.1) else q * g (p.1, p.1))
    else (if p.2 = ι p.1 then qi else 1) * g (p.2, p.1)
      + (if p.1 < p.2 then (q - qi) * g (p.1, p.2) else 0))
  - (if p.2 = ι p.1 then
      (q - qi) * ∑ a, (if a < p.2 then (d p.2 : K) * ((d a)⁻¹ : Kˣ) * g (a, ι a) else 0)
    else 0)

/-- `Ř` as a linear map on `I × I → K`. -/
def rCheck : (I × I → K) →ₗ[K] (I × I → K) where
  toFun := rCheckFun ι q qi d
  map_add' g h := by
    funext p; unfold rCheckFun
    simp only [Pi.add_apply, mul_add, ite_add_zero, Finset.sum_add_distrib]
    split_ifs <;> ring
  map_smul' c g := by
    funext p; unfold rCheckFun
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    have e : ∀ x : I, (∑ a, (if a < x then (d x : K) * ((d a)⁻¹ : Kˣ) * (c * g (a, ι a))
        else 0)) = c * ∑ a, (if a < x then (d x : K) * ((d a)⁻¹ : Kˣ) * g (a, ι a) else 0) := by
      intro x; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by split_ifs <;> ring
    simp only [e]
    split_ifs <;> ring

/-- **The rank-one `E`**: `E g (x, y) = [y = x'] d_y Σ_a d_a⁻¹ g (a, a')`. -/
def eOp : (I × I → K) →ₗ[K] (I × I → K) where
  toFun g p := if p.2 = ι p.1 then (d p.2 : K) * ∑ a, ((d a)⁻¹ : Kˣ) * g (a, ι a) else 0
  map_add' g h := by
    funext p; simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]; split_ifs <;> ring
  map_smul' c g := by
    funext p
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    split_ifs
    · rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    · ring


variable {ι}

omit [LinearOrder I] in
lemma sum_comp_iota (hι : ∀ a, ι (ι a) = a) (f : I → K) : ∑ k, f (ι k) = ∑ k, f k :=
  Equiv.sum_comp (Function.Involutive.toPerm ι hι) f

omit [Fintype I] in
omit [LinearOrder I] in
lemma rW_mul_inv (k : I) : rW ι d k * ((d k)⁻¹ : Kˣ) = ((d (ι k))⁻¹ : Kˣ) := by
  unfold rW
  rw [mul_comm, ← mul_assoc, ← Units.val_mul, inv_mul_cancel, Units.val_one, one_mul]

/-- **`Ř` on the anti-diagonal block** is the kernel `d_i T_{ik} d_k⁻¹` on the coordinates
`k ↦ g (k', k)`. -/
theorem rCheck_anti (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a)
    (g : I × I → K) (i : I) :
    rCheck ι q qi d g (ι i, i) = ∑ k, (d i : K) * tf ι q qi (rW ι d) (betaC ι q qi) i k *
      ((d k)⁻¹ : Kˣ) * g (ι k, k) := by
  have e : ∀ k, (d i : K) * tf ι q qi (rW ι d) (betaC ι q qi) i k * ((d k)⁻¹ : Kˣ) *
      g (ι k, k) = (if k = ι i then qi * g (i, ι i) else 0)
        - (if ι i < k then (q - qi) * ((d i : K) * ((d (ι k))⁻¹ : Kˣ) * g (ι k, k)) else 0)
        + (if i = k then betaC ι q qi i * g (ι i, i) else 0) := by
    intro k
    have hk := rW_mul_inv (ι := ι) d k
    have hdi : (d i : K) * ((d i)⁻¹ : Kˣ) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    have e0 : (d i : K) * tf ι q qi (rW ι d) (betaC ι q qi) i k * ((d k)⁻¹ : Kˣ) * g (ι k, k) =
        (d i : K) * (rW ι d k * ((d k)⁻¹ : Kˣ)) * kf ι q qi i k * g (ι k, k)
        + (if i = k then betaC ι q qi i * g (ι i, i) else 0) := by
      unfold tf
      split_ifs with h
      · subst h; linear_combination betaC ι q qi i * g (ι i, i) * hdi
      · ring
    rw [e0, hk]
    unfold kf
    by_cases h1 : k = ι i
    · subst h1
      have h2 : ¬ ι i < ι i := lt_irrefl _
      simp only [if_true, h2, if_false, hι]
      linear_combination qi * g (i, ι i) * hdi
    · simp only [h1, if_false]
      split_ifs <;> ring
  simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.sum_ite_eq, Finset.mem_univ, if_true]
  have reidx : ∑ k, (if ι i < k then (q - qi) * ((d i : K) * ((d (ι k))⁻¹ : Kˣ) * g (ι k, k))
      else 0) = ∑ a, (if a < i then (q - qi) * ((d i : K) * ((d a)⁻¹ : Kˣ) * g (a, ι a))
      else 0) := by
    rw [← sum_comp_iota hι (fun a => if a < i then (q - qi) * ((d i : K) * ((d a)⁻¹ : Kˣ) *
      g (a, ι a)) else 0)]
    refine Finset.sum_congr rfl fun k _ => ?_
    simp only [hι, iota_lt_iff hι hlt k i]
  rw [reidx]
  show rCheckFun ι q qi d g (ι i, i) = _
  unfold rCheckFun betaC
  simp only [hι, if_true, Finset.mul_sum, mul_ite, mul_zero]
  by_cases hm : ι i = i
  · rw [if_pos hm, if_pos (by rw [hm]), if_neg (by rw [hm]; exact lt_irrefl i), if_pos hm]
    rw [hm]; ring
  · rw [if_neg hm, if_neg hm]
    split_ifs <;> ring

lemma rCheck_off (g : I × I → K) {x y : I} (hy : y ≠ ι x) :
    rCheck ι q qi d g (x, y) =
      if x = y then q * g (x, x) else g (y, x) + (if x < y then (q - qi) * g (x, y) else 0) := by
  show rCheckFun ι q qi d g (x, y) = _
  unfold rCheckFun
  simp only [if_neg hy, sub_zero, one_mul]
  split_ifs with h1 h2 <;> first | rfl | exact absurd (h1 ▸ h2.symm) hy

omit [LinearOrder I] [Fintype I] in
lemma rW_iota_mul (hι : ∀ a, ι (ι a) = a) (a : I) : rW ι d a * rW ι d (ι a) = 1 := by
  unfold rW; rw [hι]
  have h1 : (d a : K) * ((d a)⁻¹ : Kˣ) = 1 := by rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  have h2 : (d (ι a) : K) * ((d (ι a))⁻¹ : Kˣ) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  linear_combination ((d (ι a) : K) * ((d (ι a))⁻¹ : Kˣ)) * h1 + h2

omit [LinearOrder I] [Fintype I] in
lemma rW_mid (a : I) (h : ι a = a) : rW ι d a = 1 := by
  unfold rW; rw [h, ← Units.val_mul, mul_inv_cancel, Units.val_one]

lemma eOp_anti (g : I × I → K) (hι : ∀ a, ι (ι a) = a) (i : I) :
    eOp ι d g (ι i, i) = (d i : K) * ∑ a, ((d a)⁻¹ : Kˣ) * g (a, ι a) := by
  show (if i = ι (ι i) then _ else _) = _
  rw [if_pos (hι i).symm]

lemma eOp_off (g : I × I → K) {x y : I} (hy : y ≠ ι x) : eOp ι d g (x, y) = 0 := by
  show (if y = ι x then _ else _) = _
  rw [if_neg hy]

/-- **The quadratic relation** `Ř² = 1 + (q − q⁻¹) Ř − (q − q⁻¹) z E`, for any finite linear
order with an order-reversing involution and any unit weights `d`, whenever the suffix sums of
`r = d / d∘ι` satisfy the recurrence `hG`. -/
theorem rCheck_sq (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a)
    (hq : q * qi = 1) (z : K)
    (hG : ∀ x, (q - qi) * sfx (rW ι d) x - qi * rW ι d x = betaC ι q qi (ι x) - z) :
    rCheck ι q qi d ∘ₗ rCheck ι q qi d =
      LinearMap.id + (q - qi) • rCheck ι q qi d - ((q - qi) * z) • eOp ι d := by
  have hdd : ∀ k, (d k : K) * ((d k)⁻¹ : Kˣ) = 1 := fun k => by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  apply LinearMap.ext; intro g; funext ⟨x, y⟩
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.id_apply,
    LinearMap.smul_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hy : y = ι x
  · have hx : x = ι y := by rw [hy, hι]
    subst hx
    rw [rCheck_anti q qi d hι hlt, rCheck_anti q qi d hι hlt, eOp_anti d g hι]
    simp_rw [rCheck_anti q qi d hι hlt g]
    have hTT := sum_tf_tf q qi hι hlt (rW ι d) (betaC ι q qi) z hq (fun a => rfl)
      (rW_mid d) (rW_iota_mul d hι) hG y
    set T := tf ι q qi (rW ι d) (betaC ι q qi)
    have L : ∑ x, (d y : K) * T y x * ((d x)⁻¹ : Kˣ) *
        ∑ k, (d x : K) * T x k * ((d k)⁻¹ : Kˣ) * g (ι k, k) =
        ∑ k, (d y : K) * (∑ x, T y x * T x k) * ((d k)⁻¹ : Kˣ) * g (ι k, k) := by
      simp_rw [Finset.mul_sum, Finset.sum_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun x _ => ?_
      linear_combination (d y : K) * T y x * T x k * ((d k)⁻¹ : Kˣ) * g (ι k, k) * hdd x
    rw [L]
    simp_rw [hTT]
    have hE : ∑ k, (d y : K) * ((if y = k then 1 else 0) + (q - qi) * T y k
        - (q - qi) * z * rW ι d k) * ((d k)⁻¹ : Kˣ) * g (ι k, k) =
        g (ι y, y) + (q - qi) * ∑ k, (d y : K) * T y k * ((d k)⁻¹ : Kˣ) * g (ι k, k)
        - (q - qi) * z * ((d y : K) * ∑ k, ((d (ι k))⁻¹ : Kˣ) * g (ι k, k)) := by
      have e : ∀ k, (d y : K) * ((if y = k then 1 else 0) + (q - qi) * T y k
          - (q - qi) * z * rW ι d k) * ((d k)⁻¹ : Kˣ) * g (ι k, k) =
          (if y = k then g (ι y, y) else 0) + (q - qi) * ((d y : K) * T y k * ((d k)⁻¹ : Kˣ) *
            g (ι k, k)) - (q - qi) * z * ((d y : K) * (((d (ι k))⁻¹ : Kˣ) * g (ι k, k))) := by
        intro k
        rw [← rW_mul_inv d k]
        split_ifs with h
        · subst h; linear_combination g (ι y, y) * hdd y
        · ring
      simp only [e, Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_ite_eq,
        Finset.mem_univ, if_true, ← Finset.mul_sum]
    rw [hE, ← sum_comp_iota hι (fun a => ((d a)⁻¹ : Kˣ) * g (a, ι a))]
    simp only [hι]
  · have hx : x ≠ ι y := fun h => hy (by rw [h, hι])
    rw [rCheck_off q qi d _ hy, rCheck_off q qi d g hy, eOp_off d g hy]
    by_cases hxy : x = y
    · subst hxy; simp only [if_true]
      rw [rCheck_off q qi d g hy, if_pos rfl]
      linear_combination g (x, x) * hq
    · rw [if_neg hxy, if_neg hxy, rCheck_off q qi d g hx, if_neg (Ne.symm hxy)]
      rcases lt_or_gt_of_ne hxy with h | h
      · simp only [if_pos h, if_neg (not_lt.mpr h.le)]; ring
      · simp only [if_neg (not_lt.mpr h.le), if_pos h]; ring


/-- **`ŘE = zE`.** -/
theorem rCheck_comp_eOp (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (z : K)
    (hG : ∀ x, (q - qi) * sfx (rW ι d) x - qi * rW ι d x = betaC ι q qi (ι x) - z) :
    rCheck ι q qi d ∘ₗ eOp ι d = z • eOp ι d := by
  have hdd : ∀ k, ((d k)⁻¹ : Kˣ) * (d k : K) = 1 := fun k => by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  apply LinearMap.ext; intro g; funext ⟨x, y⟩
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hy : y = ι x
  · have hx : x = ι y := by rw [hy, hι]
    subst hx
    rw [rCheck_anti q qi d hι hlt, eOp_anti d g hι]
    simp_rw [eOp_anti d g hι]
    have hT := sum_tf q qi hι (rW ι d) (betaC ι q qi) z hG y
    set S := ∑ a, ((d a)⁻¹ : Kˣ) * g (a, ι a)
    have e : ∀ k, (d y : K) * tf ι q qi (rW ι d) (betaC ι q qi) y k * ((d k)⁻¹ : Kˣ) *
        ((d k : K) * S) = (d y : K) * S * tf ι q qi (rW ι d) (betaC ι q qi) y k := fun k => by
      linear_combination (d y : K) * tf ι q qi (rW ι d) (betaC ι q qi) y k * S * hdd k
    simp only [e, ← Finset.mul_sum, hT]
    ring
  · have hx : x ≠ ι y := fun h => hy (by rw [h, hι])
    rw [rCheck_off q qi d _ hy, eOp_off d g hy]
    split_ifs with hxy
    · subst hxy; rw [eOp_off d g hy]; ring
    · rw [eOp_off d g hx]; ring
    · rw [eOp_off d g hx]; ring

/-- **`EŘ = zE`.** -/
theorem eOp_comp_rCheck (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (z : K)
    (hG : ∀ x, (q - qi) * sfx (rW ι d) x - qi * rW ι d x = betaC ι q qi (ι x) - z) :
    eOp ι d ∘ₗ rCheck ι q qi d = z • eOp ι d := by
  apply LinearMap.ext; intro g; funext ⟨x, y⟩
  simp only [LinearMap.comp_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hy : y = ι x
  · have hx : x = ι y := by rw [hy, hι]
    subst hx
    rw [eOp_anti d _ hι, eOp_anti d g hι]
    have h1 : ∀ a, rCheck ι q qi d g (a, ι a) = ∑ k, (d (ι a) : K) *
        tf ι q qi (rW ι d) (betaC ι q qi) (ι a) k * ((d k)⁻¹ : Kˣ) * g (ι k, k) := fun a => by
      rw [← rCheck_anti q qi d hι hlt g (ι a), hι]
    simp_rw [h1, Finset.mul_sum]
    rw [Finset.sum_comm]
    have hR : ∀ k, ∑ a, ((d a)⁻¹ : Kˣ) * ((d (ι a) : K) *
        tf ι q qi (rW ι d) (betaC ι q qi) (ι a) k * ((d k)⁻¹ : Kˣ) * g (ι k, k)) =
        z * (((d (ι k))⁻¹ : Kˣ) * g (ι k, k)) := fun k => by
      rw [← sum_comp_iota hι]
      simp only [hι]
      have := sum_r_tf q qi hι hlt (rW ι d) (betaC ι q qi) z hG k
      have hk := rW_mul_inv (ι := ι) d k
      have e : ∀ i, ((d (ι i))⁻¹ : Kˣ) * ((d i : K) * tf ι q qi (rW ι d) (betaC ι q qi) i k *
          ((d k)⁻¹ : Kˣ) * g (ι k, k)) = rW ι d i * tf ι q qi (rW ι d) (betaC ι q qi) i k *
          (((d k)⁻¹ : Kˣ) * g (ι k, k)) := fun i => by unfold rW; ring
      simp only [e, ← Finset.sum_mul, this, ← hk]
      ring
    simp only [hR, ← Finset.mul_sum]
    rw [← sum_comp_iota hι (fun a => ((d a)⁻¹ : Kˣ) * g (a, ι a))]
    simp only [hι]; ring
  · rw [eOp_off d _ hy, eOp_off d g hy]; ring


variable (ι) in
/-- **The inverse of `Ř`**: `Ř⁻¹ = Ř − (q − q⁻¹) + (q − q⁻¹) E`. -/
def rInv : Module.End K (I × I → K) :=
  rCheck ι q qi d - (q - qi) • (1 : Module.End K (I × I → K)) + (q - qi) • eOp ι d

section Derived

variable (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (hq : q * qi = 1) (z : K)
  (hG : ∀ x, (q - qi) * sfx (rW ι d) x - qi * rW ι d x = betaC ι q qi (ι x) - z)
include hι hlt hq hG

lemma rCheck_sq' : rCheck ι q qi d * rCheck ι q qi d =
    1 + (q - qi) • rCheck ι q qi d - ((q - qi) * z) • eOp ι d :=
  rCheck_sq q qi d hι hlt hq z hG

omit hq in
lemma rCheck_mul_eOp : rCheck ι q qi d * eOp ι d = z • eOp ι d :=
  rCheck_comp_eOp q qi d hι hlt z hG

omit hq in
lemma eOp_mul_rCheck : eOp ι d * rCheck ι q qi d = z • eOp ι d :=
  eOp_comp_rCheck q qi d hι hlt z hG

theorem rCheck_mul_rInv : rCheck ι q qi d * rInv ι q qi d = 1 := by
  unfold rInv
  rw [mul_add, mul_sub, rCheck_sq' q qi d hι hlt hq z hG, mul_smul_comm, mul_one,
    mul_smul_comm, rCheck_mul_eOp q qi d hι hlt z hG, smul_smul]
  module

theorem rInv_mul_rCheck : rInv ι q qi d * rCheck ι q qi d = 1 := by
  unfold rInv
  rw [add_mul, sub_mul, rCheck_sq' q qi d hι hlt hq z hG, smul_mul_assoc, one_mul,
    smul_mul_assoc, eOp_mul_rCheck q qi d hι hlt z hG, smul_smul]
  module

omit hι hlt hq hG in
/-- **The skein relation** `Ř − Ř⁻¹ = (q − q⁻¹)(1 − E)`. -/
theorem skein : rCheck ι q qi d - rInv ι q qi d = (q - qi) • (1 - eOp ι d) := by
  unfold rInv; module

/-- **The cubic relation** `(Ř − q)(Ř + q⁻¹)(Ř − z) = 0`. -/
theorem cubic : (rCheck ι q qi d - q • 1) * (rCheck ι q qi d + qi • 1) *
    (rCheck ι q qi d - z • 1) = 0 := by
  have h1 : (rCheck ι q qi d - q • 1) * (rCheck ι q qi d + qi • 1) =
      -((q - qi) * z) • eOp ι d := by
    simp only [sub_mul, mul_add, rCheck_sq' q qi d hι hlt hq z hG, mul_smul_comm,
      smul_mul_assoc, mul_one, one_mul]
    match_scalars <;> first | ring1 | linear_combination -hq
  rw [h1, smul_mul_assoc, mul_sub, eOp_mul_rCheck q qi d hι hlt z hG, mul_smul_comm, mul_one,
    sub_self, smul_zero]

end Derived

/-- **`E² = (Σ_a r a) E`.** -/
theorem eOp_sq (hι : ∀ a, ι (ι a) = a) :
    eOp ι d * eOp ι d = (∑ a, rW ι d a) • eOp ι d := by
  apply LinearMap.ext; intro g; funext ⟨x, y⟩
  simp only [Module.End.mul_apply, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul]
  by_cases hy : y = ι x
  · have hx : x = ι y := by rw [hy, hι]
    subst hx
    rw [eOp_anti d _ hι, eOp_anti d g hι]
    have e : ∀ a, ((d a)⁻¹ : Kˣ) * eOp ι d g (a, ι a) =
        rW ι d (ι a) * ∑ b, ((d b)⁻¹ : Kˣ) * g (b, ι b) := fun a => by
      have := eOp_anti d g hι (ι a); rw [hι] at this; rw [this]; unfold rW; rw [hι]; ring
    simp only [e, ← Finset.sum_mul]
    rw [sum_comp_iota hι (rW ι d)]; ring
  · rw [eOp_off d _ hy, eOp_off d g hy]; ring

end Full


section Basis

variable {K I : Type*} [CommRing K] [LinearOrder I] [Fintype I]
variable (ι : I → I) (q qi : K) (d : I → Kˣ)

/-- The basis vector `v_a ⊗ v_b` of `I × I → K`. -/
def ev (p : I × I) : I × I → K := Pi.single p 1

omit [Fintype I] in
lemma ev_apply (p x : I × I) : ev (K := K) p x = if x = p then 1 else 0 := by
  unfold ev; rw [Pi.single_apply]

/-- **`Ř` on basis vectors**, the coefficient form: the coefficient of `v_x ⊗ v_y` in
`Ř (v_a ⊗ v_b)`. -/
theorem rCheck_single_apply (a b x y : I) :
    rCheck ι q qi d (ev (a, b)) (x, y) =
      (if x = y then (if ι x = x then (if x = a ∧ x = b then 1 else 0)
          else q * (if x = a ∧ x = b then 1 else 0))
        else (if y = ι x then qi else 1) * (if y = a ∧ x = b then 1 else 0)
          + (if x < y then (q - qi) * (if x = a ∧ y = b then 1 else 0) else 0))
      - (if y = ι x ∧ a < y ∧ ι a = b then (q - qi) * ((d y : K) * ((d a)⁻¹ : Kˣ)) else 0) := by
  show rCheckFun ι q qi d _ (x, y) = _
  unfold rCheckFun
  have hL : (∑ a', if a' < y then (d y : K) * ((d a')⁻¹ : Kˣ) * ev (a, b) (a', ι a') else 0) =
      if a < y ∧ ι a = b then (d y : K) * ((d a)⁻¹ : Kˣ) else 0 := by
    rw [Finset.sum_eq_single a]
    · by_cases h1 : a < y <;> by_cases h2 : ι a = b <;> simp [h1, h2, ev_apply]
    · intro c _ hc; simp [hc, ev_apply]
    · simp
  simp only [ev_apply, Prod.mk.injEq] at hL ⊢
  rw [hL]
  by_cases h : y = ι x
  · simp only [h, true_and, if_true]
    split_ifs <;> ring
  · simp only [h, false_and, if_false]

/-- The tensor basis `v_a ⊗ v_b` of `V ⊗ V`, `V = I → K`. -/
noncomputable def tBasis : Module.Basis (I × I) K ((I → K) ⊗[K] (I → K)) :=
  (Pi.basisFun K I).tensorProduct (Pi.basisFun K I)

/-- Coordinates `I × I → K` as vectors of `V ⊗ V`. -/
noncomputable def tEquiv : (I × I → K) ≃ₗ[K] (I → K) ⊗[K] (I → K) :=
  (tBasis (K := K) (I := I)).equivFun.symm

/-- **Jimbo's `Ř` as an endomorphism of `V ⊗ V`.** -/
noncomputable def rCheckT : Module.End K ((I → K) ⊗[K] (I → K)) :=
  (tEquiv (K := K) (I := I)).conj (rCheck ι q qi d)

/-- **The rank-one `E` as an endomorphism of `V ⊗ V`.** -/
noncomputable def eT : Module.End K ((I → K) ⊗[K] (I → K)) :=
  (tEquiv (K := K) (I := I)).conj (eOp ι d)

lemma tEquiv_symm_tmul (a b : I) :
    (tEquiv (K := K) (I := I)).symm (Pi.single a 1 ⊗ₜ Pi.single b 1) = ev (a, b) := by
  unfold tEquiv ev
  rw [LinearEquiv.symm_symm, ← Pi.basisFun_apply, ← Pi.basisFun_apply,
    ← Module.Basis.tensorProduct_apply]
  funext p
  have := Module.Basis.equivFun_self (tBasis (K := K) (I := I)) (a, b) p
  rw [Pi.single_apply]
  unfold tBasis at this ⊢
  rw [this]
  exact if_congr eq_comm rfl rfl

/-- **`Ř` on the basis vector `v_a ⊗ v_b` of `V ⊗ V`**, with the coefficients of
`rCheck_single_apply`. -/
theorem rCheckT_tmul (a b : I) :
    rCheckT ι q qi d (Pi.single a 1 ⊗ₜ Pi.single b 1) =
      ∑ p : I × I, rCheck ι q qi d (ev (a, b)) p • (Pi.single p.1 1 ⊗ₜ Pi.single p.2 1) := by
  unfold rCheckT
  rw [LinearEquiv.conj_apply_apply, tEquiv_symm_tmul]
  unfold tEquiv
  rw [Module.Basis.equivFun_symm_apply]
  refine Finset.sum_congr rfl fun p _ => ?_
  unfold tBasis
  rw [Module.Basis.tensorProduct_apply, Pi.basisFun_apply, Pi.basisFun_apply]

lemma conj_mul {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    (e : M ≃ₗ[K] N) (f g : Module.End K M) : e.conj (f * g) = e.conj f * e.conj g :=
  e.conj_comp g f

lemma conj_one {M N : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
    (e : M ≃ₗ[K] N) : e.conj (1 : Module.End K M) = 1 :=
  e.conj_id

section DerivedT

variable {ι q qi d}
variable (hι : ∀ a, ι (ι a) = a) (hlt : ∀ a b, a < b → ι b < ι a) (hq : q * qi = 1) (z : K)
  (hG : ∀ x, (q - qi) * sfx (rW ι d) x - qi * rW ι d x = betaC ι q qi (ι x) - z)
include hι hlt hq hG

/-- **`Ř² = 1 + (q − q⁻¹) Ř − (q − q⁻¹) z E` on `V ⊗ V`.** -/
theorem rCheckT_sq : rCheckT ι q qi d * rCheckT ι q qi d =
    1 + (q - qi) • rCheckT ι q qi d - ((q - qi) * z) • eT ι d := by
  unfold rCheckT eT
  rw [← conj_mul, rCheck_sq' q qi d hι hlt hq z hG, map_sub, map_add, map_smul, map_smul,
    conj_one]

omit hq in
/-- **`ŘE = zE` on `V ⊗ V`.** -/
theorem rCheckT_mul_eT : rCheckT ι q qi d * eT ι d = z • eT ι d := by
  unfold rCheckT eT
  rw [← conj_mul, rCheck_mul_eOp q qi d hι hlt z hG, map_smul]

omit hq in
/-- **`EŘ = zE` on `V ⊗ V`.** -/
theorem eT_mul_rCheckT : eT ι d * rCheckT ι q qi d = z • eT ι d := by
  unfold rCheckT eT
  rw [← conj_mul, eOp_mul_rCheck q qi d hι hlt z hG, map_smul]

/-- **`Ř` is invertible on `V ⊗ V`**, with inverse `Ř − (q − q⁻¹) + (q − q⁻¹) E`. -/
theorem rCheckT_mul_inv : rCheckT ι q qi d *
    (rCheckT ι q qi d - (q - qi) • (1 : Module.End K ((I → K) ⊗[K] (I → K))) + (q - qi) • eT ι d) = 1 := by
  have := congrArg (tEquiv (K := K) (I := I)).conj (rCheck_mul_rInv q qi d hι hlt hq z hG)
  unfold rInv at this
  rwa [conj_mul, conj_one, map_add, map_sub, map_smul, map_smul, conj_one] at this

theorem inv_mul_rCheckT : (rCheckT ι q qi d - (q - qi) • (1 : Module.End K ((I → K) ⊗[K] (I → K))) + (q - qi) • eT ι d) *
    rCheckT ι q qi d = 1 := by
  have := congrArg (tEquiv (K := K) (I := I)).conj (rInv_mul_rCheck q qi d hι hlt hq z hG)
  unfold rInv at this
  rwa [conj_mul, conj_one, map_add, map_sub, map_smul, map_smul, conj_one] at this

/-- **The cubic relation on `V ⊗ V`**: `(Ř − q)(Ř + q⁻¹)(Ř − z) = 0`. -/
theorem rCheckT_cubic : (rCheckT ι q qi d - q • (1 : Module.End K ((I → K) ⊗[K] (I → K)))) *
    (rCheckT ι q qi d + qi • (1 : Module.End K ((I → K) ⊗[K] (I → K)))) *
    (rCheckT ι q qi d - z • (1 : Module.End K ((I → K) ⊗[K] (I → K)))) = 0 := by
  have := congrArg (tEquiv (K := K) (I := I)).conj (cubic q qi d hι hlt hq z hG)
  rwa [conj_mul, conj_mul, map_sub, map_add, map_sub, map_smul, map_smul, map_smul, conj_one,
    map_zero] at this

end DerivedT

end Basis

section FinWeights

/-! ### The index set `Fin N` with `ι = rev`, and the suffix recurrence from local steps -/

variable {K : Type*} [CommRing K] {N : ℕ}

lemma rev_rev' (a : Fin N) : Fin.rev (Fin.rev a) = a := Fin.rev_rev a

lemma rev_lt_rev' (a b : Fin N) (h : a < b) : Fin.rev b < Fin.rev a := Fin.rev_lt_rev.mpr h

/-- `betaC` on `Fin N`, by the position of `a` against the middle. -/
lemma betaC_fin (q qi : K) (a : Fin N) :
    betaC Fin.rev q qi a =
      if N < 2 * a.val + 1 then q - qi else if 2 * a.val + 1 = N then 1 - qi else 0 := by
  unfold betaC
  have h1 : (Fin.rev a < a) ↔ N < 2 * a.val + 1 := by
    rw [Fin.lt_iff_val_lt_val, Fin.val_rev]; omega
  have h2 : (Fin.rev a = a) ↔ 2 * a.val + 1 = N := by
    rw [Fin.ext_iff, Fin.val_rev]; omega
  simp only [h1, h2]

lemma sfx_last (r : Fin N → K) (x : Fin N) (hx : x.val + 1 = N) : sfx r x = 0 := by
  unfold sfx
  apply Finset.sum_eq_zero
  intro a ha
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.lt_iff_val_lt_val] at ha
  omega

lemma sfx_succ (r : Fin N → K) (x y : Fin N) (hy : y.val = x.val + 1) :
    sfx r x = r y + sfx r y := by
  unfold sfx
  rw [Finset.sum_filter, Finset.sum_filter]
  have hy' : r y = ∑ a, if a = y then r a else 0 := by simp
  rw [hy', ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun a _ => ?_
  by_cases h1 : a = y
  · subst h1
    have : x < a := by rw [Fin.lt_iff_val_lt_val]; omega
    simp [this]
  · have : (x < a) ↔ (y < a) := by
      rw [Fin.lt_iff_val_lt_val, Fin.lt_iff_val_lt_val]
      have : a.val ≠ y.val := fun h => h1 (Fin.ext h)
      omega
    simp [this, h1]

/-- **The suffix recurrence from local steps.** On `Fin N` with `ι = rev`, the recurrence `hG`
follows from its value at the last index and the step identity between neighbours. -/
theorem hG_of_step (q qi : K) (r β : Fin N → K) (z : K)
    (htop : ∀ x : Fin N, x.val + 1 = N → -(qi * r x) = β (Fin.rev x) - z)
    (hstep : ∀ x y : Fin N, y.val = x.val + 1 →
      q * r y - qi * r x = β (Fin.rev x) - β (Fin.rev y)) :
    ∀ x, (q - qi) * sfx r x - qi * r x = β (Fin.rev x) - z := by
  suffices H : ∀ k : ℕ, ∀ x : Fin N, N - 1 - x.val = k →
      (q - qi) * sfx r x - qi * r x = β (Fin.rev x) - z from fun x => H _ x rfl
  intro k
  induction k with
  | zero =>
    intro x hx
    have hl : x.val + 1 = N := by have := x.isLt; omega
    rw [sfx_last r x hl, mul_zero, zero_sub]
    exact htop x hl
  | succ k ih =>
    intro x hx
    have hlt : x.val + 1 < N := by omega
    set y : Fin N := ⟨x.val + 1, hlt⟩
    have ihy := ih y (by simp [y]; omega)
    rw [sfx_succ r x y rfl]
    linear_combination ihy + hstep x y rfl


/-! ### Jimbo's weights for `so(N)` and `sp(N)`

With `d_i = ε_i s^{2ρ_i}` (Jimbo 1986; `q = s²`), indices `0, …, N−1` and `ι = rev`:

* `so(N)`: `2ρ_i = N − 2 − 2i` below the middle, `0` at the middle (`N` odd), `N − 2i` above,
  and `ε = 1`;
* `sp(N)`, `N` even: `2ρ_i = N − 2i` below the middle, `N − 2 − 2i` above, and `ε = ±1`
  (`+` below, `−` above). -/

/-- `2ρ_i` for `so(N)`. -/
def soExp (N : ℕ) (i : Fin N) : ℤ :=
  if 2 * i.val + 1 < N then (N : ℤ) - 2 - 2 * i.val
  else if 2 * i.val + 1 = N then 0 else (N : ℤ) - 2 * i.val

/-- `2ρ_i` for `sp(N)`. -/
def spExp (N : ℕ) (i : Fin N) : ℤ :=
  if 2 * i.val + 1 < N then (N : ℤ) - 2 * i.val else (N : ℤ) - 2 - 2 * i.val

/-- The sign `ε_i` for `sp(N)`. -/
def spSign (N : ℕ) (i : Fin N) : Kˣ := if 2 * i.val + 1 < N then 1 else -1

open QOU.KohnoBCD.RMatrixBraid (soWeight spWeight)

/-- Jimbo's `so(N)` weights (`RMatrixBraid.soWeight`) are `d_i = s^{2ρ_i}`. -/
lemma soWeight_eq (s : Kˣ) (i : Fin N) : soWeight s i = s ^ soExp N i := by
  unfold soWeight soExp
  have h1 : (i < i.rev) ↔ 2 * i.val + 1 < N := by rw [Fin.lt_iff_val_lt_val, Fin.val_rev]; omega
  have h2 : (i = i.rev) ↔ 2 * i.val + 1 = N := by rw [Fin.ext_iff, Fin.val_rev]; omega
  by_cases a1 : 2 * i.val + 1 < N
  · rw [if_pos (h1.mpr a1), if_pos a1]; congr 1; ring
  · rw [if_neg (fun h => a1 (h1.mp h)), if_neg a1]
    by_cases a2 : 2 * i.val + 1 = N
    · rw [if_pos (h2.mpr a2), if_pos a2, zpow_zero]
    · rw [if_neg (fun h => a2 (h2.mp h)), if_neg a2]

/-- Jimbo's `sp(N)` weights (`RMatrixBraid.spWeight`) are `d_i = ε_i s^{2ρ_i}`. -/
lemma spWeight_eq (s : Kˣ) (i : Fin N) : spWeight s i = spSign N i * s ^ spExp N i := by
  unfold spWeight spSign spExp
  have h1 : (i < i.rev) ↔ 2 * i.val + 1 < N := by rw [Fin.lt_iff_val_lt_val, Fin.val_rev]; omega
  by_cases a1 : 2 * i.val + 1 < N
  · rw [if_pos (h1.mpr a1), if_pos a1, if_pos a1, one_mul]
  · rw [if_neg (fun h => a1 (h1.mp h)), if_neg a1, if_neg a1, neg_one_mul]; congr 2; ring

lemma soExp_rev (i : Fin N) : soExp N (Fin.rev i) = - soExp N i := by
  unfold soExp; rw [Fin.val_rev]
  have := i.isLt
  split_ifs <;> omega

lemma spExp_rev (hN : Even N) (i : Fin N) : spExp N (Fin.rev i) = - spExp N i := by
  unfold spExp; rw [Fin.val_rev]
  have := i.isLt; obtain ⟨n, hn⟩ := hN
  split_ifs <;> omega

lemma rW_so (s : Kˣ) (i : Fin N) :
    rW Fin.rev (soWeight s) i = ((s ^ (2 * soExp N i) : Kˣ) : K) := by
  unfold rW
  rw [soWeight_eq, soWeight_eq, soExp_rev, ← Units.val_mul, ← zpow_neg, neg_neg, ← zpow_add, two_mul]

lemma rW_sp (hN : Even N) (s : Kˣ) (i : Fin N) :
    rW Fin.rev (spWeight s) i = -((s ^ (2 * spExp N i) : Kˣ) : K) := by
  unfold rW
  rw [spWeight_eq, spWeight_eq, spExp_rev hN, ← Units.val_mul, mul_inv, ← zpow_neg, neg_neg]
  have hs : spSign N i * (spSign (K := K) N (Fin.rev i))⁻¹ = -1 := by
    unfold spSign; rw [Fin.val_rev]
    have := i.isLt; obtain ⟨n, hn⟩ := hN
    split_ifs <;> first | omega | simp
  have : spSign N i * s ^ spExp N i * ((spSign (K := K) N (Fin.rev i))⁻¹ * s ^ spExp N i) =
      (spSign N i * (spSign (K := K) N (Fin.rev i))⁻¹) * s ^ (2 * spExp N i) := by
    rw [two_mul, zpow_add]; ac_rfl
  rw [this, hs, Units.val_mul, Units.val_neg, Units.val_one, neg_one_mul]

lemma val_zpow_mul (s : Kˣ) (m n : ℤ) :
    ((s ^ m : Kˣ) : K) * ((s ^ n : Kˣ) : K) = ((s ^ (m + n) : Kˣ) : K) := by
  rw [← Units.val_mul, ← zpow_add]

lemma zp_eq (s : Kˣ) {e1 e2 : ℤ} (h : e1 = e2) : ((s ^ e1 : Kˣ) : K) = ((s ^ e2 : Kˣ) : K) := by
  rw [h]

/-- **The `so(N)` weights satisfy the suffix recurrence**, with `z = q^{1−N}`. -/
theorem hG_so (hN : 2 ≤ N) (s : Kˣ) :
    ∀ x, (((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) *
        sfx (rW Fin.rev (soWeight (N := N) s)) x
      - ((s ^ (-2 : ℤ) : Kˣ) : K) * rW Fin.rev (soWeight s) x =
      betaC Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (Fin.rev x)
        - ((s ^ (2 - 2 * (N : ℤ)) : Kˣ) : K) := by
  apply hG_of_step
  · intro x hx
    rw [rW_so, betaC_fin, Fin.val_rev, val_zpow_mul]
    have h1 : ¬ N < 2 * (N - (x.val + 1)) + 1 := by omega
    have h2 : 2 * (N - (x.val + 1)) + 1 ≠ N := by omega
    rw [if_neg h1, if_neg h2]
    unfold soExp
    rw [if_neg (by omega), if_neg (by omega)]
    have : (-2 : ℤ) + 2 * ((N : ℤ) - 2 * (x.val : ℤ)) = 2 - 2 * (N : ℤ) := by
      have : (x.val : ℤ) = (N : ℤ) - 1 := by omega
      rw [this]; ring
    rw [this]; ring
  · intro x y hy
    rw [rW_so, rW_so, betaC_fin, betaC_fin, Fin.val_rev, Fin.val_rev, val_zpow_mul,
      val_zpow_mul]
    unfold soExp
    have hx := x.isLt; have hyN := y.isLt
    rw [hy]
    have z0 : ((s ^ (0 : ℤ) : Kˣ) : K) = 1 := by rw [zpow_zero, Units.val_one]
    rcases (show 2 * x.val + 3 < N ∨ 2 * x.val + 3 = N ∨ 2 * x.val + 2 = N ∨
        2 * x.val + 1 = N ∨ N < 2 * x.val + 1 by omega) with h | h | h | h | h
    · simp (disch := omega) only [if_pos]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 - 2 * ((x.val + 1 : ℕ) : ℤ)) =
        -2 + 2 * ((N : ℤ) - 2 - 2 * (x.val : ℤ)) by push_cast; ring)]
      ring
    · simp (disch := omega) only [if_pos, if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * 0 = 2 by ring),
        zp_eq s (show -2 + 2 * ((N : ℤ) - 2 - 2 * (x.val : ℤ)) = 0 by omega), z0]
      ring
    · simp (disch := omega) only [if_pos, if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 * ((x.val + 1 : ℕ) : ℤ)) = 2 by push_cast; omega),
        zp_eq s (show -2 + 2 * ((N : ℤ) - 2 - 2 * (x.val : ℤ)) = -2 by omega)]
      ring
    · simp (disch := omega) only [if_pos, if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 * ((x.val + 1 : ℕ) : ℤ)) = 0 by push_cast; omega),
        zp_eq s (show -2 + 2 * (0 : ℤ) = -2 by ring), z0]
      ring
    · simp (disch := omega) only [if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 * ((x.val + 1 : ℕ) : ℤ)) =
        -2 + 2 * ((N : ℤ) - 2 * (x.val : ℤ)) by push_cast; ring)]
      ring


/-- **The `sp(N)` weights satisfy the suffix recurrence**, with `z = −q^{−1−N}`. -/
theorem hG_sp (hN : 2 ≤ N) (hE : Even N) (s : Kˣ) :
    ∀ x, (((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) *
        sfx (rW Fin.rev (spWeight (N := N) s)) x
      - ((s ^ (-2 : ℤ) : Kˣ) : K) * rW Fin.rev (spWeight s) x =
      betaC Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (Fin.rev x)
        - -((s ^ (-2 - 2 * (N : ℤ)) : Kˣ) : K) := by
  obtain ⟨n, hn⟩ := hE
  apply hG_of_step
  · intro x hx
    rw [rW_sp ⟨n, hn⟩, betaC_fin, Fin.val_rev, mul_neg, val_zpow_mul]
    have h1 : ¬ N < 2 * (N - (x.val + 1)) + 1 := by omega
    have h2 : 2 * (N - (x.val + 1)) + 1 ≠ N := by omega
    rw [if_neg h1, if_neg h2]
    unfold spExp
    rw [if_neg (by omega)]
    rw [zp_eq s (show (-2 : ℤ) + 2 * ((N : ℤ) - 2 - 2 * (x.val : ℤ)) = -2 - 2 * (N : ℤ) by
      omega)]
    ring
  · intro x y hy
    rw [rW_sp ⟨n, hn⟩, rW_sp ⟨n, hn⟩, betaC_fin, betaC_fin, Fin.val_rev, Fin.val_rev, mul_neg,
      mul_neg, val_zpow_mul, val_zpow_mul]
    unfold spExp
    have hx := x.isLt; have hyN := y.isLt
    rw [hy]
    rcases (show 2 * x.val + 3 < N ∨ 2 * x.val + 2 = N ∨ N < 2 * x.val + 1 by omega)
      with h | h | h
    · simp (disch := omega) only [if_pos]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 * ((x.val + 1 : ℕ) : ℤ)) =
        -2 + 2 * ((N : ℤ) - 2 * (x.val : ℤ)) by push_cast; ring)]
      ring
    · simp (disch := omega) only [if_pos, if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 - 2 * ((x.val + 1 : ℕ) : ℤ)) = -2 by
          push_cast; omega),
        zp_eq s (show -2 + 2 * ((N : ℤ) - 2 * (x.val : ℤ)) = 2 by omega)]
      ring
    · simp (disch := omega) only [if_neg]
      rw [zp_eq s (show (2 : ℤ) + 2 * ((N : ℤ) - 2 - 2 * ((x.val + 1 : ℕ) : ℤ)) =
        -2 + 2 * ((N : ℤ) - 2 - 2 * (x.val : ℤ)) by push_cast; ring)]
      ring


lemma s_hq (s : Kˣ) : ((s ^ (2 : ℤ) : Kˣ) : K) * ((s ^ (-2 : ℤ) : Kˣ) : K) = 1 := by
  rw [val_zpow_mul]; norm_num

/-- **so(N), every `N ≥ 2`**: on `V ⊗ V`, `V = K^N`, Jimbo's `Ř` satisfies
`Ř² = 1 + (q − q⁻¹)(Ř − zE)` with `z = q^{1−N}`. -/
theorem so_rCheckT_sq (hN : 2 ≤ N) (s : Kˣ) :
    rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight (N := N) s) *
      rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight s) =
    1 + (((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) •
      rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight s)
    - ((((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) *
        ((s ^ (2 - 2 * (N : ℤ)) : Kˣ) : K)) • eT Fin.rev (soWeight s) :=
  rCheckT_sq rev_rev' rev_lt_rev' (s_hq s) _ (hG_so hN s)

/-- **so(N), every `N ≥ 2`: the cubic relation** `(Ř − q)(Ř + q⁻¹)(Ř − q^{1−N}) = 0`. -/
theorem so_rCheckT_cubic (hN : 2 ≤ N) (s : Kˣ) :
    (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight (N := N) s)
        - ((s ^ (2 : ℤ) : Kˣ) : K) • (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) *
      (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight s)
        + ((s ^ (-2 : ℤ) : Kˣ) : K) • (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) *
      (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (soWeight s)
        - ((s ^ (2 - 2 * (N : ℤ)) : Kˣ) : K) •
          (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) = 0 :=
  rCheckT_cubic rev_rev' rev_lt_rev' (s_hq s) _ (hG_so hN s)

/-- **sp(N), every even `N ≥ 2`**: `Ř² = 1 + (q − q⁻¹)(Ř − zE)` with `z = −q^{−1−N}`. -/
theorem sp_rCheckT_sq (hN : 2 ≤ N) (hE : Even N) (s : Kˣ) :
    rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight (N := N) s) *
      rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight s) =
    1 + (((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) •
      rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight s)
    - ((((s ^ (2 : ℤ) : Kˣ) : K) - ((s ^ (-2 : ℤ) : Kˣ) : K)) *
        -((s ^ (-2 - 2 * (N : ℤ)) : Kˣ) : K)) • eT Fin.rev (spWeight s) :=
  rCheckT_sq rev_rev' rev_lt_rev' (s_hq s) _ (hG_sp hN hE s)

/-- **sp(N), every even `N ≥ 2`: the cubic relation** `(Ř − q)(Ř + q⁻¹)(Ř + q^{−1−N}) = 0`. -/
theorem sp_rCheckT_cubic (hN : 2 ≤ N) (hE : Even N) (s : Kˣ) :
    (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight (N := N) s)
        - ((s ^ (2 : ℤ) : Kˣ) : K) • (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) *
      (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight s)
        + ((s ^ (-2 : ℤ) : Kˣ) : K) • (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) *
      (rCheckT Fin.rev ((s ^ (2 : ℤ) : Kˣ) : K) ((s ^ (-2 : ℤ) : Kˣ) : K) (spWeight s)
        - -((s ^ (-2 - 2 * (N : ℤ)) : Kˣ) : K) •
          (1 : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))) = 0 :=
  rCheckT_cubic rev_rev' rev_lt_rev' (s_hq s) _ (hG_sp hN hE s)

end FinWeights

end QOU.KohnoBCD.RMatrix
