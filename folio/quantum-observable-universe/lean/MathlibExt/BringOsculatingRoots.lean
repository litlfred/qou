import MathlibExt.BringOsculatingPlane
import MathlibExt.BringWeierstrassPoints

/-!
# The points and planes of Proposition 3.6 on Bring's curve, over a commutative ring

`α`, `β`, `γ` are roots of `X³ + 2X² + 3X + 4` in a commutative ring `R` (`IsRoots 1 α β γ`).

* `roots_ne`: in characteristic zero the roots are different from each other and from `0` and `1`.
* `restPoint`, `oscForm`, `triForm`: the point `[δ' : δ : X : Y : 112]`, the osculating plane at `[1 : 1 : α : β : γ]`, and
  the plane `γ z₃ = β z₄`.
* `onBring_restPoint`: the point is on the curve and on the osculating plane.
* `root_ne_root`: `δ ≠ δ'` in characteristic zero.
* `oscForm_ne`, `triForm_ne`: over a domain of characteristic zero, the planes do not contain two of the other points.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, Prop. 3.6.
-/

set_option autoImplicit false

namespace BringWeierstrassPoints

open BringCyclicFixedPoints BringOsculatingPlane

section vec

variable {S : Type*} (a b c d e : S)

theorem vec5_0 : (![a, b, c, d, e] : Fin 5 → S) 0 = a := rfl
theorem vec5_1 : (![a, b, c, d, e] : Fin 5 → S) 1 = b := rfl
theorem vec5_2 : (![a, b, c, d, e] : Fin 5 → S) 2 = c := rfl
theorem vec5_3 : (![a, b, c, d, e] : Fin 5 → S) 3 = d := rfl
theorem vec5_4 : (![a, b, c, d, e] : Fin 5 → S) 4 = e := rfl

end vec

variable {R : Type*} [CommRing R]

theorem roots_ne [CharZero R] {α β γ : R} (hR : IsRoots 1 α β γ) :
    α ≠ β ∧ α ≠ γ ∧ β ≠ γ ∧ α ≠ 1 ∧ β ≠ 1 ∧ γ ≠ 1 ∧ α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 := by
  have h1 := hR.disc
  have h2 := hR.eval 1
  have h3 := hR.e3
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rintro rfl <;>
    first | (norm_num at h1; done) | (norm_num at h2; done) | norm_num at h3

/-- The point `[δ' : δ : X : Y : 112]`, with `X`, `Y` the polynomials `coordX`, `coordY` in `α`, `β`. -/
def restPoint (α β δ δ' : R) : Fin 5 → R := ![δ', δ, coordX α β, coordY α β, 112]

/-- The coefficients of the osculating plane at `[1 : 1 : α : β : γ]`. -/
def oscForm (α β γ : R) : Fin 5 → R := ![0, 0, (α - 1) ^ 2, (β - 1) ^ 2, (γ - 1) ^ 2]

/-- The coefficients of the plane `γ z₃ = β z₄`. -/
def triForm (β γ : R) : Fin 5 → R := ![0, 0, 0, γ, -β]

section roots

variable {α β γ : R} (hR : IsRoots 1 α β γ)

include hR

theorem IsRoots.relations : γ = -2 - α - β ∧ α ^ 3 + 2 * α ^ 2 + 3 * α + 4 = 0 ∧
    β ^ 2 + (α + 2) * β + (α ^ 2 + 2 * α + 3) = 0 := by
  obtain ⟨e1, e2, e3⟩ := hR
  have hg : γ = -2 - α - β := by linear_combination e1
  subst hg
  exact ⟨rfl, by linear_combination -α * e2 + e3, by linear_combination -e2⟩

theorem onBring_restPoint {δ δ' : R} (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) :
    OnBring (restPoint α β δ δ') ∧ ∑ i, oscForm α β γ i * restPoint α β δ δ' i = 0 := by
  obtain ⟨rfl, ha, hb⟩ := hR.relations
  obtain ⟨h1, h2, h3, h4⟩ := onCurve_P345 ha hb hd hdd
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩ <;>
    simp only [Fin.sum_univ_five, restPoint, oscForm, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4]
  · exact h1
  · exact h2
  · exact h3
  · linear_combination h4

variable [CharZero R]

/-- The two further points of the osculating plane are different. -/
theorem root_ne_root {δ δ' : R} (hd : δ + δ' = sumδ α β) (hdd : δ * δ' = prodδ α β) : δ ≠ δ' := by
  rintro rfl
  obtain ⟨-, ha, hb⟩ := hR.relations
  have h1 : (752640 : R) = 0 := by
    unfold sumδ at hd
    unfold prodδ at hdd
    linear_combination -(-7 * α * β + 8 * α + 8 * β + 13) *
        ((δ + δ + 8 * ((11 * α + 12) * β + 4 * (3 * α + 2))) * hd - 4 * hdd) -
      (54208 * α ^ 4 + 108416 * α ^ 3 + 404760 * α ^ 2 + 501472 * α +
        β * (-54208 * α ^ 3 - 56320 * α ^ 2 + 70656 * α + 73728) - 500480) * hb -
      (-54208 * α ^ 3 - 108416 * α ^ 2 + α * (-52096 * β - 404760) - 242136 * β - 210912) * ha
  norm_num at h1

/-- The osculating plane does not vanish at `[α : 1 : 1 : β : γ]`. -/
theorem oscForm_ne [IsDomain R] : ∑ i, oscForm α β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (0 : Fin 5) 2) i ≠ 0 := by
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
theorem triForm_ne [IsDomain R] : ∑ i, triForm β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (3 : Fin 5) 4) i ≠ 0 := by
  obtain ⟨-, -, hβγ, -⟩ := roots_ne hR
  have s3 : Equiv.swap (3 : Fin 5) 4 3 = 4 := by decide
  have s4 : Equiv.swap (3 : Fin 5) 4 4 = 3 := by decide
  have h1 : ∑ i, triForm β γ i * (doublePoint 1 α β γ ∘ Equiv.swap (3 : Fin 5) 4) i = -((β - γ) * (β + γ)) := by
    simp only [Fin.sum_univ_five, Function.comp_apply, s3, s4, triForm, doublePoint, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4]
    ring
  rw [h1]
  refine neg_ne_zero.2 (mul_ne_zero (sub_ne_zero.2 hβγ) fun h0 => ?_)
  obtain ⟨hg, ha, -⟩ := hR.relations
  have h2 : (2 : R) = 0 := by linear_combination -ha + (α ^ 2 + 3) * (hg - h0)
  norm_num at h2

end roots

end BringWeierstrassPoints
