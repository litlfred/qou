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

end

end Leitner2005.Thesis.DistFiltration
