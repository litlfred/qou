import MathlibExt.HomotopyLifting
import QOU.Transcendental.MathlibExt.FibrationExactness
import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Algebra.Ring.Real
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Unconditional Proof of `SerreCubePairBridge` & Serre-Fibration Exactness (`qou-fwah` §1, parent `08a2`)

Closes `SerreCubePairBridge` (`MathlibExt/HomotopyLifting.lean:210`) unconditionally (`0 sorry`,
`0` custom `axiom`s) for **every** continuous map `p : C(E, B)` via singularity-free radial projection
above the cube (Hatcher *Algebraic Topology* §4.2), together with homeomorphism invariance of
`HasHomotopyLiftingProperty` (`HasHomotopyLiftingProperty.of_homeomorph`) and automatic middle-spot
exactness `π_{n+1}(F, e) → π_{n+1}(E, e) → π_{n+1}(B, b)` for every `IsSerreFibration p`!

Placed inside `QOU/Transcendental/MathlibExt/` per the analytic/continuous boundary (`qou-dk7p`).

## Geometric Construction (`0` `0/0` singularities)

For nonempty finite `N`, write `Q := N → I` (`I = [0, 1]`). Rescaling time `t ∈ [0, 1]` to
`u = t / 2 ∈ [0, 1/2]` and cube coordinates `y_i ∈ [0, 1]` to `x_i = 2 y_i - 1 ∈ [-1, 1]`:
- Rays from the apex `(u = 2, x = 0)` intersect `u = 0` at `w_i = (2 / (2 - u)) x_i ∈ [-4/3, 4/3] ⊆ [-3/2, 3/2]`,
  encoded in `z ∈ Q` via `w_i = 3 z_i - 3/2`.
- Setting `M(z) := max(1, sup_{i ∈ N} |3 z_i - 3/2|) ∈ [1, 3/2]` gives entry height
  `u₀(z) := 2 - 2 / M(z) ∈ [0, 2/3]`, so **`1 - u₀(z) ≥ 1/3 > 0` everywhere on `Q`** (zero division-by-zero!).
- Defining `Ψ : C(I × Q, I × Q)` along each ray from `u₀(z)` to `1` and `Φ : C(I × Q, I × Q)` by
  `s(t, y) = (t/2 - u₀(z)) / (1 - u₀(z))`:
  1. `Ψ (Φ (t, y)) = (t, y)` identically on `I × Q`;
  2. At `s = 0`, either `M(z) = 1` (so `Ψ(0, z) = (0, y'(0, z))`) or `M(z) > 1` (so `y'(0, z) ∈ Cube.boundary N`,
     where `H` is stationary in `t`), hence `H(Ψ(0, z)) = p(f(y'(0, z)))` for **every** `z ∈ Q`;
  3. Lifting `H ∘ Ψ` from `f ∘ y'(0, ·)` via `HasHomotopyLiftingProperty p Q` and pulling back along
     `Φ` yields `H' := G' ∘ Φ : C(I × Q, E)` satisfying `p ∘ H' = H`, `H'(0, y) = f y`, and
     `H'(t, a) = f a` for all `a ∈ Cube.boundary N` (since `M(z(t, a)) = 2 / (2 - t/2)` forces
     `u₀(z(t, a)) = t/2`, hence `s(t, a) = 0`)!
-/

namespace QOU.Mathlib.HomotopyLifting

open unitInterval ContinuousMap Set QOU.Mathlib.FibrationExactness QOU.Mathlib.HomotopyGroupFunctor

/-! ## §1 — Space-Homeomorphism Invariance of `HasHomotopyLiftingProperty` (`qou-fwah` §1 prereq) -/

/-- `HasHomotopyLiftingProperty p Y` is invariant under homeomorphisms `e : Y' ≃ₜ Y`. -/
theorem HasHomotopyLiftingProperty.of_homeomorph
    {E B Y Y' : Type*} [TopologicalSpace E] [TopologicalSpace B]
    [TopologicalSpace Y] [TopologicalSpace Y']
    {p : C(E, B)} (hp : HasHomotopyLiftingProperty p Y) (e : Y' ≃ₜ Y) :
    HasHomotopyLiftingProperty p Y' := by
  intro H f hf
  let eMap : C(Y', Y) := ⟨e, e.continuous⟩
  let eInvMap : C(Y, Y') := ⟨e.symm, e.symm.continuous⟩
  let id_eInv : C(I × Y, I × Y') :=
    ContinuousMap.prodMap (ContinuousMap.id I) eInvMap
  let id_e : C(I × Y', I × Y) :=
    ContinuousMap.prodMap (ContinuousMap.id I) eMap
  obtain ⟨K, hpK, hK0⟩ := hp (H.comp id_eInv) (f.comp eInvMap) (fun y => by
    simpa [id_eInv, eInvMap] using hf (e.symm y))
  refine ⟨K.comp id_e, fun z => ?_, fun y' => ?_⟩
  · rcases z with ⟨t, y'⟩
    have hz := hpK (id_e (t, y'))
    simpa [id_e, id_eInv, eMap, eInvMap] using hz
  · have hy := hK0 (e y')
    simpa [id_e, eMap, eInvMap] using hy

/-! ## §2 — Singularity-Free Radial Projection & Proof of `SerreCubePairBridge` -/

section RadialCubeRetraction

variable {N : Type*}

/-- Rescaled coordinate `w_i(z) = 3 z_i - 3/2 ∈ [-3/2, 3/2]` for `z : N → I`. -/
noncomputable def wCoord (z : N → I) (i : N) : ℝ :=
  3 * (z i : ℝ) - 3 / 2

theorem continuous_wCoord (i : N) : Continuous (fun z : N → I => wCoord z i) := by
  unfold wCoord
  fun_prop

variable [Fintype N] [Nonempty N]

/-- Clamped `ℓ_∞` norm `M(z) = max(1, sup_{i ∈ N} |3 z_i - 3/2|) ∈ [1, 3/2]`. -/
noncomputable def rayNorm (z : N → I) : ℝ :=
  max 1 (Finset.univ.sup' Finset.univ_nonempty (fun i : N => |wCoord z i|))

theorem continuous_rayNorm : Continuous (rayNorm (N := N)) := by
  unfold rayNorm
  refine continuous_const.max ?_
  exact Continuous.finset_sup'_apply _ fun i _ => (continuous_wCoord i).abs

theorem one_le_rayNorm (z : N → I) : 1 ≤ rayNorm z :=
  le_max_left _ _

theorem rayNorm_pos (z : N → I) : 0 < rayNorm z :=
  lt_of_lt_of_le zero_lt_one (one_le_rayNorm z)

theorem abs_wCoord_le_rayNorm (z : N → I) (i : N) : |wCoord z i| ≤ rayNorm z :=
  le_trans (Finset.le_sup' (fun j : N => |wCoord z j|) (Finset.mem_univ i)) (le_max_right _ _)

theorem rayNorm_le_three_halves (z : N → I) : rayNorm z ≤ 3 / 2 := by
  unfold rayNorm
  refine max_le (by norm_num) (Finset.sup'_le _ _ fun i _ => ?_)
  unfold wCoord
  have h0 : (0 : ℝ) ≤ (z i : ℝ) := (z i).2.1
  have h1 : (z i : ℝ) ≤ 1 := (z i).2.2
  rw [abs_le]
  constructor <;> linarith

/-- Entry height `u₀(z) = 2 - 2 / M(z) ∈ [0, 2/3]` along ray `z`. -/
noncomputable def rayStart (z : N → I) : ℝ :=
  2 - 2 / rayNorm z

theorem continuous_rayStart : Continuous (rayStart (N := N)) := by
  unfold rayStart
  exact continuous_const.sub (continuous_const.div continuous_rayNorm fun z => (rayNorm_pos z).ne')

theorem rayStart_nonneg (z : N → I) : 0 ≤ rayStart z := by
  unfold rayStart
  have hM : 1 ≤ rayNorm z := one_le_rayNorm z
  have hdiv : 2 / rayNorm z ≤ 2 := by
    rw [div_le_iff₀ (rayNorm_pos z)]
    linarith
  linarith

theorem rayStart_le_two_thirds (z : N → I) : rayStart z ≤ 2 / 3 := by
  unfold rayStart
  have hM : rayNorm z ≤ 3 / 2 := rayNorm_le_three_halves z
  have hpos : 0 < rayNorm z := rayNorm_pos z
  have hdiv : 4 / 3 ≤ 2 / rayNorm z := by
    rw [le_div_iff₀ hpos]
    linarith
  linarith

theorem one_sub_rayStart_pos (z : N → I) : 0 < 1 - rayStart z := by
  linarith [rayStart_le_two_thirds z]

/-- Interpolated ray parameter `u(s, z) = (1 - s) u₀(z) + s ∈ [u₀(z), 1] ⊆ [0, 1]`. -/
noncomputable def rayU (sz : I × (N → I)) : ℝ :=
  (1 - (sz.1 : ℝ)) * rayStart sz.2 + (sz.1 : ℝ)

theorem continuous_rayU : Continuous (rayU (N := N)) := by
  unfold rayU
  have hs : Continuous (fun sz : I × (N → I) => (sz.1 : ℝ)) := continuous_subtype_val.comp continuous_fst
  exact (continuous_const.sub hs).mul (continuous_rayStart.comp continuous_snd) |>.add hs

theorem rayStart_le_rayU (sz : I × (N → I)) : rayStart sz.2 ≤ rayU sz := by
  unfold rayU
  have hs0 : (0 : ℝ) ≤ (sz.1 : ℝ) := sz.1.2.1
  have hu1 : rayStart sz.2 ≤ 1 := by linarith [rayStart_le_two_thirds sz.2]
  nlinarith

theorem rayU_nonneg (sz : I × (N → I)) : 0 ≤ rayU sz :=
  le_trans (rayStart_nonneg sz.2) (rayStart_le_rayU sz)

theorem rayU_le_one (sz : I × (N → I)) : rayU sz ≤ 1 := by
  unfold rayU
  have hs0 : (0 : ℝ) ≤ (sz.1 : ℝ) := sz.1.2.1
  have hs1 : (sz.1 : ℝ) ≤ 1 := sz.1.2.2
  have hu1 : rayStart sz.2 ≤ 1 := by linarith [rayStart_le_two_thirds sz.2]
  nlinarith

/-- Time component `t'(s, z) = min(1, 2 * u(s, z)) ∈ I`. -/
noncomputable def psiTime (sz : I × (N → I)) : I :=
  ⟨min 1 (2 * rayU sz),
    le_min zero_le_one (by linarith [rayU_nonneg sz]),
    min_le_left 1 _⟩

theorem half_two_sub_rayU_abs_mul_le_one (sz : I × (N → I)) (i : N) :
    |((2 - rayU sz) / 2) * wCoord sz.2 i| ≤ 1 := by
  have hM_pos : 0 < rayNorm sz.2 := rayNorm_pos sz.2
  have hu_ge : 2 - 2 / rayNorm sz.2 ≤ rayU sz := rayStart_le_rayU sz
  have hu_le1 : rayU sz ≤ 1 := rayU_le_one sz
  have hfac_nonneg : 0 ≤ (2 - rayU sz) / 2 := by linarith
  have h2div : (2 : ℝ) / rayNorm sz.2 = 2 * (1 / rayNorm sz.2) := by ring
  have hfac_le : (2 - rayU sz) / 2 ≤ 1 / rayNorm sz.2 := by linarith
  rw [abs_mul, abs_of_nonneg hfac_nonneg]
  calc ((2 - rayU sz) / 2) * |wCoord sz.2 i|
      ≤ (1 / rayNorm sz.2) * rayNorm sz.2 :=
        mul_le_mul hfac_le (abs_wCoord_le_rayNorm sz.2 i) (abs_nonneg _) (by positivity)
    _ = 1 := one_div_mul_cancel hM_pos.ne'

/-- Spatial component `y'(s, z)_i = (((2 - u(s, z)) / 2) * w_i(z) + 1) / 2 ∈ I`. -/
noncomputable def psiSpace (sz : I × (N → I)) (i : N) : I :=
  ⟨(((2 - rayU sz) / 2) * wCoord sz.2 i + 1) / 2,
    by linarith [(abs_le.mp (half_two_sub_rayU_abs_mul_le_one sz i)).1],
    by linarith [(abs_le.mp (half_two_sub_rayU_abs_mul_le_one sz i)).2]⟩

/-- Forward map `Ψ : C(I × (N → I), I × (N → I))`. -/
noncomputable def cubePsi : C(I × (N → I), I × (N → I)) where
  toFun sz := (psiTime sz, psiSpace sz)
  continuous_toFun := by
    refine Continuous.prodMk ?_ ?_
    · unfold psiTime
      exact Continuous.subtype_mk (continuous_const.min (continuous_const.mul continuous_rayU)) _
    · refine continuous_pi fun i => ?_
      unfold psiSpace
      have hw : Continuous (fun sz : I × (N → I) => wCoord sz.2 i) :=
        (continuous_wCoord i).comp continuous_snd
      exact Continuous.subtype_mk
        ((((continuous_const.sub continuous_rayU).div_const 2).mul hw |>.add continuous_const).div_const 2) _

@[simp] theorem cubePsi_apply (sz : I × (N → I)) :
    cubePsi sz = (psiTime sz, psiSpace sz) := rfl

/-- At `s = 0`, either `psiTime (0, z) = 0` OR `psiSpace (0, z) ∈ Cube.boundary N`. -/
theorem cubePsi_zero_dichotomy (z : N → I) :
    psiTime (0, z) = 0 ∨ psiSpace (0, z) ∈ Cube.boundary N := by
  have hu0 : rayU (0, z) = rayStart z := by
    unfold rayU; simp
  by_cases hsup : Finset.univ.sup' Finset.univ_nonempty (fun i : N => |wCoord z i|) ≤ 1
  · left
    apply Subtype.ext
    have hM1 : rayNorm z = 1 := max_eq_left hsup
    have hrs0 : rayStart z = 0 := by unfold rayStart; rw [hM1]; norm_num
    simp [psiTime, hu0, hrs0]
  · right
    push_neg at hsup
    have hM_eq : rayNorm z = Finset.univ.sup' Finset.univ_nonempty (fun i : N => |wCoord z i|) :=
      max_eq_right (le_of_lt hsup)
    -- Since Finset.univ is nonempty and finite, sup' is attained at some i₀!
    obtain ⟨i₀, _, hi₀_eq⟩ :=
      Finset.exists_mem_eq_sup' Finset.univ_nonempty (fun i : N => |wCoord z i|)
    have hM_i0 : rayNorm z = |wCoord z i₀| := hM_eq.trans hi₀_eq
    have hM_pos : 0 < rayNorm z := rayNorm_pos z
    have hfac : (2 - rayU (0, z)) / 2 = 1 / rayNorm z := by
      rw [hu0]; unfold rayStart; ring
    refine ⟨i₀, ?_⟩
    rcases le_or_gt 0 (wCoord z i₀) with hnonneg | hneg
    · right
      apply Subtype.ext
      have hw_eq : wCoord z i₀ = rayNorm z := by rw [hM_i0, abs_of_nonneg hnonneg]
      show (((2 - rayU (0, z)) / 2) * wCoord z i₀ + 1) / 2 = 1
      rw [hfac, hw_eq, one_div_mul_cancel hM_pos.ne']
      norm_num
    · left
      apply Subtype.ext
      have hw_eq : wCoord z i₀ = -rayNorm z := by
        have ha : |wCoord z i₀| = -wCoord z i₀ := abs_of_neg hneg
        linarith
      show (((2 - rayU (0, z)) / 2) * wCoord z i₀ + 1) / 2 = 0
      rw [hfac, hw_eq]
      have hc : (1 / rayNorm z) * (-rayNorm z) = -1 := by
        field_simp [hM_pos.ne']
      rw [hc]
      norm_num

/-- Inverse ray-coordinate `z(t, y)_i = ((4 / (4 - t)) * (2 y_i - 1) + 3/2) / 3 ∈ I`. -/
noncomputable def phiSpace (ty : I × (N → I)) (i : N) : I :=
  ⟨((4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1) + 3 / 2) / 3, by
    have ht0 : (0 : ℝ) ≤ (ty.1 : ℝ) := ty.1.2.1
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have hy0 : (0 : ℝ) ≤ (ty.2 i : ℝ) := (ty.2 i).2.1
    have hy1 : (ty.2 i : ℝ) ≤ 1 := (ty.2 i).2.2
    have hden : (3 : ℝ) ≤ 4 - (ty.1 : ℝ) := by linarith
    have hfac_pos : 0 < 4 / (4 - (ty.1 : ℝ)) := by positivity
    have hfac_le : 4 / (4 - (ty.1 : ℝ)) ≤ 4 / 3 := by
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      linarith
    have habs_x : |2 * (ty.2 i : ℝ) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hprod : |(4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1)| ≤ 4 / 3 := by
      rw [abs_mul, abs_of_pos hfac_pos]
      calc (4 / (4 - (ty.1 : ℝ))) * |2 * (ty.2 i : ℝ) - 1|
          ≤ (4 / 3) * 1 := mul_le_mul hfac_le habs_x (abs_nonneg _) (by positivity)
        _ = 4 / 3 := mul_one _
    linarith [(abs_le.mp hprod).1],
  by
    have ht0 : (0 : ℝ) ≤ (ty.1 : ℝ) := ty.1.2.1
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have hy0 : (0 : ℝ) ≤ (ty.2 i : ℝ) := (ty.2 i).2.1
    have hy1 : (ty.2 i : ℝ) ≤ 1 := (ty.2 i).2.2
    have hden : (3 : ℝ) ≤ 4 - (ty.1 : ℝ) := by linarith
    have hfac_pos : 0 < 4 / (4 - (ty.1 : ℝ)) := by positivity
    have hfac_le : 4 / (4 - (ty.1 : ℝ)) ≤ 4 / 3 := by
      rw [div_le_div_iff₀ (by linarith) (by norm_num)]
      linarith
    have habs_x : |2 * (ty.2 i : ℝ) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
    have hprod : |(4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1)| ≤ 4 / 3 := by
      rw [abs_mul, abs_of_pos hfac_pos]
      calc (4 / (4 - (ty.1 : ℝ))) * |2 * (ty.2 i : ℝ) - 1|
          ≤ (4 / 3) * 1 := mul_le_mul hfac_le habs_x (abs_nonneg _) (by positivity)
        _ = 4 / 3 := mul_one _
    linarith [(abs_le.mp hprod).2]⟩

omit [Fintype N] [Nonempty N] in
theorem wCoord_phiSpace (ty : I × (N → I)) (i : N) :
    wCoord (phiSpace ty) i = (4 / (4 - (ty.1 : ℝ))) * (2 * (ty.2 i : ℝ) - 1) := by
  unfold wCoord phiSpace
  dsimp only
  ring

theorem rayStart_phiSpace_le_half_time (ty : I × (N → I)) :
    rayStart (phiSpace ty) ≤ (ty.1 : ℝ) / 2 := by
  have ht0 : (0 : ℝ) ≤ (ty.1 : ℝ) := ty.1.2.1
  have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
  have hden_pos : 0 < 4 - (ty.1 : ℝ) := by linarith
  have hM_le : rayNorm (phiSpace ty) ≤ 4 / (4 - (ty.1 : ℝ)) := by
    unfold rayNorm
    refine max_le ?_ (Finset.sup'_le _ _ fun i _ => ?_)
    · rw [le_div_iff₀ hden_pos]; linarith
    · rw [wCoord_phiSpace, abs_mul, abs_of_pos (by positivity)]
      have hy0 : (0 : ℝ) ≤ (ty.2 i : ℝ) := (ty.2 i).2.1
      have hy1 : (ty.2 i : ℝ) ≤ 1 := (ty.2 i).2.2
      have hx : |2 * (ty.2 i : ℝ) - 1| ≤ 1 := abs_le.mpr ⟨by linarith, by linarith⟩
      calc (4 / (4 - (ty.1 : ℝ))) * |2 * (ty.2 i : ℝ) - 1|
          ≤ (4 / (4 - (ty.1 : ℝ))) * 1 := mul_le_mul_of_nonneg_left hx (by positivity)
        _ = 4 / (4 - (ty.1 : ℝ)) := mul_one _
  unfold rayStart
  have hM_pos : 0 < rayNorm (phiSpace ty) := rayNorm_pos _
  have hdiv_ge : (4 - (ty.1 : ℝ)) / 2 ≤ 2 / rayNorm (phiSpace ty) := by
    rw [le_div_iff₀ hM_pos]
    have hmul := mul_le_mul_of_nonneg_left hM_le (show (0 : ℝ) ≤ (4 - (ty.1 : ℝ)) / 2 by positivity)
    have hrhs : ((4 - (ty.1 : ℝ)) / 2) * (4 / (4 - (ty.1 : ℝ))) = 2 := by
      field_simp [hden_pos.ne']
      ring
    linarith
  linarith

/-- Inverse ray-time `s(t, y) = (t/2 - u₀(phiSpace (t, y))) / (1 - u₀(phiSpace (t, y))) ∈ I`. -/
noncomputable def phiTime (ty : I × (N → I)) : I :=
  ⟨((ty.1 : ℝ) / 2 - rayStart (phiSpace ty)) / (1 - rayStart (phiSpace ty)),
    div_nonneg (sub_nonneg.mpr (rayStart_phiSpace_le_half_time ty))
      (one_sub_rayStart_pos _).le,
    by
      rw [div_le_one (one_sub_rayStart_pos _)]
      have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
      linarith⟩

/-- Section map `Φ : C(I × (N → I), I × (N → I))` satisfying `Ψ ∘ Φ = id`. -/
noncomputable def cubePhi : C(I × (N → I), I × (N → I)) where
  toFun ty := (phiTime ty, phiSpace ty)
  continuous_toFun := by
    have hphiSpace : Continuous (phiSpace (N := N)) := by
      refine continuous_pi fun i => ?_
      unfold phiSpace
      have ht : Continuous (fun ty : I × (N → I) => (ty.1 : ℝ)) :=
        continuous_subtype_val.comp continuous_fst
      have hy : Continuous (fun ty : I × (N → I) => (ty.2 i : ℝ)) :=
        continuous_subtype_val.comp ((continuous_apply i).comp continuous_snd)
      have hden : Continuous (fun ty : I × (N → I) => 4 - (ty.1 : ℝ)) :=
        continuous_const.sub ht
      have hden_ne : ∀ ty : I × (N → I), 4 - (ty.1 : ℝ) ≠ 0 := fun ty => by
        linarith [ty.1.2.2]
      exact Continuous.subtype_mk
        ((((continuous_const.div hden hden_ne).mul ((continuous_const.mul hy).sub continuous_const)).add
          continuous_const).div_const 3) _
    refine Continuous.prodMk ?_ hphiSpace
    unfold phiTime
    have ht : Continuous (fun ty : I × (N → I) => (ty.1 : ℝ)) :=
      continuous_subtype_val.comp continuous_fst
    have hrs : Continuous (fun ty : I × (N → I) => rayStart (phiSpace ty)) :=
      continuous_rayStart.comp hphiSpace
    exact Continuous.subtype_mk
      (((ht.div_const 2).sub hrs).div (continuous_const.sub hrs) fun ty =>
        (one_sub_rayStart_pos (phiSpace ty)).ne') _

@[simp] theorem cubePhi_apply (ty : I × (N → I)) :
    cubePhi ty = (phiTime ty, phiSpace ty) := rfl

/-- **Right-Inverse Identity `Ψ (Φ (t, y)) = (t, y)` everywhere on `I × (N → I)`:** -/
theorem cubePsi_comp_cubePhi (ty : I × (N → I)) :
    cubePsi (cubePhi ty) = ty := by
  have h1sub_ne : 1 - rayStart (phiSpace ty) ≠ 0 :=
    (one_sub_rayStart_pos (phiSpace ty)).ne'
  have hu_eq : rayU (cubePhi ty) = (ty.1 : ℝ) / 2 := by
    simp only [rayU, cubePhi_apply, phiTime]
    field_simp [h1sub_ne]
    ring
  apply Prod.ext
  · apply Subtype.ext
    show min 1 (2 * rayU (cubePhi ty)) = (ty.1 : ℝ)
    rw [hu_eq]
    have ht1 : (ty.1 : ℝ) ≤ 1 := ty.1.2.2
    have h2 : 2 * ((ty.1 : ℝ) / 2) = (ty.1 : ℝ) := by ring
    rw [h2, min_eq_right ht1]
  · funext i
    apply Subtype.ext
    show (((2 - rayU (cubePhi ty)) / 2) * wCoord (phiSpace ty) i + 1) / 2 = (ty.2 i : ℝ)
    rw [hu_eq, wCoord_phiSpace]
    have hden_ne : 4 - (ty.1 : ℝ) ≠ 0 := by linarith [ty.1.2.2]
    field_simp [hden_ne]
    ring

/-- At `t = 0`, `phiTime (0, y) = 0`. -/
theorem phiTime_zero (y : N → I) : phiTime (0, y) = 0 := by
  apply Subtype.ext
  have hle : rayStart (phiSpace (0, y)) ≤ 0 := by
    simpa using rayStart_phiSpace_le_half_time (0, y)
  have hrs0 : rayStart (phiSpace (0, y)) = 0 :=
    le_antisymm hle (rayStart_nonneg _)
  simp [phiTime, hrs0]

/-- On `a ∈ Cube.boundary N`, `phiTime (t, a) = 0` for every `t : I`. -/
theorem phiTime_boundary (t : I) {a : N → I} (ha : a ∈ Cube.boundary N) :
    phiTime (t, a) = 0 := by
  obtain ⟨i₀, hi₀⟩ := ha
  have hx_abs : |2 * (a i₀ : ℝ) - 1| = 1 := by
    rcases hi₀ with h0 | h1
    · rw [h0]; norm_num
    · rw [h1]; norm_num
  have hden_pos : 0 < 4 - (t : ℝ) := by linarith [t.2.2]
  have hw_i0 : |wCoord (phiSpace (t, a)) i₀| = 4 / (4 - (t : ℝ)) := by
    rw [wCoord_phiSpace, abs_mul, abs_of_pos (by positivity), hx_abs, mul_one]
  have hM_ge : 4 / (4 - (t : ℝ)) ≤ rayNorm (phiSpace (t, a)) := by
    rw [← hw_i0]
    exact abs_wCoord_le_rayNorm (phiSpace (t, a)) i₀
  have hrs_ge : (t : ℝ) / 2 ≤ rayStart (phiSpace (t, a)) := by
    unfold rayStart
    have hM_pos : 0 < rayNorm (phiSpace (t, a)) := rayNorm_pos _
    have hdiv_le : 2 / rayNorm (phiSpace (t, a)) ≤ (4 - (t : ℝ)) / 2 := by
      rw [div_le_iff₀ hM_pos]
      have hmul := mul_le_mul_of_nonneg_right hM_ge (show (0 : ℝ) ≤ (4 - (t : ℝ)) / 2 by positivity)
      have hlhs : (4 / (4 - (t : ℝ))) * ((4 - (t : ℝ)) / 2) = 2 := by
        field_simp [hden_pos.ne']
        ring
      linarith
    linarith
  have hrs_eq : rayStart (phiSpace (t, a)) = (t : ℝ) / 2 :=
    le_antisymm (rayStart_phiSpace_le_half_time (t, a)) hrs_ge
  apply Subtype.ext
  simp [phiTime, hrs_eq]

end RadialCubeRetraction

/-- **Unconditional Closure of `SerreCubePairBridge` (`qou-fwah` §1, `0 sorry`):**
For **every** continuous map `p : C(E, B)`, the plain homotopy lifting property against a finite cube
`N → I` implies the stationary relative homotopy lifting property against `(N → I, Cube.boundary N)`. -/
theorem serreCubePairBridge {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
    (p : C(E, B)) : SerreCubePairBridge p := by
  intro N _ _ hp H f hf hstat
  by_cases hN : Nonempty N
  · haveI : Nonempty N := hN
    let psi0Space : C(N → I, N → I) :=
      (ContinuousMap.snd.comp cubePsi).comp (ContinuousMap.prodMk (ContinuousMap.const (N → I) 0) (ContinuousMap.id _))
    let f₀ : C(N → I, E) := f.comp psi0Space
    have hf₀ : ∀ z : N → I, p (f₀ z) = (H.comp cubePsi) (0, z) := by
      intro z
      have h0 : p (f₀ z) = H (0, psiSpace (0, z)) := hf (psiSpace (0, z))
      rcases cubePsi_zero_dichotomy z with ht0 | hbdry
      · simp only [ContinuousMap.comp_apply, cubePsi_apply]
        rw [ht0, h0]
      · simp only [ContinuousMap.comp_apply, cubePsi_apply]
        rw [hstat (psiTime (0, z)) (psiSpace (0, z)) hbdry, h0]
    obtain ⟨G', hpG', hG'0⟩ := hp (H.comp cubePsi) f₀ hf₀
    refine ⟨G'.comp cubePhi, fun ty => ?_, fun y => ?_, fun t a ha => ?_⟩
    · simp only [ContinuousMap.comp_apply]
      rw [hpG' (cubePhi ty), ContinuousMap.comp_apply, cubePsi_comp_cubePhi]
    · have h0 : cubePhi (0, y) = (0, phiSpace (0, y)) := Prod.ext (phiTime_zero y) rfl
      have hpsi : psiSpace (0, phiSpace (0, y)) = y := by
        have hcomp := cubePsi_comp_cubePhi (0, y)
        rw [h0] at hcomp
        exact congrArg Prod.snd hcomp
      simp only [ContinuousMap.comp_apply]
      rw [h0, hG'0 (phiSpace (0, y))]
      simpa [f₀, psi0Space] using congrArg f hpsi
    · have ht0 : cubePhi (t, a) = (0, phiSpace (t, a)) := Prod.ext (phiTime_boundary t ha) rfl
      have hpsi : psiSpace (0, phiSpace (t, a)) = a := by
        have hcomp := cubePsi_comp_cubePhi (t, a)
        rw [ht0] at hcomp
        exact congrArg Prod.snd hcomp
      simp only [ContinuousMap.comp_apply]
      rw [ht0, hG'0 (phiSpace (t, a))]
      simpa [f₀, psi0Space] using congrArg f hpsi
  · haveI : IsEmpty N := not_nonempty_iff.mp hN
    have hemp : Cube.boundary N = ∅ := by
      ext y
      simp only [Cube.boundary, mem_setOf_eq, mem_empty_iff_false, iff_false]
      rintro ⟨i, _⟩
      exact isEmptyElim i
    rw [hemp] at hstat ⊢
    exact (hasHomotopyLiftingPropertyRel_empty p (N → I)).mpr hp H f hf hstat

/-! ## §3 — Automatic Middle-Spot Homotopy Exactness for Every `IsSerreFibration` -/

/-- **Serre-Fibration Exactness at `π_{n+1}(E, e)` (`range = ker`, `0 sorry`):**
Combines `serreCubePairBridge` with `FibrationExactness.pi_range_eq_ker`, eliminating the manual
`HasHomotopyLiftingPropertyRel` hypothesis for every `IsSerreFibration p`! -/
theorem IsSerreFibration.pi_range_eq_ker
    {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
    {p : C(E, B)} (hserre : IsSerreFibration p)
    {e : E} {b : B} (he : p e = b) (n : ℕ) :
    (homotopyGroupHom (N := Fin (n + 1)) (x := (⟨e, he⟩ : Fibre p b)) (y := e)
        (fibreIncl p b) rfl).range =
      (homotopyGroupHom (N := Fin (n + 1)) p he).ker :=
  QOU.Mathlib.FibrationExactness.pi_range_eq_ker p he
    (serreCubePairBridge p (Fin (n + 1)) (hserre (n + 1)))

end QOU.Mathlib.HomotopyLifting
