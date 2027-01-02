/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.KLR.Basis
import Mathlib.Algebra.DirectSum.Module
import Mathlib.Algebra.MonoidAlgebra.Basic

/-!
# The grading of the Khovanov–Lauda–Rouquier algebras

Let `c` be a symmetric function on pairs of labels, with integer values. The idempotents have degree
`0`, the dot `y r` on the word `w` has degree `c (w r) (w r)`, and the crossing `ψ r` on the word
`w` has degree `-c (w r) (w (r + 1))`. The relations are homogeneous if every monomial `u^a v^b` of
`Q i j` satisfies `a * c i i + b * c j j = -2 * c i j` (`IsHomog`).

* `graded_relations`: the relations are homogeneous.
* `homog`: the span of the products of generators of total degree `d`.
* `degMap`: the algebra homomorphism `x ↦ ∑ d, x_d T^d` to the Laurent polynomials.
* `isInternal_homog`: the algebra is the direct sum of its homogeneous parts.

-- Ref: [khovanovlauda2009] M. Khovanov, A. D. Lauda, A diagrammatic approach to categorification
--   of quantum groups I, Represent. Theory 13 (2009) 309–347, §2.1.
-/

namespace MathlibExt.KLR

open Equiv

/-- A family of submodules is a direct sum decomposition if there is a linear map that puts each
element of the part `d` in degree `d`, and the parts span. -/
theorem isInternal_of_degMap {k X κ : Type*} [CommRing k] [AddCommGroup X] [Module k X]
    [DecidableEq κ] {G : κ → Submodule k X} (δ : X →ₗ[k] (κ →₀ X))
    (hδ : ∀ d, ∀ x ∈ G d, δ x = Finsupp.single d x) (hG : ⨆ d, G d = ⊤) :
    DirectSum.IsInternal G := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    refine DFinsupp.ext fun d => Subtype.ext ?_
    have h1 : ∀ z : DirectSum κ fun d => G d,
        δ (DirectSum.coeAddMonoidHom G z) d = (z d : X) := by
      intro z
      induction z using DirectSum.induction_on with
      | zero => simp
      | of i x =>
        rw [DirectSum.coeAddMonoidHom_of, hδ i x x.2, DirectSum.coe_of_apply, Finsupp.single_apply]
        split_ifs <;> rfl
      | add a b ha hb =>
        rw [map_add, map_add, Finsupp.add_apply, ha, hb, DirectSum.add_apply]; rfl
    rw [← h1, hz, map_zero]; rfl
  · have h2 := DirectSum.range_coeLinearMap (R := k) (A := G)
    rw [hG, LinearMap.range_eq_top] at h2
    exact h2

section Graded

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
variable {I : Type*} [DecidableEq I] {n : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)} {S : Finset (Fin n → I)}
variable {e : (Fin n → I) → A} {y ψ : ℕ → A} (c : I → I → ℤ)

/-- The degree of a dot on the strand `r` of a word. -/
def degY (r : ℕ) (w : Fin n → I) : ℤ := if h : r < n then c (w ⟨r, h⟩) (w ⟨r, h⟩) else 0

/-- The degree of a crossing of the strands `r` and `r + 1` of a word. -/
def degΨ (r : ℕ) (w : Fin n → I) : ℤ :=
  if h : r + 1 < n then -c (w ⟨r, Nat.lt_of_succ_lt h⟩) (w ⟨r + 1, h⟩) else 0

/-- The polynomials `Q i j` are homogeneous: `Q i j` has degree `-2 * c i j` if the first variable
has degree `c i i` and the second has degree `c j j`. -/
def IsHomog (c : I → I → ℤ) (Q : I → I → (ℕ × ℕ →₀ k)) : Prop :=
  ∀ i j, ∀ p ∈ (Q i j).support, (p.1 : ℤ) * c i i + p.2 * c j j = -(2 * c i j)

/-- The idempotents in the Laurent polynomials. -/
noncomputable def gE (e : (Fin n → I) → A) (w : Fin n → I) : AddMonoidAlgebra A ℤ :=
  AddMonoidAlgebra.single 0 (e w)

/-- An element `x` with the degree `a w` on the word `w`, in the Laurent polynomials. -/
noncomputable def gX (S : Finset (Fin n → I)) (e : (Fin n → I) → A) (a : (Fin n → I) → ℤ) (x : A) :
    AddMonoidAlgebra A ℤ := ∑ w ∈ S, AddMonoidAlgebra.single (a w) (x * e w)

variable (h : Relations Q S e y ψ)
include h

theorem gX_mul (a : (Fin n → I) → ℤ) (x : A) {v : Fin n → I} {z : A} (hz : e v * z = z) (d : ℤ) :
    gX S e a x * AddMonoidAlgebra.single d z = AddMonoidAlgebra.single (a v + d) (x * z) := by
  rw [gX, Finset.sum_mul]
  by_cases hv : v ∈ S
  · rw [Finset.sum_eq_single_of_mem v hv]
    · rw [AddMonoidAlgebra.single_mul_single, mul_assoc, hz]
    · intro w _ hw
      rw [AddMonoidAlgebra.single_mul_single, mul_assoc, ← hz, ← mul_assoc (e w), h.e_mul_ne w v hw,
        zero_mul, mul_zero, AddMonoidAlgebra.single_zero]
  · have h0 : z = 0 := by rw [← hz, h.e_eq_zero v hv, zero_mul]
    simp [h0]

theorem gX_mul_gE (a : (Fin n → I) → ℤ) (x : A) (v : Fin n → I) :
    gX S e a x * gE e v = AddMonoidAlgebra.single (a v) (x * e v) := by
  rw [gE, gX_mul h a x (h.e_mul_self v), add_zero]

theorem fix_y {r : ℕ} (hr : r < n) {v : Fin n → I} {z : A} (hz : e v * z = z) :
    e v * (y r * z) = y r * z := by rw [← mul_assoc, ← h.y_e r v hr, mul_assoc, hz]

theorem fix_ψ {r : ℕ} (hr : r + 1 < n) {v : Fin n → I} {z : A} (hz : e v * z = z) :
    e (swapAt r hr v) * (ψ r * z) = ψ r * z := by
  rw [← mul_assoc, ← h.ψ_e r hr, mul_assoc, hz]

omit h in
private theorem single_finsetSum_ama {R G ι : Type*} [Semiring R] (s : Finset ι) (f : ι → R) (a : G) :
    AddMonoidAlgebra.single a (∑ b ∈ s, f b) = ∑ b ∈ s, AddMonoidAlgebra.single a (f b) :=
  map_sum (AddMonoidAlgebra.singleAddHom a) f s

theorem sum_gE : ∑ w ∈ S, gE e w = 1 := by
  have h1 := (single_finsetSum_ama S e (0 : ℤ)).symm
  rw [h.sum_e] at h1
  exact h1

theorem ext_gE {X Z : AddMonoidAlgebra A ℤ} (hXZ : ∀ v, X * gE e v = Z * gE e v) : X = Z := by
  rw [← mul_one X, ← mul_one Z, ← sum_gE h, Finset.mul_sum, Finset.mul_sum]
  exact Finset.sum_congr rfl fun v _ => hXZ v

omit h in
theorem gE_mul_gE (h : Relations Q S e y ψ) (w v : Fin n → I) :
    gE e w * gE e v = if w = v then gE e v else 0 := by
  rw [gE, gE, AddMonoidAlgebra.single_mul_single, zero_add]
  split_ifs with hwv
  · rw [hwv, h.e_mul_self]
  · rw [h.e_mul_ne w v hwv, AddMonoidAlgebra.single_zero]

theorem gE_mul {w v : Fin n → I} {z : A} (hz : e v * z = z) (d : ℤ) :
    gE e w * AddMonoidAlgebra.single d z =
      if w = v then AddMonoidAlgebra.single d z else 0 := by
  rw [gE, AddMonoidAlgebra.single_mul_single, zero_add]
  split_ifs with hwv
  · rw [hwv, hz]
  · rw [← hz, ← mul_assoc, h.e_mul_ne w v hwv, zero_mul, AddMonoidAlgebra.single_zero]

theorem gY_pow_mul {r : ℕ} (hr : r < n) {v : Fin n → I} (a : ℕ) {z : A} (hz : e v * z = z)
    (d : ℤ) : gX S e (degY c r) (y r) ^ a * AddMonoidAlgebra.single d z =
      AddMonoidAlgebra.single (a * degY c r v + d) (y r ^ a * z) ∧
        e v * (y r ^ a * z) = y r ^ a * z := by
  induction a with
  | zero => simpa using hz
  | succ a ih =>
    refine ⟨?_, ?_⟩
    · rw [pow_succ', mul_assoc, ih.1, gX_mul h _ _ ih.2, pow_succ', mul_assoc]
      congr 1; push_cast; ring
    · rw [pow_succ', mul_assoc]; exact fix_y h hr ih.2

/-- A homogeneous polynomial in two dots. -/
theorem eval₂_gY_mul {r s : ℕ} (hr : r < n) (hs : s < n) {v : Fin n → I} {f : ℕ × ℕ →₀ k} {D : ℤ}
    (hf : ∀ p ∈ f.support, (p.1 : ℤ) * degY c r v + p.2 * degY c s v = D) {z : A}
    (hz : e v * z = z) (d : ℤ) :
    eval₂ f (gX S e (degY c r) (y r)) (gX S e (degY c s) (y s)) * AddMonoidAlgebra.single d z =
      AddMonoidAlgebra.single (D + d) (eval₂ f (y r) (y s) * z) := by
  rw [eval₂, eval₂, Finsupp.sum, Finsupp.sum, Finset.sum_mul, Finset.sum_mul]
  refine Eq.trans ?_ (single_finsetSum_ama _ _ _).symm
  refine Finset.sum_congr rfl fun p hp => ?_
  have h1 := gY_pow_mul c h hs p.2 hz d
  have h2 := gY_pow_mul c h hr p.1 h1.2 (p.2 * degY c s v + d)
  rw [smul_mul_assoc, mul_assoc, h1.1, h2.1, ← add_assoc, hf p hp, smul_mul_assoc, mul_assoc]
  exact AddMonoidAlgebra.smul_single _ _ _

/-- The divided difference of a homogeneous polynomial, in three dots. -/
theorem divDiff_gY_mul {r s t : ℕ} (hr : r < n) (hs : s < n) (ht : t < n) {v : Fin n → I}
    (hrt : degY c t v = degY c r v) {f : ℕ × ℕ →₀ k} {D : ℤ}
    (hf : ∀ p ∈ f.support, (p.1 : ℤ) * degY c r v + p.2 * degY c s v = D) {z : A}
    (hz : e v * z = z) (d : ℤ) :
    divDiff f (gX S e (degY c r) (y r)) (gX S e (degY c s) (y s)) (gX S e (degY c t) (y t)) *
      AddMonoidAlgebra.single d z =
      AddMonoidAlgebra.single (D - degY c r v + d) (divDiff f (y r) (y s) (y t) * z) := by
  rw [divDiff, divDiff, Finsupp.sum, Finsupp.sum, Finset.sum_mul, Finset.sum_mul]
  refine Eq.trans ?_ (single_finsetSum_ama _ _ _).symm
  refine Finset.sum_congr rfl fun p hp => ?_
  rw [smul_mul_assoc, smul_mul_assoc]
  refine Eq.trans ?_ (AddMonoidAlgebra.smul_single _ _ _)
  congr 1
  have h1 := gY_pow_mul c h hs p.2 hz d
  rw [mul_assoc, mul_assoc, h1.1, Finset.sum_mul, Finset.sum_mul]
  refine Eq.trans ?_ (single_finsetSum_ama _ _ _).symm
  refine Finset.sum_congr rfl fun i hi => ?_
  have h2 := gY_pow_mul c h ht (p.1 - 1 - i) h1.2 (p.2 * degY c s v + d)
  have h3 := gY_pow_mul c h hr i h2.2
    (((p.1 - 1 - i : ℕ) : ℤ) * degY c t v + (p.2 * degY c s v + d))
  rw [mul_assoc, mul_assoc, h2.1, h3.1, hrt, ← hf p hp]
  have hi' := Finset.mem_range.1 hi
  have h4 : ((p.1 - 1 - i : ℕ) : ℤ) = p.1 - 1 - i := by omega
  congr 1
  rw [h4]; ring

/-- **The relations are homogeneous**: the generators, with their degrees, satisfy the relations in
the Laurent polynomials. -/
theorem graded_relations (hc : ∀ i j, c i j = c j i) (hQ : IsHomog c Q) :
    Relations Q S (gE e) (fun r => gX S e (degY c r) (y r)) (fun r => gX S e (degΨ c r) (ψ r)) where
  e_mul_self w := by rw [gE_mul_gE h, if_pos rfl]
  e_mul_ne v w hvw := by rw [gE_mul_gE h, if_neg hvw]
  e_eq_zero w hw := by rw [gE, h.e_eq_zero w hw, AddMonoidAlgebra.single_zero]
  sum_e := sum_gE h
  y_comm r s hr hs := ext_gE h fun v => by
    have hz := h.e_mul_self v
    rw [mul_assoc, mul_assoc, gE, gX_mul h _ _ hz, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_y h hs hz), gX_mul h _ _ (fix_y h hr hz), ← mul_assoc, ← mul_assoc,
      h.y_comm r s hr hs]
    congr 1; ring
  y_e r w hr := ext_gE h fun v => by
    have hz := h.e_mul_self v
    rw [mul_assoc, mul_assoc, gX_mul_gE h, gE_mul h (fix_y h hr hz), gE_mul_gE h]
    split_ifs
    · exact gX_mul_gE h _ _ v
    · rw [mul_zero]
  ψ_e r hr w := ext_gE h fun v => by
    have hz := h.e_mul_self v
    rw [mul_assoc, mul_assoc, gX_mul_gE h, gE_mul h (fix_ψ h hr hz), gE_mul_gE h]
    have h1 : swapAt r hr w = swapAt r hr v ↔ w = v :=
      ⟨fun h2 => by
        have h3 := congrArg (swapAt r hr) h2
        rw [swapAt_eq, swapAt_eq, swapAt_eq, swapAt_eq] at h3
        funext i
        have h4 := congrFun h3 i
        simpa [← Perm.mul_apply, sw_mul_self] using h4, fun h2 => by rw [h2]⟩
    simp only [h1]
    split_ifs
    · exact gX_mul_gE h _ _ v
    · rw [mul_zero]
  ψ_y_far r s hr hs h1 h2 := ext_gE h fun v => by
    have hz := h.e_mul_self v
    rw [mul_assoc, mul_assoc, gE, gX_mul h _ _ hz, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_y h hs hz), gX_mul h _ _ (fix_ψ h hr hz), ← mul_assoc, ← mul_assoc,
      h.ψ_y_far r s hr hs h1 h2]
    have h3 : degY c s (swapAt r hr v) = degY c s v := by
      simp only [degY, dif_pos hs, swapAt, Function.comp_apply]
      rw [swap_apply_of_ne_of_ne] <;> simpa [Fin.ext_iff]
    rw [h3]
    congr 1; ring
  ψ_ψ_far r s h1 hs := ext_gE h fun v => by
    have hr : r + 1 < n := by omega
    have hz := h.e_mul_self v
    rw [mul_assoc, mul_assoc, gE, gX_mul h _ _ hz, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_ψ h hs hz), gX_mul h _ _ (fix_ψ h hr hz), ← mul_assoc, ← mul_assoc,
      h.ψ_ψ_far r s h1 hs]
    have h3 : degΨ c s (swapAt r hr v) = degΨ c s v := by
      simp only [degΨ, dif_pos hs, swapAt, Function.comp_apply]
      rw [swap_apply_of_ne_of_ne, swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    have h4 : degΨ c r (swapAt s hs v) = degΨ c r v := by
      simp only [degΨ, dif_pos hr, swapAt, Function.comp_apply]
      rw [swap_apply_of_ne_of_ne, swap_apply_of_ne_of_ne] <;> simp [Fin.ext_iff] <;> omega
    rw [h3, h4]
    congr 1; ring
  ψ_y_succ r hr v := by
    have hr0 := Nat.lt_of_succ_lt hr
    have hz := h.e_mul_self v
    rw [sub_mul, mul_assoc, mul_assoc, gE, gX_mul h _ _ hz, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_y h hr hz), gX_mul h _ _ (fix_ψ h hr hz)]
    have h3 : degY c r (swapAt r hr v) = degY c (r + 1) v := by
      simp [degY, dif_pos hr0, dif_pos hr, swapAt]
    have h5 := h.ψ_y_succ r hr v
    rw [sub_mul, mul_assoc, mul_assoc] at h5
    rw [h3, show degΨ c r v + (degY c (r + 1) v + 0) = degY c (r + 1) v + (degΨ c r v + 0) by ring]
    refine (AddMonoidAlgebra.single_sub _ _ _).symm.trans ?_
    rw [h5]
    split_ifs with hv
    · congr 1
      rw [degY, degΨ, dif_pos hr, dif_pos hr, hv]; ring
    · exact AddMonoidAlgebra.single_zero _
  y_succ_ψ r hr v := by
    have hr0 := Nat.lt_of_succ_lt hr
    have hz := h.e_mul_self v
    rw [sub_mul, mul_assoc, mul_assoc, gE, gX_mul h _ _ hz, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_y h hr0 hz), gX_mul h _ _ (fix_ψ h hr hz)]
    have h3 : degY c (r + 1) (swapAt r hr v) = degY c r v := by
      simp [degY, dif_pos hr0, dif_pos hr, swapAt]
    have h5 := h.y_succ_ψ r hr v
    rw [sub_mul, mul_assoc, mul_assoc] at h5
    rw [h3, show degΨ c r v + (degY c r v + 0) = degY c r v + (degΨ c r v + 0) by ring]
    refine (AddMonoidAlgebra.single_sub _ _ _).symm.trans ?_
    rw [h5]
    split_ifs with hv
    · congr 1
      rw [degY, degΨ, dif_pos hr0, dif_pos hr, hv]; ring
    · exact AddMonoidAlgebra.single_zero _
  ψ_sq r hr v := by
    have hr0 := Nat.lt_of_succ_lt hr
    have hz := h.e_mul_self v
    have hD : ∀ p ∈ (Q (v ⟨r, hr0⟩) (v ⟨r + 1, hr⟩)).support,
        (p.1 : ℤ) * degY c r v + p.2 * degY c (r + 1) v =
          -(2 * c (v ⟨r, hr0⟩) (v ⟨r + 1, hr⟩)) := fun p hp => by
      rw [degY, degY, dif_pos hr0, dif_pos hr]; exact hQ _ _ p hp
    rw [gE, eval₂_gY_mul c h hr0 hr hD hz, ← h.ψ_sq r hr v, mul_assoc, gX_mul h _ _ hz,
      gX_mul h _ _ (fix_ψ h hr hz), mul_assoc]
    congr 1
    simp only [degΨ, dif_pos hr, swapAt, Function.comp_apply, swap_apply_left, swap_apply_right]
    rw [hc (v ⟨r + 1, hr⟩)]; ring
  ψ_braid r hr v := by
    have hr1 : r + 1 < n := by omega
    have hr0 : r < n := by omega
    have hz := h.e_mul_self v
    have ne1 : (⟨r + 2, hr⟩ : Fin n) ≠ ⟨r, hr0⟩ := by simp [Fin.ext_iff]
    have ne2 : (⟨r + 2, hr⟩ : Fin n) ≠ ⟨r + 1, hr1⟩ := by simp [Fin.ext_iff]
    have ne3 : (⟨r, hr0⟩ : Fin n) ≠ ⟨r + 1, hr1⟩ := by simp [Fin.ext_iff]
    rw [sub_mul]
    simp only [mul_assoc]
    rw [gE, gX_mul h _ _ hz, gX_mul h _ _ hz, gX_mul h _ _ (fix_ψ h hr hz),
      gX_mul h _ _ (fix_ψ h hr1 hz), gX_mul h _ _ (fix_ψ h hr1 (fix_ψ h hr hz)),
      gX_mul h _ _ (fix_ψ h hr (fix_ψ h hr1 hz))]
    have h5 := h.ψ_braid r hr v
    rw [sub_mul] at h5
    simp only [mul_assoc] at h5
    have hd : degΨ c (r + 1) (swapAt r hr1 (swapAt (r + 1) hr v)) +
        (degΨ c r (swapAt (r + 1) hr v) + (degΨ c (r + 1) v + 0)) =
        -(c (v ⟨r, hr0⟩) (v ⟨r + 1, hr1⟩) + c (v ⟨r, hr0⟩) (v ⟨r + 2, hr⟩) +
          c (v ⟨r + 1, hr1⟩) (v ⟨r + 2, hr⟩)) := by
      simp only [degΨ, dif_pos hr, dif_pos hr1, swapAt, Function.comp_apply, swap_apply_left,
        swap_apply_right, show r + 1 + 1 = r + 2 from rfl,
        swap_apply_of_ne_of_ne ne1 ne2, swap_apply_of_ne_of_ne ne3 ne1.symm]
      ring
    have hd' : degΨ c r (swapAt (r + 1) hr (swapAt r hr1 v)) +
        (degΨ c (r + 1) (swapAt r hr1 v) + (degΨ c r v + 0)) =
        -(c (v ⟨r, hr0⟩) (v ⟨r + 1, hr1⟩) + c (v ⟨r, hr0⟩) (v ⟨r + 2, hr⟩) +
          c (v ⟨r + 1, hr1⟩) (v ⟨r + 2, hr⟩)) := by
      simp only [degΨ, dif_pos hr, dif_pos hr1, swapAt, Function.comp_apply, swap_apply_left,
        swap_apply_right, show r + 1 + 1 = r + 2 from rfl,
        swap_apply_of_ne_of_ne ne1 ne2, swap_apply_of_ne_of_ne ne3 ne1.symm]
      ring
    rw [hd, hd']
    refine (AddMonoidAlgebra.single_sub _ _ _).symm.trans ?_
    rw [h5]
    split_ifs with hv
    · have hD : ∀ p ∈ (Q (v ⟨r, hr0⟩) (v ⟨r + 1, hr1⟩)).support,
          (p.1 : ℤ) * degY c r v + p.2 * degY c (r + 1) v =
            -(2 * c (v ⟨r, hr0⟩) (v ⟨r + 1, hr1⟩)) := fun p hp => by
        rw [degY, degY, dif_pos hr0, dif_pos hr1]; exact hQ _ _ p hp
      rw [divDiff_gY_mul c h hr0 hr1 hr (by rw [degY, degY, dif_pos hr, dif_pos hr0, hv]) hD hz]
      congr 1
      rw [degY, dif_pos hr0, ← hv, hc (v ⟨r + 1, hr1⟩)]; ring
    · exact AddMonoidAlgebra.single_zero _

end Graded

/-! ## The homogeneous parts -/

section Homog

variable {k : Type*} [CommRing k] {A : Type*} [Ring A] [Algebra k A]
variable {I : Type*} [DecidableEq I] {n : ℕ}
variable {Q : I → I → (ℕ × ℕ →₀ k)} {S : Finset (Fin n → I)}
variable {e : (Fin n → I) → A} {y ψ : ℕ → A} (c : I → I → ℤ)

/-- `IsMon c e y ψ d w x`: `x` is a product of generators, of total degree `d`, that starts on the
left with the word `w`. -/
inductive IsMon (c : I → I → ℤ) (e : (Fin n → I) → A) (y ψ : ℕ → A) : ℤ → (Fin n → I) → A → Prop
  | e (w) : IsMon c e y ψ 0 w (e w)
  | y (r) (hr : r < n) {d w x} (hx : IsMon c e y ψ d w x) :
      IsMon c e y ψ (degY c r w + d) w (y r * x)
  | ψ (r) (hr : r + 1 < n) {d w x} (hx : IsMon c e y ψ d w x) :
      IsMon c e y ψ (degΨ c r w + d) (swapAt r hr w) (ψ r * x)

variable (k) in
/-- **The homogeneous part of degree `d`**: the span of the products of generators of degree `d`. -/
def homog (c : I → I → ℤ) (e : (Fin n → I) → A) (y ψ : ℕ → A) (d : ℤ) : Submodule k A :=
  Submodule.span k {x | ∃ w, IsMon c e y ψ d w x}

omit [DecidableEq I] in
theorem IsMon.mem {d : ℤ} {w : Fin n → I} {x : A} (hx : IsMon c e y ψ d w x) :
    x ∈ homog k c e y ψ d := Submodule.subset_span ⟨w, hx⟩

omit [DecidableEq I] in
theorem e_mem_homog (w : Fin n → I) : e w ∈ homog k c e y ψ 0 := (IsMon.e w).mem c

variable (h : Relations Q S e y ψ)
include h

theorem IsMon.e_mul {d : ℤ} {w : Fin n → I} {x : A} (hx : IsMon c e y ψ d w x) : e w * x = x := by
  induction hx with
  | e w => exact h.e_mul_self w
  | y r hr _ ih => exact fix_y h hr ih
  | ψ r hr _ ih => exact fix_ψ h hr ih

theorem IsMon.e_mul_ne {d : ℤ} {v w : Fin n → I} {x : A} (hx : IsMon c e y ψ d w x) (hv : v ≠ w) :
    e v * x = 0 := by rw [← hx.e_mul c h, ← mul_assoc, h.e_mul_ne v w hv, zero_mul]

theorem e_mul_mem {d : ℤ} (w : Fin n → I) {x : A} (hx : x ∈ homog k c e y ψ d) :
    e w * x ∈ homog k c e y ψ d := by
  have h1 : homog k c e y ψ d ≤ (homog k c e y ψ d).comap (LinearMap.mulLeft k (e w)) := by
    refine Submodule.span_le.2 ?_
    rintro x ⟨v, hx : IsMon c e y ψ d v x⟩
    change e w * x ∈ homog k c e y ψ d
    by_cases hv : w = v
    · rw [hv, hx.e_mul c h]; exact hx.mem c
    · rw [hx.e_mul_ne c h hv]; exact Submodule.zero_mem _
  exact h1 hx

theorem y_e_mul_mem {d : ℤ} {r : ℕ} (hr : r < n) (w : Fin n → I) {x : A}
    (hx : x ∈ homog k c e y ψ d) : y r * (e w * x) ∈ homog k c e y ψ (degY c r w + d) := by
  have h1 : homog k c e y ψ d ≤ (homog k c e y ψ (degY c r w + d)).comap
      (LinearMap.mulLeft k (y r) ∘ₗ LinearMap.mulLeft k (e w)) := by
    refine Submodule.span_le.2 ?_
    rintro x ⟨v, hx : IsMon c e y ψ d v x⟩
    change y r * (e w * x) ∈ homog k c e y ψ (degY c r w + d)
    by_cases hv : w = v
    · subst hv; rw [hx.e_mul c h]; exact (hx.y r hr).mem c
    · rw [hx.e_mul_ne c h hv, mul_zero]; exact Submodule.zero_mem _
  exact h1 hx

theorem ψ_e_mul_mem {d : ℤ} {r : ℕ} (hr : r + 1 < n) (w : Fin n → I) {x : A}
    (hx : x ∈ homog k c e y ψ d) : ψ r * (e w * x) ∈ homog k c e y ψ (degΨ c r w + d) := by
  have h1 : homog k c e y ψ d ≤ (homog k c e y ψ (degΨ c r w + d)).comap
      (LinearMap.mulLeft k (ψ r) ∘ₗ LinearMap.mulLeft k (e w)) := by
    refine Submodule.span_le.2 ?_
    rintro x ⟨v, hx : IsMon c e y ψ d v x⟩
    change ψ r * (e w * x) ∈ homog k c e y ψ (degΨ c r w + d)
    by_cases hv : w = v
    · subst hv; rw [hx.e_mul c h]; exact (hx.ψ r hr).mem c
    · rw [hx.e_mul_ne c h hv, mul_zero]; exact Submodule.zero_mem _
  exact h1 hx

theorem IsMon.mul_mem {a b : ℤ} {w : Fin n → I} {x z : A} (hx : IsMon c e y ψ a w x)
    (hz : z ∈ homog k c e y ψ b) : x * z ∈ homog k c e y ψ (a + b) := by
  induction hx with
  | e w => rw [zero_add]; exact e_mul_mem c h w hz
  | @y r hr d w x hx ih =>
    have h1 := y_e_mul_mem c h hr w ih
    rwa [← mul_assoc (e w), hx.e_mul c h, ← mul_assoc, ← add_assoc] at h1
  | @ψ r hr d w x hx ih =>
    have h1 := ψ_e_mul_mem c h hr w ih
    rwa [← mul_assoc (e w), hx.e_mul c h, ← mul_assoc, ← add_assoc] at h1

/-- Degrees add up in products. -/
theorem mul_mem_homog {a b : ℤ} {x z : A} (hx : x ∈ homog k c e y ψ a)
    (hz : z ∈ homog k c e y ψ b) : x * z ∈ homog k c e y ψ (a + b) := by
  have h1 : homog k c e y ψ a ≤ (homog k c e y ψ (a + b)).comap (LinearMap.mulRight k z) := by
    refine Submodule.span_le.2 ?_
    rintro x ⟨v, hx⟩
    exact hx.mul_mem c h hz
  exact h1 hx

theorem one_mem_homog : (1 : A) ∈ homog k c e y ψ 0 := by
  rw [← h.sum_e]
  exact Submodule.sum_mem _ fun w _ => e_mem_homog c w

end Homog

section Algebra

variable {k : Type*} [CommRing k] {I : Type*} [DecidableEq I] {n : ℕ}
variable (Q : I → I → (ℕ × ℕ →₀ k)) (S : Finset (Fin n → I)) (c : I → I → ℤ)

/-- The homogeneous part of degree `d` of the algebra `R(S)`. -/
noncomputable abbrev KLRAlgebra.homog (d : ℤ) : Submodule k (KLRAlgebra Q S) :=
  MathlibExt.KLR.homog k c (KLRAlgebra.e Q S) (KLRAlgebra.y Q S) (KLRAlgebra.ψ Q S) d

theorem KLRAlgebra.iSup_homog : ⨆ d, KLRAlgebra.homog Q S c d = ⊤ := by
  set T := ⨆ d, KLRAlgebra.homog Q S c d with hT
  have h := KLRAlgebra.relations Q S
  have hle : ∀ d, KLRAlgebra.homog Q S c d ≤ T := le_iSup _
  have key : ∀ (a : KLRAlgebra Q S), (∀ d, ∀ x ∈ KLRAlgebra.homog Q S c d, a * x ∈ T) →
      ∀ x ∈ T, a * x ∈ T := fun a ha x hx => by
    have : T ≤ T.comap (LinearMap.mulLeft k a) := iSup_le fun d x hx => ha d x hx
    exact this hx
  have hy : ∀ r, ∀ x ∈ T, KLRAlgebra.y Q S r * x ∈ T := fun r => key _ fun d x hx => by
    by_cases hr : r < n
    · rw [← one_mul x, ← h.sum_e, Finset.sum_mul, Finset.mul_sum]
      exact Submodule.sum_mem _ fun w _ => hle _ (y_e_mul_mem c h hr w hx)
    · have h0 : KLRAlgebra.y Q S r = 0 := by
        simpa [KLRAlgebra.y] using KLRAlgebra.mk_rel (Rel.y_zero (Q := Q) (S := S) r (not_lt.1 hr))
      rw [h0, zero_mul]; exact T.zero_mem
  have hψ : ∀ r, ∀ x ∈ T, KLRAlgebra.ψ Q S r * x ∈ T := fun r => key _ fun d x hx => by
    by_cases hr : r + 1 < n
    · rw [← one_mul x, ← h.sum_e, Finset.sum_mul, Finset.mul_sum]
      exact Submodule.sum_mem _ fun w _ => hle _ (ψ_e_mul_mem c h hr w hx)
    · have h0 : KLRAlgebra.ψ Q S r = 0 := by
        simpa [KLRAlgebra.ψ] using KLRAlgebra.mk_rel (Rel.ψ_zero (Q := Q) (S := S) r (not_lt.1 hr))
      rw [h0, zero_mul]; exact T.zero_mem
  have hall : ∀ a : FreeAlgebra k (Gen I n), ∀ x ∈ T, KLRAlgebra.mk Q S a * x ∈ T := by
    intro a
    induction a using FreeAlgebra.induction with
    | grade0 t =>
      intro x hx
      rw [AlgHom.commutes, ← Algebra.smul_def]
      exact T.smul_mem _ hx
    | grade1 g =>
      cases g with
      | e w => exact key _ fun d x hx => hle d (e_mul_mem c h w hx)
      | y r => exact hy r
      | ψ r => exact hψ r
    | mul a b ha hb => intro x hx; rw [map_mul, mul_assoc]; exact ha _ (hb _ hx)
    | add a b ha hb => intro x hx; rw [map_add, add_mul]; exact T.add_mem (ha _ hx) (hb _ hx)
  refine eq_top_iff.2 fun x _ => ?_
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective k (Rel Q S) x
  have h1 := hall a 1 (hle 0 (one_mem_homog c h))
  rwa [mul_one] at h1

variable {Q S c} (hc : ∀ i j, c i j = c j i) (hQ : IsHomog c Q)

/-- The algebra homomorphism that puts each homogeneous element in its degree. -/
noncomputable def degMap : KLRAlgebra Q S →ₐ[k] AddMonoidAlgebra (KLRAlgebra Q S) ℤ :=
  KLRAlgebra.lift (graded_relations c (KLRAlgebra.relations Q S) hc hQ)

theorem degMap_homog (d : ℤ) {x : KLRAlgebra Q S} (hx : x ∈ KLRAlgebra.homog Q S c d) :
    degMap hc hQ x = AddMonoidAlgebra.single d x := by
  have h := KLRAlgebra.relations Q S
  have h1 : KLRAlgebra.homog Q S c d ≤ LinearMap.eqLocus (degMap hc hQ).toLinearMap
      (AddMonoidAlgebra.lsingle (R := k) d) := by
    clear hx x
    refine Submodule.span_le.2 ?_
    rintro x ⟨w, hx⟩
    replace hx : IsMon c (KLRAlgebra.e Q S) (KLRAlgebra.y Q S) (KLRAlgebra.ψ Q S) d w x := hx
    change degMap hc hQ x = AddMonoidAlgebra.single d x
    induction hx with
    | e w => exact KLRAlgebra.lift_e _ w
    | y r hr hy ih =>
      rw [map_mul, ih, degMap, KLRAlgebra.lift_y _ hr, gX_mul h _ _ (hy.e_mul c h)]
    | ψ r hr hy ih =>
      rw [map_mul, ih, degMap, KLRAlgebra.lift_ψ _ hr, gX_mul h _ _ (hy.e_mul c h)]
  exact h1 hx

include hc hQ in
/-- **The algebra is graded**: it is the direct sum of its homogeneous parts. -/
theorem KLRAlgebra.isInternal_homog : DirectSum.IsInternal (KLRAlgebra.homog Q S c) :=
  isInternal_of_degMap ((AddMonoidAlgebra.coeffLinearEquiv k).toLinearMap ∘ₗ (degMap hc hQ).toLinearMap)
    (fun _ _ hx => by
      simp only [LinearMap.coe_comp, LinearEquiv.coe_coe, Function.comp_apply, AlgHom.toLinearMap_apply,
        degMap_homog hc hQ _ hx]
      exact AddMonoidAlgebra.coeff_single _ _)
    (KLRAlgebra.iSup_homog Q S c)

end Algebra

end MathlibExt.KLR
