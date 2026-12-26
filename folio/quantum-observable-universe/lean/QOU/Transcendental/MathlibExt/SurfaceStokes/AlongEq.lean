import QOU.Transcendental.MathlibExt.SurfaceStokes.PullDeriv

/-!
# A 1-form along a path through a surface

Along a path that runs through the surface on an affine line, the 1-form is a component of its pull-back.

Step of `QOU.Transcendental.MathlibExt.StokesInstance`; bean qou-6ers.

Archimedean step: T3 along_eq
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology LieValuedForms

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "I" => Icc (0 : ℝ) 1

/-- `α` along `γ` on `[0, 1]`: the form evaluated on the velocity. -/
noncomputable def along (α : OneForm E A) (γ : ℝ → E) (t : ℝ) : A :=
  α (γ t) fun _ => derivWithin γ I t

variable {α : OneForm E A} {σ : ℝ → ℝ → E} {O : Set (ℝ × ℝ)}

/-- `α` along a path that runs through the surface on an affine line. -/
theorem along_eq {γ : ℝ → E} {c : ℝ → ℝ × ℝ} {u : ℝ × ℝ} (hO : IsOpen O)
    (hσ : ContDiffOn ℝ 2 (Function.uncurry σ) O) (hc : ∀ t, HasDerivAt c u t)
    (hcO : MapsTo c I O) (hγ : EqOn γ (fun t => Function.uncurry σ (c t)) I) {t : ℝ} (ht : t ∈ I) :
    along α γ t = pull α (Function.uncurry σ) u (c t).1 (c t).2 := by
  have h1 : HasDerivAt (fun t => Function.uncurry σ (c t))
      (fderiv ℝ (Function.uncurry σ) (c t) u) t :=
    (((hσ.contDiffAt (hO.mem_nhds (hcO ht))).differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt
      t (hc t)
  have h2 := (h1.hasDerivWithinAt.congr (s := I) (fun x hx => hγ hx) (hγ ht)).derivWithin
    (uniqueDiffOn_Icc_zero_one t ht)
  rw [along, h2, hγ ht]
  rfl

end SurfaceStokes
