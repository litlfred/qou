/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Diagram.FromDiagrams
import BraidKnotOctonion.OS.Diagram.Quadratic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# From diagrams to the presentation, for every `z`

The images of the elementary diagrams only involve `z` and `t`. So the relations, known for
`z = q - q⁻¹`, descend from `R[q] / (q² - z q - 1)` to `R`.

-- Ref: [brundan2017] Brundan, Representations of the oriented skein category, Theorem 1.1
-/

set_option autoImplicit false

namespace QOU.OrientedSkein.Diagram

open MathlibExt.PresentedMonoidal QOU.OrientedSkein

noncomputable section

variable {R : Type*} [CommRing R] (K : Type*) [CommRing K] [Algebra R K]

/-- Extension of scalars commutes with an assignment. -/
theorem scal_ext {A : Type*} {σ τ : Signature A} (φ : Assignment R σ τ) (ψ : Assignment K σ τ)
    (h : ∀ g, scal K (φ.im g) = ψ.im g) (f : PA R σ) : scal K (φ.ext f) = ψ.ext (scal K f) := by
  induction f using MonoidAlgebra.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, map_add, hf, hg, map_add, map_add]
  | single m r =>
    rw [single_eq_smul_pth, map_smul, scal_smul, scal_smul, map_smul, scal_pth]
    congr 1
    induction m.toList with
    | nil => rw [Assignment.ext_nil, Assignment.ext_nil, map_one]
    | cons s π ih =>
      rw [Assignment.ext_cons, Assignment.ext_cons, map_mul, ih, Assignment.step, Assignment.step,
        scal_whiskA, h]

theorem scal_fromDgm (z t : R) (g : DGen) : scal K ((fromDgm z t).im g) =
    (fromDgm (algebraMap R K z) (algebraMap R K t)).im g := by
  rcases g with ⟨_ | _, _ | _, _ | _⟩ | ⟨_ | _⟩ | ⟨_ | _⟩ <;>
    simp only [fromDgm_im, img, map_add, map_sub, map_smul, toFour_pth, scal_pth, scal_smul,
    map_mul,
      map_pow]

theorem scal_brels (z t δ : R) : (brels z t δ).scal K =
    brels (algebraMap R K z) (algebraMap R K t) (algebraMap R K δ) := by
  have h1 : (fun ρ => scal K (BRel.lhs t ρ)) = BRel.lhs (algebraMap R K t) := by
    funext ρ; cases ρ <;> simp only [BRel.lhs, scal_pth, scal_smul]
  have h2 : (fun ρ => scal K (BRel.rhs z δ ρ)) =
      BRel.rhs (algebraMap R K z) (algebraMap R K δ) := by
    funext ρ; cases ρ <;> simp only [BRel.rhs, scal_pth, scal_smul, map_add]
  unfold Relations.scal brels
  congr 1

theorem scal_dlhs (ρ : DRel) : scal K (DRel.lhs ρ : PA R dsig) = DRel.lhs ρ := by
  cases ρ <;> simp only [DRel.lhs, scal_pth, map_sub]

theorem scal_drhs (z t δ : R) (ρ : DRel) : scal K (DRel.rhs z t δ ρ) =
    DRel.rhs (algebraMap R K z) (algebraMap R K t) (algebraMap R K δ) ρ := by
  cases ρ <;> simp only [DRel.rhs, scal_pth, scal_smul]

/-- **The relations of Figure 1 hold in the presentation (1)–(5)**, over every commutative ring. -/
theorem fromDgm_respects {z t ti δ : R} (ht : t * ti = 1) (hδ : z * δ = t - ti) :
    (fromDgm z t).Respects (drels z t δ) (brels z t δ) := by
  intro ρ
  refine mem_rels_of_scal (K := Quad z) (quadRetr z) (quadRetr_one z) ?_
  have hz : qr z - (qr z - algebraMap R (Quad z) z) = algebraMap R (Quad z) z := sub_sub_cancel _ _
  have hg : OS.Good (qr z) (qr z - algebraMap R (Quad z) z) (algebraMap R (Quad z) t)
      (algebraMap R (Quad z) ti) (algebraMap R (Quad z) δ) :=
    ⟨qr_mul z, by rw [← map_mul, ht, map_one], by rw [hz, ← map_mul, hδ, map_sub]⟩
  have h := fromDgm_respects_q hg ρ
  rw [hz] at h
  rw [scal_brels, map_sub, scal_ext (Quad z) _ _ (scal_fromDgm (Quad z) z t),
    scal_ext (Quad z) _ _ (scal_fromDgm (Quad z) z t)]
  change (fromDgm _ _).ext (scal (Quad z) (DRel.lhs ρ)) -
    (fromDgm _ _).ext (scal (Quad z) (DRel.rhs z t δ ρ)) ∈ _
  rw [scal_dlhs, scal_drhs]
  exact h

end

end QOU.OrientedSkein.Diagram
