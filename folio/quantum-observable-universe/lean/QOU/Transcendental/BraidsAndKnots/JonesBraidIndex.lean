import QOU.BraidsAndKnots.JonesTraceKernel
import QOU.FluidDynamics.AetherTLCellMarkovTower
import QOU.Transcendental.Observations.QCltMarkovJonesRoot.OneLtTwoCos
import Mathlib.Analysis.Complex.Order

/-!
# Jones 1985, Theorems 8 and 10 and Corollary 9, at roots of unity

`QOU.BraidsAndKnots.JonesTraceKernel` proves these results for every positive Markov trace. Here the trace over `ℂ` is
shown to be positive, first for the loop value `δ` of any finite graph with a positive eigenvector (`positive_of_graph`,
through the real path representation of `QCltMarkovJonesRootPath`), then

* for `√t = e^{iπ/k}`, `k ≥ 3` (`positive_root`; the graph is a path with `k − 1` vertices), and
* for `√t = 1` (`positive_one`; the graph is a triangle).

The results, for closures of braids up to the Markov moves:

* `jones_theorem_10`: at `t = e^{2πi/k}`, `V(closure of b) = (−2 cos(π/k))^m` exactly when `b ∈ ker r_t`;
* `jones_theorem_8`: for `k > 3` a braid in `ker r_t` has the least number of strands among all braids with its closure;
* `jones_corollary_9`: the same for a word whose exponents have a common divisor `d ≠ 1`.

Archimedean step: positivity of the trace at `δ = 2 cos(π/k)`, from the positive eigenvector `sin(jπ/k)`.
-/

namespace QOU.LinkCarrier

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovJonesRoot
open Finset
open scoped ComplexOrder ComplexConjugate

/-! ## From the real trace to the complex trace -/

section Complexify

variable {δ : ℝ}

/-- The real Temperley–Lieb algebra inside the complex one. -/
noncomputable def ofRealTL (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] TLFin ℂ (δ : ℂ) n :=
  QOU.MathlibExt.TemperleyLieb.lift ℝ δ adjFin (fun i => e ℂ (δ : ℂ) adjFin i)
    (fun i => by rw [e_sq, IsScalarTower.algebraMap_apply ℝ ℂ (TLFin ℂ (δ : ℂ) n)]; rfl)
    (fun _ _ h => e_adjacent h) (fun _ _ h => e_farCommute h)

@[simp] theorem ofRealTL_e {n : ℕ} (i : Fin n) : ofRealTL n (e ℝ δ adjFin i) = e ℂ (δ : ℂ) adjFin i :=
  lift_e _ _ _ _ _ _ _ i

theorem ofRealTL_incl (n : ℕ) (x : TLFin ℝ δ n) : ofRealTL (n + 1) (incl δ n x) = incl (δ : ℂ) n (ofRealTL n x) := by
  have h : (ofRealTL (n + 1)).comp (incl δ n) = ((incl (δ : ℂ) n).restrictScalars ℝ).comp (ofRealTL n) :=
    QOU.MathlibExt.TemperleyLieb.hom_ext ℝ δ adjFin _ _ fun i => by simp
  exact AlgHom.congr_fun h x

/-- Every element is `a + i b` with `a`, `b` real. -/
theorem exists_ofRealTL {n : ℕ} (x : TLFin ℂ (δ : ℂ) n) :
    ∃ a b : TLFin ℝ δ n, x = ofRealTL n a + Complex.I • ofRealTL n b := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact ⟨e ℝ δ adjFin i, 0, by simp⟩
  | algebraMap r =>
    refine ⟨r.re • 1, r.im • 1, ?_⟩
    rw [map_smul, map_smul, map_one, Algebra.algebraMap_eq_smul_one, ← Complex.coe_smul, ← Complex.coe_smul,
      smul_smul, ← add_smul, mul_comm, Complex.re_add_im]
  | add y z _ _ hy hz =>
    obtain ⟨a, b, rfl⟩ := hy; obtain ⟨c, d, rfl⟩ := hz
    exact ⟨a + c, b + d, by simp only [map_add, smul_add]; abel⟩
  | mul y z _ _ hy hz =>
    obtain ⟨a, b, rfl⟩ := hy; obtain ⟨c, d, rfl⟩ := hz
    refine ⟨a * c - b * d, a * d + b * c, ?_⟩
    simp only [map_add, map_sub, map_mul, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul,
      Complex.I_mul_I]
    module

theorem rev_ofRealTL (hδ : star (δ : ℂ) = δ) {n : ℕ} (x : TLFin ℝ δ n) :
    rev hδ (ofRealTL n x) = ofRealTL n (rev (star_trivial δ) x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [ofRealTL_e, rev_e, rev_e, ofRealTL_e]
  | algebraMap r =>
    rw [rev_algebraMap, AlgHom.commutes, AlgHom.commutes, IsScalarTower.algebraMap_apply ℝ ℂ, rev_algebraMap]
    rw [show star (algebraMap ℝ ℂ r) = algebraMap ℝ ℂ (star r) from Complex.conj_ofReal r,
      ← IsScalarTower.algebraMap_apply]
  | add y z _ _ hy hz => simp only [map_add, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, rev_mul, rev_mul, map_mul, hy, hz]

variable {ε : ℝ}

/-- A complex Markov trace composed with a real functional that sends `1` to `1`. -/
noncomputable def realTower (T : MarkovTower (δ : ℂ) (ε : ℂ)) (φ : ℂ →ₗ[ℝ] ℝ) (hφ : φ 1 = 1) : MarkovTower δ ε where
  τ n := (φ.comp ((T.τ n).restrictScalars ℝ)).comp (ofRealTL n).toLinearMap
  tr_one := by simp [T.tr_one, hφ]
  tr_incl n x := by simp [ofRealTL_incl, T.tr_incl]
  tr_comm n x y := by simp [T.tr_comm]
  tr_markov n x := by
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.restrictScalars_apply, map_mul,
      ofRealTL_incl, ofRealTL_e, T.tr_markov]
    rw [← smul_eq_mul, Complex.coe_smul, map_smul, smul_eq_mul]

/-- The complex trace of a real element is the real trace. -/
theorem tau_ofRealTL (T : MarkovTower (δ : ℂ) (ε : ℂ)) (S : MarkovTower δ ε) (n : ℕ) (x : TLFin ℝ δ n) :
    T.τ n (ofRealTL n x) = (S.τ n x : ℂ) := by
  have h1 : (T.τ n (ofRealTL n x)).re = S.τ n x :=
    QOU.Observations.QCltMarkovShift.tau_ext (realTower T Complex.reLm (by simp)) S n x
  have h2 : (T.τ n (ofRealTL n x)).re + (T.τ n (ofRealTL n x)).im = S.τ n x :=
    QOU.Observations.QCltMarkovShift.tau_ext (realTower T (Complex.reLm + Complex.imLm) (by simp)) S n x
  apply Complex.ext
  · rw [h1, Complex.ofReal_re]
  · rw [Complex.ofReal_im]; linarith

/-- A complex Markov trace is positive when the real one is. -/
theorem positive_of_real (T : MarkovTower (δ : ℂ) (ε : ℂ)) (hδ : star (δ : ℂ) = δ) (S : MarkovTower δ ε) {n : ℕ}
    (hS : Positive S (star_trivial δ) n) : Positive T hδ n := by
  intro x
  obtain ⟨a, b, rfl⟩ := exists_ofRealTL x
  have hab : S.τ n (rev (star_trivial δ) b * a) = S.τ n (rev (star_trivial δ) a * b) := by
    have := tau_rev S (star_trivial δ) (star_trivial ε) n (rev (star_trivial δ) a * b)
    rwa [rev_mul, rev_rev, star_trivial] at this
  have hI : star Complex.I = -Complex.I := Complex.conj_I
  have e : T.τ n (rev hδ (ofRealTL n a + Complex.I • ofRealTL n b) * (ofRealTL n a + Complex.I • ofRealTL n b))
      = ((S.τ n (rev (star_trivial δ) a * a) + S.τ n (rev (star_trivial δ) b * b) : ℝ) : ℂ) := by
    simp only [map_add, rev_smul, rev_ofRealTL, hI, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, map_smul,
      ← map_mul, tau_ofRealTL T S, smul_eq_mul, hab, Complex.ofReal_add]
    linear_combination -(S.τ n (rev (star_trivial δ) b * b) : ℂ) * Complex.I_mul_I
  rw [e]
  exact Complex.zero_le_real.2 (add_nonneg (hS a) (hS b))

end Complexify

/-! ## Positivity from a graph -/

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2)

/-- The reversal is the transpose in the path representation. -/
theorem repM_rev {n : ℕ} (x : TLFin ℝ δ n) :
    repM hA hν heig n (rev (star_trivial δ) x) = (repM hA hν heig n x).transpose := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [rev_e, repM_e_transpose]
  | algebraMap r =>
    rw [rev_algebraMap, star_trivial, AlgHom.commutes, Algebra.algebraMap_eq_smul_one, Matrix.transpose_smul,
      Matrix.transpose_one]
  | add y z _ _ hy hz => rw [map_add, map_add, map_add, hy, hz, Matrix.transpose_add]
  | mul y z _ _ hy hz => rw [rev_mul, map_mul, map_mul, hy, hz, Matrix.transpose_mul]

include hA hν heig in
theorem positive_pathTower (v₀ : V) (hδ : 0 < δ) (S : MarkovTower δ δ⁻¹) (n : ℕ) : Positive S (star_trivial δ) n := by
  intro x
  rw [tau_eq_trM hA hν heig v₀ hδ.ne' S, map_mul, repM_rev]
  have h0 := hν v₀
  change 0 ≤ (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * _
  refine mul_nonneg (by positivity) (sum_nonneg fun p _ => mul_nonneg (wt_nonneg v₀ p) ?_)
  rw [Matrix.mul_apply]
  exact sum_nonneg fun q _ => mul_self_nonneg _

include hA hν heig in
/-- **Positivity from a graph**: the Markov trace over `ℂ` is positive when the loop value is the eigenvalue of a positive
eigenvector of a finite graph. -/
theorem positive_of_graph (v₀ : V) (hδ : 0 < δ) {δ' ε' : ℂ} (h : δ' = δ) (hε : δ' * ε' = 1) (T : MarkovTower δ' ε')
    (hs : star δ' = δ') (n : ℕ) : Positive T hs n := by
  subst h
  obtain rfl : ε' = ((δ⁻¹ : ℝ) : ℂ) := by
    rw [Complex.ofReal_inv]; exact eq_inv_of_mul_eq_one_right hε
  exact positive_of_real T hs (pathTower hA hν heig v₀ hδ.ne')
    (positive_pathTower hA hν heig v₀ hδ (pathTower hA hν heig v₀ hδ.ne') n)

end Graph

/-! ## The roots of unity -/

/-- `√t = e^{iπ/k}`. -/
noncomputable def rootS (k : ℕ) : ℂˣ := Units.mk0 (Complex.exp (((Real.pi / k : ℝ) : ℂ) * Complex.I)) (Complex.exp_ne_zero _)

theorem star_rootS (k : ℕ) : star (rootS k : ℂ) = ↑(rootS k)⁻¹ := by
  rw [Units.val_inv_eq_inv_val]
  change conj (Complex.exp _) = (Complex.exp _)⁻¹
  rw [← Complex.exp_conj, ← Complex.exp_neg, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]

theorem loop_rootS (k : ℕ) : loop (rootS k) = ((2 * Real.cos (Real.pi / k) : ℝ) : ℂ) := by
  rw [loop, Units.val_inv_eq_inv_val]
  change Complex.exp _ + (Complex.exp _)⁻¹ = _
  rw [← Complex.exp_neg, ← neg_mul, Complex.ofReal_mul, Complex.ofReal_cos, Complex.ofReal_ofNat, Complex.two_cos]

/-- **Jones positivity over `ℂ`** at `t = e^{2πi/k}`, `k ≥ 3`. -/
theorem positive_root {k : ℕ} (hk : 3 ≤ k) {ε : ℂ} (hε : loop (rootS k) * ε = 1) (T : MarkovTower (loop (rootS k)) ε)
    (n : ℕ) : Positive T (star_loop (star_rootS k)) n :=
  positive_of_graph (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos (nuA_eig (by omega)) ⟨0, by omega⟩ (two_cos_pos hk)
    (loop_rootS k) hε T _ n

/-- Positivity over `ℂ` at `t = 1`. -/
theorem positive_one {ε : ℂ} (hε : loop (1 : ℂˣ) * ε = 1) (T : MarkovTower (loop (1 : ℂˣ)) ε)
    (hs : star ((1 : ℂˣ) : ℂ) = ↑(1 : ℂˣ)⁻¹) (n : ℕ) : Positive T (star_loop hs) n :=
  positive_of_graph (V := Fin 3) (A := fun a b => a ≠ b) (fun _ _ h => h.symm) (ν := fun _ => 1) (δ := 2)
    (fun _ => one_pos) (fun a => by
      have h : #{x : Fin 3 | a ≠ x} = 2 := by fin_cases a <;> decide
      simp only [one_pow, sum_const, h, nsmul_eq_mul]; norm_num) 0 two_pos
    (by simp [loop]; norm_num) hε T _ n

/-- There is a Markov trace whenever the loop value is a unit, over every commutative ring. -/
theorem exists_markovTower {K : Type*} [CommRing K] (s : Kˣ) {ε : K} (hε : loop s * ε = 1) :
    Nonempty (MarkovTower (loop s) ε) :=
  ⟨QOU.FluidDynamics.AetherTLCell.aetherMarkovTower (loop s) s.mul_inv rfl (by rw [mul_comm]; exact hε)⟩

/-- **Jones 1985, Theorem 10**: at `t = e^{2πi/k}`, `k ≥ 3`, the trace invariant of the closure of a braid `b` on `m + 1`
strands is `(−2 cos(π/k))^m` exactly when `b` is in the kernel of `r_t`.

Cited result: s0273-0979-1985-15304-2#theorem:10 -/
theorem jones_theorem_10 {k : ℕ} (hk : 3 ≤ k) {ε : ℂ} (hε : loop (rootS k) * ε = 1)
    (T : MarkovTower (loop (rootS k)) ε) {m : ℕ} (b : Braid m) :
    traceInvariant T hε (close ⟨m, b⟩) = ((-(2 * Real.cos (Real.pi / k)) : ℝ) : ℂ) ^ m
      ↔ b ∈ (jonesQuotRep T m).ker := by
  rw [← traceInvariant_eq_iff (hs := star_rootS k) (positive_root hk hε T m) hε b, loop_rootS, Complex.ofReal_neg]

theorem one_lt_loop_rootS {k : ℕ} (hk : 4 ≤ k) : 1 < loop (rootS k) ^ 2 := by
  rw [loop_rootS, ← Complex.ofReal_pow, ← Complex.ofReal_one, Complex.real_lt_real]
  have := one_lt_two_cos hk
  nlinarith

/-- **Jones 1985, Theorem 8**: if `b` is in the kernel of `r_t` at `t = e^{2πi/k}` for some `k > 3`, then no braid with
the same closure has fewer strands than `b`.

Cited result: s0273-0979-1985-15304-2#theorem:8 (closed-braid form) -/
theorem jones_theorem_8 {k : ℕ} (hk : 3 < k) {ε : ℂ} (hε : loop (rootS k) * ε = 1)
    (T : MarkovTower (loop (rootS k)) ε) {m : ℕ} {b : Braid m} (hb : b ∈ (jonesQuotRep T m).ker)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' :=
  strands_le_of_mem_ker (hs := star_rootS k) (positive_root (by omega) hε T) hε (one_lt_loop_rootS hk) hb h

/-- **Jones 1985, Corollary 9**, in the normal closure of the `d`-th powers: for `d ≠ 1`, a braid in the normal closure of
the `d`-th powers of the generators has the least number of strands among all braids with the same closure. -/
theorem jones_corollary_9 {d : ℕ} (hd : d ≠ 1) {m : ℕ} {b : Braid m}
    (hb : b ∈ Subgroup.normalClosure (Set.range fun i : Fin m => σ i ^ d))
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, b⟩) : m ≤ m' := by
  rcases Nat.even_or_odd d with he | ho
  · have hε : loop (1 : ℂˣ) * (1 / 2) = 1 := by simp [loop]; norm_num
    obtain ⟨T⟩ := exists_markovTower (1 : ℂˣ) hε
    have hs : star ((1 : ℂˣ) : ℂ) = ↑(1 : ℂˣ)⁻¹ := by simp
    refine strands_le_of_dvd_exponents (hs := hs) (positive_one hε T hs) hε ?_ (d := d) ?_ hb h
    · have e : loop (1 : ℂˣ) ^ 2 = ((4 : ℝ) : ℂ) := by simp [loop]; norm_num
      rw [e, ← Complex.ofReal_one, Complex.real_lt_real]; norm_num
    · rw [Units.val_one, one_pow, he.neg_one_pow]
  · have h3 : 3 ≤ d := by obtain ⟨r, rfl⟩ := ho; omega
    have h0 : loop (rootS (2 * d)) ≠ 0 := by
      rw [loop_rootS, Complex.ofReal_ne_zero]; exact (two_cos_pos (by omega)).ne'
    have hε := mul_inv_cancel₀ h0
    obtain ⟨T⟩ := exists_markovTower (rootS (2 * d)) hε
    refine strands_le_of_dvd_exponents (hs := star_rootS (2 * d)) (positive_root (by omega) hε T) hε
      (one_lt_loop_rootS (by omega)) (d := d) ?_ hb h
    have e : (rootS (2 * d) : ℂ) ^ (2 * d) = -1 := by
      change Complex.exp _ ^ (2 * d) = -1
      rw [← Complex.exp_nat_mul, ← Complex.exp_pi_mul_I]
      congr 1
      have : (d : ℂ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
      push_cast; field_simp
    rw [ho.neg_pow, ← pow_mul, e, neg_neg]

/-- **Jones 1985, Corollary 9**: a word in the generators whose exponents are all divisible by some `d ≠ 1` has the least
number of strands among all braids with the same closure.

Cited result: s0273-0979-1985-15304-2#corollary:9 (closed-braid form) -/
theorem jones_corollary_9_word {d : ℕ} (hd : d ≠ 1) {m : ℕ} (L : List (Fin m × ℤ)) (hL : ∀ x ∈ L, (d : ℤ) ∣ x.2)
    {m' : ℕ} {b' : Braid m'} (h : close ⟨m', b'⟩ = close ⟨m, (L.map fun x => σ x.1 ^ x.2).prod⟩) : m ≤ m' := by
  refine jones_corollary_9 hd (Subgroup.list_prod_mem _ ?_) h
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.1 hy
  obtain ⟨c, hc⟩ := hL x hx
  rw [hc, zpow_mul, zpow_natCast]
  exact Subgroup.zpow_mem _ (Subgroup.subset_normalClosure (Set.mem_range_self x.1)) c

end QOU.LinkCarrier
