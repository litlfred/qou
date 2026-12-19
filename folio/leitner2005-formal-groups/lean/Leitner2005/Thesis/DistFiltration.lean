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
Moreover the top-degree part does not depend on `G` (`conv_single_single_apply_eq`), and for
the additive law `δ_d δ_e = C(d+e, d) δ_{d+e}` exactly (`conv_additive_single_single`); together
this is (5.1.1.1.2), `conv_single_single_leading`. This is the filtration the thesis uses in
Chapter 5 (Proposition 5.1.3 and Section 5.2);
over a general commutative ring, no characteristic assumption.

-- Ref: [leitner2005] F. C. Leitner, PhD thesis, U. Arizona 2005, Def. 4.2.9, Rem. 4.2.10, Rem. 5.1.1.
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

noncomputable section

variable {R : Type*} [CommRing R] {ι : Type*} [Finite ι]

/-! ## The additive law: `δ_d δ_e = C(d+e, d) δ_{d+e}` -/

omit [CommRing R] in
lemma pairIdx_apply_zero (d e : ι →₀ ℕ) (i : ι) : pairIdx d e (0, i) = d i := by
  simp only [pairIdx, Finsupp.add_apply]
  rw [show ((0 : Fin 2), i) = blk 0 i from rfl, Finsupp.mapDomain_apply_of_injective (blk_injective 0),
    Finsupp.mapDomain_notin_range _ _ (by rintro ⟨x, hx⟩; simp [blk] at hx), add_zero]

omit [CommRing R] in
lemma pairIdx_apply_one (d e : ι →₀ ℕ) (i : ι) : pairIdx d e (1, i) = e i := by
  simp only [pairIdx, Finsupp.add_apply]
  rw [show ((1 : Fin 2), i) = blk 1 i from rfl, Finsupp.mapDomain_apply_of_injective (blk_injective 1),
    Finsupp.mapDomain_notin_range _ _ (by rintro ⟨x, hx⟩; simp [blk] at hx), zero_add]

omit [CommRing R] [Finite ι] in
lemma pairIdx_ext {D D' : Fin 2 × ι →₀ ℕ} (h0 : ∀ i, D (0, i) = D' (0, i))
    (h1 : ∀ i, D (1, i) = D' (1, i)) : D = D' := by
  ext ⟨k, i⟩; fin_cases k
  · exact h0 i
  · exact h1 i

omit [CommRing R] in
lemma single_le_pairIdx_zero (d e : ι →₀ ℕ) (j : ι) :
    Finsupp.single ((0 : Fin 2), j) 1 ≤ pairIdx d e ↔ 1 ≤ d j := by
  rw [Finsupp.single_le_iff, pairIdx_apply_zero]

omit [CommRing R] in
lemma single_le_pairIdx_one (d e : ι →₀ ℕ) (j : ι) :
    Finsupp.single ((1 : Fin 2), j) 1 ≤ pairIdx d e ↔ 1 ≤ e j := by
  rw [Finsupp.single_le_iff, pairIdx_apply_one]

omit [CommRing R] in
lemma pairIdx_sub_zero (d e : ι →₀ ℕ) (j : ι) :
    pairIdx d e - Finsupp.single ((0 : Fin 2), j) 1 = pairIdx (d - Finsupp.single j 1) e := by
  classical
  refine pairIdx_ext (fun i => ?_) (fun i => ?_)
  · simp only [Finsupp.tsub_apply, pairIdx_apply_zero, Finsupp.single_apply, Prod.mk.injEq,
      true_and]
  · simp only [Finsupp.tsub_apply, pairIdx_apply_one, Finsupp.single_apply, Prod.mk.injEq]
    simp

omit [CommRing R] in
lemma pairIdx_sub_one (d e : ι →₀ ℕ) (j : ι) :
    pairIdx d e - Finsupp.single ((1 : Fin 2), j) 1 = pairIdx d (e - Finsupp.single j 1) := by
  classical
  refine pairIdx_ext (fun i => ?_) (fun i => ?_)
  · simp only [Finsupp.tsub_apply, pairIdx_apply_zero, Finsupp.single_apply, Prod.mk.injEq]
    simp
  · simp only [Finsupp.tsub_apply, pairIdx_apply_one, Finsupp.single_apply, Prod.mk.injEq,
      true_and]

omit [Finite ι] in
lemma powF_add_single (G : FormalGroupLaw R ι) (K : ι →₀ ℕ) (j : ι) :
    powF G (K + Finsupp.single j 1) = powF G K * G.F j := by
  rw [powF, Finsupp.prod_add_index' (fun _ => pow_zero _) (fun _ _ _ => pow_add _ _ _)]
  change powF G K * powF G (Finsupp.single j 1) = _
  rw [powF_single]

/-- The multi-binomial `∏_j C(d_j + e_j, d_j)`. -/
def binomC [Fintype ι] (d e : ι →₀ ℕ) : ℕ := ∏ j, (d j + e j).choose (d j)

lemma pascal_aux (x y P : ℕ) (h : 1 ≤ x + y) :
    (x + y).choose x * P = (if 1 ≤ x then (x - 1 + y).choose (x - 1) * P else 0) +
      (if 1 ≤ y then (x + (y - 1)).choose x * P else 0) := by
  rcases x with _ | a <;> rcases y with _ | b
  · omega
  · simp
  · simp
  · simp only [le_add_iff_nonneg_left, zero_le, if_true, add_tsub_cancel_right]
    rw [show a + 1 + (b + 1) = (a + b + 1) + 1 by omega, Nat.choose_succ_succ',
      show a + (b + 1) = a + b + 1 by omega, show a + 1 + b = a + b + 1 by omega]
    ring

omit [Finite ι] in
lemma binomC_split [Fintype ι] [DecidableEq ι] (d e : ι →₀ ℕ) (j : ι) :
    binomC d e = (d j + e j).choose (d j) *
      ∏ i ∈ Finset.univ.erase j, (d i + e i).choose (d i) :=
  (Finset.mul_prod_erase _ _ (Finset.mem_univ j)).symm

omit [Finite ι] in
lemma binomC_pascal [Fintype ι] [DecidableEq ι] (d e : ι →₀ ℕ) (j : ι) (h : 1 ≤ d j + e j) :
    binomC d e = (if 1 ≤ d j then binomC (d - Finsupp.single j 1) e else 0) +
      (if 1 ≤ e j then binomC d (e - Finsupp.single j 1) else 0) := by
  have hP : ∀ (c : ι →₀ ℕ), ∀ i ∈ Finset.univ.erase j,
      (c - Finsupp.single j 1 : ι →₀ ℕ) i = c i := fun c i hi => by
    have hij : j ≠ i := (Finset.ne_of_mem_erase hi).symm
    simp [hij]
  have e1 : ∏ i ∈ Finset.univ.erase j,
      ((d - Finsupp.single j 1 : ι →₀ ℕ) i + e i).choose ((d - Finsupp.single j 1 : ι →₀ ℕ) i) =
        ∏ i ∈ Finset.univ.erase j, (d i + e i).choose (d i) :=
    Finset.prod_congr rfl fun i hi => by rw [hP d i hi]
  have e2 : ∏ i ∈ Finset.univ.erase j, (d i + (e - Finsupp.single j 1 : ι →₀ ℕ) i).choose (d i) =
        ∏ i ∈ Finset.univ.erase j, (d i + e i).choose (d i) :=
    Finset.prod_congr rfl fun i hi => by rw [hP e i hi]
  rw [binomC_split d e j, binomC_split _ e j, binomC_split d _ j, e1, e2]
  simp only [Finsupp.tsub_apply, Finsupp.single_eq_same]
  exact pascal_aux _ _ _ h

omit [Finite ι] in
lemma sub_single_add_iff {d e K : ι →₀ ℕ} {j : ι} (h : 1 ≤ d j) :
    d - Finsupp.single j 1 + e = K ↔ d + e = K + Finsupp.single j 1 := by
  have hd : d - Finsupp.single j 1 + Finsupp.single j 1 = d :=
    tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr h)
  constructor
  · rintro rfl; rw [add_right_comm, hd]
  · intro h'
    apply add_right_cancel (b := Finsupp.single j 1)
    rw [add_right_comm, hd, h']

/-- **The additive law.** The coefficient of `X^d Y^e` in `(X + Y)^K` is
`∏_j C(K_j, d_j)` if `d + e = K` and `0` otherwise. -/
theorem coeff_powF_additive [Fintype ι] [DecidableEq ι] :
    ∀ (n : ℕ) (K : ι →₀ ℕ), K.degree = n → ∀ d e : ι →₀ ℕ,
      coeff (pairIdx d e) (powF (FormalGroupLaw.additive (R := R)) K) =
        if d + e = K then (binomC d e : R) else 0 := by
  intro n
  induction n with
  | zero =>
    intro K hK d e
    rw [Finsupp.degree_eq_zero_iff] at hK
    subst hK
    simp only [powF, Finsupp.prod_zero_index, coeff_one]
    by_cases h : d + e = 0
    · obtain ⟨rfl, rfl⟩ := add_eq_zero.mp h
      simp [binomC]
    · rw [if_neg h, if_neg]
      intro h0
      apply h
      have hd : d = 0 := Finsupp.ext fun i => by
        rw [← pairIdx_apply_zero d e i, h0]; rfl
      have he : e = 0 := Finsupp.ext fun i => by
        rw [← pairIdx_apply_one d e i, h0]; rfl
      rw [hd, he, add_zero]
  | succ n ih =>
    intro K hK d e
    obtain ⟨j, hj⟩ : ∃ j, K j ≠ 0 := by
      by_contra hc
      push_neg at hc
      have : K = 0 := Finsupp.ext hc
      subst this; simp at hK
    set K' := K - Finsupp.single j 1 with hK'
    have hKK : K = K' + Finsupp.single j 1 :=
      (tsub_add_cancel_of_le (Finsupp.single_le_iff.mpr (Nat.one_le_iff_ne_zero.mpr hj))).symm
    have hdeg : K'.degree = n := by
      have := hK; rw [hKK, Finsupp.degree_add, Finsupp.degree_single] at this; omega
    rw [hKK, powF_add_single,
      show (FormalGroupLaw.additive (R := R) (ι := ι)).F j =
        monomial (Finsupp.single ((0 : Fin 2), j) 1) 1 +
          monomial (Finsupp.single ((1 : Fin 2), j) 1) 1 by
        simp only [FormalGroupLaw.additive]; rfl,
      mul_add, map_add, coeff_mul_monomial, coeff_mul_monomial]
    simp only [single_le_pairIdx_zero, single_le_pairIdx_one, pairIdx_sub_zero, pairIdx_sub_one,
      ih K' hdeg, mul_one]
    by_cases hde : d + e = K' + Finsupp.single j 1
    · have h1 : 1 ≤ d j + e j := by
        have := congrArg (fun f => f j) hde
        simp only [Finsupp.add_apply, Finsupp.single_eq_same] at this; omega
      rw [if_pos hde, binomC_pascal d e j h1]
      push_cast
      have hE : 1 ≤ e j → d + (e - Finsupp.single j 1) = K' := fun h2 => by
        have := (sub_single_add_iff (e := d) (K := K') h2).mpr (by rw [add_comm e d]; exact hde)
        rwa [add_comm (e - _) d] at this
      congr 1
      · by_cases h2 : 1 ≤ d j
        · rw [if_pos h2, if_pos h2, if_pos ((sub_single_add_iff h2).mpr hde)]
        · rw [if_neg h2, if_neg h2]
      · by_cases h2 : 1 ≤ e j
        · rw [if_pos h2, if_pos h2, if_pos (hE h2)]
        · rw [if_neg h2, if_neg h2]
    · rw [if_neg hde]
      have hA : 1 ≤ d j → ¬ (d - Finsupp.single j 1 + e = K') := fun h2 h3 =>
        hde ((sub_single_add_iff h2).mp h3)
      have hB : 1 ≤ e j → ¬ (d + (e - Finsupp.single j 1) = K') := fun h2 h3 => by
        have := (sub_single_add_iff (e := d) (K := K') h2).mp (by rw [add_comm (e - _) d]; exact h3)
        exact hde (by rwa [add_comm e d] at this)
      have z1 : (if 1 ≤ d j then (if d - Finsupp.single j 1 + e = K' then
          ((binomC (d - Finsupp.single j 1) e : ℕ) : R) else 0) else 0) = 0 := by
        split_ifs with h2 h3 <;> first | rfl | exact absurd h3 (hA h2)
      have z2 : (if 1 ≤ e j then (if d + (e - Finsupp.single j 1) = K' then
          ((binomC d (e - Finsupp.single j 1) : ℕ) : R) else 0) else 0) = 0 := by
        split_ifs with h2 h3 <;> first | rfl | exact absurd h3 (hB h2)
      rw [z1, z2, add_zero]

/-- **Additive law.** In `Dist(Ĝ_a^n)`, `δ_d δ_e = (∏_j C(d_j + e_j, d_j)) δ_{d+e}`. -/
theorem conv_additive_single_single [Fintype ι] [DecidableEq ι] (d e : ι →₀ ℕ) :
    conv (FormalGroupLaw.additive (R := R)) (Finsupp.single d 1) (Finsupp.single e 1) =
      (binomC d e : R) • Finsupp.single (d + e) 1 := by
  ext K
  rw [conv_single_single_apply, coeff_powF_additive _ K rfl, Finsupp.smul_apply,
    Finsupp.single_apply, smul_eq_mul]
  split_ifs <;> simp

/-- **(5.1.1.1.2).** For any formal group law, `δ_d δ_e = C(d+e, d) δ_{d+e}` plus terms of
total degree `< |d| + |e|`: the two sides agree at every `K` with `|K| ≥ |d| + |e|`. -/
theorem conv_single_single_leading [Fintype ι] [DecidableEq ι] (G : FormalGroupLaw R ι)
    {d e K : ι →₀ ℕ} (h : d.degree + e.degree ≤ K.degree) :
    conv G (Finsupp.single d 1) (Finsupp.single e 1) K =
      ((binomC d e : R) • Finsupp.single (d + e) (1 : R)) K := by
  rw [conv_single_single_apply_eq_additive G h, conv_additive_single_single]

end

end Leitner2005.Thesis.DistFiltration
