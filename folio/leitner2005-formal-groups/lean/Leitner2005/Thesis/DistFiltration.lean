import QOU.LiftingDescent.Distributions
import Mathlib.RingTheory.MvPowerSeries.Order

/-!
# The degree filtration of `Dist(G)` is multiplicative

For a formal group law `G` the product of `Dist(G)` (`QOU.FormalGroups.conv`) is
`δ_d · δ_e = Σ_K c^K_{d,e} δ_K` with `c^K_{d,e}` the coefficient of `X^d Y^e` in
`F(X, Y)^K = ∏_j F_j(X, Y)^{K_j}`. Since every `F_j` has no constant term, `F^K` has order at
least `|K|`, so `c^K_{d,e} = 0` once `|K| > |d| + |e|` (`conv_single_single_eq_zero`). Hence the
subspaces `Dist_n(G) = span{δ_I : |I| ≤ n}` of Remark 4.2.10 satisfy
`Dist_m(G) · Dist_n(G) ⊆ Dist_{m+n}(G)` (`conv_mem_filt`): `Dist(G)` is a filtered algebra.
This is the filtration the thesis uses in Chapter 5 (Proposition 5.1.3 and Section 5.2);
over a general commutative ring, no characteristic assumption.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Def. 4.2.9, Rem. 4.2.10.
-- Ref: [dieudonne1973] J. Dieudonné, Introduction to the theory of formal groups, II.2.
-/

namespace Leitner2005.Thesis.DistFiltration

open MvPowerSeries QOU.FormalGroups
noncomputable section

variable {R : Type*} [CommRing R]

section Order
variable {σ : Type*}

lemma one_le_order_of_constantCoeff {f : MvPowerSeries σ R} (h : constantCoeff f = 0) :
    1 ≤ f.order := by
  refine nat_le_order fun d hd => ?_
  have : d = 0 := by
    rw [Nat.lt_one_iff, Finsupp.degree_eq_zero_iff] at hd; exact hd
  subst this; simpa using h

lemma nsmul_order_le_order_pow (f : MvPowerSeries σ R) (n : ℕ) :
    (n : ℕ∞) * f.order ≤ (f ^ n).order := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Nat.cast_succ, add_mul, one_mul]
    exact (add_le_add_right ih _).trans le_order_mul

end Order

variable {ι : Type*} [Finite ι] (G : FormalGroupLaw R ι)

/-- The exponent of `X^d Y^e` in the variables `Fin 2 × ι`. -/
abbrev pairIdx (d e : ι →₀ ℕ) : Fin 2 × ι →₀ ℕ :=
  Finsupp.mapDomain (blk 0) d + Finsupp.mapDomain (blk 1) e

/-- `F^K = ∏_j F_j^{K_j}`. -/
abbrev powF (K : ι →₀ ℕ) : MvPowerSeries (Fin 2 × ι) R := K.prod fun j n => G.F j ^ n

/-- **Structure constants.** `(δ_d · δ_e)_K` is the coefficient of `X^d Y^e` in `F^K`. -/
theorem conv_single_single_apply (d e K : ι →₀ ℕ) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) K = coeff (pairIdx d e) (powF G K) := by
  simp [conv, tensor2, tensor_single_single, pullback_single, pullDelta_apply]

omit [Finite ι] in
lemma degree_pairIdx (d e : ι →₀ ℕ) : (pairIdx d e).degree = d.degree + e.degree := by
  have h : ∀ (k : Fin 2) (c : ι →₀ ℕ), (Finsupp.mapDomain (blk k) c).degree = c.degree :=
    fun k c => by
      change (Finsupp.mapDomain (blk k) c).sum (fun _ n => n) = c.sum (fun _ n => n)
      exact Finsupp.sum_mapDomain_index (fun _ => rfl) (fun _ _ _ => rfl)
  rw [Finsupp.degree_add, h, h]

omit [Finite ι] in
/-- `F^K` has order at least `|K|`. -/
lemma degree_le_order_powF (K : ι →₀ ℕ) : (K.degree : ℕ∞) ≤ (powF G K).order := by
  classical
  refine le_trans ?_ (le_order_prod _ K.support)
  rw [Finsupp.degree, Nat.cast_sum]
  refine Finset.sum_le_sum fun j _ => ?_
  calc ((K j : ℕ) : ℕ∞) = (K j : ℕ∞) * 1 := (mul_one _).symm
    _ ≤ (K j : ℕ∞) * (G.F j).order := by
        gcongr; exact one_le_order_of_constantCoeff (G.noConst j)
    _ ≤ _ := nsmul_order_le_order_pow _ _

/-- **Degree bound.** `(δ_d · δ_e)_K = 0` when `|K| > |d| + |e|`. -/
theorem conv_single_single_eq_zero {d e K : ι →₀ ℕ} (h : d.degree + e.degree < K.degree) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) K = 0 := by
  rw [conv_single_single_apply]
  refine coeff_of_lt_order (lt_of_lt_of_le ?_ (degree_le_order_powF G K))
  rw [degree_pairIdx]; exact_mod_cast h

/-- `Dist_n(G)`: distributions supported on multi-indices of total degree at most `n`. -/
def filt (n : ℕ) : Submodule R (Dist R ι) :=
  Finsupp.supported R R {K | K.degree ≤ n}

omit [Finite ι] in
lemma filt_mono {m n : ℕ} (h : m ≤ n) : filt (R := R) (ι := ι) m ≤ filt n :=
  Finsupp.supported_mono fun _ hK => le_trans (show _ ≤ m from hK) h

lemma conv_single_single_mem_filt (d e : ι →₀ ℕ) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) ∈ filt (d.degree + e.degree) := by
  rw [filt, Finsupp.mem_supported]
  intro K hK
  by_contra h
  exact (Finsupp.mem_support_iff.mp hK) (conv_single_single_eq_zero G (not_le.mp h))

omit [Finite ι] in
/-- **Remark 4.2.10.** `Dist_n(G)`, the distributions killing every series of order `> n`
(the dual of `k[[G]]/𝔪^{n+1}`, Remark 4.2.5.1), is spanned by the `δ_I` with `|I| ≤ n`. -/
theorem mem_filt_iff (n : ℕ) (μ : Dist R ι) :
    μ ∈ filt n ↔ ∀ f : MvPowerSeries ι R, (n : ℕ∞) < f.order → pair μ f = 0 := by
  classical
  rw [filt, Finsupp.mem_supported]
  constructor
  · intro hμ f hf
    refine Finset.sum_eq_zero fun d hd => ?_
    show μ d * coeff d f = 0
    rw [coeff_of_lt_order (lt_of_le_of_lt (by exact_mod_cast (hμ hd : d.degree ≤ n)) hf),
      mul_zero]
  · intro h K hK
    by_contra hn
    refine Finsupp.mem_support_iff.mp hK ?_
    rw [← pair_monomial]
    refine h _ (lt_of_lt_of_le (by exact_mod_cast not_le.mp hn) (nat_le_order fun d hd => ?_))
    rw [coeff_monomial, if_neg]
    rintro rfl; exact lt_irrefl _ hd

section Linear

lemma conv_add_left (μ₁ μ₂ ν : Dist R ι) :
    conv G (μ₁ + μ₂) ν = conv G μ₁ ν + conv G μ₂ ν := by
  simp only [conv, tensor2, tensor_add_left, pullback_add]

lemma conv_add_right (μ ν₁ ν₂ : Dist R ι) :
    conv G μ (ν₁ + ν₂) = conv G μ ν₁ + conv G μ ν₂ := by
  simp only [conv, tensor2, tensor_add_right, pullback_add]

lemma pullback_smul' {σ τ : Type*} {a : σ → MvPowerSeries τ R} (ha : HasSubst a)
    (r : R) (μ : Dist R τ) : pullback ha (r • μ) = r • pullback ha μ :=
  ext_pair fun f => by rw [pair_pullback, pair_smul, pair_smul, pair_pullback]

lemma conv_smul_left (r : R) (μ ν : Dist R ι) : conv G (r • μ) ν = r • conv G μ ν := by
  simp only [conv, tensor2, tensor_smul_left, pullback_smul']

lemma conv_smul_right (r : R) (μ ν : Dist R ι) : conv G μ (r • ν) = r • conv G μ ν := by
  simp only [conv, tensor2, tensor_smul_right, pullback_smul']

lemma conv_zero_left (ν : Dist R ι) : conv G 0 ν = 0 := by
  simp only [conv, tensor2, tensor_zero_left, pullback_zero]

lemma conv_zero_right (μ : Dist R ι) : conv G μ 0 = 0 := by
  simp only [conv, tensor2, tensor_zero_right, pullback_zero]

end Linear

/-- **`Dist(G)` is a filtered algebra.** `Dist_m(G) · Dist_n(G) ⊆ Dist_{m+n}(G)`. -/
theorem conv_mem_filt {m n : ℕ} {μ ν : Dist R ι} (hμ : μ ∈ filt m) (hν : ν ∈ filt n) :
    conv G μ ν ∈ filt (m + n) := by
  rw [filt, Finsupp.supported_eq_span_single] at hμ hν
  induction hμ using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨d, hd, rfl⟩ := hx
    induction hν using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨e, he, rfl⟩ := hy
      exact filt_mono (add_le_add hd he) (conv_single_single_mem_filt G d e)
    | zero => rw [conv_zero_right]; exact Submodule.zero_mem _
    | add y z _ _ hy hz => rw [conv_add_right]; exact Submodule.add_mem _ hy hz
    | smul r y _ hy => rw [conv_smul_right]; exact Submodule.smul_mem _ r hy
  | zero => rw [conv_zero_left]; exact Submodule.zero_mem _
  | add x y _ _ hx hy => rw [conv_add_left]; exact Submodule.add_mem _ hx hy
  | smul r x _ hx => rw [conv_smul_left]; exact Submodule.smul_mem _ r hx

/-! ## The top-degree structure constants do not depend on `G`

Any two formal group laws agree modulo terms of order `≥ 2` (both are `X + Y + ⋯`, by the unit
laws), so `F^K ≡ F'^K` modulo order `≥ |K| + 1`. Hence the structure constants
`(δ_d δ_e)_K` with `|d| + |e| ≤ |K|` are the same for every formal group law, in particular
equal to those of the additive law `X + Y`. This is (5.1.1.1.2) of the thesis in the form
`gr Dist(G) = gr Dist(Ĝ_a^n)`. -/

section OrderArith
variable {σ : Type*}

lemma nat_le_order_add {f g : MvPowerSeries σ R} {n : ℕ} (hf : (n : ℕ∞) ≤ f.order)
    (hg : (n : ℕ∞) ≤ g.order) : (n : ℕ∞) ≤ (f + g).order :=
  nat_le_order fun d hd => by
    rw [map_add, coeff_of_lt_order (lt_of_lt_of_le (by exact_mod_cast hd) hf),
      coeff_of_lt_order (lt_of_lt_of_le (by exact_mod_cast hd) hg), add_zero]

lemma nat_le_order_mul {f g : MvPowerSeries σ R} {a b : ℕ} (hf : (a : ℕ∞) ≤ f.order)
    (hg : (b : ℕ∞) ≤ g.order) : ((a + b : ℕ) : ℕ∞) ≤ (f * g).order := by
  push_cast; exact (add_le_add hf hg).trans le_order_mul

lemma nat_le_order_pow {g : MvPowerSeries σ R} (hg : 1 ≤ g.order) (n : ℕ) :
    (n : ℕ∞) ≤ (g ^ n).order :=
  (show (n : ℕ∞) ≤ n * g.order by simpa using mul_le_mul_left' hg (n : ℕ∞)).trans (nsmul_order_le_order_pow g n)

/-- If `f ≡ g` modulo order `2` and both have no constant term, `f^n ≡ g^n` modulo order
`n + 1`. -/
lemma order_pow_sub_pow {f g : MvPowerSeries σ R} (hf : 1 ≤ f.order) (hg : 1 ≤ g.order)
    (h : (2 : ℕ∞) ≤ (f - g).order) (n : ℕ) : ((n + 1 : ℕ) : ℕ∞) ≤ (f ^ n - g ^ n).order := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [show f ^ (n + 1) - g ^ (n + 1) = f * (f ^ n - g ^ n) + (f - g) * g ^ n by ring]
    refine nat_le_order_add ?_ ?_
    · rw [show n + 1 + 1 = 1 + (n + 1) by omega]
      exact nat_le_order_mul (by exact_mod_cast hf) ih
    · rw [show n + 1 + 1 = 2 + n by omega]
      exact nat_le_order_mul (by exact_mod_cast h) (nat_le_order_pow hg n)

lemma nat_le_order_prod {κ : Type*} (s : Finset κ) (b : κ → MvPowerSeries σ R) (k : κ → ℕ)
    (hb : ∀ j ∈ s, (k j : ℕ∞) ≤ (b j).order) :
    ((∑ j ∈ s, k j : ℕ) : ℕ∞) ≤ (∏ j ∈ s, b j).order := by
  rw [Nat.cast_sum]; exact (Finset.sum_le_sum hb).trans (le_order_prod _ _)

lemma order_prod_sub_prod {κ : Type*} [DecidableEq κ] (s : Finset κ)
    (a b : κ → MvPowerSeries σ R) (k : κ → ℕ)
    (ha : ∀ j ∈ s, (k j : ℕ∞) ≤ (a j).order) (hb : ∀ j ∈ s, (k j : ℕ∞) ≤ (b j).order)
    (hab : ∀ j ∈ s, ((k j + 1 : ℕ) : ℕ∞) ≤ (a j - b j).order) :
    (((∑ j ∈ s, k j) + 1 : ℕ) : ℕ∞) ≤ (∏ j ∈ s, a j - ∏ j ∈ s, b j).order := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih =>
    rw [Finset.prod_insert hj, Finset.prod_insert hj, Finset.sum_insert hj,
      show a j * ∏ i ∈ s, a i - b j * ∏ i ∈ s, b i =
        a j * (∏ i ∈ s, a i - ∏ i ∈ s, b i) + (a j - b j) * ∏ i ∈ s, b i by ring]
    have hs : ∀ i ∈ s, i ∈ insert j s := fun i hi => Finset.mem_insert_of_mem hi
    refine nat_le_order_add ?_ ?_
    · rw [show k j + ∑ i ∈ s, k i + 1 = k j + (∑ i ∈ s, k i + 1) by omega]
      exact nat_le_order_mul (ha j (Finset.mem_insert_self _ _))
        (ih (fun i hi => ha i (hs i hi)) (fun i hi => hb i (hs i hi))
          (fun i hi => hab i (hs i hi)))
    · rw [show k j + ∑ i ∈ s, k i + 1 = (k j + 1) + ∑ i ∈ s, k i by omega]
      exact nat_le_order_mul (hab j (Finset.mem_insert_self _ _))
        (nat_le_order_prod s b k fun i hi => hb i (hs i hi))

end OrderArith

omit [Finite ι] in
lemma powF_single (j : ι) : powF G (Finsupp.single j 1) = G.F j := by
  simp [powF, Finsupp.prod_single_index]

/-- The coefficients of `F_j` at monomials in `Y` alone: `F(0, Y) = Y`. -/
lemma coeff_pairIdx_zero_left (j : ι) (e : ι →₀ ℕ) :
    coeff (pairIdx 0 e) (G.F j) = Finsupp.single e (1 : R) (Finsupp.single j 1) := by
  rw [← powF_single, ← conv_single_single_apply]
  exact congrArg (fun μ : Dist R ι => μ (Finsupp.single j 1)) (one_conv G _)

/-- The coefficients of `F_j` at monomials in `X` alone: `F(X, 0) = X`. -/
lemma coeff_pairIdx_zero_right (j : ι) (d : ι →₀ ℕ) :
    coeff (pairIdx d 0) (G.F j) = Finsupp.single d (1 : R) (Finsupp.single j 1) := by
  rw [← powF_single, ← conv_single_single_apply]
  exact congrArg (fun μ : Dist R ι => μ (Finsupp.single j 1)) (conv_one G _)

/-- Any two formal group laws agree modulo order `2`. -/
lemma two_le_order_F_sub (G' : FormalGroupLaw R ι) (j : ι) :
    (2 : ℕ∞) ≤ (G.F j - G'.F j).order := by
  refine nat_le_order (n := 2) fun D hD => ?_
  obtain ⟨e, d, rfl⟩ := exists_decomp (i₁ := blk 1) (i₂ := blk 0) cover2 D
  rw [add_comm] at hD ⊢
  rw [degree_pairIdx] at hD
  rw [map_sub, sub_eq_zero]
  by_cases hd : d = 0
  · subst hd
    rw [coeff_pairIdx_zero_left, coeff_pairIdx_zero_left]
  · have he : e = 0 := by
      rw [← Finsupp.degree_eq_zero_iff]
      have : d.degree ≠ 0 := fun h => hd (by rwa [Finsupp.degree_eq_zero_iff] at h)
      omega
    subst he
    rw [coeff_pairIdx_zero_right, coeff_pairIdx_zero_right]

/-- `F^K ≡ F'^K` modulo order `|K| + 1`. -/
lemma order_powF_sub (G' : FormalGroupLaw R ι) (K : ι →₀ ℕ) :
    ((K.degree + 1 : ℕ) : ℕ∞) ≤ (powF G K - powF G' K).order := by
  classical
  have hdeg : K.degree = ∑ j ∈ K.support, K j := rfl
  rw [hdeg]
  exact order_prod_sub_prod K.support (fun j => G.F j ^ K j) (fun j => G'.F j ^ K j) K
    (fun j _ => nat_le_order_pow (one_le_order_of_constantCoeff (G.noConst j)) _)
    (fun j _ => nat_le_order_pow (one_le_order_of_constantCoeff (G'.noConst j)) _)
    (fun j _ => order_pow_sub_pow (one_le_order_of_constantCoeff (G.noConst j))
      (one_le_order_of_constantCoeff (G'.noConst j)) (two_le_order_F_sub G G' j) _)

/-- **(5.1.1.1.2), top degree.** If `|d| + |e| ≤ |K|`, the structure constant `(δ_d δ_e)_K` is
the same for any two formal group laws `G`, `G'` on the same coordinates. -/
theorem conv_single_single_apply_eq (G' : FormalGroupLaw R ι) {d e K : ι →₀ ℕ}
    (h : d.degree + e.degree ≤ K.degree) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) K =
      conv G' (Finsupp.single d 1) (Finsupp.single e 1) K := by
  rw [conv_single_single_apply, conv_single_single_apply, ← sub_eq_zero, ← map_sub]
  refine coeff_of_lt_order (lt_of_lt_of_le ?_ (order_powF_sub G G' K))
  rw [degree_pairIdx]; exact_mod_cast Nat.lt_succ_of_le h

/-- In particular the top-degree part of the product of `Dist(G)` is that of the additive
group `Ĝ_a^n`. -/
theorem conv_single_single_apply_eq_additive {d e K : ι →₀ ℕ}
    (h : d.degree + e.degree ≤ K.degree) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) K =
      conv FormalGroupLaw.additive (Finsupp.single d 1) (Finsupp.single e 1) K :=
  conv_single_single_apply_eq G _ h

end

end Leitner2005.Thesis.DistFiltration
