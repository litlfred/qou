import QOU.Core.Basic
import QOU.Core.CategoricalFoundations
import Mathlib.CategoryTheory.Monoidal.Category
import Mathlib.CategoryTheory.Functor.Basic


/-!
# QOU.categorical_archimedean_bridge — Categorical–geometric correspondence

Under the fibre functor τ, the categorical q-deformed exterior derivative
`π_V ∘ d` maps to the geometric expression `θ ∧ ℒ_ξ` on the contact
manifold.  This bridges the algebraic (monoidal) and Archimedean
(differential-geometric) formulations.

LaTeX label: `prop:categorical-archimedean-bridge`

## References

- [kock2004] https://doi.org/10.1017/CBO9780511615443
- [leitner2026] §1-quantum-observable-universe/categorical-archimedean-bridge
-/

open CategoryTheory MonoidalCategory

namespace QOU

universe u v

/-- **Categorical–geometric correspondence**.

    Given a quantum observable universe with contact projections
    `π_H, π_V = θ_A ∧ ι_ξ` and categorical q-exterior derivative `d_q`, the fibre
    functor `τ` intertwines the categorical vertical projection with
    the geometric contact operation:

    `τ(π_V ∘ d) = θ ∧ ℒ_ξ : Ωᵏ(M) → Ωᵏ⁺¹(M)`.

    This is encoded as a commutative square: applying the fibre functor
    to the categorical `π_V ≫ d` yields the same morphism as the
    geometric `θ ∧ ℒ_ξ` on the realised manifold. -/
-- Ref: [kock2004], [leitner2026] §1
structure CategoricalArchimedeanBridge (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [CategoryTheory.BraidedCategory C] where
  /-- The Frobenius–Hopf object `A` in `C`. -/
  frobHopf : FrobeniusHopfData C
  /-- The vertical contact projection `π_V = θ_A ∧ ι_ξ` of the Reeb derivation. -/
  proj_V : frobHopf.obj ⟶ frobHopf.obj
  /-- The classical differential `d`. -/
  d_classical : frobHopf.obj ⟶ frobHopf.obj
  /-- The geometric target category (e.g. smooth manifolds). -/
  D : Type u
  [catD : Category.{v} D]
  /-- The fibre functor `τ : C → D`. -/
  fibreFunctor : C ⥤ D
  /-- The geometric contact operator `θ ∧ ℒ_ξ` on `τ(A)`. -/
  contactOp : fibreFunctor.obj frobHopf.obj ⟶ fibreFunctor.obj frobHopf.obj
  /-- **Bridge identity**: `τ(π_V ≫ d) = θ ∧ ℒ_ξ`. -/
  bridge : fibreFunctor.map (proj_V ≫ d_classical) = contactOp

/-- The bridge identity: the fibre functor sends the categorical
    vertical-projected differential to the geometric contact operator. -/
theorem categorical_archimedean_bridge {C : Type u} [Category.{v} C]
    [MonoidalCategory C] [CategoryTheory.BraidedCategory C]
    (cab : CategoricalArchimedeanBridge C) :
    letI := cab.catD
    cab.fibreFunctor.map (cab.proj_V ≫ cab.d_classical) = cab.contactOp :=
  cab.bridge

/-! ## The square, derived from the compatibility hypotheses

The theorem below proves the content of `prop:categorical-archimedean-bridge`
from its hypotheses rather than assuming the square.  Forms on each side are
modules over a commutative ring `R` (`ΩA` categorical, `ΩM` geometric); on each
side there is a differential `d`, a contraction `ι` with the Reeb datum, and
wedging `e` with the contact form (`ϑ_A ∧ ·`, `ϑ ∧ ·`).  The categorical
vertical projection is the contact projection `π_V = e_A ∘ ι_A`.  The fibre
functor on forms is `τ : ΩA → ΩM`, and the realisation hypothesis is that it
intertwines `d`, `ι` and `e`.  On the geometric side `L` is the Lie derivative
along the Reeb field, which satisfies Cartan's formula `L = ι ∘ d + d ∘ ι`.
The `q`-exterior derivative `d_q = q⁻¹ d + (1 − q⁻¹) π_V ∘ d` is written with
its two coefficients `a = q⁻¹`, `b = 1 − q⁻¹` as ring elements, so no fraction
enters. -/

/-- **Categorical–geometric bridge, derived** (`prop:categorical-archimedean-bridge`).
    If `τ` intertwines `d`, `ι` and `e`, then
    (1) `τ ∘ π_V = (ϑ ∧ ι_ξ) ∘ τ`;
    (2) the square commutes: `τ (π_V (d α)) = ϑ ∧ ι_ξ d (τ α)`;
    (3) by Cartan, `ϑ ∧ ι_ξ d = ϑ ∧ (ℒ_ξ − d ι_ξ)` on `τ α`;
    (4) on a horizontal image (`ι_ξ (τ α) = 0`) the bottom arrow is `ϑ ∧ ℒ_ξ`,
        and `τ (a·dα + b·π_V dα) = a·d(τ α) + b·(ϑ ∧ ℒ_ξ (τ α))`. -/
-- Ref: [leitner2026] models-of-qous/categorical-archimedean-bridge
theorem categorical_archimedean_bridge_square {R ΩA ΩM : Type*} [CommRing R]
    [AddCommGroup ΩA] [Module R ΩA] [AddCommGroup ΩM] [Module R ΩM]
    (τ : ΩA →ₗ[R] ΩM)
    (dA ιA eA : ΩA →ₗ[R] ΩA) (dM ιM eM L : ΩM →ₗ[R] ΩM)
    (hd : ∀ x, τ (dA x) = dM (τ x)) (hι : ∀ x, τ (ιA x) = ιM (τ x))
    (he : ∀ x, τ (eA x) = eM (τ x))
    (hCartan : ∀ y, L y = ιM (dM y) + dM (ιM y)) :
    (∀ x, τ (eA (ιA x)) = eM (ιM (τ x))) ∧
    (∀ α, τ (eA (ιA (dA α))) = eM (ιM (dM (τ α)))) ∧
    (∀ α, eM (ιM (dM (τ α))) = eM (L (τ α) - dM (ιM (τ α)))) ∧
    (∀ α, ιM (τ α) = 0 →
      eM (ιM (dM (τ α))) = eM (L (τ α)) ∧
      ∀ a b : R, τ (a • dA α + b • eA (ιA (dA α)))
        = a • dM (τ α) + b • eM (L (τ α))) := by
  have h1 : ∀ x, τ (eA (ιA x)) = eM (ιM (τ x)) := fun x => by rw [he, hι]
  have h2 : ∀ α, τ (eA (ιA (dA α))) = eM (ιM (dM (τ α))) := fun α => by rw [h1, hd]
  have h3 : ∀ α, eM (ιM (dM (τ α))) = eM (L (τ α) - dM (ιM (τ α))) := fun α => by
    rw [hCartan, add_sub_cancel_right]
  refine ⟨h1, h2, h3, fun α hα => ?_⟩
  have h4 : eM (ιM (dM (τ α))) = eM (L (τ α)) := by rw [h3, hα, map_zero, sub_zero]
  refine ⟨h4, fun a b => ?_⟩
  rw [map_add, map_smul, map_smul, hd, h2, h4]

end QOU
