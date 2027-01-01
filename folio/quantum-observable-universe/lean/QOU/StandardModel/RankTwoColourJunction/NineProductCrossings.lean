import QOU.StandardModel.RankTwoColourJunction.RankOneSplit

/-!
# The nine braided product crossings

Bean `qou-ijqk`. The block `sm-colour-stabilizer-action` records, from an exact Gröbner
computation over `ℚ(p, q)`, that the braided crossings in the four-dimensional commutant
`span{1, g} ⊗ span{1, g'}` are exactly `λ X ⊗ Y` with `X ∈ {1, g, g⁻¹}`, `Y ∈ {1, g', g'⁻¹}`.
This module proves it over any integral domain.

Write a crossing as `S = a + b g + c g' + d g g'` (`TwoHecke.S`), where `g` is the flavour
crossing with `g² = τ g + 1`, `τ = q - q⁻¹`, so `g⁻¹ = g - τ`, and `g'` the colour crossing with
`g'⁻¹ = g' - π`, `π = p - p⁻¹`. The coefficient `b` is that of `g` (flavour), `c` that of `g'`
(colour).

* `TwoHecke.NineForms`: `(a, b, c, d) = λ · (coefficients of X Y)`, `λ ≠ 0`, for one of the nine
  pairs `X ∈ {1, g, g - τ}`, `Y ∈ {1, g', g' - π}`.
* `TwoHecke.nine_crossings`: under the hypotheses of `TwoHecke.product_form` (domain,
  `q q⁻¹ = 1`, `τ ≠ 0`, `π ≠ 0`, faithfulness as linear independence of the thirty words), a
  braided crossing is `0` or one of the nine. No further hypothesis is needed. The proof uses
  `a d = b c` (`product_form`) and four coefficients of the braid defect (`e₁₀`, `e₀₁`, `e₁₅`,
  `e₃₁`).
* `TwoHecke.braid_of_nineForms`: the converse, with no hypothesis at all.
* `TwoHecke.braid_iff_nineForms`: the two together.
* `gauge_crossing_nine`: the gauge model. Under the ten hypotheses of `gauge_crossing_split`, a
  braided crossing commuting with the flavour and colour gauge operators is `0` or
  `λ • otens X Y`, `λ ≠ 0`, `X ∈ {1, G, G + (q - q⁻¹)}`, `Y ∈ {1, H, H + (p - p⁻¹)}`. The model's
  flavour crossing has parameter `q⁻¹ - q` (`RankTwoProductFormModel.model`), so `G + (q - q⁻¹)`
  is the inverse crossing.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.RankTwoColourJunction

open QOU.StandardModel.RankTwoColourJunction.ProductForm

section Abstract

variable {R C : Type*} [CommRing R] [Ring C] [Algebra R C]

/-- The nine coefficient patterns: `(a, b, c, d) = λ · (coefficients of X Y)` with `λ ≠ 0`,
`X ∈ {1, g, g - τ}` and `Y ∈ {1, g', g' - π}`, in the order `(1,1), (g,1), (g⁻¹,1), (1,g'),
(1,g'⁻¹), (g,g'), (g,g'⁻¹), (g⁻¹,g'), (g⁻¹,g'⁻¹)`. -/
def ProductForm.TwoHecke.NineForms (X : TwoHecke R C) (a b c d : R) : Prop :=
  ∃ l : R, l ≠ 0 ∧
    ((a = l ∧ b = 0 ∧ c = 0 ∧ d = 0) ∨
     (a = 0 ∧ b = l ∧ c = 0 ∧ d = 0) ∨
     (a = -(l * (X.q - X.qi)) ∧ b = l ∧ c = 0 ∧ d = 0) ∨
     (a = 0 ∧ b = 0 ∧ c = l ∧ d = 0) ∨
     (a = -(l * (X.p - X.pi)) ∧ b = 0 ∧ c = l ∧ d = 0) ∨
     (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = l) ∨
     (a = 0 ∧ b = -(l * (X.p - X.pi)) ∧ c = 0 ∧ d = l) ∨
     (a = 0 ∧ b = 0 ∧ c = -(l * (X.q - X.qi)) ∧ d = l) ∨
     (a = l * (X.q - X.qi) * (X.p - X.pi) ∧ b = -(l * (X.p - X.pi)) ∧
        c = -(l * (X.q - X.qi)) ∧ d = l))

/-- **The braided crossings are the nine products.** Under the hypotheses of
`TwoHecke.product_form`, a crossing `S = a + b g + c g' + d g g'` that braids with its translate
is `0` or `λ X Y`, `λ ≠ 0`, `X ∈ {1, g, g - τ}`, `Y ∈ {1, g', g' - π}`. -/
theorem ProductForm.TwoHecke.nine_crossings [IsDomain R]
    (X : TwoHecke R C) (hq : X.q * X.qi = 1) (hτ : X.q - X.qi ≠ 0) (hπ : X.p - X.pi ≠ 0)
    (hind : LinearIndependent R (fun ij : Fin 5 × Fin 6 => X.wA ij.1 * X.wB ij.2))
    {a b c d : R}
    (hbr : X.S a b c d * X.T a b c d * X.S a b c d = X.T a b c d * X.S a b c d * X.T a b c d) :
    (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0) ∨ X.NineForms a b c d := by
  have had : a * d = b * c := X.product_form hq hτ hπ hind hbr
  have h0 : ∀ i j, X.cf a b c d i j = 0 := by
    have hs : ∑ ij : Fin 5 × Fin 6, X.cf a b c d ij.1 ij.2 • (X.wA ij.1 * X.wB ij.2) = 0 := by
      rw [Fintype.sum_prod_type, ← X.braid_defect, hbr, sub_self]
    intro i j
    exact Fintype.linearIndependent_iff.mp hind (fun ij => X.cf a b c d ij.1 ij.2) hs (i, j)
  have e10 := h0 1 0
  have e01 := h0 0 1
  have e15 := h0 1 5
  have e31 := h0 3 1
  simp only [TwoHecke.cf] at e10 e01 e15 e31
  have hq0 : X.q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have hqi0 : X.qi ≠ 0 := right_ne_zero_of_mul_eq_one hq
  by_cases hd : d = 0
  · subst hd
    have hbc : b * c = 0 := by rw [← had, mul_zero]
    by_cases hb : b = 0
    · subst hb
      have : a * c * (a + c * (X.p - X.pi)) = 0 := by linear_combination e01
      rcases mul_eq_zero.1 this with h | h
      · rcases mul_eq_zero.1 h with ha | hc
        · subst ha
          by_cases hc : c = 0
          · exact Or.inl ⟨rfl, rfl, hc, rfl⟩
          · exact Or.inr ⟨c, hc, Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨rfl, rfl, rfl, rfl⟩⟩
        · subst hc
          by_cases ha : a = 0
          · exact Or.inl ⟨ha, rfl, rfl, rfl⟩
          · exact Or.inr ⟨a, ha, Or.inl ⟨rfl, rfl, rfl, rfl⟩⟩
      · by_cases hc : c = 0
        · subst hc
          exact Or.inl ⟨by linear_combination h, rfl, rfl, rfl⟩
        · exact Or.inr ⟨c, hc, Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl
            ⟨by linear_combination h, rfl, rfl, rfl⟩⟩
    · have hc : c = 0 := (mul_eq_zero.1 hbc).resolve_left hb
      subst hc
      have : a * b * (a + b * (X.q - X.qi)) = 0 := by linear_combination e10
      rcases mul_eq_zero.1 this with h | h
      · have ha : a = 0 := (mul_eq_zero.1 h).resolve_right hb
        exact Or.inr ⟨b, hb, Or.inr <| Or.inl ⟨ha, rfl, rfl, rfl⟩⟩
      · exact Or.inr ⟨b, hb, Or.inr <| Or.inr <| Or.inl
          ⟨by linear_combination h, rfl, rfl, rfl⟩⟩
  · right
    refine ⟨d, hd, ?_⟩
    have hc2 : c * (c + d * (X.q - X.qi)) = 0 :=
      (mul_eq_zero.1 (by linear_combination e15 :
        d * (c * (c + d * (X.q - X.qi))) = 0)).resolve_left hd
    by_cases hb : b = 0
    · subst hb
      have ha : a = 0 := (mul_eq_zero.1 (by rw [had, zero_mul] : a * d = 0)).resolve_right hd
      rcases mul_eq_zero.1 hc2 with hc | hc
      · exact Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl ⟨ha, rfl, hc, rfl⟩
      · exact Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl
          ⟨ha, rfl, by linear_combination hc, rfl⟩
    · have h31 : (c + d * X.q) * (b + d * (X.p - X.pi)) = 0 :=
        (mul_eq_zero.1 (by linear_combination e31 :
          b * ((c + d * X.q) * (b + d * (X.p - X.pi))) = 0)).resolve_left hb
      rcases mul_eq_zero.1 hc2 with hc | hc
      · subst hc
        have hB : b + d * (X.p - X.pi) = 0 :=
          (mul_eq_zero.1 h31).resolve_left (by rw [zero_add]; exact mul_ne_zero hd hq0)
        have ha : a = 0 := (mul_eq_zero.1 (by rw [had, mul_zero] : a * d = 0)).resolve_right hd
        exact Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inl
          ⟨ha, by linear_combination hB, rfl, rfl⟩
      · have hB : b + d * (X.p - X.pi) = 0 := by
          have : (d * X.qi) * (b + d * (X.p - X.pi)) = 0 := by
            linear_combination h31 - (b + d * (X.p - X.pi)) * hc
          exact (mul_eq_zero.1 this).resolve_left (mul_ne_zero hd hqi0)
        have ha : a = d * (X.q - X.qi) * (X.p - X.pi) := by
          have : d * (a - d * (X.q - X.qi) * (X.p - X.pi)) = 0 := by
            linear_combination had + c * hB - d * (X.p - X.pi) * hc
          exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_left hd)
        exact Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr <| Or.inr
          ⟨ha, by linear_combination hB, by linear_combination hc, rfl⟩

/-- **Converse.** Each of the nine products braids. No hypothesis on `q`, `p` or `R`: only the
Hecke, braid, Temperley–Lieb and commutation relations of `TwoHecke` are used. -/
theorem ProductForm.TwoHecke.braid_of_nineForms (X : TwoHecke R C) {a b c d : R}
    (h : X.NineForms a b c d) :
    X.S a b c d * X.T a b c d * X.S a b c d = X.T a b c d * X.S a b c d * X.T a b c d := by
  rw [← sub_eq_zero, X.braid_defect]
  obtain ⟨l, -, h⟩ := h
  have hz : ∀ i j, X.cf a b c d i j = 0 := by
    rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;>
    · intro i j
      fin_cases i <;> fin_cases j <;> simp only [TwoHecke.cf, Fin.isValue, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] <;> ring
  simp [hz]

/-- **Nine product crossings, iff form.** Under the hypotheses of `TwoHecke.product_form`, a
crossing `S = a + b g + c g' + d g g'` braids with its translate if and only if it is `0` or one
of the nine products `λ X Y`, `X ∈ {1, g, g - τ}`, `Y ∈ {1, g', g' - π}`, `λ ≠ 0`. -/
theorem ProductForm.TwoHecke.braid_iff_nineForms [IsDomain R]
    (X : TwoHecke R C) (hq : X.q * X.qi = 1) (hτ : X.q - X.qi ≠ 0) (hπ : X.p - X.pi ≠ 0)
    (hind : LinearIndependent R (fun ij : Fin 5 × Fin 6 => X.wA ij.1 * X.wB ij.2))
    (a b c d : R) :
    X.S a b c d * X.T a b c d * X.S a b c d = X.T a b c d * X.S a b c d * X.T a b c d ↔
      (a = 0 ∧ b = 0 ∧ c = 0 ∧ d = 0) ∨ X.NineForms a b c d := by
  refine ⟨X.nine_crossings hq hτ hπ hind, ?_⟩
  rintro (⟨rfl, rfl, rfl, rfl⟩ | h)
  · simp [TwoHecke.S, TwoHecke.T]
  · exact X.braid_of_nineForms h

end Abstract

section Gauge

open TensorProduct QOU.StandardModel.GaugeCommutantOperatorTensor QOU.StandardModel.GaugeCommutantTensor
  QOU.StandardModel.RankTwoProductFormGlue QOU.StandardModel.RankTwoProductFormModel
open QOU.StandardModel.GaugeCommutantHighestWeight (VV WW mG mH mK mE mL mE₁ mE₂)

/-- `λ (x₁ + x₂ G) ⊗ (y₁ + y₂ H)` expanded in the four basis tensors. -/
theorem smul_otens_expand {R : Type*} [CommRing R] {α β : Type*} [Fintype α] [Fintype β]
    [DecidableEq α] [DecidableEq β]
    (G : Module.End R (α → R)) (H : Module.End R (β → R)) (l x₁ x₂ y₁ y₂ : R) :
    l • otens (x₁ • 1 + x₂ • G) (y₁ • 1 + y₂ • H) =
      (l * x₁ * y₁) • otens 1 1 + (l * x₁ * y₂) • otens 1 H + (l * x₂ * y₁) • otens G 1 +
        (l * x₂ * y₂) • otens G H := by
  rw [otens_expand]
  simp only [smul_add, smul_smul, mul_assoc]

/-- **Nine product crossings in the gauge model.** Under the hypotheses of
`gauge_crossing_split`, a braided gauge crossing `S` is `0` or `λ • (X ⊗ Y)` with `λ ≠ 0`,
`X ∈ {1, G, G + (q - q⁻¹)}`, `Y ∈ {1, H, H + (p - p⁻¹)}`, where `G = mG q qi`, `H = mH p pi`.
In the model the flavour crossing has Hecke parameter `qi - q` (`RankTwoProductFormModel.model`),
so `G + (q - q⁻¹)` is the inverse crossing; likewise for colour. Over any integral domain. -/
theorem gauge_crossing_nine {R : Type*} [CommRing R] [IsDomain R] {q qi p pi : R}
    (hq : q * qi = 1) (hq1 : q - 1 ≠ 0) (hq2 : q + 1 ≠ 0) (hq3 : q ^ 2 + 1 ≠ 0)
    (hp : p * pi = 1) (hp1 : p - 1 ≠ 0) (hp2 : p + 1 ≠ 0) (hp3 : p ^ 2 + 1 ≠ 0)
    (hτ : q - qi ≠ 0) (hπ : p - pi ≠ 0)
    (S : Module.End R (VV × WW → R))
    (hSf : ∀ X ∈ ({mK q, mE q qi} : Set (Module.End R (VV → R))),
      S * otens X 1 = otens X 1 * S)
    (hSc : ∀ Y ∈ ({mL p 0, mL p 1, mE₁ p pi, mE₂ p pi} : Set (Module.End R (WW → R))),
      S * otens 1 Y = otens 1 Y * S)
    (hbr : E12 S * E23 S * E12 S = E23 S * E12 S * E23 S) :
    S = 0 ∨ ∃ l : R, l ≠ 0 ∧
      ∃ X ∈ ({1, mG q qi, mG q qi + (q - qi) • 1} : Set (Module.End R (VV → R))),
      ∃ Y ∈ ({1, mH p pi, mH p pi + (p - pi) • 1} : Set (Module.End R (WW → R))),
        S = l • otens X Y := by
  obtain ⟨c₁, c₂, c₃, c₄, hS⟩ :=
    flavour_colour_commutant hq hq1 hq2 hq3 hp hp1 hp2 hp3 S hSf hSc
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
  have key := ProductForm.TwoHecke.nine_crossings
    (RankTwoProductFormModel.model hq hp) (by simp [model, mul_comm, hq])
    (fun h => hτ (by simp [model] at h; linear_combination -h))
    (fun h => hπ (by simp [model] at h; linear_combination -h))
    (model_indep hq hp) hbr
  simp only [ProductForm.TwoHecke.NineForms, model] at key
  set SX : Set (Module.End R (VV → R)) := {1, mG q qi, mG q qi + (q - qi) • 1}
  set SY : Set (Module.End R (WW → R)) := {1, mH p pi, mH p pi + (p - pi) • 1}
  have mX1 : (1 : R) • 1 + (0 : R) • mG q qi ∈ SX := Or.inl (by simp)
  have mXG : (0 : R) • 1 + (1 : R) • mG q qi ∈ SX := Or.inr (Or.inl (by simp))
  have mXGi : (q - qi) • 1 + (1 : R) • mG q qi ∈ SX :=
    Or.inr (Or.inr (Set.mem_singleton_iff.2 (by rw [one_smul, add_comm])))
  have mY1 : (1 : R) • 1 + (0 : R) • mH p pi ∈ SY := Or.inl (by simp)
  have mYH : (0 : R) • 1 + (1 : R) • mH p pi ∈ SY := Or.inr (Or.inl (by simp))
  have mYHi : (p - pi) • 1 + (1 : R) • mH p pi ∈ SY :=
    Or.inr (Or.inr (Set.mem_singleton_iff.2 (by rw [one_smul, add_comm])))
  rcases key with ⟨rfl, rfl, rfl, rfl⟩ | ⟨l, hl, key⟩
  · left; rw [hS]; simp
  right
  refine ⟨l, hl, ?_⟩
  rcases key with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
      ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩
  · exact ⟨_, mX1, _, mY1, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXG, _, mY1, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXGi, _, mY1, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mX1, _, mYH, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mX1, _, mYHi, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXG, _, mYH, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXG, _, mYHi, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXGi, _, mYH, by rw [hS, smul_otens_expand]; module⟩
  · exact ⟨_, mXGi, _, mYHi, by rw [hS, smul_otens_expand]; module⟩

end Gauge

end QOU.StandardModel.RankTwoColourJunction
