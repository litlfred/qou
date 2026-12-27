import MathlibExt.PeelingAreaBound
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Algebra.Basic
import Mathlib.LinearAlgebra.Dual.Lemmas

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Area bound for positive weights with a central `ℤ/p` symmetry

Let `𝒜` be an ordered commutative algebra of observables with a positive additive functional `I`
(for a lattice gauge theory with compact gauge group: functions of the link variables and the
product Haar measure). Each cell `q` carries a weight `a q + r q` with `0 ≤ r q ≤ (ρ x₀) • a q`.
Multiplying the link variables by central elements of order `p` gives automorphisms `τ c`, one
for each `c : E → ZMod p`, that preserve `I`. The weight at `q` is unchanged when `c` pairs to zero
with the boundary of `q`. The observable `W` averages to zero over the multiples of `c` when `c`
pairs to something nonzero with `C` (a Wilson loop along `C` whose representation has nonzero
charge).

`centre_area_bound`: under the local condition of `PeelingAreaBound`,
`|I (∏ (a + r) · W)| ≤ D · κ ^ #C · ρ ^ A₀ · I (∏ (a + r))`, where `|W| ≤ D` and `A₀` is the least
number of cells in a `ZMod p`-chain with boundary `C`. The gauge group may be non-abelian; only its
centre enters.

## Proof

Expand `∏ (a + r)` over the set `S` of cells where `r` is chosen. If `C` is not the boundary of a
chain on `S`, linear algebra over `ZMod p` gives a `c` that pairs to zero with every cell of `S`
and not with `C` (`exists_separating`). The transformation `τ c` fixes the term and rotates `W`,
so the term integrates to zero (`term_eq_zero`). The terms that survive are bounded by the
`I`-mass of the sets `S` that carry a chain with boundary `C`, and `family_sum_le` bounds that.
-/

namespace PeelingAreaBound

open Finset

variable {P E K 𝒜 : Type*} [DecidableEq P] [Fintype P] [DecidableEq E]
variable {p : ℕ} [Fact p.Prime]

/-- The pairing of a chain of edges with a function on edges. -/
noncomputable def pair (c : E → ZMod p) (f : E →₀ ZMod p) : ZMod p := f.sum fun e v => v * c e

/-- If `C` is not a boundary from `S`, some `c` vanishes on every cell of `S` and not on `C`. -/
theorem exists_separating (bd : P → E →₀ ZMod p) (S : Finset P) (C : E →₀ ZMod p)
    (h : ¬ ∃ n ∈ chains S, bdy bd n = C) :
    ∃ c : E → ZMod p, (∀ q ∈ S, pair c (bd q) = 0) ∧ pair c C ≠ 0 := by
  set V := Submodule.span (ZMod p) (bd '' (S : Set P)) with hV
  have hC : C ∉ V := by
    intro hmem
    refine h (Submodule.span_induction (p := fun g _ => ∃ n ∈ chains S, bdy bd n = g)
      ?_ ⟨0, by simp, by simp⟩ ?_ ?_ hmem)
    · rintro _ ⟨q, hq, rfl⟩
      refine ⟨Pi.single q 1, ?_, ?_⟩
      · rw [mem_chains]; intro q' hq'
        exact Pi.single_eq_of_ne (M := fun _ => ZMod p) (fun h => hq' (by rw [h]; exact hq)) 1
      · rw [bdy, sum_eq_single q (fun q' _ h => by
          rw [Pi.single_eq_of_ne (M := fun _ => ZMod p) h, zero_smul]) (by simp)]
        simp
    · rintro _ _ _ _ ⟨n, hn, rfl⟩ ⟨m, hm, rfl⟩
      rw [mem_chains] at hn hm
      exact ⟨n + m, by rw [mem_chains]; intro q hq; simp [hn q hq, hm q hq], bdy_add _ _ _⟩
    · rintro t _ _ ⟨n, hn, rfl⟩
      rw [mem_chains] at hn
      refine ⟨t • n, by rw [mem_chains]; intro q hq; simp [hn q hq], ?_⟩
      simp [bdy, smul_sum, mul_smul]
  obtain ⟨f, hfC, hfV⟩ := Submodule.exists_dual_map_eq_bot_of_notMem hC inferInstance
  have key : ∀ g, pair (fun e => f (Finsupp.single e 1)) g = f g := by
    intro g
    conv_rhs => rw [← Finsupp.sum_single g, map_finsuppSum]
    refine Finsupp.sum_congr fun e _ => ?_
    rw [← smul_eq_mul, ← map_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
  refine ⟨fun e => f (Finsupp.single e 1), fun q hq => ?_, by rw [key]; exact hfC⟩
  rw [key]
  have : f (bd q) ∈ V.map f := Submodule.mem_map_of_mem (Submodule.subset_span ⟨q, hq, rfl⟩)
  rwa [hfV, Submodule.mem_bot] at this

variable [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
variable [CommRing 𝒜] [PartialOrder 𝒜] [IsOrderedRing 𝒜] [Algebra K 𝒜]

/-- A positive functional with a central `ℤ/p` symmetry, a weight on each cell and an observable
charged along `C`. -/
structure CentreModel (bd : P → E →₀ ZMod p) (C : E →₀ ZMod p) (I : 𝒜 →+ K) (a r : P → 𝒜) (W : 𝒜)
    (x D : K) where
  /-- `I` is positive and `K`-homogeneous. -/
  I_nonneg : ∀ f, 0 ≤ f → 0 ≤ I f
  I_smul : ∀ (k : K) f, I (algebraMap K 𝒜 k * f) = k * I f
  /-- The weight is `a + r` with `0 ≤ r ≤ x a`. -/
  a_nonneg : ∀ q, 0 ≤ a q
  r_nonneg : ∀ q, 0 ≤ r q
  r_le : ∀ q, r q ≤ algebraMap K 𝒜 x * a q
  /-- The observable is bounded by `D`. -/
  D_nonneg : 0 ≤ D
  W_le : W ≤ algebraMap K 𝒜 D
  neg_le_W : -algebraMap K 𝒜 D ≤ W
  /-- Multiplication of the links by central elements. -/
  τ : (E → ZMod p) → 𝒜 →+* 𝒜
  I_τ : ∀ c f, I (τ c f) = I f
  τ_a : ∀ c q, τ c (a q) = a q
  τ_r : ∀ c q, pair c (bd q) = 0 → τ c (r q) = r q
  τ_W : ∀ c, pair c C ≠ 0 → ∑ j : ZMod p, τ (fun e => j * c e) W = 0

namespace CentreModel

variable {bd : P → E →₀ ZMod p} {C : E →₀ ZMod p} {I : 𝒜 →+ K} {a r : P → 𝒜} {W : 𝒜} {x D : K}

/-- The term of `∏ (a + r)` where `r` is chosen on `S`. -/
def term (a r : P → 𝒜) (S : Finset P) : 𝒜 := (∏ q ∈ S, r q) * ∏ q ∈ univ \ S, a q

theorem pair_mul (j : ZMod p) (c : E → ZMod p) (f : E →₀ ZMod p) :
    pair (fun e => j * c e) f = j * pair c f := by
  simp only [pair, Finsupp.sum, mul_sum]
  exact sum_congr rfl fun e _ => by ring

/-- **Selection rule.** A term whose cells do not fill `C` integrates to zero against `W`. -/
theorem term_eq_zero (m : CentreModel bd C I a r W x D) (S : Finset P)
    (h : ¬ ∃ n ∈ chains S, bdy bd n = C) : I (term a r S * W) = 0 := by
  obtain ⟨c, hcS, hcC⟩ := exists_separating bd S C h
  have hfix : ∀ j : ZMod p, m.τ (fun e => j * c e) (term a r S) = term a r S := by
    intro j
    rw [term, map_mul, map_prod, map_prod]
    congr 1
    · exact prod_congr rfl fun q hq => m.τ_r _ q (by rw [pair_mul, hcS q hq, mul_zero])
    · exact prod_congr rfl fun q _ => m.τ_a _ q
  have h1 : ∑ j : ZMod p, I (m.τ (fun e => j * c e) (term a r S * W)) = 0 := by
    simp only [map_mul, hfix]
    rw [← map_sum, ← mul_sum, m.τ_W c hcC, mul_zero, map_zero]
  simp only [m.I_τ, sum_const, card_univ, ZMod.card, nsmul_eq_mul] at h1
  exact (mul_eq_zero.1 h1).resolve_left (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero)

theorem term_nonneg (m : CentreModel bd C I a r W x D) (S : Finset P) : 0 ≤ term a r S :=
  mul_nonneg (prod_nonneg fun q _ => m.r_nonneg q) (prod_nonneg fun q _ => m.a_nonneg q)

theorem I_mono (m : CentreModel bd C I a r W x D) {f g : 𝒜} (h : f ≤ g) : I f ≤ I g := by
  have := m.I_nonneg (g - f) (sub_nonneg.2 h)
  rwa [map_sub, sub_nonneg] at this

/-- Choosing `r` on one more cell costs at most a factor `x`. -/
theorem term_insert (m : CentreModel bd C I a r W x D) (q : P) (S : Finset P) (hq : q ∉ S) :
    I (term a r (insert q S)) ≤ x * I (term a r S) := by
  rw [← m.I_smul]
  refine m.I_mono ?_
  have hmem : q ∈ univ \ S := by simp [hq]
  have hsd : univ \ insert q S = (univ \ S).erase q := by ext; simp [not_or]
  rw [term, term, prod_insert hq, hsd, ← mul_prod_erase _ _ hmem]
  have hn : 0 ≤ (∏ q ∈ S, r q) * ∏ q ∈ (univ \ S).erase q, a q :=
    mul_nonneg (prod_nonneg fun q _ => m.r_nonneg q) (prod_nonneg fun q _ => m.a_nonneg q)
  calc _ = r q * ((∏ q ∈ S, r q) * ∏ q ∈ (univ \ S).erase q, a q) := by ring
    _ ≤ (algebraMap K 𝒜 x * a q) * ((∏ q ∈ S, r q) * ∏ q ∈ (univ \ S).erase q, a q) :=
        mul_le_mul_of_nonneg_right (m.r_le q) hn
    _ = _ := by ring

theorem abs_term_le (m : CentreModel bd C I a r W x D) (S : Finset P) :
    |I (term a r S * W)| ≤ D * I (term a r S) := by
  have ht := m.term_nonneg S
  rw [abs_le, ← m.I_smul]
  constructor
  · rw [← map_neg]
    refine m.I_mono ?_
    have := mul_le_mul_of_nonneg_left m.neg_le_W ht
    calc _ = term a r S * -algebraMap K 𝒜 D := by ring
      _ ≤ _ := this
  · refine m.I_mono ?_
    rw [mul_comm (algebraMap K 𝒜 D)]
    exact mul_le_mul_of_nonneg_left m.W_le ht

/-- **Area bound from the centre alone.** -/
theorem centre_area_bound {M : ℕ} {x₀ ρ κ : K} (h : Local (ZMod p) K M x₀ ρ κ)
    (m : CentreModel bd C I a r W (ρ * x₀) D) (hunit : ∀ q e, bd q e = 0 ∨ IsUnit (bd q e))
    (hdeg : ∀ e, (star bd univ e).card ≤ M + 1) {A₀ : ℕ}
    (harea : ∀ n : P → ZMod p, bdy bd n = C → A₀ ≤ (supp n).card) :
    |I ((∏ q, (a q + r q)) * W)| ≤
      D * (κ ^ C.support.card * ρ ^ A₀) * I (∏ q, (a q + r q)) := by
  have hexp : ∏ q, (a q + r q) = ∑ S ∈ (univ : Finset P).powerset, term a r S := by
    simp only [add_comm (a _)]; rw [prod_add]; rfl
  rw [hexp, sum_mul, map_sum, map_sum]
  let good : Finset P → Bool := fun S => (chains S).filter (fun n => bdy bd n = C) ≠ ∅
  have hgood : ∀ S, good S = true ↔ ∃ n ∈ chains S, bdy bd n = C := by
    intro S
    simp only [good, ne_eq, decide_eq_true_eq, ← nonempty_iff_ne_empty, Finset.Nonempty, mem_filter]
  have hw : ∀ S, ∃ n : P → ZMod p, good S = true → n ∈ chains S ∧ bdy bd n = C := by
    intro S
    by_cases hS : good S = true
    · obtain ⟨n, hn⟩ := (hgood S).1 hS; exact ⟨n, fun _ => hn⟩
    · exact ⟨0, fun h => absurd h hS⟩
  choose n hn using hw
  have hfam := family_sum_le h bd hunit hdeg (ν := fun S => I (term a r S))
    (fun S => m.I_nonneg _ (m.term_nonneg S)) m.term_insert univ univ C.support C A₀
    ((univ : Finset P).powerset.filter fun S => good S = true) n
    (fun e he => Or.inl (Finsupp.mem_support_iff.2 he)) (fun k _ hk => harea k hk)
    (fun S hS => ⟨subset_univ _, by rw [inter_univ]; exact (hn S (mem_filter.1 hS).2).1,
      (hn S (mem_filter.1 hS).2).2⟩)
  calc _ ≤ ∑ S ∈ (univ : Finset P).powerset, |I (term a r S * W)| := abs_sum_le_sum_abs _ _
    _ = ∑ S ∈ (univ : Finset P).powerset with good S = true, |I (term a r S * W)| := by
        rw [sum_filter]
        refine sum_congr rfl fun S _ => ?_
        split_ifs with hS
        · rfl
        · rw [m.term_eq_zero S (fun hh => hS ((hgood S).2 hh)), abs_zero]
    _ ≤ ∑ S ∈ (univ : Finset P).powerset with good S = true, D * I (term a r S) :=
        sum_le_sum fun S _ => m.abs_term_le S
    _ = D * ∑ S ∈ (univ : Finset P).powerset with good S = true, I (term a r S) := by rw [mul_sum]
    _ ≤ D * (κ ^ C.support.card * ρ ^ A₀ * ∑ S ∈ (univ : Finset P).powerset, I (term a r S)) :=
        mul_le_mul_of_nonneg_left hfam m.D_nonneg
    _ = _ := by ring

/-! ### Abelian gauge theory with gauge group `ℤ/p` is a model -/

theorem pair_add (c c' : E → ZMod p) (f : E →₀ ZMod p) :
    pair (c + c') f = pair c f + pair c' f := by
  simp only [pair, Finsupp.sum, ← sum_add_distrib]
  exact sum_congr rfl fun e _ => by rw [Pi.add_apply]; ring

/-- Gauge group `ℤ/p`: link variables `θ : E → ZMod p`, the functional is the sum over `θ`, the
weight at `q` is `a q + g q (holonomy)` for any `g` with `0 ≤ g q ≤ x a q`, and the observable is
any function `χ` of the holonomy along `C` with `∑ χ = 0`. So the hypotheses of `CentreModel` are
satisfiable, for every weight and every `x ≥ 0`. -/
noncomputable def abelian [Fintype E] (bd : P → E →₀ ZMod p) (C : E →₀ ZMod p) (a : P → K)
    (g : P → ZMod p → K) (χ : ZMod p → K) {x D : K} (ha : ∀ q, 0 ≤ a q) (hg0 : ∀ q v, 0 ≤ g q v)
    (hg : ∀ q v, g q v ≤ x * a q) (hD : 0 ≤ D) (hχ : ∀ v, |χ v| ≤ D) (hsum : ∑ v, χ v = 0) :
    CentreModel (𝒜 := (E → ZMod p) → K) bd C
      { toFun := fun f => ∑ θ, f θ, map_zero' := by simp, map_add' := by simp [sum_add_distrib] }
      (fun q _ => a q) (fun q θ => g q (pair θ (bd q))) (fun θ => χ (pair θ C)) x D where
  I_nonneg f hf := sum_nonneg fun θ _ => hf θ
  I_smul k f := by simp [mul_sum, Pi.algebraMap_apply]
  a_nonneg q _ := ha q
  r_nonneg q θ := hg0 q _
  r_le q θ := by simpa [Pi.algebraMap_apply] using hg q _
  D_nonneg := hD
  W_le θ := by simpa [Pi.algebraMap_apply] using (abs_le.1 (hχ _)).2
  neg_le_W θ := by simpa [Pi.algebraMap_apply] using (abs_le.1 (hχ _)).1
  τ c :=
    { toFun := fun f θ => f (θ + c)
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  I_τ c f := Fintype.sum_equiv (Equiv.addRight c) _ _ fun _ => rfl
  τ_a _ _ := rfl
  τ_r c q hc := by funext θ; simp [pair_add, hc]
  τ_W c hc := by
    funext θ
    rw [Finset.sum_apply, Pi.zero_apply, ← hsum]
    refine Fintype.sum_equiv
      ((Equiv.mulRight₀ (pair c C) hc).trans (Equiv.addLeft (pair θ C))) _ _ fun j => ?_
    simp [pair_add, pair_mul]

end CentreModel

end PeelingAreaBound
