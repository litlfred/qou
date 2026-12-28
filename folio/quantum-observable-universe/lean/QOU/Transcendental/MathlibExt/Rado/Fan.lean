import QOU.Transcendental.MathlibExt.Rado.Triangulation
import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc

Bean `qou-0nr6`, issue #16026, step S3 of the Radó plan.

For `m ≥ 3` the closed unit disc in `ℂ` is triangulated as a fan: one centre vertex and `m`
boundary vertices `0, …, m − 1` on the unit circle, with triangles `{centre, k, k + 1}` (indices
mod `m`). The homeomorphism goes from the disc to the realization. In polar form
`z = ρ e^{iθ}` with `θ = (k + s)·2π/m` and `s ∈ [0, 1)`, it sends `z` to the point with
barycentric coordinates `1 − ρ` at the centre, `ρ(1 − s)` at `k` and `ρ s` at `k + 1`.
The boundary weights are tent functions of the angle, so the map is continuous on the whole disc.

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Finset

section SimplexMembership

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- A point lies in the closed simplex on `t` exactly when its coordinates are nonnegative, vanish
outside `t`, and sum to one. -/
theorem mem_simplex_iff (t : Finset V) (x : V → ℝ) :
    x ∈ simplex t ↔ (∀ v, 0 ≤ x v) ∧ (∀ v ∉ t, x v = 0) ∧ ∑ v, x v = 1 := by
  constructor
  · intro hx
    have hsub : simplex t ⊆
        {y : V → ℝ | (∀ v, 0 ≤ y v) ∧ (∀ v ∉ t, y v = 0) ∧ ∑ v, y v = 1} := by
      refine convexHull_min ?_ ?_
      · rintro _ ⟨v, hv, rfl⟩
        refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
        · simp only [vertexVec, Pi.single_apply]; split_ifs <;> norm_num
        · have : w ≠ v := fun h => hw (h ▸ hv)
          simp [vertexVec, Pi.single_apply, this]
        · simp [vertexVec]
      · intro y hy z hz a b ha hb hab
        refine ⟨fun w => ?_, fun w hw => ?_, ?_⟩
        · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
          exact add_nonneg (mul_nonneg ha (hy.1 w)) (mul_nonneg hb (hz.1 w))
        · simp [hy.2.1 w hw, hz.2.1 w hw]
        · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_add_distrib,
            ← Finset.mul_sum, hy.2.2, hz.2.2, mul_one, hab]
    exact hsub hx
  · rintro ⟨h0, hout, h1⟩
    have hsum : ∑ v ∈ t, x v = 1 := by
      rw [← h1, ← Finset.sum_subset (Finset.subset_univ t) (fun v _ hv => hout v hv)]
    have hx : x = ∑ v ∈ t, x v • vertexVec v := by
      funext w
      simp only [Finset.sum_apply, Pi.smul_apply, vertexVec, Pi.single_apply, smul_eq_mul,
        mul_ite, mul_one, mul_zero]
      rw [Finset.sum_ite_eq]
      split_ifs with hw
      · rfl
      · exact hout w hw
    rw [hx]
    exact (convex_convexHull ℝ _).sum_mem (fun v _ => h0 v) hsum
      (fun v hv => subset_convexHull ℝ _ ⟨v, hv, rfl⟩)

end SimplexMembership

namespace Fan

variable (m : ℕ)

/-- The angle `2π / m` of one sector. -/
noncomputable def α : ℝ := 2 * Real.pi / m

/-- The next boundary vertex, `k + 1 mod m`. -/
def succ {m : ℕ} (hm : 0 < m) (k : Fin m) : Fin m := ⟨(k.val + 1) % m, Nat.mod_lt _ hm⟩

/-- The tent weight of boundary vertex `v` at angle `θ`: one at the vertex's own angle, falling
linearly to zero one sector away. -/
noncomputable def wt {m : ℕ} (v : Fin m) (θ : Real.Angle) : ℝ :=
  max 0 (1 - ‖θ - (((v : ℕ) : ℝ) * α m : ℝ)‖ / α m)

variable {m}

theorem α_pos (hm : 0 < m) : 0 < α m := by
  unfold α; have : (0 : ℝ) < m := by exact_mod_cast hm
  positivity

/-- The norm of an angle that is a multiple of a sector, in sector units. -/
theorem norm_angle_mul (hm : 0 < m) (t : ℝ) :
    ‖(((t * α m : ℝ)) : Real.Angle)‖ = α m * |t - round (t / m) * m| := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have h := AddCircle.norm_eq (p := 2 * Real.pi) (x := t * α m)
  change ‖((t * α m : ℝ) : AddCircle (2 * Real.pi))‖ = _
  rw [h]
  have e1 : (2 * Real.pi)⁻¹ * (t * α m) = t / m := by
    unfold α; field_simp
  have e2 : t * α m - round (t / m) * (2 * Real.pi) = α m * (t - round (t / m) * m) := by
    unfold α; field_simp
  rw [e1, e2, abs_mul, abs_of_pos (α_pos hm)]

theorem round_div_eq (hm : 0 < m) {t : ℝ} (n : ℤ) (h1 : -((m : ℝ) / 2) ≤ t - n * m)
    (h2 : t - n * m < (m : ℝ) / 2) : round (t / m) = n := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  rw [round_eq, Int.floor_eq_iff]
  have e : t / m + 1 / 2 = n + ((t - n * m) / m + 1 / 2) := by field_simp; ring
  rw [e]
  have a1 : -(1 / 2 : ℝ) ≤ (t - n * m) / m := by
    rw [le_div_iff₀ hm']; linarith
  have a2 : (t - n * m) / m < 1 / 2 := by
    rw [div_lt_iff₀ hm']; linarith
  constructor <;> linarith

/-- The tent weight at an angle `(k + s)` sectors, as a plain real expression. -/
theorem wt_coe (hm : 0 < m) (v : Fin m) (t : ℝ) :
    wt v (((t * α m : ℝ)) : Real.Angle) =
      max 0 (1 - |(t - v) - round ((t - v) / m) * m|) := by
  unfold wt
  rw [← Real.Angle.coe_sub, ← sub_mul, norm_angle_mul hm,
    mul_div_cancel_left₀ _ (α_pos hm).ne']

theorem wt_self (hm : 3 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt k ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = 1 - s := by
  have hm0 : 0 < m := by omega
  have hm2 : (3 : ℝ) ≤ m := by exact_mod_cast hm
  rw [wt_coe hm0]
  have ht : ((k : ℕ) : ℝ) + s - (k : ℕ) = s := by ring
  rw [ht, round_div_eq hm0 0 (by push_cast; linarith) (by push_cast; linarith)]
  simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

theorem wt_succ (hm : 2 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt (succ (by omega) k) ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = s := by
  have hm0 : 0 < m := by omega
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  rw [wt_coe hm0]
  have hk := k.isLt
  by_cases hk1 : (k : ℕ) + 1 < m
  · have hv : ((succ hm0 k : ℕ) : ℝ) = (k : ℕ) + 1 := by
      simp only [succ, Nat.mod_eq_of_lt hk1]; push_cast; ring
    rw [hv]
    have ht : ((k : ℕ) : ℝ) + s - ((k : ℕ) + 1) = s - 1 := by ring
    rw [ht, round_div_eq hm0 0 (by push_cast; linarith) (by push_cast; linarith)]
    simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_nonpos (by linarith : s - 1 ≤ 0)]
    rw [max_eq_right (by linarith)]; ring
  · have hkm : (k : ℕ) + 1 = m := by omega
    have hv : ((succ hm0 k : ℕ) : ℝ) = 0 := by
      simp only [succ, hkm, Nat.mod_self]; simp
    have hkr : ((k : ℕ) : ℝ) = m - 1 := by
      have : ((k : ℕ) : ℝ) + 1 = m := by exact_mod_cast hkm
      linarith
    rw [hv, hkr]
    have ht : (m : ℝ) - 1 + s - 0 = s - 1 + 1 * m := by ring
    rw [ht, round_div_eq hm0 1 (by push_cast; linarith) (by push_cast; linarith)]
    have : s - 1 + 1 * (m : ℝ) - ((1 : ℤ) : ℝ) * m = s - 1 := by push_cast; ring
    rw [this, abs_of_nonpos (by linarith : s - 1 ≤ 0), max_eq_right (by linarith)]; ring

theorem wt_other (hm : 2 ≤ m) (k v : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1)
    (hvk : v ≠ k) (hvs : v ≠ succ (by omega) k) :
    wt v ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = 0 := by
  have hm0 : 0 < m := by omega
  rw [wt_coe hm0]
  apply max_eq_left
  set n := round ((((k : ℕ) : ℝ) + s - (v : ℕ)) / m)
  set D : ℤ := (k : ℕ) - (v : ℕ) - n * m with hD
  have hDr : ((k : ℕ) : ℝ) + s - (v : ℕ) - (n : ℝ) * m = (D : ℝ) + s := by
    rw [hD]; push_cast; ring
  rw [hDr]
  suffices hD2 : D ≥ 1 ∨ D ≤ -2 by
    rcases hD2 with h | h
    · have : (1 : ℝ) ≤ D := by exact_mod_cast h
      rw [abs_of_nonneg (by linarith)]; linarith
    · have : (D : ℝ) ≤ -2 := by exact_mod_cast h
      rw [abs_of_neg (by linarith)]; linarith
  have hk := k.isLt
  have hv := v.isLt
  have hN : n * (m : ℤ) = 0 ∨ n * (m : ℤ) ≥ m ∨ n * (m : ℤ) ≤ -m := by
    rcases lt_trichotomy n 0 with h | h | h
    · right; right; nlinarith
    · left; rw [h]; ring
    · right; left; nlinarith
  clear_value D n
  generalize n * (m : ℤ) = N at hD hN
  by_contra hcon
  push_neg at hcon
  have hvk' : (v : ℕ) ≠ (k : ℕ) := fun h => hvk (Fin.ext h)
  have hvs' : (v : ℕ) ≠ (succ hm0 k : ℕ) := fun h => hvs (Fin.ext h)
  simp only [succ] at hvs'
  by_cases hk1 : (k : ℕ) + 1 < m
  · rw [Nat.mod_eq_of_lt hk1] at hvs'
    rcases hN with h | h | h <;> omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self] at hvs'
    rcases hN with h | h | h <;> omega

theorem succ_ne_self (hm : 2 ≤ m) (k : Fin m) : succ (by omega) k ≠ k := by
  intro h
  have h' := congrArg Fin.val h
  simp only [succ] at h'
  have hk := k.isLt
  by_cases hk1 : (k : ℕ) + 1 < m
  · rw [Nat.mod_eq_of_lt hk1] at h'; omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self] at h'; omega

theorem succ_succ_ne_self (hm : 3 ≤ m) (k : Fin m) :
    succ (by omega) (succ (by omega) k) ≠ k := by
  intro h
  have h' := congrArg Fin.val h
  simp only [succ] at h'
  have hk := k.isLt
  have hm0 : 0 < m := by omega
  rcases Nat.lt_or_ge ((k : ℕ) + 1) m with hk1 | hk1
  · rw [Nat.mod_eq_of_lt hk1] at h'
    rcases Nat.lt_or_ge ((k : ℕ) + 1 + 1) m with hk2 | hk2
    · rw [Nat.mod_eq_of_lt hk2] at h'; omega
    · have : (k : ℕ) + 1 + 1 = m := by omega
      rw [this, Nat.mod_self] at h'; omega
  · have hkm : (k : ℕ) + 1 = m := by omega
    rw [hkm, Nat.mod_self, zero_add, Nat.mod_eq_of_lt (by omega)] at h'; omega

/-- The tent weights at a point `k + s` sectors round, `0 ≤ s ≤ 1`. -/
theorem wt_eq (hm : 3 ≤ m) (k v : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    wt v ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) =
      (if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0) := by
  by_cases hvk : v = k
  · subst hvk
    rw [if_pos rfl, if_neg (succ_ne_self (by omega) v).symm, wt_self hm v h0 h1, add_zero]
  · by_cases hvs : v = succ (by omega) k
    · subst hvs
      rw [if_neg hvk, if_pos rfl, wt_succ (by omega) k h0 h1, zero_add]
    · rw [if_neg hvk, if_neg hvs, wt_other (by omega) k v h0 h1 hvk hvs, add_zero]

theorem wt_nonneg (v : Fin m) (θ : Real.Angle) : 0 ≤ wt v θ := le_max_left _ _

theorem wt_le_one (hm : 0 < m) (v : Fin m) (θ : Real.Angle) : wt v θ ≤ 1 := by
  unfold wt
  refine max_le zero_le_one ?_
  have : 0 ≤ ‖θ - (((v : ℕ) : ℝ) * α m : ℝ)‖ / α m :=
    div_nonneg (norm_nonneg _) (α_pos hm).le
  linarith

theorem continuous_wt (v : Fin m) : Continuous (wt v) := by
  unfold wt; fun_prop

/-- Every angle lies `k + s` sectors round for some sector `k` and `0 ≤ s < 1`. -/
theorem sector_decomp (hm : 0 < m) (θ : ℝ) :
    ∃ k : Fin m, ∃ s : ℝ, 0 ≤ s ∧ s < 1 ∧
      (θ : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) := by
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  set a := toIcoMod Real.two_pi_pos 0 θ
  have ha := toIcoMod_mem_Ico Real.two_pi_pos 0 θ
  rw [zero_add] at ha
  set t := a / α m
  have ht0 : 0 ≤ t := div_nonneg ha.1 (α_pos hm).le
  have htm : t < m := by
    rw [div_lt_iff₀ (α_pos hm)]; unfold α; rw [mul_div_cancel₀ _ hm'.ne']; exact ha.2
  have hfl : ⌊t⌋₊ < m := by
    rw [Nat.floor_lt ht0]; exact htm
  refine ⟨⟨⌊t⌋₊, hfl⟩, t - ⌊t⌋₊, by linarith [Nat.floor_le ht0], by
    linarith [Nat.lt_floor_add_one t], ?_⟩
  simp only
  rw [add_sub_cancel, div_mul_cancel₀ _ (α_pos hm).ne']
  exact (Real.Angle.coe_toIcoMod θ 0).symm

variable (m)

/-- The fan face over sector `k`: the centre and the two boundary vertices `k`, `k + 1`. -/
def face (hm : 0 < m) (k : Fin m) : Finset (Option (Fin m)) :=
  {none, some k, some (succ hm k)}

/-- The fan: the `m` faces round the centre. -/
def faces (hm : 0 < m) : Finset (Finset (Option (Fin m))) :=
  Finset.univ.image (face m hm)

/-- The fan coordinates of a point of the plane: weight `1 - ‖z‖` on the centre and
`‖z‖ ·` (tent weight) on each boundary vertex. -/
noncomputable def ψ (z : ℂ) : Option (Fin m) → ℝ := fun o =>
  Option.elim o (1 - ‖z‖) (fun v => ‖z‖ * wt v (Complex.arg z : Real.Angle))

variable {m}

theorem continuous_ψ : Continuous (ψ m) := by
  refine continuous_pi fun o => ?_
  cases o with
  | none => exact continuous_const.sub continuous_norm
  | some v =>
    show Continuous fun z : ℂ => ‖z‖ * wt v (Complex.arg z : Real.Angle)
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z = 0
    · subst hz
      rw [ContinuousAt, norm_zero, zero_mul]
      refine squeeze_zero_norm' (Filter.Eventually.of_forall fun w => ?_) tendsto_norm_zero
      rw [Real.norm_eq_abs, abs_mul, abs_norm, abs_of_nonneg (wt_nonneg v _)]
      have hm : 0 < m := Fin.pos v
      exact mul_le_of_le_one_right (norm_nonneg _) (wt_le_one hm v _)
    · exact continuous_norm.continuousAt.mul
        ((continuous_wt v).continuousAt.comp (Complex.continuousAt_arg_coe_angle hz))

theorem ψ_none (z : ℂ) : ψ m z none = 1 - ‖z‖ := rfl

theorem ψ_some (hm : 3 ≤ m) {z : ℂ} {k : Fin m} {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1)
    (harg : (Complex.arg z : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle))
    (v : Fin m) :
    ψ m z (some v) =
      ‖z‖ * ((if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0)) := by
  show ‖z‖ * wt v (Complex.arg z : Real.Angle) = _
  rw [harg, wt_eq hm k v h0 h1]

theorem ψ_mem_simplex (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) {k : Fin m} {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s ≤ 1)
    (harg : (Complex.arg z : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle)) :
    ψ m z ∈ simplex (face m (by omega) k) := by
  rw [mem_simplex_iff]
  refine ⟨fun o => ?_, fun o ho => ?_, ?_⟩
  · cases o with
    | none => rw [ψ_none]; linarith
    | some v =>
      rw [ψ_some hm h0 h1 harg]
      refine mul_nonneg (norm_nonneg _) (add_nonneg ?_ ?_) <;> split_ifs <;> linarith
  · cases o with
    | none => exact absurd (by simp [face]) ho
    | some v =>
      rw [ψ_some hm h0 h1 harg]
      have hvk : v ≠ k := fun h => ho (by simp [face, h])
      have hvs : v ≠ succ (by omega) k := fun h => ho (by simp [face, h])
      rw [if_neg hvk, if_neg hvs]; ring
  · rw [Fintype.sum_option, ψ_none]
    simp_rw [ψ_some hm h0 h1 harg]
    rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.sum_ite_eq']
    simp only [Finset.mem_univ, if_true]
    ring

theorem ψ_mapsTo (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ψ m z ∈ realization (faces m (by omega)) := by
  obtain ⟨k, s, h0, h1, harg⟩ := sector_decomp (m := m) (by omega) (Complex.arg z)
  exact Set.mem_biUnion (Finset.mem_coe.2 (Finset.mem_image_of_mem _ (Finset.mem_univ k)))
    (ψ_mem_simplex hm hz h0 h1.le harg)

theorem ψ_injective (hm : 3 ≤ m) : Function.Injective (ψ m) := by
  intro z w h
  have hr : ‖z‖ = ‖w‖ := by
    have := congrFun h none; rw [ψ_none, ψ_none] at this; linarith
  by_cases hz0 : ‖z‖ = 0
  · have hz' : z = 0 := norm_eq_zero.1 hz0
    have hw' : w = 0 := norm_eq_zero.1 (hr ▸ hz0)
    rw [hz', hw']
  have hzpos : 0 < ‖z‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hz0)
  obtain ⟨k, s, h0, h1, hz⟩ := sector_decomp (m := m) (by omega) (Complex.arg z)
  obtain ⟨k', s', h0', h1', hw⟩ := sector_decomp (m := m) (by omega) (Complex.arg w)
  have E : ∀ v : Fin m, (if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0) =
      (if v = k' then 1 - s' else 0) + (if v = succ (by omega) k' then s' else 0) := by
    intro v
    have := congrFun h (some v)
    rw [ψ_some hm h0 h1.le hz, ψ_some hm h0' h1'.le hw, ← hr] at this
    exact mul_left_cancel₀ hz0 this
  have hkk : k = k' := by
    by_contra hne
    have Ek := E k
    rw [if_pos rfl, if_neg (succ_ne_self (by omega) k).symm, if_neg hne, add_zero,
      zero_add] at Ek
    by_cases hks : k = succ (by omega) k'
    · have Ek' := E k'
      rw [if_neg (Ne.symm hne), if_pos rfl, if_neg (succ_ne_self (by omega) k').symm,
        add_zero] at Ek'
      have : ¬ k' = succ (by omega) k := by
        intro h'; exact succ_succ_ne_self hm k' (by rw [← hks, ← h'])
      rw [if_neg this, zero_add] at Ek'
      linarith
    · rw [if_neg hks] at Ek; linarith
  subst hkk
  have Ek := E k
  have hn := (succ_ne_self (m := m) (by omega) k).symm
  rw [if_pos rfl, if_pos rfl, if_neg hn, if_neg hn] at Ek
  have hss : s = s' := by linarith
  subst hss
  exact Complex.ext_norm_arg hr (Complex.arg_coe_angle_eq_iff.1 (hz.trans hw.symm))

theorem ψ_surj (hm : 3 ≤ m) {x : Option (Fin m) → ℝ}
    (hx : x ∈ realization (faces m (by omega))) : ∃ z : ℂ, ‖z‖ ≤ 1 ∧ ψ m z = x := by
  have hm0 : 0 < m := by omega
  simp only [realization, Set.mem_iUnion] at hx
  obtain ⟨t, ht, hxt⟩ := hx
  obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
  rw [mem_simplex_iff] at hxt
  obtain ⟨hnn, hout, hsum⟩ := hxt
  have hsk := succ_ne_self (m := m) (by omega) k
  have hother : ∀ v, v ≠ k → v ≠ succ hm0 k → x (some v) = 0 := fun v h1 h2 =>
    hout _ (by simp [face, h1, h2])
  have hsum' : x none + x (some k) + x (some (succ hm0 k)) = 1 := by
    rw [Fintype.sum_option, Finset.sum_eq_add k (succ hm0 k) hsk.symm
      (fun v _ hv => hother v hv.1 hv.2) (by simp) (by simp)] at hsum
    linarith
  have hb := hnn (some k)
  have hc := hnn (some (succ hm0 k))
  have ha := hnn none
  by_cases hρ : x (some k) + x (some (succ hm0 k)) = 0
  · have hb0 : x (some k) = 0 := by linarith
    have hc0 : x (some (succ hm0 k)) = 0 := by linarith
    refine ⟨0, by simp, funext fun o => ?_⟩
    cases o with
    | none => rw [ψ_none, norm_zero]; linarith
    | some v =>
      show ‖(0 : ℂ)‖ * _ = _
      rw [norm_zero, zero_mul]
      by_cases hvk : v = k
      · rw [hvk, hb0]
      · by_cases hvs : v = succ hm0 k
        · rw [hvs, hc0]
        · rw [hother v hvk hvs]
  · set ρ := x (some k) + x (some (succ hm0 k)) with hρdef
    have hρpos : 0 < ρ := lt_of_le_of_ne (by linarith) (Ne.symm hρ)
    set s := x (some (succ hm0 k)) / ρ with hsdef
    have hs0 : 0 ≤ s := div_nonneg hc hρpos.le
    have hs1 : s ≤ 1 := by rw [hsdef, div_le_one hρpos]; linarith
    set θ : ℝ := ((k : ℕ) + s) * α m
    set z : ℂ := (ρ : ℂ) * Complex.exp (θ * Complex.I)
    have hnorm : ‖z‖ = ρ := by
      simp only [z, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
        Real.norm_eq_abs, abs_of_pos hρpos]
    have harg : (Complex.arg z : Real.Angle) = (θ : Real.Angle) := by
      simp only [z]
      rw [Complex.arg_real_mul _ hρpos, Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod]
    refine ⟨z, by rw [hnorm]; linarith, funext fun o => ?_⟩
    cases o with
    | none => rw [ψ_none, hnorm]; linarith
    | some v =>
      rw [ψ_some hm hs0 hs1 harg, hnorm]
      by_cases hvk : v = k
      · subst hvk
        rw [if_pos rfl, if_neg hsk.symm, add_zero, hsdef]
        field_simp
        ring
      · by_cases hvs : v = succ hm0 k
        · subst hvs
          rw [if_neg hvk, if_pos rfl, zero_add, hsdef]
          field_simp
        · rw [if_neg hvk, if_neg hvs, hother v hvk hvs]; ring

/-- The fan coordinates as a homeomorphism from the closed unit disc onto the fan. -/
noncomputable def discHomeo (hm : 3 ≤ m) :
    Metric.closedBall (0 : ℂ) 1 ≃ₜ realization (faces m (by omega)) :=
  haveI : CompactSpace (Metric.closedBall (0 : ℂ) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall 0 1)
  let f : Metric.closedBall (0 : ℂ) 1 → realization (faces m (by omega)) := fun z =>
    ⟨ψ m z, ψ_mapsTo hm (mem_closedBall_zero_iff.1 z.2)⟩
  have hf : Function.Bijective f := by
    refine ⟨fun z w h => Subtype.ext (ψ_injective hm (congrArg Subtype.val h)), fun x => ?_⟩
    obtain ⟨z, hz, hzx⟩ := ψ_surj hm x.2
    exact ⟨⟨z, by simpa using hz⟩, Subtype.ext hzx⟩
  Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
    (by
      apply Continuous.subtype_mk
      exact continuous_ψ.comp continuous_subtype_val)

theorem discHomeo_apply (hm : 3 ≤ m) (z : Metric.closedBall (0 : ℂ) 1) :
    (discHomeo hm z : Option (Fin m) → ℝ) = ψ m z := rfl

/-- The centre of the disc goes to the centre vertex. -/
theorem ψ_zero : ψ m 0 = vertexVec none := by
  funext o
  cases o with
  | none => simp [ψ_none, vertexVec]
  | some v => simp [ψ, vertexVec]

/-- The boundary point at angle `k` sectors goes to the boundary vertex `k`. -/
theorem ψ_vertex (hm : 3 ≤ m) (k : Fin m) :
    ψ m (Complex.exp ((((k : ℕ) : ℝ) * α m : ℝ) * Complex.I)) = vertexVec (some k) := by
  have harg : (Complex.arg (Complex.exp ((((k : ℕ) : ℝ) * α m : ℝ) * Complex.I)) :
      Real.Angle) = ((((k : ℕ) + 0) * α m : ℝ) : Real.Angle) := by
    rw [Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod, add_zero]
  funext o
  cases o with
  | none => rw [ψ_none, Complex.norm_exp_ofReal_mul_I]; simp [vertexVec]
  | some v =>
    rw [ψ_some hm le_rfl zero_le_one harg, Complex.norm_exp_ofReal_mul_I, one_mul]
    by_cases hv : v = k
    · subst hv
      rw [if_pos rfl, if_neg (succ_ne_self (m := m) (by omega) v).symm]
      simp [vertexVec]
    · rw [if_neg hv]
      simp [vertexVec, hv]

/-- The fan triangulation of the closed unit disc, with `m ≥ 3` boundary vertices. -/
noncomputable def discTriangulation (hm : 3 ≤ m) :
    FiniteTriangulation (Metric.closedBall (0 : ℂ) 1) where
  V := Option (Fin m)
  faces := faces m (by omega)
  card_face t ht := by
    obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 ht
    have hsk := succ_ne_self (m := m) (by omega) k
    rw [face, Finset.card_insert_of_notMem (by simp), Finset.card_pair (by simpa using hsk.symm)]
  vertex_mem v := by
    have hm0 : 0 < m := by omega
    cases v with
    | none => exact ⟨face m hm0 ⟨0, hm0⟩, Finset.mem_image_of_mem _ (Finset.mem_univ _),
        by simp [face]⟩
    | some k => exact ⟨face m hm0 k, Finset.mem_image_of_mem _ (Finset.mem_univ _),
        by simp [face]⟩
  homeo := (discHomeo hm).symm

end Fan

end MathlibExt.Rado
