import Mathlib.Analysis.PSeries
import QOU.Transcendental.MathlibExt.BostConnes.Existence
import QOU.Transcendental.MathlibExt.BostConnes.Sieve

/-!
# Scaling states for `β > 1`

Let `Z = Σ n^(-β)`. A *unit state* is a state on the periodic functions that vanishes on every function
carried by the multiples of a prime. The formula `Φ τ h = Z⁻¹ Σ_n n^(-β) τ (h (n ·))` is a bijection from the unit
states to the states that scale with exponent `β` (`isState_gibbs`, `scales_gibbs`, `exists_eq_gibbs`,
`gibbs_injective`), and it respects convex combinations (`gibbs_add_smul`).

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per Filter Topology
open scoped ComplexOrder

variable {β : ℝ}

theorem summable_pw (hβ : 1 < β) : Summable (pw β) := by
  refine (Real.summable_nat_rpow (p := -β) |>.2 (by linarith)).congr fun n => ?_
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rw [map_zero, Nat.cast_zero, Real.zero_rpow (by linarith)]
  · exact (pw_apply hn).symm

/-- The partition function `Z = Σ n^(-β)`. -/
noncomputable def partition (β : ℝ) : ℝ := ∑' n, pw β n

theorem partition_pos (hβ : 1 < β) : 0 < partition β :=
  (summable_pw hβ).tsum_pos (pw_nonneg β) 1 (pw_pos one_pos)

/-- A state that vanishes on the functions carried by the multiples of a prime. -/
structure IsUnitState (τ : Per →ₗ[ℂ] ℂ) : Prop extends IsState τ where
  mult_eq_zero : ∀ p : ℕ, p.Prime → ∀ h, τ (mult p * h) = 0

/-- `Φ τ h = Z⁻¹ Σ_n n^(-β) τ (h (n ·))`, for a bounded functional `τ`. -/
noncomputable def gibbs (hβ : 1 < β) (τ : Per →ₗ[ℂ] ℂ) (hτ : IsState τ) : Per →ₗ[ℂ] ℂ :=
  have hs : ∀ h, Summable fun n => (pw β n : ℂ) * τ (dil n h) := fun h => by
    obtain ⟨C, _, hC⟩ := Per.exists_bound h
    refine Summable.of_norm_bounded ((summable_pw hβ).mul_right C) fun n => ?_
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _)]
    exact mul_le_mul_of_nonneg_left (hτ.norm_le fun x => hC _) (pw_nonneg _ _)
  { toFun := fun h => (partition β : ℂ)⁻¹ * ∑' n, (pw β n : ℂ) * τ (dil n h)
    map_add' := fun h k => by
      rw [← mul_add, ← (hs h).tsum_add (hs k)]
      congr 1
      exact tsum_congr fun n => by rw [map_add, map_add, mul_add]
    map_smul' := fun c h => by
      have e : ∑' n, (pw β n : ℂ) * τ (dil n (c • h)) = c * ∑' n, (pw β n : ℂ) * τ (dil n h) := by
        rw [← tsum_mul_left]
        exact tsum_congr fun n => by rw [map_smul, map_smul, smul_eq_mul]; ring
      rw [e, RingHom.id_apply, smul_eq_mul]
      ring }

variable {τ τ' : Per →ₗ[ℂ] ℂ}

theorem gibbs_apply (hβ : 1 < β) (hτ : IsState τ) (h : Per) :
    gibbs hβ τ hτ h = (partition β : ℂ)⁻¹ * ∑' n, (pw β n : ℂ) * τ (dil n h) := rfl

theorem summable_gibbs (hβ : 1 < β) (hτ : IsState τ) (h : Per) :
    Summable fun n => (pw β n : ℂ) * τ (dil n h) := by
  obtain ⟨C, _, hC⟩ := Per.exists_bound h
  refine Summable.of_norm_bounded ((summable_pw hβ).mul_right C) fun n => ?_
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _)]
  exact mul_le_mul_of_nonneg_left (hτ.norm_le fun x => hC _) (pw_nonneg _ _)

theorem partition_ne_zero (hβ : 1 < β) : (partition β : ℂ) ≠ 0 := by
  exact_mod_cast (partition_pos hβ).ne'

theorem isState_gibbs (hβ : 1 < β) (hτ : IsState τ) : IsState (gibbs hβ τ hτ) := by
  refine ⟨?_, fun h hh => ?_⟩
  · have e : ∑' n, (pw β n : ℂ) * τ (dil n 1) = partition β := by
      rw [partition, Complex.ofReal_tsum]
      exact tsum_congr fun n => by rw [map_one, hτ.one, mul_one]
    rw [gibbs_apply, e, inv_mul_cancel₀ (partition_ne_zero hβ)]
  · exact mul_nonneg (inv_nonneg.2 (by exact_mod_cast (partition_pos hβ).le))
      (tsum_nonneg fun n => mul_nonneg (by exact_mod_cast pw_nonneg β n) (hτ.nonneg _ fun x => hh _))

/-- A unit state does not see a shift by `n` unless the argument is multiplied by a multiple of `n`. -/
theorem IsUnitState.apply_dil_shift (hτ : IsUnitState τ) {n m : ℕ} (hn : 0 < n) (hnm : ¬ n ∣ m)
    (h : Per) : τ (dil m (shift n hn h)) = 0 := by
  -- a prime `p` with `p ∣ x` whenever `n ∣ m x`
  set g := Nat.gcd n m with hg
  have hg0 : 0 < g := Nat.gcd_pos_of_pos_left _ hn
  have hne : n / g ≠ 1 := fun h1 => hnm <| by
    have : n = g := by
      have := Nat.div_mul_cancel (Nat.gcd_dvd_left n m)
      rw [← hg, h1, one_mul] at this
      exact this.symm
    exact this ▸ Nat.gcd_dvd_right n m
  obtain ⟨p, hp, hpn⟩ := Nat.exists_prime_and_dvd hne
  have key : dil m (shift n hn h) = mult p * dil m (shift n hn h) := by
    ext x
    rw [mul_apply, mult_apply hp.pos]
    split_ifs with hx
    · rw [one_mul]
    · rw [zero_mul, dil_apply]
      refine shift_of_not_dvd hn h fun hd => hx ?_
      rw [Int.natCast_dvd] at hd ⊢
      rw [Int.natAbs_mul, Int.natAbs_natCast] at hd
      refine hpn.trans ?_
      have h1 : n / g ∣ m / g * x.natAbs := by
        have h2 : g * (n / g) ∣ g * (m / g * x.natAbs) := by
          rw [← mul_assoc, Nat.mul_div_cancel' (Nat.gcd_dvd_left n m),
            Nat.mul_div_cancel' (Nat.gcd_dvd_right n m)]
          exact hd
        exact Nat.dvd_of_mul_dvd_mul_left hg0 h2
      exact (Nat.coprime_div_gcd_div_gcd hg0).dvd_of_dvd_mul_left h1
  rw [key]
  exact hτ.mult_eq_zero p hp _

theorem dil_mul_shift {n : ℕ} (hn : 0 < n) (k : ℕ) (h : Per) : dil (n * k) (shift n hn h) = dil k h := by
  ext x
  rw [dil_apply, dil_apply, Nat.cast_mul, mul_assoc, shift_mul_apply]

/-- **The Gibbs formula gives a scaling state.** -/
theorem scales_gibbs (hβ : 1 < β) (hτ : IsUnitState τ) : Scales β (gibbs hβ τ hτ.toIsState) := by
  intro n hn h
  have hi : Function.Injective fun k : ℕ => n * k := fun a b hab => Nat.eq_of_mul_eq_mul_left hn hab
  rw [gibbs_apply, gibbs_apply, ← hi.tsum_eq (f := fun m => (pw β m : ℂ) * τ (dil m (shift n hn h)))]
  · rw [mul_left_comm, ← tsum_mul_left (a := (((n : ℝ) ^ (-β) : ℝ) : ℂ))]
    congr 1
    refine tsum_congr fun k => ?_
    simp only [dil_mul_shift, map_mul, pw_apply hn]
    push_cast
    ring
  · intro m hm
    rw [Function.mem_support] at hm
    by_contra hd
    refine hm ?_
    rw [hτ.apply_dil_shift hn (fun ⟨k, hk⟩ => hd ⟨k, hk.symm⟩), mul_zero]

/-! ### The unit part of a scaling state -/

/-- For `1 < m < N` some prime below `N` divides `m x`. -/
theorem dil_cop_eq_zero {m N : ℕ} (hm : m ≠ 1) (hm0 : 0 < m) (hN : m < N) :
    dil m (cop N.primesBelow) = 0 := by
  obtain ⟨p, hp, hpm⟩ := Nat.exists_prime_and_dvd hm
  ext x
  rw [dil_apply, cop_apply fun q hq => Nat.prime_of_mem_primesBelow hq, if_neg, PerR.zero_apply]
  intro H
  exact H p (Nat.mem_primesBelow.2 ⟨(Nat.le_of_dvd hm0 hpm).trans_lt hN, hp⟩)
    ((Int.natCast_dvd_natCast.2 hpm).mul_right x)

/-- A unit state does not see the sieve. -/
theorem IsUnitState.apply_mul_cop (hτ : IsUnitState τ) (h : Per) (S : Finset ℕ)
    (hS : ∀ p ∈ S, p.Prime) : τ (h * cop S) = τ h := by
  induction S using Finset.induction_on with
  | empty => simp
  | insert p S hpS ih =>
    have e : h * cop (insert p S) = h * cop S - mult p * (h * cop S) := by rw [cop_insert hpS]; ring
    rw [e, map_sub, hτ.mult_eq_zero p (hS p (Finset.mem_insert_self _ _)), sub_zero,
      ih fun q hq => hS q (Finset.mem_insert_of_mem hq)]

/-- **The unit state is recovered from the scaling state** as a limit. -/
theorem tendsto_gibbs_cop (hβ : 1 < β) (hτ : IsUnitState τ) (h : Per) :
    Tendsto (fun N : ℕ => (partition β : ℂ) * gibbs hβ τ hτ.toIsState (h * cop N.primesBelow)) atTop
      (𝓝 (τ h)) := by
  obtain ⟨C, hC0, hC⟩ := Per.exists_bound h
  have hsum := summable_pw hβ
  have hP : ∀ N : ℕ, ∀ p ∈ N.primesBelow, p.Prime := fun N p hp => Nat.prime_of_mem_primesBelow hp
  have hb : ∀ N x, ‖(h * cop (Nat.primesBelow N)) x‖ ≤ C := fun N x => by
    rw [mul_apply, cop_apply (hP N)]
    split_ifs
    · rw [mul_one]; exact hC x
    · rw [mul_zero, norm_zero]; exact hC0
  have hlim : Tendsto (fun N : ℕ => ∑' n, C * pw β (n + N)) atTop (𝓝 0) := by
    have := (tendsto_sum_nat_add (pw β)).const_mul C
    rw [mul_zero] at this
    exact this.congr fun N => (tsum_mul_left).symm
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (.of_forall fun _ => norm_nonneg _) ?_ hlim
  filter_upwards [eventually_gt_atTop 1] with N hN
  rw [gibbs_apply, mul_inv_cancel_left₀ (partition_ne_zero hβ),
    ← (summable_gibbs hβ hτ.toIsState _).sum_add_tsum_nat_add N]
  have e : ∑ n ∈ Finset.range N, (pw β n : ℂ) * τ (dil n (h * cop N.primesBelow)) = τ h := by
    rw [Finset.sum_eq_single 1]
    · have : dil 1 (h * cop N.primesBelow) = h * cop N.primesBelow := by
        ext x; rw [dil_apply, Nat.cast_one, one_mul]
      rw [map_one, Complex.ofReal_one, one_mul, this, hτ.apply_mul_cop _ _ (hP N)]
    · intro m hm hm1
      rcases Nat.eq_zero_or_pos m with rfl | hm0
      · rw [map_zero, Complex.ofReal_zero, zero_mul]
      · rw [map_mul (dil m), dil_cop_eq_zero hm1 hm0 (Finset.mem_range.1 hm), mul_zero, map_zero, mul_zero]
    · exact fun h1 => absurd (Finset.mem_range.2 hN) h1
  rw [e, add_sub_cancel_left]
  refine tsum_of_norm_bounded (((summable_nat_add_iff N).2 hsum).mul_left C).hasSum fun n => ?_
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (pw_nonneg _ _), mul_comm]
  exact mul_le_mul_of_nonneg_right (hτ.toIsState.norm_le fun x => hb N _) (pw_nonneg _ _)

/-- **The Gibbs formula is injective.** -/
theorem gibbs_injective (hβ : 1 < β) (hτ : IsUnitState τ) (hτ' : IsUnitState τ')
    (h : gibbs hβ τ hτ.toIsState = gibbs hβ τ' hτ'.toIsState) : τ = τ' := by
  ext k
  have h1 := tendsto_gibbs_cop hβ hτ k
  rw [h] at h1
  exact tendsto_nhds_unique h1 (tendsto_gibbs_cop hβ hτ' k)

/-! ### Every scaling state is a Gibbs state -/

variable {F : Per →ₗ[ℂ] ℂ}

/-- The numbers `n y`, with `n < N` positive and `y` free of primes below `N`, determine `n`. -/
theorem eq_of_mul_eq_mul_rough {N n n' : ℕ} (hn : 0 < n) (hn' : 0 < n') (hN : n < N) (hN' : n' < N)
    {y y' : ℤ} (hy : ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y) (hy' : ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y')
    (h : (n : ℤ) * y = n' * y') : n = n' := by
  have key : ∀ {a b : ℕ} {u v : ℤ}, 0 < a → a < N → (∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ v) →
      (a : ℤ) * u = b * v → a ∣ b := by
    intro a b u v ha haN hv huv
    have h1 : a ∣ b * v.natAbs := by
      have := congrArg Int.natAbs huv
      rw [Int.natAbs_mul, Int.natAbs_mul, Int.natAbs_natCast, Int.natAbs_natCast] at this
      exact ⟨_, this.symm⟩
    refine Nat.Coprime.dvd_of_dvd_mul_right (Nat.coprime_of_dvd fun p hp hpa hpv => ?_) h1
    exact hv p (Nat.mem_primesBelow.2 ⟨(Nat.le_of_dvd ha hpa).trans_lt haN, hp⟩) (Int.natCast_dvd.2 hpv)
  exact Nat.dvd_antisymm (key hn hN hy' h) (key hn' hN' hy h.symm)

/-- The indicator of the numbers `(n + 1) y` with `y` free of primes below `N`. -/
noncomputable def roughInd (N n : ℕ) : Per := shift (n + 1) n.succ_pos (cop N.primesBelow)

theorem roughInd_eq_one {N n : ℕ} {x : ℤ} (h : roughInd N n x ≠ 0) :
    roughInd N n x = 1 ∧ ∃ y, x = (n + 1 : ℕ) * y ∧ ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y := by
  have hP : ∀ p ∈ N.primesBelow, p.Prime := fun p hp => Nat.prime_of_mem_primesBelow hp
  by_cases hd : ((n + 1 : ℕ) : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hd
    rw [roughInd, shift_mul_apply, cop_apply hP] at h ⊢
    by_cases hy : ∀ p ∈ N.primesBelow, ¬ (p : ℤ) ∣ y
    · exact ⟨if_pos hy, y, rfl, hy⟩
    · exact absurd (if_neg hy) h
  · exact absurd (shift_of_not_dvd _ _ hd) h

/-- At most one of these indicators is nonzero at a given integer. -/
theorem sum_roughInd {M N : ℕ} (hMN : M < N) (x : ℤ) :
    (∑ n ∈ Finset.range M, roughInd N n) x = 0 ∨ (∑ n ∈ Finset.range M, roughInd N n) x = 1 := by
  rw [PerR.sum_apply]
  by_cases hx : ∃ n ∈ Finset.range M, roughInd N n x ≠ 0
  · obtain ⟨n, hn, hnx⟩ := hx
    obtain ⟨h1, y, hy, hy'⟩ := roughInd_eq_one hnx
    right
    rw [Finset.sum_eq_single n, h1]
    · intro m hm hmn
      by_contra hmx
      obtain ⟨-, z, hz, hz'⟩ := roughInd_eq_one hmx
      have := eq_of_mul_eq_mul_rough n.succ_pos m.succ_pos
        (lt_of_le_of_lt (Finset.mem_range.1 hn) hMN) (lt_of_le_of_lt (Finset.mem_range.1 hm) hMN) hy' hz'
        (hy.symm.trans hz)
      exact hmn (Nat.succ_injective this).symm
    · exact fun h => absurd hn h
  · push_neg at hx
    exact Or.inl (Finset.sum_eq_zero hx)

theorem mul_roughInd (h : Per) (N n : ℕ) :
    h * roughInd N n = shift (n + 1) n.succ_pos (dil (n + 1) h * cop N.primesBelow) := by
  ext x
  by_cases hx : ((n + 1 : ℕ) : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hx
    rw [mul_apply, roughInd, shift_mul_apply, shift_mul_apply, mul_apply, dil_apply]
  · rw [mul_apply, roughInd, shift_of_not_dvd _ _ hx, shift_of_not_dvd _ _ hx, mul_zero]

/-- **Finite approximation**: `F h` is close to the finite Gibbs sum of its sieved values. -/
theorem norm_sub_sum_le (hF : IsState F) (hs : Scales β F) {h : Per} {C : ℝ} (hC : ∀ x, ‖h x‖ ≤ C)
    {M N : ℕ} (hMN : M < N) :
    ‖F h - ∑ n ∈ Finset.range M, (pw β (n + 1) : ℂ) * F (dil (n + 1) h * cop N.primesBelow)‖ ≤
      C * (1 - (∑ n ∈ Finset.range M, pw β (n + 1)) * ∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β))) := by
  have hP : ∀ p ∈ N.primesBelow, p.Prime := fun p hp => Nat.prime_of_mem_primesBelow hp
  have hK := sum_roughInd hMN
  have e2 : F (h * ∑ n ∈ Finset.range M, roughInd N n) =
      ∑ n ∈ Finset.range M, (pw β (n + 1) : ℂ) * F (dil (n + 1) h * cop N.primesBelow) := by
    rw [Finset.mul_sum, map_sum]
    exact Finset.sum_congr rfl fun n _ => by rw [mul_roughInd, hs, pw_apply n.succ_pos]
  have e3 : F (∑ n ∈ Finset.range M, roughInd N n) = (((∑ n ∈ Finset.range M, pw β (n + 1)) *
      ∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β)) : ℝ) : ℂ) := by
    rw [map_sum, Finset.sum_mul, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    rw [roughInd, hs, hs.apply_cop hF.one _ hP, pw_apply n.succ_pos, Complex.ofReal_mul]
  generalize ∑ n ∈ Finset.range M, roughInd N n = K at hK e2 e3
  have e4 : F h - F (h * K) = F (h * (1 - K)) := by rw [← map_sub]; congr 1; ring
  rw [← e2, e4]
  refine (norm_le_of_le hF.nonneg (k := (C : ℂ) • (1 - K)) fun x => ?_).trans_eq ?_
  · rw [mul_apply, PerR.smul_apply, PerR.sub_apply, one_apply, norm_mul]
    rcases hK x with h0 | h1
    · rw [h0, sub_zero, norm_one, mul_one, mul_one]; exact_mod_cast hC x
    · rw [h1, sub_self, norm_zero, mul_zero, mul_zero, Complex.ofReal_zero]
  · rw [map_smul, map_sub, hF.one, e3, smul_eq_mul, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      ← Complex.ofReal_mul, Complex.ofReal_re]

theorem tendsto_prod_primesBelow (hβ : 1 < β) :
    Tendsto (fun N : ℕ => ∏ p ∈ N.primesBelow, (1 - (p : ℝ) ^ (-β))) atTop (𝓝 (partition β)⁻¹) := by
  have h := EulerProduct.eulerProduct_completely_multiplicative (f := pw β) ((summable_pw hβ).congr fun n =>
    (Real.norm_of_nonneg (pw_nonneg β n)).symm)
  refine (h.inv₀ (partition_pos hβ).ne').congr fun N => ?_
  rw [← Finset.prod_inv_distrib]
  exact Finset.prod_congr rfl fun p hp => by
    rw [inv_inv, pw_apply (Nat.prime_of_mem_primesBelow hp).pos]

/-- **Every scaling state is a Gibbs state.** -/
theorem exists_eq_gibbs (hβ : 1 < β) (hF : IsState F) (hs : Scales β F) :
    ∃ (τ : Per →ₗ[ℂ] ℂ) (hτ : IsUnitState τ), F = gibbs hβ τ hτ.toIsState := by
  have hP : ∀ N : ℕ, ∀ p ∈ N.primesBelow, p.Prime := fun N p hp => Nat.prime_of_mem_primesBelow hp
  have hZ := partition_pos hβ
  let U : Ultrafilter ℕ := Ultrafilter.of atTop
  have hU : (U : Filter ℕ) ≤ atTop := Ultrafilter.of_le atTop
  have hlim : ∀ h : Per, ∃ l : ℂ, Tendsto (fun N => F (h * cop (Nat.primesBelow N))) U (𝓝 l) := by
    intro h
    obtain ⟨C, hC0, hC⟩ := Per.exists_bound h
    obtain ⟨l, _, hl⟩ := (isCompact_closedBall (0 : ℂ) C).ultrafilter_le_nhds'
      (U.map fun N => F (h * cop (Nat.primesBelow N)))
      (Ultrafilter.mem_map.2 (Filter.univ_mem' fun N => by
        have : ‖F (h * cop (Nat.primesBelow N))‖ ≤ C := hF.norm_le fun x => by
          rw [mul_apply, cop_apply (hP N)]
          split_ifs
          · rw [mul_one]; exact hC x
          · rw [mul_zero, norm_zero]; exact hC0
        simpa using this))
    exact ⟨l, hl⟩
  choose l hl using hlim
  have hl1 : l 1 = ((partition β)⁻¹ : ℝ) := by
    refine tendsto_nhds_unique (hl 1) ?_
    refine ((Complex.continuous_ofReal.tendsto _).comp ((tendsto_prod_primesBelow hβ).mono_left hU)).congr
      fun N => ?_
    rw [one_mul, hs.apply_cop hF.one _ (hP N)]
    rfl
  let τ : Per →ₗ[ℂ] ℂ :=
    { toFun := fun h => partition β * l h
      map_add' := fun h k => by
        rw [← mul_add]
        congr 1
        exact tendsto_nhds_unique (hl (h + k)) (((hl h).add (hl k)).congr fun N => by
          rw [add_mul, map_add])
      map_smul' := fun c h => by
        rw [RingHom.id_apply, smul_eq_mul, mul_left_comm]
        congr 1
        exact tendsto_nhds_unique (hl (c • h)) (((hl h).const_mul c).congr fun N => by
          rw [smul_mul_eq, map_smul, smul_eq_mul]) }
  have hτ : IsUnitState τ := by
    refine ⟨⟨?_, fun h hh => ?_⟩, fun p hp h => ?_⟩
    · show (partition β : ℂ) * l 1 = 1
      rw [hl1, Complex.ofReal_inv, mul_inv_cancel₀ (partition_ne_zero hβ)]
    · refine mul_nonneg (by exact_mod_cast hZ.le) (ge_of_tendsto' (hl h) fun N => hF.nonneg _ fun x => ?_)
      rw [mul_apply, cop_apply (hP N)]
      split_ifs
      · rw [mul_one]; exact hh x
      · rw [mul_zero]
    · show (partition β : ℂ) * l (mult p * h) = 0
      have : l (mult p * h) = 0 := by
        refine tendsto_nhds_unique (hl _) (tendsto_const_nhds.congr' ?_)
        filter_upwards [hU (eventually_gt_atTop p)] with N hN
        have : mult p * h * cop N.primesBelow = 0 := by
          ext x
          rw [mul_apply, mul_apply, mult_apply hp.pos, PerR.zero_apply]
          by_cases hx : (p : ℤ) ∣ x
          · have h0 : cop N.primesBelow x = 0 := by
              rw [cop_apply (hP N), if_neg]
              exact fun H => H p (Nat.mem_primesBelow.2 ⟨hN, hp⟩) hx
            rw [h0, mul_zero]
          · rw [if_neg hx, zero_mul, zero_mul]
        rw [this, map_zero]
      rw [this, mul_zero]
  refine ⟨τ, hτ, ?_⟩
  ext h
  obtain ⟨C, hC0, hC⟩ := Per.exists_bound h
  have hsum := summable_pw hβ
  -- the estimate in the limit `N → ∞`
  have hM : ∀ M : ℕ, ‖F h - ∑ n ∈ Finset.range M, (pw β (n + 1) : ℂ) * l (dil (n + 1) h)‖ ≤
      C * (1 - (∑ n ∈ Finset.range M, pw β (n + 1)) * (partition β)⁻¹) := by
    intro M
    refine le_of_tendsto_of_tendsto (b := (U : Filter ℕ))
      ((tendsto_const_nhds.sub (tendsto_finset_sum _ fun n _ => (hl _).const_mul _)).norm)
      ((tendsto_const_nhds.sub (((tendsto_prod_primesBelow hβ).mono_left hU).const_mul _)).const_mul C) ?_
    filter_upwards [hU (eventually_gt_atTop M)] with N hN
    exact norm_sub_sum_le hF hs hC hN
  -- and in the limit `M → ∞`
  have h1 : Tendsto (fun M : ℕ => ∑ n ∈ Finset.range M, pw β (n + 1)) atTop (𝓝 (partition β)) := by
    have := hsum.hasSum.tendsto_sum_nat
    refine ((tendsto_add_atTop_iff_nat 1).2 this).congr fun M => ?_
    rw [Finset.sum_range_succ', map_zero, add_zero]
  have h2 : Tendsto (fun M : ℕ => ∑ n ∈ Finset.range M, (pw β (n + 1) : ℂ) * l (dil (n + 1) h)) atTop
      (𝓝 (F h)) := by
    rw [tendsto_iff_norm_sub_tendsto_zero]
    refine squeeze_zero (fun _ => norm_nonneg _) (fun M => (norm_sub_rev _ _).trans_le (hM M)) ?_
    have := ((h1.mul_const (partition β)⁻¹).const_sub 1).const_mul C
    rwa [mul_inv_cancel₀ hZ.ne', sub_self, mul_zero] at this
  refine tendsto_nhds_unique h2 ?_
  have h3 := ((summable_gibbs hβ hτ.toIsState h).hasSum.tendsto_sum_nat).const_mul (partition β : ℂ)⁻¹
  refine ((tendsto_add_atTop_iff_nat 1).2 h3).congr fun M => ?_
  rw [Finset.sum_range_succ', map_zero, Complex.ofReal_zero, zero_mul, add_zero, Finset.mul_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  show (partition β : ℂ)⁻¹ * ((pw β (n + 1) : ℂ) * (partition β * l (dil (n + 1) h))) = _
  have := partition_ne_zero hβ
  field_simp

end BostConnes
