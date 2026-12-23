import QOU.Transcendental.BraidKnotOctonion.KohnoBCDKzThreeStrand
import QOU.Transcendental.BraidKnotOctonion.KohnoBCDScalarEventuallyLinear
import QOU.Transcendental.BraidKnotOctonion.LocalMonodromyOf.DifferentiableKzBraidRepOfSigma
import QOU.Transcendental.MassTheory.KZHolonomy.AnalyticInCoupling.TendstoTangle

/-!
# The BMW relations of the three-strand KZ monodromy near zero coupling

For a representation `P, E` of the Brauer algebra on three strands with parameters `ε`, `N`, the KZ
monodromy with residues `½(P_ab - K_ab)` satisfies all relations of the BMW algebra for `κ ≠ 0` near
`0`. The scalar `c` in `e₀ t₁ e₀ = c e₀` satisfies a cubic equation, whose other two roots are away
from `c` near `κ = 0` if `N ≠ ε` and `ε N ≠ -2`. For `so(N)` this excludes only `so(1)`, and for
`sp(N)` only `sp(2)`. In both the generators are linear in `e_j` and the equation is quadratic.

Archimedean step: T1 `eventually_threeStrand_scalar`
-/

set_option autoImplicit false

namespace QOU.KohnoBCD

open Filter Topology KZHolonomy KZHolonomy.General KZHolonomy.LocalMonodromyOf
open BrauerSpectral QOU.MathlibExt.Braid

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A]
variable {P : Equiv.Perm (Fin (1 + 2)) →* A} {E : A} {ε nN : ℂ}

/-- The condition on the parameters, for the transposition `T` and the contraction `E` of two
strands: the generic case, `sp(2)`, and `so(1)`. -/
def Admissible (T E : A) (ε nN : ℂ) : Prop :=
  (nN ≠ ε ∧ ε * nN + 2 ≠ 0) ∨ (ε = -1 ∧ nN = 2 ∧ E = 1 - T) ∨
    (ε = 1 ∧ nN = 1 ∧ E = 1 ∧ T = 1)

/-- **All BMW relations on three strands, for the KZ monodromy near zero coupling.** -/
theorem eventually_threeStrand_scalar (h : IsBrauer P E ε nN) (hN : nN ≠ 0) (hE0 : E ≠ 0)
    (hadm : Admissible (P (Equiv.swap 0 1)) E ε nN) {S : Subalgebra ℂ A}
    (hS : IsClosed (S : Set A)) (hPS : ∀ π, P π ∈ S) (hES : E ∈ S)
    (hE : ∀ y ∈ S, ∃ a : ℂ, E * y * E = a • E) :
    ∀ᶠ κ in 𝓝[≠] (0 : ℂ), ∀ t : Fin 2 → A,
      (∀ j, t j = kzBraidRepOf (h.brauerRes_fourT (2 : ℂ)⁻¹) κ (h.brauerRes_equivariant _) (σ j)) →
      ThreeStrand (zPar κ) (rPar ε nN κ) (rPar ε nN κ)⁻¹ (loopPar ε nN κ) (t 0) (t 1)
        (tangle (zPar κ) (rPar ε nN κ) (t 0)) (tangle (zPar κ) (rPar ε nN κ) (t 1)) ∧
      tangle (zPar κ) (rPar ε nN κ) (t 0) * t 1 * tangle (zPar κ) (rPar ε nN κ) (t 0) =
        (rPar ε nN κ)⁻¹ • tangle (zPar κ) (rPar ε nN κ) (t 0) ∧
      tangle (zPar κ) (rPar ε nN κ) (t 0) * tangle (zPar κ) (rPar ε nN κ) (t 1) *
        tangle (zPar κ) (rPar ε nN κ) (t 0) = tangle (zPar κ) (rPar ε nN κ) (t 0) := by
  let hΩ := h.brauerRes_fourT (2 : ℂ)⁻¹
  let hP := h.brauerRes_equivariant (2 : ℂ)⁻¹
  let θ : Fin 2 → ℂ → A := fun j κ => kzBraidRepOf hΩ κ hP (σ j)
  let e : Fin 2 → ℂ → A := fun j κ => tangle (zPar κ) (rPar ε nN κ) (θ j κ)
  have hε0 : ε ≠ 0 := left_ne_zero_of_mul_eq_one h.εε
  have hεi : ε⁻¹ = ε := inv_eq_of_mul_eq_one_left h.εε
  have base := (eventually_threeStrand h hN hS hPS hES hE).mono fun κ hκ =>
    hκ (fun j => θ j κ) fun _ => rfl
  have hθS (j κ) : θ j κ ∈ S := by
    refine (kzBraidRepOf_mem hS (fun a b => ?_) hPS hΩ hP κ (σ j)).1
    refine S.smul_mem (S.sub_mem (hPS _) ?_) _
    rw [pairOp]
    split_ifs
    · exact S.zero_mem
    · exact S.mul_mem (S.mul_mem (hPS _) hES) (hPS _)
  have heS (j κ) : e j κ ∈ S := S.smul_mem (S.sub_mem (S.add_mem S.one_mem
    (S.smul_mem (hθS j κ) _)) (S.mul_mem (hθS j κ) (hθS j κ))) _
  obtain ⟨c, hc⟩ := (base.mono fun κ hκ => hκ.2.1 _ (hθS 1 κ)).choice
  obtain ⟨c', hc'⟩ := (base.mono fun κ hκ => hκ.2.1 _ (heS 1 κ)).choice
  -- the limits
  have hq : Continuous qPar := by unfold qPar; fun_prop
  have hz₀ : Tendsto zPar (𝓝[≠] 0) (𝓝 0) := by
    have : ContinuousAt zPar 0 := hq.continuousAt.sub (hq.continuousAt.inv₀ (Complex.exp_ne_zero _))
    have e0 : zPar 0 = 0 := by simp [zPar, qPar]
    exact (e0 ▸ this.tendsto).mono_left nhdsWithin_le_nhds
  have hr₀ : Tendsto (rPar ε nN) (𝓝[≠] 0) (𝓝 ε) := by
    have : Continuous (rPar ε nN) := by unfold rPar; fun_prop
    have e0 : rPar ε nN 0 = ε := by simp [rPar]
    exact (e0 ▸ this.tendsto 0).mono_left nhdsWithin_le_nhds
  have he₀ : Tendsto (e 0) (𝓝[≠] 0) (𝓝 (ε • E)) := by
    have := tendsto_tangle hΩ hP (0 : Fin 2) hr₀ hε0
    have e1 : ε⁻¹ • (P (adjSwap (0 : Fin 2)) -
        (2 : ℂ) • brauerRes P E (2 : ℂ)⁻¹ (0 : Fin 2).castSucc (0 : Fin 2).succ) = ε • E := by
      change ε⁻¹ • (P (Equiv.swap 0 1) - (2 : ℂ) • brauerRes P E (2 : ℂ)⁻¹ 0 1) = ε • E
      rw [brauerRes, h.pairOp_zero_one, smul_smul, mul_inv_cancel₀ two_ne_zero, one_smul,
        sub_sub_cancel, hεi]
    rw [e1] at this
    refine this.congr fun κ => ?_
    simp only [e, θ, tangle, zPar, qPar, mul_comm κ]
  have ht₀ : Tendsto (θ 1) (𝓝[≠] 0) (𝓝 (P (Equiv.swap 1 2))) := by
    have := (differentiable_kzBraidRepOf_σ hΩ hP (1 : Fin 2)).continuous.tendsto 0
    rw [kzBraidRepOf_zero_σ] at this
    exact this.mono_left nhdsWithin_le_nhds
  have hEne : ε • E ≠ 0 := smul_ne_zero hε0 hE0
  have hET : ε • E * P (Equiv.swap 1 2) * (ε • E) = ε • (ε • E) := by
    have a := h.left (Equiv.swap 1 2) (by decide) (by decide)
    rw [show (Equiv.swap (1 : Fin (1 + 2)) 2) 1 = 2 from by decide, ← mul_assoc, ← mul_assoc] at a
    have b := congrArg (· * P (Equiv.swap (1 : Fin (1 + 2)) 2)) a
    simp only [mul_assoc, inv_mul_P] at b
    rw [← map_mul, Equiv.swap_mul_self, map_one, mul_one] at b
    rw [smul_mul_assoc, smul_mul_smul_comm, mul_assoc, b, smul_smul]
  have h3 := base.mono fun κ hκ => hκ.1
  have hz := (tendsto_loopPar (nN := nN) h.εε).2
  have key : ∀ᶠ κ in 𝓝[≠] (0 : ℂ), e 0 κ * θ 1 κ * e 0 κ = (rPar ε nN κ)⁻¹ • e 0 κ ∧
      e 0 κ * e 1 κ * e 0 κ = e 0 κ := by
    rcases hadm with ⟨h1, h2⟩ | ⟨rfl, rfl, hEP⟩ | ⟨rfl, rfl, rfl, hP1⟩
    · refine eventually_scalar_eq_inv h3 hc hc' hz hz₀ hr₀ (tendsto_loopPar h.εε).1 he₀ ht₀ hEne
        hET hε0 ?_ ?_
      · rw [← mul_assoc, h.εε, one_mul]; exact sub_ne_zero.2 h1
      · rw [mul_assoc, h.εε, mul_one]; exact h2
    · have par : ∀ᶠ κ in 𝓝[≠] (0 : ℂ),
          rPar (-1) 2 κ - qPar κ = (qPar κ)⁻¹ * loopPar (-1) 2 κ ∧
            qPar κ * loopPar (-1) 2 κ + (qPar κ)⁻¹ = (rPar (-1) 2 κ)⁻¹ := by
        filter_upwards [hz] with κ hz
        have q0 : qPar κ ≠ 0 := Complex.exp_ne_zero _
        have hr : rPar (-1) 2 κ = -(qPar κ)⁻¹ ^ 3 := by
          rw [rPar, qPar, ← Complex.exp_neg, ← Complex.exp_nat_mul, neg_one_mul]
          congr 2
          push_cast
          ring
        have hd : loopPar (-1) 2 κ = -(qPar κ ^ 2 + (qPar κ)⁻¹ ^ 2) := by
          rw [loopPar, hr, ← eq_sub_iff_add_eq', div_eq_iff hz, zPar]
          field_simp
          ring
        rw [hd, hr]
        constructor <;> field_simp <;> ring
      refine eventually_scalar_eq_inv_of_linear (a := qPar) (b := fun κ => (qPar κ)⁻¹) h3 hc hc' ?_
        ?_ hz₀ hr₀ (b₀ := 1) ?_ he₀ ht₀ hEne hET (by norm_num)
      · filter_upwards [base, par] with κ hκ hp
        obtain ⟨g, a, b⟩ := hκ.2.2
        change θ 1 κ = _ at a
        rw [a]
        change _ = qPar κ • (1 : A) + (qPar κ)⁻¹ • tangle (zPar κ) (rPar (-1) 2 κ) (θ 1 κ)
        rw [b, braidGen_eq_of_eq_one_sub (by norm_num) rfl rfl hEP, hp.1,
          Algebra.algebraMap_eq_smul_one]
        simp only [mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv,
          smul_smul]
      · exact par.mono fun κ hp => hp.2
      · have := (hq.tendsto 0).inv₀ (Complex.exp_ne_zero _)
        rw [show (qPar 0)⁻¹ = 1 by simp [qPar]] at this
        exact this.mono_left nhdsWithin_le_nhds
    · have r1 (κ : ℂ) : rPar 1 1 κ = 1 := by simp [rPar]
      have d1 (κ : ℂ) : loopPar 1 1 κ = 1 := by simp [loopPar, r1]
      refine eventually_scalar_eq_inv_of_linear (a := fun _ => 0) (b := fun _ => 1) h3 hc hc' ?_
        ?_ hz₀ hr₀ tendsto_const_nhds he₀ ht₀ hEne hET (by norm_num)
      · filter_upwards [base] with κ hκ
        obtain ⟨g, a, b⟩ := hκ.2.2
        change θ 1 κ = _ at a
        change _ = (0 : ℂ) • (1 : A) + (1 : ℂ) • tangle (zPar κ) (rPar 1 1 κ) (θ 1 κ)
        rw [b, a, hP1, inv_one, braidGen_one, e0_one, r1, d1, zero_smul, zero_add,
          one_smul, one_smul]
      · exact Eventually.of_forall fun κ => by rw [r1, d1]; norm_num
  filter_upwards [h3, key] with κ a b t ht
  obtain rfl : t = fun j => θ j κ := funext ht
  exact ⟨a, b⟩

end QOU.KohnoBCD
