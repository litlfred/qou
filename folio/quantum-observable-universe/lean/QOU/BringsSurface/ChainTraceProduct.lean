import Mathlib.Tactic

/-!
# On a chain of pieces, the trace and the paired trace are products over the pieces

Bean `qou-n93b`. Pure algebra; no physical reading.

Let `a 0, a 1, …` be pieces of a word and `x_n = a 0 * ⋯ * a (n−1)`. Suppose that at each cut
`k` the prefix lies in a lower algebra `B k`, the next piece in an upper algebra `C k`, and a
`τ`-preserving, left `B k`-linear map `E k` sends `C k` to scalars (the hypothesis of
`QOU.Brings.Dictionary.cut_trace`). Then

* `chain_trace_prod`: `τ(x_n) = ∏ τ(a i)`;
* `chain_paired_prod`: if moreover `star` preserves each `B k` and `C k` and `τ` is cyclic,
  `τ(x_n⋆ x_n) = ∏ τ(a i⋆ a i)`;
* `chain_ratio`: two chains that agree on every piece except those in a set `S` have trace
  ratio `∏_{i ∈ S} τ(a i)/τ(b i)`.

So any trace of a chain word, plain or paired, is a product of one-piece factors, and its
logarithm is a sum of one-piece terms. Two chain words with the same pieces up to the
interfaces differ only by interface factors.
-/

namespace QOU.Brings.ChainTrace

open Finset

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A]

/-- The chain `a 0 * ⋯ * a (n−1)`. -/
def chain (a : ℕ → A) : ℕ → A
  | 0 => 1
  | n + 1 => chain a n * a n

/-- The cut hypotheses at every `k`. -/
structure Cuts (τ : A →ₗ[K] K) (a : ℕ → A) where
  B : ℕ → Subalgebra K A
  C : ℕ → Subalgebra K A
  E : ℕ → A →ₗ[K] A
  pre : ∀ k, chain a k ∈ B k
  piece : ∀ k, a k ∈ C k
  hτE : ∀ k y, τ (E k y) = τ y
  hmod : ∀ k, ∀ b ∈ B k, ∀ y, E k (b * y) = b * E k y
  hC : ∀ k, ∀ c ∈ C k, E k c = τ c • (1 : A)

theorem cut (τ : A →ₗ[K] K) (E : A →ₗ[K] A) (B C : Subalgebra K A)
    (hτE : ∀ y, τ (E y) = τ y) (hmod : ∀ b ∈ B, ∀ y, E (b * y) = b * E y)
    (hC : ∀ c ∈ C, E c = τ c • (1 : A)) {b c : A} (hb : b ∈ B) (hc : c ∈ C) :
    τ (b * c) = τ b * τ c := by
  rw [← hτE, hmod b hb, hC c hc, mul_smul_comm, mul_one, map_smul, smul_eq_mul, mul_comm]

/-- **The trace of a chain is the product of its piece traces.** -/
theorem chain_trace_prod (τ : A →ₗ[K] K) (hone : τ 1 = 1) (a : ℕ → A) (H : Cuts τ a)
    (n : ℕ) : τ (chain a n) = ∏ i ∈ range n, τ (a i) := by
  induction n with
  | zero => simp [chain, hone]
  | succ n ih =>
    rw [chain, cut τ (H.E n) (H.B n) (H.C n) (H.hτE n) (H.hmod n) (H.hC n) (H.pre n)
      (H.piece n), ih, prod_range_succ]

section Star

variable [StarRing A]

omit [Algebra K A] in
theorem star_chain (a : ℕ → A) (n : ℕ) :
    star (chain a (n + 1)) = star (a n) * star (chain a n) := by
  rw [chain, star_mul]

/-- **The paired trace of a chain is the product of the paired piece traces.** -/
theorem chain_paired_prod (τ : A →ₗ[K] K) (hone : τ 1 = 1)
    (hcyc : ∀ x y : A, τ (x * y) = τ (y * x)) (a : ℕ → A) (H : Cuts τ a)
    (hB : ∀ k, ∀ b ∈ H.B k, star b ∈ H.B k) (hCs : ∀ k, ∀ c ∈ H.C k, star c ∈ H.C k)
    (n : ℕ) :
    τ (star (chain a n) * chain a n) = ∏ i ∈ range n, τ (star (a i) * a i) := by
  induction n with
  | zero => simp [chain, hone]
  | succ n ih =>
    set p := chain a n
    have hp : star p * p ∈ H.B n := (H.B n).mul_mem (hB n p (H.pre n)) (H.pre n)
    have ha : a n * star (a n) ∈ H.C n :=
      (H.C n).mul_mem (H.piece n) (hCs n _ (H.piece n))
    have e : τ (star (chain a (n + 1)) * chain a (n + 1)) =
        τ ((star p * p) * (a n * star (a n))) := by
      rw [star_chain, show chain a (n + 1) = p * a n from rfl,
        show star (a n) * star p * (p * a n) = star (a n) * (star p * p * a n) by noncomm_ring,
        hcyc, mul_assoc]
    rw [e, cut τ (H.E n) (H.B n) (H.C n) (H.hτE n) (H.hmod n) (H.hC n) hp ha, ih, hcyc (a n),
      prod_range_succ]

end Star

/-- **Two chains that differ only on the pieces in `S` have trace ratio `∏_{i ∈ S}`**, stated
without division: `τ(chain a) · ∏_{i ∈ S} τ(b i) = τ(chain b) · ∏_{i ∈ S} τ(a i)`. Over a field
with every `τ (b i) ≠ 0` this is `τ(chain a)/τ(chain b) = ∏_{i ∈ S} τ(a i)/τ(b i)`. -/
theorem chain_ratio (τ : A →ₗ[K] K) (hone : τ 1 = 1) (a b : ℕ → A) (Ha : Cuts τ a)
    (Hb : Cuts τ b) (n : ℕ) (S : Finset ℕ) (hS : S ⊆ range n)
    (hagree : ∀ i ∈ range n, i ∉ S → a i = b i) :
    τ (chain a n) * ∏ i ∈ S, τ (b i) = τ (chain b n) * ∏ i ∈ S, τ (a i) := by
  rw [chain_trace_prod τ hone a Ha, chain_trace_prod τ hone b Hb, ← prod_sdiff hS,
    ← prod_sdiff (f := fun i => τ (b i)) hS]
  have e : ∏ i ∈ range n \ S, τ (a i) = ∏ i ∈ range n \ S, τ (b i) :=
    prod_congr rfl fun i hi => by
      rw [mem_sdiff] at hi; rw [hagree i hi.1 hi.2]
  rw [e]; ring

end QOU.Brings.ChainTrace
