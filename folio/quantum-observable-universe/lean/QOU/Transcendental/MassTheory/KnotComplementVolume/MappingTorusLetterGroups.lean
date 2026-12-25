import QOU.Transcendental.MassTheory.KnotComplementVolume.PlaceAtApplyOne
import QOU.Core.RileyFigureEightCoverEnd
import QOU.Core.MobiusDivisionRing

/-!
# The groups of `N` and `M_V = m203` inside `SL(2, ℂ)`

The cover data of `QOU.Core.RileyFigureEightCover` (exact over `ℤ[ω]`, basis-free: `SQ` is the
group of norm-one split quaternions) placed in `SL(2, ℂ)` along `ι : ℤ[ω] → ℂ`,
`ω ↦ e^{2πi/3}`. The map `φC : SQ → SL(2, ℂ)` is the basis-free transfer `φEnd ι` into
`(Module.End ℂ ℂ²)ˣ` of `RileyFigureEightCoverEnd`, read off in the standard basis (`slMk` of
its four entries); its determinant is the reduced norm.

* `Γ₀ℂ`: the congruence subgroup `Γ₁ ∩ B(1 − ω)` of Riley's group, `π₁` of the irregular
  `4`-fold cover `N = L10n46` of `S³ ∖ 4₁`;
* `Γ₀'ℂ`: its sign twist `±Γ₀ ∩ Γ₁(1 − ω)`;
* `ΓVℂ`: `Γ₀'ℂ` extended by `-τ`; this is the `SL(2, ℂ)` lift of `π₁(M_V)`, `M_V = m203`
  (identification by SnapPy and the census; not used in any proof).

**Theorem (`mappingTorusLetter_groups`).** `φC` is injective, and Riley's group
`rileyGroup₄₁` is the image of `Γ₁`.

Archimedean step: T2 mappingTorusLetter_groups

-- Ref: [riley1975] (the figure-eight knot group as a subgroup of `PSL(2, ℤ[ω])`)
-/

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.RileyPairAlgebra QOU.Core.QuaternionPoincare
open QOU.Core.RileyKnotGroups QOU.Core.MobiusDivisionRing QOU.Core.RileyParabolicRepresentation

/-- `ℤ[ω] → ℂ`, `a + b ω ↦ a + b · omega`. -/
noncomputable def ιC : Eis →+* ℂ where
  toFun z := (z.re : ℂ) + z.im * omega
  map_one' := by simp
  map_mul' x y := by
    simp only [EisensteinRing.mul_re, EisensteinRing.mul_im]
    push_cast
    linear_combination (-((x.im : ℂ) * y.im)) * omega_sq_add
  map_zero' := by simp
  map_add' x y := by simp; ring

/-- **`SQ → SL(2, ℂ)`**: the basis-free transfer `φEnd ιC`, read in the standard basis
(`slMk` of its entries; the determinant is the reduced norm, `entryEnd_det`). -/
noncomputable def φC : SQ →* SL2C where
  toFun u := slMk (entryEnd ιC u 0 0) (entryEnd ιC u 0 1) (entryEnd ιC u 1 0) (entryEnd ιC u 1 1)
    (entryEnd_det ιC u)
  map_one' := by
    have ext : ∀ g h : SL2C, g 0 0 = h 0 0 → g 0 1 = h 0 1 → g 1 0 = h 1 0 → g 1 1 = h 1 1 →
        g = h := fun g h e₀₀ e₀₁ e₁₀ e₁₁ =>
      Subtype.ext (funext fun i => funext fun j => by fin_cases i <;> fin_cases j <;> assumption)
    have s₀₀ : ∀ a b c d h, (slMk a b c d h : SL2C) 0 0 = a := fun a b c d h =>
      (slMk_entries a b c d h).1
    have s₀₁ : ∀ a b c d h, (slMk a b c d h : SL2C) 0 1 = b := fun a b c d h =>
      (slMk_entries a b c d h).2.1
    have s₁₀ : ∀ a b c d h, (slMk a b c d h : SL2C) 1 0 = c := fun a b c d h =>
      (slMk_entries a b c d h).2.2.1
    have s₁₁ : ∀ a b c d h, (slMk a b c d h : SL2C) 1 1 = d := fun a b c d h =>
      (slMk_entries a b c d h).2.2.2
    apply ext <;> simp only [s₀₀, s₀₁, s₁₀, s₁₁, entryEnd_one] <;> simp
  map_mul' x y := by
    have ext : ∀ g h : SL2C, g 0 0 = h 0 0 → g 0 1 = h 0 1 → g 1 0 = h 1 0 → g 1 1 = h 1 1 →
        g = h := fun g h e₀₀ e₀₁ e₁₀ e₁₁ =>
      Subtype.ext (funext fun i => funext fun j => by fin_cases i <;> fin_cases j <;> assumption)
    have s₀₀ : ∀ a b c d h, (slMk a b c d h : SL2C) 0 0 = a := fun a b c d h =>
      (slMk_entries a b c d h).1
    have s₀₁ : ∀ a b c d h, (slMk a b c d h : SL2C) 0 1 = b := fun a b c d h =>
      (slMk_entries a b c d h).2.1
    have s₁₀ : ∀ a b c d h, (slMk a b c d h : SL2C) 1 0 = c := fun a b c d h =>
      (slMk_entries a b c d h).2.2.1
    have s₁₁ : ∀ a b c d h, (slMk a b c d h : SL2C) 1 1 = d := fun a b c d h =>
      (slMk_entries a b c d h).2.2.2
    have m₀₀ : ∀ g h : SL2C, (g * h) 0 0 = g 0 0 * h 0 0 + g 0 1 * h 1 0 := fun g h =>
      (sl_mul_entries g h).1
    have m₀₁ : ∀ g h : SL2C, (g * h) 0 1 = g 0 0 * h 0 1 + g 0 1 * h 1 1 := fun g h =>
      (sl_mul_entries g h).2.1
    have m₁₀ : ∀ g h : SL2C, (g * h) 1 0 = g 1 0 * h 0 0 + g 1 1 * h 1 0 := fun g h =>
      (sl_mul_entries g h).2.2.1
    have m₁₁ : ∀ g h : SL2C, (g * h) 1 1 = g 1 0 * h 0 1 + g 1 1 * h 1 1 := fun g h =>
      (sl_mul_entries g h).2.2.2
    apply ext <;> simp only [m₀₀, m₀₁, m₁₀, m₁₁, s₀₀, s₀₁, s₁₀, s₁₁, entryEnd_mul]

/-- `π₁(N)`, Riley's lift. -/
noncomputable def Γ₀ℂ : Subgroup SL2C := Γ₀.map φC

/-- `π₁(N)`, the lift inside `π₁(M_V)`. -/
noncomputable def Γ₀'ℂ : Subgroup SL2C := Γ₀'.map φC

/-- **`π₁(M_V)`, `M_V = m203`, in `SL(2, ℂ)`.** -/
noncomputable def ΓVℂ : Subgroup SL2C := ΓV.map φC

/-- **`φC` is injective, sends `-1` to `-1`, and `rileyGroup₄₁ = φC(Γ₁)`.** -/
theorem mappingTorusLetter_groups :
    Function.Injective φC ∧ φC (-1) = -1 ∧ rileyGroup₄₁ = Γ₁.map φC := by
  have hι : Function.Injective ιC := by
    rw [injective_iff_map_eq_zero]
    rintro ⟨a, b⟩ h
    have h' : (a : ℂ) + (b : ℂ) * omega = 0 := h
    have h3 : Real.sqrt 3 / 2 ≠ 0 := by positivity
    have hi : (b : ℝ) * (Real.sqrt 3 / 2) = 0 := by
      have := congrArg Complex.im h'; simpa [omega] using this
    have hb : b = 0 := by
      rcases mul_eq_zero.1 hi with hi | hi
      · exact_mod_cast hi
      · exact absurd hi h3
    subst hb
    have ha : a = 0 := by
      have := congrArg Complex.re h'; simpa [omega] using this
    subst ha
    rfl
  have ent : ∀ u i j, φC u i j = entryEnd ιC u i j := fun u i j => by
    have s := slMk_entries (K := ℂ) _ _ _ _ (entryEnd_det ιC u)
    fin_cases i <;> fin_cases j
    exacts [s.1, s.2.1, s.2.2.1, s.2.2.2]
  have ext : ∀ g h : SL2C, (∀ i j, g i j = h i j) → g = h := fun g h e =>
    Subtype.ext (funext fun i => funext fun j => e i j)
  refine ⟨fun a b h => entryEnd_injective ιC hι fun i j => by rw [← ent, ← ent, h], ?_, ?_⟩
  · refine ext _ _ fun i j => ?_
    rw [ent, entryEnd_neg_one]
    fin_cases i <;> fin_cases j <;> simp
  · have hc : ιC cE = -omega := by simp [ιC, cE, ωE]
    obtain ⟨⟨x00, x01, x10, x11⟩, ⟨y00, y01, y10, y11⟩⟩ := entryEnd_holE ιC
    have hφ : φC.comp holE = rileyHolonomy₄₁ := by
      apply PresentedGroup.ext
      intro i
      fin_cases i
      · refine ext _ _ fun i j => ?_
        have r : rileyHolonomy₄₁ (PresentedGroup.of 0) = rX := by
          simp [rileyHolonomy₄₁, rileyHolonomy₄₁Of, rileyGens]
        rw [MonoidHom.comp_apply, show (⟨0, by decide⟩ : Fin 2) = 0 from rfl, r, ent]
        fin_cases i <;> fin_cases j <;> simp [x00, x01, x10, x11, rX, rileyX]
      · refine ext _ _ fun i j => ?_
        have r : rileyHolonomy₄₁ (PresentedGroup.of 1) = rY omega := by
          simp [rileyHolonomy₄₁, rileyHolonomy₄₁Of, rileyGens]
        rw [MonoidHom.comp_apply, show (⟨1, by decide⟩ : Fin 2) = 1 from rfl, r, ent]
        fin_cases i <;> fin_cases j <;> simp [y00, y01, y10, y11, rY, rileyY, hc]
    unfold rileyGroup₄₁ Γ₁
    rw [← hφ, MonoidHom.range_comp]

end QOU.Archimedean.KnotComplementVolume
