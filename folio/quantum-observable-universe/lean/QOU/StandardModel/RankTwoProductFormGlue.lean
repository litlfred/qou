import QOU.StandardModel.RankTwoProductFormModel
import QOU.StandardModel.GaugeCommutantOperatorTensor
import Mathlib.Tactic.LinearCombination

/-!
# A gauge-commuting crossing that braids is a product of crossings

Bean `qou-ijqk`. This joins the two-strand gauge commutant
(`GaugeCommutantOperatorTensor.flavour_colour_commutant`) to the three-strand product form
(`RankTwoProductFormModel.product_form_model`).

* `E12 S`, `E23 S`: an endomorphism `S` of the two-strand space `(V ⊗ V) ⊗ (W ⊗ W)` placed on
  strands one-two, or two-three, of the three-strand space. Here `V` has rank two and `W` rank three.
* `E12_otens`, `E23_otens`: `T ⊗ U` placed on a pair of strands is the flavour operator `T` on that
  pair times the colour operator `U` on that pair.
* `e12_mG`, `e23_mG`, `e12_mH`, `e23_mH`: the two-strand Jimbo crossings `mG`, `mH`, placed on a
  pair, are the three-strand crossings `c12`, `c23` of the model.
* `gauge_crossing_product_form`: let `S` commute with the gauge generators (Cartan and raising
  operators of `gl₂` on flavour and `gl₃` on colour), and let `S` on strands one-two and `S` on
  strands two-three satisfy the braid relation. Then
  `S = c₁ (1 ⊗ 1) + c₂ (1 ⊗ h) + c₃ (g ⊗ 1) + c₄ (g ⊗ h)` with `c₁ c₄ = c₂ c₃`, so `S` is the tensor
  product of a flavour crossing and a colour crossing.

Hypotheses: `R` a commutative domain; `q`, `p` units with inverses `qi`, `pi`; `q`, `p` not `±1`;
`q² + 1`, `p² + 1` nonzero. No faithfulness or independence assumption remains.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.RankTwoProductFormGlue

open Finset QOU.StandardModel.GaugeCommutantTensor QOU.StandardModel.GaugeCommutantOperatorTensor
  QOU.StandardModel.RankTwoProductFormModel
open QOU.StandardModel.GaugeCommutantHighestWeight (VV WW mG mH mK mE mL mE₁ mE₂)

variable {R : Type*} [CommRing R]

/-- `T ⊗ U` evaluated: `T` acts on the first factor, `U` on the second. -/
theorem otens_apply {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (T : Module.End R (α → R)) (U : Module.End R (β → R)) (F : α × β → R) (a : α) (b : β) :
    otens T U F (a, b) = T (fun a' => U (fun b' => F (a', b')) b) a := by
  conv_rhs => rw [← kop_kerOf T]
  simp only [otens, kop, ktens, LinearMap.coe_mk, AddHom.coe_mk, Fintype.sum_prod_type]
  refine sum_congr rfl fun a' _ => ?_
  conv_rhs => rw [← kop_kerOf U]
  simp only [kop, LinearMap.coe_mk, AddHom.coe_mk, mul_sum]
  exact sum_congr rfl fun b' _ => by ring

/-- A two-strand operator of rank `d` placed on strands one-two. -/
def e12 {d : ℕ} (T : Module.End R (Fin d × Fin d → R)) : Module.End R (T3 d → R) where
  toFun u x := T (fun a => u (a.1, a.2, x.2.2)) (x.1, x.2.1)
  map_add' f g := by
    funext x; change T ((fun a => f (a.1, a.2, x.2.2)) + fun a => g (a.1, a.2, x.2.2)) _ = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext x; change T (c • fun a => f (a.1, a.2, x.2.2)) _ = _
    rw [map_smul]; rfl

/-- A two-strand operator of rank `d` placed on strands two-three. -/
def e23 {d : ℕ} (T : Module.End R (Fin d × Fin d → R)) : Module.End R (T3 d → R) where
  toFun u x := T (fun a => u (x.1, a.1, a.2)) (x.2.1, x.2.2)
  map_add' f g := by
    funext x; change T ((fun a => f (x.1, a.1, a.2)) + fun a => g (x.1, a.1, a.2)) _ = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext x; change T (c • fun a => f (x.1, a.1, a.2)) _ = _
    rw [map_smul]; rfl

/-- An operator on `(V ⊗ V) ⊗ (W ⊗ W)` placed on strands one-two of the three-strand space. -/
def E12 (S : Module.End R (VV × WW → R)) : Module.End R (T3 2 × T3 3 → R) where
  toFun f z := S (fun w => f ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2)))
    ((z.1.1, z.1.2.1), (z.2.1, z.2.2.1))
  map_add' f g := by
    funext z
    change S ((fun w => f ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2))) +
      fun w => g ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2))) _ = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext z
    change S (c • fun w => f ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2))) _ = _
    rw [map_smul]; rfl

/-- An operator on `(V ⊗ V) ⊗ (W ⊗ W)` placed on strands two-three of the three-strand space. -/
def E23 (S : Module.End R (VV × WW → R)) : Module.End R (T3 2 × T3 3 → R) where
  toFun f z := S (fun w => f ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2)))
    ((z.1.2.1, z.1.2.2), (z.2.2.1, z.2.2.2))
  map_add' f g := by
    funext z
    change S ((fun w => f ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2))) +
      fun w => g ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2))) _ = _
    rw [map_add]; rfl
  map_smul' c f := by
    funext z
    change S (c • fun w => f ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2))) _ = _
    rw [map_smul]; rfl

theorem E12_add (S S' : Module.End R (VV × WW → R)) : E12 (S + S') = E12 S + E12 S' := rfl
theorem E23_add (S S' : Module.End R (VV × WW → R)) : E23 (S + S') = E23 S + E23 S' := rfl
theorem E12_smul (c : R) (S : Module.End R (VV × WW → R)) : E12 (c • S) = c • E12 S := rfl
theorem E23_smul (c : R) (S : Module.End R (VV × WW → R)) : E23 (c • S) = c • E23 S := rfl

theorem E12_otens (T : Module.End R (VV → R)) (U : Module.End R (WW → R)) :
    E12 (otens T U) = Lf (e12 T) * Lc (e12 U) := by
  refine LinearMap.ext fun f => funext fun z => ?_
  change otens T U (fun w => f ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2)))
    ((z.1.1, z.1.2.1), (z.2.1, z.2.2.1)) = _
  rw [otens_apply]; rfl

theorem E23_otens (T : Module.End R (VV → R)) (U : Module.End R (WW → R)) :
    E23 (otens T U) = Lf (e23 T) * Lc (e23 U) := by
  refine LinearMap.ext fun f => funext fun z => ?_
  change otens T U (fun w => f ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2)))
    ((z.1.2.1, z.1.2.2), (z.2.2.1, z.2.2.2)) = _
  rw [otens_apply]; rfl

theorem e12_one {d : ℕ} : e12 (1 : Module.End R (Fin d × Fin d → R)) = 1 := rfl
theorem e23_one {d : ℕ} : e23 (1 : Module.End R (Fin d × Fin d → R)) = 1 := rfl

theorem e12_mG (q qi : R) : e12 (mG q qi) = c12 2 q qi := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  fin_cases a <;> fin_cases b <;> simp (config := { decide := true }) [e12, mG, c12, pairVal]

theorem e23_mG (q qi : R) : e23 (mG q qi) = c23 2 q qi := by
  refine LinearMap.ext fun f => funext fun x => ?_
  obtain ⟨a, b, c⟩ := x
  fin_cases b <;> fin_cases c <;> simp (config := { decide := true }) [e23, mG, c23, pairVal]

theorem e12_mH (p pi : R) : e12 (mH p pi) = c12 3 p pi := rfl

theorem e23_mH (p pi : R) : e23 (mH p pi) = c23 3 p pi := rfl

/-- **A braided gauge-commuting crossing is a product of a flavour and a colour crossing.**
`S` on `(V ⊗ V) ⊗ (W ⊗ W)` commutes with the `gl₂ × gl₃` gauge generators, and its copies on
strands one-two and two-three satisfy the braid relation. Then `S` is a combination of
`1 ⊗ 1`, `1 ⊗ h`, `g ⊗ 1`, `g ⊗ h` whose coefficients satisfy `c₁ c₄ = c₂ c₃`. -/
theorem gauge_crossing_product_form [IsDomain R] {q qi p pi : R}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (hτ : q - qi ≠ 0) (hπ : p - pi ≠ 0)
    (S : Module.End R (VV × WW → R))
    (hSf : ∀ X ∈ ({mK q,
      mE q qi} : Set (Module.End R (VV → R))),
      S * otens X 1 = otens X 1 * S)
    (hSc : ∀ Y ∈ ({mL p 0,
      mL p 1, mE₁ p pi,
      mE₂ p pi} : Set (Module.End R (WW → R))),
      S * otens 1 Y = otens 1 Y * S)
    (hbr : E12 S * E23 S * E12 S = E23 S * E12 S * E23 S) :
    ∃ c₁ c₂ c₃ c₄ : R, S = c₁ • otens 1 1 + c₂ • otens 1 (mH p pi) +
      c₃ • otens (mG q qi) 1 + c₄ • otens (mG q qi) (mH p pi) ∧ c₁ * c₄ = c₂ * c₃ := by
  obtain ⟨c₁, c₂, c₃, c₄, hS⟩ :=
    flavour_colour_commutant hq hq1 hq2 hq3 hp hp1 hp2 hp3 S hSf hSc
  refine ⟨c₁, c₂, c₃, c₄, hS, ?_⟩
  have h12 : E12 S = (RankTwoProductFormModel.model hq hp).S c₁ c₃ c₂ c₄ := by
    rw [hS]
    simp only [E12_add, E12_smul, E12_otens, e12_one, e12_mG, e12_mH, Lf_one, Lc_one, one_mul,
      mul_one, RankTwoColourJunction.ProductForm.TwoHecke.S, RankTwoProductFormModel.model]
    module
  have h23 : E23 S = (RankTwoProductFormModel.model hq hp).T c₁ c₃ c₂ c₄ := by
    rw [hS]
    simp only [E23_add, E23_smul, E23_otens, e23_one, e23_mG, e23_mH, Lf_one, Lc_one, one_mul,
      mul_one, RankTwoColourJunction.ProductForm.TwoHecke.T, RankTwoProductFormModel.model]
    module
  rw [h12, h23] at hbr
  have := product_form_model hq hp hτ hπ hbr
  linear_combination this

end QOU.StandardModel.RankTwoProductFormGlue
