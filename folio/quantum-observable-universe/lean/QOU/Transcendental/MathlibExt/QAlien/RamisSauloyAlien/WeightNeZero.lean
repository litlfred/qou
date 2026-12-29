import QOU.Transcendental.MathlibExt.QAlien.StokesLog
import QOU.Transcendental.MathlibExt.QAlien.TensorExists
import QOU.Transcendental.MathlibExt.QAlien.Residue


/-!
# The `q`-alien derivations of Ramis and Sauloy: `weight_ne_zero`

A step of `RamisSauloyAlien`.

Archimedean step: T1 weight_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Slopes Filter Topology MathlibExt.QDiffSummation

namespace QModule

/-- All weights of `A` are in the subgroup `Γ`. -/
def HasWeightsIn (Γ : Subgroup (ℂˣ × Multiplicative ℤ)) (A : QModule) : Prop :=
  ∀ (l : ℂˣ) (μ : ℤ), IsWeight A.σ A.G l μ → (l, Multiplicative.ofAdd μ) ∈ Γ

/-- The direction `c` is generic for `Γ`: no weight `(l, μ)` in `Γ` with `μ ≠ 0` has
`c^μ l ∈ q^ℤ`. -/
def IsGeneric (q c : ℂ) (Γ : Subgroup (ℂˣ × Multiplicative ℤ)) : Prop :=
  ∀ (l : ℂˣ) (μ : ℤ), (l, Multiplicative.ofAdd μ) ∈ Γ → μ ≠ 0 → ∀ n : ℤ, c ^ μ * l ≠ q ^ n

/-- The value at `a` of the graded part of a morphism: the fibre functor `ω̂_a` on morphisms. -/
noncomputable def fibre {A B : QModule} (a : ℂ) (f : ℂ → A.E →L[ℂ] B.E) : A.E →L[ℂ] B.E :=
  deg A.σ B.σ 0 (f a)

/-- An element of the Stokes Lie algebra `𝔰𝔱`, on the modules with weights in `Γ`: a family of
endomorphisms of the fibre functor `ω̂_a` which is functorial, satisfies the Leibniz rule for tensor
products, and vanishes on the pure modules. -/
structure IsStokesLie (q a : ℂ) (Γ : Subgroup (ℂˣ × Multiplicative ℤ))
    (Δ : ∀ A : QModule, A.E →L[ℂ] A.E) : Prop where
  functorial : ∀ A B, A.HasWeightsIn Γ → B.HasWeightsIn Γ → ∀ f, IsMorphism q A B f →
    (Δ B).comp (fibre a f) = (fibre a f).comp (Δ A)
  leibniz : ∀ A B C, A.HasWeightsIn Γ → B.HasWeightsIn Γ → C.HasWeightsIn Γ →
    ∀ b, IsTensor A B C b → ∀ x y, Δ C (b x y) = b (Δ A x) y + b x (Δ B y)
  pure : ∀ A, A.HasWeightsIn Γ → (∀ z, A.U z = 0) → Δ A = 0

/-- `LS_{d,a}(A) = log (S_{c₀}(a)⁻¹ S_d(a))`, for a choice `S A d` of the summations. -/
noncomputable def LS (S : ∀ A : QModule, ℂ → ℂ → A.E →L[ℂ] A.E) (c₀ a : ℂ) (A : QModule) (d : ℂ) :
    A.E →L[ℂ] A.E := A.logOp (stokes (S A c₀ a) (S A d a))

theorem weight_ne_zero {A : QModule} {l : ℂ} {μ : ℤ} (h : IsWeight A.σ A.G l μ) : l ≠ 0 := by
  obtain ⟨x, hx, -, hGx⟩ := h
  rintro rfl
  refine hx ?_
  have h1 : (A.G⁻¹ : (A.E →L[ℂ] A.E)ˣ).1 (A.G.1 x) = x := DFunLike.congr_fun A.G.inv_mul x
  rw [← h1, hGx, zero_smul, map_zero]

end QModule

end MathlibExt.QAlien
