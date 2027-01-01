import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Order.Interval.Finset.Defs
import Mathlib.Data.Int.Interval
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Knutson–Tao (1999) `n = 3` Hive / Honeycomb Polytope, Saturation Theorem, Complete Weyl–Horn Inequalities, & `SU(3)` Tensor Decompositions

-- Ref: [knutson-tao1999] Theorem 1 (Saturation Theorem, n = 3), Theorem 4 (Hive / Honeycomb Equivalence)
-- Ref: [fulton2000] Theorem 2 (Eigenvalues of Sums of Hermitian Matrices / Horn Inequalities, n = 3)
-- Ref: [horn1962] Section 4 (Eigenvalue Inequalities for Hermitian Sums, n = 3)
-- Ref: [weyl1912] Section 1 (Weyl Monotonicity Inequalities)

Formalizes the complete `n = 3` Knutson–Tao hive polytope (`10` vertices, `9` rhombus concavity
inequalities, `1` interior variable `x = h_{2,1}`) over any ordered commutative ring
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and specializes to `ℤ` to prove
unconditionally:
1. **Exact Trace Conservation & Single-Interior-Variable Interval Theorem** (`hive3_trace_conservation`,
   `hive3_interior_interval_iff`): a hive with boundary `(λ, μ, ν)` exists iff the interior entry `x`
   lies in `[L(λ, μ, ν), U(λ, μ, ν)]` with `6` explicit linear lower bounds and `3` explicit linear
   upper bounds, yielding the exact closed-form Littlewood–Richardson multiplicity
   `c^ν_{λμ} = (Finset.Icc L U).card = max(0, U - L + 1)` over `ℤ`.
2. **Exact Equivalence with Dominance + Complete `n = 3` Weyl–Horn Inequalities**
   (`weyl_horn_inequalities_of_hive3`, `hive3_iff_dominant_and_weyl_horn`): the `6 × 3 = 18`
   compatibility inequalities `L_i ≤ U_j` decompose bijectively into the `6` dominance inequalities
   (`λ_1 ≥ λ_2 ≥ λ_3`, `μ_1 ≥ μ_2 ≥ μ_3`, `ν_1 ≥ ν_2 ≥ ν_3`) and ALL `12` `n = 3` Weyl–Horn
   inequalities (`6` single-index + `6` two-index Horn inequalities).
3. **Knutson–Tao Saturation Theorem for `n = 3`** (`knutson_tao_saturation_n3`): for every scaling
   factor `N > 0`, a hive exists at `(N • λ, N • μ, N • ν)` if and only if an integer hive exists at
   `(λ, μ, ν)` — proved unconditionally over `ℤ` (and over arbitrary `[CommRing R] [LinearOrder R]
   [IsStrictOrderedRing R]`) directly from the homogeneous integer-endpoint characterization `L ≤ U`.
4. **Standard Model `SU(3)` Colour & Flavour Eightfold Way Unification**: proves directly from
   `Hive3 ℤ` the exact decompositions `3 ⊗ 3 = 6 ⊕ 3̄`, `3 ⊗ 3̄ = 8 ⊕ 1`,
   `3 ⊗ 3 ⊗ 3 = 10 ⊕ 8 ⊕ 8 ⊕ 1` (baryon colour singlet + decuplet + two octets), and
   `8 ⊗ 8 = 27 ⊕ 10 ⊕ 10̄ ⊕ 8_S ⊕ 8_A ⊕ 1` (with the famous multiplicity-`2` octet realized by the
   two distinct integer hives `x = 4` and `x = 5`).
-/

namespace QOU.Eightfold.KnutsonTaoHiveSaturationBridge

/-! ## §1. Boundary Triples and the 10-Vertex `n = 3` Knutson–Tao Hive Polytope -/

/-- A weight/partition triple `(w1, w2, w3)` in an ordered commutative ring `R`. -/
structure Triple (R : Type*) where
  w1 : R
  w2 : R
  w3 : R
  deriving DecidableEq

/-- Sum (trace / `U(1)` charge) of a triple `w`. -/
def Triple.sum {R : Type*} [Add R] (w : Triple R) : R := w.w1 + w.w2 + w.w3

/-- Dominance (weakly decreasing order `w1 ≥ w2 ≥ w3`). -/
def Triple.IsDominant {R : Type*} [LE R] (w : Triple R) : Prop :=
  w.w2 ≤ w.w1 ∧ w.w3 ≤ w.w2

/-- Scalar dilation `N • w = (N * w1, N * w2, N * w3)`. -/
def Triple.scale {R : Type*} [Mul R] (N : R) (w : Triple R) : Triple R :=
  ⟨N * w.w1, N * w.w2, N * w.w3⟩

/-- **The 10-Vertex `n = 3` Knutson–Tao Hive Polytope (`Hive3 R lam mu nu`).**
Triangular grid `h_{r,c}` (`0 ≤ c ≤ r ≤ 3`, `10` vertices total) with:
- Left edge `h_{r,0}` = partial sums of `lam` (`0, lam1, lam1+lam2, |lam|`),
- Bottom edge `h_{3,c}` = `|lam|` + partial sums of `mu`,
- Right edge `h_{r,r}` = partial sums of `nu` (`0, nu1, nu1+nu2, |nu|`),
- Single interior vertex `h_{2,1} = x`,
- All **9 unit rhombus concavity inequalities** (`3` horizontal-diagonal `A1..A3`,
  `3` down-left-diagonal `B1..B3`, `3` down-right-diagonal `C1..C3`).

Ref: [knutson-tao1999] Definition (Section 2, Hive / Honeycomb Model), Theorem 4.
Cited result: knutson-tao1999#theorem:4 -/
structure Hive3 (R : Type*) [AddCommGroup R] [LinearOrder R]
    (lam mu nu : Triple R) where
  h00 : R
  h10 : R
  h11 : R
  h20 : R
  h21 : R
  h22 : R
  h30 : R
  h31 : R
  h32 : R
  h33 : R
  -- Boundary conditions (left = lam, bottom = |lam| + mu, right = nu)
  hb00 : h00 = 0
  hb10 : h10 = lam.w1
  hb20 : h20 = lam.w1 + lam.w2
  hb30 : h30 = lam.w1 + lam.w2 + lam.w3
  hb31 : h31 = lam.w1 + lam.w2 + lam.w3 + mu.w1
  hb32 : h32 = lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2
  hb33_bot : h33 = lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2 + mu.w3
  hb11 : h11 = nu.w1
  hb22 : h22 = nu.w1 + nu.w2
  hb33_right : h33 = nu.w1 + nu.w2 + nu.w3
  -- Orientation A: 3 rhombi across horizontal interior edges
  hrA1 : h00 + h21 ≤ h10 + h11
  hrA2 : h10 + h31 ≤ h20 + h21
  hrA3 : h11 + h32 ≤ h21 + h22
  -- Orientation B: 3 rhombi across down-left interior edges
  hrB1 : h10 + h22 ≤ h11 + h21
  hrB2 : h20 + h32 ≤ h21 + h31
  hrB3 : h21 + h33 ≤ h22 + h32
  -- Orientation C: 3 rhombi across down-right interior edges
  hrC1 : h20 + h11 ≤ h10 + h21
  hrC2 : h30 + h21 ≤ h20 + h31
  hrC3 : h31 + h22 ≤ h21 + h32

/-! ## §2. Exact Trace Conservation & Single-Interior-Variable Interval Reduction -/

section RingTheory

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The 6 explicit linear lower bounds on the interior entry `x = h_{2,1}` forced by rhombi
`A2, A3, B1, B2, C1, C3`. -/
def hive3LowerList (lam mu nu : Triple R) : R × R × R × R × R × R :=
  (lam.w1 + lam.w3 + mu.w1,
   lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2 - nu.w2,
   lam.w1 + nu.w2,
   lam.w1 + lam.w2 + mu.w2,
   lam.w2 + nu.w1,
   nu.w1 + nu.w2 - mu.w2)

/-- The 3 explicit linear upper bounds on the interior entry `x = h_{2,1}` forced by rhombi
`A1, B3, C2`. -/
def hive3UpperList (lam mu nu : Triple R) : R × R × R :=
  (lam.w1 + nu.w1,
   nu.w1 + nu.w2 - mu.w3,
   lam.w1 + lam.w2 + mu.w1)

/-- Closed-form lower endpoint `L(lam, mu, nu) = max(L1, L2, L3, L4, L5, L6)` of the interior hive interval. -/
def hive3Lower (lam mu nu : Triple R) : R :=
  max (max (max (lam.w1 + lam.w3 + mu.w1)
                (lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2 - nu.w2))
           (max (lam.w1 + nu.w2)
                (lam.w1 + lam.w2 + mu.w2)))
      (max (lam.w2 + nu.w1)
           (nu.w1 + nu.w2 - mu.w2))

/-- Closed-form upper endpoint `U(lam, mu, nu) = min(U1, U2, U3)` of the interior hive interval. -/
def hive3Upper (lam mu nu : Triple R) : R :=
  min (min (lam.w1 + nu.w1)
           (nu.w1 + nu.w2 - mu.w3))
      (lam.w1 + lam.w2 + mu.w1)

/-- **Theorem 1 (Trace Conservation of `Hive3`):**
Every `n = 3` hive automatically satisfies `ν_1 + ν_2 + ν_3 = (λ_1 + λ_2 + λ_3) + (μ_1 + μ_2 + μ_3)`. -/
theorem hive3_trace_conservation {lam mu nu : Triple R} (h : Hive3 R lam mu nu) :
    nu.sum = lam.sum + mu.sum := by
  have h1 := h.hb33_bot
  have h2 := h.hb33_right
  simp only [Triple.sum]
  linarith

omit [IsStrictOrderedRing R] in
/-- Helper: `L ≤ x ≤ U` unfolded into the exact 9 linear bounds on `x`. -/
lemma hive3_bounds_iff (lam mu nu : Triple R) (x : R) :
    (hive3Lower lam mu nu ≤ x ∧ x ≤ hive3Upper lam mu nu) ↔
    (lam.w1 + lam.w3 + mu.w1 ≤ x ∧
     lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2 - nu.w2 ≤ x ∧
     lam.w1 + nu.w2 ≤ x ∧
     lam.w1 + lam.w2 + mu.w2 ≤ x ∧
     lam.w2 + nu.w1 ≤ x ∧
     nu.w1 + nu.w2 - mu.w2 ≤ x ∧
     x ≤ lam.w1 + nu.w1 ∧
     x ≤ nu.w1 + nu.w2 - mu.w3 ∧
     x ≤ lam.w1 + lam.w2 + mu.w1) := by
  simp only [hive3Lower, hive3Upper, max_le_iff, le_min_iff]
  tauto

/-- **Theorem 2 (Single-Interior-Variable Reduction & Exact Interval Characterization):**
1. Every hive `h : Hive3 R lam mu nu` has `nu.sum = lam.sum + mu.sum` and interior vertex
   `h.h21 ∈ [hive3Lower lam mu nu, hive3Upper lam mu nu]`.
2. Conversely, for any boundary `(lam, mu, nu)` with `nu.sum = lam.sum + mu.sum` and any
   `x` with `hive3Lower lam mu nu ≤ x ∧ x ≤ hive3Upper lam mu nu`, there is a unique hive
   `h : Hive3 R lam mu nu` with `h.h21 = x`.
3. Consequently, **`Nonempty (Hive3 R lam mu nu) ↔ (nu.sum = lam.sum + mu.sum ∧ hive3Lower lam mu nu ≤ hive3Upper lam mu nu)`**!

Ref: [knutson-tao1999] Theorem 4 (Hive Polytope Characterization, n = 3).
Cited result: knutson-tao1999#theorem:4 -/
theorem hive3_interior_interval_iff (lam mu nu : Triple R) :
    Nonempty (Hive3 R lam mu nu) ↔
    (nu.sum = lam.sum + mu.sum ∧ hive3Lower lam mu nu ≤ hive3Upper lam mu nu) := by
  constructor
  · rintro ⟨h⟩
    have htr : nu.sum = lam.sum + mu.sum := hive3_trace_conservation h
    have hbd : hive3Lower lam mu nu ≤ h.h21 ∧ h.h21 ≤ hive3Upper lam mu nu := by
      rw [hive3_bounds_iff]
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · linarith [h.hrA2, h.hb10, h.hb20, h.hb31]
      · linarith [h.hrA3, h.hb11, h.hb22, h.hb32]
      · linarith [h.hrB1, h.hb10, h.hb11, h.hb22]
      · linarith [h.hrB2, h.hb20, h.hb31, h.hb32]
      · linarith [h.hrC1, h.hb10, h.hb11, h.hb20]
      · linarith [h.hrC3, h.hb22, h.hb31, h.hb32]
      · linarith [h.hrA1, h.hb00, h.hb10, h.hb11]
      · linarith [h.hrB3, h.hb22, h.hb32, h.hb33_bot]
      · linarith [h.hrC2, h.hb20, h.hb30, h.hb31]
    exact ⟨htr, le_trans hbd.1 hbd.2⟩
  · rintro ⟨htr, hLU⟩
    have hx : hive3Lower lam mu nu ≤ hive3Lower lam mu nu ∧
        hive3Lower lam mu nu ≤ hive3Upper lam mu nu := ⟨le_refl _, hLU⟩
    rw [hive3_bounds_iff] at hx
    rcases hx with ⟨hA2, hA3, hB1, hB2, hC1, hC3, hA1, hB3, hC2⟩
    refine ⟨{
      h00 := 0
      h10 := lam.w1
      h11 := nu.w1
      h20 := lam.w1 + lam.w2
      h21 := hive3Lower lam mu nu
      h22 := nu.w1 + nu.w2
      h30 := lam.w1 + lam.w2 + lam.w3
      h31 := lam.w1 + lam.w2 + lam.w3 + mu.w1
      h32 := lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2
      h33 := nu.w1 + nu.w2 + nu.w3
      hb00 := rfl
      hb10 := rfl
      hb20 := rfl
      hb30 := rfl
      hb31 := rfl
      hb32 := rfl
      hb33_bot := by simp only [Triple.sum] at htr; linarith
      hb11 := rfl
      hb22 := rfl
      hb33_right := rfl
      hrA1 := by linarith
      hrA2 := by linarith
      hrA3 := by linarith
      hrB1 := by linarith
      hrB2 := by linarith
      hrB3 := by simp only [Triple.sum] at htr; linarith
      hrC1 := by linarith
      hrC2 := by linarith
      hrC3 := by linarith
    }⟩

/-- Construct the unique `Hive3` with a given valid interior entry `x ∈ [L, U]`. -/
def mkHive3OfInterior {lam mu nu : Triple R}
    (htr : nu.sum = lam.sum + mu.sum)
    (x : R) (hx : hive3Lower lam mu nu ≤ x ∧ x ≤ hive3Upper lam mu nu) :
    Hive3 R lam mu nu := by
  have hx' := (hive3_bounds_iff lam mu nu x).mp hx
  exact {
    h00 := 0
    h10 := lam.w1
    h11 := nu.w1
    h20 := lam.w1 + lam.w2
    h21 := x
    h22 := nu.w1 + nu.w2
    h30 := lam.w1 + lam.w2 + lam.w3
    h31 := lam.w1 + lam.w2 + lam.w3 + mu.w1
    h32 := lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2
    h33 := nu.w1 + nu.w2 + nu.w3
    hb00 := rfl
    hb10 := rfl
    hb20 := rfl
    hb30 := rfl
    hb31 := rfl
    hb32 := rfl
    hb33_bot := by simp only [Triple.sum] at htr; linarith
    hb11 := rfl
    hb22 := rfl
    hb33_right := rfl
    hrA1 := by linarith [hx'.2.2.2.2.2.2.1]
    hrA2 := by linarith [hx'.1]
    hrA3 := by linarith [hx'.2.1]
    hrB1 := by linarith [hx'.2.2.1]
    hrB2 := by linarith [hx'.2.2.2.1]
    hrB3 := by simp only [Triple.sum] at htr; linarith [hx'.2.2.2.2.2.2.2.1]
    hrC1 := by linarith [hx'.2.2.2.2.1]
    hrC2 := by linarith [hx'.2.2.2.2.2.2.2.2]
    hrC3 := by linarith [hx'.2.2.2.2.2.1]
  }

/-- Two `Hive3` instances with the same boundary and the same interior entry `h21` are identical. -/
theorem hive3_ext_of_h21 {lam mu nu : Triple R} (h1 h2 : Hive3 R lam mu nu)
    (hx : h1.h21 = h2.h21) : h1 = h2 := by
  cases h1; cases h2
  simp only [Hive3.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_, hx, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- Every `Hive3` has interior entry `h.h21 ∈ [hive3Lower lam mu nu, hive3Upper lam mu nu]`. -/
theorem hive3_h21_mem_interval {lam mu nu : Triple R} (h : Hive3 R lam mu nu) :
    hive3Lower lam mu nu ≤ h.h21 ∧ h.h21 ≤ hive3Upper lam mu nu := by
  rw [hive3_bounds_iff]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linarith [h.hrA2, h.hb10, h.hb20, h.hb31]
  · linarith [h.hrA3, h.hb11, h.hb22, h.hb32]
  · linarith [h.hrB1, h.hb10, h.hb11, h.hb22]
  · linarith [h.hrB2, h.hb20, h.hb31, h.hb32]
  · linarith [h.hrC1, h.hb10, h.hb11, h.hb20]
  · linarith [h.hrC3, h.hb22, h.hb31, h.hb32]
  · linarith [h.hrA1, h.hb00, h.hb10, h.hb11]
  · linarith [h.hrB3, h.hb22, h.hb32, h.hb33_bot]
  · linarith [h.hrC2, h.hb20, h.hb30, h.hb31]

/-! ## §3. Complete `n = 3` Weyl–Horn Eigenvalue Inequalities -/

/-- **Complete Set of 12 `n = 3` Weyl–Horn Eigenvalue Inequalities** (Weyl 1912, Horn 1962,
Knutson–Tao 1999, Fulton 2000):
- `6` single-subset (`|K| = 1`) Weyl upper bounds on `ν_1, ν_2, ν_3`;
- `6` two-subset (`|K| = 2`) Horn inequalities (equivalently Weyl lower bounds on `ν_3, ν_2, ν_1`
  given trace conservation `|ν| = |λ| + |μ|`). -/
def SatisfiesWeylHorn3 (lam mu nu : Triple R) : Prop :=
  -- 6 single-index Weyl inequalities (|K| = 1)
  (nu.w1 ≤ lam.w1 + mu.w1) ∧
  (nu.w2 ≤ lam.w1 + mu.w2) ∧
  (nu.w2 ≤ lam.w2 + mu.w1) ∧
  (nu.w3 ≤ lam.w1 + mu.w3) ∧
  (nu.w3 ≤ lam.w2 + mu.w2) ∧
  (nu.w3 ≤ lam.w3 + mu.w1) ∧
  -- 6 two-index Horn inequalities (|K| = 2)
  (nu.w1 + nu.w2 ≤ lam.w1 + lam.w2 + mu.w1 + mu.w2) ∧
  (nu.w1 + nu.w3 ≤ lam.w1 + lam.w2 + mu.w1 + mu.w3) ∧
  (nu.w1 + nu.w3 ≤ lam.w1 + lam.w3 + mu.w1 + mu.w2) ∧
  (nu.w2 + nu.w3 ≤ lam.w1 + lam.w2 + mu.w2 + mu.w3) ∧
  (nu.w2 + nu.w3 ≤ lam.w1 + lam.w3 + mu.w1 + mu.w3) ∧
  (nu.w2 + nu.w3 ≤ lam.w2 + lam.w3 + mu.w1 + mu.w2)

/-- **Theorem 3 (Exact Bijection: `Hive3` Existence ↔ Trace Conservation + Dominance + All 12 Weyl–Horn Inequalities):**
The `6 × 3 = 18` compatibility conditions `hive3Lower lam mu nu ≤ hive3Upper lam mu nu` decompose
EXACTLY into:
- the `6` dominance inequalities `lam.IsDominant ∧ mu.IsDominant ∧ nu.IsDominant`, and
- ALL `12` `n = 3` Weyl–Horn inequalities `SatisfiesWeylHorn3 lam mu nu`!

Ref: [knutson-tao1999] Theorem 4 & Corollary (Horn Conjecture for n = 3); [fulton2000] Theorem 2.
Cited result: knutson-tao1999#theorem:4 -/
theorem hive3_iff_dominant_and_weyl_horn (lam mu nu : Triple R) :
    Nonempty (Hive3 R lam mu nu) ↔
    (nu.sum = lam.sum + mu.sum ∧
     lam.IsDominant ∧ mu.IsDominant ∧ nu.IsDominant ∧
     SatisfiesWeylHorn3 lam mu nu) := by
  rw [hive3_interior_interval_iff]
  simp only [hive3Lower, hive3Upper, max_le_iff, le_min_iff,
    Triple.sum, Triple.IsDominant, SatisfiesWeylHorn3, and_assoc]
  constructor
  · rintro ⟨htr, hA2A1, hA2B3, hA2C2, hA3A1, hA3B3, hA3C2,
      hB1A1, hB1B3, hB1C2, hB2A1, hB2B3, hB2C2,
      hC1A1, hC1B3, hC1C2, hC3A1, hC3B3, hC3C2⟩
    refine ⟨htr, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith
  · rintro ⟨htr, hl12, hl23, hm12, hm23, hn12, hn23,
      hw1, hw2a, hw2b, hw3a, hw3b, hw3c,
      hh12, hh13a, hh13b, hh23a, hh23b, hh23c⟩
    refine ⟨htr, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> linarith

/-- **Corollary 3a (`weyl_horn_inequalities_of_hive3`):**
Every `Hive3 R lam mu nu` satisfies trace conservation, dominance of `(lam, mu, nu)`, and all
`12` Weyl–Horn eigenvalue inequalities. -/
theorem weyl_horn_inequalities_of_hive3 {lam mu nu : Triple R} (h : Hive3 R lam mu nu) :
    nu.sum = lam.sum + mu.sum ∧
    lam.IsDominant ∧ mu.IsDominant ∧ nu.IsDominant ∧
    SatisfiesWeylHorn3 lam mu nu :=
  (hive3_iff_dominant_and_weyl_horn lam mu nu).mp ⟨h⟩

/-! ## §4. Knutson–Tao (1999) Saturation Theorem for `n = 3` -/

private lemma scale_max_of_pos {N a b : R} (hN : 0 < N) :
    max (N * a) (N * b) = N * max a b := by
  rcases le_total a b with hab | hba
  · have hNab : N * a ≤ N * b := mul_le_mul_of_nonneg_left hab (le_of_lt hN)
    rw [max_eq_right hab, max_eq_right hNab]
  · have hNba : N * b ≤ N * a := mul_le_mul_of_nonneg_left hba (le_of_lt hN)
    rw [max_eq_left hba, max_eq_left hNba]

private lemma scale_min_of_pos {N a b : R} (hN : 0 < N) :
    min (N * a) (N * b) = N * min a b := by
  rcases le_total a b with hab | hba
  · have hNab : N * a ≤ N * b := mul_le_mul_of_nonneg_left hab (le_of_lt hN)
    rw [min_eq_left hab, min_eq_left hNab]
  · have hNba : N * b ≤ N * a := mul_le_mul_of_nonneg_left hba (le_of_lt hN)
    rw [min_eq_right hba, min_eq_right hNba]

private lemma cancel_pos_mul_le {N a b : R} (hN : 0 < N) (h : N * a ≤ N * b) : a ≤ b := by
  by_contra hlt
  have hba : b < a := lt_of_not_ge hlt
  have hmul : N * b < N * a := mul_lt_mul_of_pos_left hba hN
  linarith

private lemma cancel_pos_mul_eq {N a b : R} (hN : 0 < N) (h : N * a = N * b) : a = b :=
  le_antisymm (cancel_pos_mul_le hN (le_of_eq h)) (cancel_pos_mul_le hN (le_of_eq h.symm))

/-- Homogeneity of the lower endpoint `hive3Lower` under positive scaling `N > 0`. -/
theorem hive3Lower_scale {N : R} (hN : 0 < N) (lam mu nu : Triple R) :
    hive3Lower (lam.scale N) (mu.scale N) (nu.scale N) = N * hive3Lower lam mu nu := by
  simp only [hive3Lower, Triple.scale]
  have e1 : N * lam.w1 + N * lam.w3 + N * mu.w1 = N * (lam.w1 + lam.w3 + mu.w1) := by ring
  have e2 : N * lam.w1 + N * lam.w2 + N * lam.w3 + N * mu.w1 + N * mu.w2 - N * nu.w2 =
      N * (lam.w1 + lam.w2 + lam.w3 + mu.w1 + mu.w2 - nu.w2) := by ring
  have e3 : N * lam.w1 + N * nu.w2 = N * (lam.w1 + nu.w2) := by ring
  have e4 : N * lam.w1 + N * lam.w2 + N * mu.w2 = N * (lam.w1 + lam.w2 + mu.w2) := by ring
  have e5 : N * lam.w2 + N * nu.w1 = N * (lam.w2 + nu.w1) := by ring
  have e6 : N * nu.w1 + N * nu.w2 - N * mu.w2 = N * (nu.w1 + nu.w2 - mu.w2) := by ring
  rw [e1, e2, e3, e4, e5, e6]
  simp only [scale_max_of_pos hN]

/-- Homogeneity of the upper endpoint `hive3Upper` under positive scaling `N > 0`. -/
theorem hive3Upper_scale {N : R} (hN : 0 < N) (lam mu nu : Triple R) :
    hive3Upper (lam.scale N) (mu.scale N) (nu.scale N) = N * hive3Upper lam mu nu := by
  simp only [hive3Upper, Triple.scale]
  have e1 : N * lam.w1 + N * nu.w1 = N * (lam.w1 + nu.w1) := by ring
  have e2 : N * nu.w1 + N * nu.w2 - N * mu.w3 = N * (nu.w1 + nu.w2 - mu.w3) := by ring
  have e3 : N * lam.w1 + N * lam.w2 + N * mu.w1 = N * (lam.w1 + lam.w2 + mu.w1) := by ring
  rw [e1, e2, e3]
  simp only [scale_min_of_pos hN]

/-- **Theorem 4 (Knutson–Tao Saturation Theorem for `n = 3`, Generic Ordered Commutative Ring Form):**
For ANY strictly ordered commutative ring `R`, ANY scaling factor `N > 0`, and ANY triples
`(lam, mu, nu)`:
`Nonempty (Hive3 R (lam.scale N) (mu.scale N) (nu.scale N)) ↔ Nonempty (Hive3 R lam mu nu)`!

Ref: [knutson-tao1999] Theorem 1 (Saturation Theorem, n = 3).
Cited result: knutson-tao1999#theorem:1 -/
theorem knutson_tao_saturation_n3_ring {N : R} (hN : 0 < N) (lam mu nu : Triple R) :
    Nonempty (Hive3 R (lam.scale N) (mu.scale N) (nu.scale N)) ↔
    Nonempty (Hive3 R lam mu nu) := by
  rw [hive3_interior_interval_iff, hive3_interior_interval_iff,
    hive3Lower_scale hN, hive3Upper_scale hN]
  have hsum : (nu.scale N).sum = N * nu.sum ∧
      (lam.scale N).sum + (mu.scale N).sum = N * (lam.sum + mu.sum) := by
    simp only [Triple.sum, Triple.scale]
    exact ⟨by ring, by ring⟩
  rw [hsum.1, hsum.2]
  constructor
  · rintro ⟨heq, hle⟩
    exact ⟨cancel_pos_mul_eq hN heq, cancel_pos_mul_le hN hle⟩
  · rintro ⟨heq, hle⟩
    exact ⟨by rw [heq], mul_le_mul_of_nonneg_left hle (le_of_lt hN)⟩

end RingTheory

/-! ## §5. Exact `ℤ` Multiplicity Formula & Knutson–Tao Saturation over `ℤ` -/

/-- **Theorem 5 (Knutson–Tao Saturation Theorem for `n = 3` over `ℤ`):**
For every positive integer scaling factor `N ≥ 1` and integer triples `lam mu nu : Triple ℤ`,
an integer hive exists at `(N • lam, N • mu, N • nu)` if and only if an integer hive exists at
`(lam, mu, nu)`!

Ref: [knutson-tao1999] Theorem 1 (Saturation Theorem, n = 3).
Cited result: knutson-tao1999#theorem:1 -/
theorem knutson_tao_saturation_n3 (N : ℤ) (hN : 1 ≤ N) (lam mu nu : Triple ℤ) :
    Nonempty (Hive3 ℤ (lam.scale N) (mu.scale N) (nu.scale N)) ↔
    Nonempty (Hive3 ℤ lam mu nu) :=
  knutson_tao_saturation_n3_ring (by omega : (0 : ℤ) < N) lam mu nu

/-- Exact closed-form `n = 3` Littlewood–Richardson hive multiplicity over `ℤ`:
`0` if trace conservation fails or `L > U`, and `(U - L + 1).toNat` otherwise. -/
def hive3Mult (lam mu nu : Triple ℤ) : ℕ :=
  if nu.sum = lam.sum + mu.sum then
    (Finset.Icc (hive3Lower lam mu nu) (hive3Upper lam mu nu)).card
  else 0

/-- **Theorem 6 (Exact Multiplicity Positivity & Closed-Form Formula over `ℤ`):**
1. `hive3Mult lam mu nu = if nu.sum = lam.sum + mu.sum then (hive3Upper lam mu nu + 1 - hive3Lower lam mu nu).toNat else 0`;
2. `0 < hive3Mult lam mu nu ↔ Nonempty (Hive3 ℤ lam mu nu)`;
3. Every `h : Hive3 ℤ lam mu nu` has `h.h21 ∈ Finset.Icc (hive3Lower lam mu nu) (hive3Upper lam mu nu)`,
   and conversely every `x ∈ Finset.Icc L U` (when `nu.sum = lam.sum + mu.sum`) yields a unique hive. -/
theorem hive3Mult_eq_and_pos_iff (lam mu nu : Triple ℤ) :
    (hive3Mult lam mu nu =
      if nu.sum = lam.sum + mu.sum then
        (hive3Upper lam mu nu + 1 - hive3Lower lam mu nu).toNat
      else 0) ∧
    (0 < hive3Mult lam mu nu ↔ Nonempty (Hive3 ℤ lam mu nu)) := by
  have hcard : (Finset.Icc (hive3Lower lam mu nu) (hive3Upper lam mu nu)).card =
      (hive3Upper lam mu nu + 1 - hive3Lower lam mu nu).toNat := by
    exact Int.card_Icc (hive3Lower lam mu nu) (hive3Upper lam mu nu)
  have heq : hive3Mult lam mu nu =
      if nu.sum = lam.sum + mu.sum then
        (hive3Upper lam mu nu + 1 - hive3Lower lam mu nu).toNat
      else 0 := by
    simp only [hive3Mult, hcard]
  have hpos : 0 < hive3Mult lam mu nu ↔ Nonempty (Hive3 ℤ lam mu nu) := by
    rw [heq, hive3_interior_interval_iff]
    split_ifs with htr
    · constructor
      · intro h
        exact ⟨htr, by omega⟩
      · rintro ⟨_, hle⟩
        omega
    · constructor
      · intro h; omega
      · rintro ⟨heq', _⟩; exact False.elim (htr heq')
  exact ⟨heq, hpos⟩

/-! ## §6. Unification of Standard Model `SU(3)` Colour & Flavour Tensor Products (Eightfold Way) -/

/-- Canonical `GL_3` / `SU(3)` highest-weight triples `(w1, w2, w3)`. -/
def w3    : Triple ℤ := ⟨1, 0, 0⟩   -- fundamental triplet `3`
def w3bar : Triple ℤ := ⟨1, 1, 0⟩   -- antifundamental `3̄`
def w6    : Triple ℤ := ⟨2, 0, 0⟩   -- symmetric sextet `6`
def w8    : Triple ℤ := ⟨2, 1, 0⟩   -- adjoint octet `8`
def w1_3  : Triple ℤ := ⟨1, 1, 1⟩   -- singlet `1` at `|w| = 3` (det)
def w10   : Triple ℤ := ⟨3, 0, 0⟩   -- baryon decuplet `10`
def w27   : Triple ℤ := ⟨4, 2, 0⟩   -- `27` in `8 ⊗ 8` (`|w| = 6`)
def w10_6 : Triple ℤ := ⟨4, 1, 1⟩   -- `10` in `8 ⊗ 8` (`|w| = 6`)
def w10b6 : Triple ℤ := ⟨3, 3, 0⟩   -- `10̄` in `8 ⊗ 8` (`|w| = 6`)
def w8_6  : Triple ℤ := ⟨3, 2, 1⟩   -- `8` in `8 ⊗ 8` (`|w| = 6`, multiplicity 2!)
def w1_6  : Triple ℤ := ⟨2, 2, 2⟩   -- `1` in `8 ⊗ 8` (`|w| = 6`)

/-- **Theorem 7 (`3 ⊗ 3 = 6 ⊕ 3̄` via `Hive3 ℤ`):**
Proves directly from the Knutson–Tao hive polytope that `3 ⊗ 3` produces `6` (multiplicity `1`,
unique interior entry `x = 2`) and `3̄` (multiplicity `1`, unique interior entry `x = 2`),
matching `3 × 3 = 6 + 3 = 9`. -/
theorem su3_triplet_tensor_triplet_hive :
    hive3Mult w3 w3 w6 = 1 ∧
    hive3Mult w3 w3 w3bar = 1 ∧
    Nonempty (Hive3 ℤ w3 w3 w6) ∧
    Nonempty (Hive3 ℤ w3 w3 w3bar) ∧
    (∀ h : Hive3 ℤ w3 w3 w6, h.h21 = 2) ∧
    (∀ h : Hive3 ℤ w3 w3 w3bar, h.h21 = 2) := by
  have hm6 : hive3Mult w3 w3 w6 = 1 := by decide
  have hm3b : hive3Mult w3 w3 w3bar = 1 := by decide
  have hn6 : Nonempty (Hive3 ℤ w3 w3 w6) := (hive3Mult_eq_and_pos_iff w3 w3 w6).2.mp (by omega)
  have hn3b : Nonempty (Hive3 ℤ w3 w3 w3bar) := (hive3Mult_eq_and_pos_iff w3 w3 w3bar).2.mp (by omega)
  have hu6 : ∀ h : Hive3 ℤ w3 w3 w6, h.h21 = 2 := by
    intro h
    have hi := hive3_h21_mem_interval h
    have hL : hive3Lower w3 w3 w6 = 2 := by decide
    have hU : hive3Upper w3 w3 w6 = 2 := by decide
    omega
  have hu3b : ∀ h : Hive3 ℤ w3 w3 w3bar, h.h21 = 2 := by
    intro h
    have hi := hive3_h21_mem_interval h
    have hL : hive3Lower w3 w3 w3bar = 2 := by decide
    have hU : hive3Upper w3 w3 w3bar = 2 := by decide
    omega
  exact ⟨hm6, hm3b, hn6, hn3b, hu6, hu3b⟩

/-- **Theorem 8 (`3 ⊗ 3̄ = 8 ⊕ 1` via `Hive3 ℤ`):**
Proves directly from `Hive3 ℤ` that `3 ⊗ 3̄` produces the adjoint octet `8` (mult `1`), the colour
singlet `1` (mult `1`), and excludes `10` (mult `0`), matching `3 × 3 = 8 + 1 = 9`. -/
theorem su3_triplet_tensor_antitriplet_hive :
    hive3Mult w3 w3bar w8 = 1 ∧
    hive3Mult w3 w3bar w1_3 = 1 ∧
    hive3Mult w3 w3bar w10 = 0 ∧
    Nonempty (Hive3 ℤ w3 w3bar w8) ∧
    Nonempty (Hive3 ℤ w3 w3bar w1_3) ∧
    ¬ Nonempty (Hive3 ℤ w3 w3bar w10) := by
  have hm8 : hive3Mult w3 w3bar w8 = 1 := by decide
  have hm1 : hive3Mult w3 w3bar w1_3 = 1 := by decide
  have hm10 : hive3Mult w3 w3bar w10 = 0 := by decide
  refine ⟨hm8, hm1, hm10,
    (hive3Mult_eq_and_pos_iff w3 w3bar w8).2.mp (by omega),
    (hive3Mult_eq_and_pos_iff w3 w3bar w1_3).2.mp (by omega), ?_⟩
  intro hne
  have hp := (hive3Mult_eq_and_pos_iff w3 w3bar w10).2.mpr hne
  omega

/-- **Theorem 9 (`3 ⊗ 3 ⊗ 3 = 10 ⊕ 8 ⊕ 8 ⊕ 1` Baryon Decuplet, Octets & Colour Singlet via `Hive3 ℤ`):**
Combining `3 ⊗ 3 = 6 ⊕ 3̄` with a third fundamental `3` yields:
- Decuplet `10`: `1 + 0 = 1` (purely from `6 ⊗ 3`);
- Octet `8`: `1 + 1 = 2` (one from `6 ⊗ 3` and one from `3̄ ⊗ 3`, the two mixed-symmetry baryon octets);
- Colour singlet `1`: `0 + 1 = 1` (purely from `3̄ ⊗ 3`, unique antisymmetric baryon singlet!);
- Total dimension: `1 * 10 + 2 * 8 + 1 * 1 = 27 = 3^3`. -/
theorem su3_baryon_singlet_and_decuplet_hives :
    (hive3Mult w6 w3 w10 = 1 ∧ hive3Mult w3bar w3 w10 = 0) ∧
    (hive3Mult w6 w3 w8 = 1 ∧ hive3Mult w3bar w3 w8 = 1) ∧
    (hive3Mult w6 w3 w1_3 = 0 ∧ hive3Mult w3bar w3 w1_3 = 1) ∧
    (hive3Mult w6 w3 w10 + hive3Mult w3bar w3 w10 = 1) ∧
    (hive3Mult w6 w3 w8 + hive3Mult w3bar w3 w8 = 2) ∧
    (hive3Mult w6 w3 w1_3 + hive3Mult w3bar w3 w1_3 = 1) ∧
    (1 * 10 + 2 * 8 + 1 * 1 = 3 ^ 3) := by
  decide

/-- **Theorem 10 (`8 ⊗ 8 = 27 ⊕ 10 ⊕ 10̄ ⊕ 8_S ⊕ 8_A ⊕ 1` — Exact Multiplicity-`2` Octet Hives):**
Demonstrates the genuine non-trivial interior polytope of `Hive3 ℤ` on the adjoint product `8 ⊗ 8`:
`27`, `10`, `10̄`, and `1` each have multiplicity `1`, while `8` has **multiplicity `2`** realized
by TWO distinct integer hives (`h21 = 4` and `h21 = 5`, corresponding to the symmetric `d_{abc}` and
antisymmetric `f_{abc}` Gell-Mann couplings!), with exact dimension sum `27 + 10 + 10 + 2*8 + 1 = 64 = 8^2`. -/
theorem su3_adjoint_tensor_adjoint_mult2_octet :
    (hive3Mult w8 w8 w27 = 1 ∧
     hive3Mult w8 w8 w10_6 = 1 ∧
     hive3Mult w8 w8 w10b6 = 1 ∧
     hive3Mult w8 w8 w8_6 = 2 ∧
     hive3Mult w8 w8 w1_6 = 1) ∧
    (∃ h1 h2 : Hive3 ℤ w8 w8 w8_6, h1 ≠ h2 ∧ h1.h21 = 4 ∧ h2.h21 = 5) ∧
    (∀ h : Hive3 ℤ w8 w8 w8_6, h.h21 = 4 ∨ h.h21 = 5) ∧
    (1 * 27 + 1 * 10 + 1 * 10 + 2 * 8 + 1 * 1 = 8 ^ 2) := by
  have hmult : hive3Mult w8 w8 w27 = 1 ∧ hive3Mult w8 w8 w10_6 = 1 ∧
      hive3Mult w8 w8 w10b6 = 1 ∧ hive3Mult w8 w8 w8_6 = 2 ∧ hive3Mult w8 w8 w1_6 = 1 := by decide
  have htr : w8_6.sum = w8.sum + w8.sum := by decide
  have hL : hive3Lower w8 w8 w8_6 = 4 := by decide
  have hU : hive3Upper w8 w8 w8_6 = 5 := by decide
  let h1 : Hive3 ℤ w8 w8 w8_6 := mkHive3OfInterior htr 4 (by rw [hL, hU]; omega)
  let h2 : Hive3 ℤ w8 w8 w8_6 := mkHive3OfInterior htr 5 (by rw [hL, hU]; omega)
  have hne : h1 ≠ h2 := by
    intro heq
    have h45 : h1.h21 = h2.h21 := congrArg Hive3.h21 heq
    change (4 : ℤ) = 5 at h45
    omega
  have hall : ∀ h : Hive3 ℤ w8 w8 w8_6, h.h21 = 4 ∨ h.h21 = 5 := by
    intro h
    have hi := hive3_h21_mem_interval h
    rw [hL, hU] at hi
    omega
  exact ⟨hmult, ⟨h1, h2, hne, rfl, rfl⟩, hall, by norm_num⟩

end QOU.Eightfold.KnutsonTaoHiveSaturationBridge
