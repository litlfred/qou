import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.Trans
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.AmbientIsotopicFlat
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.CarrierFlatten
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.TotalCurvatureFlatten
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.SmoothLinkAeIsMorse
import QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem.TwoPiMulBridgeNumberLe

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number: `milnor_bridge`

Part of `QOU.Transcendental.Knot.MilnorSmooth.BridgeTheorem`.

Archimedean step: T3 `milnor_bridge`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y
variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Milnor's theorem.** For a tame link `L` in a finite-dimensional real inner product space, the
infimum of the total curvature over the smooth representatives of its isotopy class is `2π b(L)`. -/
theorem milnor_bridge {L : Set V} (hL : IsTame L) : ∃ b, IsBridgeNumber L b ∧
    IsGLB (SmoothLink.totalCurvature '' representatives L) (2 * Real.pi * b) := by
  -- a tame link has a bridge number
  obtain ⟨b, hbL⟩ : ∃ b, IsBridgeNumber L b := by
    obtain ⟨K, hK⟩ := hL
    obtain ⟨u, hu⟩ := K.ae_isMorse.exists
    exact ⟨_, Nat.sInf_mem ⟨_, K, hK, u, hu, rfl⟩, fun _ h => Nat.sInf_le h⟩
  refine ⟨b, hbL, ?_, fun x hx => ?_⟩
  · rintro _ ⟨K, hK, rfl⟩
    exact two_pi_mul_bridgeNumber_le hbL hK
  -- a representative and a direction with `b(L)` maxima
  obtain ⟨K, hK, u, hu, hb⟩ := hbL.1
  rcases Nat.eq_zero_or_pos K.m with hm | hm
  · haveI : IsEmpty (Fin K.m) := by rw [hm]; infer_instance
    refine (hx ⟨K, hK, rfl⟩).trans ?_
    rw [SmoothLink.totalCurvature, Fintype.sum_empty]
    positivity
  have hu0 : u ≠ 0 := fun h => by
    have := hu ⟨0, hm⟩ 0
    rw [h, inner_zero_left, inner_zero_left] at this
    exact this rfl rfl
  -- make the direction a unit vector
  have hr : 0 < ‖u‖⁻¹ := inv_pos.2 (norm_pos_iff.2 hu0)
  set e := ‖u‖⁻¹ • u
  have he : ‖e‖ = 1 := by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 hu0)]
  have heM : ∀ c, Morse (deriv (K.γ c)) e := fun c t h => by
    rw [real_inner_smul_left] at h ⊢
    exact mul_ne_zero hr.ne' (hu c t ((mul_eq_zero.1 h).resolve_left hr.ne'))
  have hemax : ∀ c, maxNum (deriv (K.γ c)) e = maxNum (deriv (K.γ c)) u := fun c => by
    rw [maxNum, maxNum]
    congr 1
    ext t
    simp only [maxSet, Set.mem_setOf_eq, e, real_inner_smul_left, mul_eq_zero, hr.ne', false_or,
      mul_neg_iff, hr, true_and, hr.le.not_gt, false_and, or_false]
  -- flatten
  refine le_of_forall_pos_le_add fun η hη => ?_
  have hm' : (0 : ℝ) < K.m := by exact_mod_cast hm
  choose ε₀ hε₀ hbound using fun c => curv_flat_le (K.contDiff_deriv c) e
    (periodic_deriv (K.periodic c)) (K.regular c) he (heM c) (div_pos hη hm')
  obtain ⟨ε, hε, hεc⟩ : ∃ ε > 0, ∀ c, ε ≤ ε₀ c := by
    haveI : Nonempty (Fin K.m) := ⟨⟨0, hm⟩⟩
    obtain ⟨c₀, hc₀⟩ := Finite.exists_min ε₀
    exact ⟨ε₀ c₀, hε₀ c₀, hc₀⟩
  have hrep : K.flatten he hε ∈ representatives L := by
    change AmbientIsotopic L _
    rw [K.carrier_flatten he hε]
    exact hK.trans (ambientIsotopic_flat he hε _)
  refine (hx ⟨_, hrep, rfl⟩).trans ?_
  rw [K.totalCurvature_flatten he hε]
  calc _ ≤ ∑ c, (2 * Real.pi * maxNum (deriv (K.γ c)) e + η / K.m) :=
        Finset.sum_le_sum fun c _ => hbound c ε hε (hεc c)
    _ = 2 * Real.pi * b + η := by
        rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← hb, SmoothLink.maxima, Finset.sum_const,
          Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_div_cancel₀ _ hm'.ne']
        push_cast
        simp only [hemax]

end QOU.Transcendental.Knot.MilnorSmooth
