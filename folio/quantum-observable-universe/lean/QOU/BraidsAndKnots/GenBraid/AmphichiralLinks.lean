/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.GenBraid.MirrorWord
import QOU.BraidsAndKnots.GenBraid.SkeinTypes
import QOU.BraidsAndKnots.TransitionClosures

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Closed braids that equal their mirror image

* `mirrorHom` : the automorphism `σᵢ ↦ σᵢ⁻¹` of the braid group,
* `mirror_closure` : the closure of `mirrorHom b` is the mirror image of the closure of `b`,
* `amphichiral_iff` : **a closed braid is isotopic to its mirror image exactly when the braid is
  Markov equivalent to the braid with every crossing changed**,
* `alternating_amphichiral` : this holds for `(σ₀σ₁⁻¹)ᵏ` on three strands, for every `k`,
* `figureEight_amphichiral`, `borromean_amphichiral` : the cases `k = 2` and `k = 3`,
* `figureEight_skein` : changing the first crossing of `(σ₀σ₁⁻¹)²` gives the unknot, and smoothing
  it gives the Hopf link with negative crossings.

The links are polygonal links in `ℝ³` up to Δ-equivalence, with directions on the components and
without an order of the components.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL.GeomBraid

open QOU.LinkCarrier QOU.BraidKnot QOU.Knot.BraidClosure

variable {m : ℕ}

local notation "s₀" => (LinkCarrier.σ (0 : Fin 2) : Braid 2)
local notation "s₁" => (LinkCarrier.σ (1 : Fin 2) : Braid 2)

/-- Every crossing changed: `σᵢ ↦ σᵢ⁻¹`. -/
def mirrorHom (m : ℕ) : Braid m →* Braid m :=
  LinkCarrier.lift (fun i => (LinkCarrier.σ i : Braid m)⁻¹)
    (fun i j h => by simpa only [mul_inv_rev, mul_assoc] using congrArg Inv.inv (σ_braid i j h))
    (fun i j h => by simpa only [mul_inv_rev] using congrArg Inv.inv (σ_comm i j h).symm)

@[simp] theorem mirrorHom_σ (i : Fin m) : mirrorHom m (LinkCarrier.σ i) = (LinkCarrier.σ i)⁻¹ :=
  LinkCarrier.lift_σ _ _ _ i

theorem mirrorHom_mirrorHom (b : Braid m) : mirrorHom m (mirrorHom m b) = b := by
  have : (mirrorHom m).comp (mirrorHom m) = MonoidHom.id _ :=
    LinkCarrier.hom_ext fun i => by simp
  exact DFunLike.congr_fun this b

lemma mirrorHom_mk (L : List (Fin m × Bool)) :
    mirrorHom m (QuotientGroup.mk (FreeGroup.mk L)) =
      QuotientGroup.mk (FreeGroup.mk (L.map fun x => (x.1, !x.2))) := by
  induction L with
  | nil => exact map_one _
  | cons x L ih =>
    have e : ∀ (y : Fin m × Bool) (M : List (Fin m × Bool)),
        (QuotientGroup.mk (FreeGroup.mk (y :: M)) : Braid m) =
          (if y.2 then LinkCarrier.σ y.1 else (LinkCarrier.σ y.1)⁻¹) *
            QuotientGroup.mk (FreeGroup.mk M) := by
      rintro ⟨i, b⟩ M
      have := congrArg (QuotientGroup.mk : _ → Braid m) (FreeGroup.mul_mk (L₁ := [(i, b)]) (L₂ := M))
      rw [QuotientGroup.mk_mul] at this
      cases b <;> exact this.symm
    rw [e, map_mul, ih, List.map_cons, e]
    obtain ⟨i, _ | _⟩ := x <;> simp

/-- **The mirror image of a closed braid** is the closure of the braid with every crossing changed. -/
theorem mirror_closure (L : List (Fin m × Bool)) :
    (⟦(closureLink (toBraidWord L)).map refl₃⟧ : LinkClass) =
      braidLink m (mirrorHom m (QuotientGroup.mk (FreeGroup.mk L))) := by
  rw [mirrorHom_mk, braidLink_mk]
  refine (Quotient.sound (closureLink_mirror _)).trans (congrArg (fun w => ⟦closureLink w⟧) ?_)
  simp only [mirrorWord, toBraidWord, List.map_map]
  rfl

/-- **A closed braid is isotopic to its mirror image exactly when the braid is Markov equivalent to
the braid with every crossing changed.** -/
theorem amphichiral_iff (L : List (Fin m × Bool)) :
    DeltaEquiv ((closureLink (toBraidWord L)).map refl₃) (closureLink (toBraidWord L)) ↔
      QOU.LinkCarrier.MarkovEquiv ⟨m, mirrorHom m (QuotientGroup.mk (FreeGroup.mk L))⟩
        ⟨m, QuotientGroup.mk (FreeGroup.mk L)⟩ := by
  rw [← markov, ← mirror_closure, braidLink_mk]
  exact ⟨fun h => Quotient.sound h, fun h => Quotient.exact h⟩

/-- On three strands, `(σ₀⁻¹σ₁)ᵏ` and `(σ₀σ₁⁻¹)ᵏ` are conjugate, by `σ₀σ₁σ₀` and a rotation. -/
theorem alternating_isConj_mirror (k : ℕ) :
    IsConj (mirrorHom 2 ((s₀ * (s₁)⁻¹) ^ k)) ((s₀ * (s₁)⁻¹) ^ k : Braid 2) := by
  have h : (s₀ * s₁ * s₀ : Braid 2) = s₁ * s₀ * s₁ := σ_braid 0 1 rfl
  have h0 : (s₀ * s₁ * s₀ : Braid 2) * (s₀)⁻¹ = (s₁)⁻¹ * (s₀ * s₁ * s₀) := by
    rw [mul_inv_cancel_right, h]; group
  have h1 : (s₀ * s₁ * s₀ : Braid 2) * s₁ = s₀ * (s₀ * s₁ * s₀) := by
    rw [h]; nth_rewrite 2 [mul_assoc]; rw [← mul_assoc (s₁)]
    rw [show (s₀ : Braid 2) * (s₁ * s₀ * s₁) = s₀ * s₁ * s₀ * s₁ by group, h]
  rw [map_pow, map_mul, map_inv, mirrorHom_σ, mirrorHom_σ, inv_inv]
  refine IsConj.pow k (isConj_iff.2 ⟨s₁ * (s₀ * s₁ * s₀), ?_⟩)
  rw [mul_inv_eq_iff_eq_mul]
  calc s₁ * (s₀ * s₁ * s₀) * ((s₀)⁻¹ * s₁)
      = s₁ * ((s₀ * s₁ * s₀) * (s₀)⁻¹) * s₁ := by group
    _ = s₀ * s₁ * s₀ * s₁ := by rw [h0]; group
    _ = s₀ * (s₀ * s₁ * s₀) := h1
    _ = s₀ * (s₁)⁻¹ * (s₁ * (s₀ * s₁ * s₀)) := by group

/-- The word `σ₀σ₁⁻¹σ₀σ₁⁻¹…` with `k` pairs of letters. -/
def alternatingWord (k : ℕ) : List (Fin 2 × Bool) :=
  (List.replicate k [((0 : Fin 2), true), (1, false)]).flatten

lemma mk_alternatingWord (k : ℕ) :
    (QuotientGroup.mk (FreeGroup.mk (alternatingWord k)) : Braid 2) = (s₀ * s₁⁻¹) ^ k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [pow_succ', ← ih, alternatingWord, List.replicate_succ, List.flatten_cons, ← FreeGroup.mul_mk,
      QuotientGroup.mk_mul]
    rfl

/-- **The closure of `(σ₀σ₁⁻¹)ᵏ` is isotopic to its mirror image, for every `k`.** -/
theorem alternating_amphichiral (k : ℕ) :
    DeltaEquiv ((closureLink (toBraidWord (alternatingWord k))).map refl₃)
      (closureLink (toBraidWord (alternatingWord k))) := by
  rw [amphichiral_iff, mk_alternatingWord]
  obtain ⟨g, hg⟩ := isConj_iff.1 (alternating_isConj_mirror k)
  exact (close_eq_iff _ _).1 ((Quot.sound (MarkovStep.conj 2 g _)).symm.trans (congrArg (fun b => close ⟨2, b⟩) hg))

/-- **The figure-eight knot is isotopic to its mirror image.** -/
theorem figureEight_amphichiral :
    DeltaEquiv ((closureLink (toBraidWord [((0 : Fin 2), true), (1, false), (0, true), (1, false)])).map refl₃)
      (closureLink (toBraidWord [((0 : Fin 2), true), (1, false), (0, true), (1, false)])) :=
  alternating_amphichiral 2

/-- **The Borromean rings are isotopic to their mirror image**, as a link without an order of the
components. -/
theorem borromean_amphichiral :
    DeltaEquiv ((closureLink (toBraidWord
        [((0 : Fin 2), true), (1, false), (0, true), (1, false), (0, true), (1, false)])).map refl₃)
      (closureLink (toBraidWord [((0 : Fin 2), true), (1, false), (0, true), (1, false), (0, true), (1, false)])) :=
  alternating_amphichiral 3

lemma close_skein_neg : close ⟨2, s₀⁻¹ * (s₁⁻¹ * s₀ * s₁⁻¹)⟩ = close ⟨0, 1⟩ := by
  have h : s₀ * s₁ * s₀ = s₁ * s₀ * s₁ := σ_braid 0 1 rfl
  have e : s₀⁻¹ * (s₁⁻¹ * s₀ * s₁⁻¹) = s₁ * (s₀⁻¹ * s₁⁻¹ * s₁⁻¹) := by
    have : s₁⁻¹ * s₀⁻¹ * s₁⁻¹ = s₀⁻¹ * s₁⁻¹ * s₀⁻¹ := by
      simpa only [mul_inv_rev, mul_assoc] using (congrArg Inv.inv h).symm
    have h2 : s₀⁻¹ * s₁⁻¹ * s₀ = s₁ * s₀⁻¹ * s₁⁻¹ := by
      calc s₀⁻¹ * s₁⁻¹ * s₀ = s₁ * (s₁⁻¹ * s₀⁻¹ * s₁⁻¹) * s₀ := by group
        _ = s₁ * s₀⁻¹ * s₁⁻¹ := by rw [this]; group
    calc _ = s₀⁻¹ * s₁⁻¹ * s₀ * s₁⁻¹ := by group
      _ = _ := by rw [h2]; group
  rw [e, close_comm, inv_mul_cancel_right]
  have h1 := close_stab_inv 1 ((LinkCarrier.σ 0 : Braid 1)⁻¹)
  have h0 := close_stab_inv 0 1
  rw [map_inv, stab_σ] at h1
  rw [map_one, one_mul] at h0
  exact h1.trans h0

lemma close_skein_smooth :
    close ⟨2, s₁⁻¹ * s₀ * s₁⁻¹⟩ = close ⟨1, (LinkCarrier.σ 0 : Braid 1)⁻¹ * (LinkCarrier.σ 0)⁻¹⟩ := by
  have h : s₀ * s₁ * s₀ = s₁ * s₀ * s₁ := σ_braid 0 1 rfl
  let D := s₀ * s₁ * s₀
  have a : D * s₀ * D⁻¹ = s₁ := by 
    rw [mul_inv_eq_iff_eq_mul]
    exact (congrArg (· * s₀) h).trans (show s₁ * s₀ * s₁ * s₀ = s₁ * (s₀ * s₁ * s₀) by group)
  have b : D * s₁ * D⁻¹ = s₀ := by 
    rw [mul_inv_eq_iff_eq_mul]
    exact (show s₀ * s₁ * s₀ * s₁ = s₀ * (s₁ * s₀ * s₁) by group).trans (congrArg (s₀ * ·) h.symm)
  have e : D * (s₁⁻¹ * s₀ * s₁⁻¹) * D⁻¹ = s₀⁻¹ * (s₁ * s₀⁻¹) := by
    calc _ = (D * s₁ * D⁻¹)⁻¹ * (D * s₀ * D⁻¹) * (D * s₁ * D⁻¹)⁻¹ := by group
      _ = _ := by rw [a, b, mul_assoc]
  have h1 := close_stab 1 ((LinkCarrier.σ 0 : Braid 1)⁻¹ * (LinkCarrier.σ 0)⁻¹)
  rw [map_mul, map_inv, stab_σ] at h1
  refine ((Quot.sound (MarkovStep.conj 2 D _)).symm.trans ?_).trans h1
  change close ⟨2, D * (s₁⁻¹ * s₀ * s₁⁻¹) * D⁻¹⟩ = _
  rw [e, close_comm, mul_assoc, close_comm]
  rfl

/-- **The first step of the skein computation for the figure-eight knot**: at the first crossing of
`(σ₀σ₁⁻¹)²`, changing the crossing gives the unknot, and smoothing it gives the closure of `σ₀⁻²`,
the Hopf link with negative crossings. -/
theorem figureEight_skein :
    SkeinTypes (braidClosureEquiv (close ⟨2, s₀ * (s₁⁻¹ * s₀ * s₁⁻¹)⟩)) unknotType
      (braidClosureEquiv (close ⟨1, (LinkCarrier.σ 0 : Braid 1)⁻¹ * (LinkCarrier.σ 0)⁻¹⟩)) :=
  (skeinTypes_iff _ _ _).2 ⟨2, 1, s₁⁻¹ * s₀ * s₁⁻¹, 0, by rw [one_mul], by
    rw [one_mul, close_skein_neg]; rfl, by rw [one_mul, close_skein_smooth]⟩

end QOU.MathlibExt.PL.GeomBraid
