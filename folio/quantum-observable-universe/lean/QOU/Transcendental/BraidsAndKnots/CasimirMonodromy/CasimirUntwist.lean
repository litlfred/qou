import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirModule

/-!
# The Casimir monodromy from the residues without their weights

Let `𝔤𝔩_{m+1}` act on a finite-dimensional complex vector space. `casimir_untwist`: up to conjugation by one operator, the Casimir
monodromy of `σ_j` is

  `S_j · T_j · exp(2πi κ (x_jj + x_{j+1,j+1}))`,

with `S_j` the Tits lift and `T_j` the half-turn transport for the residues `x_ab x_ba + x_ba x_ab − x_aa − x_bb`. The factors stand
inside the conjugation, in contrast to `casimir_twist`: the diagonal elements are weights also for the shifted residues.

-- Ref: [toledanolaredo2002] Toledano Laredo, Duke Math. J. 112 (2002), Cor. 3.6.

Archimedean step: T3 `casimir_untwist`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V] {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

/-- The Tits lift of the transposition of `j`, `j+1`. -/
noncomputable def titsEnd (x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V) (j : Fin m) : Module.End ℂ V :=
  expEnd (x j.castSucc j.succ) * expEnd (-x j.succ j.castSucc) * expEnd (x j.castSucc j.succ)

/-- The Casimir residues without their weights. -/
def casimirRest (x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V) (a b : Fin (m + 1)) : Module.End ℂ V :=
  casimirK x a b + (-x a a + -x b b)

theorem casimirRest_fourT (hx : GLRelations x) : General.FourT (casimirRest x) :=
  ((casimirBraided hx).addWeights (titsResidues_weights hx (expRootUnits hx))).fourT

theorem casimir_untwist (hx : GLRelations x) (κ : ℂ) :
    ∃ G : (Module.End ℂ V)ˣ, ∀ j : Fin m, (casimirRep hx κ (σ j) : Module.End ℂ V) =
      G * (titsEnd x j * halfTurnEnd (casimirRest_fourT hx) κ j *
        expEnd ((2 * Real.pi * Complex.I * κ) • (x j.castSucc j.castSucc + x j.succ j.succ))) * ↑G⁻¹ := by
  let D := casimirBraided hx
  let D0 := D.addWeights (titsResidues_weights hx (expRootUnits hx))
  have hw : D.Weights fun a => x a a := by
    have h := titsResidues_weights hx (expRootUnits hx)
    exact ⟨fun a b => by simpa using (h.comm a b).neg_left.neg_right, fun c a b => by simpa using (h.res c a b).neg_left,
      fun j a => by have := h.carries j a; rwa [mul_neg, neg_mul, neg_inj] at this⟩
  have hw0 : D0.Weights fun a => x a a :=
    ⟨hw.comm, fun c a b => (hw.res c a b).add_right ((hw.comm c a).neg_right.add_right (hw.comm c b).neg_right), hw.carries⟩
  obtain ⟨G, hG⟩ := D0.monodromyRep_addWeights_σ κ hw0
  have hgen : ∀ {Ω Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (h : General.FourT Ω) (h' : General.FourT Ω'), Ω = Ω' →
      ∀ j : Fin m, genFundOf h κ j 1 = genFundOf h' κ j 1 := fun h h' e j => by subst e; rfl
  refine ⟨G, fun j => ?_⟩
  change _ = (G : Module.End ℂ V) * (D0.S j * genFundOf D0.fourT κ j 1 * _) * _
  rw [← BraidedResidues.monodromyRep_σ D0]
  refine Eq.trans ?_ (hG j)
  rw [BraidedResidues.monodromyRep_σ, casimirRep, BraidedResidues.monodromyRep_σ]
  refine congrArg _ (hgen _ _ (funext fun a => funext fun b => ?_) j)
  change casimirK x a b = casimirK x a b + (-x a a + -x b b) + (x a a + x b b)
  abel

end KZHolonomy
