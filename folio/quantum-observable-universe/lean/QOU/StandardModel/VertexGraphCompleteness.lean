import Mathlib.Combinatorics.Enumerative.Catalan.Basic
import Mathlib.Data.Nat.Choose.Vandermonde
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Algebra.Order.BigOperators.Group.List
import Mathlib.Algebra.Algebra.Basic

/-!
# Completeness of the vertex-graph enumeration: where a strand bound can and cannot come from

Owner (2026-12-13): *"how do completeness?"* Completeness of the enumeration in
`docs/audits/2026-12-13-vertex-graph-enumeration.md` needs premise P3: every Lagrangian
term lives at a bounded strand count `N` (`VertexGraph.VertexGraphTermsBelow`). This file
records three proved facts that locate where such an `N` can come from.

1. **Invariance alone gives no bound** (`invariant_count_pos`). In the Temperley–Lieb
   category the invariants `Hom(1, V^{⊗2k})` number the Catalan number `C_k`
   (`fibre-preserves-fpdim`, PR 14108), and `C_k ≥ 1` for every `k`. So invariant terms exist
   at every even strand count; neither the braid relations, nor the finiteness of each
   `H_n(q)`, nor `FPdim V = 2` stops them. A cut must come from somewhere else.

2. **The antisymmetric (sign-channel) part is finite** (`exterior_rank_vanishes`,
   `exterior_split`). If matter is `Λ(V ⊕ W*)` (named choice N35), the `k`-strand
   antisymmetric piece of a rank-`r` space has dimension `choose r k`, which is `0` for
   `k > r`; with `r = 3 + 2`, every matter multiplet lives on at most `5` strands, and
   `choose 5 k = Σ_a choose 3 a · choose 2 (k − a)` splits it into colour/weak pieces. This is
   a strand bound for the **field content**, from the ranks, not for the **terms**.

3. **A dimension cut gives a strand bound for terms** (`strands_le_of_powerCounting`). If every
   field has mass dimension at least `1` (twice-dimension `≥ 2`: scalars and vectors `2`,
   fermions `3`, a derivative `2`), every field sits on at most `s` strands, and a term has total
   mass dimension at most `D`, then the term has at most `D` fields and at most `D · s` strands.
   The cut `D` is the premise `PowerCountingCut` (no instance): `D = 4` is renormalisability,
   `D = 6` the first effective order. Nothing in the braid algebra supplies it.

So the strand bound P3 reduces to two premises outside the braid relations: the matter
choice (N35, which bounds `s`) and a power-counting cut (which bounds the number of fields).
That is the same status completeness has in the Standard Model, where gauge invariance
allows operators of every dimension and the list is closed by power counting.
Scope (a): no numerical input, no comparison with measured values.
-/

namespace QOU.StandardModel.VertexGraph

/-- **1. Invariants at every strand count.** `C_k ≥ 1` for every `k`: the Temperley–Lieb
category has a nonzero invariant on `2k` strands for every `k`, so invariance alone does not
bound the strand count of a term. -/
theorem invariant_count_pos (k : ℕ) : 0 < catalan k := by
  have h := succ_mul_catalan_eq_centralBinom k
  have hc : 0 < k.centralBinom := Nat.centralBinom_pos k
  rw [← h] at hc
  exact Nat.pos_of_mul_pos_left hc

/-- **2a. The sign channel on more strands than the rank vanishes.** The `k`-th antisymmetric
power of a rank-`r` space has dimension `choose r k`, zero for `k > r`. -/
theorem exterior_rank_vanishes {r k : ℕ} (hk : r < k) : Nat.choose r k = 0 :=
  Nat.choose_eq_zero_of_lt hk

/-- **2b. Colour/weak split of the antisymmetric powers of `V ⊕ W*`** (ranks `3` and `2`):
`choose 5 k = Σ_{a} choose 3 a · choose 2 (k − a)`. -/
theorem exterior_split (k : ℕ) :
    Nat.choose 5 k = ∑ ij ∈ Finset.antidiagonal k, Nat.choose 3 ij.1 * Nat.choose 2 ij.2 :=
  Nat.add_choose_eq 3 2 k

/-- The total antisymmetric content of `V ⊕ W*` lives on at most `5` strands: the sum of
`choose 5 k` over `k ≤ 5` is the whole `2^5 = 32`. -/
theorem exterior_total : ∑ k ∈ Finset.range 6, Nat.choose 5 k = 32 := by decide

/-- A field, recorded by twice its mass dimension and its strand count. -/
structure FieldData where
  dim2 : ℕ
  strands : ℕ

/-- **Premise (no instance): power-counting cut.** Every term (a list of fields) has total
twice-dimension at most `2 * D`, every field has twice-dimension at least `2`, and every field
sits on at most `s` strands. `D = 4` is renormalisability; it is a choice, not a consequence of
the braid relations. -/
class PowerCountingCut (Term : Type*) (fields : Term → List FieldData) (D s : ℕ) : Prop where
  dim_le : ∀ t, ((fields t).map FieldData.dim2).sum ≤ 2 * D
  dim_ge : ∀ t, ∀ f ∈ fields t, 2 ≤ f.dim2
  strands_le : ∀ t, ∀ f ∈ fields t, f.strands ≤ s

theorem two_mul_length_le (L : List FieldData) (hge : ∀ f ∈ L, 2 ≤ f.dim2) :
    2 * L.length ≤ (L.map FieldData.dim2).sum := by
  induction L with
  | nil => simp
  | cons f L ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    have h1 := hge f (by simp)
    have h2 := ih (fun g hg => hge g (by simp [hg]))
    omega

theorem strand_sum_le (L : List FieldData) (s : ℕ) (hs : ∀ f ∈ L, f.strands ≤ s) :
    (L.map FieldData.strands).sum ≤ L.length * s := by
  induction L with
  | nil => simp
  | cons f L ih =>
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.succ_mul]
    have h1 := hs f (by simp)
    have h2 := ih (fun g hg => hs g (by simp [hg]))
    omega

/-- **3. A power-counting cut bounds the strands of every term.** Under `PowerCountingCut`
a term has at most `D` fields and at most `D * s` strands. With `D = 4` and corpus words on
at most `3` strands this is `N = 12`; with `D = 6`, `N = 18`. The bound is only as good as the
premise. -/
theorem strands_le_of_powerCounting {Term : Type*} {fields : Term → List FieldData} {D s : ℕ}
    [hc : PowerCountingCut Term fields D s] (t : Term) :
    (fields t).length ≤ D ∧ ((fields t).map FieldData.strands).sum ≤ D * s := by
  have hl : (fields t).length ≤ D := by
    have := two_mul_length_le (fields t) (hc.dim_ge t)
    have := hc.dim_le t
    omega
  refine ⟨hl, ?_⟩
  exact (strand_sum_le (fields t) s (hc.strands_le t)).trans (Nat.mul_le_mul_right s hl)

/-! ## 4. An h-order cut also bounds the strands (a cut the corpus already uses)

PR 14068: the connected part of a product of vertex words `g₁ ⋯ g_k` is the product of the
departures `D(gⱼ) = gⱼ − T_{π(gⱼ)}`, and each departure is divisible by `h`. Then the connected
part is divisible by `h^k` (`prod_mem_hpow`). So keeping only terms whose connected part survives
modulo `h^{K+1}` keeps at most `K` vertex words (`length_le_of_hcut`), hence at most `K · s` strands.

This does NOT make the h-order cut a mass-dimension cut: with the same vertex words the
dimension-4 term `|DH|²` (two covariant-derivative words) and the dimension-6 term `ψ⁴` both have
connected order 2, and the dimension-6 classes sit at orders 2 and 3
(`computations/probes/h_order_dimension`). The h-order counts vertex words (coupling order). -/

section HCut

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- If each factor is `h` times something, the product is `h^k` times something. -/
theorem prod_mem_hpow (h : R) (L : List A) (hL : ∀ x ∈ L, ∃ y, x = algebraMap R A h * y) :
    ∃ y, L.prod = algebraMap R A h ^ L.length * y := by
  induction L with
  | nil => exact ⟨1, by simp⟩
  | cons x L ih =>
    obtain ⟨y, rfl⟩ := hL x (by simp)
    obtain ⟨y', hy'⟩ := ih (fun z hz => hL z (by simp [hz]))
    refine ⟨y * y', ?_⟩
    rw [List.prod_cons, hy', List.length_cons, pow_succ']
    have hc : y * algebraMap R A h ^ L.length = algebraMap R A h ^ L.length * y := by
      rw [← map_pow]; exact (Algebra.commutes _ _).symm
    rw [mul_assoc, ← mul_assoc y, hc]; simp only [mul_assoc]

/-- **h-order cut ⇒ vertex bound.** If every departure is divisible by `h` and the connected part
is not divisible by `h^{K+1}`, there are at most `K` vertex words. -/
theorem length_le_of_hcut (h : R) (K : ℕ) (L : List A)
    (hL : ∀ x ∈ L, ∃ y, x = algebraMap R A h * y)
    (hsurv : ¬ ∃ y, L.prod = algebraMap R A h ^ (K + 1) * y) : L.length ≤ K := by
  by_contra hlt
  push_neg at hlt
  obtain ⟨y, hy⟩ := prod_mem_hpow h L hL
  apply hsurv
  refine ⟨algebraMap R A h ^ (L.length - (K + 1)) * y, ?_⟩
  rw [hy, ← mul_assoc, ← pow_add]
  congr 2
  omega

/-- With each vertex word on at most `s` strands, the surviving term uses at most `K * s` strands. -/
theorem strands_le_of_hcut (h : R) (K s : ℕ) (L : List A) (st : List ℕ)
    (hlen : st.length = L.length) (hs : ∀ n ∈ st, n ≤ s)
    (hL : ∀ x ∈ L, ∃ y, x = algebraMap R A h * y)
    (hsurv : ¬ ∃ y, L.prod = algebraMap R A h ^ (K + 1) * y) : st.sum ≤ K * s := by
  have hK := length_le_of_hcut h K L hL hsurv
  have : st.sum ≤ st.length * s := by
    clear hlen hK
    induction st with
    | nil => simp
    | cons n st ih =>
      simp only [List.sum_cons, List.length_cons, Nat.succ_mul]
      have h1 := hs n (by simp)
      have h2 := ih (fun m hm => hs m (by simp [hm]))
      omega
  exact this.trans (Nat.mul_le_mul_right s (hlen ▸ hK))

end HCut

end QOU.StandardModel.VertexGraph
