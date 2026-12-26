import MathlibExt.QHolonomic.Elimination
import MathlibExt.QHolonomic.Summation

/-!
# Multisums of proper q-hypergeometric terms are q-holonomic

Let `f(n, k₁, …, k_r)` be a proper q-hypergeometric term over a field `K`, in the sense of
`IsProper` (its zeros, such as `1/(q;q)_m = 0` for `m < 0`, are allowed), with finitely many nonzero
values for each `n`. Then `S(n) = Σ_k f(n, k)` satisfies a nonzero linear recurrence

  `Σ_{a,j} p_{j,a} · s^{κ a n} · S(n + j) = 0` for every `n ∈ ℤ`

(`IsProper.sum_isQHolonomic`), for any chosen integer `κ`. The recurrence of `Elimination` has
coefficients free of the `k_i`; `Summation` sums it over `k`.

The atoms are q-factorials (`isProper_invQfac`, `isProper_qfacStep`), powers (`isProper_zpow`) and
`s^{± m(m−1)/2}` (`isProper_tri`, `isProper_tri_neg`), each at an integer affine form.

-- Ref: [garoufalidis-le-2005] Garoufalidis, Lê, "The colored Jones function is q-holonomic", §2
-/

set_option autoImplicit false

open PowerSeries

namespace QHolonomic

variable {K : Type*} [Field K]

/-! ### The operators in `n` -/

/-- The value `Σ_j p_j(s^{κ n}) v(n + j)` of the operator `P = Σ_j p_j(M) L^j`. -/
noncomputable def opVal (s : K) (κ : ℤ) (P : Polynomial (Polynomial K)) (v : ℤ → K) (n : ℤ) : K :=
  P.sum fun j p => p.eval (s ^ (κ * n)) * v (n + j)

lemma opVal_add (s : K) (κ : ℤ) (P Q : Polynomial (Polynomial K)) (v : ℤ → K) (n : ℤ) :
    opVal s κ (P + Q) v n = opVal s κ P v n + opVal s κ Q v n :=
  Polynomial.sum_add_index P Q (fun j p => p.eval (s ^ (κ * n)) * v (n + j))
    (fun j => by simp only [Polynomial.eval_zero, zero_mul]) (fun j a b => by
      simp only [Polynomial.eval_add, add_mul])

/-- The action of the normally ordered `P = Σ_j p_j(M) L^j` on `v : ℤ → K`:
`n ↦ Σ_j p_j(s^{κ n}) v(n + j)`. -/
noncomputable def opAct (s : K) (κ : ℤ) :
    Polynomial (Polynomial K) →+ AddMonoid.End (ℤ → K) where
  toFun P :=
    { toFun := opVal s κ P
      map_zero' := funext fun n => by simp [opVal, Polynomial.sum]
      map_add' := fun v w => funext fun n => by
        simp only [opVal, Polynomial.sum, Pi.add_apply, mul_add, Finset.sum_add_distrib] }
  map_zero' := AddMonoidHom.ext fun v => funext fun n => by
    change opVal s κ 0 v n = 0
    exact Polynomial.sum_zero_index _
  map_add' P Q := AddMonoidHom.ext fun v => funext fun n => opVal_add s κ P Q v n

lemma opAct_apply (s : K) (κ : ℤ) (P : Polynomial (Polynomial K)) (v : ℤ → K) (n : ℤ) :
    opAct s κ P v n = P.sum fun j p => p.eval (s ^ (κ * n)) * v (n + j) := rfl

lemma isLocal_opAct (s : K) (κ : ℤ) : IsLocal (opAct s κ) := by
  intro P n
  refine ⟨(fun j : ℕ => n + (j : ℤ)) '' P.support, (Finset.finite_toSet _).image _,
    fun v hv => ?_⟩
  rw [opAct_apply]
  exact Finset.sum_eq_zero fun j hj => by
    change (P.coeff j).eval _ * v (n + j) = 0
    rw [hv _ (Set.mem_image_of_mem (fun j : ℕ => n + (j : ℤ)) hj), mul_zero]

lemma opAct_monomial (s : K) (κ : ℤ) (j a : ℕ) (c : K) (v : ℤ → K) (n : ℤ) :
    opAct s κ (Polynomial.monomial j (Polynomial.monomial a c)) v n
      = c * (s ^ (κ * n)) ^ a * v (n + j) := by
  rw [opAct_apply, Polynomial.sum_monomial_index _ _ (by simp), Polynomial.eval_monomial]

/-- **The multisum theorem.** The sum over `k ∈ ℤ^r` of a proper q-hypergeometric term
`f(n, k)`, of finite support in `k` for each `n`, satisfies a nonzero linear recurrence in `n` with
coefficients polynomial in `s^{κ n}`. -/
theorem IsProper.sum_isQHolonomic {s : K} (hs : s ≠ 0) {r : ℕ} {f : (Fin (r + 1) → ℤ) → K}
    (hf : IsProper s f) (hfin : ∀ n : ℤ, {k : Fin r → ℤ | f (Fin.cons n k) ≠ 0}.Finite) (κ : ℤ) :
    ∃ P : Polynomial (Polynomial K), P ≠ 0 ∧
      ∀ n : ℤ, opAct s κ P (fun n => ∑ᶠ k : Fin r → ℤ, f (Fin.cons n k)) n = 0 := by
  obtain ⟨H, c, hc, hrel⟩ := hf.elimination hs 0 κ
  let e : Fin (H + 1) × (Fin (r + 1) → Fin (H + 1)) → (Fin r →₀ ℕ) := fun j =>
    Finsupp.equivFunOnFinite.symm fun i => (j.2 i.succ : ℕ)
  let P : MvPolynomial (Fin r) (Polynomial (Polynomial K)) := ∑ j,
    MvPolynomial.monomial (e j)
      (Polynomial.monomial (j.2 0 : ℕ) (Polynomial.monomial (j.1 : ℕ) (c j)))
  have hP : P ≠ 0 := by
    intro h0
    refine hc (funext fun j₀ => ?_)
    have h1 := congrArg (fun Q => (((fun (p : MvPolynomial (Fin r) (Polynomial (Polynomial K))) => p.coeff (e j₀)) Q).coeff (j₀.2 0 : ℕ)).coeff
      (j₀.1 : ℕ)) h0
    simp only [P, MvPolynomial.coeff_sum, Polynomial.finset_sum_coeff, MvPolynomial.coeff_zero,
      Polynomial.coeff_zero, MvPolynomial.coeff_monomial] at h1
    rw [Finset.sum_eq_single j₀ (fun j _ hj => ?_) (fun h => absurd (Finset.mem_univ _) h)] at h1
    · simpa using h1
    · by_cases h2 : e j = e j₀
      · rw [if_pos h2, Polynomial.coeff_monomial]
        by_cases h3 : (j.2 0 : ℕ) = j₀.2 0
        · rw [if_pos h3, Polynomial.coeff_monomial, if_neg]
          intro h4
          refine hj (Prod.ext (Fin.ext h4) (funext fun i => ?_))
          refine Fin.cases (Fin.ext h3) (fun i => Fin.ext ?_) i
          exact DFunLike.congr_fun h2 i
        · rw [if_neg h3, Polynomial.coeff_zero]
      · rw [if_neg h2, Polynomial.coeff_zero, Polynomial.coeff_zero]
  obtain ⟨p, hp, h0⟩ := exists_ne_zero_of_annihilates_mv (isLocal_opAct s κ) r hP
    (F := fun k n => f (Fin.cons n k)) hfin (by
      funext x
      rw [map_sum]
      erw [AddMonoidHom.finset_sum_apply]
      rw [Finset.sum_apply, Pi.zero_apply,
        ← hrel (Fin.cons x.2 x.1)]
      refine Finset.sum_congr rfl fun j _ => ?_
      erw [actMv_monomial]; rw [opAct_monomial]
      refine congrArg _ (congrArg f (funext fun i => ?_))
      refine Fin.cases ?_ (fun i => ?_) i
      · simp
      · simp [e])
  exact ⟨p, hp, fun n => congrFun h0 n⟩

/-! ### Atoms -/

section Atoms

variable {σ : Type*} [Fintype σ]

/-- Powers `c^{l(x)}`. -/
theorem isProper_zpow {s : K} (hs : s ≠ 0) {c : K} (hc : c ≠ 0) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => c ^ (∑ i, l i * x i + a) := by
  have h : FirstOrder s fun m => (C (c ^ m) : K⟦X⟧) :=
    { P := 1, Q := Polynomial.C (C c)
      rec' := fun m => by
        rw [Polynomial.eval_one, Polynomial.eval_C, one_mul, ← map_mul, zpow_add_one₀ hc, mul_comm]
      ne := fun m => by rw [Polynomial.eval_one]; exact one_ne_zero }
  simpa only [constantCoeff_C] using h.isProper hs l a

/-- `m(m−1)/2`. -/
def tri (m : ℤ) : ℤ := m * (m - 1) / 2

lemma two_mul_tri (m : ℤ) : 2 * tri m = m * (m - 1) :=
  Int.mul_ediv_cancel' (Int.even_mul_pred_self m).two_dvd

lemma tri_add_one (m : ℤ) : tri (m + 1) = tri m + m := by
  have h1 := two_mul_tri m
  have h2 := two_mul_tri (m + 1)
  linarith

lemma mul_eq_tri (a b : ℤ) : a * b = tri (a + b) - tri a - tri b := by
  have h1 := two_mul_tri a
  have h2 := two_mul_tri b
  have h3 := two_mul_tri (a + b)
  linarith

/-- `s^{m(m−1)/2}` at `m = l(x)`. -/
theorem isProper_tri {s : K} (hs : s ≠ 0) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => s ^ tri (∑ i, l i * x i + a) := by
  have h : FirstOrder s fun m => (C (s ^ tri m) : K⟦X⟧) :=
    { P := 1, Q := Polynomial.X
      rec' := fun m => by
        rw [Polynomial.eval_one, Polynomial.eval_X, one_mul, ← map_mul, tri_add_one,
          zpow_add₀ hs, mul_comm]
      ne := fun m => by rw [Polynomial.eval_one]; exact one_ne_zero }
  simpa only [constantCoeff_C] using h.isProper hs l a

/-- `s^{−m(m−1)/2}` at `m = l(x)`. -/
theorem isProper_tri_neg {s : K} (hs : s ≠ 0) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => s ^ (-tri (∑ i, l i * x i + a)) := by
  have h : FirstOrder s fun m => (C (s ^ (-tri m)) : K⟦X⟧) :=
    { P := Polynomial.X, Q := 1
      rec' := fun m => by
        rw [Polynomial.eval_one, Polynomial.eval_X, one_mul, ← map_mul, tri_add_one,
          ← zpow_add₀ hs]
        congr 2; ring
      ne := fun m => by
        rw [Polynomial.eval_X]
        exact (map_ne_zero_iff _ PowerSeries.C_injective).2 (zpow_ne_zero _ hs) }
  simpa only [constantCoeff_C] using h.isProper hs l a

/-- `s^{l(x) l'(x)}` for two affine forms. -/
theorem isProper_zpow_mul {s : K} (hs : s ≠ 0) (l l' : σ → ℤ) (a a' : ℤ) :
    IsProper s fun x => s ^ ((∑ i, l i * x i + a) * (∑ i, l' i * x i + a')) := by
  have h := ((isProper_tri hs (l + l') (a + a')).mul hs (isProper_tri_neg hs l a)).mul hs
    (isProper_tri_neg hs l' a')
  convert h using 2 with x
  rw [← zpow_add₀ hs, ← zpow_add₀ hs, mul_eq_tri]
  congr 1
  have : ∑ i, (l + l') i * x i + (a + a')
      = (∑ i, l i * x i + a) + (∑ i, l' i * x i + a') := by
    simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib]; ring
  rw [this]; ring

/-- The factor `1 − (1 + ε^e) ρ^m` with `ρ = s^t`. -/
noncomputable def fac (ρ : K) (e : ℕ) (m : ℤ) : K⟦X⟧ := 1 - (1 + X ^ e) * C (ρ ^ m)

lemma constantCoeff_fac (ρ : K) {e : ℕ} (he : e ≠ 0) (m : ℤ) :
    constantCoeff (fac ρ e m) = 1 - ρ ^ m := by
  simp [fac, he]

lemma fac_zero (ρ : K) (e : ℕ) : fac ρ e 0 = -X ^ e := by simp [fac]

lemma fac_ne_zero {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) {e : ℕ} (he : e ≠ 0) (m : ℤ) :
    fac ρ e m ≠ 0 := by
  by_cases hm : m = 0
  · rw [hm, fac_zero]; exact neg_ne_zero.2 (pow_ne_zero _ X_ne_zero)
  · intro h
    have := constantCoeff_fac ρ he m
    rw [h, map_zero] at this
    exact hρ m hm (sub_eq_zero.1 this.symm).symm

lemma fac_mul_inv {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) {e : ℕ} (he : e ≠ 0) {m : ℤ}
    (hm : m ≠ 0) : fac ρ e m * (fac ρ e m)⁻¹ = 1 :=
  PowerSeries.mul_inv_cancel _ (by
    rw [constantCoeff_fac ρ he]; exact sub_ne_zero.2 (hρ m hm).symm)

/-- The polynomial whose value at `s^m` is `fac (s^t) e (m + 1)`. -/
noncomputable def facPoly (s : K) (t e : ℕ) : Polynomial K⟦X⟧ :=
  1 - Polynomial.C ((1 + X ^ e) * C (s ^ t)) * Polynomial.X ^ t

lemma eval_facPoly {s : K} (hs : s ≠ 0) (t e : ℕ) (m : ℤ) :
    (facPoly s t e).eval (C (s ^ m)) = fac (s ^ t) e (m + 1) := by
  simp only [facPoly, fac, Polynomial.eval_sub, Polynomial.eval_one, Polynomial.eval_mul,
    Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
  rw [mul_assoc, ← map_pow, ← map_mul, zpow_add_one₀ (pow_ne_zero _ hs), mul_comm (s ^ t),
    ← zpow_natCast (s ^ m), ← zpow_mul, ← zpow_natCast s t, ← zpow_mul, mul_comm m]

/-- `w_m = ∏_{j=1}^m (1 − ρ^j)`. -/
def qpoch (ρ : K) (m : ℕ) : K := ∏ j ∈ Finset.range m, (1 - ρ ^ (j + 1))

/-- The deformation of `m ↦ 1/w_m`, `0` for `m < 0`. -/
noncomputable def invSeq (ρ : K) : ℤ → K⟦X⟧
  | Int.ofNat n => ∏ j ∈ Finset.range n, (fac ρ 1 (j + 1))⁻¹
  | Int.negSucc n => ∏ j ∈ Finset.range (n + 1), fac ρ 1 (-(j : ℤ))

/-- The deformation of `m ↦ w_m`, `0` for `m < 0`. -/
noncomputable def stepSeq (ρ : K) : ℤ → K⟦X⟧
  | Int.ofNat n => ∏ j ∈ Finset.range n, (fac ρ 1 (j + 1) ^ 2 * (fac ρ 3 (j + 1))⁻¹)
  | Int.negSucc n => -X * ∏ j ∈ Finset.range n,
      (fac ρ 3 (-((j : ℤ) + 1)) * (fac ρ 1 (-((j : ℤ) + 1)))⁻¹ ^ 2)

lemma constantCoeff_invSeq (ρ : K) (m : ℤ) :
    constantCoeff (invSeq ρ m) = if 0 ≤ m then (qpoch ρ m.toNat)⁻¹ else 0 := by
  rcases m with n | n
  · rw [if_pos (by simp), invSeq, map_prod]
    change _ = (∏ j ∈ Finset.range n, _)⁻¹
    rw [← Finset.prod_inv_distrib]
    refine Finset.prod_congr rfl fun j _ => ?_
    rw [PowerSeries.constantCoeff_inv, constantCoeff_fac ρ one_ne_zero]
    norm_cast
  · rw [if_neg (by simp), invSeq, map_prod]
    exact Finset.prod_eq_zero (Finset.mem_range.2 n.succ_pos) (by
      rw [constantCoeff_fac ρ one_ne_zero]; simp)

lemma constantCoeff_stepSeq {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) (m : ℤ) :
    constantCoeff (stepSeq ρ m) = if 0 ≤ m then qpoch ρ m.toNat else 0 := by
  rcases m with n | n
  · rw [if_pos (by simp), stepSeq, map_prod]
    change _ = ∏ j ∈ Finset.range n, _
    refine Finset.prod_congr rfl fun j _ => ?_
    have h1 : (1 : K) - ρ ^ ((j : ℤ) + 1) ≠ 0 := sub_ne_zero.2 (hρ _ (by omega)).symm
    rw [map_mul, map_pow, PowerSeries.constantCoeff_inv, constantCoeff_fac ρ one_ne_zero,
      constantCoeff_fac ρ three_ne_zero, sq, mul_assoc, mul_inv_cancel₀ h1, mul_one]
    norm_cast
  · rw [if_neg (by simp), stepSeq, map_mul, map_neg, constantCoeff_X, neg_zero, zero_mul]

lemma invSeq_rec {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) (m : ℤ) :
    fac ρ 1 (m + 1) * invSeq ρ (m + 1) = invSeq ρ m := by
  rcases m with n | n
  · change fac ρ 1 ((n : ℤ) + 1) * invSeq ρ (Int.ofNat (n + 1)) = _
    rw [invSeq, invSeq, Finset.prod_range_succ, mul_left_comm,
      fac_mul_inv hρ one_ne_zero (by omega), mul_one]
  · rcases n with _ | n
    · change fac ρ 1 0 * invSeq ρ (Int.ofNat 0) = _
      simp [invSeq]
    · rw [show Int.negSucc (n + 1) + 1 = Int.negSucc n from rfl]
      conv_rhs => rw [invSeq, Finset.prod_range_succ]
      rw [invSeq, mul_comm]
      congr 2

lemma stepSeq_rec {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) (m : ℤ) :
    fac ρ 3 (m + 1) * stepSeq ρ (m + 1) = fac ρ 1 (m + 1) ^ 2 * stepSeq ρ m := by
  rcases m with n | n
  · change fac ρ 3 ((n : ℤ) + 1) * stepSeq ρ (Int.ofNat (n + 1)) = _
    rw [stepSeq, stepSeq, Finset.prod_range_succ]
    have h := fac_mul_inv hρ three_ne_zero (m := (n : ℤ) + 1) (by omega)
    change _ = fac ρ 1 ((n : ℤ) + 1) ^ 2 * _
    linear_combination (fac ρ 1 ((n : ℤ) + 1) ^ 2 * ∏ j ∈ Finset.range n,
      (fac ρ 1 (j + 1) ^ 2 * (fac ρ 3 (j + 1))⁻¹)) * h
  · rcases n with _ | n
    · change fac ρ 3 0 * stepSeq ρ (Int.ofNat 0) = fac ρ 1 0 ^ 2 * stepSeq ρ (Int.negSucc 0)
      rw [fac_zero, fac_zero, stepSeq, stepSeq]
      simp only [Finset.range_zero, Finset.prod_empty]
      ring
    · rw [show Int.negSucc (n + 1) + 1 = -((n : ℤ) + 1) from rfl]
      have h := fac_mul_inv hρ one_ne_zero (m := -((n : ℤ) + 1)) (by omega)
      rw [show stepSeq ρ (-((n : ℤ) + 1)) = stepSeq ρ (Int.negSucc n) from rfl, stepSeq, stepSeq,
        Finset.prod_range_succ]
      have h2 : fac ρ 1 (-((n : ℤ) + 1)) ^ 2 * (fac ρ 1 (-((n : ℤ) + 1)))⁻¹ ^ 2 = 1 := by
        rw [← mul_pow, h, one_pow]
      linear_combination (X * fac ρ 3 (-((n : ℤ) + 1)) * ∏ j ∈ Finset.range n,
        (fac ρ 3 (-((j : ℤ) + 1)) * (fac ρ 1 (-((j : ℤ) + 1)))⁻¹ ^ 2)) * h2

lemma zpow_pow_ne_one {s : K} (hs1 : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1) {t : ℕ} (ht : t ≠ 0) :
    ∀ m : ℤ, m ≠ 0 → (s ^ t) ^ m ≠ 1 := fun m hm => by
  rw [← zpow_natCast, ← zpow_mul]
  exact hs1 _ (mul_ne_zero (by exact_mod_cast ht) hm)

/-- **`1/w_m` at `m = l(x)`, read as `0` for `m < 0`**, with `w_m = ∏_{j ≤ m} (1 − s^{tj})`. -/
theorem isProper_invQfac {s : K} (hs : s ≠ 0) (hs1 : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1) {t : ℕ}
    (ht : t ≠ 0) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => if 0 ≤ ∑ i, l i * x i + a
      then (qpoch (s ^ t) (∑ i, l i * x i + a).toNat)⁻¹ else 0 := by
  have hρ := zpow_pow_ne_one hs1 ht
  have h : FirstOrder s (invSeq (s ^ t)) :=
    { P := facPoly s t 1, Q := 1
      rec' := fun m => by
        rw [eval_facPoly hs, Polynomial.eval_one, one_mul, invSeq_rec hρ]
      ne := fun m => by rw [eval_facPoly hs]; exact fac_ne_zero hρ one_ne_zero _ }
  simpa only [constantCoeff_invSeq] using h.isProper hs l a

/-- **`w_m` at `m = l(x)`, read as `0` for `m < 0`.** -/
theorem isProper_qfacStep {s : K} (hs : s ≠ 0) (hs1 : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1) {t : ℕ}
    (ht : t ≠ 0) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => if 0 ≤ ∑ i, l i * x i + a
      then qpoch (s ^ t) (∑ i, l i * x i + a).toNat else 0 := by
  have hρ := zpow_pow_ne_one hs1 ht
  have h : FirstOrder s (stepSeq (s ^ t)) :=
    { P := facPoly s t 3, Q := facPoly s t 1 ^ 2
      rec' := fun m => by
        rw [Polynomial.eval_pow, eval_facPoly hs, eval_facPoly hs, stepSeq_rec hρ]
      ne := fun m => by rw [eval_facPoly hs]; exact fac_ne_zero hρ three_ne_zero _ }
  simpa only [constantCoeff_stepSeq hρ] using h.isProper hs l a

lemma qpoch_ne_zero {ρ : K} (hρ : ∀ m : ℤ, m ≠ 0 → ρ ^ m ≠ 1) (m : ℕ) : qpoch ρ m ≠ 0 :=
  Finset.prod_ne_zero_iff.2 fun j _ => sub_ne_zero.2 (by
    have := hρ (j + 1 : ℕ) (by omega)
    rw [zpow_natCast] at this
    exact this.symm)

/-- **The step function** of an affine form. -/
theorem isProper_step {s : K} (hs : s ≠ 0) (hs1 : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1) (l : σ → ℤ) (a : ℤ) :
    IsProper s fun x => if 0 ≤ ∑ i, l i * x i + a then (1 : K) else 0 := by
  have h := (isProper_invQfac hs hs1 one_ne_zero l a).mul hs
    (isProper_qfacStep hs hs1 one_ne_zero l a)
  convert h using 2 with x
  split_ifs
  · exact (inv_mul_cancel₀ (qpoch_ne_zero (zpow_pow_ne_one hs1 one_ne_zero) _)).symm
  · rw [mul_zero]

/-- **The indicator** of the zeros of an affine form. -/
theorem isProper_eq_zero {s : K} (hs : s ≠ 0) (hs1 : ∀ m : ℤ, m ≠ 0 → s ^ m ≠ 1) (l : σ → ℤ)
    (a : ℤ) : IsProper s fun x => if ∑ i, l i * x i + a = 0 then (1 : K) else 0 := by
  have h := (isProper_step hs hs1 l a).mul hs (isProper_step hs hs1 (-l) (-a))
  convert h using 2 with x
  have e : ∑ i, (-l) i * x i + -a = -(∑ i, l i * x i + a) := by
    simp only [Pi.neg_apply, neg_mul, Finset.sum_neg_distrib]; ring
  rw [e]
  split_ifs <;> first | omega | simp

end Atoms

end QHolonomic
