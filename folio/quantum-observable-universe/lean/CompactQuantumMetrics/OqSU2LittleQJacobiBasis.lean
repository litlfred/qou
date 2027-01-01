import CompactQuantumMetrics.OqSU2CartanPairingNondegenerate
import Mathlib.RingTheory.Polynomial.Basic

/-!
# The little q-Jacobi eigenbasis exhausts the Cartan block

Thread "Audit the q-Bessel special-function dictionary" (2026-11-27). The owner asked for a
Lean proof that the sphere harmonics are **exhaustive**. On the Cartan (torus-biinvariant)
block `K[ζ]`, `ζ = βγ`, the q-Casimir `L = X₊X₋` acts lower-bidiagonally
(`lap_zeta_pow`). This file proves that its eigenpolynomials, the little q-Jacobi polynomials,
form a basis of `K[ζ]`, and that they are an orthogonal basis for the Haar pairing with
**nonzero** norms.

## Results (over a field `K`, `q : Kˣ`, `p = q²` not a root of unity)

* `Lp`: the operator `L` transported to `K[X]`, with `ev_Lp : ev (Lp P) = L (ev P)`.
* `lam n = [n]_{q⁻²} [n+1]_{q²}`: the diagonal of `L` (`lam_zero : lam 0 = 0`).
* `lam_mul_eq`: `lam k · (p − 1)² · p^k = p (p^k − 1)(p^{k+1} − 1)`.
* `lam_injective_of_not_root`: the eigenvalues are pairwise distinct.
* `charPoly_annihilates`: `Π_{k ≤ m} (L − lam k)` kills every polynomial of degree `≤ m`
  (the triangular Cayley–Hamilton step).
* `jacobiPoly n := Π_{k < n} (L − lam k) (X^n)`, with
  - `Lp_jacobiPoly`: `L p_n = lam n · p_n`,
  - `jacobiPoly_mem`, `coeff_jacobiPoly`: `deg p_n ≤ n` and the `X^n` coefficient is
    `Π_{k<n} (lam n − lam k) ≠ 0`.
* `jacobiPoly_span`: **the `p_n` span `K[X]`**. Every element of the Cartan block is a finite
  combination of little q-Jacobi polynomials. This is the exhaustiveness statement.
* `haarState_jacobiPoly_orthogonal`: `h(p_m p_n) = 0` for `m ≠ n`.
* `haarState_jacobiPoly_sq_isUnit`: `h(p_n²)` is a unit.

So on the Cartan block the little q-Jacobi polynomials are a complete orthogonal system with
nonzero norms, and the q-NS budget `h(X₊a · X₋a) = −q⁻² Σ_n lam_n c_n² h(p_n²)`
(`OqSU2BudgetLittleQJacobi`) is a genuine diagonalisation.

## Not established

* Positivity of `h(p_n²)` over an ordered field (#9646 has `h(a*a) ≥ 0`).
* The `q`-Bessel contraction limit (`E_q(2)`, Koelink 1994): analytic, outside this file.
* The other weight blocks: their pairing reduces to this one; see
  `QOU/FluidDynamics/q_ns_block_pairing_nondegenerate.lean`.

Everything is algebraic. No empirical value enters any proof. Sorry-free.
-/

namespace QOU.AlgebraicSubstrate.OqSU2

open Polynomial Finset

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-! ## The operator on `K[X]` -/

/-- Diagonal entry `lam k = [k]_{q⁻²} [k+1]_{q²}`. -/
noncomputable def lam (k : ℕ) : K := jk (qi * qi) k * jk ((q : K) * q) (k + 1)

/-- Subdiagonal entry of `L ζ^{k+1}`. -/
noncomputable def subd (k : ℕ) : K := jk (qi * qi) (k + 1) * ((q : K) * jk ((q : K) * q) (k + 1))

theorem lam_zero : lam q 0 = 0 := by simp [lam, jk]

/-- `L` on `X^n`. -/
noncomputable def lapX : ℕ → K[X]
  | 0 => 0
  | k + 1 => C (subd q k) * X ^ k + C (lam q (k + 1)) * X ^ (k + 1)

/-- `L` transported to `K[X]`. -/
noncomputable def Lp : K[X] →ₗ[K] K[X] :=
  lsum fun n => LinearMap.smulRight LinearMap.id (lapX q n)

theorem Lp_monomial (n : ℕ) (c : K) : Lp q (monomial n c) = c • lapX q n := by
  simp [Lp, lsum_apply, sum_monomial_index]

theorem Lp_X_pow (n : ℕ) : Lp q (X ^ n) = lapX q n := by
  rw [← monomial_one_right_eq_X_pow, Lp_monomial, one_smul]

theorem ev_lapX (n : ℕ) : ev q (lapX q n) = lap q (zetaB q ^ n) := by
  cases n with
  | zero => simp [lapX, lap_one]
  | succ k =>
    rw [lap_zeta_pow, lapX, map_add, map_mul, map_mul, map_pow, map_pow]
    simp only [ev, aeval_C, aeval_X, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul,
      lam, subd]

/-- `ev ∘ Lp = L ∘ ev`. -/
theorem ev_Lp (P : K[X]) : ev q (Lp q P) = lap q (ev q P) := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ => simp only [map_add, h₁, h₂]
  | monomial n c => rw [Lp_monomial, map_smul, ev_lapX, ev_monomial, map_smul]

/-! ## Triangularity -/

theorem CX_mem (a : K) {j n : ℕ} (h : j < n) : C a * X ^ j ∈ degreeLT K n := by
  rw [mem_degreeLT]
  exact (degree_C_mul_X_pow_le j a).trans_lt (by exact_mod_cast h)

theorem X_pow_mem {j n : ℕ} (h : j < n) : (X ^ j : K[X]) ∈ degreeLT K n := by
  simpa using CX_mem (1 : K) h

theorem lapX_mem (k : ℕ) : lapX q k ∈ degreeLT K (k + 1) := by
  cases k with
  | zero => simp [lapX]
  | succ k =>
    exact Submodule.add_mem _ (CX_mem _ (by omega)) (CX_mem _ (by omega))

/-- A submodule that contains `1, X, …, X^{n−1}` contains every polynomial of degree below `n`. -/
theorem degreeLT_le_of_X_pow {K : Type*} [Semiring K] {n : ℕ} {W : Submodule K K[X]}
    (h : ∀ k < n, (X : K[X]) ^ k ∈ W) : degreeLT K n ≤ W := by
  intro P hP
  have hsum : P = ∑ k ∈ Finset.range n, P.coeff k • (X : K[X]) ^ k := by
    ext j
    simp only [finset_sum_coeff, coeff_smul, coeff_X_pow, smul_eq_mul, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq, Finset.mem_range]
    split_ifs with hj
    · rfl
    · exact coeff_eq_zero_of_degree_lt
        ((mem_degreeLT.mp hP).trans_le (by exact_mod_cast not_lt.mp hj))
  rw [hsum]
  exact W.sum_mem fun k hk => W.smul_mem _ (h k (Finset.mem_range.mp hk))

/-- `(L − lam m)` maps degree `≤ m` into degree `< m`. -/
theorem Lp_sub_mem (m : ℕ) {P : K[X]} (hP : P ∈ degreeLT K (m + 1)) :
    Lp q P - lam q m • P ∈ degreeLT K m := by
  let M : K[X] →ₗ[K] K[X] := Lp q - lam q m • LinearMap.id
  have hM : ∀ R, M R = Lp q R - lam q m • R := fun R => rfl
  suffices h : degreeLT K (m + 1) ≤ (degreeLT K m).comap M by
    have := h hP; rwa [Submodule.mem_comap, hM] at this
  refine degreeLT_le_of_X_pow fun k hk => ?_
  rw [Submodule.mem_comap, hM, Lp_X_pow]
  rcases Nat.lt_or_ge k m with hkm | hkm
  · exact Submodule.sub_mem _ ((degreeLT_mono hkm) (lapX_mem q k))
      (Submodule.smul_mem _ _ (X_pow_mem hkm))
  · have hk' : k = m := by omega
    subst hk'
    cases k with
    | zero => simp [lapX, lam_zero]
    | succ j =>
      have : lapX q (j + 1) - lam q (j + 1) • X ^ (j + 1) = C (subd q j) * X ^ j := by
        rw [lapX, smul_eq_C_mul]; ring
      rw [this]; exact CX_mem _ (by omega)

theorem eq_zero_of_mem_degreeLT_zero {P : K[X]} (h : P ∈ degreeLT K 0) : P = 0 := by
  rw [mem_degreeLT, Nat.cast_zero] at h
  by_contra hP
  exact absurd h (not_lt.mpr (zero_le_degree_iff.mpr hP))

/-- `L − a` as an endomorphism: `aeval Lp (X − C a)`. -/
theorem aeval_X_sub_C_apply (a : K) (P : K[X]) :
    aeval (Lp q) (X - C a) P = Lp q P - a • P := by
  simp [Algebra.algebraMap_eq_smul_one]

/-- `Π_{k ≤ m} (X − lam k)`. -/
noncomputable def charPoly (m : ℕ) : K[X] := ∏ k ∈ range (m + 1), (X - C (lam q k))

/-- **Triangular Cayley–Hamilton.** `Π_{k ≤ m}(L − lam k)` kills degree `≤ m`. -/
theorem charPoly_annihilates (m : ℕ) {P : K[X]} (hP : P ∈ degreeLT K (m + 1)) :
    aeval (Lp q) (charPoly q m) P = 0 := by
  induction m generalizing P with
  | zero =>
    have := Lp_sub_mem q 0 hP
    rw [charPoly, prod_range_one, aeval_X_sub_C_apply]
    exact eq_zero_of_mem_degreeLT_zero this
  | succ m ih =>
    rw [charPoly, prod_range_succ, map_mul, Module.End.mul_apply, aeval_X_sub_C_apply]
    exact ih (Lp_sub_mem q (m + 1) hP)

/-- `(L − a)` keeps degree `≤ m` and scales the `X^m` coefficient by `lam m − a`. -/
theorem Lp_sub_coeff (m : ℕ) (a : K) {P : K[X]} (hP : P ∈ degreeLT K (m + 1)) :
    Lp q P - a • P ∈ degreeLT K (m + 1) ∧
      (Lp q P - a • P).coeff m = (lam q m - a) * P.coeff m := by
  have h1 := Lp_sub_mem q m hP
  have hsplit : Lp q P - a • P = (Lp q P - lam q m • P) + (lam q m - a) • P := by
    rw [sub_smul]; abel
  refine ⟨?_, ?_⟩
  · rw [hsplit]
    exact Submodule.add_mem _ (degreeLT_mono (Nat.le_succ m) h1) (Submodule.smul_mem _ _ hP)
  · rw [hsplit, coeff_add, coeff_smul, smul_eq_mul]
    have : (Lp q P - lam q m • P).coeff m = 0 :=
      coeff_eq_zero_of_degree_lt ((mem_degreeLT.mp h1).trans_le le_rfl)
    rw [this, zero_add]

/-! ## The eigenpolynomials -/

/-- The little q-Jacobi polynomial `p_n = Π_{k<n} (L − lam k) X^n`. -/
noncomputable def jacobiPoly (n : ℕ) : K[X] :=
  aeval (Lp q) (∏ k ∈ range n, (X - C (lam q k))) (X ^ n)

theorem jacobiPoly_aux (n j : ℕ) :
    aeval (Lp q) (∏ k ∈ range j, (X - C (lam q k))) (X ^ n) ∈ degreeLT K (n + 1) ∧
      (aeval (Lp q) (∏ k ∈ range j, (X - C (lam q k))) (X ^ n)).coeff n =
        ∏ k ∈ range j, (lam q n - lam q k) := by
  induction j with
  | zero => simp [X_pow_mem (Nat.lt_succ_self n)]
  | succ j ih =>
    rw [prod_range_succ, mul_comm, map_mul, Module.End.mul_apply, aeval_X_sub_C_apply,
      prod_range_succ]
    obtain ⟨h1, h2⟩ := Lp_sub_coeff q n (lam q j) ih.1
    exact ⟨h1, by rw [h2, ih.2, mul_comm]⟩

theorem jacobiPoly_mem (n : ℕ) : jacobiPoly q n ∈ degreeLT K (n + 1) := (jacobiPoly_aux q n n).1

theorem coeff_jacobiPoly (n : ℕ) :
    (jacobiPoly q n).coeff n = ∏ k ∈ range n, (lam q n - lam q k) := (jacobiPoly_aux q n n).2

/-- **Eigen-equation.** `L p_n = lam n · p_n`. -/
theorem Lp_jacobiPoly (n : ℕ) : Lp q (jacobiPoly q n) = lam q n • jacobiPoly q n := by
  have h := charPoly_annihilates q n (X_pow_mem (K := K) (Nat.lt_succ_self n))
  rw [charPoly, prod_range_succ, mul_comm, map_mul, Module.End.mul_apply,
    aeval_X_sub_C_apply] at h
  exact sub_eq_zero.mp h

/-! ## Distinct eigenvalues -/

theorem lam_mul_eq (k : ℕ) :
    lam q k * ((q : K) * q - 1) ^ 2 * ((q : K) * q) ^ k =
      (q : K) * q * (((q : K) * q) ^ k - 1) * (((q : K) * q) ^ (k + 1) - 1) := by
  have hA := jk_mul_sub_one (qi * qi) k
  have hB := jk_mul_sub_one ((q : K) * q) (k + 1)
  have hqi : qi * (q : K) = 1 := by simp
  have hr : (qi * qi) ^ k * ((q : K) * q) ^ k = 1 := by
    rw [← mul_pow]; rw [show qi * qi * ((q : K) * q) = (qi * q) * (qi * q) by ring, hqi]; simp
  have hrp : (qi * qi) * ((q : K) * q) = 1 := by
    rw [show qi * qi * ((q : K) * q) = (qi * q) * (qi * q) by ring, hqi, one_mul]
  have hA' : jk (qi * qi) k * ((q : K) * q) ^ k * ((q : K) * q - 1) =
      (q : K) * q * (((q : K) * q) ^ k - 1) := by
    linear_combination (-(((q : K) * q) ^ (k + 1))) * hA +
      (jk (qi * qi) k * ((q : K) * q) ^ k) * hrp + (-((q : K) * q)) * hr
  unfold lam
  linear_combination ((q : K) * q - 1) * jk ((q : K) * q) (k + 1) * hA' +
    ((q : K) * q * (((q : K) * q) ^ k - 1)) * hB

theorem lam_injective_of_not_root [IsDomain K] (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1)
    {k n : ℕ} (hkn : k < n) : lam q n ≠ lam q k := by
  intro heq
  set p : K := (q : K) * q
  have hq0 : (q : K) ≠ 0 := q.ne_zero
  have hp0 : p ≠ 0 := mul_ne_zero hq0 hq0
  have hp1 : p - 1 ≠ 0 := fun h0 => hp 0 (by rw [zero_add, pow_one]; exact sub_eq_zero.mp h0)
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hkn
  have en := lam_mul_eq q (k + d + 1)
  have ek := lam_mul_eq q k
  set u := p ^ k
  set v := p ^ (d + 1)
  have hu : p ^ (k + d + 1) = u * v := by rw [add_assoc, pow_add]
  have hu1 : p ^ (k + d + 1 + 1) = p * u * v := by rw [pow_succ, hu]; ring
  have hk1 : p ^ (k + 1) = p * u := by rw [pow_succ]; ring
  rw [hu, hu1] at en
  rw [hk1] at ek
  have hu0 : u ≠ 0 := pow_ne_zero _ hp0
  have key : p * ((v - 1) * (p * u ^ 2 * v - 1)) = 0 := by
    rw [heq] at en
    linear_combination (-1 : K) * en + v * ek
  have hv : v - 1 ≠ 0 := fun h0 => hp d (sub_eq_zero.mp h0)
  have hw : p * u ^ 2 * v - 1 ≠ 0 := by
    intro h0
    have : p ^ (2 * k + d + 1 + 1) = 1 := by
      have e : p ^ (2 * k + d + 1 + 1) = p * u ^ 2 * v := by
        simp only [u, v]; ring
      rw [e]; exact sub_eq_zero.mp h0
    exact hp _ this
  exact mul_ne_zero hp0 (mul_ne_zero hv hw) key

theorem coeff_jacobiPoly_ne_zero [IsDomain K] (hp : ∀ m : ℕ, ((q : K) * q) ^ (m + 1) ≠ 1) (n : ℕ) :
    (jacobiPoly q n).coeff n ≠ 0 := by
  rw [coeff_jacobiPoly, prod_ne_zero_iff]
  intro k hk
  exact sub_ne_zero.mpr (lam_injective_of_not_root q hp (mem_range.mp hk))

/-- **Eigenvalue gaps are units** when every `1 − q^{2(m+1)}` is (over a field: `q²` not a
root of unity, where this is `lam_injective_of_not_root`). -/
theorem lam_sub_isUnit (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) {k n : ℕ}
    (hkn : k < n) : IsUnit (lam q n - lam q k) := by
  set p : K := (q : K) * q
  have hp0 : IsUnit p := by simp [p]
  have hm1 : ∀ m : ℕ, IsUnit (p ^ (m + 1) - 1) := fun m => by
    rw [show p ^ (m + 1) - 1 = -(1 - p ^ (m + 1)) by ring]; exact (hu m).neg
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hkn
  have en := lam_mul_eq q (k + d + 1)
  have ek := lam_mul_eq q k
  set u := p ^ k
  set v := p ^ (d + 1)
  have hu' : p ^ (k + d + 1) = u * v := by rw [add_assoc, pow_add]
  have hu1 : p ^ (k + d + 1 + 1) = p * u * v := by rw [pow_succ, hu']; ring
  have hk1 : p ^ (k + 1) = p * u := by rw [pow_succ]; ring
  rw [hu', hu1] at en
  rw [hk1] at ek
  have key : (lam q (k + d + 1) - lam q k) * ((p - 1) ^ 2 * u * v) =
      p * ((v - 1) * (p * u ^ 2 * v - 1)) := by
    linear_combination en - v * ek
  have hw : p * u ^ 2 * v - 1 = p ^ (2 * k + d + 1 + 1) - 1 := by
    simp only [u, v]; ring
  have hR : IsUnit (p * ((v - 1) * (p * u ^ 2 * v - 1))) :=
    hp0.mul ((hm1 d).mul (hw ▸ hm1 _))
  rw [← key] at hR
  exact isUnit_of_mul_isUnit_left hR

/-- The leading coefficient of `p_n` is a unit. -/
theorem coeff_jacobiPoly_isUnit_of_one_sub (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (n : ℕ) : IsUnit ((jacobiPoly q n).coeff n) := by
  rw [coeff_jacobiPoly, IsUnit.prod_iff]
  exact fun k hk => lam_sub_isUnit q hu (mem_range.mp hk)

/-! ## Exhaustiveness -/

/-- **The little q-Jacobi polynomials span `K[X]`.** -/
theorem jacobiPoly_span (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1))) :
    Submodule.span K (Set.range (jacobiPoly q)) = ⊤ := by
  set S := Submodule.span K (Set.range (jacobiPoly q))
  have hlt : ∀ n, degreeLT K n ≤ S := by
    intro n
    induction n with
    | zero => intro P hP; rw [eq_zero_of_mem_degreeLT_zero hP]; exact S.zero_mem
    | succ n ih =>
      refine degreeLT_le_of_X_pow fun k hk => ?_
      rcases Nat.lt_or_ge k n with hkn | hkn
      · exact ih (X_pow_mem hkn)
      · have hk' : k = n := by omega
        subst hk'
        set c := (jacobiPoly q k).coeff k
        have hc : IsUnit c := coeff_jacobiPoly_isUnit_of_one_sub q hu k
        have hrest : jacobiPoly q k - c • X ^ k ∈ degreeLT K k := by
          rw [mem_degreeLT, degree_lt_iff_coeff_zero]
          intro m hm
          have hmem := mem_degreeLT.mp (jacobiPoly_mem q k)
          rcases Nat.lt_or_ge k m with h | h
          · rw [coeff_sub, coeff_smul, coeff_X_pow, if_neg (by omega), smul_zero, sub_zero]
            exact coeff_eq_zero_of_degree_lt (hmem.trans_le (by exact_mod_cast h))
          · have : m = k := by omega
            subst this
            rw [coeff_sub, coeff_smul, coeff_X_pow, if_pos rfl, smul_eq_mul, mul_one, sub_self]
        have hx : (X ^ k : K[X]) = ((hc.unit⁻¹ : Kˣ) : K) • (jacobiPoly q k - (jacobiPoly q k - c • X ^ k)) := by
          rw [sub_sub_cancel, smul_smul, IsUnit.val_inv_mul, one_smul]
        rw [hx]
        exact S.smul_mem _ (S.sub_mem (Submodule.subset_span ⟨k, rfl⟩) (ih hrest))
  rw [eq_top_iff]
  intro P _
  exact hlt (P.natDegree + 1)
    (mem_degreeLT.mpr (degree_le_natDegree.trans_lt (by exact_mod_cast Nat.lt_succ_self _)))

/-! ## Orthogonality with nonzero norms -/

theorem lap_ev_jacobiPoly (n : ℕ) :
    lap q (ev q (jacobiPoly q n)) = lam q n • ev q (jacobiPoly q n) := by
  rw [← ev_Lp, Lp_jacobiPoly, map_smul]

/-- **Orthogonality.** `h(p_m p_n) = 0` for `m ≠ n`. -/
theorem haarState_jacobiPoly_orthogonal (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    {m n : ℕ} (hmn : m ≠ n) :
    haarState q (ev q (jacobiPoly q m) * ev q (jacobiPoly q n)) = 0 := by
  refine haarState_eigen_orthogonal q (qSqNum_isUnit q hu) (lap_ev_jacobiPoly q m)
    (lap_ev_jacobiPoly q n) ?_
  rcases Nat.lt_or_gt_of_ne hmn with h | h
  · rw [← neg_sub]
    exact (lam_sub_isUnit q hu h).neg
  · exact lam_sub_isUnit q hu h

/-- **The norms are units.** An ideal that contains `h(p_n²)` contains `h(p_n(ζ) Q(ζ))` for every
`Q`, hence every coefficient of `p_n`, and the leading one is a unit. -/
theorem haarState_jacobiPoly_sq_isUnit (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
    (n : ℕ) :
    IsUnit (haarState q (ev q (jacobiPoly q n) * ev q (jacobiPoly q n))) := by
  refine isUnit_of_forall_ideal fun I h0 => ?_
  have hall : ∀ Q : K[X], haarState q (ev q (jacobiPoly q n) * ev q Q) ∈ I := by
    intro Q
    have hQ : Q ∈ Submodule.span K (Set.range (jacobiPoly q)) := by
      rw [jacobiPoly_span q hu]; trivial
    induction hQ using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨m, rfl⟩ := hx
      by_cases hmn : n = m
      · subst hmn; exact h0
      · rw [haarState_jacobiPoly_orthogonal q hu hmn]; exact I.zero_mem
    | zero => simp
    | add x y _ _ hx hy => rw [map_add, mul_add, map_add]; exact I.add_mem hx hy
    | smul a x _ hx => rw [map_smul, mul_smul_comm, map_smul]; exact I.mul_mem_left a hx
  exact ⟨_, coeff_mem_of_haarState_mem q hu I _
    (fun i => by simpa [ev, map_pow] using hall (X ^ i)) n, coeff_jacobiPoly_isUnit_of_one_sub q hu n⟩

end QOU.AlgebraicSubstrate.OqSU2
