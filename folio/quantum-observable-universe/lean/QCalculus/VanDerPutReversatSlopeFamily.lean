import Mathlib.FieldTheory.IsAlgClosed.Basic
import QCalculus.VanDerPutReversatSlices

/-!
# QCalculus.VanDerPutReversatSlopeFamily — an eigenvector after adjoining `z^{1/n}`

`exists_family`: over an algebraically closed field, a nonzero finite-dimensional difference module
contains vectors `V_N`, `N ∈ ℤ`, not all zero, with `V_{N+n} = z V_N` and `Φ V_N = c p^N V_{N+t}`.

Take a nonzero `v` and the first relation `Σ_{i ≤ r} ℓ_i Φ^i v = 0`. Let `t/n` be its smallest
slope and `wⁿ = z`. A vector `Σ_{i<r} X_i Φ^i v` with `X_i ∈ K((w))` satisfies `Φ x = c w^t x`
when the `X_i` solve a recursion whose last step is one scalar equation (`sser_eq`). The choice of
`t/n` makes its coefficients power series with a nonconstant leading polynomial, so
`exists_scalar_solution` applies. The `V_N` are the slices of the solution.

-- Ref: [afst-2007-6-16-3-665-0] van der Put, Reversat, *Galois theory of q-difference
--   equations*, Ann. Fac. Sci. Toulouse Math. (6) XVI:3 (2007) 665–718, Prop. 1.3 (§1.4, p. 670).
-/

set_option autoImplicit false
namespace QCalculus.VanDerPutReversat
open HahnSeries QOU.Core.VanDerPutReversatAlgebra Finset

variable {K : Type*} [Field K] {q : Kˣ}
variable {M : Type*} [AddCommGroup M] [Module (KhatR K) M]

/-- Nonzero modules have a nonzero vector `v` whose first `r` iterates are independent and whose
`r`-th iterate depends on them. -/
theorem exists_relation {φ : KhatR K ≃+* KhatR K} [Module.Finite (KhatR K) M]
    (D : DiffStructure φ M) {v : M} (hv : v ≠ 0) :
    ∃ (r : ℕ) (l : ℕ → KhatR K), r ≠ 0 ∧
      LinearIndependent (KhatR K) (fun i : Fin r => (⇑D.Φ)^[i] v) ∧ l r = 1 ∧
      (∑ i ∈ range (r + 1), l i • (⇑D.Φ)^[i] v = 0) ∧ ∃ i, i < r ∧ l i ≠ 0 := by
  let b : ℕ → M := fun i => (⇑D.Φ)^[i] v
  have hex : ∃ r, ¬ LinearIndependent (KhatR K) (fun i : Fin (r + 1) => b i) := by
    refine ⟨Module.finrank (KhatR K) M, fun h => ?_⟩
    have := h.fintype_card_le_finrank
    simp at this
  obtain ⟨r, hr, hmin⟩ := Nat.lt_wfRel.wf.has_min
    {r | ¬ LinearIndependent (KhatR K) (fun i : Fin (r + 1) => b i)} hex
  have hli : LinearIndependent (KhatR K) (fun i : Fin r => b i) := by
    rcases Nat.eq_zero_or_pos r with h | h
    · rw [h]; exact linearIndependent_empty_type
    · by_contra hc
      refine hmin (r - 1) (fun h1 => hc ?_) (Nat.sub_one_lt_of_lt h)
      rwa [Nat.sub_add_cancel h] at h1
  have hmem : b r ∈ Submodule.span (KhatR K) (Set.range fun i : Fin r => b i) := by
    by_contra h
    refine hr (linearIndependent_fin_succ'.mpr ⟨hli, ?_⟩)
    simpa [Fin.init] using h
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun _).mp hmem
  have hr0 : r ≠ 0 := by
    intro h0
    apply hr
    subst h0
    refine Fintype.linearIndependent_iff.mpr fun g hg i => ?_
    have hi : i = (0 : Fin 1) := Fin.fin_one_eq_zero i
    subst hi
    have hg' : g (0 : Fin 1) • v = 0 := by simpa [b] using hg
    exact (eq_zero_or_eq_zero_of_smul_eq_zero hg').resolve_right hv
  let l : ℕ → KhatR K := fun i => if h : i < r then -c ⟨i, h⟩ else 1
  have hlr : l r = 1 := by simp [l]
  have hsum : ∑ i ∈ range r, l i • b i = -b r := by
    rw [← hc, ← Finset.sum_neg_distrib, ← Fin.sum_univ_eq_sum_range (fun i => l i • b i) r]
    exact sum_congr rfl fun i _ => by simp [l]
  refine ⟨r, l, hr0, hli, hlr, ?_, ?_⟩
  · rw [sum_range_succ, hlr, one_smul]
    exact (congrArg (· + b r) hsum).trans (neg_add_cancel _)
  · by_contra hall
    push_neg at hall
    rw [sum_eq_zero fun i hi => by rw [hall i (mem_range.mp hi), zero_smul], eq_comm,
      neg_eq_zero] at hsum
    exact hv ((Function.Injective.iterate D.Φ.injective r) (by
      rw [Function.iterate_fixed (map_zero _)]; exact hsum))

theorem ofPS_rescale (p : Kˣ) (k : ℕ) (y : PowerSeries K) :
    (⇑(phiR p))^[k] (ofPowerSeries ℤ K y) =
      ofPowerSeries ℤ K (PowerSeries.rescale ((p : K) ^ k) y) := by
  ext m
  rw [phiR_iter_coeff]
  by_cases hm : 0 ≤ m
  · lift m to ℕ using hm
    rw [ofPowerSeries_apply_coeff, ofPowerSeries_apply_coeff, PowerSeries.coeff_rescale]
    congr 1
    rw [← Nat.cast_mul, zpow_natCast, Units.val_pow_eq_pow_val, pow_mul]
  · have h0 : ∀ g : PowerSeries K, (ofPowerSeries ℤ K g).coeff m = 0 := fun g => by
      rw [ofPowerSeries_apply]
      refine embDomain_notin_range ?_
      rintro ⟨a, rfl⟩
      exact hm (by simp)
    rw [h0, h0, mul_zero]

theorem exists_ofPS {f : KhatR K} (h : ∀ m : ℤ, m < 0 → f.coeff m = 0) :
    f = ofPowerSeries ℤ K (PowerSeries.mk fun m => f.coeff m) := by
  ext m
  by_cases hm : 0 ≤ m
  · lift m to ℕ using hm
    rw [ofPowerSeries_apply_coeff, PowerSeries.coeff_mk]
  · rw [h m (not_le.mp hm), ofPowerSeries_apply, embDomain_notin_range]
    rintro ⟨a, rfl⟩
    exact hm (by simp)

/-- `κ_j = p^{−t(1+⋯+j)}`. -/
def kap (p : Kˣ) (t : ℤ) : ℕ → Kˣ
  | 0 => 1
  | j + 1 => p ^ (-(t * (j + 1))) * kap p t j

/-- The coefficients of the scalar equation: `κ_j w^{−tj} φʲ(ℓ_{r−j}(wⁿ))`. -/
noncomputable def Bser (n : ℕ) (hn : n ≠ 0) (p : Kˣ) (t : ℤ) (r : ℕ) (l : ℕ → KhatR K) (j : ℕ) :
    KhatR K :=
  monoR (-(t * j)) ((kap p t j : Kˣ) : K) * (⇑(phiR p))^[j] (lift n hn (l (r - j)))

theorem Bser_coeff (n : ℕ) (hn : n ≠ 0) (p : Kˣ) (t : ℤ) (r : ℕ) (l : ℕ → KhatR K) (j : ℕ)
    (m : ℤ) : (Bser n hn p t r l j).coeff m =
      ((kap p t j * p ^ (j * (m + t * j)) : Kˣ) : K) * (lift n hn (l (r - j))).coeff (m + t * j) := by
  conv_lhs => rw [Bser, show m = (m + t * j) + -(t * j) by ring, monoR, coeff_single_mul_add,
    phiR_iter_coeff]
  rw [Units.val_mul, mul_assoc]

/-- The partial sums `s_k = Σ_{j ≤ k} ρ^j κ_j w^{−tj} φʲ(ℓ_{k−j}(wⁿ) y)`, by recursion. -/
noncomputable def sser (n : ℕ) (hn : n ≠ 0) (p ρ : Kˣ) (t : ℤ) (l : ℕ → KhatR K) (y : KhatR K) :
    ℕ → KhatR K
  | 0 => lift n hn (l 0) * y
  | k + 1 => lift n hn (l (k + 1)) * y +
      phiR p (monoR (-t) (ρ : K) * sser n hn p ρ t l y k)

theorem sser_eq (n : ℕ) (hn : n ≠ 0) (p ρ : Kˣ) (t : ℤ) (l : ℕ → KhatR K) (y : KhatR K) (k : ℕ) :
    sser n hn p ρ t l y k =
      ∑ j ∈ range (k + 1), C ((ρ : K) ^ j) * (Bser n hn p t k l j * (⇑(phiR p))^[j] y) := by
  induction k with
  | zero => simp [sser, Bser, kap, monoR]
  | succ k ih =>
    rw [sser, ih, sum_range_succ' _ (k + 1), map_mul, map_sum, mul_sum, add_comm]
    congr 1
    · refine sum_congr rfl fun j hj => ?_
      have hkj : k + 1 - (j + 1) = k - j := by omega
      rw [Bser, Bser, map_mul, map_mul, map_mul, phiR_mono, phiR_mono, phiR_C, hkj,
        Function.iterate_succ_apply', Function.iterate_succ_apply', kap]
      rw [monoR_eq_C_mul (-t), monoR_eq_C_mul (-(t * (j : ℤ))), monoR_eq_C_mul (-(t * ((j + 1 : ℕ) : ℤ)))]
      have e1 : (monoR (-(t * ((j + 1 : ℕ) : ℤ))) (1 : K)) = monoR (-t) 1 * monoR (-(t * j)) 1 := by
        rw [monoR_mul, mul_one]; congr 1; push_cast; ring
      have e2 : ((p ^ (-(t * ((j : ℤ) + 1))) : Kˣ) : K) =
          ((p ^ (-t) : Kˣ) : K) * ((p ^ (-(t * j)) : Kˣ) : K) := by
        rw [← Units.val_mul, ← zpow_add]; congr 2; ring
      rw [e1, Units.val_mul, e2, pow_succ]
      simp only [map_mul]
      ring
    · simp [Bser, kap, monoR]

variable (D : DiffStructure (phiR q) M)

/-- **The key construction.** Over a field in which every nonconstant polynomial has a root, a
nonzero finite-dimensional difference module contains a family `V_N`, `N ∈ ℤ`, not all zero, with
`V_{N+n} = z V_N` and `Φ V_N = λ p^N V_{N+t}`, `gcd(t, n) = 1`.

`hroot`: every finite set of nonzero scalars that is not empty has an element `ρ` such that no
`ρ p^m`, `m ≥ 1`, is in the set. -/
theorem exists_family [IsAlgClosed K] [DecidableEq K] [Module.Finite (KhatR K) M] [Nontrivial M] (p : ℕ → Kˣ)
    (hp : ∀ n, n ≠ 0 → p n ^ n = q)
    (hroot : ∀ n, n ≠ 0 → ∀ S : Finset Kˣ, S.Nonempty → ∃ ρ ∈ S, ∀ m : ℕ, m ≠ 0 →
      ρ * p n ^ m ∉ S) :
    ∃ (n : ℕ) (_ : n ≠ 0) (t : ℤ) (c : Kˣ) (V : ℤ → M), Int.gcd t n = 1 ∧
      (∀ N k : ℤ, V (N + n * k) = monoR k (1 : K) • V N) ∧
      (∀ N : ℤ, D.Φ (V N) = (C ((c * p n ^ N : Kˣ) : K) : KhatR K) • V (N + t)) ∧
      ∃ N, V N ≠ 0 := by
  obtain ⟨v, hv⟩ := exists_ne (0 : M)
  obtain ⟨r, l, hr0, hli, hlr, hrel, i0, hi0r, hli0⟩ := exists_relation D hv
  obtain ⟨n, t, hn, hg, hle, j1, hj1, hj1r, k1, hk1, hjk⟩ := exists_slope r (fun j => l (r - j))
    ⟨r - i0, by omega, by omega, by
      simpa only [show r - (r - i0) = i0 by omega] using hli0⟩
  have hn' : (n : ℤ) ≠ 0 := by exact_mod_cast hn
  -- the coefficients of the scalar equation are power series
  have hB : ∀ j, j ≤ r → ∀ m : ℤ, m < 0 → (Bser n hn (p n) t r l j).coeff m = 0 := by
    intro j hj m hm
    rw [Bser_coeff]
    by_cases hd : (n : ℤ) ∣ m + t * j
    · obtain ⟨a, ha⟩ := hd
      rw [ha, lift_coeff]
      by_contra h0
      have h1 := right_ne_zero_of_mul h0
      rcases Nat.eq_zero_or_pos j with rfl | hjpos
      · rw [Nat.sub_zero, hlr, coeff_one] at h1
        have ha0 : a = 0 := by by_contra h2; exact h1 (if_neg h2)
        subst ha0; simp at ha; omega
      · have := hle j hjpos hj a h1
        omega
    · rw [lift_coeff_of_not_dvd n hn _ hd, mul_zero]
  let b : ℕ → PowerSeries K := fun j => PowerSeries.mk fun m => (Bser n hn (p n) t r l j).coeff m
  have hb : ∀ j, j ≤ r → Bser n hn (p n) t r l j = ofPowerSeries ℤ K (b j) := fun j hj =>
    exists_ofPS (hB j hj)
  -- its leading polynomial
  let P : Polynomial K := ∑ j ∈ range (r + 1), Polynomial.C (PowerSeries.coeff 0 (b j)) *
    Polynomial.X ^ j
  have hPe : ∀ x, P.eval x = ∑ j ∈ range (r + 1), PowerSeries.coeff 0 (b j) * x ^ j := fun x => by
    simp [P, Polynomial.eval_finset_sum]
  have hPc : ∀ j, j ≤ r → P.coeff j = PowerSeries.coeff 0 (b j) := fun j hj => by
    simp only [P, Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul_X_pow]
    rw [sum_ite_eq (range (r + 1)) j]
    exact if_pos (mem_range.mpr (by omega))
  have hP0 : P.coeff 0 = 1 := by
    rw [hPc 0 (Nat.zero_le r)]
    simp only [b, PowerSeries.coeff_mk, Bser_coeff]
    simp [kap, hlr]
  have hP1 : P.coeff j1 ≠ 0 := by
    rw [hPc j1 hj1r]
    simp only [b, PowerSeries.coeff_mk, Bser_coeff]
    rw [Nat.cast_zero, zero_add, hjk, lift_coeff]
    exact mul_ne_zero (Units.ne_zero _) hk1
  have hPne : P ≠ 0 := fun h => hP1 (by rw [h, Polynomial.coeff_zero])
  have hPdeg : P.degree ≠ 0 := by
    intro h
    have := Polynomial.coeff_eq_zero_of_degree_lt (p := P) (n := j1)
      (by rw [h]; exact_mod_cast hj1)
    exact hP1 this
  obtain ⟨x, hx⟩ := IsAlgClosed.exists_root P hPdeg
  have hrt0 : ∀ x, P.IsRoot x → x ≠ 0 := by
    rintro x hx rfl
    rw [Polynomial.IsRoot, ← Polynomial.coeff_zero_eq_eval_zero, hP0] at hx
    exact one_ne_zero hx
  let S : Finset Kˣ := P.roots.toFinset.preimage (fun u : Kˣ => (u : K))
    (Units.val_injective.injOn)
  have hS : ∀ u : Kˣ, u ∈ S ↔ P.eval (u : K) = 0 := fun u => by
    simp [S, hPne]
  obtain ⟨ρ, hρ, hρm⟩ := hroot n hn S ⟨Units.mk0 x (hrt0 x hx), (hS _).mpr hx⟩
  obtain ⟨y, hy0, hy⟩ := exists_scalar_solution r b (p n : K) (ρ : K)
    (by rw [← hPe]; exact (hS ρ).mp hρ)
    (fun m hm h => hρm m hm ((hS _).mpr (by rw [hPe]; simpa using h)))
  set Y := ofPowerSeries ℤ K y with hYdef
  let s := sser n hn (p n) ρ t l Y
  have hsr : s r = 0 := by
    have h1 := congrArg (ofPowerSeries ℤ K) hy
    rw [map_zero, map_sum] at h1
    rw [← h1]
    refine (sser_eq n hn (p n) ρ t l Y r).trans (sum_congr rfl fun j hj => ?_)
    rw [hb j (by have := mem_range.mp hj; omega), hYdef, ofPS_rescale, map_mul, map_mul,
      ofPowerSeries_C]
  let X : ℕ → KhatR K := fun i => monoR (-t) (ρ : K) * s i
  have hsX : ∀ i, s i = monoR t ((ρ⁻¹ : Kˣ) : K) * X i := fun i => by
    simp only [X]
    rw [← mul_assoc, monoR_mul, add_neg_cancel, Units.inv_mul]
    exact (one_mul _).symm
  have hsS : ∀ i, phiR (p n) (X i) = s (i + 1) - lift n hn (l (i + 1)) * Y := fun i => by
    simp only [s, X, sser]; ring
  have hXr : X (r - 1) ≠ 0 := by
    intro h0
    have h1 := hsS (r - 1)
    rw [h0, map_zero, Nat.sub_add_cancel (Nat.pos_of_ne_zero hr0), hsr, hlr, map_one, one_mul,
      zero_sub, eq_comm, neg_eq_zero] at h1
    have h2 := congrArg (fun f : KhatR K => f.coeff ((0 : ℕ) : ℤ)) h1
    simp only [hYdef, ofPowerSeries_apply_coeff, hy0, coeff_zero] at h2
    exact one_ne_zero h2
  let V : ℤ → M := fun N => ∑ i ∈ range r, slice n hn (-N) (X i) • (⇑D.Φ)^[i] v
  refine ⟨n, hn, t, ρ⁻¹, V, hg, ?_, ?_, ?_⟩
  · intro N k
    simp only [V, smul_sum, smul_smul]
    refine sum_congr rfl fun i _ => ?_
    rw [show -(N + n * k) = -N - n * k by ring, slice_sub_period]
  · intro N
    have h1 : D.Φ (V N) = ∑ i ∈ range r, (C ((p n ^ N : Kˣ) : K) *
        (slice n hn (-N) (s (i + 1)) - l (i + 1) * slice n hn (-N) Y)) •
          (⇑D.Φ)^[i + 1] v := by
      simp only [V, map_sum, D.map_smul]
      refine sum_congr rfl fun i _ => ?_
      rw [phiR_slice n hn (hp n hn), neg_neg, hsS, slice_sub, slice_lift_mul,
        Function.iterate_succ_apply']
    have h2 : ∑ i ∈ range r, (slice n hn (-N) (s (i + 1)) - l (i + 1) * slice n hn (-N) Y) •
        (⇑D.Φ)^[i + 1] v = ∑ i ∈ range r, slice n hn (-N) (s i) • (⇑D.Φ)^[i] v := by
      have e1 := sum_range_succ' (fun i => (slice n hn (-N) (s i) - l i * slice n hn (-N) Y) •
        (⇑D.Φ)^[i] v) r
      have e0 : slice n hn (-N) (s 0) - l 0 * slice n hn (-N) Y = 0 := by
        rw [← slice_lift_mul, ← slice_sub]
        simp only [s, sser, sub_self, slice_zero]
      rw [e0, zero_smul, add_zero] at e1
      rw [← e1]
      have e2 : ∑ i ∈ range (r + 1), (l i * slice n hn (-N) Y) • (⇑D.Φ)^[i] v = 0 := by
        have := congrArg (fun m : M => slice n hn (-N) Y • m) hrel
        simp only [smul_sum, smul_smul, smul_zero] at this
        rw [← this]
        exact sum_congr rfl fun i _ => by rw [mul_comm]
      simp only [sub_smul, sum_sub_distrib]
      rw [e2, sub_zero, sum_range_succ, hsr, slice_zero, zero_smul, add_zero]
    have h3 : ∀ i, slice n hn (-N) (s i) =
        C ((ρ⁻¹ : Kˣ) : K) * slice n hn (-(N + t)) (X i) := fun i => by
      rw [hsX, slice_mono_mul]; congr 2; ring
    rw [h1]
    simp only [mul_smul, ← smul_sum]
    rw [h2]
    simp only [h3, mul_smul, ← smul_sum]
    rw [← mul_smul, ← map_mul, ← Units.val_mul, mul_comm (p n ^ N)]
  · by_contra hall
    push_neg at hall
    refine hXr (slice_eq_zero n hn fun N => ?_)
    have h1 := hall (-N)
    simp only [V, neg_neg] at h1
    rw [← Fin.sum_univ_eq_sum_range (fun i => slice n hn N (X i) • (⇑D.Φ)^[i] v) r] at h1
    exact Fintype.linearIndependent_iff.mp hli (fun i => slice n hn N (X i)) h1
      ⟨r - 1, by omega⟩

end QCalculus.VanDerPutReversat
