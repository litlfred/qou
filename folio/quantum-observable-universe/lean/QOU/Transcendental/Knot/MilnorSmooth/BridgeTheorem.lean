import QOU.Transcendental.Knot.MilnorSmooth.Flatten
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.UnitInterval
import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace

/-!
# Milnor's theorem: least total curvature is `2π` times the bridge number

The theorem of `prop:milnor-total-curvature-bridge`, for tame knots and links in `ℝ³`, and in fact in
every finite-dimensional real inner product space.

* `SmoothLink V`: finitely many disjoint, simple, regular, smooth closed curves of period `1`;
  `SmoothLink.totalCurvature` is `Σ ∫ ‖T'‖ = ∫ κ ds`, with `T` the unit tangent.
* `AmbientIsotopic K K'`: a level-preserving homeomorphism of `[0,1] × V`, the identity at time `0`,
  that carries `K` to `K'` at time `1`. It is an equivalence relation.
* `IsTame L`: `L` is ambient isotopic to a smooth link; `representatives L` are the smooth links in its
  isotopy class.
* `IsBridgeNumber L b`: `b` is the least number of maxima of a height function, over the
  representatives of `L` and the directions with only nondegenerate critical points. A tame link has
  exactly one (`IsTame.exists_isBridgeNumber`, `IsBridgeNumber.unique`).
* `milnor_bridge`: **the infimum of the total curvature over `representatives L` is
  `2π b`, for `b` the bridge number of `L`**; `milnor_bridge_three` is the case `ℝ³`.

**Proof.** Lower bound: almost every direction is Morse for a given representative and sees at least
`b` maxima, so `mul_le_sum_curv` applies. Upper bound: take a representative and a
direction with exactly `b` maxima and flatten it onto that direction. The flattenings are
linear isomorphisms joined to the identity, so the isotopy class does not change, and `curv_flat_le`
bounds the total curvature by `2π b` plus any positive number.

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology unitInterval
open scoped ContDiff

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

/-! ### Ambient isotopy -/

/-- `K` is carried to `K'` by a continuous family of homeomorphisms of `V` that starts at the
identity. -/
def AmbientIsotopic (K K' : Set V) : Prop :=
  ∃ H : (I × V) ≃ₜ (I × V), (∀ p, (H p).1 = p.1) ∧ (∀ x, H (0, x) = (0, x)) ∧
    (fun x => (H (1, x)).2) '' K = K'

namespace AmbientIsotopic

omit [InnerProductSpace ℝ V]

lemma refl (K : Set V) : AmbientIsotopic K K :=
  ⟨Homeomorph.refl _, fun _ => rfl, fun _ => rfl, by simp⟩

lemma symm {K K' : Set V} (h : AmbientIsotopic K K') : AmbientIsotopic K' K := by
  obtain ⟨H, h1, h2, rfl⟩ := h
  have h1' : ∀ p, (H.symm p).1 = p.1 := fun p => by
    have := h1 (H.symm p); rw [H.apply_symm_apply] at this; exact this.symm
  refine ⟨H.symm, h1', fun x => H.symm_apply_eq.2 (h2 x).symm, ?_⟩
  rw [Set.image_image]
  have : ∀ x, (H.symm (1, (H (1, x)).2)).2 = x := fun x => by
    have e : ((1 : I), (H (1, x)).2) = H (1, x) := Prod.ext (h1 (1, x)).symm rfl
    rw [e, H.symm_apply_apply]
  simp only [this, Set.image_id']

lemma trans {K K' K'' : Set V} (h : AmbientIsotopic K K') (h' : AmbientIsotopic K' K'') :
    AmbientIsotopic K K'' := by
  obtain ⟨H, h1, h2, rfl⟩ := h
  obtain ⟨H', h1', h2', rfl⟩ := h'
  refine ⟨H.trans H', fun p => (h1' _).trans (h1 p), fun x => ?_, ?_⟩
  · rw [Homeomorph.trans_apply, h2, h2']
  · rw [Set.image_image]
    refine Set.image_congr fun x _ => ?_
    have e : ((1 : I), (H (1, x)).2) = H (1, x) := Prod.ext (h1 (1, x)).symm rfl
    rw [Homeomorph.trans_apply, e]

end AmbientIsotopic

lemma flat_flat {u : V} (hu : ‖u‖ = 1) (a b : ℝ) (x : V) : flat u a (flat u b x) = flat u (a * b) x := by
  have h1 : ⟪u, flat u b x⟫ = ⟪u, x⟫ := by
    rw [flat, inner_add_right, inner_smul_right, inner_smul_right, inner_perp hu,
      real_inner_self_eq_norm_sq, hu]; ring
  have h2 : perp u (flat u b x) = b • perp u x := by
    rw [perp, h1, flat, add_sub_cancel_left]
  rw [flat, h1, h2, smul_smul, ← flat]

lemma flat_one (u x : V) : flat u 1 x = x := by rw [flat, perp, one_smul, add_sub_cancel]

/-- Flattening does not change the ambient isotopy class. -/
lemma ambientIsotopic_flat {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) (K : Set V) :
    AmbientIsotopic K (flat u ε '' K) := by
  let a : I → ℝ := fun s => (1 - s) + s * ε
  have ha : ∀ s, 0 < a s := fun s => by
    have h0 := s.2.1
    have h1 := s.2.2
    rcases eq_or_lt_of_le h0 with h | h
    · simp only [a, ← h]; norm_num
    · have := mul_pos h hε
      simp only [a]; linarith
  have hac : Continuous a := by fun_prop
  have hf : ∀ b : I → ℝ, Continuous b → Continuous fun p : I × V => (p.1, flat u (b p.1) p.2) := by
    intro b hb
    unfold flat perp
    fun_prop
  let H : (I × V) ≃ₜ (I × V) :=
    { toFun := fun p => (p.1, flat u (a p.1) p.2)
      invFun := fun p => (p.1, flat u (a p.1)⁻¹ p.2)
      left_inv := fun p => by simp only [flat_flat hu, inv_mul_cancel₀ (ha _).ne', flat_one]
      right_inv := fun p => by simp only [flat_flat hu, mul_inv_cancel₀ (ha _).ne', flat_one]
      continuous_toFun := hf a hac
      continuous_invFun := hf (fun s => (a s)⁻¹) (hac.inv₀ fun s => (ha s).ne') }
  refine ⟨H, fun _ => rfl, fun x => ?_, ?_⟩
  · change ((0 : I), flat u (a 0) x) = _
    have : a 0 = 1 := by simp [a]
    rw [this, flat_one]
  · refine Set.image_congr fun x _ => ?_
    change flat u (a 1) x = _
    have : a 1 = ε := by simp [a]
    rw [this]

/-! ### Smooth links -/

/-- **A smooth link**: finitely many smooth regular closed curves of period `1`, simple and pairwise
disjoint. -/
structure SmoothLink (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℝ V] where
  /-- the number of components -/
  m : ℕ
  /-- the components -/
  γ : Fin m → ℝ → V
  smooth : ∀ c, ContDiff ℝ ∞ (γ c)
  periodic : ∀ c, Function.Periodic (γ c) 1
  regular : ∀ c t, deriv (γ c) t ≠ 0
  injective : ∀ c c' s t, γ c s = γ c' t → c = c' ∧ ∃ n : ℤ, s = t + n

namespace SmoothLink

/-- The point set of the link. -/
def carrier (K : SmoothLink V) : Set V := ⋃ c, range (K.γ c)

/-- **The total curvature** `∫ κ ds`, summed over the components. -/
noncomputable def totalCurvature (K : SmoothLink V) : ℝ := ∑ c, curv (deriv (K.γ c))

/-- The direction `u` has only nondegenerate critical points on `K`. -/
def IsMorse (K : SmoothLink V) (u : V) : Prop := ∀ c, Morse (deriv (K.γ c)) u

/-- The number of local maxima of the height in the direction `u`. -/
noncomputable def maxima (K : SmoothLink V) (u : V) : ℕ := ∑ c, maxNum (deriv (K.γ c)) u

lemma contDiff_deriv (K : SmoothLink V) (c : Fin K.m) : ContDiff ℝ 1 (deriv (K.γ c)) := by
  have h : ContDiff ℝ 2 (K.γ c) := by exact_mod_cast contDiff_infty.1 (K.smooth c) 2
  exact ((contDiff_succ_iff_deriv (n := 1)).1 (by simpa using h)).2.2

lemma hasDerivAt_flat (K : SmoothLink V) (u : V) (ε : ℝ) (c : Fin K.m) (t : ℝ) :
    HasDerivAt (fun s => flat u ε (K.γ c s)) (flat u ε (deriv (K.γ c) t)) t := by
  have h : HasDerivAt (K.γ c) (deriv (K.γ c) t) t :=
    ((K.smooth c).differentiable (by simp) t).hasDerivAt
  have h1 : HasDerivAt (fun s => ⟪u, K.γ c s⟫) ⟪u, deriv (K.γ c) t⟫ t := by
    simpa using (hasDerivAt_const t u).inner ℝ h
  exact (h1.smul_const u).add ((h.sub (h1.smul_const u)).const_smul ε)

/-- The flattened link. -/
noncomputable def flatten (K : SmoothLink V) {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    SmoothLink V where
  m := K.m
  γ c t := flat u ε (K.γ c t)
  smooth c := by
    have h1 : ContDiff ℝ ∞ fun t => ⟪u, K.γ c t⟫ := contDiff_const.inner ℝ (K.smooth c)
    exact (h1.smul contDiff_const).add
      (contDiff_const.smul ((K.smooth c).sub (h1.smul contDiff_const)))
  periodic c t := by simp only [K.periodic c t]
  regular c t := by
    rw [(K.hasDerivAt_flat u ε c t).deriv]
    exact flat_ne_zero hu hε.ne' (K.regular c t)
  injective c c' s t h := by
    refine K.injective c c' s t ?_
    have := congrArg (flat u ε⁻¹) h
    simpa only [flat_flat hu, inv_mul_cancel₀ hε.ne', flat_one] using this

lemma carrier_flatten (K : SmoothLink V) {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    (K.flatten hu hε).carrier = flat u ε '' K.carrier := by
  rw [carrier, carrier, Set.image_iUnion]
  exact Set.iUnion_congr fun c => Set.range_comp (flat u ε) (K.γ c)

lemma totalCurvature_flatten (K : SmoothLink V) {u : V} (hu : ‖u‖ = 1) {ε : ℝ} (hε : 0 < ε) :
    (K.flatten hu hε).totalCurvature = ∑ c, curv fun t => flat u ε (deriv (K.γ c) t) := by
  refine Finset.sum_congr rfl fun c _ => ?_
  congr 1
  funext t
  exact (K.hasDerivAt_flat u ε c t).deriv

end SmoothLink

/-! ### The theorem -/

/-- The smooth links in the isotopy class of `L`. -/
def representatives (L : Set V) : Set (SmoothLink V) := {K | AmbientIsotopic L K.carrier}

/-- `L` is a tame link: it is ambient isotopic to a smooth one. -/
def IsTame (L : Set V) : Prop := (representatives L).Nonempty

/-- **The bridge number**: the least number of maxima of a height function on a link isotopic
to `L`, attained by some representative and direction. -/
def IsBridgeNumber (L : Set V) (b : ℕ) : Prop :=
  IsLeast {n | ∃ K ∈ representatives L, ∃ u, K.IsMorse u ∧ K.maxima u = n} b

theorem IsBridgeNumber.unique {L : Set V} {b c : ℕ} (hb : IsBridgeNumber L b)
    (hc : IsBridgeNumber L c) : b = c :=
  IsLeast.unique hb hc

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

lemma SmoothLink.ae_isMorse (K : SmoothLink V) : ∀ᵐ u ∂(volume : Measure V), K.IsMorse u :=
  ae_all_iff.2 fun c => ae_morse (K.contDiff_deriv c) (periodic_deriv (K.periodic c)) (K.regular c)

/-- A tame link has a bridge number. -/
theorem IsTame.exists_isBridgeNumber {L : Set V} (hL : IsTame L) : ∃ b, IsBridgeNumber L b := by
  obtain ⟨K, hK⟩ := hL
  obtain ⟨u, hu⟩ := K.ae_isMorse.exists
  exact ⟨_, Nat.sInf_mem ⟨_, K, hK, u, hu, rfl⟩, fun _ h => Nat.sInf_le h⟩

/-- **Milnor's lower bound**: every smooth representative has total curvature at least `2π b(L)`. -/
theorem two_pi_mul_bridgeNumber_le {L : Set V} {b : ℕ} (hb : IsBridgeNumber L b) {K : SmoothLink V}
    (hK : K ∈ representatives L) : 2 * Real.pi * b ≤ K.totalCurvature :=
  mul_le_sum_curv K.contDiff_deriv (fun c => periodic_deriv (K.periodic c)) K.regular _
    (Eventually.of_forall fun u hu => hb.2 ⟨K, hK, u, hu, rfl⟩)

/-- **Milnor's theorem.** For a tame link `L` in a finite-dimensional real inner product space, the
infimum of the total curvature over the smooth representatives of its isotopy class is `2π b(L)`. -/
theorem milnor_bridge {L : Set V} (hL : IsTame L) : ∃ b, IsBridgeNumber L b ∧
    IsGLB (SmoothLink.totalCurvature '' representatives L) (2 * Real.pi * b) := by
  obtain ⟨b, hbL⟩ := hL.exists_isBridgeNumber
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

/-- **Milnor's theorem in `ℝ³`**, as `prop:milnor-total-curvature-bridge` states it. -/
theorem milnor_bridge_three {L : Set (EuclideanSpace ℝ (Fin 3))} (hL : IsTame L) :
    ∃ b, IsBridgeNumber L b ∧
      IsGLB (SmoothLink.totalCurvature '' representatives L) (2 * Real.pi * b) :=
  milnor_bridge hL

end QOU.Transcendental.Knot.MilnorSmooth
