import Mathlib.NumberTheory.EulerProduct.Basic
import Mathlib.Topology.MetricSpace.ProperSpace
import QOU.Transcendental.MathlibExt.BostConnes.Periodic

/-!
# A scaling state for every `β > 0`

The state `A_N h = Σ n^(-β) h(n) / Σ n^(-β)`, the sums over the numbers with all prime factors below `N`, satisfies
the scaling condition for every `n < N`. A limit along an ultrafilter satisfies all of them
(`exists_scaling_state`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per Filter Topology
open scoped ComplexOrder

/-- `n ↦ n^(-β)`. -/
noncomputable def pw (β : ℝ) : ℕ →*₀ ℝ where
  map_zero' := if_pos rfl
  toFun n := if n = 0 then 0 else (n : ℝ) ^ (-β)
  map_one' := by simp
  map_mul' m n := by
    rcases eq_or_ne m 0 with rfl | hm
    · simp
    rcases eq_or_ne n 0 with rfl | hn
    · simp
    rw [if_neg hm, if_neg hn, if_neg (Nat.mul_ne_zero hm hn), Nat.cast_mul,
      Real.mul_rpow (Nat.cast_nonneg _) (Nat.cast_nonneg _)]

theorem pw_apply {β : ℝ} {n : ℕ} (hn : 0 < n) : pw β n = (n : ℝ) ^ (-β) := if_neg hn.ne'

theorem pw_pos {β : ℝ} {n : ℕ} (hn : 0 < n) : 0 < pw β n := by
  rw [pw_apply hn]; exact Real.rpow_pos_of_pos (by exact_mod_cast hn) _

theorem pw_nonneg (β : ℝ) (n : ℕ) : 0 ≤ pw β n := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · exact (map_zero (pw β)).ge
  · exact (pw_pos hn).le

theorem pw_prime_lt_one {β : ℝ} (hβ : 0 < β) {p : ℕ} (hp : p.Prime) : pw β p < 1 := by
  rw [pw_apply hp.pos]
  exact Real.rpow_lt_one_of_one_lt_of_neg (by exact_mod_cast hp.one_lt) (by linarith)

variable {β : ℝ}

theorem summable_pw_smooth (hβ : 0 < β) (N : ℕ) :
    Summable fun m : Nat.smoothNumbers N => pw β m := by
  have := (EulerProduct.summable_and_hasSum_smoothNumbers_prod_primesBelow_geometric (f := (pw β : ℕ →* ℝ))
    (fun {p} hp => by
      show ‖pw β p‖ < 1
      rw [Real.norm_of_nonneg (pw_nonneg β p)]; exact pw_prime_lt_one hβ hp) N).1
  exact this.of_norm

theorem summable_pw_mul {ι : Type*} {g : ι → ℕ} (hg : Summable fun i => pw β (g i)) (h : Per)
    (k : ι → ℤ) : Summable fun i => (pw β (g i) : ℂ) * h (k i) := by
  obtain ⟨C, hC0, hC⟩ := Per.exists_bound h
  refine Summable.of_norm_bounded (hg.mul_right C) fun i => ?_
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _)]
  exact mul_le_mul_of_nonneg_left (hC _) (pw_nonneg _ _)

/-- The unnormalised sum over the `N`-smooth numbers. -/
noncomputable def smoothSum (β : ℝ) (N : ℕ) (h : Per) : ℂ :=
  ∑' m : Nat.smoothNumbers N, (pw β m : ℂ) * h (m : ℕ)

theorem smoothSum_add (hβ : 0 < β) (N : ℕ) (h k : Per) :
    smoothSum β N (h + k) = smoothSum β N h + smoothSum β N k := by
  rw [smoothSum, smoothSum, smoothSum, ← (summable_pw_mul (summable_pw_smooth hβ N) h _).tsum_add
    (summable_pw_mul (summable_pw_smooth hβ N) k _)]
  exact tsum_congr fun m => by rw [PerR.add_apply, mul_add]

theorem smoothSum_smul (N : ℕ) (c : ℂ) (h : Per) :
    smoothSum β N (c • h) = c * smoothSum β N h := by
  rw [smoothSum, smoothSum, ← tsum_mul_left]
  exact tsum_congr fun m => by rw [PerR.smul_apply]; ring

theorem smoothSum_nonneg (N : ℕ) {h : Per} (hh : ∀ x, 0 ≤ h x) :
    0 ≤ smoothSum β N h :=
  tsum_nonneg fun m => mul_nonneg (by exact_mod_cast pw_nonneg β m) (hh _)

theorem smoothSum_one_pos (hβ : 0 < β) (N : ℕ) : 0 < smoothSum β N 1 := by
  have e : smoothSum β N 1 = ((∑' m : Nat.smoothNumbers N, pw β m : ℝ) : ℂ) := by
    rw [Complex.ofReal_tsum]
    exact tsum_congr fun m => by rw [one_apply, mul_one]
  rw [e]
  exact_mod_cast (summable_pw_smooth hβ N).tsum_pos (fun m => pw_nonneg β m)
    ⟨1, Nat.mem_smoothNumbers.2 ⟨one_ne_zero, by simp⟩⟩ (pw_pos one_pos)

theorem smoothSum_shift {N n : ℕ} (hn : 0 < n) (hN : n < N) (h : Per) :
    smoothSum β N (shift n hn h) = pw β n * smoothSum β N h := by
  have hmem : n ∈ Nat.smoothNumbers N := Nat.mem_smoothNumbers_of_lt hn hN
  let i : Nat.smoothNumbers N → Nat.smoothNumbers N := fun m =>
    ⟨n * m, Nat.mul_mem_smoothNumbers hmem m.2⟩
  have hi : Function.Injective i := fun a b hab =>
    Subtype.ext (Nat.eq_of_mul_eq_mul_left hn (congrArg Subtype.val hab))
  rw [smoothSum, smoothSum, ← tsum_mul_left, ← hi.tsum_eq]
  · refine tsum_congr fun m => ?_
    have h1 : ((i m : ℕ) : ℤ) = n * (m : ℕ) := by simp [i]
    have h2 : pw β (i m) = pw β n * pw β m := map_mul (pw β) n m
    rw [h1, shift_mul_apply, h2]
    push_cast
    ring
  · intro m hm
    rw [Function.mem_support] at hm
    have hd : (n : ℤ) ∣ (m : ℕ) := by
      by_contra hd
      exact hm (by rw [shift_of_not_dvd hn h hd, mul_zero])
    obtain ⟨k, hk⟩ := Int.natCast_dvd_natCast.1 hd
    exact ⟨⟨k, Nat.mem_smoothNumbers_of_dvd m.2 ⟨n, by rw [hk, mul_comm]⟩⟩,
      Subtype.ext hk.symm⟩

/-- **Existence of a scaling state.** -/
theorem exists_scaling_state (hβ : 0 < β) : ∃ F : Per →ₗ[ℂ] ℂ, IsState F ∧ Scales β F := by
  -- the normalised sums are states
  let A : ℕ → Per →ₗ[ℂ] ℂ := fun N =>
    { toFun := fun h => (smoothSum β N 1)⁻¹ * smoothSum β N h
      map_add' := fun h k => by rw [smoothSum_add hβ, mul_add]
      map_smul' := fun c h => by
        rw [smoothSum_smul, RingHom.id_apply, smul_eq_mul]; ring }
  have hA : ∀ N, IsState (A N) := fun N =>
    ⟨inv_mul_cancel₀ (smoothSum_one_pos hβ N).ne', fun h hh =>
      mul_nonneg (inv_nonneg.2 (smoothSum_one_pos hβ N).le) (smoothSum_nonneg N hh)⟩
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le atTop
  have hlim : ∀ h : Per, ∃ l : ℂ, Tendsto (fun N => A N h) U (𝓝 l) := fun h => by
    obtain ⟨C, _, hC⟩ := Per.exists_bound h
    obtain ⟨l, _, hl⟩ := (isCompact_closedBall (0 : ℂ) C).ultrafilter_le_nhds' (U.map fun N => A N h)
      (Ultrafilter.mem_map.2 (Filter.univ_mem' fun N => by
        simpa using (hA N).norm_le hC))
    exact ⟨l, hl⟩
  choose l hl using hlim
  let F : Per →ₗ[ℂ] ℂ :=
    { toFun := l
      map_add' := fun h k => tendsto_nhds_unique (hl (h + k))
        (((hl h).add (hl k)).congr fun N => (map_add _ _ _).symm)
      map_smul' := fun c h => tendsto_nhds_unique (hl (c • h))
        (((hl h).const_mul c).congr fun N => (map_smul (A N) _ _).symm) }
  refine ⟨F, ⟨?_, fun h hh => ?_⟩, fun n hn h => ?_⟩
  · exact tendsto_nhds_unique (hl 1) (tendsto_const_nhds.congr fun N => ((hA N).one).symm)
  · exact ge_of_tendsto' (hl h) fun N => (hA N).nonneg h hh
  · refine tendsto_nhds_unique (hl (shift n hn h)) (((hl h).const_mul _).congr' ?_)
    filter_upwards [hU (eventually_gt_atTop n)] with N hN
    show _ * ((smoothSum β N 1)⁻¹ * smoothSum β N h) = (smoothSum β N 1)⁻¹ * _
    rw [smoothSum_shift hn hN, pw_apply hn]
    ring

end BostConnes
