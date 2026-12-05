import Mathlib.Algebra.Order.Field.Basic
import QOU.FluidDynamics.q_ns_spin_chain
import QOU.FluidDynamics.q_ns_lagrange_square
import QOU.FluidDynamics.q_ns_triad_eigen_signs

/-!
# QOU.FluidDynamics.q_ns_triple_product_positivity — `h(p_k p_m p_n) ≥ 0`

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`). Audit
`docs/audits/2026-12-04-qns-triple-product-positivity.md` (#11378) names this as the
blocking lemma of the eigenvalue cut (#11367).

## Statement

`haar_triple_nonneg`: over an ordered field, for `0 < q` with `q² ≠ 1`, and all `k, m, n`,

  `h(p_k · p_m p_n) ≥ 0`,

where `p_n = jacobiPoly q n` is the corpus little q-Legendre polynomial in `ζ = βγ` (the
Cartan block of `O_q(SU(2))`) and `h` is the Haar state. Human reading: the product of two
little q-Legendre polynomials expands in little q-Legendre polynomials with nonnegative
coefficients (nonnegative linearisation), in the corpus normalisation.

## Literature

The result is classical. Koornwinder [koornwinder1990] identifies the little q-Legendre
polynomials with the zonal spherical functions of `SU_q(2)`, so a product of two of them
expands with coefficients that are squares of q-Clebsch–Gordan coefficients. That proof needs
the decomposition `V_m ⊗ V_n ≅ ⊕ V_k` of `U_q(sl₂)`-modules. The corpus does not have this
decomposition. Askey's recurrence criterion (1970) does not apply, because the off-diagonal
recurrence coefficients decrease (`q_ns_qlegendre_recurrence`). (The audit gives the sign of
the diagonal coefficients as the reason. That sign is not the reason.)

## The proof here: a Lagrange square on the weight-zero chain

This route avoids the full q-Clebsch–Gordan decomposition. It is a weight-zero shadow of it.

1. **Chains** (`q_ns_spin_chain`). `E = fieldPlus` and `F = fieldMinus` satisfy
   `(1 − q⁻²)(EF − q² FE) = 1 − k²`. If `L p = λ p` with `L = EF`, then
   `E F^{i+1} p = μ_i F^i p` and `F E^{i+1} p = ν_i E^i p`, with
   `μ_i = q^{2i}(λ − λ_i)` and `ν_i = q^{−2i−2}(λ − λ_i)`.
2. **The weight-zero chain.** Put `u⁺_i = F^i p_m · E^i p_n` and `u⁻_i = E^i p_m · F^i p_n`.
   The Leibniz rule gives a tridiagonal action of `L` on the line
   `u⁻_{s+1}, u⁻_s, …, u⁻_1, p_m p_n, u⁺_1, …, u⁺_s, u⁺_{s+1}` (`lap_wN`). Here
   `s = min(m, n)`, so `λ_m = λ_s` or `λ_n = λ_s`. That makes the tail
   `span {u^±_i : i > s}` `L`-invariant (`lap_Ytail`).
3. **The counit kills the tail.** A torus weight argument gives `ε(u^±_i) = 0` for `i ≥ 1`
   (`counit_Ytail`), while `ε(p_m p_n) = p_m(0) p_n(0)`.
4. **The square** (`q_ns_lagrange_square`). For `0 < q`, `q² ≠ 1`, `λ` is strictly increasing
   (`lam_strictMono`), so the off-diagonal products of the tridiagonal matrix `T` are positive.
   Then `T` is symmetric for a positive weight, and `(g(T)²)_{ss} ≥ 0` for every polynomial
   `g`. So `ε(g(L)²(p_m p_n)) = p_m(0) p_n(0) · t` with `t ≥ 0` (`counit_aeval_sq`).
5. **Isolation.** Take `ℓ = ∏_{j ≤ m+n, j ≠ k} (X − λ_j)`. Triangular Cayley–Hamilton
   (`charPoly_annihilates`) makes `ℓ(L)²(p_m p_n)` a `λ_k`-eigenvector, so it is `A · p_k`
   (`eigen_eq_smul`). Every `p_n(0) > 0` (`eval_zero_jacobiPoly_pos`), so step 4 gives `A ≥ 0`.
   Haar symmetry of `L` gives `ℓ(λ_k)² h(p_k p_m p_n) = A h(p_k²)`, and `h(p_k²) > 0`.
   For `k > m + n` the triple product is `0` by orthogonality.

The exact check that guided the route (`m, n ≤ 4`, all `k`, three values of `q`, exact
rationals) is evidence only. It enters no proof.

Everything is algebraic: no limit and no empirical value. Sorry-free, standard axioms only.

-- Ref: [koornwinder1990] (little q-Legendre polynomials as `SU_q(2)` spherical functions)
-- Ref: [gasper-rahman-2004] (little q-Jacobi polynomials)
-- Ref: [woronowicz1987-twisted-su2] (the relations of `S_μU(2)`)
-/

namespace QOU.FluidDynamics.TriplePositivity

open Polynomial Finset
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.FluidDynamics.SpinChain QOU.FluidDynamics.LagrangeSquare
open QOU.FluidDynamics.TriadRaising

variable {K : Type*} [Field K] (q : Kˣ)

local notation "PP" => ((q : K) * q)

/-! ## The Casimir on `K[ζ]` and on `O_q(SU(2))` -/

theorem ev_Lp_pow (n : ℕ) (P : K[X]) : ev q ((Lp q ^ n) P) = (lap q ^ n) (ev q P) := by
  induction n generalizing P with
  | zero => simp
  | succ n ih => rw [pow_succ, Module.End.mul_apply, ih, ev_Lp, pow_succ, Module.End.mul_apply]

/-- `ev ∘ g(Lp) = g(L) ∘ ev`. -/
theorem ev_aeval (g : K[X]) (P : K[X]) : ev q (aeval (Lp q) g P) = aeval (lap q) g (ev q P) := by
  induction g using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, LinearMap.add_apply, hf, hg]
  | monomial n a =>
    rw [aeval_monomial, aeval_monomial, Module.End.mul_apply, Module.End.mul_apply,
      Module.algebraMap_end_apply, Module.algebraMap_end_apply, map_smul, ev_Lp_pow]

/-- `g(Lp) p_k = g(λ_k) p_k`. -/
theorem aeval_jacobiPoly (g : K[X]) (k : ℕ) :
    aeval (Lp q) g (jacobiPoly q k) = g.eval (lam q k) • jacobiPoly q k := by
  induction g using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, LinearMap.add_apply, hf, hg, eval_add, add_smul]
  | monomial n a =>
    rw [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, eval_monomial]
    have : ∀ n, (Lp q ^ n) (jacobiPoly q k) = lam q k ^ n • jacobiPoly q k := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [pow_succ', Module.End.mul_apply, ih, map_smul, Lp_jacobiPoly, smul_smul, pow_succ]
    rw [this, smul_smul]

/-- `h(A · g(Lp) B) = h(g(Lp) A · B)`. -/
theorem haar_aeval_symm (hq : ∀ n, qSqNum q n ≠ 0) (g : K[X]) (A B : K[X]) :
    haarState q (ev q A * ev q (aeval (Lp q) g B)) =
      haarState q (ev q (aeval (Lp q) g A) * ev q B) := by
  have hpow : ∀ n (A B : K[X]), haarState q (ev q A * ev q ((Lp q ^ n) B)) =
      haarState q (ev q ((Lp q ^ n) A) * ev q B) := by
    intro n
    induction n with
    | zero => intro A B; simp
    | succ n ih =>
      intro A B
      rw [pow_succ', Module.End.mul_apply, ev_Lp,
        haarState_poly_lap_symm q (fun n => IsUnit.mk0 _ (hq n)), ← ev_Lp, ev_comm,
        ih, ← pow_succ', pow_succ, Module.End.mul_apply]
  induction g using Polynomial.induction_on' with
  | add f g hf hg => simp only [map_add, LinearMap.add_apply, mul_add, add_mul, hf, hg]
  | monomial n a =>
    simp only [aeval_monomial, Module.End.mul_apply, Module.algebraMap_end_apply, map_smul,
      mul_smul_comm, smul_mul_assoc]
    rw [hpow]

/-- `ε(ev P) = P(0)`. -/
theorem counit_ev (P : K[X]) : counit q (ev q P) = P.eval 0 := by
  have hz : counit q (zetaB q) = 0 := by
    simp [zetaB, counit, diagCharAlgHom]
  rw [ev, ← Polynomial.aeval_algHom_apply, hz, ← coe_aeval_eq_eval]

/-- Every torus scaling fixes `K[ζ]`. -/
theorem torus_ev (u v : Kˣ) (P : K[X]) : torusScaleAlgHom q u v (ev q P) = ev q P := by
  rw [ev, ← Polynomial.aeval_algHom_apply, torus_zeta]

local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-! ## The weight-zero chain `u_j` and its tridiagonal data -/

/-- `u⁺_i = F^i a · E^i b`. -/
noncomputable def uP (a b : OqSU2 K q) (i : ℕ) : OqSU2 K q := chainF q a i * chainE q b i

/-- `u⁻_i = E^i a · F^i b`. -/
noncomputable def uM (a b : OqSU2 K q) (i : ℕ) : OqSU2 K q := chainE q a i * chainF q b i

/-- Position `i` of the chain `u⁻_{s+1}, u⁻_s, …, u⁻_1, u_0, u⁺_1, …, u⁺_{s+1}, …`. -/
noncomputable def wN (a b : OqSU2 K q) (s i : ℕ) : OqSU2 K q :=
  if i ≤ s then uM q a b (s + 1 - i) else uP q a b (i - (s + 1))

/-- Diagonal of `L` on the chain. -/
noncomputable def dN (la lb : K) (s i : ℕ) : K :=
  if i ≤ s then PP ^ (s + 1 - i) * PP ^ (s + 1 - i) * nuC q la (s - i) + muC q lb (s + 1 - i)
  else if i = s + 1 then la + lb
  else (qi * qi) ^ (i - (s + 1)) * (qi * qi) ^ (i - (s + 1)) * muC q la (i - (s + 1)) +
    nuC q lb (i - (s + 2))

/-- Coupling of `L` from position `i` up to `i + 1`. -/
noncomputable def UN (la lb : K) (s i : ℕ) : K :=
  if i ≤ s then PP ^ (s + 1 - i) * nuC q la (s - i) * muC q lb (s - i)
  else (qi * qi) ^ (i - (s + 1))

/-- Coupling of `L` from position `i` down to `i − 1`. -/
noncomputable def WN (la lb : K) (s i : ℕ) : K :=
  if i ≤ s + 1 then PP * PP ^ (s + 1 - i)
  else PP * (qi * qi) ^ (i - (s + 1)) * muC q la (i - (s + 2)) * nuC q lb (i - (s + 2))

/-- The tail `span {u^±_i : i > s}`. -/
noncomputable def Ytail (a b : OqSU2 K q) (s : ℕ) : Submodule K (OqSU2 K q) :=
  Submodule.span K {x | ∃ i, s < i ∧ (x = uP q a b i ∨ x = uM q a b i)}

/-! ## A column of a tridiagonal matrix -/

theorem tri_col_sum {M : Type*} [AddCommGroup M] [Module K M] (N : ℕ) (d U W : ℕ → K)
    (f : ℕ → M) (j : Fin N) :
    ∑ i : Fin N, tri N d U W i j • f i =
      d j • f j + (if (j : ℕ) + 1 < N then U j • f (j + 1) else 0) +
        (if 1 ≤ (j : ℕ) then W j • f (j - 1) else 0) := by
  have key : ∀ i : ℕ, (if i = (j : ℕ) then d j else if i = j + 1 then U j
      else if i + 1 = j then W j else 0) • f i =
      (if i = (j : ℕ) then d j • f j else 0) + (if i = j + 1 then U j • f (j + 1) else 0) +
        (if i + 1 = j then W j • f (j - 1) else 0) := by
    intro i
    by_cases h1 : i = (j : ℕ)
    · subst h1
      have a1 : ¬ ((j : ℕ) = j + 1) := by omega
      have a2 : ¬ ((j : ℕ) + 1 = j) := by omega
      simp
    by_cases h2 : i = (j : ℕ) + 1
    · subst h2
      have a2 : ¬ ((j : ℕ) + 1 + 1 = j) := by omega
      simp [a2]
    by_cases h3 : i + 1 = (j : ℕ)
    · have e : (j : ℕ) - 1 = i := by omega
      simp [h1, h2, h3, e]
    · simp [h1, h2, h3]
  have hs := Fin.sum_univ_eq_sum_range (fun i : ℕ => (if i = (j : ℕ) then d j
      else if i = j + 1 then U j else if i + 1 = j then W j else 0) • f i) N
  simp only [tri]
  rw [hs]
  simp only [key, sum_add_distrib, sum_ite_eq', mem_range, j.isLt, if_true]
  congr 1
  rcases Nat.eq_zero_or_pos (j : ℕ) with h0 | h0
  · simp [h0]
  · have e : ∀ i, (i + 1 = (j : ℕ)) ↔ (i = (j : ℕ) - 1) := by omega
    simp only [e, sum_ite_eq', mem_range]
    have : (j : ℕ) - 1 < N := by omega
    simp [this, show 1 ≤ (j : ℕ) by omega]

/-! ## Order: `λ` increases and `p_n(0) > 0` -/

section Order

variable [LinearOrder K] [IsStrictOrderedRing K] (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1)
include hq0 hq1

theorem lam_lt_succ (i : ℕ) : lam q i < lam q (i + 1) := by
  have hp := QLegendreRecurrence.hp_of_pos_ne_one q hq0 hq1
  have hP0 : 0 < PP := mul_pos hq0 hq0
  have hz : 0 < PP ^ i := pow_pos hP0 i
  have e : PP ^ 2 * (PP ^ i) ^ 2 = (PP ^ (i + 1)) ^ 2 := by ring
  rw [← sub_pos, QLegendreNorm.lam_succ_sub q hp i, e]
  rcases lt_or_gt_of_ne hq1 with h | h
  · apply div_pos_of_neg_of_neg
    · rw [sub_neg]
      exact pow_lt_one₀ (by positivity) (pow_lt_one₀ hP0.le h (by omega)) (by omega)
    · exact mul_neg_of_neg_of_pos (sub_neg.mpr h) hz
  · apply div_pos
    · rw [sub_pos]
      exact one_lt_pow₀ (one_lt_pow₀ h (by omega)) (by omega)
    · exact mul_pos (sub_pos.mpr h) hz

theorem lam_strictMono : StrictMono (lam q) := strictMono_nat_of_lt_succ (lam_lt_succ q hq0 hq1)

omit hq1 in
theorem qi_pos : 0 < qi := by
  rw [Units.val_inv_eq_inv_val]; exact inv_pos.mpr hq0

omit hq0 hq1 in
theorem jk_pos {x : K} (hx : 0 < x) (n : ℕ) : 0 < jk x (n + 1) :=
  sum_pos (fun i _ => pow_pos hx i) nonempty_range_add_one

omit hq1 in
theorem subd_pos (j : ℕ) : 0 < subd q j := by
  have hr := qi_pos q hq0
  exact mul_pos (jk_pos (mul_pos hr hr) _)
    (mul_pos hq0 (jk_pos (mul_pos hq0 hq0) _))

/-- Every coefficient of `p_n` of degree `≤ n` is positive. -/
theorem coeff_jacobiPoly_pos (n : ℕ) : ∀ d, d ≤ n → 0 < (jacobiPoly q n).coeff (n - d) := by
  intro d
  induction d with
  | zero =>
    intro _
    rw [Nat.sub_zero, coeff_jacobiPoly]
    exact prod_pos fun k hk => sub_pos.mpr (lam_strictMono q hq0 hq1 (mem_range.mp hk))
  | succ d ih =>
    intro hd
    have ih' := ih (by omega)
    set j := n - (d + 1) with hj
    have hj1 : n - d = j + 1 := by omega
    rw [hj1] at ih'
    have e := congrArg (fun P => P.coeff j) (Lp_jacobiPoly q n)
    simp only [QLegendreNorm.coeff_Lp, coeff_smul, smul_eq_mul] at e
    have hlt : 0 < lam q n - lam q j := sub_pos.mpr (lam_strictMono q hq0 hq1 (by omega))
    have : (jacobiPoly q n).coeff j = subd q j * (jacobiPoly q n).coeff (j + 1) /
        (lam q n - lam q j) := eq_div_of_mul_eq hlt.ne' (by linear_combination -e)
    rw [this]
    exact div_pos (mul_pos (subd_pos q hq0 j) ih') hlt

theorem eval_zero_jacobiPoly_pos (n : ℕ) : 0 < (jacobiPoly q n).eval 0 := by
  rw [← coeff_zero_eq_eval_zero]
  simpa using coeff_jacobiPoly_pos q hq0 hq1 n n le_rfl

end Order

variable (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
include hp

/-- An eigenvector of `Lp` for `λ_k` with no `ζ^k` term is zero. -/
theorem eigen_eq_zero (k : ℕ) {R : K[X]} (hR : Lp q R = lam q k • R) (hk : R.coeff k = 0) :
    ∀ d, R ∈ degreeLT K d → R = 0 := by
  intro d
  induction d with
  | zero => exact eq_zero_of_mem_degreeLT_zero
  | succ d ih =>
    intro hd
    apply ih
    have hcd : R.coeff d = 0 := by
      by_cases hdk : d = k
      · rw [hdk]; exact hk
      · have e := congrArg (fun P => P.coeff d) hR
        simp only [QLegendreNorm.coeff_Lp, coeff_smul, smul_eq_mul,
          QLegendreNorm.coeff_eq_zero_of_mem hd (le_refl (d + 1)), mul_zero, zero_add] at e
        have hne : lam q d - lam q k ≠ 0 := by
          rcases Nat.lt_or_gt_of_ne hdk with h | h
          · exact sub_ne_zero.mpr (lam_injective_of_not_root q hp h).symm
          · exact sub_ne_zero.mpr (lam_injective_of_not_root q hp h)
        have : (lam q d - lam q k) * R.coeff d = 0 := by linear_combination e
        exact (mul_eq_zero.mp this).resolve_left hne
    rw [mem_degreeLT, degree_lt_iff_coeff_zero]
    intro m hm
    have hm' : d ≤ m := by exact_mod_cast hm
    rcases Nat.lt_or_ge d m with h | h
    · exact QLegendreNorm.coeff_eq_zero_of_mem hd h
    · rw [show m = d by omega]; exact hcd

/-- An eigenvector of `Lp` for `λ_k` is a multiple of `p_k`. -/
theorem eigen_eq_smul (k : ℕ) {Q : K[X]} (hQ : Lp q Q = lam q k • Q) :
    Q = (Q.coeff k / (jacobiPoly q k).coeff k) • jacobiPoly q k := by
  have hc := coeff_jacobiPoly_ne_zero q hp k
  set a := Q.coeff k / (jacobiPoly q k).coeff k
  have hR : Lp q (Q - a • jacobiPoly q k) = lam q k • (Q - a • jacobiPoly q k) := by
    rw [map_sub, map_smul, hQ, Lp_jacobiPoly, smul_sub, smul_comm]
  have hk : (Q - a • jacobiPoly q k).coeff k = 0 := by
    rw [coeff_sub, coeff_smul, smul_eq_mul, div_mul_cancel₀ _ hc, sub_self]
  have hmem : Q - a • jacobiPoly q k ∈ degreeLT K (Q.natDegree + k + 1) := by
    refine Submodule.sub_mem _ ?_ (Submodule.smul_mem _ _
      (QLegendreNorm.mem_of_le (jacobiPoly_mem q k) (by omega)))
    rw [mem_degreeLT]
    exact (degree_le_natDegree).trans_lt (by exact_mod_cast (by omega : Q.natDegree < _))
  have := eigen_eq_zero q hp k hR hk _ hmem
  exact (sub_eq_zero.mp this)

/-! ## `L` on the weight-zero chain -/

section Chain

variable (a b : OqSU2 K q) (la lb : K)
  (hka : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ a = a) (hkb : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ b = b)
  (hLa : fieldPlus q (fieldMinus q a) = la • a) (hLb : fieldPlus q (fieldMinus q b) = lb • b)
include hka hkb hLa hLb

omit hp hka in
theorem lap_uP_zero :
    fieldPlus q (fieldMinus q (uP q a b 0)) =
      (la + lb) • uP q a b 0 + uP q a b 1 + PP • uM q a b 1 := by
  have e := lap_mul_of_weight q a b 1 (by rw [hkb, one_smul])
  simp only [uP, uM, chainF_succ, chainE_succ, chainF_zero, chainE_zero, e, hLa, hLb]
  simp only [smul_mul_assoc, mul_smul_comm, smul_smul, one_mul, mul_one, one_smul]
  module

theorem lap_uP_succ (j : ℕ) :
    fieldPlus q (fieldMinus q (uP q a b (j + 1))) =
      ((qi * qi) ^ (j + 1) * (qi * qi) ^ (j + 1) * muC q la (j + 1) + nuC q lb j) •
          uP q a b (j + 1) + (qi * qi) ^ (j + 1) • uP q a b (j + 1 + 1) +
        (PP * (qi * qi) ^ (j + 1) * muC q la j * nuC q lb j) • uP q a b j := by
  have e := lap_mul_of_weight q (chainF q a (j + 1)) (chainE q b (j + 1)) _
    (tw_chainE q b hkb (j + 1))
  have h1 := fieldPlus_chainF q hp a hka la hLa (j + 1)
  have h2 := fieldPlus_chainF q hp a hka la hLa j
  have h3 := fieldMinus_chainE q hp b hkb lb hLb j
  rw [uP, e, ← chainF_succ, h1, h2, h3, map_smul, ← chainE_succ, ← chainE_succ]
  simp only [uP, smul_mul_assoc, mul_smul_comm, smul_smul]
  module

theorem lap_uM_succ (j : ℕ) :
    fieldPlus q (fieldMinus q (uM q a b (j + 1))) =
      (PP ^ (j + 1) * PP ^ (j + 1) * nuC q la j + muC q lb (j + 1)) • uM q a b (j + 1) +
        (PP ^ (j + 1) * nuC q la j * muC q lb j) • uM q a b j +
          (PP * PP ^ (j + 1)) • uM q a b (j + 1 + 1) := by
  have e := lap_mul_of_weight q (chainE q a (j + 1)) (chainF q b (j + 1)) _
    (tw_chainF q b hkb (j + 1))
  have h1 := fieldMinus_chainE q hp a hka la hLa j
  have h2 := fieldPlus_chainF q hp b hkb lb hLb j
  have h3 := fieldPlus_chainF q hp b hkb lb hLb (j + 1)
  rw [uM, e, h1, map_smul, ← chainE_succ, ← chainE_succ, h2, ← chainF_succ, h3]
  simp only [uM, smul_mul_assoc, mul_smul_comm, smul_smul]
  module

omit hp hka hkb hLa hLb in
theorem wN_le {s i : ℕ} (h : i ≤ s) : wN q a b s i = uM q a b (s + 1 - i) := by
  simp only [wN, if_pos h]

omit hp hka hkb hLa hLb in
theorem wN_gt {s i : ℕ} (h : s < i) : wN q a b s i = uP q a b (i - (s + 1)) := by
  simp only [wN, if_neg (not_le.mpr h)]

omit hp hka hkb hLa hLb in
theorem uM_zero : uM q a b 0 = uP q a b 0 := by
  simp only [uM, uP, chainE_zero, chainF_zero]

/-- **The chain law.** For `i ≥ 1`, `L w_i = d_i w_i + U_i w_{i+1} + W_i w_{i−1}`. -/
theorem lap_wN (s i : ℕ) (hi : 1 ≤ i) :
    fieldPlus q (fieldMinus q (wN q a b s i)) =
      dN q la lb s i • wN q a b s i + UN q la lb s i • wN q a b s (i + 1) +
        WN q la lb s i • wN q a b s (i - 1) := by
  rcases lt_trichotomy i (s + 1) with h | h | h
  · have h' : i ≤ s := by omega
    obtain ⟨j, hj⟩ : ∃ j, s - i = j := ⟨_, rfl⟩
    have e1 : wN q a b s i = uM q a b (j + 1) := by rw [wN_le q a b h']; congr 1; omega
    have e2 : wN q a b s (i + 1) = uM q a b j := by
      by_cases h2 : i + 1 ≤ s
      · rw [wN_le q a b h2]; congr 1; omega
      · rw [wN_gt q a b (by omega), show i + 1 - (s + 1) = 0 by omega, show j = 0 by omega, uM_zero]
    have e3 : wN q a b s (i - 1) = uM q a b (j + 1 + 1) := by
      rw [wN_le q a b (by omega)]; congr 1; omega
    have d1 : dN q la lb s i = PP ^ (j + 1) * PP ^ (j + 1) * nuC q la j + muC q lb (j + 1) := by
      simp only [dN, if_pos h', show s + 1 - i = j + 1 by omega, hj]
    have u1 : UN q la lb s i = PP ^ (j + 1) * nuC q la j * muC q lb j := by
      simp only [UN, if_pos h', show s + 1 - i = j + 1 by omega, hj]
    have w1 : WN q la lb s i = PP * PP ^ (j + 1) := by
      simp only [WN, if_pos (show i ≤ s + 1 by omega), show s + 1 - i = j + 1 by omega]
    rw [e1, e2, e3, d1, u1, w1]
    exact lap_uM_succ q hp a b la lb hka hkb hLa hLb j
  · subst h
    have e1 : wN q a b s (s + 1) = uP q a b 0 := by rw [wN_gt q a b (by omega), Nat.sub_self]
    have e2 : wN q a b s (s + 1 + 1) = uP q a b 1 := by
      rw [wN_gt q a b (by omega)]; congr 1; omega
    have e3 : wN q a b s (s + 1 - 1) = uM q a b 1 := by
      rw [wN_le q a b (by omega)]; congr 1; omega
    have d1 : dN q la lb s (s + 1) = la + lb := by simp [dN]
    have u1 : UN q la lb s (s + 1) = 1 := by simp [UN]
    have w1 : WN q la lb s (s + 1) = PP := by simp [WN]
    rw [e1, e2, e3, d1, u1, w1, one_smul]
    exact lap_uP_zero q a b la lb hkb hLa hLb
  · obtain ⟨j, hj⟩ : ∃ j, i - (s + 2) = j := ⟨_, rfl⟩
    have e1 : wN q a b s i = uP q a b (j + 1) := by rw [wN_gt q a b (by omega)]; congr 1; omega
    have e2 : wN q a b s (i + 1) = uP q a b (j + 1 + 1) := by
      rw [wN_gt q a b (by omega)]; congr 1; omega
    have e3 : wN q a b s (i - 1) = uP q a b j := by
      rw [wN_gt q a b (by omega)]; congr 1; omega
    have d1 : dN q la lb s i =
        (qi * qi) ^ (j + 1) * (qi * qi) ^ (j + 1) * muC q la (j + 1) + nuC q lb j := by
      simp only [dN, if_neg (show ¬ i ≤ s by omega), if_neg (show ¬ i = s + 1 by omega),
        show i - (s + 1) = j + 1 by omega, hj]
    have u1 : UN q la lb s i = (qi * qi) ^ (j + 1) := by
      simp only [UN, if_neg (show ¬ i ≤ s by omega), show i - (s + 1) = j + 1 by omega]
    have w1 : WN q la lb s i = PP * (qi * qi) ^ (j + 1) * muC q la j * nuC q lb j := by
      simp only [WN, if_neg (show ¬ i ≤ s + 1 by omega), show i - (s + 1) = j + 1 by omega, hj]
    rw [e1, e2, e3, d1, u1, w1]
    exact lap_uP_succ q hp a b la lb hka hkb hLa hLb j

omit hka hkb hLa hLb hp in
theorem uP_mem_Ytail {s i : ℕ} (h : s < i) : uP q a b i ∈ Ytail q a b s :=
  Submodule.subset_span ⟨i, h, Or.inl rfl⟩

omit hka hkb hLa hLb hp in
theorem uM_mem_Ytail {s i : ℕ} (h : s < i) : uM q a b i ∈ Ytail q a b s :=
  Submodule.subset_span ⟨i, h, Or.inr rfl⟩

/-- **Closure.** If `λ_a = λ_s` or `λ_b = λ_s`, the tail beyond `s` is `L`-invariant. -/
theorem lap_Ytail (s : ℕ) (hs : (la - lam q s) * (lb - lam q s) = 0) :
    ∀ y ∈ Ytail q a b s, lap q y ∈ Ytail q a b s := by
  have hle : Ytail q a b s ≤ (Ytail q a b s).comap (lap q) := by
    refine Submodule.span_le.mpr ?_
    rintro x ⟨i, hi, rfl | rfl⟩
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, lap_apply]
      rw [lap_uP_succ q hp a b la lb hka hkb hLa hLb j]
      refine add_mem (add_mem (Submodule.smul_mem _ _ (uP_mem_Ytail q a b hi))
        (Submodule.smul_mem _ _ (uP_mem_Ytail q a b (by omega)))) ?_
      rcases lt_or_eq_of_le (show s ≤ j by omega) with h | h
      · exact Submodule.smul_mem _ _ (uP_mem_Ytail q a b h)
      · subst h
        have : PP * (qi * qi) ^ (s + 1) * muC q la s * nuC q lb s = 0 := by
          simp only [muC, nuC]
          linear_combination (PP * (qi * qi) ^ (s + 1) * PP ^ s * (qi * qi) ^ (s + 1)) * hs
        rw [this, zero_smul]; exact zero_mem _
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      simp only [SetLike.mem_coe, Submodule.mem_comap, lap_apply]
      rw [lap_uM_succ q hp a b la lb hka hkb hLa hLb j]
      refine add_mem (add_mem (Submodule.smul_mem _ _ (uM_mem_Ytail q a b hi)) ?_)
        (Submodule.smul_mem _ _ (uM_mem_Ytail q a b (by omega)))
      rcases lt_or_eq_of_le (show s ≤ j by omega) with h | h
      · exact Submodule.smul_mem _ _ (uM_mem_Ytail q a b h)
      · subst h
        have : PP ^ (s + 1) * nuC q la s * muC q lb s = 0 := by
          simp only [muC, nuC]
          linear_combination (PP ^ (s + 1) * (qi * qi) ^ (s + 1) * PP ^ s) * hs
        rw [this, zero_smul]; exact zero_mem _
  intro y hy; exact hle hy

end Chain


/-! ## The counit of a Lagrange square on the chain -/

section Assembly

variable (a b : OqSU2 K q) (la lb : K)
  (hka : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ a = a) (hkb : torusScaleAlgHom q q⁻¹ q⁻¹⁻¹ b = b)
  (hLa : fieldPlus q (fieldMinus q a) = la • a) (hLb : fieldPlus q (fieldMinus q b) = lb • b)
  (hθa : torusScaleAlgHom q 1 q a = a) (hθb : torusScaleAlgHom q 1 q b = b)

include hθa in
/-- The counit kills the tail. -/
theorem counit_Ytail (s : ℕ) : ∀ y ∈ Ytail q a b s, counit q y = 0 := by
  have hle : Ytail q a b s ≤ LinearMap.ker (counit q).toLinearMap := by
    refine Submodule.span_le.mpr ?_
    rintro x ⟨i, hi, rfl | rfl⟩
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, AlgHom.toLinearMap_apply]
      rw [uP, map_mul, counit_chainF q a hθa hp, zero_mul]
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
      simp only [SetLike.mem_coe, LinearMap.mem_ker, AlgHom.toLinearMap_apply]
      rw [uM, map_mul, counit_chainE q a hθa hp, zero_mul]
  intro y hy; exact hle hy

include hθa in
theorem counit_wN (s i : ℕ) (hi : i ≠ s + 1) : counit q (wN q a b s i) = 0 := by
  rcases lt_or_gt_of_ne hi with h | h
  · rw [wN_le q a b (by omega), show s + 1 - i = (s - i) + 1 by omega, uM, map_mul,
      counit_chainE q a hθa hp, zero_mul]
  · rw [wN_gt q a b (by omega), show i - (s + 1) = (i - (s + 2)) + 1 by omega, uP, map_mul,
      counit_chainF q a hθa hp, zero_mul]

variable [LinearOrder K] [IsStrictOrderedRing K]

include hka hkb hLa hLb hθa in
/-- **The counit of a Lagrange square is a nonnegative multiple of `ε(a) ε(b)`.** If `a`, `b`
are `k`-invariant, `θ`-invariant Casimir eigenvectors with `λ_a, λ_b > λ_i` for `i < s` and
`λ_a = λ_s` or `λ_b = λ_s`, then `ε(g(L)² (a b)) = ε(a) ε(b) t` with `t ≥ 0`. -/
theorem counit_aeval_sq (hq0 : 0 < (q : K)) (s : ℕ) (hs : (la - lam q s) * (lb - lam q s) = 0)
    (hla : ∀ i < s, lam q i < la) (hlb : ∀ i < s, lam q i < lb) (g : K[X]) :
    ∃ t : K, 0 ≤ t ∧
      counit q (aeval (lap q) (g * g) (a * b)) = counit q a * counit q b * t := by
  set N := 2 * s + 1 with hN
  set d' : ℕ → K := fun j => dN q la lb s (j + 1)
  set U' : ℕ → K := fun j => UN q la lb s (j + 1)
  set W' : ℕ → K := fun j => WN q la lb s (j + 1)
  set T := tri N d' U' W'
  set w : Fin N → OqSU2 K q := fun i => wN q a b s (i + 1)
  have hY := lap_Ytail q hp a b la lb hka hkb hLa hLb s hs
  have hw0 : wN q a b s 0 ∈ Ytail q a b s := by
    rw [wN_le q a b (Nat.zero_le s)]; exact uM_mem_Ytail q a b (by omega)
  have hT : ∀ j : Fin N, lap q (w j) - ∑ i, T i j • w i ∈ Ytail q a b s := by
    intro j
    have hc := tri_col_sum N d' U' W' (fun i => wN q a b s (i + 1)) j
    simp only [w, T, hc, lap_apply]
    rw [lap_wN q hp a b la lb hka hkb hLa hLb s (j + 1) (by omega), Nat.add_sub_cancel]
    by_cases h1 : (j : ℕ) + 1 < N <;> by_cases h2 : 1 ≤ (j : ℕ)
    · rw [if_pos h1, if_pos h2, show (j : ℕ) - 1 + 1 = j by omega, sub_self]
      exact zero_mem _
    · rw [if_pos h1, if_neg h2, show (j : ℕ) = 0 by omega]
      convert Submodule.smul_mem _ (W' 0) hw0 using 1
      simp only [d', U', W', zero_add]; abel
    · rw [if_neg h1, if_pos h2, show (j : ℕ) - 1 + 1 = j by omega]
      have hy : wN q a b s (j + 1 + 1) ∈ Ytail q a b s := by
        rw [wN_gt q a b (by omega)]; exact uP_mem_Ytail q a b (by omega)
      convert Submodule.smul_mem _ (U' j) hy using 1
      simp only [d', U', W']; abel
    · rw [if_neg h1, if_neg h2]
      have hj0 : (j : ℕ) = 0 := by omega
      have hy : wN q a b s (j + 1 + 1) ∈ Ytail q a b s := by
        rw [wN_gt q a b (by omega)]; exact uP_mem_Ytail q a b (by omega)
      rw [hj0] at hy ⊢
      convert add_mem (Submodule.smul_mem _ (U' 0) hy) (Submodule.smul_mem _ (W' 0) hw0) using 1
      simp only [d', U', W', zero_add]; abel
  have hφY : ∀ y ∈ Ytail q a b s, (counit q).toLinearMap y = 0 := counit_Ytail q hp a b hθa s
  set i₀ : Fin N := ⟨s, by omega⟩
  have hwi₀ : w i₀ = a * b := by
    simp only [w, i₀]
    rw [wN_gt q a b (by omega), Nat.sub_self]; rfl
  have hφw : ∀ i, (counit q).toLinearMap (w i) = if i = i₀ then counit q (a * b) else 0 := by
    intro i
    by_cases h : i = i₀
    · rw [if_pos h, h, hwi₀]; rfl
    · rw [if_neg h]
      exact counit_wN q hp a b hθa s (i + 1) (fun h' => h (Fin.ext (by simp [i₀]; omega)))
  have key := phi_aeval_chain hY hT (counit q).toLinearMap hφY i₀ (counit q (a * b)) hφw (g * g)
  rw [hwi₀, AlgHom.toLinearMap_apply, map_mul (aeval T)] at key
  -- positivity of the couplings
  have hP0 : (0 : K) < PP := mul_pos hq0 hq0
  have hr0 : (0 : K) < qi * qi := mul_pos (qi_pos q hq0) (qi_pos q hq0)
  have hmu_a : ∀ j < s, 0 < muC q la j := fun j hj => mul_pos (pow_pos hP0 j) (sub_pos.mpr (hla j hj))
  have hnu_a : ∀ j < s, 0 < nuC q la j := fun j hj => mul_pos (pow_pos hr0 _) (sub_pos.mpr (hla j hj))
  have hmu_b : ∀ j < s, 0 < muC q lb j := fun j hj => mul_pos (pow_pos hP0 j) (sub_pos.mpr (hlb j hj))
  have hnu_b : ∀ j < s, 0 < nuC q lb j := fun j hj => mul_pos (pow_pos hr0 _) (sub_pos.mpr (hlb j hj))
  have hpos : ∀ k, k + 1 < N → 0 < U' k * W' (k + 1) := by
    intro k hk
    simp only [U', W', UN, WN]
    by_cases h : k + 1 ≤ s
    · rw [if_pos h, if_pos (show k + 1 + 1 ≤ s + 1 by omega)]
      exact mul_pos (mul_pos (mul_pos (pow_pos hP0 _) (hnu_a _ (by omega))) (hmu_b _ (by omega)))
        (mul_pos hP0 (pow_pos hP0 _))
    · rw [if_neg h, if_neg (show ¬ k + 1 + 1 ≤ s + 1 by omega)]
      exact mul_pos (pow_pos hr0 _) (mul_pos (mul_pos (mul_pos hP0 (pow_pos hr0 _))
        (hmu_a _ (by omega))) (hnu_b _ (by omega)))
  have hU : ∀ k, k + 1 < N → IsUnit (U' k) := by
    intro k hk; refine IsUnit.mk0 _ fun h0 => ?_
    have := hpos k hk; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  set ω : Fin N → K := fun i => triWeight U' W' i
  have hω : ∀ i, 0 < ω i := fun i => triWeight_pos hpos hU i i.isLt
  have hsym : ∀ i j, ω i * T i j = ω j * T j i := fun i j => tri_symm d' hU i j
  refine ⟨(aeval T g * aeval T g) i₀ i₀, diag_sq_nonneg ω hω hsym g i₀, ?_⟩
  rw [key, map_mul]

end Assembly

/-! ## The theorem -/

section Main

variable [LinearOrder K] [IsStrictOrderedRing K]

omit hp in
/-- `h(p_k²) > 0`. -/
theorem haar_jacobiPoly_sq_pos (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (k : ℕ) :
    0 < haarState q (ev q (jacobiPoly q k) * ev q (jacobiPoly q k)) := by
  have hp := QLegendreRecurrence.hp_of_pos_ne_one q hq0 hq1
  have hc := coeff_jacobiPoly_ne_zero q hp k
  have e : jacobiPoly q k = (jacobiPoly q k).coeff k • QLegendreNorm.mp q k := by
    rw [QLegendreNorm.mp, smul_smul, mul_inv_cancel₀ hc, one_smul]
  have h1 := QLegendreNorm.haar_mp_mul_top q hp (jacobiPoly_mem q k)
  nth_rw 1 [e]
  rw [map_smul, smul_mul_assoc, map_smul, smul_eq_mul, h1, ← mul_assoc]
  exact mul_pos (mul_self_pos.mpr hc) (QLegendreRecurrence.H_pos_of_pos_ne_one q hq0 hq1 k)

omit hp in
/-- **Triple-product positivity.** For `0 < q` with `q² ≠ 1` in an ordered field, the Haar
state of a product of three little q-Jacobi polynomials of the Cartan block is nonnegative:
`h(p_k · p_m p_n) ≥ 0` for all `k, m, n`. -/
theorem haar_triple_nonneg (hq0 : 0 < (q : K)) (hq1 : (q : K) * q ≠ 1) (k m n : ℕ) :
    0 ≤ haarState q (ev q (jacobiPoly q k) * ev q (jacobiPoly q m * jacobiPoly q n)) := by
  have hp := QLegendreRecurrence.hp_of_pos_ne_one q hq0 hq1
  have hq : ∀ n, qSqNum q n ≠ 0 := qSqNum_ne_zero_of_not_root q hp
  have hmono := lam_strictMono q hq0 hq1
  rcases lt_or_ge (m + n) k with hk | hk
  · rw [map_mul (ev q), TriadEigenSigns.haarState_triple_eq_zero q hp hk]
  -- the Lagrange square `ℓ²`, `ℓ = Π_{j ≤ m+n, j ≠ k} (X − λ_j)`
  set ℓ : K[X] := ∏ j ∈ (range (m + n + 1)).erase k, (X - C (lam q j)) with hℓ
  set P := jacobiPoly q m * jacobiPoly q n
  set Qp := aeval (Lp q) (ℓ * ℓ) P
  -- `ℓ²(L) (p_m p_n)` is a `λ_k`-eigenvector, hence `A p_k`
  have hchar : (X - C (lam q k)) * (ℓ * ℓ) = ℓ * charPoly q (m + n) := by
    rw [charPoly, ← mul_prod_erase (range (m + n + 1)) (fun j => X - C (lam q j))
      (mem_range.mpr (by omega : k < m + n + 1))]
    ring
  have hQ : Lp q Qp = lam q k • Qp := by
    have h0 := charPoly_annihilates q (m + n) (TriadEigenSigns.jacobi_mul_mem q m n)
    have e : aeval (Lp q) ((X - C (lam q k)) * (ℓ * ℓ)) P = 0 := by
      rw [hchar, map_mul (aeval (Lp q)), Module.End.mul_apply, h0, map_zero]
    rw [map_mul (aeval (Lp q)), Module.End.mul_apply, aeval_X_sub_C_apply] at e
    exact sub_eq_zero.mp e
  have hQs := eigen_eq_smul q hp k hQ
  set A := Qp.coeff k / (jacobiPoly q k).coeff k
  -- the counit: `ε(ℓ²(L)(p_m p_n)) = p_m(0) p_n(0) t`, `t ≥ 0`
  set a := ev q (jacobiPoly q m)
  set b := ev q (jacobiPoly q n)
  have hL : ∀ j, fieldPlus q (fieldMinus q (ev q (jacobiPoly q j))) =
      lam q j • ev q (jacobiPoly q j) := by
    intro j; rw [← lap_apply, ← ev_Lp, Lp_jacobiPoly, map_smul]
  set s := min m n
  have hs : (lam q m - lam q s) * (lam q n - lam q s) = 0 := by
    rcases le_total m n with h | h
    · rw [show s = m from min_eq_left h, sub_self, zero_mul]
    · rw [show s = n from min_eq_right h, sub_self, mul_zero]
  obtain ⟨t, ht, hct⟩ := counit_aeval_sq q hp a b (lam q m) (lam q n) (torus_ev q _ _ _)
    (torus_ev q _ _ _) (hL m) (hL n) (torus_ev q _ _ _) hq0 s hs
    (fun i hi => hmono (lt_of_lt_of_le hi (min_le_left m n)))
    (fun i hi => hmono (lt_of_lt_of_le hi (min_le_right m n))) ℓ
  have hev : ev q Qp = aeval (lap q) (ℓ * ℓ) (a * b) := by rw [ev_aeval, show ev q P = a * b from map_mul (ev q) _ _]
  have hA : 0 ≤ A := by
    have e1 : counit q (ev q Qp) = A * (jacobiPoly q k).eval 0 := by
      rw [counit_ev, hQs, smul_eq_C_mul, eval_mul, eval_C]
    rw [hev, hct, counit_ev, counit_ev] at e1
    have h0 : 0 ≤ A * (jacobiPoly q k).eval 0 := by
      rw [← e1]
      exact mul_nonneg (mul_nonneg (eval_zero_jacobiPoly_pos q hq0 hq1 m).le
        (eval_zero_jacobiPoly_pos q hq0 hq1 n).le) ht
    exact (mul_nonneg_iff_of_pos_right (eval_zero_jacobiPoly_pos q hq0 hq1 k)).mp h0
  -- the Haar side: `ℓ(λ_k)² h(p_k p_m p_n) = A h(p_k²)`
  have hh := haar_aeval_symm q hq (ℓ * ℓ) (jacobiPoly q k) P
  rw [aeval_jacobiPoly, map_smul, smul_mul_assoc, map_smul, smul_eq_mul] at hh
  rw [show aeval (Lp q) (ℓ * ℓ) P = Qp from rfl, hQs] at hh
  rw [map_smul, mul_smul_comm, map_smul, smul_eq_mul] at hh
  have hℓ0 : ℓ.eval (lam q k) ≠ 0 := by
    rw [hℓ, eval_prod, prod_ne_zero_iff]
    intro j hj
    rw [eval_sub, eval_X, eval_C, sub_ne_zero]
    exact fun h => (mem_erase.mp hj).1 (hmono.injective h).symm
  have hE : 0 < (ℓ * ℓ).eval (lam q k) := by
    rw [eval_mul]; exact mul_self_pos.mpr hℓ0
  have h0 : 0 ≤ (ℓ * ℓ).eval (lam q k) *
      haarState q (ev q (jacobiPoly q k) * ev q P) := by
    rw [← hh]; exact mul_nonneg hA (haar_jacobiPoly_sq_pos q hq0 hq1 k).le
  exact (mul_nonneg_iff_of_pos_left hE).mp h0

end Main

end QOU.FluidDynamics.TriplePositivity
