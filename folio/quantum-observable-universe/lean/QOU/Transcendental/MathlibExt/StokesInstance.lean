import QOU.Transcendental.MathlibExt.SurfaceStokes
import QOU.Transcendental.MathlibExt.SurfaceStokes.ExistsTransport
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportCongrRight
import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportTo
import QOU.Transcendental.MathlibExt.SurfaceStokes.MulIntRate
import QOU.Transcendental.MathlibExt.SurfaceStokes.MulIntReverse
import QOU.Transcendental.MathlibExt.SurfaceStokes.PullNeg
import QOU.Transcendental.MathlibExt.SurfaceStokes.AlongEq
import MathlibExt.NonAbelianStokes
import MathlibExt.UnitsExtend

/-!
# The class `NonAbelianStokes` holds for the units of a Banach algebra

Bean qou-6ers. Let `A` be a real Banach algebra and `E` a real normed space. The multiplicative line
integral of an `A`-valued 1-form `α` along a path is the limit of ordered products of `1 + ∫ α(γ')`
(`lineHol`, with `mulInt`); the error after `n` factors is at most `M² exp(2M) / n` (`mulInt_rate`).
The multiplicative surface integral of a 2-form `β` is the limit of the ordered products, over thin
strips of the square, of `1` plus the integral of `β` carried to the corner by the transport of `α`
(`surfHol`). For a `C¹` form and a `C²` surface,

`lineHol α (∂σ) = surfHol α (dα + ½[α ∧ α]) σ`,

and this value is a unit (`lineHol_cellBoundary`). So `NonAbelianStokes E A Aˣ` with the commutator
bracket has the instance `banachStokes`.

A path is parametrised on `[0, 4]` and may have corners at `1, 2, 3`, as `cellBoundary` does.

Archimedean step: T3 lineHol_cellBoundary

## References
- [yekutieli2015] the non-abelian Stokes theorem for multiplicative integrals
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms NonAbelianStokes

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "I" => Icc (0 : ℝ) 1

variable [CompleteSpace A]

/-- The multiplicative line integral over a path on `[0, 4]`, one unit interval after the other. -/
noncomputable def lineHol (α : OneForm E A) (γ : ℝ → E) : A :=
  mulInt (along α γ) * mulInt (along α fun t => γ (1 + t)) * mulInt (along α fun t => γ (2 + t))
    * mulInt (along α fun t => γ (3 + t))

/-- The multiplicative surface integral of `β` with respect to `α`. -/
noncomputable def surfHol (α : OneForm E A) (β : TwoForm E A) (σ : ℝ → ℝ → E) : A :=
  mulInt (rowCurv (fun s t => transportTo (fun s => pull α (Function.uncurry σ) (1, 0) s t) s)
    (transportTo (pull α (Function.uncurry σ) (0, 1) 0))
    fun s t => β (σ s t) ![fderiv ℝ (Function.uncurry σ) (s, t) (1, 0),
      fderiv ℝ (Function.uncurry σ) (s, t) (0, 1)])

variable {α : OneForm E A} {σ : ℝ → ℝ → E}

/-- **The non-abelian Stokes theorem for the multiplicative integrals.** -/
theorem lineHol_cellBoundary [NormOneClass A] (h : IsSmoothCell α σ) :
    lineHol α (cellBoundary σ) = surfHol α (curvature (commutatorBracket A) α) σ ∧
      IsUnit (lineHol α (cellBoundary σ)) := by
  obtain ⟨D, O, hD, hO, hS, hα, hσ, hm⟩ := h
  have zero : (0 : ℝ) ∈ I := ⟨le_rfl, zero_le_one⟩
  have one : (1 : ℝ) ∈ I := ⟨zero_le_one, le_rfl⟩
  set S := Function.uncurry σ
  have hrow : ∀ u : ℝ × ℝ, ∀ t ∈ I, ContinuousOn (fun s => pull α S u s t) I := fun u t ht =>
    (continuousOn_pull hO hS hα hσ hm u).comp (f := fun s => (s, t)) (by fun_prop)
      fun s hs => ⟨hs, ht⟩
  have hcol : ∀ u : ℝ × ℝ, ∀ s ∈ I, ContinuousOn (pull α S u s) I := fun u s hs =>
    (continuousOn_pull hO hS hα hσ hm u).comp (f := fun t => (s, t)) (by fun_prop)
      fun t ht => ⟨hs, ht⟩
  have hH : ∀ t ∈ I, IsTransport (fun s => pull α S (1, 0) s t)
      (transportTo fun s => pull α S (1, 0) s t) := fun t ht => by
    obtain ⟨U, hU⟩ := exists_isTransport (hrow (1, 0) t ht)
    exact hU.congr_right fun s hs => transportTo_eq (hrow _ t ht) hU hs
  have hV : ∀ s ∈ I, IsTransport (pull α S (0, 1) s) (transportTo (pull α S (0, 1) s)) :=
    fun s hs => by
      obtain ⟨U, hU⟩ := exists_isTransport (hcol (0, 1) s hs)
      exact hU.congr_right fun t ht => transportTo_eq (hcol _ s hs) hU ht
  have h := stokes_surface hD hO hS hα hσ hm (H := fun s t => transportTo
    (fun s => pull α S (1, 0) s t) s) hH (hV 0 zero) (hV 1 one)
  have hsurf : surfHol α (curvature (commutatorBracket A) α) σ = _ := mulInt_eq h.1 h.2 fun _ _ => rfl
  have e1 : mulInt (along α (cellBoundary σ)) = transportTo (fun s => pull α S (1, 0) s 0) 1 :=
    mulInt_eq (hrow _ 0 zero) (hH 0 zero) fun t ht =>
      along_eq (c := fun t => (t, 0)) hO hσ
        (fun t => (hasDerivAt_id t).prodMk (hasDerivAt_const t 0)) (fun t ht => hS ⟨ht, zero⟩)
        (fun t ht => by simp [cellBoundary, ht.2]) ht
  have e2 : mulInt (along α fun t => cellBoundary σ (1 + t)) = transportTo (pull α S (0, 1) 1) 1 :=
    mulInt_eq (hcol _ 1 one) (hV 1 one) fun t ht =>
      along_eq (c := fun t => (1, t)) hO hσ
        (fun t => (hasDerivAt_const t 1).prodMk (hasDerivAt_id t)) (fun t ht => hS ⟨one, ht⟩)
        (fun t ht => cellBoundary_right σ ht.1 ht.2) ht
  have e3 : mulInt (along α fun t => cellBoundary σ (2 + t))
      = Ring.inverse (transportTo (fun s => pull α S (1, 0) s 1) 1) :=
    mulInt_reverse (hrow _ 1 one) (hH 1 one) fun t ht => by
      rw [along_eq (u := (-1, 0)) (c := fun t => (1 - t, 1)) hO hσ
        (fun t => by simpa using ((hasDerivAt_id t).const_sub 1).prodMk (hasDerivAt_const t (1 : ℝ)))
        (fun t ht => hS ⟨⟨by linarith [ht.2], by linarith [ht.1]⟩, one⟩)
        (fun t ht => cellBoundary_top σ ht.1 ht.2) ht, show ((-1, 0) : ℝ × ℝ) = -(1, 0) by simp]
      exact pull_neg (1, 0)
  have e4 : mulInt (along α fun t => cellBoundary σ (3 + t))
      = Ring.inverse (transportTo (pull α S (0, 1) 0) 1) :=
    mulInt_reverse (hcol _ 0 zero) (hV 0 zero) fun t ht => by
      rw [along_eq (u := (0, -1)) (c := fun t => (0, 1 - t)) hO hσ
        (fun t => by simpa using (hasDerivAt_const t (0 : ℝ)).prodMk ((hasDerivAt_id t).const_sub 1))
        (fun t ht => hS ⟨zero, ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩)
        (fun t ht => cellBoundary_left σ ht.1) ht, show ((0, -1) : ℝ × ℝ) = -(0, 1) by simp]
      exact pull_neg (0, 1)
  have hl : lineHol α (cellBoundary σ) = surfHol α (curvature (commutatorBracket A) α) σ := by
    rw [hsurf, lineHol, e1, e2, e3, e4]; rfl
  exact ⟨hl, hl ▸ hsurf ▸ h.2.isUnit h.1 1 one⟩

/-- **The class `NonAbelianStokes` for the units of a real Banach algebra.** Both integrals are taken
in the unit group; on smooth data they are the values of `lineHol` and `surfHol`. -/
noncomputable instance banachStokes [NormOneClass A] :
    NonAbelianStokes E A Aˣ (commutatorBracket A) where
  lineIntegral := ⟨fun α γ => unitOrOne (lineHol α γ)⟩
  surfaceIntegral := ⟨fun α β σ => unitOrOne (surfHol α β σ)⟩
  slice α γ := [unitOrOne (lineHol α γ)]
  stokes α σ h := congrArg unitOrOne (lineHol_cellBoundary h).1
  finite_slice _ _ := (piecewiseAffineLineIntegral_singleton _).symm

end SurfaceStokes
