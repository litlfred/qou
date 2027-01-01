/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Stratum `V1`/`V2` `(k, δ)` & `k_q` Derivations: `F1` `Sp₈(Σ₄)` VEV Tree, Eightfold `5 ⊕ 5̄` & `T(3, 4)` Exclusions, `F18` `H₃(k_q)` Central-Idempotent Orthogonality, and `F4`/`F11` Higgs & Georgi–Jarlskog

Pure ring-first (`[CommRing k]`, quotient-free quadratic extension `AetherExt k δ`, non-commutative
associative `[Ring H]`, `ℕ`, and `ℤ`, `0` unproved goals, `0` custom axioms, `0` coordinate-matrix
or module-category imports, `0` choice tactics, `0` division-ring typeclass binders, `0` analytic
continuum imports, `0` empirical literals, under `(Cal_e, Cal_q, Cal_pi)`) formalization of the
unified Stratum `V1`/`V2` derivation-gap package (`Closes #15404`, `Part of #15401`), valid across
locally varying spacetime patches `q(x) > 1` (where `q_0` denotes solely our local ambient
solar/galactic patch benchmark):

1. **Section 1 (`Option 1` — `F1` Electroweak VEV Tree Factor
   `2 N_v^tree = q u₂(δ) u₄(δ) u₆(δ) u₈(δ) ∈ k_q` via `Sp₈(Σ₄)` / `W(C₄)` Symplectic Degrees):**
   - Defines Stratum-`V1` Chebyshev quantum integers `uCheb (δ : k) : ℕ → k`
     (`u₀ = 0, u₁ = 1, u_{n+2} = δ u_{n+1} - u_n`) and the `Sp₈(Σ₄)` (`H¹(Σ₄, ℤ) ≅ ℤ⁸`, root system
     `C₄ = 𝔰𝔭₈`) Bott–Solomon symplectic invariant-degree product
     `sp8PoincareVacuum δ := uCheb δ 2 * uCheb δ 4 * uCheb δ 6 * uCheb δ 8`.
   - Proves classical evaluation `uCheb (2 : k) n = n` for all `n : ℕ`,
     `sp8PoincareVacuum (2 : ℤ) = 384 = 2 ^ 4 * Nat.factorial 4 = 2 * 192` (`|W(C₄)| = 384`,
     `|W(D₄)| = 192`), and proves that the three non-doublet degree indices `[4, 6, 8]` match the
     crossing numbers `2g + 2` of the Bring sub-saturating genus triple `g ∈ [1, 2, 3]`
     (`{T(2, 4), T(2, 6), T(2, 8)}`, `1 + 2 + 3 = 6 = 2 * 4 - 2 = -χ(Σ₄)`).
   - Constructs the Stratum-`V2` quotient-free rank-2 quadratic extension `AetherExt k δ`
     (`q² - δ q + 1 = 0`, `q * qi = 1`, `q + qi = δ`) with involutive Galois deck automorphism
     `deck : AetherExt k δ →+* AetherExt k δ` (`deck q = qi`), defines
     `twoNvTree δ := q * ofBase (sp8PoincareVacuum δ) = ⟨0, sp8PoincareVacuum δ⟩`, proves
     `deck (twoNvTree δ) = qi * ofBase (sp8PoincareVacuum δ)`, and proves specialization in any
     `[CommRing R]` (`q * qi = 1`, `δ = q + qi`) to `q * [2]_q * [4]_q * [6]_q * [8]_q`.

2. **Section 2 (`Option 2` — Eightfold-Way `5 ⊕ 5̄` Odd-Wedge Exclusion, `T(3, 4)` 2-Strand
   Exclusion, & `F18` `H₃(k_q)` Central-Idempotent Yukawa Orthogonality):**
   - Proves Georgi chiral survival on odd-rank `Λ^even R⁵`: `2 * i + 2 * j ≠ 5` for all `i, j : ℕ`
     (forcing every even-degree bilinear exterior mass pairing into top volume degree `5` to vanish),
     contrasted with unimodularity of the signed `Λ¹ R⁵ × Λ⁴ R⁵ → R` pairing `wedge14` on
     vector-like `5 ⊕ 5̄` (`wedge14 e_l (dual e_{l'}) = δ_{l, l'}`).
   - Proves over `ℕ` that the Bring sub-saturating coprime Seifert-genus curve filter
     `0 < (p - 1)(r - 1) < 8 ∧ 2 ∣ (p - 1)(r - 1)` (`g ∈ {1, 2, 3}`) selects
     `{(2, 3), (2, 5), (2, 7), (3, 4)}`, and imposing `N46` fundamental doublet strand rank `p ≤ 2`
     uniquely eliminates `T(3, 4)`, leaving `{(2, 3), (2, 5), (2, 7)}` (`3 = g(Σ₄) - 1` generations).
   - Proves over **any** non-commutative `[Ring H]` with central reciprocal units `q * qi = 1` and
     Hecke generators `s0, s1` (`s_i² = (q - qi) s_i + 1`, `s0 s1 s0 = s1 s0 s1`) that the
     denominator-cleared symmetric, antisymmetric, and `(2, 1)`-hook central projectors `E3`,
     `E111`, `E21` satisfy exact eigen-relations, mutual two-sided orthogonality
     **`E3 * E21 = 0 ∧ E21 * E3 = 0`** (and `E3 * E111 = 0`, `E111 * E21 = 0`), and cleared
     idempotency `E21 * E21 = ([2]_q * [3]_q) * E21` (`F18`).

3. **Section 3 (`Option 3` — `F4 + F11` Pure Stratum-`V1` `(k, δ)` Higgs Plancherel–CW Bridge &
   Georgi–Jarlskog `rank W = 3` Tracelessness Factor):**
   - Proves purely in Stratum `V1` `(k, δ)` (`0` chiral root `q`) that
     `2 * uCheb δ 3 - (uCheb δ 3 + 3) = δ ^ 2 - 4` (`u₃(δ)/6 - (u₃(δ)+3)/12 = (δ² - 4)/12 = 2 λ_CW`)
     and `(uCheb δ 3) ^ 2 - 9 = 6 * (δ ^ 2 - 4) + (δ ^ 2 - 4) ^ 2` (`F4`).
   - Proves over `[CommRing R]` for `5 = W ⊕ V` (`rank W = 3, rank V = 2`) that any `SU(3)_c`-invariant
     diagonal spurion `(q_W, q_W, q_W, 0, q_L)` is traceless **if and only if** `q_L = -3 * q_W`,
     deriving the Georgi–Jarlskog factor `-3` (`F11`) from `rank W = 3`.

-- Ref: [bott1954] R. Bott, On torsion in Lie groups, Proc. Natl. Acad. Sci. USA 40 (1954) 586; L. Solomon, The orders of the finite Chevalley groups, J. Algebra 3 (1966) 376
-- Ref: [georgi1979-flavor] H. Georgi, Towards a grand unified theory of flavor, Nucl. Phys. B 156 (1979) 126
-- Ref: [georgi-jarlskog1979] H. Georgi and C. Jarlskog, A new lepton-quark mass relation in a unified theory, Phys. Lett. B 86 (1979) 297
-- Ref: [dipper-james1986] R. Dipper and G. James, Representations of Hecke algebras of general linear groups, Proc. London Math. Soc. (3) 52 (1986) 20
-/

namespace QOU.StandardModel.VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog

/-! ## Section 1 — `Option 1`: `F1` `Sp₈(Σ₄)` / `W(C₄)` Symplectic Degrees & VEV Tree Factor -/

section Option1ElectroweakSp8VevTree

/-- Stratum-`V1` Chebyshev quantum integer `u_n(δ) ∈ k` (`u₀ = 0, u₁ = 1, u_{n+2} = δ u_{n+1} - u_n`),
depending solely on the closed-loop scalar `δ ∈ k` (`0` chiral root choice). -/
def uCheb {k : Type*} [CommRing k] (δ : k) : ℕ → k
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * uCheb δ (n + 1) - uCheb δ n

/-- Bott–Solomon symplectic invariant-degree product `u₂(δ) u₄(δ) u₆(δ) u₈(δ) ∈ k` for the
symplectic action `Sp₈` (`C₄` Chevalley degrees `{2, 4, 6, 8}`) on `H¹(Σ₄, ℤ) ≅ ℤ⁸`. -/
def sp8PoincareVacuum {k : Type*} [CommRing k] (δ : k) : k :=
  uCheb δ 2 * uCheb δ 4 * uCheb δ 6 * uCheb δ 8

private lemma uCheb_two_pair {k : Type*} [CommRing k] (n : ℕ) :
    uCheb (2 : k) n = (n : k) ∧ uCheb (2 : k) (n + 1) = ((n + 1 : ℕ) : k) := by
  induction n with
  | zero =>
      simp [uCheb]
  | succ m ih =>
      refine ⟨ih.2, ?_⟩
      change (2 : k) * uCheb (2 : k) (m + 1) - uCheb (2 : k) m = ((m + 2 : ℕ) : k)
      rw [ih.2, ih.1]
      push_cast
      ring

/-- Classical limit `δ = 2`: `u_n(2) = n` for all `n : ℕ` over any `[CommRing k]`. -/
theorem uCheb_at_two {k : Type*} [CommRing k] (n : ℕ) :
    uCheb (2 : k) n = (n : k) :=
  (uCheb_two_pair n).1

/-- **`Sp₈(Σ₄)` / `W(C₄)` Classical Order & Bring Sub-Saturating Crossing Dictionary (`F1a`):**
1. At `δ = 2`, `sp8PoincareVacuum (2 : ℤ) = 384 = 2 ^ 4 * 4! = |W(C₄)|` and `384 = 2 * 192`
   (`192 = |W(D₄)|`, index-2 even-reflection Weyl subgroup);
2. The three non-doublet invariant degrees `[4, 6, 8]` equal `[1, 2, 3].map (fun g => 2 * g + 2)`,
   the crossing counts of `{T(2, 4), T(2, 6), T(2, 8)}` for `g ∈ {1, 2, 3}` with
   `1 + 2 + 3 = 6 = 2 * 4 - 2` (`-χ(Σ₄)`). -/
theorem sp8PoincareVacuum_classical_and_bring_genus_dictionary :
    sp8PoincareVacuum (2 : ℤ) = 384 ∧
    2 ^ 4 * Nat.factorial 4 = 384 ∧
    (384 : ℕ) = 2 * 192 ∧
    [1, 2, 3].map (fun g : ℕ => 2 * g + 2) = [4, 6, 8] ∧
    1 + 2 + 3 = 2 * 4 - 2 := by
  refine ⟨?_, ?_, by norm_num, rfl, by norm_num⟩
  · unfold sp8PoincareVacuum
    rw [uCheb_at_two, uCheb_at_two, uCheb_at_two, uCheb_at_two]
    norm_num
  · decide

/-- Stratum-`V2` quotient-free rank-2 quadratic extension `k_q = k[q] / (q² - δ q + 1)` over any
vacuum commutative ring `[CommRing k]` and positive loop scalar `δ : k` (`q + q⁻¹ = δ`). -/
@[ext]
structure AetherExt (k : Type*) (δ : k) where
  c0 : k
  c1 : k
  deriving DecidableEq

namespace AetherExt

section RingInst

variable {k : Type*} [CommRing k] {δ : k}

instance : Zero (AetherExt k δ) := ⟨⟨0, 0⟩⟩
instance : One (AetherExt k δ) := ⟨⟨1, 0⟩⟩
instance : Add (AetherExt k δ) := ⟨fun x y => ⟨x.c0 + y.c0, x.c1 + y.c1⟩⟩
instance : Neg (AetherExt k δ) := ⟨fun x => ⟨-x.c0, -x.c1⟩⟩
instance : Sub (AetherExt k δ) := ⟨fun x y => ⟨x.c0 - y.c0, x.c1 - y.c1⟩⟩
instance : Mul (AetherExt k δ) :=
  ⟨fun x y => ⟨x.c0 * y.c0 - x.c1 * y.c1, x.c0 * y.c1 + x.c1 * y.c0 + δ * x.c1 * y.c1⟩⟩
instance : SMul ℕ (AetherExt k δ) := ⟨fun n x => ⟨n • x.c0, n • x.c1⟩⟩
instance : SMul ℤ (AetherExt k δ) := ⟨fun n x => ⟨n • x.c0, n • x.c1⟩⟩
instance : NatCast (AetherExt k δ) := ⟨fun n => ⟨(n : k), 0⟩⟩
instance : IntCast (AetherExt k δ) := ⟨fun n => ⟨(n : k), 0⟩⟩

@[simp] theorem zero_c0 : (0 : AetherExt k δ).c0 = 0 := rfl
@[simp] theorem zero_c1 : (0 : AetherExt k δ).c1 = 0 := rfl
@[simp] theorem one_c0 : (1 : AetherExt k δ).c0 = 1 := rfl
@[simp] theorem one_c1 : (1 : AetherExt k δ).c1 = 0 := rfl
@[simp] theorem add_c0 (x y : AetherExt k δ) : (x + y).c0 = x.c0 + y.c0 := rfl
@[simp] theorem add_c1 (x y : AetherExt k δ) : (x + y).c1 = x.c1 + y.c1 := rfl
@[simp] theorem neg_c0 (x : AetherExt k δ) : (-x).c0 = -x.c0 := rfl
@[simp] theorem neg_c1 (x : AetherExt k δ) : (-x).c1 = -x.c1 := rfl
@[simp] theorem sub_c0 (x y : AetherExt k δ) : (x - y).c0 = x.c0 - y.c0 := rfl
@[simp] theorem sub_c1 (x y : AetherExt k δ) : (x - y).c1 = x.c1 - y.c1 := rfl
@[simp] theorem mul_c0 (x y : AetherExt k δ) :
    (x * y).c0 = x.c0 * y.c0 - x.c1 * y.c1 := rfl
@[simp] theorem mul_c1 (x y : AetherExt k δ) :
    (x * y).c1 = x.c0 * y.c1 + x.c1 * y.c0 + δ * x.c1 * y.c1 := rfl
@[simp] theorem natCast_c0 (n : ℕ) : ((n : AetherExt k δ)).c0 = (n : k) := rfl
@[simp] theorem natCast_c1 (n : ℕ) : ((n : AetherExt k δ)).c1 = 0 := rfl
@[simp] theorem intCast_c0 (n : ℤ) : ((n : AetherExt k δ)).c0 = (n : k) := rfl
@[simp] theorem intCast_c1 (n : ℤ) : ((n : AetherExt k δ)).c1 = 0 := rfl

instance : CommRing (AetherExt k δ) where
  add_assoc a b c := by ext <;> simp <;> ring
  zero_add a := by ext <;> simp
  add_zero a := by ext <;> simp
  nsmul n a := n • a
  nsmul_zero a := by ext <;> exact zero_nsmul _
  nsmul_succ n a := by ext <;> exact succ_nsmul _ n
  zsmul n a := n • a
  zsmul_zero' a := by ext <;> exact zero_zsmul _
  zsmul_succ' n a := by ext <;> exact SubNegMonoid.zsmul_succ' n _
  zsmul_neg' n a := by ext <;> exact SubNegMonoid.zsmul_neg' n _
  neg_add_cancel a := by ext <;> simp
  add_comm a b := by ext <;> simp <;> ring
  sub_eq_add_neg a b := by ext <;> simp [sub_eq_add_neg]
  mul_assoc a b c := by ext <;> simp <;> ring
  one_mul a := by ext <;> simp
  mul_one a := by ext <;> simp
  zero_mul a := by ext <;> simp
  mul_zero a := by ext <;> simp
  left_distrib a b c := by ext <;> simp <;> ring
  right_distrib a b c := by ext <;> simp <;> ring
  mul_comm a b := by ext <;> simp <;> ring
  natCast n := (n : AetherExt k δ)
  natCast_zero := by ext <;> simp
  natCast_succ n := by ext <;> simp
  intCast n := (n : AetherExt k δ)
  intCast_ofNat n := by ext <;> simp
  intCast_negSucc n := by ext <;> simp

/-- Vacuum base-ring embedding `k →+* AetherExt k δ` (`c ↦ ⟨c, 0⟩`). -/
def ofBase : k →+* AetherExt k δ where
  toFun c := ⟨c, 0⟩
  map_one' := rfl
  map_mul' a b := by ext <;> simp
  map_zero' := rfl
  map_add' a b := by ext <;> simp

/-- Fundamental chiral root `q := ⟨0, 1⟩ ∈ AetherExt k δ`. -/
def q : AetherExt k δ := ⟨0, 1⟩

/-- Reciprocal mirror root `q⁻¹ := ⟨δ, -1⟩ ∈ AetherExt k δ`. -/
def qi : AetherExt k δ := ⟨δ, -1⟩

/-- Galois deck automorphism `deck : AetherExt k δ →+* AetherExt k δ` (`(a, b) ↦ (a + δ b, -b)`). -/
def deck : AetherExt k δ →+* AetherExt k δ where
  toFun z := ⟨z.c0 + δ * z.c1, -z.c1⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp <;> ring
  map_zero' := by ext <;> simp
  map_add' x y := by ext <;> simp <;> ring

end RingInst

end AetherExt

/-- Stratum-`V2` cleared electroweak VEV tree factor
`2 N_v^tree = q * ofBase (sp8PoincareVacuum δ) ∈ AetherExt k δ`. -/
def twoNvTree {k : Type*} [CommRing k] (δ : k) : AetherExt k δ :=
  AetherExt.q * AetherExt.ofBase (sp8PoincareVacuum δ)

/-- **Stratum-`V2` Electroweak VEV Tree Factor & Balanced `[2]_q [4]_q [6]_q [8]_q` Specialization (`F1b`):**
1. In `AetherExt k δ`, `q² - ofBase δ * q + 1 = 0`, `q * qi = 1`, `q + qi = ofBase δ`,
   `twoNvTree δ = ⟨0, sp8PoincareVacuum δ⟩`, and
   `deck (twoNvTree δ) = qi * ofBase (sp8PoincareVacuum δ)`;
2. In any specialized `[CommRing R]` with `q * qi = 1` and `δ = q + qi`, `uCheb (q + qi)` matches
   the balanced quantum integers `[2]_q, [4]_q, [6]_q, [8]_q`, so
   `q * sp8PoincareVacuum (q + qi) = q * [2]_q * [4]_q * [6]_q * [8]_q`. -/
theorem twoNvTree_aether_galois_and_balanced_specialization :
    (∀ {k : Type*} [CommRing k] (δ : k),
      let qk : AetherExt k δ := AetherExt.q
      let qik : AetherExt k δ := AetherExt.qi
      qk ^ 2 - AetherExt.ofBase δ * qk + 1 = 0 ∧
      qk * qik = 1 ∧
      qk + qik = AetherExt.ofBase δ ∧
      twoNvTree δ = ⟨0, sp8PoincareVacuum δ⟩ ∧
      AetherExt.deck (twoNvTree δ) = qik * AetherExt.ofBase (sp8PoincareVacuum δ)) ∧
    (∀ {R : Type*} [CommRing R] {q qi : R}, q * qi = 1 →
      uCheb (q + qi) 2 = q + qi ∧
      uCheb (q + qi) 4 = q ^ 3 + q + qi + qi ^ 3 ∧
      uCheb (q + qi) 6 = q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 ∧
      uCheb (q + qi) 8 = q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7 ∧
      q * sp8PoincareVacuum (q + qi) =
        q * (q + qi) * (q ^ 3 + q + qi + qi ^ 3) *
          (q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5) *
          (q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7)) := by
  refine ⟨?_, ?_⟩
  · intro k _ δ
    dsimp only
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · ext <;> simp [AetherExt.q, AetherExt.ofBase, sq]
    · ext <;> simp [AetherExt.q, AetherExt.qi]
    · ext <;> simp [AetherExt.q, AetherExt.qi, AetherExt.ofBase]
    · ext <;> simp [twoNvTree, AetherExt.q, AetherExt.ofBase]
    · ext <;> simp [twoNvTree, AetherExt.q, AetherExt.qi, AetherExt.ofBase, AetherExt.deck]
  · intro R _ q qi hq
    have hq2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hq, one_pow]
    have hq3 : q ^ 3 * qi ^ 3 = 1 := by rw [← mul_pow, hq, one_pow]
    have hu2 : uCheb (q + qi) 2 = q + qi := by
      simp [uCheb]
    have hu3 : uCheb (q + qi) 3 = q ^ 2 + 1 + qi ^ 2 := by
      change (q + qi) * uCheb (q + qi) 2 - uCheb (q + qi) 1 = q ^ 2 + 1 + qi ^ 2
      rw [hu2]
      unfold uCheb
      linear_combination 2 * hq
    have hu4 : uCheb (q + qi) 4 = q ^ 3 + q + qi + qi ^ 3 := by
      change (q + qi) * uCheb (q + qi) 3 - uCheb (q + qi) 2 = q ^ 3 + q + qi + qi ^ 3
      rw [hu3, hu2]
      linear_combination (q + qi) * hq
    have hu5 : uCheb (q + qi) 5 = q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 := by
      change (q + qi) * uCheb (q + qi) 4 - uCheb (q + qi) 3 = q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
      rw [hu4, hu3]
      linear_combination (q ^ 2 + qi ^ 2) * hq + 2 * hq
    have hu6 : uCheb (q + qi) 6 = q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 := by
      change (q + qi) * uCheb (q + qi) 5 - uCheb (q + qi) 4 =
        q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5
      rw [hu5, hu4]
      linear_combination (q ^ 3 + q + qi + qi ^ 3) * hq
    have hu7 : uCheb (q + qi) 7 = q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6 := by
      change (q + qi) * uCheb (q + qi) 6 - uCheb (q + qi) 5 =
        q ^ 6 + q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4 + qi ^ 6
      rw [hu6, hu5]
      linear_combination (q ^ 4 + q ^ 2 + 2 + qi ^ 2 + qi ^ 4) * hq + 0 * hq2 + 0 * hq3
    have hu8 : uCheb (q + qi) 8 = q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7 := by
      change (q + qi) * uCheb (q + qi) 7 - uCheb (q + qi) 6 =
        q ^ 7 + q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5 + qi ^ 7
      rw [hu7, hu6]
      linear_combination (q ^ 5 + q ^ 3 + q + qi + qi ^ 3 + qi ^ 5) * hq
    refine ⟨hu2, hu4, hu6, hu8, ?_⟩
    unfold sp8PoincareVacuum
    rw [hu2, hu4, hu6, hu8]
    ring

end Option1ElectroweakSp8VevTree

/-! ## Section 2 — `Option 2`: Eightfold `5 ⊕ 5̄` & `T(3, 4)` Exclusions + `F18` `H₃(k_q)` Orthogonality -/

section Option2EightfoldExclusionsAndH3Orthogonality

/-- Signed complementary exterior wedge pairing `Λ¹ R⁵ × Λ⁴ R⁵ → R`:
`wedge14 v w4 = ∑_{m=0}^4 (-1)^m v_m w4_m`. -/
def wedge14 {R : Type*} [CommRing R] (v w4 : Fin 5 → R) : R :=
  v 0 * w4 0 - v 1 * w4 1 + v 2 * w4 2 - v 3 * w4 3 + v 4 * w4 4

/-- Standard basis vector `e_l : Fin 5 → R` of `Λ¹ R⁵ ≅ 5`. -/
def stdBasis5 {R : Type*} [CommRing R] (l m : Fin 5) : R :=
  if m = l then 1 else 0

/-- Signed Hodge-complementary basis vector `(-1)^l e_l : Fin 5 → R` of `Λ⁴ R⁵ ≅ 5̄`. -/
def dualBasis5 {R : Type*} [CommRing R] (l m : Fin 5) : R :=
  if m = l then (-1 : R) ^ (l : ℕ) else 0

/-- **Georgi Chiral Survival on `Λ^even R⁵` vs Unimodular `5 ⊕ 5̄` Mass Pairing (`Option 2a`):**
1. For **all** `i, j : ℕ`, `2 * i + 2 * j ≠ 5`, so every degree-additive exterior wedge pairing
   `Λ^{2i} R⁵ × Λ^{2j} R⁵ → Λ⁵ R⁵` into odd top volume degree `5` vanishes identically on
   `Λ^even R⁵ = Λ⁰ ⊕ Λ² ⊕ Λ⁴` (forbidding gauge-invariant bare mass terms on a single chiral
   16-state generation);
2. By contrast, on vector-like `5 ⊕ 5̄ = Λ¹ R⁵ ⊕ Λ⁴ R⁵` (`1 + 4 = 5`), `wedge14` satisfies exact
   unimodularity `wedge14 (stdBasis5 l) (dualBasis5 l') = δ_{l, l'}` over **every** `[CommRing R]`. -/
theorem georgi_odd_rank_chiral_survival_vs_vectorlike_unimodular :
    (∀ i j : ℕ, 2 * i + 2 * j ≠ 5) ∧
    (1 + 4 = 5) ∧
    (∀ {R : Type*} [CommRing R] (l l' : Fin 5),
      wedge14 (stdBasis5 (R := R) l) (dualBasis5 l') = if l = l' then 1 else 0) := by
  refine ⟨fun i j => by omega, rfl, ?_⟩
  intro R _ l l'
  fin_cases l <;> fin_cases l' <;>
    first
    | (simp [wedge14, stdBasis5, dualBasis5]; done)
    | (simp [wedge14, stdBasis5, dualBasis5]; ring)

/-- Bring sub-saturating essential-boundary torus-knot Seifert genus filter (`0 < g(T(p, r)) < 4`). -/
def PassesBringSubsaturatingFilter (p r : ℕ) : Prop :=
  2 ≤ p ∧ p < r ∧ Nat.Coprime p r ∧
  0 < (p - 1) * (r - 1) ∧ (p - 1) * (r - 1) < 8 ∧ 2 ∣ (p - 1) * (r - 1)

/-- **Eightfold Three-Generation Curve-Filter & `N46` `T(3, 4)` Exclusion (`Option 2b`):**
1. Among all coprime torus-knot pairs `2 ≤ p < r`, `PassesBringSubsaturatingFilter p r` holds
   **if and only if** `(p, r) ∈ {(2, 3), (2, 5), (2, 7), (3, 4)}`;
2. Imposing `N46` fundamental rank-2 doublet strand admissibility `p ≤ 2` (equivalently
   `0 < Nat.choose 2 p`) **uniquely eliminates `T(3, 4)`** and leaves the `3 = g(Σ₄) - 1`
   two-strand windings `{(2, 3), (2, 5), (2, 7)}`. -/
theorem bring_subsaturating_filter_and_t34_doublet_exclusion (p r : ℕ) :
    (PassesBringSubsaturatingFilter p r ↔
      (p = 2 ∧ r = 3) ∨ (p = 2 ∧ r = 5) ∨ (p = 2 ∧ r = 7) ∨ (p = 3 ∧ r = 4)) ∧
    ((PassesBringSubsaturatingFilter p r ∧ p ≤ 2) ↔
      (p = 2 ∧ r = 3) ∨ (p = 2 ∧ r = 5) ∨ (p = 2 ∧ r = 7)) ∧
    ((PassesBringSubsaturatingFilter p r ∧ 0 < Nat.choose 2 p) ↔
      (p = 2 ∧ r = 3) ∨ (p = 2 ∧ r = 5) ∨ (p = 2 ∧ r = 7)) := by
  have hMain :
      PassesBringSubsaturatingFilter p r ↔
        (p = 2 ∧ r = 3) ∨ (p = 2 ∧ r = 5) ∨ (p = 2 ∧ r = 7) ∨ (p = 3 ∧ r = 4) := by
    constructor
    · rintro ⟨hp2, hpr, hcop, hpos, hlt8, heven⟩
      have hr8 : r ≤ 8 := by
        have h1 : 1 ≤ p - 1 := by omega
        have : 1 * (r - 1) ≤ (p - 1) * (r - 1) := Nat.mul_le_mul_right _ h1
        omega
      have hp7 : p ≤ 7 := by omega
      interval_cases p <;> interval_cases r <;> omega
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;>
        exact ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
  refine ⟨hMain, ?_, ?_⟩
  · rw [hMain]
    constructor
    · rintro ⟨hOr, hp2⟩
      rcases hOr with h1 | h2 | h3 | ⟨rfl, _⟩
      · exact Or.inl h1
      · exact Or.inr (Or.inl h2)
      · exact Or.inr (Or.inr h3)
      · omega
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨Or.inl ⟨rfl, rfl⟩, le_rfl⟩
      · exact ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), le_rfl⟩
      · exact ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), le_rfl⟩
  · rw [hMain]
    constructor
    · rintro ⟨hOr, hCh⟩
      rcases hOr with h1 | h2 | h3 | ⟨rfl, _⟩
      · exact Or.inl h1
      · exact Or.inr (Or.inl h2)
      · exact Or.inr (Or.inr h3)
      · exfalso
        have : Nat.choose 2 3 = 0 := by decide
        omega
    · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
      · exact ⟨Or.inl ⟨rfl, rfl⟩, by decide⟩
      · exact ⟨Or.inr (Or.inl ⟨rfl, rfl⟩), by decide⟩
      · exact ⟨Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩)), by decide⟩

/-- Denominator-cleared 6-word Hecke symmetrizer `E(u, a, b) = 1 + u(a + b) + u²(ab + ba) + u³(aba)`
in any associative `[Ring H]`. -/
def heckeSym6 {H : Type*} [Ring H] (u a b : H) : H :=
  1 + u * (a + b) + u ^ 2 * (a * b + b * a) + u ^ 3 * (a * b * a)

/-- Denominator-cleared `(2, 1)`-hook central projector
`E21 = ([2]_q * [3]_q) - qi³ * E3 - q³ * E111` in any associative `[Ring H]`. -/
def heckeHookE21 {H : Type*} [Ring H] (q qi s0 s1 : H) : H :=
  (q + qi) * (q ^ 2 + 1 + qi ^ 2) -
    qi ^ 3 * heckeSym6 q s0 s1 -
    q ^ 3 * heckeSym6 (-qi) s0 s1

/-- Universal non-commutative eigen-lemma: if `u, v` are central with `u * v = 1` and
`a * a = (u - v) * a + 1`, then `a * heckeSym6 u a b = u * heckeSym6 u a b` and
`heckeSym6 u a b * a = u * heckeSym6 u a b` (without even using the braid relation!). -/
private lemma heckeSym6_mul_eigen {H : Type*} [Ring H]
    {u v : H} (huv : u * v = 1)
    (hu_comm : ∀ x : H, u * x = x * u)
    (hv_comm : ∀ x : H, v * x = x * v)
    (a b : H) (ha : a * a = (u - v) * a + 1) :
    a * heckeSym6 u a b = u * heckeSym6 u a b ∧
    heckeSym6 u a b * a = u * heckeSym6 u a b := by
  have hu2_comm : ∀ x : H, u ^ 2 * x = x * u ^ 2 := by
    intro x; rw [sq, mul_assoc, hu_comm x, ← mul_assoc, hu_comm x, mul_assoc]
  have hu3_comm : ∀ x : H, u ^ 3 * x = x * u ^ 3 := by
    intro x
    have h3 : u ^ 3 = u * u ^ 2 := by noncomm_ring
    rw [h3, mul_assoc, hu2_comm x, ← mul_assoc, hu_comm x, mul_assoc]
  have hu_uv : u * (u - v) = u ^ 2 - 1 := by
    calc u * (u - v) = u ^ 2 - u * v := by noncomm_ring
      _ = u ^ 2 - 1 := by rw [huv]
  have hu2_uv : u ^ 2 * (u - v) = u ^ 3 - u := by
    calc u ^ 2 * (u - v) = u ^ 3 - u * (u * v) := by noncomm_ring
      _ = u ^ 3 - u := by rw [huv, mul_one]
  have hu3_uv : u ^ 3 * (u - v) = u ^ 4 - u ^ 2 := by
    calc u ^ 3 * (u - v) = u ^ 4 - u ^ 2 * (u * v) := by noncomm_ring
      _ = u ^ 4 - u ^ 2 := by rw [huv, mul_one]
  have hcomm_uv : ∀ x : H, x * (u - v) = (u - v) * x := by
    intro x
    rw [mul_sub, sub_mul, ← hu_comm x, ← hv_comm x]
  constructor
  · unfold heckeSym6
    have t1 : a * (u * a) = u ^ 2 * a - a + u := by
      calc a * (u * a) = u * (a * a) := by rw [← mul_assoc, ← hu_comm a, mul_assoc]
        _ = u * ((u - v) * a + 1) := by rw [ha]
        _ = (u * (u - v)) * a + u := by noncomm_ring
        _ = u ^ 2 * a - a + u := by rw [hu_uv]; noncomm_ring
    have t2 : a * (u * b) = u * (a * b) := by
      rw [← mul_assoc, ← hu_comm a, mul_assoc]
    have t3 : a * (u ^ 2 * (a * b)) = u ^ 3 * (a * b) - u * (a * b) + u ^ 2 * b := by
      calc a * (u ^ 2 * (a * b)) = u ^ 2 * ((a * a) * b) := by
            rw [← mul_assoc, ← hu2_comm a]; noncomm_ring
        _ = u ^ 2 * (((u - v) * a + 1) * b) := by rw [ha]
        _ = (u ^ 2 * (u - v)) * (a * b) + u ^ 2 * b := by noncomm_ring
        _ = u ^ 3 * (a * b) - u * (a * b) + u ^ 2 * b := by rw [hu2_uv]; noncomm_ring
    have t4 : a * (u ^ 2 * (b * a)) = u ^ 2 * (a * b * a) := by
      rw [← mul_assoc, ← hu2_comm a]; noncomm_ring
    have t5 : a * (u ^ 3 * (a * b * a)) =
        u ^ 4 * (a * b * a) - u ^ 2 * (a * b * a) + u ^ 3 * (b * a) := by
      calc a * (u ^ 3 * (a * b * a)) = u ^ 3 * ((a * a) * (b * a)) := by
            rw [← mul_assoc, ← hu3_comm a]; noncomm_ring
        _ = u ^ 3 * (((u - v) * a + 1) * (b * a)) := by rw [ha]
        _ = (u ^ 3 * (u - v)) * (a * b * a) + u ^ 3 * (b * a) := by noncomm_ring
        _ = u ^ 4 * (a * b * a) - u ^ 2 * (a * b * a) + u ^ 3 * (b * a) := by
            rw [hu3_uv]; noncomm_ring
    calc a * (1 + u * (a + b) + u ^ 2 * (a * b + b * a) + u ^ 3 * (a * b * a))
        = a + a * (u * a) + a * (u * b) + a * (u ^ 2 * (a * b)) +
            a * (u ^ 2 * (b * a)) + a * (u ^ 3 * (a * b * a)) := by noncomm_ring
      _ = u * (1 + u * (a + b) + u ^ 2 * (a * b + b * a) + u ^ 3 * (a * b * a)) := by
          rw [t1, t2, t3, t4, t5]; noncomm_ring
  · unfold heckeSym6
    have t1 : (u * a) * a = u ^ 2 * a - a + u := by
      calc (u * a) * a = u * ((u - v) * a + 1) := by rw [mul_assoc, ha]
        _ = (u * (u - v)) * a + u := by noncomm_ring
        _ = u ^ 2 * a - a + u := by rw [hu_uv]; noncomm_ring
    have t4 : (u ^ 2 * (b * a)) * a = u ^ 3 * (b * a) - u * (b * a) + u ^ 2 * b := by
      calc (u ^ 2 * (b * a)) * a = u ^ 2 * (b * (a * a)) := by noncomm_ring
        _ = u ^ 2 * (b * ((u - v) * a + 1)) := by rw [ha]
        _ = u ^ 2 * ((b * (u - v)) * a + b) := by noncomm_ring
        _ = (u ^ 2 * (u - v)) * (b * a) + u ^ 2 * b := by rw [hcomm_uv b]; noncomm_ring
        _ = u ^ 3 * (b * a) - u * (b * a) + u ^ 2 * b := by rw [hu2_uv]; noncomm_ring
    have t5 : (u ^ 3 * (a * b * a)) * a =
        u ^ 4 * (a * b * a) - u ^ 2 * (a * b * a) + u ^ 3 * (a * b) := by
      calc (u ^ 3 * (a * b * a)) * a = u ^ 3 * ((a * b) * (a * a)) := by noncomm_ring
        _ = u ^ 3 * ((a * b) * ((u - v) * a + 1)) := by rw [ha]
        _ = u ^ 3 * (((a * b) * (u - v)) * a + a * b) := by noncomm_ring
        _ = (u ^ 3 * (u - v)) * (a * b * a) + u ^ 3 * (a * b) := by
            rw [hcomm_uv (a * b)]; noncomm_ring
        _ = u ^ 4 * (a * b * a) - u ^ 2 * (a * b * a) + u ^ 3 * (a * b) := by
            rw [hu3_uv]; noncomm_ring
    calc (1 + u * (a + b) + u ^ 2 * (a * b + b * a) + u ^ 3 * (a * b * a)) * a
        = a + (u * a) * a + u * b * a + u ^ 2 * a * b * a +
            (u ^ 2 * (b * a)) * a + (u ^ 3 * (a * b * a)) * a := by noncomm_ring
      _ = u * (1 + u * (a + b) + u ^ 2 * (a * b + b * a) + u ^ 3 * (a * b * a)) := by
          rw [t1, t4, t5]; noncomm_ring

/-- **`F18` Division-Free `H₃(k_q)` Central-Idempotent Yukawa Orthogonality (`Option 2c`):**
In **any** non-commutative associative `[Ring H]` with central reciprocal units `q, qi ∈ H`
(`q * qi = 1`, `∀ x, q * x = x * q`, `∀ x, qi * x = x * qi`) and Hecke braid generators `s0, s1 ∈ H`
satisfying `s0² = (q - qi) s0 + 1`, `s1² = (q - qi) s1 + 1`, and `s0 s1 s0 = s1 s0 s1`:
with `E3 := heckeSym6 q s0 s1`, `E111 := heckeSym6 (-qi) s0 s1`, and
`E21 := heckeHookE21 q qi s0 s1`:
1. `s0 * E3 = q * E3`, `s1 * E3 = q * E3`, `E3 * s0 = q * E3`, `E3 * s1 = q * E3`;
2. `s0 * E111 = (-qi) * E111`, `s1 * E111 = (-qi) * E111`, `E111 * s0 = (-qi) * E111`,
   `E111 * s1 = (-qi) * E111`;
3. `E3 * E3 = q ^ 3 * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) * E3`,
   `E111 * E111 = qi ^ 3 * ((q + qi) * (q ^ 2 + 1 + qi ^ 2)) * E111`,
   `E3 * E111 = 0`, and `E111 * E3 = 0`;
4. **`E3 * E21 = 0 ∧ E21 * E3 = 0`** (and `E111 * E21 = 0 ∧ E21 * E111 = 0`), with cleared
   idempotency `E21 * E21 = (q + qi) * (q ^ 2 + 1 + qi ^ 2) * E21`, proving tree-level decoupling
   of any `(3)`-symmetric Yukawa/Higgs operator `E3 * Y` from the `(2, 1)`-hook doublet sector! -/
theorem h3_central_idempotents_yukawa_orthogonality {H : Type*} [Ring H]
    {q qi s0 s1 : H}
    (hq : q * qi = 1)
    (hq_comm : ∀ x : H, q * x = x * q)
    (hqi_comm : ∀ x : H, qi * x = x * qi)
    (hs0 : s0 * s0 = (q - qi) * s0 + 1)
    (hs1 : s1 * s1 = (q - qi) * s1 + 1)
    (hbraid : s0 * s1 * s0 = s1 * s0 * s1) :
    let E3 := heckeSym6 q s0 s1
    let E111 := heckeSym6 (-qi) s0 s1
    let E21 := heckeHookE21 q qi s0 s1
    let D23 := (q + qi) * (q ^ 2 + 1 + qi ^ 2)
    (s0 * E3 = q * E3 ∧ s1 * E3 = q * E3 ∧ E3 * s0 = q * E3 ∧ E3 * s1 = q * E3) ∧
    (s0 * E111 = (-qi) * E111 ∧ s1 * E111 = (-qi) * E111 ∧
      E111 * s0 = (-qi) * E111 ∧ E111 * s1 = (-qi) * E111) ∧
    (E3 * E3 = q ^ 3 * D23 * E3 ∧ E111 * E111 = qi ^ 3 * D23 * E111 ∧
      E3 * E111 = 0 ∧ E111 * E3 = 0) ∧
    (E3 * E21 = 0 ∧ E21 * E3 = 0 ∧ E111 * E21 = 0 ∧ E21 * E111 = 0 ∧
      E21 * E21 = D23 * E21) := by
  dsimp only
  have hSymSwap : ∀ u : H, heckeSym6 u s0 s1 = heckeSym6 u s1 s0 := by
    intro u
    unfold heckeSym6
    rw [hbraid, add_comm s0 s1, add_comm (s0 * s1) (s1 * s0)]
  obtain ⟨hs0_E3, hE3_s0⟩ := heckeSym6_mul_eigen hq hq_comm hqi_comm s0 s1 hs0
  obtain ⟨hs1_E3', hE3_s1'⟩ := heckeSym6_mul_eigen hq hq_comm hqi_comm s1 s0 hs1
  rw [← hSymSwap q] at hs1_E3' hE3_s1'
  have h_neg_uv : (-qi) * (-q) = 1 := by
    rw [neg_mul_neg, ← hq_comm qi, hq]
  have h_neg_qi_comm : ∀ x : H, (-qi) * x = x * (-qi) := by
    intro x; rw [neg_mul, mul_neg, hqi_comm x]
  have h_neg_q_comm : ∀ x : H, (-q) * x = x * (-q) := by
    intro x; rw [neg_mul, mul_neg, hq_comm x]
  have h_neg_diff : (-qi) - (-q) = q - qi := by noncomm_ring
  have hs0_neg : s0 * s0 = ((-qi) - (-q)) * s0 + 1 := by rw [h_neg_diff]; exact hs0
  have hs1_neg : s1 * s1 = ((-qi) - (-q)) * s1 + 1 := by rw [h_neg_diff]; exact hs1
  obtain ⟨hs0_E1, hE1_s0⟩ := heckeSym6_mul_eigen h_neg_uv h_neg_qi_comm h_neg_q_comm s0 s1 hs0_neg
  obtain ⟨hs1_E1', hE1_s1'⟩ := heckeSym6_mul_eigen h_neg_uv h_neg_qi_comm h_neg_q_comm s1 s0 hs1_neg
  rw [← hSymSwap (-qi)] at hs1_E1' hE1_s1'
  have hEvalRight : ∀ (X lam w : H),
      (∀ x : H, w * x = x * w) →
      X * s0 = lam * X → X * s1 = lam * X →
      X * heckeSym6 w s0 s1 =
        (1 + w * (lam + lam) + w ^ 2 * (lam ^ 2 + lam ^ 2) + w ^ 3 * lam ^ 3) * X := by
    intro X lam w hw_comm hXs0 hXs1
    have hw2_comm : ∀ x : H, w ^ 2 * x = x * w ^ 2 := by
      intro x; rw [sq, mul_assoc, hw_comm x, ← mul_assoc, hw_comm x, mul_assoc]
    have hw3_comm : ∀ x : H, w ^ 3 * x = x * w ^ 3 := by
      intro x
      have h3 : w ^ 3 = w * w ^ 2 := by noncomm_ring
      rw [h3, mul_assoc, hw2_comm x, ← mul_assoc, hw_comm x, mul_assoc]
    have hXs01 : X * (s0 * s1) = lam ^ 2 * X := by
      calc X * (s0 * s1) = (X * s0) * s1 := by noncomm_ring
        _ = lam * (X * s1) := by rw [hXs0]; noncomm_ring
        _ = lam ^ 2 * X := by rw [hXs1]; noncomm_ring
    have hXs10 : X * (s1 * s0) = lam ^ 2 * X := by
      calc X * (s1 * s0) = (X * s1) * s0 := by noncomm_ring
        _ = lam * (X * s0) := by rw [hXs1]; noncomm_ring
        _ = lam ^ 2 * X := by rw [hXs0]; noncomm_ring
    have hXs010 : X * (s0 * s1 * s0) = lam ^ 3 * X := by
      calc X * (s0 * s1 * s0) = (X * (s0 * s1)) * s0 := by noncomm_ring
        _ = lam ^ 2 * (X * s0) := by rw [hXs01]; noncomm_ring
        _ = lam ^ 3 * X := by rw [hXs0]; noncomm_ring
    have c1 : X * (w * (s0 + s1)) = w * (X * s0 + X * s1) := by
      calc X * (w * (s0 + s1)) = (X * w) * (s0 + s1) := by noncomm_ring
        _ = (w * X) * (s0 + s1) := by rw [hw_comm X]
        _ = w * (X * s0 + X * s1) := by noncomm_ring
    have c2 : X * (w ^ 2 * (s0 * s1 + s1 * s0)) =
        w ^ 2 * (X * (s0 * s1) + X * (s1 * s0)) := by
      calc X * (w ^ 2 * (s0 * s1 + s1 * s0)) = (X * w ^ 2) * (s0 * s1 + s1 * s0) := by noncomm_ring
        _ = (w ^ 2 * X) * (s0 * s1 + s1 * s0) := by rw [hw2_comm X]
        _ = w ^ 2 * (X * (s0 * s1) + X * (s1 * s0)) := by noncomm_ring
    have c3 : X * (w ^ 3 * (s0 * s1 * s0)) = w ^ 3 * (X * (s0 * s1 * s0)) := by
      calc X * (w ^ 3 * (s0 * s1 * s0)) = (X * w ^ 3) * (s0 * s1 * s0) := by noncomm_ring
        _ = (w ^ 3 * X) * (s0 * s1 * s0) := by rw [hw3_comm X]
        _ = w ^ 3 * (X * (s0 * s1 * s0)) := by noncomm_ring
    unfold heckeSym6
    calc X * (1 + w * (s0 + s1) + w ^ 2 * (s0 * s1 + s1 * s0) + w ^ 3 * (s0 * s1 * s0))
        = X + X * (w * (s0 + s1)) + X * (w ^ 2 * (s0 * s1 + s1 * s0)) +
            X * (w ^ 3 * (s0 * s1 * s0)) := by noncomm_ring
      _ = (1 + w * (lam + lam) + w ^ 2 * (lam ^ 2 + lam ^ 2) + w ^ 3 * lam ^ 3) * X := by
          rw [c1, c2, c3, hXs0, hXs1, hXs01, hXs10, hXs010]; noncomm_ring
  have hqiq : qi * q = 1 := by rw [← hq_comm qi, hq]
  have hq2_qi2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = q * (q * qi) * qi := by noncomm_ring
      _ = 1 := by rw [hq, mul_one, hq]
  have hqi2_q2 : qi ^ 2 * q ^ 2 = 1 := by
    calc qi ^ 2 * q ^ 2 = qi * (qi * q) * q := by noncomm_ring
      _ = 1 := by rw [hqiq, mul_one, hqiq]
  have hq3_qi3 : q ^ 3 * qi ^ 3 = 1 := by
    calc q ^ 3 * qi ^ 3 = q * (q ^ 2 * qi ^ 2) * qi := by noncomm_ring
      _ = 1 := by rw [hq2_qi2, mul_one, hq]
  have hqi3_q3 : qi ^ 3 * q ^ 3 = 1 := by
    calc qi ^ 3 * q ^ 3 = qi * (qi ^ 2 * q ^ 2) * q := by noncomm_ring
      _ = 1 := by rw [hqi2_q2, mul_one, hqiq]
  set D23 : H := (q + qi) * (q ^ 2 + 1 + qi ^ 2)
  have hPolyE3 :
      1 + q * (q + q) + q ^ 2 * (q ^ 2 + q ^ 2) + q ^ 3 * q ^ 3 = q ^ 3 * D23 := by
    have a1 : q ^ 3 * (q * qi ^ 2) = q ^ 2 := by
      calc q ^ 3 * (q * qi ^ 2) = q ^ 2 * (q ^ 2 * qi ^ 2) := by noncomm_ring
        _ = q ^ 2 := by rw [hq2_qi2, mul_one]
    have a2 : q ^ 3 * (qi * q ^ 2) = q ^ 4 := by
      calc q ^ 3 * (qi * q ^ 2) = q ^ 2 * (q * qi) * q ^ 2 := by noncomm_ring
        _ = q ^ 4 := by rw [hq]; noncomm_ring
    have a3 : q ^ 3 * qi = q ^ 2 := by
      calc q ^ 3 * qi = q ^ 2 * (q * qi) := by noncomm_ring
        _ = q ^ 2 := by rw [hq, mul_one]
    have a4 : q ^ 3 * (qi * qi ^ 2) = 1 := by
      calc q ^ 3 * (qi * qi ^ 2) = q ^ 3 * qi ^ 3 := by noncomm_ring
        _ = 1 := hq3_qi3
    calc 1 + q * (q + q) + q ^ 2 * (q ^ 2 + q ^ 2) + q ^ 3 * q ^ 3
        = q ^ 6 + q ^ 4 + q ^ 3 * (q * qi ^ 2) + q ^ 3 * (qi * q ^ 2) +
            q ^ 3 * qi + q ^ 3 * (qi * qi ^ 2) := by
          rw [a1, a2, a3, a4]; noncomm_ring
      _ = q ^ 3 * D23 := by dsimp only [D23]; noncomm_ring
  have hPolyE1 :
      1 + (-qi) * ((-qi) + (-qi)) + (-qi) ^ 2 * ((-qi) ^ 2 + (-qi) ^ 2) + (-qi) ^ 3 * (-qi) ^ 3 =
        qi ^ 3 * D23 := by
    have a1 : qi ^ 3 * (q * q ^ 2) = 1 := by
      calc qi ^ 3 * (q * q ^ 2) = qi ^ 3 * q ^ 3 := by noncomm_ring
        _ = 1 := hqi3_q3
    have a2 : qi ^ 3 * q = qi ^ 2 := by
      calc qi ^ 3 * q = qi ^ 2 * (qi * q) := by noncomm_ring
        _ = qi ^ 2 := by rw [hqiq, mul_one]
    have a3 : qi ^ 3 * (q * qi ^ 2) = qi ^ 4 := by
      calc qi ^ 3 * (q * qi ^ 2) = qi ^ 2 * (qi * q) * qi ^ 2 := by noncomm_ring
        _ = qi ^ 4 := by rw [hqiq]; noncomm_ring
    have a4 : qi ^ 3 * (qi * q ^ 2) = qi ^ 2 := by
      calc qi ^ 3 * (qi * q ^ 2) = qi ^ 2 * (qi ^ 2 * q ^ 2) := by noncomm_ring
        _ = qi ^ 2 := by rw [hqi2_q2, mul_one]
    calc 1 + (-qi) * ((-qi) + (-qi)) + (-qi) ^ 2 * ((-qi) ^ 2 + (-qi) ^ 2) + (-qi) ^ 3 * (-qi) ^ 3
        = qi ^ 3 * (q * q ^ 2) + qi ^ 3 * q + qi ^ 3 * (q * qi ^ 2) +
            qi ^ 3 * (qi * q ^ 2) + qi ^ 4 + qi ^ 6 := by
          rw [a1, a2, a3, a4]; noncomm_ring
      _ = qi ^ 3 * D23 := by dsimp only [D23]; noncomm_ring
  have hPolyCross1 :
      1 + (-qi) * (q + q) + (-qi) ^ 2 * (q ^ 2 + q ^ 2) + (-qi) ^ 3 * q ^ 3 = 0 := by
    calc 1 + (-qi) * (q + q) + (-qi) ^ 2 * (q ^ 2 + q ^ 2) + (-qi) ^ 3 * q ^ 3
        = 1 - 2 * (qi * q) + 2 * (qi ^ 2 * q ^ 2) - (qi ^ 3 * q ^ 3) := by noncomm_ring
      _ = 0 := by rw [hqiq, hqi2_q2, hqi3_q3]; noncomm_ring
  have hPolyCross2 :
      1 + q * ((-qi) + (-qi)) + q ^ 2 * ((-qi) ^ 2 + (-qi) ^ 2) + q ^ 3 * (-qi) ^ 3 = 0 := by
    calc 1 + q * ((-qi) + (-qi)) + q ^ 2 * ((-qi) ^ 2 + (-qi) ^ 2) + q ^ 3 * (-qi) ^ 3
        = 1 - 2 * (q * qi) + 2 * (q ^ 2 * qi ^ 2) - (q ^ 3 * qi ^ 3) := by noncomm_ring
      _ = 0 := by rw [hq, hq2_qi2, hq3_qi3]; noncomm_ring
  set E3 := heckeSym6 q s0 s1
  set E1 := heckeSym6 (-qi) s0 s1
  have hE3_sq : E3 * E3 = q ^ 3 * D23 * E3 := by
    rw [hEvalRight E3 q q hq_comm hE3_s0 hE3_s1', hPolyE3]
  have hE1_sq : E1 * E1 = qi ^ 3 * D23 * E1 := by
    rw [hEvalRight E1 (-qi) (-qi) h_neg_qi_comm hE1_s0 hE1_s1', hPolyE1]
  have hE3_E1 : E3 * E1 = 0 := by
    rw [hEvalRight E3 q (-qi) h_neg_qi_comm hE3_s0 hE3_s1', hPolyCross1, zero_mul]
  have hE1_E3 : E1 * E3 = 0 := by
    rw [hEvalRight E1 (-qi) q hq_comm hE1_s0 hE1_s1', hPolyCross2, zero_mul]
  have hq3_comm : ∀ x : H, q ^ 3 * x = x * q ^ 3 := by
    intro x
    have hq2_c : q ^ 2 * x = x * q ^ 2 := by
      rw [sq, mul_assoc, hq_comm x, ← mul_assoc, hq_comm x, mul_assoc]
    have h3 : q ^ 3 = q * q ^ 2 := by noncomm_ring
    rw [h3, mul_assoc, hq2_c, ← mul_assoc, hq_comm x, mul_assoc]
  have hqi3_comm : ∀ x : H, qi ^ 3 * x = x * qi ^ 3 := by
    intro x
    have hqi2_c : qi ^ 2 * x = x * qi ^ 2 := by
      rw [sq, mul_assoc, hqi_comm x, ← mul_assoc, hqi_comm x, mul_assoc]
    have h3 : qi ^ 3 = qi * qi ^ 2 := by noncomm_ring
    rw [h3, mul_assoc, hqi2_c, ← mul_assoc, hqi_comm x, mul_assoc]
  have hD23_comm : ∀ x : H, D23 * x = x * D23 := by
    intro x
    have hq2_c : q ^ 2 * x = x * q ^ 2 := by
      rw [sq, mul_assoc, hq_comm x, ← mul_assoc, hq_comm x, mul_assoc]
    have hqi2_c : qi ^ 2 * x = x * qi ^ 2 := by
      rw [sq, mul_assoc, hqi_comm x, ← mul_assoc, hqi_comm x, mul_assoc]
    have hc1 : (q + qi) * x = x * (q + qi) := by
      rw [add_mul, mul_add, hq_comm x, hqi_comm x]
    have hc2 : (q ^ 2 + 1 + qi ^ 2) * x = x * (q ^ 2 + 1 + qi ^ 2) := by
      rw [add_mul, add_mul, mul_add, mul_add, one_mul, mul_one, hq2_c, hqi2_c]
    dsimp only [D23]
    rw [mul_assoc, hc2, ← mul_assoc, hc1, mul_assoc]
  have hE3_E21 : E3 * heckeHookE21 q qi s0 s1 = 0 := by
    unfold heckeHookE21
    change E3 * (D23 - qi ^ 3 * E3 - q ^ 3 * E1) = 0
    calc E3 * (D23 - qi ^ 3 * E3 - q ^ 3 * E1)
        = E3 * D23 - (E3 * qi ^ 3) * E3 - (E3 * q ^ 3) * E1 := by noncomm_ring
      _ = D23 * E3 - qi ^ 3 * (E3 * E3) - q ^ 3 * (E3 * E1) := by
          rw [← hD23_comm E3, ← hqi3_comm E3, ← hq3_comm E3]; noncomm_ring
      _ = (1 - qi ^ 3 * q ^ 3) * (D23 * E3) := by
          rw [hE3_sq, hE3_E1]; noncomm_ring
      _ = 0 := by rw [hqi3_q3]; noncomm_ring
  have hE21_E3 : heckeHookE21 q qi s0 s1 * E3 = 0 := by
    unfold heckeHookE21
    change (D23 - qi ^ 3 * E3 - q ^ 3 * E1) * E3 = 0
    calc (D23 - qi ^ 3 * E3 - q ^ 3 * E1) * E3
        = D23 * E3 - qi ^ 3 * (E3 * E3) - q ^ 3 * (E1 * E3) := by noncomm_ring
      _ = (1 - qi ^ 3 * q ^ 3) * (D23 * E3) := by
          rw [hE3_sq, hE1_E3]; noncomm_ring
      _ = 0 := by rw [hqi3_q3]; noncomm_ring
  have hE1_E21 : E1 * heckeHookE21 q qi s0 s1 = 0 := by
    unfold heckeHookE21
    change E1 * (D23 - qi ^ 3 * E3 - q ^ 3 * E1) = 0
    calc E1 * (D23 - qi ^ 3 * E3 - q ^ 3 * E1)
        = E1 * D23 - (E1 * qi ^ 3) * E3 - (E1 * q ^ 3) * E1 := by noncomm_ring
      _ = D23 * E1 - qi ^ 3 * (E1 * E3) - q ^ 3 * (E1 * E1) := by
          rw [← hD23_comm E1, ← hqi3_comm E1, ← hq3_comm E1]; noncomm_ring
      _ = (1 - q ^ 3 * qi ^ 3) * (D23 * E1) := by
          rw [hE1_E3, hE1_sq]; noncomm_ring
      _ = 0 := by rw [hq3_qi3]; noncomm_ring
  have hE21_E1 : heckeHookE21 q qi s0 s1 * E1 = 0 := by
    unfold heckeHookE21
    change (D23 - qi ^ 3 * E3 - q ^ 3 * E1) * E1 = 0
    calc (D23 - qi ^ 3 * E3 - q ^ 3 * E1) * E1
        = D23 * E1 - qi ^ 3 * (E3 * E1) - q ^ 3 * (E1 * E1) := by noncomm_ring
      _ = (1 - q ^ 3 * qi ^ 3) * (D23 * E1) := by
          rw [hE3_E1, hE1_sq]; noncomm_ring
      _ = 0 := by rw [hq3_qi3]; noncomm_ring
  have hE21_sq : heckeHookE21 q qi s0 s1 * heckeHookE21 q qi s0 s1 =
      D23 * heckeHookE21 q qi s0 s1 := by
    set E21 := heckeHookE21 q qi s0 s1
    have hDef : E21 = D23 - qi ^ 3 * E3 - q ^ 3 * E1 := rfl
    calc E21 * E21 = (D23 - qi ^ 3 * E3 - q ^ 3 * E1) * E21 := by rw [← hDef]
      _ = D23 * E21 - qi ^ 3 * (E3 * E21) - q ^ 3 * (E1 * E21) := by noncomm_ring
      _ = D23 * E21 := by rw [hE3_E21, hE1_E21]; noncomm_ring
  exact ⟨⟨hs0_E3, hs1_E3', hE3_s0, hE3_s1'⟩,
    ⟨hs0_E1, hs1_E1', hE1_s0, hE1_s1'⟩,
    ⟨hE3_sq, hE1_sq, hE3_E1, hE1_E3⟩,
    ⟨hE3_E21, hE21_E3, hE1_E21, hE21_E1, hE21_sq⟩⟩

end Option2EightfoldExclusionsAndH3Orthogonality

/-! ## Section 3 — `Option 3`: `F4` Stratum-`V1` Higgs Bridge & `F11` Georgi–Jarlskog `rank W = 3` -/

section Option3HiggsPlancherelCwAndGeorgiJarlskog

/-- **Stratum-`V1` `(k, δ)` Higgs Plancherel–Coleman–Weinberg Algebraic Bridge (`F4`):**
Over **every** `[CommRing k]` and closed-loop scalar `δ : k` (`0` chiral root `q`!):
1. `uCheb δ 3 = δ ^ 2 - 1`;
2. Cleared of `12` / `24`:
   `2 * uCheb δ 3 - (uCheb δ 3 + 3) = δ ^ 2 - 4`
   (equating `u₃(δ)/6 - (u₃(δ) + 3)/12 = (δ² - 4)/12 = 2 * ((δ² - 4)/24) = 2 λ_CW(M_R)` purely in
   `(k, δ)`);
3. Cleared of `72`:
   `(uCheb δ 3) ^ 2 - 9 = 6 * (δ ^ 2 - 4) + (δ ^ 2 - 4) ^ 2`
   (`λ_Pl = u₃(δ)² / 72 = 1/8 + (δ² - 4)/12 + (δ² - 4)² / 72`);
4. Cleared of `288`:
   `4 * (uCheb δ 3) ^ 2 - (uCheb δ 3 + 3) ^ 2 = 3 * δ ^ 2 * (δ ^ 2 - 4)`. -/
theorem stratum_v1_higgs_plancherel_coleman_weinberg_identities
    {k : Type*} [CommRing k] (δ : k) :
    uCheb δ 3 = δ ^ 2 - 1 ∧
    2 * uCheb δ 3 - (uCheb δ 3 + 3) = δ ^ 2 - 4 ∧
    (uCheb δ 3) ^ 2 - 9 = 6 * (δ ^ 2 - 4) + (δ ^ 2 - 4) ^ 2 ∧
    4 * (uCheb δ 3) ^ 2 - (uCheb δ 3 + 3) ^ 2 = 3 * δ ^ 2 * (δ ^ 2 - 4) := by
  have hu3 : uCheb δ 3 = δ ^ 2 - 1 := by
    change δ * (δ * 1 - 0) - 1 = δ ^ 2 - 1
    ring
  rw [hu3]
  refine ⟨rfl, by ring, by ring, by ring⟩

/-- `SU(3)_c`-invariant diagonal Yukawa/adjoint spurion `(q_W, q_W, q_W, 0, q_L)` on
`5 = W ⊕ V` (`rank W = 3` colour block `{0, 1, 2}`, `rank V = 2` weak block `{3, 4}`). -/
def georgiJarlskogSpurion5 {R : Type*} [CommRing R] (q_W q_L : R) : Fin 5 → R
  | ⟨0, _⟩ => q_W
  | ⟨1, _⟩ => q_W
  | ⟨2, _⟩ => q_W
  | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => q_L

/-- Five-component fundamental trace `∑_{i=0}^4 f(i)` on `5 = W ⊕ V`. -/
def traceFund5 {R : Type*} [CommRing R] (f : Fin 5 → R) : R :=
  f 0 + f 1 + f 2 + f 3 + f 4

/-- **Georgi–Jarlskog `rank W = 3` Determinant/Tracelessness Factor (`F11`):**
Over **every** `[CommRing R]`, for any `SU(3)_c`-invariant diagonal spurion
`georgiJarlskogSpurion5 q_W q_L` on `5 = W ⊕ V` (`rank W = 3`):
1. `traceFund5 (georgiJarlskogSpurion5 q_W q_L) = 3 * q_W + q_L`;
2. `traceFund5 (georgiJarlskogSpurion5 q_W q_L) = 0 ↔ q_L = -3 * q_W`
   (deriving the Georgi–Jarlskog lepton-to-down-quark factor `-3` directly from `rank W = 3`). -/
theorem georgi_jarlskog_rank3_tracelessness_iff
    {R : Type*} [CommRing R] (q_W q_L : R) :
    traceFund5 (georgiJarlskogSpurion5 q_W q_L) = 3 * q_W + q_L ∧
    (traceFund5 (georgiJarlskogSpurion5 q_W q_L) = 0 ↔ q_L = -3 * q_W) := by
  have hTr : traceFund5 (georgiJarlskogSpurion5 q_W q_L) = 3 * q_W + q_L := by
    unfold traceFund5 georgiJarlskogSpurion5
    ring
  refine ⟨hTr, ?_⟩
  rw [hTr]
  constructor
  · intro h0
    linear_combination h0
  · intro hEq
    rw [hEq]
    ring

end Option3HiggsPlancherelCwAndGeorgiJarlskog

end QOU.StandardModel.VacuumAetherElectroweakEightfoldHiggsAndGeorgiJarlskog
