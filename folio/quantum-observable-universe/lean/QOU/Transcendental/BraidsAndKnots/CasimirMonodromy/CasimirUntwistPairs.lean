import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirUntwist
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepAddPairs
import QOU.BraidsAndKnots.CasimirPairRest

/-!
# The Casimir monodromy from the residues without weights and products of weights

Let `𝔤𝔩_{m+1}` act on a finite-dimensional complex vector space, and let `v_ab = x_aa + x_bb + c
x_aa x_bb`. `casimir_untwist_pairs`: up to conjugation by one operator, the Casimir monodromy of
`σ_j`, times `exp(−2πi κ v_{j,j+1})`, is `S_j T_j`, with `S_j` the Tits lift and `T_j` the half-turn
transport for the residues `x_ab x_ba + x_ba x_ab − v_ab`. The transport commutes with the diagonal
elements.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), §3.

Archimedean step: T3 `casimir_untwist_pairs`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {m : ℕ} {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
  {x : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V}

theorem casimir_untwist_pairs (hx : GLRelations x) (c κ : ℂ) :
    ∃ G : (Module.End ℂ V)ˣ,
      (∀ z : Module.End ℂ V, (∀ a, Commute z (x a a)) → Commute z (G : Module.End ℂ V)) ∧
      ∀ j : Fin m,
        (↑G⁻¹ : Module.End ℂ V) * (casimirRep hx κ (σ j) : Module.End ℂ V) * (G : Module.End ℂ V) *
            expEnd (-((2 * Real.pi * Complex.I * κ) • weightPair c x j.castSucc j.succ)) =
          titsEnd x j * halfTurnEnd (casimirPairRest_fourT hx c) κ j ∧
        ∀ a, Commute (halfTurnEnd (casimirPairRest_fourT hx c) κ j) (x a a) := by
  let D₀ := casimirBraided hx
  have hw : D₀.Weights fun a => x a a := by
    have h := titsResidues_weights hx (expRootUnits hx)
    exact ⟨fun a b => by simpa using (h.comm a b).neg_left.neg_right,
      fun c a b => (neg_neg (x c c)) ▸ (h.res c a b).neg_left,
      fun j a => by have := h.carries j a; rwa [mul_neg, neg_mul, neg_inj] at this⟩
  have hv : D₀.Pairs (weightPair c x) := hw.pairs c
  let D₁ := D₀.addPairs hv.neg
  have hv' : D₁.Pairs (weightPair c x) := hv.neg.shift hv fun a b e f => (hv.comm a b e f).neg_right
  have hgen : ∀ {Ω Ω' : Fin (m + 1) → Fin (m + 1) → Module.End ℂ V} (h1 : General.FourT Ω)
      (h2 : General.FourT Ω'), Ω = Ω' → ∀ j : Fin m, genFundOf h1 κ j 1 = genFundOf h2 κ j 1 :=
    fun h1 h2 e j => by subst e; rfl
  have hv1 : ∀ z : Module.End ℂ V, (∀ a, Commute z (x a a)) → ∀ a b,
      Commute z (weightPair c x a b) :=
    fun z hz a b => ((hz a).add_right (hz b)).add_right (((hz a).mul_right (hz b)).smul_right _)
  obtain ⟨G, hGc, hG⟩ := D₁.monodromyRep_addPairs_σ κ hv'
  refine ⟨G, fun z hz => hGc z (hv1 z hz), fun j => ⟨?_, fun a => ?_⟩⟩
  · have hCas : (casimirRep hx κ (σ j) : Module.End ℂ V) =
        G * (titsEnd x j * halfTurnEnd (casimirPairRest_fourT hx c) κ j *
          expEnd ((2 * Real.pi * Complex.I * κ) • weightPair c x j.castSucc j.succ)) * ↑G⁻¹ := by
      have h1 := hG j
      rw [BraidedResidues.monodromyRep_σ, BraidedResidues.monodromyRep_σ] at h1
      rw [casimirRep, BraidedResidues.monodromyRep_σ]
      refine Eq.trans (congrArg _ (hgen _ _ (funext fun a => funext fun b => ?_) j)) h1
      change casimirK x a b = casimirK x a b + -weightPair c x a b + weightPair c x a b
      rw [neg_add_cancel_right]
    have hexp : ∀ y : Module.End ℂ V, expEnd y * expEnd (-y) = 1 := fun y => by
      letI : NormedAlgebra ℚ (Module.End ℂ V) := NormedAlgebra.restrictScalars ℚ ℂ _
      refine (NormedSpace.exp_add_of_commute (Commute.refl y).neg_right).symm.trans ?_
      rw [add_neg_cancel, NormedSpace.exp_zero]
    rw [hCas, mul_assoc (G : Module.End ℂ V), Units.inv_mul_cancel_left, Units.inv_mul_cancel_right,
      mul_assoc (titsEnd x j * _), hexp, mul_one]
  · exact (genFundOf_mem_fin (LinearMap.intertwined (x a a)) (casimirPairRest_fourT hx c)
      (casimirPairRest_fourT hx c) (fun d e _ =>
        ((hw.res a d e).add_right (hv1 (x a a) (hw.comm a) d e).neg_right).eq) κ j).symm

end KZHolonomy
