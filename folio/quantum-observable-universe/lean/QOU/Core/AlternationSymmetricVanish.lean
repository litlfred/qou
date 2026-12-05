/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.Alternating.Uncurry.Fin
import Mathlib.LinearAlgebra.Alternating.Curry
import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.LinearAlgebra.BilinearMap

set_option autoImplicit false

/-!
# The alternated symmetric second-order term vanishes (alternating maps over a comm ring)

Let `R` be a commutative ring and `E`, `E'`, `F` be `R`-modules. Take an alternating
`n`-linear map `ω₀ : E' [⋀^Fin n]→ₗ[R] F`, a linear map `L : E →ₗ[R] E'` and a symmetric
bilinear map `B : E →ₗ[R] E →ₗ[R] E'` (`B a b = B b a`). For `v : Fin (n + 1) → E`,

  `Σ_i (-1)^i Σ_j ω₀(L v₀, …, B(v_i, v_j), …)` (with `v_i` removed, `B(v_i, v_j)` in slot `j`)

is zero (`sum_symm_vanish`). This is the combinatorial reason the second-derivative term in
`d(φ^* ω)` drops out: the double alternation of a symmetric bilinear map is zero
(Mathlib's `AlternatingMap.alternatizeUncurryFin_alternatizeUncurryFinLM_comp_of_symmetric`).

Extracted from `QOU.Transcendental.MathlibExt.ManifoldForms.sum_symm_vanish`, which states the
same identity for continuous alternating and continuous linear maps over a normed field `𝕜`
(where `B` is the second derivative). The bridge is the forgetful map to the underlying
algebraic maps (`ContinuousAlternatingMap.toAlternatingMap`, `ContinuousLinearMap.toLinearMap`),
which leaves every evaluation in the statement unchanged; it is applied in `ManifoldForms`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.AlternationSymmetricVanish

variable {R E E' F : Type*} [CommRing R] [AddCommGroup E] [Module R E] [AddCommGroup E']
  [Module R E'] [AddCommGroup F] [Module R F]

/-- If `B` is symmetric, then the alternated "second-derivative" term
`∑ᵢ (-1)ⁱ ∑ⱼ ω₀ (L v₀, …, B (vᵢ) (vⱼ), …)` (with `vᵢ` removed) vanishes. -/
theorem sum_symm_vanish {n : ℕ} (ω₀ : E' [⋀^Fin n]→ₗ[R] F) (L : E →ₗ[R] E')
    (B : E →ₗ[R] E →ₗ[R] E') (hB : ∀ a b, B a b = B b a) (v : Fin (n + 1) → E) :
    ∑ i : Fin (n + 1), (-1 : ℤ) ^ (i : ℕ) •
      ∑ j : Fin n, ω₀ (Function.update (fun k ↦ L (i.removeNth v k)) j
        (B (v i) (i.removeNth v j))) = 0 := by
  cases n with
  | zero => simp
  | succ m =>
    let f : E →ₗ[R] E →ₗ[R] E [⋀^Fin m]→ₗ[R] F :=
      LinearMap.mk₂ R (fun a b ↦ (ω₀.curryLeft (B a b)).compLinearMap L)
        (fun a a' b ↦ by ext; simp) (fun c a b ↦ by ext; simp)
        (fun a b b' ↦ by ext; simp) (fun c a b ↦ by ext; simp)
    have hfs : ∀ a b, f a b = f b a := by intro a b; simp [f, hB a b]
    have h0 := AlternatingMap.alternatizeUncurryFin_alternatizeUncurryFinLM_comp_of_symmetric hfs
    have h1 := congrArg (fun g ↦ g v) h0
    simp only [AlternatingMap.zero_apply] at h1
    rw [← h1, AlternatingMap.alternatizeUncurryFin_apply]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    congr 1
    simp only [LinearMap.comp_apply, AlternatingMap.alternatizeUncurryFinLM_apply,
      AlternatingMap.alternatizeUncurryFin_apply]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [← Fin.insertNth_removeNth, AlternatingMap.map_insertNth]
    simp [f, Fin.removeNth]
    rfl

end QOU.Core.AlternationSymmetricVanish
