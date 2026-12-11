import QOU.Transcendental.MassTheory.KnotComplementVolume.PlaceAtApplyOne
import QOU.Core.RileyPoincareWords

/-!
# The groups of `N` and `M_V = m203` inside `SL(2, ℂ)`

The cover data of `QOU.Core.RileyFigureEightCover` (in `QOU.Core.RileyPoincareWords`) (exact, over `ℤ[ω]`) placed in `SL(2, ℂ)`
along `ι : ℤ[ω] → ℂ`, `ω ↦ e^{2πi/3}`:

* `Γ₀ℂ`: the congruence subgroup `Γ₁ ∩ B(1 − ω)` of Riley's group, `π₁` of the irregular
  `4`-fold cover `N = L10n46` of `S³ ∖ 4₁`;
* `Γ₀'ℂ`: its sign twist `±Γ₀ ∩ Γ₁(1 − ω)`;
* `ΓVℂ`: `Γ₀'ℂ` extended by `-τ`, `τ = [[−2−2ω, −2−ω], [−1+ω, 2ω]]`; this is the `SL(2, ℂ)` lift
  of `π₁(M_V)`, `M_V = m203` (identification by SnapPy and the census; not used in any proof).

**Theorem (`mappingTorusLetter_groups`).** `ι` is injective, and Riley's group `rileyGroup₄₁`
is the image of `Γ₁`.

Archimedean step: T2 mappingTorusLetter_groups

-- Ref: [riley1975] (the figure-eight knot group as a subgroup of `PSL(2, ℤ[ω])`)
-/

namespace QOU.Archimedean.KnotComplementVolume

open QOU.Core.RileyFigureEightCover QOU.Core.QuaternionPoincare

/-- `ℤ[ω] → ℂ`, `a + b ω ↦ a + b · omega`. -/
noncomputable def ιC : Eis →+* ℂ where
  toFun z := (z.re : ℂ) + z.im * omega
  map_one' := by show ((1 : ℤ) : ℂ) + ((0 : ℤ) : ℂ) * omega = 1; simp
  map_mul' x y := by
    rcases x with ⟨a, b⟩; rcases y with ⟨c, d⟩
    simp only [QuadraticAlgebra.mk_mul_mk]
    push_cast
    linear_combination (-((b : ℂ) * d)) * omega_sq_add
  map_zero' := by show ((0 : ℤ) : ℂ) + ((0 : ℤ) : ℂ) * omega = 0; simp
  map_add' x y := by simp; ring

/-- `π₁(N)`, Riley's lift. -/
noncomputable def Γ₀ℂ : Subgroup SL2C := Γ₀.map (φK ιC)

/-- `π₁(N)`, the lift inside `π₁(M_V)`. -/
noncomputable def Γ₀'ℂ : Subgroup SL2C := Γ₀'.map (φK ιC)

/-- **`π₁(M_V)`, `M_V = m203`, in `SL(2, ℂ)`.** -/
noncomputable def ΓVℂ : Subgroup SL2C := ΓV.map (φK ιC)

/-- **`ι` is injective, and `rileyGroup₄₁ = φ(Γ₁)`.** -/
theorem mappingTorusLetter_groups :
    Function.Injective ιC ∧ rileyGroup₄₁ = Γ₁.map (φK ιC) := by
  refine ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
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
  · have h := φK_holE ιC omega_sq_add (by simp [ιC, ωE])
    unfold rileyGroup₄₁ rileyHolonomy₄₁ Γ₁
    rw [← h, MonoidHom.range_comp]

end QOU.Archimedean.KnotComplementVolume
