/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.BringEllipticQuotients
import QOU.Transcendental.BringsSurface.BringForms.Representation
import QOU.Transcendental.BringsSurface.CurveTriangulation.CurvePointEqIff
import QOU.Transcendental.BringsSurface.CurveTriangulation.ExistsStandard
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingContinuousAtLift

/-!
# Coordinates, forms, symmetries and a fundamental triangle of Bring's curve

`BringSetup X` collects, for a Riemann surface `X` of Bring's curve: homogeneous coordinates `F`
with their residue `r`, the permutations of the coordinates and the complex conjugation as maps of
`X`, and the fundamental triangle `s` whose three sides are fixed by three reflections.

Archimedean step: T2 `nonempty_bringSetup`
-/

set_option autoImplicit false

open Filter Topology MathlibExt.BringResidueForm MvPolynomial Equiv

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable BringEllipticQuotients

namespace RiemannSurfaceField

/-- Coordinates, forms, symmetries and a fundamental triangle. -/
structure BringSetup (X : CompactRiemannSurface) where
  /-- The homogeneous coordinates. -/
  F : X.X → X.X → Fin 5 → ℂ
  /-- The residue of the coordinates. -/
  r : X.X → ℂ
  /-- The symmetries. -/
  S : Symmetries fun x => F x x
  /-- The fundamental triangle. -/
  s : (Fin 3 → ℝ) → X.X
  emb : IsEmbedding F
  res : ∀ p, IsResidue (F p p) (tangent F p) (r p)
  rnz : ∀ x, r x ≠ 0
  curve : ∀ x, OnCurve (F x x)
  hol : ∀ a, form F r a ∈ holomorphicForms X
  diff : ∀ g, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (S.act g)
  pull : ∀ g a, pullback (S.act g) (form F r a) = ((Perm.sign g : ℤ) : ℂ) • form F r (a ∘ g)
  nz : ∀ a : Fin 5 → ℂ, (∀ x, ∑ i, a i * F x x i = 0) → ∀ i j, a i = a j
  model : IsModel fun x => F x x
  cont : Continuous fun t : Tri => s t
  tri : ∀ t ∈ Tri, shape (F (s t) (s t)) = t ∧ 0 ≤ orient (F (s t) (s t))
  std : ∀ e, ∀ t ∈ Tri, t e = 0 → S.kappa (s t) = S.act (std e) (s t)

theorem nonempty_bringSetup (X : CompactRiemannSurface) (hX : IsCurve X bringEqs) :
    Nonempty (BringSetup X) := by
  obtain ⟨F, Φ, L, hF, hI, hΦ, -, -, hL0, hLz, hLp, r, hr0, hr, hL⟩ :=
      bring_forms_representation X hX
  have hF0 : ∀ p, F p p ≠ 0 := fun p e => by
    obtain ⟨-, j, hj, -⟩ := hF.immersion p
    exact hj (congrFun e j)
  have hs : ∀ v : Fin 5 → ℂ, (∀ P ∈ bringEqs, eval v P = 0) ↔ OnCurve v := fun v => by
    simp only [bringEqs, Set.mem_insert_iff, Set.mem_singleton_iff, forall_eq_or_imp, forall_eq,
        map_sum,
      map_pow, eval_X, OnCurve]
  have hv : ∀ x, OnCurve (F x x) := fun x =>
    (hs _).1 ((hI _ (hF0 x)).2 ⟨x, 1, one_ne_zero, (one_smul _ _).symm⟩)
  have hM : IsModel fun x => F x x :=
    { ne := hF0
      isB := hv
      inj := hF.inj
      surj := fun v h0 hB => (hI v h0).1 ((hs v).2 hB)
      loc := fun x₀ => ⟨F x₀, continuousAt_pi.2 fun i => hF.continuousAt_lift x₀ i, hF.scale x₀⟩ }
  obtain ⟨S₀⟩ := hM.exists_symmetries
  let S : Symmetries fun x => F x x :=
    { act := fun g x => Φ g • x
      kappa := S₀.kappa
      act_spec := fun g x => by
        obtain ⟨c, hc, h⟩ := hΦ g x
        refine ⟨c, hc, funext fun i => ?_⟩
        have := h (g⁻¹ i)
        rwa [show g (g⁻¹ i) = i from g.apply_symm_apply i] at this
      kappa_spec := S₀.kappa_spec }
  obtain ⟨s, h1, h2, h3⟩ := hM.exists_standard S
  exact ⟨{ F := F, r := r, S := S, s := s, emb := hF, res := hr, rnz := hr0, curve := hv
           hol := fun a => hL a ▸ (L a).2
           diff := fun g => (Φ g).2.1
           pull := fun g a => by rw [← hL, ← hL]; exact hLp g a
           nz := fun a h => (hL0 a).1 (Subtype.ext (funext fun x => (hLz a x).2 (h x)))
           model := hM
           cont := continuousOn_iff_continuous_domRestrict.1 h1
           tri := h2, std := h3 }⟩

end RiemannSurfaceField
