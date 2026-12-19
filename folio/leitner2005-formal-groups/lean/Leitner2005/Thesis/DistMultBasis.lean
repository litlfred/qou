import Leitner2005.Thesis.DistFiltration
import Leitner2005.Thesis.Basic
import Mathlib.Algebra.Polynomial.Expand
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Data.Nat.Prime.Factorial
import Mathlib.Data.Nat.Factorial.BigOperators

/-!
# Proposition 5.1.3: the multiplicative basis of `Dist(G)`

Let `G` be a formal group law in the coordinates `ι` over a commutative ring `R` of
characteristic `p`, and let `xs` list the coordinates in the chosen order `x_1 < ⋯ < x_n`.
For a multi-index `I` write `I_i = Σ_r I_i^r p^r` (`0 ≤ I_i^r < p`). The ordered product of
Definition 5.1.2.2,

  `δ^I_< = ∏_i ∏_r (δ_{x_i^{p^r}})^{I_i^r}`     (`mulBasis`),

has leading term `I!_p · δ_{x^I}`: it equals `I!_p δ_{x^I}` plus distributions of total degree
`< |I|` (`mulBasis_hasLead`). Here `I!_p = ∏_{i,r} I_i^r!` is the `p`-factorial of Definition
5.1.2.1 (`pFactorialMulti`), a unit of `R`. The leading coefficient is computed from (5.1.1.1.2)
(`conv_single_single_leading`) and Lucas' theorem (`choose_pow_mul_cast`,
`choose_add_mul_cast`). A family that is triangular for the degree filtration with unit
diagonal is a basis (`triangularBasis`), so the `δ^I_<` form an `R`-basis of `Dist(G)`
(`multiplicativeBasis`): this is Proposition 5.1.3.

The leading coefficient `J!_p` of `δ^J_<` is also what line 4 of the change-of-basis algorithm
of Proposition 5.1.3 must divide by; this is the corrected line of Erratum E5.5.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Def. 5.1.2, Prop. 5.1.3.
-- Ref: [dieudonne1973] J. Dieudonné, Introduction to the theory of formal groups, II.2.
-/

namespace Leitner2005.Thesis.DistMultBasis

open QOU.FormalGroups Leitner2005.Thesis.DistFiltration

noncomputable section

set_option linter.unusedSectionVars false

/-! ### Lucas' congruences -/

section Lucas

variable {p : ℕ} [hp : Fact p.Prime]

/-- `C(pN, k) ≡ C(N, k/p)` if `p ∣ k` and `≡ 0` otherwise, from `(1 + X)^p = 1 + X^p`. -/
lemma choose_mul_cast (N k : ℕ) :
    (((p * N).choose k : ℕ) : ZMod p) =
      if p ∣ k then ((N.choose (k / p) : ℕ) : ZMod p) else 0 := by
  have h : ((Polynomial.X + 1 : Polynomial (ZMod p)) ^ (p * N)) =
      Polynomial.expand (ZMod p) p ((Polynomial.X + 1) ^ N) := by
    rw [ZMod.expand_card, ← pow_mul, mul_comm]
  have := congrArg (fun f => Polynomial.coeff f k) h
  simp only [Polynomial.coeff_X_add_one_pow, Polynomial.coeff_expand hp.out.pos] at this
  rw [this]

/-- Lucas: `C(pʳX, pʳY) ≡ C(X, Y) (mod p)`. -/
lemma choose_pow_mul_cast (r X Y : ℕ) :
    (((p ^ r * X).choose (p ^ r * Y) : ℕ) : ZMod p) = ((X.choose Y : ℕ) : ZMod p) := by
  induction r with
  | zero => simp
  | succ r ih =>
    rw [pow_succ', mul_assoc, mul_assoc, choose_mul_cast, if_pos (dvd_mul_right _ _),
      Nat.mul_div_cancel_left _ hp.out.pos, ih]

/-- Lucas: `C(a + pm, a) ≡ 1 (mod p)` for `a < p`. -/
lemma choose_add_mul_cast {a : ℕ} (ha : a < p) (m : ℕ) :
    (((a + p * m).choose a : ℕ) : ZMod p) = 1 := by
  rw [Nat.add_choose_eq, Nat.cast_sum, Finset.sum_eq_single (a, 0)]
  · simp
  · rintro ⟨i, j⟩ hij hne
    rw [Finset.mem_antidiagonal] at hij
    have hj : j ≠ 0 := by
      rintro rfl
      exact hne (by simp only at hij; rw [← hij, add_zero])
    rw [Nat.cast_mul, choose_mul_cast, if_neg, mul_zero]
    intro hd
    exact hj (Nat.eq_zero_of_dvd_of_lt hd (by simp only at hij; omega))
  · intro h
    exact absurd (Finset.mem_antidiagonal.mpr (by simp)) h

/-- Equal residues mod `p` give equal casts into a ring of characteristic `p`. -/
lemma natCast_eq_of_zmod {R : Type*} [CommRing R] [CharP R p] {m n : ℕ}
    (h : ((m : ℕ) : ZMod p) = ((n : ℕ) : ZMod p)) : (m : R) = n := by
  have := congrArg (ZMod.castHom (dvd_refl p) R) h
  simpa only [map_natCast] using this

/-- `a!` is a unit in characteristic `p` for `a < p`. -/
lemma isUnit_factorial {R : Type*} [CommRing R] [CharP R p] {a : ℕ} (ha : a < p) :
    IsUnit ((a.factorial : ℕ) : R) := by
  have h0 : ((a.factorial : ℕ) : ZMod p) ≠ 0 := by
    rw [Ne, ZMod.natCast_eq_zero_iff, Nat.Prime.dvd_factorial hp.out]
    omega
  have := (isUnit_iff_ne_zero.mpr h0).map (ZMod.castHom (dvd_refl p) R)
  simpa only [map_natCast] using this

end Lucas

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-! ### Leading terms -/

/-- Distributions supported on multi-indices of total degree `< n`. -/
def filtLt (n : ℕ) : Submodule R (Dist R ι) :=
  Finsupp.supported R R {K | K.degree < n}

lemma filtLt_le_filt (n : ℕ) : filtLt (R := R) (ι := ι) n ≤ filt n :=
  Finsupp.supported_mono fun _ hK => le_of_lt (show _ < n from hK)

lemma filtLt_succ (n : ℕ) : filtLt (R := R) (ι := ι) (n + 1) = filt n := by
  rw [filtLt, filt]
  congr 1
  ext K
  exact Nat.lt_succ_iff

lemma eq_zero_of_mem_filtLt_zero {μ : Dist R ι} (h : μ ∈ filtLt 0) : μ = 0 := by
  rw [filtLt, Finsupp.mem_supported] at h
  ext K
  by_contra hK
  exact Nat.not_lt_zero _ (h (Finsupp.mem_support_iff.mpr hK))

lemma single_mem_filt (d : ι →₀ ℕ) : Finsupp.single d (1 : R) ∈ filt d.degree := by
  rw [filt, Finsupp.mem_supported]
  intro K hK
  have := Finsupp.support_single_subset hK
  rw [Finset.mem_singleton] at this
  subst this
  rw [Set.mem_setOf_eq]

variable (G : FormalGroupLaw R ι)

lemma conv_sub_left (μ₁ μ₂ ν : Dist R ι) :
    conv G (μ₁ - μ₂) ν = conv G μ₁ ν - conv G μ₂ ν := by
  rw [eq_sub_iff_add_eq, ← conv_add_left, sub_add_cancel]

lemma conv_sub_right (μ ν₁ ν₂ : Dist R ι) :
    conv G μ (ν₁ - ν₂) = conv G μ ν₁ - conv G μ ν₂ := by
  rw [eq_sub_iff_add_eq, ← conv_add_right, sub_add_cancel]

lemma conv_mem_filtLt_right {m n : ℕ} {μ ν : Dist R ι} (hμ : μ ∈ filt m)
    (hν : ν ∈ filtLt n) : conv G μ ν ∈ filtLt (m + n) := by
  cases n with
  | zero => rw [eq_zero_of_mem_filtLt_zero hν, conv_zero_right]; exact zero_mem _
  | succ n =>
    rw [filtLt_succ] at hν
    rw [← add_assoc, filtLt_succ]
    exact conv_mem_filt G hμ hν

lemma conv_mem_filtLt_left {m n : ℕ} {μ ν : Dist R ι} (hμ : μ ∈ filtLt m)
    (hν : ν ∈ filt n) : conv G μ ν ∈ filtLt (m + n) := by
  cases m with
  | zero => rw [eq_zero_of_mem_filtLt_zero hμ, conv_zero_left]; exact zero_mem _
  | succ m =>
    rw [filtLt_succ] at hμ
    rw [add_right_comm, filtLt_succ]
    exact conv_mem_filt G hμ hν

/-- `μ` has leading term `a δ_d`: `μ - a δ_d` has total degree `< |d|`. -/
def HasLead (μ : Dist R ι) (a : R) (d : ι →₀ ℕ) : Prop :=
  μ - a • Finsupp.single d 1 ∈ filtLt d.degree

omit [Fintype ι] [DecidableEq ι] in
lemma HasLead.congr_coeff {μ : Dist R ι} {a b : R} {d : ι →₀ ℕ} (h : HasLead μ a d)
    (hab : a = b) : HasLead μ b d := hab ▸ h

lemma HasLead.mem_filt {μ : Dist R ι} {a : R} {d : ι →₀ ℕ} (h : HasLead μ a d) :
    μ ∈ filt d.degree := by
  have : μ = (μ - a • Finsupp.single d 1) + a • Finsupp.single d 1 := by abel
  rw [this]
  exact add_mem (filtLt_le_filt _ h) (Submodule.smul_mem _ _ (single_mem_filt d))

/-- At multi-indices of degree `≥ |d|`, a distribution with leading term `a δ_d` is `a δ_d`. -/
lemma HasLead.apply_eq {μ : Dist R ι} {a : R} {d K : ι →₀ ℕ} (h : HasLead μ a d)
    (hK : d.degree ≤ K.degree) : μ K = (a • Finsupp.single d (1 : R)) K := by
  rw [HasLead, filtLt, Finsupp.mem_supported] at h
  by_contra hne
  exact absurd (h (Finsupp.mem_support_iff.mpr (by rw [Finsupp.sub_apply]; exact sub_ne_zero.mpr hne)))
    (not_lt.mpr hK)

lemma hasLead_one : HasLead (one : Dist R ι) 1 0 := by
  rw [HasLead, one, one_smul, sub_self]; exact zero_mem _

/-- (5.1.1.1.2) as a leading-term statement. -/
lemma hasLead_conv_single_single (d e : ι →₀ ℕ) :
    HasLead (conv G (Finsupp.single d 1) (Finsupp.single e 1)) (binomC d e : R) (d + e) := by
  rw [HasLead, filtLt, Finsupp.mem_supported]
  intro K hK
  by_contra hn
  refine Finsupp.mem_support_iff.mp hK ?_
  rw [Finsupp.sub_apply, conv_single_single_leading G (by
    rw [Finsupp.degree_add] at hn; exact not_lt.mp hn), sub_self]

/-- Leading terms multiply by (5.1.1.1.2): `(a δ_d + ⋯)(b δ_e + ⋯) = a b C(d+e, d) δ_{d+e} + ⋯`. -/
lemma HasLead.mul {μ ν : Dist R ι} {a b : R} {d e : ι →₀ ℕ} (hμ : HasLead μ a d)
    (hν : HasLead ν b e) : HasLead (conv G μ ν) (a * b * (binomC d e : R)) (d + e) := by
  have key : conv G μ ν - (a * b * (binomC d e : R)) • Finsupp.single (d + e) 1 =
      (a * b) • (conv G (Finsupp.single d 1) (Finsupp.single e 1) -
        (binomC d e : R) • Finsupp.single (d + e) 1) +
      a • conv G (Finsupp.single d 1) (ν - b • Finsupp.single e 1) +
      conv G (μ - a • Finsupp.single d 1) ν := by
    rw [conv_sub_left, conv_sub_right, conv_smul_left, conv_smul_right]
    module
  rw [HasLead, key, Finsupp.degree_add]
  refine add_mem (add_mem ?_ ?_) ?_
  · have := hasLead_conv_single_single G d e
    rw [HasLead, Finsupp.degree_add] at this
    exact Submodule.smul_mem _ _ this
  · exact Submodule.smul_mem _ _ (conv_mem_filtLt_right G (single_mem_filt d) hν)
  · exact conv_mem_filtLt_left G hμ hν.mem_filt

/-! ### The ordered products of Definition 5.1.2.2 -/

/-- `δ_d^k`, the `k`-th power of `δ_d` in `Dist(G)`. -/
def powDelta (d : ι →₀ ℕ) : ℕ → Dist R ι
  | 0 => one
  | k + 1 => conv G (powDelta d k) (Finsupp.single d 1)

lemma hasLead_powDelta (d : ι →₀ ℕ) (k : ℕ) :
    HasLead (powDelta G d k)
      (((∏ j ∈ Finset.range k, binomC (j • d) d : ℕ) : ℕ) : R) (k • d) := by
  induction k with
  | zero => simpa [powDelta] using hasLead_one (R := R) (ι := ι)
  | succ k ih =>
    have := ih.mul G (show HasLead (Finsupp.single d (1 : R)) 1 d by
      rw [HasLead, one_smul, sub_self]; exact zero_mem _)
    rw [succ_nsmul]
    refine this.congr_coeff ?_
    rw [Finset.prod_range_succ, Nat.cast_mul, mul_one]

omit [DecidableEq ι] in
lemma binomC_single_single (i : ι) (x y : ℕ) :
    binomC (Finsupp.single i x) (Finsupp.single i y) = (x + y).choose x := by
  classical
  rw [binomC, Finset.prod_eq_single i]
  · rw [Finsupp.single_eq_same, Finsupp.single_eq_same]
  · intro j _ hj
    rw [Finsupp.single_eq_of_ne hj, Finsupp.single_eq_of_ne hj, add_zero, Nat.choose_self]
  · intro h; exact absurd (Finset.mem_univ i) h

omit [DecidableEq ι] in
lemma binomC_eq_one_of_disjoint {d e : ι →₀ ℕ} (h : ∀ j, d j = 0 ∨ e j = 0) :
    binomC d e = 1 := by
  rw [binomC]
  refine Finset.prod_eq_one fun j _ => ?_
  rcases h j with h | h <;> simp [h]

variable (p : ℕ)

/-- `∏_{r ≥ r₀} (δ_{x_i^{p^r}})^{a_r}` for the digit list `a_{r₀}, a_{r₀+1}, …`, increasing `r`. -/
def digitProd (i : ι) : ℕ → List ℕ → Dist R ι
  | _, [] => one
  | r, a :: as => conv G (powDelta G (Finsupp.single i (p ^ r)) a) (digitProd i (r + 1) as)

/-- The ordered product `δ^I_<` of Definition 5.1.2.2, over the ordered coordinate list `xs`. -/
def mulBasis (I : ι →₀ ℕ) : List ι → Dist R ι
  | [] => one
  | i :: is => conv G (digitProd G p i 0 (Nat.digits p (I i))) (mulBasis I is)

variable {p} [hp : Fact p.Prime] [CharP R p]

lemma hasLead_digitProd (i : ι) (l : List ℕ) (hl : ∀ a ∈ l, a < p) (r : ℕ) :
    HasLead (digitProd G p i r l) (((l.map Nat.factorial).prod : ℕ) : R)
      (Finsupp.single i (p ^ r * Nat.ofDigits p l)) := by
  induction l generalizing r with
  | nil => simpa [digitProd] using hasLead_one (R := R) (ι := ι)
  | cons a as ih =>
    have ha : a < p := hl a (List.mem_cons_self ..)
    have h := (hasLead_powDelta G (Finsupp.single i (p ^ r)) a).mul G
      (ih (fun b hb => hl b (List.mem_cons_of_mem _ hb)) (r + 1))
    rw [Finsupp.smul_single, smul_eq_mul, ← Finsupp.single_add] at h
    have hidx : a * p ^ r + p ^ (r + 1) * Nat.ofDigits p as =
        p ^ r * Nat.ofDigits p (a :: as) := by
      rw [Nat.ofDigits_cons, pow_succ]; ring
    rw [hidx] at h
    refine h.congr_coeff ?_
    have hpow : (((∏ j ∈ Finset.range a,
        binomC (j • Finsupp.single i (p ^ r)) (Finsupp.single i (p ^ r)) : ℕ) : ℕ) : R) =
        ((a.factorial : ℕ) : R) := by
      refine natCast_eq_of_zmod ?_
      rw [Nat.cast_prod, ← Finset.prod_range_add_one_eq_factorial, Nat.cast_prod]
      refine Finset.prod_congr rfl fun j _ => ?_
      rw [Finsupp.smul_single, smul_eq_mul, binomC_single_single,
        show j * p ^ r + p ^ r = p ^ r * (j + 1) by ring,
        show j * p ^ r = p ^ r * j by ring, choose_pow_mul_cast, Nat.choose_succ_self_right]
    have hcross : ((binomC (Finsupp.single i (a * p ^ r))
        (Finsupp.single i (p ^ (r + 1) * Nat.ofDigits p as)) : ℕ) : R) = 1 := by
      rw [show (1 : R) = ((1 : ℕ) : R) from Nat.cast_one.symm]
      refine natCast_eq_of_zmod ?_
      rw [binomC_single_single,
        show a * p ^ r + p ^ (r + 1) * Nat.ofDigits p as =
          p ^ r * (a + p * Nat.ofDigits p as) by rw [pow_succ]; ring,
        show a * p ^ r = p ^ r * a by ring, choose_pow_mul_cast, choose_add_mul_cast ha,
        Nat.cast_one]
    rw [hpow, hcross, mul_one, List.map_cons, List.prod_cons, Nat.cast_mul]

/-- The multi-index `Σ_{i ∈ xs} I_i e_i`. -/
def leadIdx (I : ι →₀ ℕ) (xs : List ι) : ι →₀ ℕ :=
  (xs.map fun i => Finsupp.single i (I i)).sum

lemma leadIdx_apply (I : ι →₀ ℕ) {xs : List ι} (hxs : xs.Nodup) (j : ι) :
    leadIdx I xs j = if j ∈ xs then I j else 0 := by
  induction xs with
  | nil => simp [leadIdx]
  | cons i is ih =>
    rw [List.nodup_cons] at hxs
    have ih := ih hxs.2
    rw [leadIdx, List.map_cons, List.sum_cons, Finsupp.add_apply] at *
    rw [ih, Finsupp.single_apply]
    by_cases hji : j = i
    · subst hji; simp [hxs.1]
    · simp [hji, Ne.symm hji]

lemma hasLead_mulBasis (I : ι →₀ ℕ) {xs : List ι} (hxs : xs.Nodup) :
    HasLead (mulBasis G p I xs) (((xs.map fun i => pFactorial p (I i)).prod : ℕ) : R)
      (leadIdx I xs) := by
  induction xs with
  | nil => simpa [mulBasis, leadIdx] using hasLead_one (R := R) (ι := ι)
  | cons i is ih =>
    rw [List.nodup_cons] at hxs
    have hd := hasLead_digitProd G i (Nat.digits p (I i))
      (fun a ha => Nat.digits_lt_base hp.out.one_lt ha) 0
    rw [pow_zero, one_mul, Nat.ofDigits_digits] at hd
    have h := hd.mul G (ih hxs.2)
    have hdis : binomC (Finsupp.single i (I i)) (leadIdx I is) = 1 := by
      refine binomC_eq_one_of_disjoint fun j => ?_
      by_cases hji : j = i
      · subst hji; right; rw [leadIdx_apply I hxs.2, if_neg hxs.1]
      · left; exact Finsupp.single_eq_of_ne hji
    rw [hdis, Nat.cast_one, mul_one] at h
    refine h.congr_coeff ?_
    rw [List.map_cons, List.prod_cons, Nat.cast_mul, pFactorial]

/-! ### Triangular families are bases -/

omit [Fact p.Prime] [CharP R p] in
/-- A family `b_I` with leading term `u_I δ_I`, `u_I` a unit, spans `Dist(G)`. -/
lemma span_eq_top_of_hasLead {b : (ι →₀ ℕ) → Dist R ι} {u : (ι →₀ ℕ) → R}
    (hb : ∀ I, HasLead (b I) (u I) I) (hu : ∀ I, IsUnit (u I)) :
    Submodule.span R (Set.range b) = ⊤ := by
  set S := Submodule.span R (Set.range b)
  have hsingle : ∀ n, ∀ K : ι →₀ ℕ, K.degree = n → Finsupp.single K (1 : R) ∈ S := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro K hK
      have hlow : filtLt (R := R) K.degree ≤ S := by
        rw [filtLt, Finsupp.supported_eq_span_single, Submodule.span_le]
        rintro _ ⟨J, hJ, rfl⟩
        exact ih _ (hK ▸ (show J.degree < K.degree from hJ)) J rfl
      have hu' : (u K) • Finsupp.single K (1 : R) ∈ S := by
        have : (u K) • Finsupp.single K (1 : R) =
            b K - (b K - u K • Finsupp.single K 1) := by abel
        rw [this]
        exact sub_mem (Submodule.subset_span ⟨K, rfl⟩) (hlow (hb K))
      obtain ⟨v, hv⟩ := hu K
      rw [← hv] at hu'
      have := Submodule.smul_mem S (↑v⁻¹ : R) hu'
      rwa [smul_smul, Units.inv_mul, one_smul] at this
  rw [eq_top_iff]
  intro μ _
  rw [← Finsupp.sum_single μ]
  refine Submodule.finsuppSum_mem _ _ _ _ fun K _ => ?_
  rw [← mul_one (μ K), ← smul_eq_mul, ← Finsupp.smul_single]
  exact Submodule.smul_mem _ _ (hsingle _ K rfl)

omit [Fact p.Prime] [CharP R p] in
/-- A family `b_I` with leading term `u_I δ_I`, `u_I` a unit, is linearly independent. -/
lemma linearIndependent_of_hasLead {b : (ι →₀ ℕ) → Dist R ι} {u : (ι →₀ ℕ) → R}
    (hb : ∀ I, HasLead (b I) (u I) I) (hu : ∀ I, IsUnit (u I)) :
    LinearIndependent R b := by
  classical
  rw [linearIndependent_iff']
  intro s g hsum
  by_contra hne
  push_neg at hne
  set s' := s.filter fun i => g i ≠ 0
  have hs' : s'.Nonempty := by
    obtain ⟨i, hi, hgi⟩ := hne
    exact ⟨i, Finset.mem_filter.mpr ⟨hi, hgi⟩⟩
  obtain ⟨K, hK, hmax⟩ := s'.exists_max_image Finsupp.degree hs'
  rw [Finset.mem_filter] at hK
  have heval := congrArg (fun μ : Dist R ι => μ K) hsum
  simp only [Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply, smul_eq_mul,
    Finsupp.coe_zero, Pi.zero_apply] at heval
  rw [Finset.sum_eq_single K] at heval
  · rw [(hb K).apply_eq le_rfl, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul,
      mul_one] at heval
    exact hK.2 ((hu K).mul_left_eq_zero.mp heval)
  · intro i hi hiK
    by_cases hgi : g i = 0
    · rw [hgi, zero_mul]
    · have hdeg := hmax i (Finset.mem_filter.mpr ⟨hi, hgi⟩)
      rw [(hb i).apply_eq hdeg, Finsupp.smul_apply, Finsupp.single_eq_of_ne (Ne.symm hiK), smul_zero,
        mul_zero]
  · intro h; exact absurd hK.1 h

omit [Fact p.Prime] [CharP R p] in
/-- **Triangular bases.** A family with leading terms `u_I δ_I`, `u_I` units, is a basis. -/
def triangularBasis {b : (ι →₀ ℕ) → Dist R ι} {u : (ι →₀ ℕ) → R}
    (hb : ∀ I, HasLead (b I) (u I) I) (hu : ∀ I, IsUnit (u I)) :
    Module.Basis (ι →₀ ℕ) R (Dist R ι) :=
  Module.Basis.mk (linearIndependent_of_hasLead hb hu)
    (span_eq_top_of_hasLead hb hu).ge

omit [Fact p.Prime] [CharP R p] in
@[simp] lemma triangularBasis_apply {b : (ι →₀ ℕ) → Dist R ι} {u : (ι →₀ ℕ) → R}
    (hb : ∀ I, HasLead (b I) (u I) I) (hu : ∀ I, IsUnit (u I)) (I : ι →₀ ℕ) :
    triangularBasis hb hu I = b I :=
  Module.Basis.mk_apply _ _ _

/-! ### Proposition 5.1.3 -/

variable {xs : List ι}

/-- **Definition 5.1.2 / Erratum E5.5.** `δ^I_< = I!_p δ_{x^I} + (lower degree)`, with
`I!_p = ∏_{i,r} I_i^r!` the `p`-factorial (`pFactorialMulti`). -/
theorem mulBasis_hasLead (hxs : xs.Nodup) (hcov : ∀ i, i ∈ xs) (I : ι →₀ ℕ) :
    HasLead (mulBasis G p I xs) ((pFactorialMulti p I : ℕ) : R) I := by
  have h := hasLead_mulBasis G I hxs
  have hidx : leadIdx I xs = I := by
    ext j; rw [leadIdx_apply I hxs, if_pos (hcov j)]
  rw [hidx] at h
  refine h.congr_coeff ?_
  congr 1
  rw [pFactorialMulti, Finsupp.prod_fintype _ _ (fun _ => pFactorial_zero p),
    ← List.prod_toFinset _ hxs]
  congr 1
  ext i; simp [hcov i]

/-- `I!_p` is a unit in characteristic `p`. -/
lemma isUnit_pFactorialMulti (I : ι →₀ ℕ) : IsUnit ((pFactorialMulti p I : ℕ) : R) := by
  rw [pFactorialMulti, Finsupp.prod, Nat.cast_prod]
  refine IsUnit.prod_iff.mpr fun i _ => ?_
  rw [pFactorial, Nat.cast_list_prod, List.map_map]
  refine List.prod_isUnit fun x hx => ?_
  obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hx
  exact isUnit_factorial (Nat.digits_lt_base hp.out.one_lt ha)

/-- **Proposition 5.1.3.** Over a commutative ring of characteristic `p`, for an ordered
coordinate system `xs` (every coordinate listed exactly once), the ordered products `δ^I_<`
form an `R`-basis of `Dist(G)`. -/
def multiplicativeBasis (p : ℕ) [Fact p.Prime] [CharP R p] (hxs : xs.Nodup)
    (hcov : ∀ i, i ∈ xs) : Module.Basis (ι →₀ ℕ) R (Dist R ι) :=
  triangularBasis (mulBasis_hasLead G (p := p) hxs hcov)
    (isUnit_pFactorialMulti (p := p) (R := R) (ι := ι))

@[simp] theorem multiplicativeBasis_apply (p : ℕ) [Fact p.Prime] [CharP R p] (hxs : xs.Nodup)
    (hcov : ∀ i, i ∈ xs) (I : ι →₀ ℕ) : multiplicativeBasis G p hxs hcov I = mulBasis G p I xs :=
  triangularBasis_apply _ _ I

end

end Leitner2005.Thesis.DistMultBasis
