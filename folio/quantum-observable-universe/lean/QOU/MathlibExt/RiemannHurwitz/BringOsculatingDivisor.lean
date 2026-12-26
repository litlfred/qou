import QOU.MathlibExt.RiemannHurwitz.BringPlaneSections
import MathlibExt.BringOsculatingPlane

/-!
# Differentials and functions at the Weierstrass points of Bring's curve

`E` is the function field over an algebraically closed field `k` of characteristic zero of Bring's curve
`Σ zᵢ = Σ zᵢ² = Σ zᵢ³ = 0`, and `α, β, γ` are the roots of `X³ + 2X² + 3X + 4`. The Weierstrass point `W₃₄₅` is
`[1 : 1 : α : β : γ]`; `W₁₄₅ = [α : 1 : 1 : β : γ]` and `W₂₄₅ = [1 : α : 1 : β : γ]`. The points `P₃₄₅, P'₃₄₅` are
`[δ' : δ : X : Y : 112]` and `[δ : δ' : X : Y : 112]`, with the polynomials `X, Y` in `α, β` and the two roots `δ, δ'` of a
quadratic from `MathlibExt/BringOsculatingPlane.lean`. `P₁₄₅, P₂₄₅` have `X, Y, 112` in the places of `α, β, γ`.

* `differential_at_weierstrass`: `4 W₃₄₅ + P₃₄₅ + P'₃₄₅` is the divisor of a differential, and it is canonical.
* `function_at_weierstrass`: `P₁₄₅ + P'₁₄₅ + P₂₄₅ + P'₂₄₅ - 4 W₃₄₅` is the divisor of a function.
* `exists_weierstrass_points`: these points exist.

## Why

The osculating plane at `W₃₄₅` has order at least 4 there (`contact_orders`) and passes through the other two points. A plane
section has degree 6, so nothing is left over. The plane `γ z₃ = β z₄` passes through the three points `W₁₄₅, W₂₄₅, W₃₄₅`,
and it has order at least 2 at each, since `z₃ / z₄ - β / γ` has. Its section is `2 (W₁₄₅ + W₂₄₅ + W₃₄₅)`. The function is the
product of the osculating planes at `W₁₄₅` and `W₂₄₅`, divided by the square of this tritangent plane.

The other Weierstrass points come from these by permutations of the coordinates; the theorems apply to them because
`z ∘ π` satisfies the same hypotheses as `z`.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 3.6.
-/

set_option autoImplicit false

open BringWeierstrassPoints BringCyclicFixedPoints BringOsculatingPlane

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-! ## Orders of linear forms -/

section local_

variable {ν : E → ℤ} (h : IsNormVal ν) (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k E c) = 0)

include h hk

/-- The value of a linear form. -/
theorem form_value {z : Fin 5 → E} {P : Fin 5 → k} {y : E}
    (hy : ∀ i, Near ν 1 (z i / y - algebraMap k E (P i))) (a : Fin 5 → k) :
    Near ν 1 ((∑ i, algebraMap k E (a i) * z i) / y - algebraMap k E (∑ i, a i * P i)) := by
  have e : (∑ i, algebraMap k E (a i) * z i) / y - algebraMap k E (∑ i, a i * P i) =
      ∑ i, algebraMap k E (a i) * (z i / y - algebraMap k E (P i)) := by
    rw [Finset.sum_div, map_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [map_mul]; ring
  rw [e]
  exact Near.sum h _ _ fun i _ => Near.const_mul h hk _ (hy i)

/-- The common factor of the coordinates has the least order of the coordinates. -/
theorem ord_scale {z : Fin 5 → E} {P : Fin 5 → k} (hP : P ≠ 0) {y : E} (hy0 : y ≠ 0)
    (hy : ∀ i, Near ν 1 (z i / y - algebraMap k E (P i))) {m : ℤ} (hm : ∀ i, Near ν m (z i))
    (hm' : ∃ i, ¬ Near ν (m + 1) (z i)) : ν y = m := by
  apply le_antisymm
  · obtain ⟨i, hi⟩ := hm'
    by_contra hlt
    push_neg at hlt
    apply hi
    have h1 : Near ν 0 (z i / y) := by
      have := Near.add h (Near.mono (hy i) zero_le_one) (Near.const h hk (P i))
      rwa [sub_add_cancel] at this
    have h2 := Near.mul h (.inr le_rfl : Near ν (ν y) y) h1
    rw [mul_div_cancel₀ _ hy0] at h2
    exact Near.mono h2 (by omega)
  · obtain ⟨j, hj⟩ := Function.ne_iff.1 hP
    obtain ⟨h1, h2⟩ := Near.ord_eq_zero h hk hj (hy j)
    have hz : z j ≠ 0 := fun h0 => h1 (by rw [h0, zero_div])
    have h3 : ν (z j) = ν y + ν (z j / y) := by rw [← h.mul _ _ hy0 h1, mul_div_cancel₀ _ hy0]
    have := (hm j).resolve_left hz
    omega

omit hk in
/-- From the quotient by the common factor back to the form. -/
theorem near_of_div {l y : E} (hy0 : y ≠ 0) {m n : ℤ} (hy : ν y = m) (hl : Near ν n (l / y)) : Near ν (m + n) l := by
  have h1 := Near.mul h (.inr hy.ge : Near ν m y) hl
  rwa [mul_div_cancel₀ _ hy0] at h1

end local_

theorem HasPoint.perm {ν : E → ℤ} {z : Fin 5 → E} {P : Fin 5 → k} (h : HasPoint ν z P) (π : Equiv.Perm (Fin 5)) :
    HasPoint ν (z ∘ π) (P ∘ π) := by
  obtain ⟨y, hy, hP⟩ := h
  exact ⟨y, hy, fun i => hP (π i)⟩

/-! ## The points -/

/-- The point `[δ' : δ : X : Y : 112]`, with `X`, `Y` the polynomials `coordX`, `coordY` in `α`, `β`. -/
def restPoint (α β δ δ' : k) : Fin 5 → k := ![δ', δ, coordX α β, coordY α β, 112]

/-- The coefficients of the osculating plane at `[1 : 1 : α : β : γ]`. -/
def oscForm (α β γ : k) : Fin 5 → k := ![0, 0, (α - 1) ^ 2, (β - 1) ^ 2, (γ - 1) ^ 2]

/-- The coefficients of the plane `γ z₃ = β z₄`. -/
def triForm (β γ : k) : Fin 5 → k := ![0, 0, 0, γ, -β]

section roots

variable {α β γ : k} (hR : IsRoots 1 α β γ)

include hR

theorem _root_.BringWeierstrassPoints.IsRoots.relations : γ = -2 - α - β ∧ α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0 ∧
    β ^ 2 + (α + 2) * β + (α ^ 2 + 2 * α + 3) = 0 := by
  obtain ⟨e1, e2, e3⟩ := hR
  have hg : γ = -2 - α - β := by linear_combination e1
  subst hg
  exact ⟨rfl, by linear_combination -α * e2 + e3, by linear_combination -e2⟩

theorem onBring_restPoint {δ δ' : k} (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) :
    OnBring (restPoint α β δ δ') ∧ ∑ i, oscForm α β γ i * restPoint α β δ δ' i = 0 := by
  obtain ⟨rfl, ha, hb⟩ := hR.relations
  obtain ⟨h1, h2, h3, h4⟩ := onCurve_P345 ha hb hd hdd
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩ <;>
    simp only [Fin.sum_univ_five, restPoint, oscForm, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4]
  · exact h1
  · exact h2
  · exact h3
  · linear_combination h4

variable [CharZero k]

/-- The two further points of the osculating plane are different. -/
theorem root_ne_root {δ δ' : k} (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) : δ ≠ δ' := by
  rintro rfl
  obtain ⟨-, ha, hb⟩ := hR.relations
  have h1 : (752640 : k) = 0 := by
    unfold sumδ at hd
    unfold prodδ at hdd
    linear_combination -(-7 * α * β + 8 * α + 8 * β + 13) *
        ((δ + δ + 8 * ((11 * α + 12) * β + 4 * (3 * α + 2))) * hd - 4 * hdd) -
      (54208 * α ^ 4 + 108416 * α ^ 3 + 404760 * α ^ 2 + 501472 * α +
        β * (-54208 * α ^ 3 - 56320 * α ^ 2 + 70656 * α + 73728) - 500480) * hb -
      (-54208 * α ^ 3 - 108416 * α ^ 2 + α * (-52096 * β - 404760) - 242136 * β - 210912) * ha
  norm_num at h1

/-- The osculating plane does not vanish at `[α : 1 : 1 : β : γ]`. -/
theorem oscForm_ne : ∑ i, oscForm α β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (0 : Fin 5) 2) i ≠ 0 := by
  obtain ⟨-, -, -, hα, -⟩ := roots_ne hR
  have h1 : ∑ i, oscForm α β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (0 : Fin 5) 2) i = -(α - 1) ^ 3 := by
    obtain ⟨r1, r2, r3⟩ := onBring_doublePoint hR
    simp only [Fin.sum_univ_five, doublePoint, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4] at r1 r2 r3
    have s0 : Equiv.swap (0 : Fin 5) 2 2 = 0 := by decide
    have s3 : Equiv.swap (0 : Fin 5) 2 3 = 3 := by decide
    have s4 : Equiv.swap (0 : Fin 5) 2 4 = 4 := by decide
    simp only [Fin.sum_univ_five, Function.comp_apply, s0, s3, s4, oscForm, doublePoint, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4]
    linear_combination r3 - 2 * r2 + r1
  rw [h1]
  exact neg_ne_zero.2 (pow_ne_zero 3 (sub_ne_zero.2 hα))

/-- The plane `γ z₃ = β z₄` does not vanish at `[1 : 1 : α : γ : β]`. -/
theorem triForm_ne : ∑ i, triForm β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (3 : Fin 5) 4) i ≠ 0 := by
  obtain ⟨-, -, hβγ, -⟩ := roots_ne hR
  have s3 : Equiv.swap (3 : Fin 5) 4 3 = 4 := by decide
  have s4 : Equiv.swap (3 : Fin 5) 4 4 = 3 := by decide
  have h1 : ∑ i, triForm β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (3 : Fin 5) 4) i = -((β - γ) * (β + γ)) := by
    simp only [Fin.sum_univ_five, Function.comp_apply, s3, s4, triForm, doublePoint, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4]
    ring
  rw [h1]
  refine neg_ne_zero.2 (mul_ne_zero (sub_ne_zero.2 hβγ) fun h0 => ?_)
  obtain ⟨hg, ha, -⟩ := hR.relations
  have h2 : (2 : k) = 0 := by linear_combination -ha + (α ^ 2 + 3) * (hg - h0)
  norm_num at h2

end roots

variable [IsAlgClosed k] [CharZero k]

omit [IsAlgClosed k] in
/-- The coordinates of the curve satisfy its equations as power sums. -/
theorem onBring_of_isBring {z : Fin 5 → E} (h : IsBring k z) : OnBring z := by
  haveI : CharZero E := charZero_of_injective_algebraMap (algebraMap k E).injective
  exact (bringEq_iff_powerSum two_ne_zero three_ne_zero z).1 h.eqs

omit [IsAlgClosed k] in
theorem _root_.BringCyclicFixedPoints.OnBring.bringEq {v : Fin 5 → k} (h : OnBring v) : BringEq v :=
  (bringEq_iff_powerSum (by norm_num) (by norm_num) v).2 h

/-- Every point of the curve is the point at some place. -/
theorem exists_hasPoint {z : Fin 5 → E} (h : IsBring k z) {v : Fin 5 → k} (hv : v ≠ 0) (hB : OnBring v) :
    ∃ ν : curvePoints k E, HasPoint ν.1 z v := by
  obtain ⟨ν, hν, j, hj, hzj, h1⟩ := h.exists_place hv hB.bringEq
  have hj' : algebraMap k E (v j) ≠ 0 := (_root_.map_ne_zero _).2 hj
  refine ⟨⟨ν, hν⟩, z j / algebraMap k E (v j), div_ne_zero hzj hj', fun i => ?_⟩
  have e : z i / (z j / algebraMap k E (v j)) - algebraMap k E (v i) =
      algebraMap k E (v j) * (z i / z j - algebraMap k E (v i / v j)) := by
    rw [mul_sub, ← map_mul, mul_div_cancel₀ _ hj, div_div_eq_mul_div]
    ring
  rw [e]
  exact Near.const_mul hν.1 hν.2.2 _ (h1 i)

/-- A linear form that is not zero at some point of the curve is not zero in the function field. -/
theorem form_ne_zero {z : Fin 5 → E} (h : IsBring k z) {v : Fin 5 → k} (hB : OnBring v) {a : Fin 5 → k}
    (ha : ∑ i, a i * v i ≠ 0) : ∑ i, algebraMap k E (a i) * z i ≠ 0 := by
  have hv : v ≠ 0 := by
    rintro rfl
    simp at ha
  obtain ⟨ν, y, -, hy⟩ := exists_hasPoint h hv hB
  intro h0
  have h1 := form_value ν.2.1 ν.2.2.2 hy a
  rw [h0, zero_div, zero_sub, ← map_neg] at h1
  exact ha (neg_eq_zero.1 (Near.const_eq_zero ν.2.1 ν.2.2.2 h1))

/-- `K(ν) = -minᵢ ν(zᵢ)` at every point, and `K` has degree 6. -/
structure IsCoordinateDivisor (z : Fin 5 → E) (K : curvePoints k E →₀ ℤ) : Prop where
  deg : (K.sum fun _ n => n) = 6
  near : ∀ ν : curvePoints k E, ∀ i, Near ν.1 (-K ν) (z i)
  sharp : ∀ ν : curvePoints k E, ∃ i, ¬ Near ν.1 (-K ν + 1) (z i)
  div : ∀ f : E, f ≠ 0 → ∃ D : curvePoints k E →₀ ℤ, (∀ ν, D ν = ν.1 f) ∧ (D.sum fun _ n => n) = 0

omit [IsAlgClosed k] [CharZero k] in
theorem IsCoordinateDivisor.perm {z : Fin 5 → E} {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K)
    (π : Equiv.Perm (Fin 5)) : IsCoordinateDivisor (z ∘ π) K where
  deg := hK.deg
  near := fun ν i => hK.near ν (π i)
  sharp := fun ν => by
    obtain ⟨i, hi⟩ := hK.sharp ν
    exact ⟨π.symm i, by simpa using hi⟩
  div := hK.div

variable {z : Fin 5 → E} {α β γ δ δ' : k} (hR : IsRoots 1 α β γ)

omit [IsAlgClosed k] [CharZero k] in
theorem doublePoint_ne_zero : doublePoint 1 α β γ ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)

omit [IsAlgClosed k] in
theorem restPoint_ne_zero : restPoint α β δ δ' ≠ 0 := fun h0 => by
  have h1 : (112 : k) = 0 := congrFun h0 4
  norm_num at h1

omit [IsAlgClosed k] in
include hR in
/-- The three points of the osculating plane are different. -/
theorem points_ne (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) {W P P' : curvePoints k E}
    (hW : HasPoint W.1 z (doublePoint 1 α β γ)) (hP : HasPoint P.1 z (restPoint α β δ δ'))
    (hP' : HasPoint P'.1 z (restPoint α β δ' δ)) : W ≠ P ∧ W ≠ P' ∧ P ≠ P' := by
  have hne := root_ne_root hR hd hdd
  refine ⟨?_, ?_, ?_⟩ <;> rintro rfl
  · obtain ⟨c, -, hc⟩ := hW.unique W.2.1 W.2.2.2 hP doublePoint_ne_zero restPoint_ne_zero
    exact hne ((hc 1).trans (hc 0).symm)
  · obtain ⟨c, -, hc⟩ := hW.unique W.2.1 W.2.2.2 hP' doublePoint_ne_zero restPoint_ne_zero
    exact hne ((hc 0).trans (hc 1).symm)
  · obtain ⟨c, -, hc⟩ := hP.unique P.2.1 P.2.2.2 hP' restPoint_ne_zero restPoint_ne_zero
    have h4 : (112 : k) = c * 112 := hc 4
    have hc1 : c = 1 := mul_right_cancel₀ (by norm_num : (112 : k) ≠ 0) (by rw [← h4, one_mul])
    have h0 : δ = c * δ' := hc 0
    rw [hc1, one_mul] at h0
    exact hne h0

include hR in
/-- **The section of the osculating plane** at `W₃₄₅` is `4 W₃₄₅ + P₃₄₅ + P'₃₄₅`. -/
theorem osculating_section (h : IsBring k z) (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β)
    {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K) {W P P' : curvePoints k E}
    (hW : HasPoint W.1 z (doublePoint 1 α β γ)) (hP : HasPoint P.1 z (restPoint α β δ δ'))
    (hP' : HasPoint P'.1 z (restPoint α β δ' δ)) :
    ∑ i, algebraMap k E (oscForm α β γ i) * z i ≠ 0 ∧ ∀ ν : curvePoints k E,
      (Finsupp.single W 4 + Finsupp.single P 1 + Finsupp.single P' 1 : curvePoints k E →₀ ℤ) ν =
        K ν + ν.1 (∑ i, algebraMap k E (oscForm α β γ i) * z i) := by
  have hl : ∑ i, algebraMap k E (oscForm α β γ i) * z i ≠ 0 :=
    form_ne_zero h ((onBring_doublePoint hR).comp (Equiv.swap (0 : Fin 5) 2)) (oscForm_ne hR)
  obtain ⟨n1, n2, n3⟩ := points_ne hR hd hdd hW hP hP'
  refine ⟨hl, section_divisor hK.deg hK.near hK.div hl ?_ fun ν hν => ?_⟩
  · rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl),
      Finsupp.sum_single_index rfl, Finsupp.sum_single_index rfl, Finsupp.sum_single_index rfl]
    norm_num
  have simple : ∀ {Q : curvePoints k E} {ε ε' : k}, ε + ε' = sumδ α β → ε * ε' = prodδ α β →
      HasPoint Q.1 z (restPoint α β ε ε') → Near Q.1 (-K Q + 1) (∑ i, algebraMap k E (oscForm α β γ i) * z i) := by
    rintro Q ε ε' he hee ⟨y, hy0, hy⟩
    have h1 := form_value Q.2.1 Q.2.2.2 hy (oscForm α β γ)
    rw [(onBring_restPoint hR he hee).2, map_zero, sub_zero] at h1
    exact near_of_div Q.2.1 hy0 (ord_scale Q.2.1 Q.2.2.2 restPoint_ne_zero hy0 hy (hK.near Q) (hK.sharp Q)) h1
  by_cases hνW : ν = W
  · subst hνW
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne n1,
      Finsupp.single_eq_of_ne n2]
    obtain ⟨y, hy0, hy, -, -, -, h4⟩ := contact_orders ν.2.1 ν.2.2.2 hR
      (onBring_of_isBring h) hW
    refine near_of_div ν.2.1 hy0 (ord_scale ν.2.1 ν.2.2.2 doublePoint_ne_zero hy0 hy (hK.near ν) (hK.sharp ν)) ?_
    have e : ∑ i, algebraMap k E (oscForm α β γ i) * z i = algebraMap k E ((α - 1) ^ 2) * z 2 +
        algebraMap k E ((β - 1) ^ 2) * z 3 + algebraMap k E ((γ - 1) ^ 2) * z 4 := by
      simp only [Fin.sum_univ_five, oscForm, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4, map_zero,
        zero_mul, zero_add]
    rw [e]
    simpa using h4
  by_cases hνP : ν = P
  · subst hνP
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hνW,
      Finsupp.single_eq_of_ne n3, zero_add, add_zero]
    exact simple hd hdd hP
  by_cases hνP' : ν = P'
  · subst hνP'
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne hνW,
      Finsupp.single_eq_of_ne hνP, zero_add, zero_add]
    exact simple (by rw [add_comm, hd]) (by rw [mul_comm, hdd]) hP'
  · rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_of_ne hνW, Finsupp.single_eq_of_ne hνP,
      Finsupp.single_eq_of_ne hνP'] at hν
    exact absurd hν (by norm_num)

omit [IsAlgClosed k] in
include hR in
/-- The plane `γ z₃ = β z₄` has order at least 2 at `W₃₄₅`. -/
theorem triForm_near (h : IsBring k z) {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K) {W : curvePoints k E}
    (hW : HasPoint W.1 z (doublePoint 1 α β γ)) :
    Near W.1 (-K W + 2) (∑ i, algebraMap k E (triForm β γ i) * z i) := by
  obtain ⟨y, hy0, hy, -, h3, h4, -⟩ := contact_orders W.2.1 W.2.2.2 hR
    (onBring_of_isBring h) hW
  refine near_of_div W.2.1 hy0 (ord_scale W.2.1 W.2.2.2 doublePoint_ne_zero hy0 hy (hK.near W) (hK.sharp W)) ?_
  have e : (∑ i, algebraMap k E (triForm β γ i) * z i) / y = algebraMap k E γ * (z 3 / y - algebraMap k E β) := by
    simp only [Fin.sum_univ_five, triForm, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4, map_zero,
      zero_mul, zero_add, map_neg]
    rw [add_div, mul_div_assoc, mul_div_assoc, h4]
    ring
  rw [e]
  exact Near.const_mul W.2.1 W.2.2.2 _ h3

include hR in
/-- **The section of the tritangent plane** `γ z₃ = β z₄` is `2 (W₁₄₅ + W₂₄₅ + W₃₄₅)`. -/
theorem tritangent_section (h : IsBring k z) {K : curvePoints k E →₀ ℤ} (hK : IsCoordinateDivisor z K)
    {W₁ W₂ W₃ : curvePoints k E} (h1 : HasPoint W₁.1 z ![α, 1, 1, β, γ]) (h2 : HasPoint W₂.1 z ![1, α, 1, β, γ])
    (h3 : HasPoint W₃.1 z ![1, 1, α, β, γ]) :
    ∑ i, algebraMap k E (triForm β γ i) * z i ≠ 0 ∧ ∀ ν : curvePoints k E,
      (Finsupp.single W₁ 2 + Finsupp.single W₂ 2 + Finsupp.single W₃ 2 : curvePoints k E →₀ ℤ) ν =
        K ν + ν.1 (∑ i, algebraMap k E (triForm β γ i) * z i) := by
  have hl : ∑ i, algebraMap k E (triForm β γ i) * z i ≠ 0 :=
    form_ne_zero h ((onBring_doublePoint hR).comp (Equiv.swap (3 : Fin 5) 4)) (triForm_ne hR)
  obtain ⟨-, -, -, hα, -⟩ := roots_ne hR
  have p1 : (![α, 1, 1, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 1)
  have p2 : (![1, α, 1, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)
  have p3 : (![1, 1, α, β, γ] : Fin 5 → k) ≠ 0 := fun h0 => one_ne_zero (α := k) (congrFun h0 0)
  have n12 : W₁ ≠ W₂ := by
    rintro rfl
    obtain ⟨c, -, hc⟩ := h1.unique W₁.2.1 W₁.2.2.2 h2 p1 p2
    have c2 : (1 : k) = c * 1 := hc 2
    have c1 : α = c * 1 := hc 1
    exact hα (c1.trans c2.symm)
  have n13 : W₁ ≠ W₃ := by
    rintro rfl
    obtain ⟨c, -, hc⟩ := h1.unique W₁.2.1 W₁.2.2.2 h3 p1 p3
    have c1 : (1 : k) = c * 1 := hc 1
    have c2 : α = c * 1 := hc 2
    exact hα (c2.trans c1.symm)
  have n23 : W₂ ≠ W₃ := by
    rintro rfl
    obtain ⟨c, -, hc⟩ := h2.unique W₂.2.1 W₂.2.2.2 h3 p2 p3
    have c1 : (1 : k) = c * 1 := hc 0
    have c2 : α = c * 1 := hc 2
    exact hα (c2.trans c1.symm)
  refine ⟨hl, section_divisor hK.deg hK.near hK.div hl ?_ fun ν hν => ?_⟩
  · rw [Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl), Finsupp.sum_add_index' (fun _ => rfl) (fun _ _ _ => rfl),
      Finsupp.sum_single_index rfl, Finsupp.sum_single_index rfl, Finsupp.sum_single_index rfl]
    norm_num
  -- a permutation that fixes the coordinates 3 and 4 fixes the plane
  have key : ∀ (π : Equiv.Perm (Fin 5)), π 3 = 3 → π 4 = 4 → ∀ {W : curvePoints k E},
      HasPoint W.1 (z ∘ π) (doublePoint 1 α β γ) →
      Near W.1 (-K W + 2) (∑ i, algebraMap k E (triForm β γ i) * z i) := by
    intro π e3 e4 W hW
    have h5 := triForm_near hR (Hyperelliptic.IsBring.perm h π) (hK.perm π) hW
    have e : ∑ i, algebraMap k E (triForm β γ i) * (z ∘ π) i = ∑ i, algebraMap k E (triForm β γ i) * z i := by
      simp only [Fin.sum_univ_five, triForm, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4, map_zero,
        zero_mul, zero_add, Function.comp_apply, e3, e4]
    rwa [e] at h5
  by_cases c1 : ν = W₁
  · subst c1
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne n12,
      Finsupp.single_eq_of_ne n13, add_zero, add_zero]
    refine key (Equiv.swap 0 2) (by decide) (by decide) ?_
    have e : (![α, 1, 1, β, γ] : Fin 5 → k) ∘ Equiv.swap (0 : Fin 5) 2 = doublePoint 1 α β γ := by
      funext i; fin_cases i <;> rfl
    exact e ▸ h1.perm _
  by_cases c2 : ν = W₂
  · subst c2
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne c1,
      Finsupp.single_eq_of_ne n23, add_zero, zero_add]
    refine key (Equiv.swap 1 2) (by decide) (by decide) ?_
    have e : (![1, α, 1, β, γ] : Fin 5 → k) ∘ Equiv.swap (1 : Fin 5) 2 = doublePoint 1 α β γ := by
      funext i; fin_cases i <;> rfl
    exact e ▸ h2.perm _
  by_cases c3 : ν = W₃
  · subst c3
    rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_same, Finsupp.single_eq_of_ne c1,
      Finsupp.single_eq_of_ne c2, zero_add, zero_add]
    exact triForm_near hR h hK h3
  · rw [Finsupp.add_apply, Finsupp.add_apply, Finsupp.single_eq_of_ne c1, Finsupp.single_eq_of_ne c2,
      Finsupp.single_eq_of_ne c3] at hν
    exact absurd hν (by norm_num)

/-! ## The theorems -/

include hR in
/-- **Braden–Disney-Hogg, Proposition 3.6, the differential.** There is a differential `f dx` on Bring's curve with divisor
`4 W₃₄₅ + P₃₄₅ + P'₃₄₅`. The divisor is effective, so the differential is holomorphic; it is canonical in the sense of the
Riemann–Roch theorem; and the three points are different.

Cited result: s40879-023-00706-0#proposition:3.6 -/
theorem differential_at_weierstrass (h : IsBring k z) (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β)
    {W P P' : curvePoints k E} (hW : HasPoint W.1 z ![1, 1, α, β, γ])
    (hP : HasPoint P.1 z ![δ', δ, coordX α β, coordY α β, 112])
    (hP' : HasPoint P'.1 z ![δ, δ', coordX α β, coordY α β, 112]) :
    (W ≠ P ∧ W ≠ P' ∧ P ≠ P') ∧
    IsCanonicalDivisor k 4 (Finsupp.single W 4 + Finsupp.single P 1 + Finsupp.single P' 1) ∧
    ∃ x f : E, Transcendental k x ∧ f ≠ 0 ∧
      IsDifferentialDivisor x f (Finsupp.single W 4 + Finsupp.single P 1 + Finsupp.single P' 1) := by
  obtain ⟨K, hcan, hdeg, hnear, ⟨x, f, hx, hf, hxf⟩, hdiv⟩ := exists_coordinate_divisor h
  obtain ⟨hl, hs⟩ := osculating_section hR h hd hdd (K := K)
    ⟨hdeg, fun ν => (hnear ν).1, fun ν => (hnear ν).2, hdiv⟩ hW hP hP'
  exact ⟨points_ne hR hd hdd hW hP hP', hcan.add hl hs, x, _, hx, mul_ne_zero hf hl, hxf.add hf hl hs⟩

include hR in
/-- **Braden–Disney-Hogg, Proposition 3.6, the function.** There is a function on Bring's curve with divisor
`P₁₄₅ + P'₁₄₅ + P₂₄₅ + P'₂₄₅ - 4 W₃₄₅`.

Cited result: s40879-023-00706-0#proposition:3.6 -/
theorem function_at_weierstrass (h : IsBring k z) (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β)
    {W P₁ P₁' P₂ P₂' : curvePoints k E} (hW : HasPoint W.1 z ![1, 1, α, β, γ])
    (h1 : HasPoint P₁.1 z ![coordX α β, δ, δ', coordY α β, 112])
    (h1' : HasPoint P₁'.1 z ![coordX α β, δ', δ, coordY α β, 112])
    (h2 : HasPoint P₂.1 z ![δ', coordX α β, δ, coordY α β, 112])
    (h2' : HasPoint P₂'.1 z ![δ, coordX α β, δ', coordY α β, 112]) :
    ∃ f : E, f ≠ 0 ∧ ∀ ν : curvePoints k E, ν.1 f =
      (Finsupp.single P₁ 1 + Finsupp.single P₁' 1 + Finsupp.single P₂ 1 + Finsupp.single P₂' 1 -
        Finsupp.single W 4 : curvePoints k E →₀ ℤ) ν := by
  obtain ⟨K, -, hdeg, hnear, -, hdiv⟩ := exists_coordinate_divisor h
  have hK : IsCoordinateDivisor z K := ⟨hdeg, fun ν => (hnear ν).1, fun ν => (hnear ν).2, hdiv⟩
  have e1 : (doublePoint 1 α β γ) ∘ Equiv.swap (0 : Fin 5) 2 = ![α, 1, 1, β, γ] := by
    funext i; fin_cases i <;> rfl
  have e2 : (doublePoint 1 α β γ) ∘ Equiv.swap (1 : Fin 5) 2 = ![1, α, 1, β, γ] := by
    funext i; fin_cases i <;> rfl
  have e1' : (![α, 1, 1, β, γ] : Fin 5 → k) ∘ Equiv.swap (0 : Fin 5) 2 = doublePoint 1 α β γ := by
    funext i; fin_cases i <;> rfl
  have e2' : (![1, α, 1, β, γ] : Fin 5 → k) ∘ Equiv.swap (1 : Fin 5) 2 = doublePoint 1 α β γ := by
    funext i; fin_cases i <;> rfl
  have p1 : ∀ ε ε' : k, (![coordX α β, ε, ε', coordY α β, 112] : Fin 5 → k) ∘ Equiv.swap (0 : Fin 5) 2 =
      restPoint α β ε ε' := fun ε ε' => by funext i; fin_cases i <;> rfl
  have p2 : ∀ ε ε' : k, (![ε', coordX α β, ε, coordY α β, 112] : Fin 5 → k) ∘ Equiv.swap (1 : Fin 5) 2 =
      restPoint α β ε ε' := fun ε ε' => by funext i; fin_cases i <;> rfl
  obtain ⟨W₁, hW₁⟩ := exists_hasPoint h (v := ![α, 1, 1, β, γ]) (fun h0 => one_ne_zero (α := k) (congrFun h0 1))
    (e1 ▸ (onBring_doublePoint hR).comp (Equiv.swap (0 : Fin 5) 2))
  obtain ⟨W₂, hW₂⟩ := exists_hasPoint h (v := ![1, α, 1, β, γ]) (fun h0 => one_ne_zero (α := k) (congrFun h0 0))
    (e2 ▸ (onBring_doublePoint hR).comp (Equiv.swap (1 : Fin 5) 2))
  obtain ⟨n1, s1⟩ := osculating_section hR (Hyperelliptic.IsBring.perm h (Equiv.swap (0 : Fin 5) 2)) hd hdd (hK.perm _)
    (e1' ▸ hW₁.perm _) (p1 δ δ' ▸ h1.perm _) (p1 δ' δ ▸ h1'.perm _)
  obtain ⟨n2, s2⟩ := osculating_section hR (Hyperelliptic.IsBring.perm h (Equiv.swap (1 : Fin 5) 2)) hd hdd (hK.perm _)
    (e2' ▸ hW₂.perm _) (p2 δ δ' ▸ h2.perm _) (p2 δ' δ ▸ h2'.perm _)
  obtain ⟨n3, s3⟩ := tritangent_section hR h hK hW₁ hW₂ hW
  refine ⟨_, mul_ne_zero (mul_ne_zero n1 n2) (inv_ne_zero (mul_ne_zero n3 n3)), fun ν => ?_⟩
  have t1 := s1 ν
  have t2 := s2 ν
  have t3 := s3 ν
  rw [ν.2.1.mul _ _ (mul_ne_zero n1 n2) (inv_ne_zero (mul_ne_zero n3 n3)), ν.2.1.mul _ _ n1 n2,
    ν.2.1.inv (mul_ne_zero n3 n3), ν.2.1.mul _ _ n3 n3]
  have q : ∀ Q : curvePoints k E, ∀ n : ℕ, (Finsupp.single Q (n : ℤ)) ν = n * (Finsupp.single Q (1 : ℤ)) ν := fun Q n => by
    rw [← Finsupp.smul_single_one, Finsupp.smul_apply, smul_eq_mul]
  have q4 := fun Q => q Q 4
  have q2 := fun Q => q Q 2
  push_cast at q4 q2
  simp only [Finsupp.add_apply, Finsupp.sub_apply, q4, q2] at t1 t2 t3 ⊢
  linarith

include hR in
/-- The points of Proposition 3.6 exist: the quadratic has roots `δ, δ'`, and `W₃₄₅`, `P₃₄₅`, `P'₃₄₅` are points of the
curve. -/
theorem exists_weierstrass_points (h : IsBring k z) : ∃ δ δ' : k, δ + δ' = sumδ α β ∧ δ * δ' = prodδ α β ∧
    ∃ W P P' : curvePoints k E, HasPoint W.1 z ![1, 1, α, β, γ] ∧
      HasPoint P.1 z ![δ', δ, coordX α β, coordY α β, 112] ∧
      HasPoint P'.1 z ![δ, δ', coordX α β, coordY α β, 112] := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (sumδ α β ^ 2 - 4 * prodδ α β) (n := 2) (by norm_num)
  have hd : (sumδ α β + s) / 2 + (sumδ α β - s) / 2 = sumδ α β := by ring
  have hdd : (sumδ α β + s) / 2 * ((sumδ α β - s) / 2) = prodδ α β := by linear_combination -hs / 4
  obtain ⟨W, hW⟩ := exists_hasPoint h doublePoint_ne_zero (onBring_doublePoint hR)
  obtain ⟨P, hP⟩ := exists_hasPoint h restPoint_ne_zero (onBring_restPoint hR hd hdd).1
  obtain ⟨P', hP'⟩ := exists_hasPoint h restPoint_ne_zero
    (onBring_restPoint hR (δ := (sumδ α β - s) / 2) (δ' := (sumδ α β + s) / 2) (by rw [add_comm, hd])
      (by rw [mul_comm, hdd])).1
  exact ⟨_, _, hd, hdd, W, P, P', hW, hP, hP'⟩

end RiemannRoch
