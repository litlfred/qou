import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic

/-!
# Block-depth truncation of a trace, and the failure of the `Φ_q` stabilisation

Standalone companion to `conj:phi-q-categorical-truncation`
(output of the `phi-q-truncation` demotion review).

Abstract setting. `ι` is the (finite) set of blocks of a split semisimple
algebra (for `H_n(K, q)` at generic `q`: the partitions `λ ⊢ n`); `c λ ∈ R` is the
block coefficient of an element `x` under a trace, `c λ = τ(e_λ x) = y_λ χ_λ(x)`;
`d : ι → ℕ` is a depth function on blocks (in the paper: Lusztig's `a`-function of the
two-sided Kazhdan–Lusztig cell). Nothing here depends on which `d` is chosen; that is
the point of the first half: the vanishing / stabilisation statement is a property of
*any* block-indexed depth, and its only input is the definition of the support.

Identification (section `TraceIdentification`): for an `R`-algebra `A` with idempotents
`e_λ` summing to `1` and an `R`-linear trace with `τ(e_λ x) = y_λ χ_λ(x)` (the form every trace
on a split semisimple algebra takes), `stratum_eq_trace` identifies the stratum with
`τ(E_k x)`, and `trace_strata` states items 1–3 exactly as the paper does, with
`k⋆(x) = max {d λ : χ_λ(x) ≠ 0}` read off the characters. `trace_factor` derives the
factorisation from `τ = Σ_μ y_μ χ_μ` and `χ_μ(e_λ z) = δ_{λμ} χ_λ(z)`, and
`trace_strata_of_characters` states items 1–3 under those two hypotheses.

Item 4 (section `Braids`): with blocks the partitions `λ ⊢ n` and the GB-depth
`a(λ) = Σ_i C(λ_i, 2)`, `aDepth_le` / `aDepth_indiscrete` show `C(n, 2)` is the maximum,
attained at `(n)`, and `kstar_eq_choose_of_isUnit` shows `k⋆(x) = C(n, 2)` for every unit `x`
(every `T_w`, every braid image) once the index character is an algebra map. What stays
cited rather than formalised: that `a(λ) = Σ_i C(λ_i, 2)` is Lusztig's `a`-function of the
Kazhdan–Lusztig two-sided cell of shape `λ`, and the facts about `H_n(K, q)` itself (split
semisimple, so its traces are combinations of characters; `T_w` and braid images are units).

Second half: the claim's other equality, `Σ_{k ≤ K} α_k m^(k)|_i = Φ_q^{[≤K]}(z_i)` for
every `K`, is incompatible with stabilisation whenever `z_i ≠ 0`, because the
truncated products `Φ_q^{[≤K]}` strictly change with `K`.
-/

namespace QOU.MassCore.CellDepthTruncation

open Finset

section Vanishing

variable {ι R : Type*} [Fintype ι] [CommRing R] [DecidableEq R]

/-- Support of the block-coefficient vector: the blocks where `τ(e_λ x) ≠ 0`. -/
def supp (c : ι → R) : Finset ι := univ.filter (fun l => c l ≠ 0)

/-- `k⋆(x)`: the maximal depth over the support (`0` if the support is empty). -/
def kstar (d : ι → ℕ) (c : ι → R) : ℕ := (supp c).sup d

/-- The depth-`k` stratum `m^(k)(x) = τ(E_k x) = Σ_{d λ = k} τ(e_λ x)`. -/
def stratum (d : ι → ℕ) (c : ι → R) (k : ℕ) : R :=
  ∑ l ∈ univ.filter (fun l => d l = k), c l

lemma le_kstar (d : ι → ℕ) (c : ι → R) {l : ι} (hl : c l ≠ 0) : d l ≤ kstar d c :=
  le_sup (f := d) (by simp [supp, hl])

/-- **Vanishing lemma.** Every stratum strictly above `k⋆` is zero. -/
theorem stratum_eq_zero_of_gt (d : ι → ℕ) (c : ι → R) {k : ℕ} (hk : kstar d c < k) :
    stratum d c k = 0 := by
  apply sum_eq_zero
  intro l hl
  simp only [mem_filter, mem_univ, true_and] at hl
  by_contra h
  have := le_kstar d c h
  omega

/-- **Stabilisation.** For arbitrary weights `α_k`, the weighted tower truncated at any
`K ≥ k⋆` equals the tower truncated at `k⋆`. -/
theorem tower_stable (α : ℕ → R) (d : ι → ℕ) (c : ι → R) {K : ℕ} (hK : kstar d c ≤ K) :
    ∑ k ∈ range (K + 1), α k * stratum d c k
      = ∑ k ∈ range (kstar d c + 1), α k * stratum d c k := by
  have hsub : range (kstar d c + 1) ⊆ range (K + 1) := by
    intro j hj; simp only [mem_range] at *; omega
  rw [← sum_sdiff hsub]
  have htail : ∀ j ∈ range (K + 1) \ range (kstar d c + 1), α j * stratum d c j = 0 := by
    intro j hj
    simp only [mem_sdiff, mem_range] at hj
    rw [stratum_eq_zero_of_gt d c (by omega), mul_zero]
  rw [sum_eq_zero htail, zero_add]

/-- **Reconstruction.** With unit weights the truncated tower is the whole trace
`τ(x) = Σ_λ τ(e_λ x)` (since `Σ_λ e_λ = 1`). -/
theorem tower_total (d : ι → ℕ) (c : ι → R) :
    ∑ k ∈ range (kstar d c + 1), stratum d c k = ∑ l, c l := by
  have h1 : ∑ l, c l = ∑ l ∈ univ.filter (fun l => d l ≤ kstar d c), c l := by
    rw [sum_filter]
    apply sum_congr rfl
    intro l _
    split_ifs with h
    · rfl
    · by_contra hc
      exact h (le_kstar d c hc)
  rw [h1, ← sum_fiberwise_of_maps_to (g := d) (t := range (kstar d c + 1))]
  · apply sum_congr rfl
    intro k hk
    simp only [mem_range] at hk
    unfold stratum
    rw [filter_filter]
    apply sum_congr _ (fun _ _ => rfl)
    ext l
    simp only [mem_filter, mem_univ, true_and]
    constructor
    · intro h; exact ⟨by omega, h⟩
    · intro h; exact h.2
  · intro l hl
    simp only [mem_filter, mem_univ, true_and] at hl
    simp only [mem_range]; omega

/-- **Vacuity.** If some block of maximal depth lies in the support, `k⋆` is the global
maximum, so the truncation removes nothing. For `H_n(q)` and `x = T_w` (or any braid
image) this applies: the index and sign characters `q^{ℓ(w)}`, `(-q⁻¹)^{ℓ(w)}` never
vanish, and both the `a`-function and `gbDepth` attain their maximum on one of them. -/
theorem kstar_eq_of_max_in_supp (d : ι → ℕ) (c : ι → R) {l₀ : ι} (h₀ : c l₀ ≠ 0)
    (hmax : ∀ l, d l ≤ d l₀) : kstar d c = d l₀ :=
  le_antisymm (Finset.sup_le fun l _ => hmax l) (le_kstar d c h₀)

end Vanishing

section TraceIdentification

/-!
## The strata are `τ(E_k x)`, and `k⋆` may be read off the characters

`A` is an `R`-algebra with a family `e : ι → A` summing to `1` (the central primitive
idempotents of a split semisimple `A`), `τ : A → R` is an `R`-linear trace, and
`χ : ι → A → R` are the irreducible characters. The one input from semisimplicity is the
factorisation `τ(e_λ x) = y_λ χ_λ(x)`, which every trace on a split semisimple algebra
satisfies (`τ = Σ_μ y_μ χ_μ` and `χ_μ(e_λ x) = δ_{λμ} χ_λ(x)`); it is taken here as the
hypothesis `hτ`. With it, the block coefficients of the first section are
`c λ = τ(e_λ x)`, the depth-`k` stratum is `τ(E_k x)` with `E_k = Σ_{d λ = k} e_λ`, and the
paper's `k⋆(x) = max {d λ : χ_λ(x) ≠ 0}` is `kstar d (fun λ => χ λ x)`.
-/

variable {ι R A : Type*} [Fintype ι] [CommRing R] [DecidableEq R] [Ring A] [Algebra R A]

/-- `E_k = Σ_{d λ = k} e_λ`, the sum of the central idempotents of depth `k`. -/
def depthIdem (d : ι → ℕ) (e : ι → A) (k : ℕ) : A :=
  ∑ l ∈ univ.filter (fun l => d l = k), e l

omit [DecidableEq R] in
/-- **Identification.** The depth-`k` stratum of the block coefficients `τ(e_λ x)` is
`τ(E_k x)`. -/
theorem stratum_eq_trace (τ : A →ₗ[R] R) (e : ι → A) (d : ι → ℕ) (x : A) (k : ℕ) :
    stratum d (fun l => τ (e l * x)) k = τ (depthIdem d e k * x) := by
  unfold stratum depthIdem
  rw [Finset.sum_mul, map_sum]

/-- The support of `τ(e_λ x)` lies inside the support of `χ_λ(x)`, so the trace-side
`k⋆` is at most the character-side `k⋆`. -/
theorem kstar_le_of_factor (τ : A →ₗ[R] R) (e : ι → A) (χ : ι → A → R) (y : ι → R)
    (hτ : ∀ l z, τ (e l * z) = y l * χ l z) (d : ι → ℕ) (x : A) :
    kstar d (fun l => τ (e l * x)) ≤ kstar d (fun l => χ l x) := by
  apply Finset.sup_le
  intro l hl
  simp only [supp, mem_filter, mem_univ, true_and] at hl
  apply le_kstar
  intro h0
  apply hl
  rw [hτ, h0, mul_zero]

/-- **Items 1–3 in the paper's form.** For an `R`-linear trace `τ` with
`τ(e_λ x) = y_λ χ_λ(x)`, idempotents with `Σ_λ e_λ = 1`, and
`k⋆ = max {d λ : χ_λ(x) ≠ 0}`:
1. `τ(E_k x) = 0` for every `k > k⋆`;
2. `Σ_{k ≤ K'} α_k τ(E_k x) = Σ_{k ≤ k⋆} α_k τ(E_k x)` for every `K' ≥ k⋆`;
3. `Σ_{k ≤ k⋆} τ(E_k x) = τ(x)`. -/
theorem trace_strata (τ : A →ₗ[R] R) (e : ι → A) (χ : ι → A → R) (y : ι → R)
    (hτ : ∀ l z, τ (e l * z) = y l * χ l z) (he : ∑ l, e l = 1)
    (d : ι → ℕ) (α : ℕ → R) (x : A) :
    (∀ k, kstar d (fun l => χ l x) < k → τ (depthIdem d e k * x) = 0) ∧
    (∀ K, kstar d (fun l => χ l x) ≤ K →
      ∑ k ∈ range (K + 1), α k * τ (depthIdem d e k * x)
        = ∑ k ∈ range (kstar d (fun l => χ l x) + 1), α k * τ (depthIdem d e k * x)) ∧
    (∑ k ∈ range (kstar d (fun l => χ l x) + 1), τ (depthIdem d e k * x) = τ x) := by
  have hle := kstar_le_of_factor τ e χ y hτ d x
  set c : ι → R := fun l => τ (e l * x) with hc
  set ks := kstar d (fun l => χ l x)
  have hvan : ∀ k, ks < k → τ (depthIdem d e k * x) = 0 := by
    intro k hk
    rw [← stratum_eq_trace]
    exact stratum_eq_zero_of_gt d c (by omega)
  refine ⟨hvan, ?_, ?_⟩
  · intro K hK
    have hsub : range (ks + 1) ⊆ range (K + 1) := by
      intro j hj; simp only [mem_range] at *; omega
    rw [← sum_sdiff hsub]
    have htail : ∀ j ∈ range (K + 1) \ range (ks + 1),
        α j * τ (depthIdem d e j * x) = 0 := by
      intro j hj
      simp only [mem_sdiff, mem_range] at hj
      rw [hvan j (by omega), mul_zero]
    rw [sum_eq_zero htail, zero_add]
  · -- the tower up to the trace-side `k⋆` is all of `τ(x)`; the extra terms vanish
    have hsub : range (kstar d c + 1) ⊆ range (ks + 1) := by
      intro j hj; simp only [mem_range] at *; omega
    rw [← sum_sdiff hsub]
    have htail : ∀ j ∈ range (ks + 1) \ range (kstar d c + 1),
        τ (depthIdem d e j * x) = 0 := by
      intro j hj
      simp only [mem_sdiff, mem_range] at hj
      rw [← stratum_eq_trace]
      exact stratum_eq_zero_of_gt d c (by omega)
    rw [sum_eq_zero htail, zero_add]
    have htot : ∑ k ∈ range (kstar d c + 1), τ (depthIdem d e k * x) = ∑ l, c l := by
      rw [← tower_total d c]
      exact sum_congr rfl (fun k _ => (stratum_eq_trace τ e d x k).symm)
    rw [htot, hc]
    show ∑ l, τ (e l * x) = τ x
    rw [← map_sum, ← Finset.sum_mul, he, one_mul]

omit [DecidableEq R] [Algebra R A] in
/-- **The factorisation `τ(e_λ x) = y_λ χ_λ(x)`.** If the trace is a combination of the
irreducible characters, `τ = Σ_μ y_μ χ_μ`, and `χ_μ(e_λ z) = δ_{λμ} χ_λ(z)`, then
`τ(e_λ z) = y_λ χ_λ(z)`. (On a split semisimple algebra both hypotheses hold for every
trace: the characters span the traces, and `e_λ` acts as `1` on the `λ`-block and `0` on the
others.) -/
theorem trace_factor [DecidableEq ι] (τ : A → R) (e : ι → A) (χ : ι → A → R)
    (y : ι → R) (hsum : ∀ z, τ z = ∑ m, y m * χ m z)
    (hχ : ∀ m l z, χ m (e l * z) = if m = l then χ l z else 0) (l : ι) (z : A) :
    τ (e l * z) = y l * χ l z := by
  rw [hsum]
  simp only [hχ, mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- Items 1–3 with the trace given as a combination of characters, `τ = Σ_μ y_μ χ_μ`. -/
theorem trace_strata_of_characters [DecidableEq ι] (τ : A →ₗ[R] R) (e : ι → A)
    (χ : ι → A → R) (y : ι → R) (hsum : ∀ z, τ z = ∑ m, y m * χ m z)
    (hχ : ∀ m l z, χ m (e l * z) = if m = l then χ l z else 0) (he : ∑ l, e l = 1)
    (d : ι → ℕ) (α : ℕ → R) (x : A) :
    (∀ k, kstar d (fun l => χ l x) < k → τ (depthIdem d e k * x) = 0) ∧
    (∀ K, kstar d (fun l => χ l x) ≤ K →
      ∑ k ∈ range (K + 1), α k * τ (depthIdem d e k * x)
        = ∑ k ∈ range (kstar d (fun l => χ l x) + 1), α k * τ (depthIdem d e k * x)) ∧
    (∑ k ∈ range (kstar d (fun l => χ l x) + 1), τ (depthIdem d e k * x) = τ x) :=
  trace_strata τ e χ y (trace_factor τ e χ y hsum hχ) he d α x

end TraceIdentification

section Braids

/-!
## Item 4: on units (`T_w`, braid images) `k⋆ = C(n, 2)`

Blocks are indexed by the partitions `λ ⊢ n` and the depth is the GB-depth of
`prop:cellular-depth-filtration`, `a(λ) = Σ_i C(λ_i, 2)` (Lusztig's `a`-function of the
two-sided Kazhdan–Lusztig cell of shape `λ`, in the labelling where `(n)` is the index
representation; that identification is the cited input, the formula is the definition).
Two facts give item 4:

* `a(λ) ≤ C(n, 2)` for every `λ ⊢ n`, with `a((n)) = C(n, 2)` (`aDepth_le`, `aDepth_indiscrete`);
* the index character `χ_{(n)}` is one-dimensional, i.e. an `R`-algebra map `A → R`, so it
  sends every unit of `A` to a unit of `R`, hence to a nonzero element. Every `T_w` and every
  braid image is a unit of `H_n(K, q)` (each `T_s` is invertible), so `(n)` lies in the
  support of `χ_λ(x)` and `k⋆(x)` is the global maximum `C(n, 2)`.
-/

/-- `C(a, 2) + C(b, 2) ≤ C(a + b, 2)`. -/
lemma choose_two_add_le (a b : ℕ) : a.choose 2 + b.choose 2 ≤ (a + b).choose 2 := by
  induction b with
  | zero => simp
  | succ b ih =>
    have h1 : (b + 1).choose 2 = b + b.choose 2 := by
      rw [Nat.choose_succ_succ', Nat.choose_one_right]
    have h2 : (a + (b + 1)).choose 2 = (a + b) + (a + b).choose 2 := by
      rw [← Nat.add_assoc, Nat.choose_succ_succ', Nat.choose_one_right]
    rw [h1, h2]; omega

/-- `Σ_i C(λ_i, 2) ≤ C(Σ_i λ_i, 2)` for any multiset of parts. -/
lemma sum_choose_two_le (s : Multiset ℕ) :
    (s.map (fun i => i.choose 2)).sum ≤ s.sum.choose 2 := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons a s ih =>
    simp only [Multiset.map_cons, Multiset.sum_cons]
    exact le_trans (Nat.add_le_add_left ih _) (choose_two_add_le a s.sum)

/-- The GB-depth `a(λ) = Σ_i C(λ_i, 2)` of a partition of `n`. -/
def aDepth {n : ℕ} (l : Nat.Partition n) : ℕ := (l.parts.map (fun i => i.choose 2)).sum

/-- `a(λ) ≤ C(n, 2)` for every `λ ⊢ n`. -/
theorem aDepth_le {n : ℕ} (l : Nat.Partition n) : aDepth l ≤ n.choose 2 := by
  have h := sum_choose_two_le l.parts
  rwa [l.parts_sum] at h

/-- `a((n)) = C(n, 2)`: the one-row partition attains the maximum. -/
theorem aDepth_indiscrete (n : ℕ) : aDepth (Nat.Partition.indiscrete n) = n.choose 2 := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · rfl
  · unfold aDepth
    rw [Nat.Partition.indiscrete_parts (by omega)]
    simp

variable {R A : Type*} [CommRing R] [IsDomain R] [DecidableEq R] [Ring A] [Algebra R A]

/-- **Item 4 (vacuous on braids).** If the character of the one-row block `(n)` is an
algebra map `χ₀ : A → R` (the index representation), then for every unit `x` of `A`
(in `H_n(K, q)`: every `T_w`, every braid image) `k⋆(x) = C(n, 2)`, the largest GB-depth, so
the truncation of items 1–3 removes nothing. -/
theorem kstar_eq_choose_of_isUnit {n : ℕ} (χ : Nat.Partition n → A → R) (χ₀ : A →ₐ[R] R)
    (h₀ : χ (Nat.Partition.indiscrete n) = χ₀) {x : A} (hx : IsUnit x) :
    kstar aDepth (fun l => χ l x) = n.choose 2 := by
  have hne : χ (Nat.Partition.indiscrete n) x ≠ 0 := by
    rw [h₀]
    exact (hx.map χ₀).ne_zero
  rw [kstar_eq_of_max_in_supp aDepth (fun l => χ l x) hne
    (fun l => (aDepth_le l).trans (aDepth_indiscrete n).ge), aDepth_indiscrete]

end Braids

section PhiQ

variable {F : Type*} [Field F]

/-- `Φ_q^{[≤K]}(z) = ∏_{j=1}^{K} (1 - q^{-j} z)^{-1}`. -/
def phiTrunc (q z : F) (K : ℕ) : F := ∏ j ∈ range K, (1 - (q ^ (j + 1))⁻¹ * z)⁻¹

lemma phiTrunc_succ (q z : F) (K : ℕ) :
    phiTrunc q z (K + 1) = phiTrunc q z K * (1 - (q ^ (K + 1))⁻¹ * z)⁻¹ := by
  unfold phiTrunc; rw [prod_range_succ]

lemma phiTrunc_ne_zero (q z : F) (h : ∀ j : ℕ, 1 - (q ^ (j + 1))⁻¹ * z ≠ 0) (K : ℕ) :
    phiTrunc q z K ≠ 0 := by
  unfold phiTrunc
  exact prod_ne_zero_iff.mpr fun j _ => inv_ne_zero (h j)

/-- **The `Φ_q` side does not stabilise.** For `q ≠ 0`, `z ≠ 0` and no pole hit,
`Φ_q^{[≤K+1]}(z) ≠ Φ_q^{[≤K]}(z)` for every `K`. -/
theorem phiTrunc_succ_ne (q z : F) (hq : q ≠ 0) (hz : z ≠ 0)
    (h : ∀ j : ℕ, 1 - (q ^ (j + 1))⁻¹ * z ≠ 0) (K : ℕ) :
    phiTrunc q z (K + 1) ≠ phiTrunc q z K := by
  intro hEq
  rw [phiTrunc_succ] at hEq
  have hP := phiTrunc_ne_zero q z h K
  have hu : (1 - (q ^ (K + 1))⁻¹ * z)⁻¹ = 1 := by
    have := mul_left_cancel₀ hP (hEq.trans (mul_one _).symm)
    exact this
  have hu' : 1 - (q ^ (K + 1))⁻¹ * z = 1 := by
    have := congrArg (·⁻¹) hu
    simpa using this
  have : (q ^ (K + 1))⁻¹ * z = 0 := by linear_combination -hu'
  rcases mul_eq_zero.mp this with h1 | h1
  · exact inv_ne_zero (pow_ne_zero _ hq) h1
  · exact hz h1

/-- **The conjunction in the original claim is inconsistent.** No sequence can both
(i) equal `Φ_q^{[≤K]}(z)` at every truncation level `K` and (ii) be constant from some
level `k⋆` on, when `q ≠ 0`, `z ≠ 0` and no pole is hit. -/
theorem no_stable_phi_tower (q z : F) (hq : q ≠ 0) (hz : z ≠ 0)
    (h : ∀ j : ℕ, 1 - (q ^ (j + 1))⁻¹ * z ≠ 0)
    (S : ℕ → F) (k₀ : ℕ) (hS : ∀ K, S K = phiTrunc q z K)
    (hstab : ∀ K, k₀ ≤ K → S K = S k₀) : False := by
  apply phiTrunc_succ_ne q z hq hz h k₀
  rw [← hS, ← hS, hstab (k₀ + 1) (by omega)]

/-- The hypotheses are satisfiable: `q = 2`, `z = 1` over `ℚ`. -/
theorem witness_hyp : ∀ j : ℕ, (1 : ℚ) - ((2 : ℚ) ^ (j + 1))⁻¹ * 1 ≠ 0 := by
  intro j hj
  have h2 : (1 : ℚ) < 2 ^ (j + 1) := one_lt_pow₀ (by norm_num) (by omega)
  have : ((2 : ℚ) ^ (j + 1))⁻¹ = 1 := by linear_combination -hj
  rw [inv_eq_one] at this
  linarith

end PhiQ

end QOU.MassCore.CellDepthTruncation

