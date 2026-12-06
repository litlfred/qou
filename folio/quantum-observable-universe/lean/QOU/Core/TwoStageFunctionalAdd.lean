import Mathlib.Tactic

/-!
# Additivity of a two-stage weighted functional (generic field)

Algebra of `QOU.Transcendental.StandardModel.NeutronInnerGammaWBox`, moved here by the
per-theorem strangler (issue #12311). A box of the form
`c₂ · J₂ (q ↦ c₁ · J₁ (x ↦ w q x · F x q) / d q)` is additive in `F`, provided the two
functionals `J₁`, `J₂` are additive on the functions that occur. Nothing here names `ℝ`, an
integral or `π`: `J₁`, `J₂` are arbitrary functionals and additivity on those functions is a
hypothesis. In the Transcendental module the hypotheses are discharged by additivity of the
interval and half-line integrals, which is that module's archimedean step.

-- Ref: [seng2018] C.-Y. Seng, M. Gorchtein, H. H. Patel, M. J. Ramsey-Musolf,
--      PRL 121 (2018) 241804, arXiv:1807.10197.
-/

namespace QOU.Core.TwoStageFunctionalAdd

variable {R : Type*} [Field R] {X Q : Type*}

/-- Stage one: `c₁ · J₁ (x ↦ w q x · F x q)`. -/
def stage1 (c₁ : R) (J₁ : (X → R) → R) (w : Q → X → R) (F : X → Q → R) (q : Q) : R :=
  c₁ * J₁ (fun x => w q x * F x q)

/-- Stage two: `c₂ · J₂ (q ↦ stage1 q / d q)`. -/
def stage2 (c₂ c₁ : R) (J₁ : (X → R) → R) (J₂ : (Q → R) → R) (w : Q → X → R) (d : Q → R)
    (F : X → Q → R) : R :=
  c₂ * J₂ (fun q => stage1 c₁ J₁ w F q / d q)

/-- Stage one is additive in `F` when `J₁` is additive on the weighted functions. -/
theorem stage1_add (c₁ : R) (J₁ : (X → R) → R) (w : Q → X → R) (F G : X → Q → R) (q : Q)
    (h : J₁ (fun x => w q x * F x q + w q x * G x q)
        = J₁ (fun x => w q x * F x q) + J₁ (fun x => w q x * G x q)) :
    stage1 c₁ J₁ w (fun x q => F x q + G x q) q = stage1 c₁ J₁ w F q + stage1 c₁ J₁ w G q := by
  unfold stage1
  simp only [mul_add]
  rw [h, mul_add]

/-- Stage two is additive in `F` when both functionals are additive on the functions that occur. -/
theorem stage2_add (c₂ c₁ : R) (J₁ : (X → R) → R) (J₂ : (Q → R) → R) (w : Q → X → R)
    (d : Q → R) (F G : X → Q → R)
    (h₁ : ∀ q, J₁ (fun x => w q x * F x q + w q x * G x q)
        = J₁ (fun x => w q x * F x q) + J₁ (fun x => w q x * G x q))
    (h₂ : J₂ (fun q => stage1 c₁ J₁ w F q / d q + stage1 c₁ J₁ w G q / d q)
        = J₂ (fun q => stage1 c₁ J₁ w F q / d q) + J₂ (fun q => stage1 c₁ J₁ w G q / d q)) :
    stage2 c₂ c₁ J₁ J₂ w d (fun x q => F x q + G x q)
      = stage2 c₂ c₁ J₁ J₂ w d F + stage2 c₂ c₁ J₁ J₂ w d G := by
  unfold stage2
  have : (fun q => stage1 c₁ J₁ w (fun x q => F x q + G x q) q / d q)
      = fun q => stage1 c₁ J₁ w F q / d q + stage1 c₁ J₁ w G q / d q := by
    funext q
    rw [stage1_add c₁ J₁ w F G q (h₁ q), add_div]
  rw [this, h₂, mul_add]

end QOU.Core.TwoStageFunctionalAdd
