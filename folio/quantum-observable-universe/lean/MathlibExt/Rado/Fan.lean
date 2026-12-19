import MathlibExt.Rado.Triangulation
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

theorem wt_self (hm : 2 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) :
    wt k ((((k : ℕ) + s) * α m : ℝ) : Real.Angle) = 1 - s := by
  have hm0 : 0 < m := by omega
  have hm2 : (2 : ℝ) ≤ m := by exact_mod_cast hm
  rw [wt_coe hm0]
  have ht : ((k : ℕ) : ℝ) + s - (k : ℕ) = s := by ring
  rw [ht, round_div_eq hm0 0 (by push_cast; linarith) (by push_cast; linarith)]
  simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_nonneg h0]
  exact max_eq_right (by linarith)

theorem wt_succ (hm : 2 ≤ m) (k : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) :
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
    simp only [Int.cast_zero, zero_mul, sub_zero, abs_of_neg (by linarith : s - 1 < 0)]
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
    rw [this, abs_of_neg (by linarith : s - 1 < 0), max_eq_right (by linarith)]; ring

theorem wt_other (hm : 2 ≤ m) (k v : Fin m) {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1)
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

end Fan

end MathlibExt.Rado
