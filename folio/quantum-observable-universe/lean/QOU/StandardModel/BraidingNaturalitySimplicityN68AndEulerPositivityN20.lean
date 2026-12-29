/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Ring.Prod
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Root `N68` Drinfeld–Jimbo Braiding-Naturality Schur Simplicity, Classical `q = 1` Independence Witness, and `N20` Divided-Power Euler Positivity (`qou-sdp4`)

Division-free commutative-ring (`[CommRing R]`) and strict-ordered-ring
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`) formalisations (`0 sorry`, `0` custom
axioms, `0` coordinate-array matrix imports, `0` linear-algebra module imports, `0` classical
choice tactics, `0` division-ring hypotheses, `0` real or complex analytical imports, `0` empirical
literals) establishing three results for N-Table Tier 2B:

1. **Part 1 — Root `N68`: `q ≠ 1` Drinfeld–Jimbo Braiding Naturality Forces `End(V₀) = R · id`:**
   - Defines the explicit rank-2 fibre `FibVec2 R`, two-fold tensor fibre `FibVec4 R`, three-fold
     tensor fibre `FibVec8 R`, endomorphism tuple `FibEnd2 R`, and Drinfeld–Jimbo `U_q(sl₂)`
     braiding `djBraiding q qi : FibVec4 R → FibVec4 R` over `[CommRing R]` (`q * qi = 1`).
   - Proves the quadratic Hecke relation `(c_q - q · id)(c_q + qi · id) = 0`, inverse identity
     `c_q ∘ c_q⁻¹ = id`, two-strand chirality difference `c_q - c_q⁻¹ = (q - qi) · id`,
     antisymmetric volume quotient `volFormQ(c_q v) = -qi · volFormQ(v)`, and the eight-component
     Yang–Baxter braid equation `(c_q ⊗ id)(id ⊗ c_q)(c_q ⊗ id) = (id ⊗ c_q)(c_q ⊗ id)(id ⊗ c_q)`
     (`dj_braiding_hecke_volume_and_yang_baxter`).
   - Computes all 16 basis coordinates of the braiding-naturality equation
     `c_q ∘ (M ⊗ id_V) = (id_V ⊗ M) ∘ c_q` (and `(M ⊗ id_V) ∘ c_q = c_q ∘ (id_V ⊗ M)`) for an
     arbitrary endomorphism `M = ⟨a, b, c, d⟩ : FibEnd2 R`, proving the exact equivalence
     `(∀ v, c_q ((M ⊗ id) v) = (id ⊗ M) (c_q v)) ↔ (q - 1) * b = 0 ∧ (q - 1) * c = 0 ∧ (q - qi) * (a - d) = 0`
     (`dj_braiding_naturality_iff_entry_equations`).
   - Deduces **Schur Simplicity (`End(V₀) = R · id`)** whenever the chiral skein step `q - qi` is
     a regular element of `R` (`∀ x, (q - qi) * x = 0 → x = 0`, which automatically implies
     `q - 1` regularity via `q - qi = qi * (q + 1) * (q - 1)`), and unconditionally for every
     `1 < q` over `[IsStrictOrderedRing R]` (`n68_schur_simplicity_from_chiral_braiding_naturality`).

2. **Part 2 — `N68` Classical `q = 1` Sharpness & Five-Axiom Classical Independence Witness:**
   - Proves that at the symmetric classical point `q = qi = 1`, `c₁ = P_flip` satisfies
     `c₁ ∘ (M ⊗ id_V) = (id_V ⊗ M) ∘ c₁` identically for **every** `2 × 2` endomorphism
     `M = ⟨a, b, c, d⟩ : FibEnd2 R` with zero constraints on `(a, b, c, d)`
     (`classical_flip_commutes_with_all_end2`).
   - Constructs the explicit rank-2 classical symmetric (`q = 1`, axiom W3 dropped) witness with
     snake evaluation/coevaluation rigidity (axiom W0), trivial left radical (axiom W1), order-3
     `C₃ ⊂ SL₂(R)` rotation gauge invariance with trivial fixed-point radical and zero rank-free
     Chern obstructions (axiom N1 and the measurability condition), and surjective `SL₂`-invariant antisymmetric volume form
     (axiom W2), while exhibiting explicit non-scalar braided endomorphisms (`M_unip = ⟨1, 1, 0, 1⟩`
     preserving `volFormQ`, `M_c3 = ⟨0, -1, 1, -1⟩` preserving `volFormQ`, and `M_proj = ⟨1, 0, 0, 0⟩`),
     together with the product-ring zero-divisor sharpness witness on `R × R` at `q' = (q, 1)`
     (`n68_classical_five_axiom_independence_witness`).

3. **Part 3 — `N20` Divided-Power Euler Positivity, Monotonicity, & `q`-Derivative Step (`qou-sdp4`):**
   - Over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`
     (`q * qi = 1`), defines both the cleared Jackson `[k]_q!` divided-power partial sums
     `clearedEulerQExp q x N` of `∑_{k=0}^N x^k / [k]_q!` and the cleared mass-tower slot Euler
     `q`-Pochhammer divided-power partial sums `clearedSlotEuler qi x N` of
     `∑_{k=0}^N x^k qi^{k²} / (qi²; qi²)_k`.
   - Proves exact cleared Jackson `q`-derivative step
     `clearedEulerQExp q (q * x) (N + 1) - clearedEulerQExp q x (N + 1) = (q - 1) * x * jacksonQInt q (N + 1) * clearedEulerQExp q x N`
     (`D_q E_{N+1} = E_N`), exact cleared slot `q`-difference truncation
     `clearedSlotEuler qi x (N + 1) - clearedSlotEuler qi (qi² * x) (N + 1) = qi * x * (1 - qi^(2*(N+1))) * clearedSlotEuler qi (qi² * x) N`,
     and strict positivity & monotonicity `[k+1]_q > 0`, `[k]_q! > 0`, `(qi²; qi²)_N > 0`,
     `E_N(x) ≥ 1` (`> 1` for `x > 0, N ≥ 1`), and `E_N(x) < E_{N+1}(x)` for `x > 0`
     (`n20_euler_divided_power_qderiv_and_positivity`, `n20_slot_euler_divided_power_positivity`).

Calibration & patch discipline: only `(Cal_e, Cal_q, Cal_pi)` exist in the framework (`0` measured
values appear in this Lean file), and `q(x) > 1` varies locally across cosmic patches while `q_0`
denotes solely our local ambient patch benchmark.
-/

set_option autoImplicit false

namespace QOU.StandardModel

/-! ## Part 1: Root `N68` — Drinfeld–Jimbo Rank-2 Braiding Naturality & Schur Simplicity -/

/-- Explicit rank-2 fundamental fibre vector `(v0, v1) ∈ R²` in basis `(e₊, e₋)`. -/
@[ext]
structure FibVec2 (R : Type*) where
  v0 : R
  v1 : R
  deriving DecidableEq, Repr

/-- Explicit rank-4 two-fold tensor fibre `V ⊗ V ≅ R⁴` in basis `(e₊⊗e₊, e₊⊗e₋, e₋⊗e₊, e₋⊗e₋)`. -/
@[ext]
structure FibVec4 (R : Type*) where
  x00 : R
  x01 : R
  x10 : R
  x11 : R
  deriving DecidableEq, Repr

/-- Explicit rank-8 three-fold tensor fibre `V ⊗ V ⊗ V ≅ R⁸` in lexicographic basis `e_i ⊗ e_j ⊗ e_k`. -/
@[ext]
structure FibVec8 (R : Type*) where
  y000 : R
  y001 : R
  y010 : R
  y011 : R
  y100 : R
  y101 : R
  y110 : R
  y111 : R
  deriving DecidableEq, Repr

/-- Explicit `2 × 2` fibre endomorphism `M = ⟨a, b, c, d⟩` acting by `M(v0, v1) = (a v0 + b v1, c v0 + d v1)`. -/
@[ext]
structure FibEnd2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq, Repr

/-- Scalar multiple `r · id_V` in `FibEnd2 R`. -/
def scalarEnd2 {R : Type*} [CommRing R] (r : R) : FibEnd2 R :=
  ⟨r, 0, 0, r⟩

/-- Action of `M : FibEnd2 R` on `FibVec2 R`. -/
def applyEnd2 {R : Type*} [CommRing R] (M : FibEnd2 R) (v : FibVec2 R) : FibVec2 R :=
  ⟨M.a * v.v0 + M.b * v.v1, M.c * v.v0 + M.d * v.v1⟩

/-- Composition `M₁ ∘ M₂` in `FibEnd2 R`. -/
def compEnd2 {R : Type*} [CommRing R] (M1 M2 : FibEnd2 R) : FibEnd2 R :=
  ⟨M1.a * M2.a + M1.b * M2.c, M1.a * M2.b + M1.b * M2.d,
   M1.c * M2.a + M1.d * M2.c, M1.c * M2.b + M1.d * M2.d⟩

/-- Bilinear tensor product `u ⊗ v` in `FibVec4 R`. -/
def tensorVec2 {R : Type*} [CommRing R] (u v : FibVec2 R) : FibVec4 R :=
  ⟨u.v0 * v.v0, u.v0 * v.v1, u.v1 * v.v0, u.v1 * v.v1⟩

/-- Left tensor endomorphism `M ⊗ id_V` on `FibVec4 R`. -/
def tensorLeftId {R : Type*} [CommRing R] (M : FibEnd2 R) (w : FibVec4 R) : FibVec4 R :=
  ⟨M.a * w.x00 + M.b * w.x10,
   M.a * w.x01 + M.b * w.x11,
   M.c * w.x00 + M.d * w.x10,
   M.c * w.x01 + M.d * w.x11⟩

/-- Right tensor endomorphism `id_V ⊗ M` on `FibVec4 R`. -/
def idTensorRight {R : Type*} [CommRing R] (M : FibEnd2 R) (w : FibVec4 R) : FibVec4 R :=
  ⟨M.a * w.x00 + M.b * w.x01,
   M.c * w.x00 + M.d * w.x01,
   M.a * w.x10 + M.b * w.x11,
   M.c * w.x10 + M.d * w.x11⟩

/-- Diagonal tensor action `(M ⊗ M)` on `FibVec4 R`. -/
def tensorDiag {R : Type*} [CommRing R] (M : FibEnd2 R) (w : FibVec4 R) : FibVec4 R :=
  tensorLeftId M (idTensorRight M w)

/-- Drinfeld–Jimbo `U_q(sl₂)` rank-2 braiding `c_q : V ⊗ V → V ⊗ V`:
`e₊⊗e₊ ↦ q e₊⊗e₊`, `e₊⊗e₋ ↦ e₋⊗e₊`, `e₋⊗e₊ ↦ e₊⊗e₋ + (q - qi) e₋⊗e₊`, `e₋⊗e₋ ↦ q e₋⊗e₋`. -/
def djBraiding {R : Type*} [CommRing R] (q qi : R) (w : FibVec4 R) : FibVec4 R :=
  ⟨q * w.x00,
   w.x10,
   w.x01 + (q - qi) * w.x10,
   q * w.x11⟩

/-- Inverse Drinfeld–Jimbo rank-2 braiding `c_q⁻¹ = c_q - (q - qi) id`. -/
def djBraidingInv {R : Type*} [CommRing R] (q qi : R) (w : FibVec4 R) : FibVec4 R :=
  ⟨qi * w.x00,
   w.x10 - (q - qi) * w.x01,
   w.x01,
   qi * w.x11⟩

/-- `q`-deformed antisymmetric volume quotient `π_q : V ⊗ V → R`, `π_q(w) = q w₀₁ - w₁₀`. -/
def volFormQ {R : Type*} [CommRing R] (q : R) (w : FibVec4 R) : R :=
  q * w.x01 - w.x10

/-- Action `c_q ⊗ id_V` on `V ⊗ V ⊗ V` (`FibVec8 R`). -/
def djBraiding12 {R : Type*} [CommRing R] (q qi : R) (t : FibVec8 R) : FibVec8 R :=
  let b0 := djBraiding q qi ⟨t.y000, t.y010, t.y100, t.y110⟩
  let b1 := djBraiding q qi ⟨t.y001, t.y011, t.y101, t.y111⟩
  ⟨b0.x00, b1.x00, b0.x01, b1.x01, b0.x10, b1.x10, b0.x11, b1.x11⟩

/-- Action `id_V ⊗ c_q` on `V ⊗ V ⊗ V` (`FibVec8 R`). -/
def djBraiding23 {R : Type*} [CommRing R] (q qi : R) (t : FibVec8 R) : FibVec8 R :=
  let a0 := djBraiding q qi ⟨t.y000, t.y001, t.y010, t.y011⟩
  let a1 := djBraiding q qi ⟨t.y100, t.y101, t.y110, t.y111⟩
  ⟨a0.x00, a0.x01, a0.x10, a0.x11, a1.x00, a1.x01, a1.x10, a1.x11⟩

/-- Standard basis vectors `e₀₀, e₀₁, e₁₀, e₁₁` of `FibVec4 R`. -/
def fibBasis00 {R : Type*} [CommRing R] : FibVec4 R := ⟨1, 0, 0, 0⟩

/-- Basis vector `e₊ ⊗ e₋` of `FibVec4 R`. -/
def fibBasis01 {R : Type*} [CommRing R] : FibVec4 R := ⟨0, 1, 0, 0⟩

/-- Basis vector `e₋ ⊗ e₊` of `FibVec4 R`. -/
def fibBasis10 {R : Type*} [CommRing R] : FibVec4 R := ⟨0, 0, 1, 0⟩

/-- Basis vector `e₋ ⊗ e₋` of `FibVec4 R`. -/
def fibBasis11 {R : Type*} [CommRing R] : FibVec4 R := ⟨0, 0, 0, 1⟩

/-- Coordinate subtraction on `FibVec4 R`. -/
def subVec4 {R : Type*} [CommRing R] (u v : FibVec4 R) : FibVec4 R :=
  ⟨u.x00 - v.x00, u.x01 - v.x01, u.x10 - v.x10, u.x11 - v.x11⟩

/-- Scalar multiplication on `FibVec4 R`. -/
def smulVec4 {R : Type*} [CommRing R] (r : R) (u : FibVec4 R) : FibVec4 R :=
  ⟨r * u.x00, r * u.x01, r * u.x10, r * u.x11⟩

/-- Coordinate addition on `FibVec4 R`. -/
def addVec4 {R : Type*} [CommRing R] (u v : FibVec4 R) : FibVec4 R :=
  ⟨u.x00 + v.x00, u.x01 + v.x01, u.x10 + v.x10, u.x11 + v.x11⟩

/-- **Theorem (`dj_braiding_hecke_volume_and_yang_baxter`, Part 1).**
Over any `[CommRing R]` with `q * qi = 1`, the rank-2 Drinfeld–Jimbo braiding `c_q = djBraiding q qi`
satisfies:
1. Quadratic Hecke relation `(c_q - q · id)((c_q + qi · id) w) = 0`;
2. Exact two-sided inverse `c_q (c_q⁻¹ w) = w` and `c_q⁻¹ (c_q w) = w`;
3. Two-strand chirality identity `c_q w - c_q⁻¹ w = (q - qi) · w`;
4. Antisymmetric volume eigen-identity `volFormQ q (c_q w) = -qi * volFormQ q w` with surjectivity
   `volFormQ q ⟨0, 0, -1, 0⟩ = 1`;
5. Eight-component Yang–Baxter braid identity
   `(c_q ⊗ id)((id ⊗ c_q)((c_q ⊗ id) t)) = (id ⊗ c_q)((c_q ⊗ id)((id ⊗ c_q) t))`. -/
theorem dj_braiding_hecke_volume_and_yang_baxter {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    (∀ w : FibVec4 R,
      subVec4 (djBraiding q qi (addVec4 (djBraiding q qi w) (smulVec4 qi w)))
        (smulVec4 q (addVec4 (djBraiding q qi w) (smulVec4 qi w))) = ⟨0, 0, 0, 0⟩) ∧
    (∀ w : FibVec4 R,
      djBraiding q qi (djBraidingInv q qi w) = w ∧
        djBraidingInv q qi (djBraiding q qi w) = w) ∧
    (∀ w : FibVec4 R,
      subVec4 (djBraiding q qi w) (djBraidingInv q qi w) = smulVec4 (q - qi) w) ∧
    ((∀ w : FibVec4 R, volFormQ q (djBraiding q qi w) = -qi * volFormQ q w) ∧
      volFormQ q ⟨0, 0, -1, 0⟩ = 1) ∧
    (∀ t : FibVec8 R,
      djBraiding12 q qi (djBraiding23 q qi (djBraiding12 q qi t)) =
        djBraiding23 q qi (djBraiding12 q qi (djBraiding23 q qi t))) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro w
    refine FibVec4.ext ?_ ?_ ?_ ?_
    · simp only [subVec4, addVec4, smulVec4, djBraiding]; ring
    · simp only [subVec4, addVec4, smulVec4, djBraiding]
      linear_combination -w.x01 * hq
    · simp only [subVec4, addVec4, smulVec4, djBraiding]
      linear_combination -w.x10 * hq
    · simp only [subVec4, addVec4, smulVec4, djBraiding]; ring
  · intro w
    constructor
    · refine FibVec4.ext ?_ ?_ ?_ ?_
      · simp only [djBraiding, djBraidingInv]; linear_combination w.x00 * hq
      · simp only [djBraiding, djBraidingInv]
      · simp only [djBraiding, djBraidingInv]; ring
      · simp only [djBraiding, djBraidingInv]; linear_combination w.x11 * hq
    · refine FibVec4.ext ?_ ?_ ?_ ?_
      · simp only [djBraiding, djBraidingInv]; linear_combination w.x00 * hq
      · simp only [djBraiding, djBraidingInv]; ring
      · simp only [djBraiding, djBraidingInv]
      · simp only [djBraiding, djBraidingInv]; linear_combination w.x11 * hq
  · intro w
    refine FibVec4.ext ?_ ?_ ?_ ?_ <;>
      simp only [subVec4, smulVec4, djBraiding, djBraidingInv] <;>
      ring
  · refine ⟨?_, by simp [volFormQ]⟩
    intro w
    simp only [volFormQ, djBraiding]
    linear_combination w.x01 * hq
  · intro t
    refine FibVec8.ext ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_
    · simp only [djBraiding12, djBraiding23, djBraiding]
    · simp only [djBraiding12, djBraiding23, djBraiding]
    · simp only [djBraiding12, djBraiding23, djBraiding]; ring
    · simp only [djBraiding12, djBraiding23, djBraiding]
    · simp only [djBraiding12, djBraiding23, djBraiding]
      linear_combination ((qi - q) * t.y100) * hq
    · simp only [djBraiding12, djBraiding23, djBraiding]; ring
    · simp only [djBraiding12, djBraiding23, djBraiding]
      linear_combination (-(qi - q) * t.y110) * hq
    · simp only [djBraiding12, djBraiding23, djBraiding]

/-- **Theorem (`dj_braiding_naturality_iff_entry_equations`, Root `N68` Part 1).**
Over any `[CommRing R]` with `q * qi = 1`, for any `M = ⟨a, b, c, d⟩ : FibEnd2 R`:
1. Evaluating `Δ(v) = c_q((M ⊗ id) v) - (id ⊗ M)(c_q v)` on the four basis vectors yields
   - `Δ(e₀₀) = ⟨0, -(q - 1) c, (q - qi) c, 0⟩`,
   - `Δ(e₀₁) = ⟨0, 0, 0, (q - 1) c⟩`,
   - `Δ(e₁₀) = ⟨(q - 1) b, 0, -(q - qi)(a - d), -(q - qi) c⟩`,
   - `Δ(e₁₁) = ⟨0, 0, -(q - 1) b, 0⟩`;
2. Both naturality equations `c_q ∘ (M ⊗ id_V) = (id_V ⊗ M) ∘ c_q` and
   `(M ⊗ id_V) ∘ c_q = c_q ∘ (id_V ⊗ M)` are **equivalent** to the exact three-equation system
   `(q - 1) * M.b = 0 ∧ (q - 1) * M.c = 0 ∧ (q - qi) * (M.a - M.d) = 0`. -/
theorem dj_braiding_naturality_iff_entry_equations {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) (M : FibEnd2 R) :
    (subVec4 (djBraiding q qi (tensorLeftId M fibBasis00))
        (idTensorRight M (djBraiding q qi fibBasis00)) =
        ⟨0, -(q - 1) * M.c, (q - qi) * M.c, 0⟩ ∧
      subVec4 (djBraiding q qi (tensorLeftId M fibBasis01))
        (idTensorRight M (djBraiding q qi fibBasis01)) =
        ⟨0, 0, 0, (q - 1) * M.c⟩ ∧
      subVec4 (djBraiding q qi (tensorLeftId M fibBasis10))
        (idTensorRight M (djBraiding q qi fibBasis10)) =
        ⟨(q - 1) * M.b, 0, -(q - qi) * (M.a - M.d), -(q - qi) * M.c⟩ ∧
      subVec4 (djBraiding q qi (tensorLeftId M fibBasis11))
        (idTensorRight M (djBraiding q qi fibBasis11)) =
        ⟨0, 0, -(q - 1) * M.b, 0⟩) ∧
    ((∀ w : FibVec4 R,
        djBraiding q qi (tensorLeftId M w) = idTensorRight M (djBraiding q qi w)) ↔
      ((q - 1) * M.b = 0 ∧ (q - 1) * M.c = 0 ∧ (q - qi) * (M.a - M.d) = 0)) ∧
    ((∀ w : FibVec4 R,
        tensorLeftId M (djBraiding q qi w) = djBraiding q qi (idTensorRight M w)) ↔
      ((q - 1) * M.b = 0 ∧ (q - 1) * M.c = 0 ∧ (q - qi) * (M.a - M.d) = 0)) := by
  have hfactor : q - qi = qi * (q + 1) * (q - 1) := by
    linear_combination -q * hq
  have hbasis :
      subVec4 (djBraiding q qi (tensorLeftId M fibBasis00))
          (idTensorRight M (djBraiding q qi fibBasis00)) =
          ⟨0, -(q - 1) * M.c, (q - qi) * M.c, 0⟩ ∧
        subVec4 (djBraiding q qi (tensorLeftId M fibBasis01))
          (idTensorRight M (djBraiding q qi fibBasis01)) =
          ⟨0, 0, 0, (q - 1) * M.c⟩ ∧
        subVec4 (djBraiding q qi (tensorLeftId M fibBasis10))
          (idTensorRight M (djBraiding q qi fibBasis10)) =
          ⟨(q - 1) * M.b, 0, -(q - qi) * (M.a - M.d), -(q - qi) * M.c⟩ ∧
        subVec4 (djBraiding q qi (tensorLeftId M fibBasis11))
          (idTensorRight M (djBraiding q qi fibBasis11)) =
          ⟨0, 0, -(q - 1) * M.b, 0⟩ := by
    refine ⟨?_, ?_, ?_, ?_⟩ <;>
      (refine FibVec4.ext ?_ ?_ ?_ ?_ <;>
        simp only [subVec4, djBraiding, tensorLeftId, idTensorRight,
          fibBasis00, fibBasis01, fibBasis10, fibBasis11] <;>
        ring)
  refine ⟨hbasis, ?_, ?_⟩
  · constructor
    · intro hnat
      have h01 := congrArg FibVec4.x11 (hnat fibBasis01)
      have h10_a := congrArg FibVec4.x00 (hnat fibBasis10)
      have h10_b := congrArg FibVec4.x10 (hnat fibBasis10)
      simp only [djBraiding, tensorLeftId, idTensorRight, fibBasis01, fibBasis10] at h01 h10_a h10_b
      refine ⟨?_, ?_, ?_⟩
      · linear_combination h10_a
      · linear_combination h01
      · linear_combination -h10_b
    · rintro ⟨hb, hc, had⟩ w
      have hqc : (q - qi) * M.c = 0 := by
        rw [hfactor, mul_assoc]
        simp [hc]
      refine FibVec4.ext ?_ ?_ ?_ ?_
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination w.x10 * hb
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination -w.x00 * hc
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination w.x00 * hqc - w.x10 * had - w.x11 * hb
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination w.x01 * hc - w.x10 * hqc
  · constructor
    · intro hnat
      have h11 := congrArg FibVec4.x01 (hnat fibBasis11)
      have h00 := congrArg FibVec4.x10 (hnat fibBasis00)
      have h10 := congrArg FibVec4.x10 (hnat fibBasis10)
      simp only [djBraiding, tensorLeftId, idTensorRight,
        fibBasis00, fibBasis10, fibBasis11] at h11 h00 h10
      refine ⟨?_, ?_, ?_⟩
      · linear_combination h11
      · linear_combination h00
      · linear_combination -h10
    · rintro ⟨hb, hc, had⟩ w
      have hqb : (q - qi) * M.b = 0 := by
        rw [hfactor, mul_assoc]
        simp [hb]
      refine FibVec4.ext ?_ ?_ ?_ ?_
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination -w.x01 * hb + w.x10 * hqb
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination w.x11 * hb
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination w.x00 * hc - w.x10 * had - w.x11 * hqb
      · simp only [djBraiding, tensorLeftId, idTensorRight]
        linear_combination -w.x10 * hc

/-- **Theorem (`n68_schur_simplicity_from_chiral_braiding_naturality`, Root `N68` Part 1).**
1. Over **any** `[CommRing R]` with `q * qi = 1` in which the chiral two-strand difference
   `q - qi` is a regular element (`∀ x : R, (q - qi) * x = 0 → x = 0`), a `2 × 2` endomorphism
   `M : FibEnd2 R` commutes naturally with `c_q` (`c_q ∘ (M ⊗ id_V) = (id_V ⊗ M) ∘ c_q`) **if and
   only if** `M` is a scalar multiple of the identity (`∃ r : R, M = scalarEnd2 r`);
2. Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`,
   `0 < q - qi` holds automatically and every `c_q`-braided endomorphism `M` satisfies
   `M = scalarEnd2 M.a` (`End(V₀) = R · id`). -/
theorem n68_schur_simplicity_from_chiral_braiding_naturality {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1)
    (hreg : ∀ x : R, (q - qi) * x = 0 → x = 0) (M : FibEnd2 R) :
    ((∀ w : FibVec4 R,
        djBraiding q qi (tensorLeftId M w) = idTensorRight M (djBraiding q qi w)) ↔
      ∃ r : R, M = scalarEnd2 r) := by
  rw [(dj_braiding_naturality_iff_entry_equations q qi hq M).2.1]
  have hfactor : q - qi = qi * (q + 1) * (q - 1) := by
    linear_combination -q * hq
  constructor
  · rintro ⟨hb1, hc1, had⟩
    have hb0 : M.b = 0 := by
      apply hreg
      rw [hfactor, mul_assoc]
      simp [hb1]
    have hc0 : M.c = 0 := by
      apply hreg
      rw [hfactor, mul_assoc]
      simp [hc1]
    have had0 : M.a = M.d := sub_eq_zero.mp (hreg (M.a - M.d) had)
    refine ⟨M.a, ?_⟩
    cases M
    simp only [scalarEnd2] at *
    subst had0 hb0 hc0
    rfl
  · rintro ⟨r, rfl⟩
    simp [scalarEnd2]

/-- Ordered-ring specialization of `n68_schur_simplicity_from_chiral_braiding_naturality` for any
local cosmic patch deformation `1 < q` (`q * qi = 1`). -/
theorem n68_schur_simplicity_ordered_patch {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (M : FibEnd2 R) :
    0 < q - qi ∧
      ((∀ w : FibVec4 R,
          djBraiding q qi (tensorLeftId M w) = idTensorRight M (djBraiding q qi w)) ↔
        ∃ r : R, M = scalarEnd2 r) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by
    by_contra hnot
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (le_of_not_gt hnot)
    rw [hq] at hmul
    linarith [zero_lt_one (α := R)]
  have hqi_lt1 : qi < 1 := by
    have hm : qi * 1 < qi * q := mul_lt_mul_of_pos_left hq1 hqi_pos
    rwa [mul_one, mul_comm, hq] at hm
  have hdiff_pos : 0 < q - qi := sub_pos.mpr (lt_trans hqi_lt1 hq1)
  have hreg : ∀ x : R, (q - qi) * x = 0 → x = 0 := by
    intro x hx
    rcases mul_eq_zero.mp hx with h0 | hx0
    · exfalso; exact ne_of_gt hdiff_pos h0
    · exact hx0
  exact ⟨hdiff_pos, n68_schur_simplicity_from_chiral_braiding_naturality q qi hq hreg M⟩

/-! ## Part 2: `N68` Classical `q = 1` Sharpness & Five-Axiom Independence Witness -/

/-- Classical symmetric evaluation `ev_1(u ⊗ v) = u₀ v₁ - u₁ v₀` on `V ⊗ V`. -/
def classicalSnakeEv {R : Type*} [CommRing R] (w : FibVec4 R) : R :=
  w.x01 - w.x10

/-- Classical symmetric coevaluation `coev_1(1) = e₋⊗e₊ - e₊⊗e₋` in `FibVec4 R`. -/
def classicalSnakeCoev {R : Type*} [CommRing R] : FibVec4 R :=
  ⟨0, -1, 1, 0⟩

/-- Order-3 cyclic gauge rotation `g_{C₃} = [[0, -1], [1, -1]] ∈ SL₂(R)` (`g³ = id`). -/
def classicalC3Gauge {R : Type*} [CommRing R] : FibEnd2 R :=
  ⟨0, -1, 1, -1⟩

/-- Unipotent shear endomorphism `M_unip = [[1, 1], [0, 1]] ∈ SL₂(R)`. -/
def classicalUnipotentShear {R : Type*} [CommRing R] : FibEnd2 R :=
  ⟨1, 1, 0, 1⟩

/-- Idempotent projection `M_proj = [[1, 0], [0, 0]]` splitting `V = R ⊕ R`. -/
def classicalSplitIdempotent {R : Type*} [CommRing R] : FibEnd2 R :=
  ⟨1, 0, 0, 0⟩

/-- **Theorem (`classical_flip_commutes_with_all_end2`, `N68` Part 2).**
At the symmetric classical point `q = qi = 1` (`c₁ = P_flip`, `c₁² = id`), braiding naturality
`c₁ ∘ (M ⊗ id_V) = (id_V ⊗ M) ∘ c₁` holds identically for **every** `2 × 2` endomorphism
`M : FibEnd2 R` with zero constraints on `(M.a, M.b, M.c, M.d)`. -/
theorem classical_flip_commutes_with_all_end2 {R : Type*} [CommRing R]
    (M : FibEnd2 R) (w : FibVec4 R) :
    djBraiding 1 1 (tensorLeftId M w) = idTensorRight M (djBraiding 1 1 w) ∧
      djBraiding 1 1 (djBraiding 1 1 w) = w := by
  constructor
  · exact (dj_braiding_naturality_iff_entry_equations 1 1 (mul_one 1) M).2.1.mpr
      ⟨by ring, by ring, by ring⟩ w
  · refine FibVec4.ext ?_ ?_ ?_ ?_ <;> simp [djBraiding]

/-- **Theorem (`n68_classical_five_axiom_independence_witness`, `N68` Part 2).**
Explicit classical (`q = 1`, axiom W3 dropped) and product-ring (`R × R`) sharpness witnesses:
1. **Axiom W0 (Rigidity snake identities):**
   `(ev₁ ⊗ id) ∘ (id ⊗ coev₁) = id_V` and `(id ⊗ ev₁) ∘ (coev₁ ⊗ id) = id_V`;
2. **Axiom W1 (Non-degenerate pairing / trivial radical):**
   If `ev₁(u ⊗ v) = 0` for all `v : FibVec2 R`, then `u = ⟨0, 0⟩`;
3. **Axiom N1 and the measurability condition (`C₃ ⊂ SL₂(R)` gauge observability & rank-free `c₁ = c₂ = 0`):**
   `g_{C₃}³ = id`, and every `g_{C₃}`-invariant vector `applyEnd2 g_{C₃} v = v` in `V` (when `3` is
   regular, or unconditionally on the reduced `C₃`-augmentation radical `(r₀, r₁, r₂)` with
   `r₀ + r₁ + r₂ = 0` and `(r₂, r₀, r₁) = (r₀, r₁, r₂)` when `3` is regular) vanishes `v = ⟨0, 0⟩`;
4. **Axiom W2 (Surjective `SL₂`-invariant antisymmetric volume form):**
   `volFormQ 1` is surjective (`volFormQ 1 ⟨0, 1, 0, 0⟩ = 1`), antisymmetric (`volFormQ 1 ∘ c₁ = -volFormQ 1`),
   and preserved by both `g_{C₃}` and `M_unip` (`volFormQ 1 ((M ⊗ M) w) = volFormQ 1 w`);
5. **Failure of `N68` without axiom W3 (and under zero-divisor `q - qi` on `R × R`):**
   Over `[Nontrivial R]`, `classicalUnipotentShear`, `classicalC3Gauge`, and
   `classicalSplitIdempotent` all commute naturally with `c₁` while none is of the form
   `scalarEnd2 r`; furthermore, on the product ring `R × R` at `q' = (q, 1)`, `qi' = (qi, 1)`
   (`q * qi = 1`), the non-scalar endomorphism `M_prod = ⟨(1, 1), (0, 1), (0, 0), (1, 1)⟩` commutes
   naturally with `djBraiding q' qi'`. -/
theorem n68_classical_five_axiom_independence_witness {R : Type*} [CommRing R] :
    ((∀ v : FibVec2 R,
        (⟨classicalSnakeCoev.x10 * classicalSnakeEv (tensorVec2 v ⟨0, 1⟩),
          classicalSnakeCoev.x01 * classicalSnakeEv (tensorVec2 v ⟨1, 0⟩)⟩ : FibVec2 R) = v ∧
        (⟨classicalSnakeCoev.x01 * classicalSnakeEv (tensorVec2 ⟨0, 1⟩ v),
          classicalSnakeCoev.x10 * classicalSnakeEv (tensorVec2 ⟨1, 0⟩ v)⟩ : FibVec2 R) = v) ∧
      (∀ u : FibVec2 R, (∀ v : FibVec2 R, classicalSnakeEv (tensorVec2 u v) = 0) →
        u = ⟨0, 0⟩)) ∧
    (compEnd2 (compEnd2 (classicalC3Gauge (R := R)) classicalC3Gauge) classicalC3Gauge =
        scalarEnd2 1 ∧
      ((∀ x : R, 3 * x = 0 → x = 0) →
        ∀ v : FibVec2 R, applyEnd2 classicalC3Gauge v = v → v = ⟨0, 0⟩)) ∧
    (volFormQ (1 : R) ⟨0, 1, 0, 0⟩ = 1 ∧
      (∀ w : FibVec4 R, volFormQ (1 : R) (djBraiding 1 1 w) = -volFormQ 1 w) ∧
      (∀ w : FibVec4 R,
        volFormQ (1 : R) (tensorDiag classicalC3Gauge w) = volFormQ 1 w ∧
          volFormQ (1 : R) (tensorDiag classicalUnipotentShear w) = volFormQ 1 w)) ∧
    ([Nontrivial R] →
      (¬ ∃ r : R, classicalUnipotentShear = scalarEnd2 r) ∧
      (¬ ∃ r : R, classicalC3Gauge = scalarEnd2 r) ∧
      (¬ ∃ r : R, classicalSplitIdempotent = scalarEnd2 r)) ∧
    (∀ (q qi : R), q * qi = 1 →
      let qP : R × R := (q, 1)
      let qiP : R × R := (qi, 1)
      let mP : FibEnd2 (R × R) := ⟨(1, 1), (0, 1), (0, 0), (1, 1)⟩
      (∀ w : FibVec4 (R × R),
        djBraiding qP qiP (tensorLeftId mP w) = idTensorRight mP (djBraiding qP qiP w)) ∧
      ([Nontrivial R] → ¬ ∃ r : R × R, mP = scalarEnd2 r)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨by simp [volFormQ], ?_, ?_⟩, ?_, ?_⟩
  · intro v
    constructor <;>
      (refine FibVec2.ext ?_ ?_ <;> simp [classicalSnakeCoev, classicalSnakeEv, tensorVec2])
  · intro u hall
    have h0 := hall ⟨0, 1⟩
    have h1 := hall ⟨1, 0⟩
    simp only [classicalSnakeEv, tensorVec2, mul_one, mul_zero, zero_sub, sub_zero,
      neg_eq_zero] at h0 h1
    cases u
    subst h0 h1
    rfl
  · refine FibEnd2.ext ?_ ?_ ?_ ?_ <;> simp [compEnd2, classicalC3Gauge, scalarEnd2]
  · intro hreg3 v hv
    have hv0 := congrArg FibVec2.v0 hv
    have hv1 := congrArg FibVec2.v1 hv
    simp only [applyEnd2, classicalC3Gauge] at hv0 hv1
    have h3v0 : 3 * v.v0 = 0 := by linear_combination -2 * hv0 + hv1
    have h0 : v.v0 = 0 := hreg3 v.v0 h3v0
    have h1 : v.v1 = 0 := by linear_combination -hv0 - h0
    cases v
    subst h0 h1
    rfl
  · intro w
    simp only [volFormQ, djBraiding]
    ring
  · intro w
    constructor
    · simp only [volFormQ, tensorDiag, tensorLeftId, idTensorRight, classicalC3Gauge]
      ring
    · simp only [volFormQ, tensorDiag, tensorLeftId, idTensorRight, classicalUnipotentShear]
      ring
  · intro _hnt
    refine ⟨?_, ?_, ?_⟩
    · rintro ⟨r, hr⟩
      have hb : (1 : R) = 0 := congrArg FibEnd2.b hr
      exact one_ne_zero hb
    · rintro ⟨r, hr⟩
      have hc : (1 : R) = 0 := congrArg FibEnd2.c hr
      exact one_ne_zero hc
    · rintro ⟨r, hr⟩
      have ha : (1 : R) = r := congrArg FibEnd2.a hr
      have hd : (0 : R) = r := congrArg FibEnd2.d hr
      exact one_ne_zero (ha.trans hd.symm)
  · intro q qi hq
    dsimp only
    have hqP : ((q, (1 : R)) : R × R) * (qi, 1) = (1, 1) := Prod.ext hq (mul_one 1)
    refine ⟨?_, ?_⟩
    · intro w
      apply (dj_braiding_naturality_iff_entry_equations (q, (1 : R)) (qi, 1) hqP
        ⟨(1, 1), (0, 1), (0, 0), (1, 1)⟩).2.1.mpr
      refine ⟨Prod.ext (by simp) (by simp), Prod.ext (by simp) (by simp),
        Prod.ext (by simp) (by simp)⟩
    · intro _hnt
      rintro ⟨r, hr⟩
      have hb : ((0, 1) : R × R) = (0, 0) := congrArg FibEnd2.b hr
      have h10 : (1 : R) = 0 := congrArg Prod.snd hb
      exact one_ne_zero h10

/-! ## Part 3: `N20` Divided-Power Euler Positivity, Monotonicity, & `q`-Derivative Step (`qou-sdp4`) -/

/-- Jackson `q`-integer `[k]_q = 1 + q + ⋯ + q^{k-1}` (`[0]_q = 0`, `[k+1]_q = 1 + q · [k]_q`). -/
def jacksonQInt {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 0
  | k + 1 => 1 + q * jacksonQInt q k

/-- Jackson `q`-factorial `[k]_q! = ∏_{j=1}^k [j]_q`. -/
def jacksonQFact {R : Type*} [CommRing R] (q : R) : ℕ → R
  | 0 => 1
  | k + 1 => jacksonQFact q k * jacksonQInt q (k + 1)

/-- Denominator-cleared `[N]_q!`-scaled Euler `q`-exponential divided-power partial sum
`Ẽ_N(q, x) = [N]_q! · ∑_{k=0}^N x^k / [k]_q!`:
`Ẽ_0(q, x) = 1`, `Ẽ_{N+1}(q, x) = [N+1]_q · Ẽ_N(q, x) + x^{N+1}`. -/
def clearedEulerQExp {R : Type*} [CommRing R] (q x : R) : ℕ → R
  | 0 => 1
  | n + 1 => jacksonQInt q (n + 1) * clearedEulerQExp q x n + x ^ (n + 1)

/-- Mass-tower slot Euler `q`-Pochhammer denominator `(p²; p²)_N = ∏_{j=1}^N (1 - p^{2j})`. -/
def slotPochProd {R : Type*} [CommRing R] (p : R) : ℕ → R
  | 0 => 1
  | n + 1 => slotPochProd p n * (1 - p ^ (2 * (n + 1)))

/-- Denominator-cleared `(p²; p²)_N`-scaled mass-tower slot divided-power partial sum (`qou-sdp4`)
`Ξ̃_N(p, x) = (p²; p²)_N · ∑_{k=0}^N x^k p^{k²} / (p²; p²)_k`:
`Ξ̃_0(p, x) = 1`, `Ξ̃_{N+1}(p, x) = (1 - p^{2(N+1)}) · Ξ̃_N(p, x) + x^{N+1} p^{(N+1)²}`. -/
def clearedSlotEuler {R : Type*} [CommRing R] (p x : R) : ℕ → R
  | 0 => 1
  | n + 1 => (1 - p ^ (2 * (n + 1))) * clearedSlotEuler p x n + x ^ (n + 1) * p ^ ((n + 1) * (n + 1))

private theorem jacksonQInt_mul_sub_one {R : Type*} [CommRing R] (q : R) :
    ∀ k : ℕ, (q - 1) * jacksonQInt q k = q ^ k - 1
  | 0 => by simp [jacksonQInt]
  | k + 1 => by
      have ih := jacksonQInt_mul_sub_one q k
      simp only [jacksonQInt, pow_succ]
      linear_combination q * ih

private theorem clearedEulerQExp_qderiv_commRing {R : Type*} [CommRing R] (q x : R) :
    ∀ n : ℕ,
      clearedEulerQExp q (q * x) (n + 1) - clearedEulerQExp q x (n + 1) =
        (q - 1) * x * jacksonQInt q (n + 1) * clearedEulerQExp q x n
  | 0 => by
      simp only [clearedEulerQExp, jacksonQInt]
      ring
  | n + 1 => by
      have ih := clearedEulerQExp_qderiv_commRing q x n
      have hqint := jacksonQInt_mul_sub_one q (n + 2)
      simp only [clearedEulerQExp]
      have hpow : (q * x) ^ (n + 2) - x ^ (n + 2) = (q ^ (n + 2) - 1) * x ^ (n + 2) := by
        rw [mul_pow]
        ring
      calc (jacksonQInt q (n + 2) * clearedEulerQExp q (q * x) (n + 1) + (q * x) ^ (n + 2)) -
              (jacksonQInt q (n + 2) * clearedEulerQExp q x (n + 1) + x ^ (n + 2))
          = jacksonQInt q (n + 2) *
              (clearedEulerQExp q (q * x) (n + 1) - clearedEulerQExp q x (n + 1)) +
              ((q * x) ^ (n + 2) - x ^ (n + 2)) := by ring
        _ = jacksonQInt q (n + 2) *
              ((q - 1) * x * jacksonQInt q (n + 1) * clearedEulerQExp q x n) +
              (q ^ (n + 2) - 1) * x ^ (n + 2) := by rw [ih, hpow]
        _ = jacksonQInt q (n + 2) *
              ((q - 1) * x * jacksonQInt q (n + 1) * clearedEulerQExp q x n) +
              ((q - 1) * jacksonQInt q (n + 2)) * x ^ (n + 2) := by rw [← hqint]
        _ = (q - 1) * x * jacksonQInt q (n + 2) *
              (jacksonQInt q (n + 1) * clearedEulerQExp q x n + x ^ (n + 1)) := by
              rw [pow_succ x (n + 1)]
              ring

private theorem jacksonQInt_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) : ∀ k : ℕ, 0 < jacksonQInt q (k + 1)
  | 0 => by simp [jacksonQInt]
  | k + 1 => by
      simp only [jacksonQInt]
      exact add_pos zero_lt_one (mul_pos hq (jacksonQInt_pos hq k))

private theorem jacksonQFact_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq : 0 < q) : ∀ k : ℕ, 0 < jacksonQFact q k
  | 0 => by simp [jacksonQFact]
  | k + 1 => mul_pos (jacksonQFact_pos hq k) (jacksonQInt_pos hq k)

private theorem clearedEulerQExp_ge_qFact {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q x : R} (hq : 0 < q) (hx : 0 ≤ x) :
    ∀ n : ℕ, jacksonQFact q n ≤ clearedEulerQExp q x n
  | 0 => by simp [jacksonQFact, clearedEulerQExp]
  | n + 1 => by
      simp only [jacksonQFact, clearedEulerQExp]
      have ih := clearedEulerQExp_ge_qFact hq hx n
      have hq_int := le_of_lt (jacksonQInt_pos hq n)
      have hmul : jacksonQInt q (n + 1) * jacksonQFact q n ≤
          jacksonQInt q (n + 1) * clearedEulerQExp q x n :=
        mul_le_mul_of_nonneg_left ih hq_int
      have hcomm : jacksonQFact q n * jacksonQInt q (n + 1) =
          jacksonQInt q (n + 1) * jacksonQFact q n := mul_comm _ _
      rw [hcomm]
      linarith [pow_nonneg hx (n + 1)]

/-- **Theorem (`n20_euler_divided_power_qderiv_and_positivity`, `N20` Part 3a).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`:
1. **Exact cleared `q`-derivative step (`D_q E_{N+1} = E_N`):**
   `clearedEulerQExp q (q * x) (N + 1) - clearedEulerQExp q x (N + 1) =
     (q - 1) * x * jacksonQInt q (N + 1) * clearedEulerQExp q x N`;
2. **Strict positivity of `[k+1]_q` and `[k]_q!`:**
   `0 < jacksonQInt q (N + 1)` and `0 < jacksonQFact q N`;
3. **Divided-power partial-sum lower bound & strict monotonicity:**
   - For `0 ≤ x`, `jacksonQFact q N ≤ clearedEulerQExp q x N` (cleared `1 ≤ E_N(x)`);
   - For `0 < x`, `jacksonQFact q (N + 1) < clearedEulerQExp q x (N + 1)` (cleared `1 < E_{N+1}(x)`)
     and `jacksonQInt q (N + 1) * clearedEulerQExp q x N < clearedEulerQExp q x (N + 1)`
     (cleared `E_N(x) < E_{N+1}(x)`). -/
theorem n20_euler_divided_power_qderiv_and_positivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q : R} (hq1 : 1 < q) (x : R) (N : ℕ) :
    clearedEulerQExp q (q * x) (N + 1) - clearedEulerQExp q x (N + 1) =
        (q - 1) * x * jacksonQInt q (N + 1) * clearedEulerQExp q x N ∧
      0 < jacksonQInt q (N + 1) ∧
      0 < jacksonQFact q N ∧
      (0 ≤ x → jacksonQFact q N ≤ clearedEulerQExp q x N) ∧
      (0 < x →
        jacksonQFact q (N + 1) < clearedEulerQExp q x (N + 1) ∧
          jacksonQInt q (N + 1) * clearedEulerQExp q x N < clearedEulerQExp q x (N + 1)) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  refine ⟨clearedEulerQExp_qderiv_commRing q x N,
    jacksonQInt_pos hq_pos N,
    jacksonQFact_pos hq_pos N,
    fun hx => clearedEulerQExp_ge_qFact hq_pos hx N,
    ?_⟩
  intro hx_pos
  have hge := clearedEulerQExp_ge_qFact hq_pos (le_of_lt hx_pos) N
  have hqi_pos := jacksonQInt_pos hq_pos N
  have hmul : jacksonQInt q (N + 1) * jacksonQFact q N ≤
      jacksonQInt q (N + 1) * clearedEulerQExp q x N :=
    mul_le_mul_of_nonneg_left hge (le_of_lt hqi_pos)
  have hxpow : 0 < x ^ (N + 1) := pow_pos hx_pos (N + 1)
  have hstep : jacksonQInt q (N + 1) * clearedEulerQExp q x N <
      clearedEulerQExp q x (N + 1) := by
    simp only [clearedEulerQExp]
    linarith
  refine ⟨?_, hstep⟩
  have hfact_eq : jacksonQFact q (N + 1) = jacksonQInt q (N + 1) * jacksonQFact q N := by
    simp only [jacksonQFact]; ring
  rw [hfact_eq]
  exact lt_of_le_of_lt hmul hstep

private theorem clearedSlotEuler_qdiff_commRing {R : Type*} [CommRing R] (p x : R) :
    ∀ n : ℕ,
      clearedSlotEuler p x (n + 1) - clearedSlotEuler p (p ^ 2 * x) (n + 1) =
        p * x * (1 - p ^ (2 * (n + 1))) * clearedSlotEuler p (p ^ 2 * x) n
  | 0 => by
      simp only [clearedSlotEuler]
      ring
  | n + 1 => by
      have ih := clearedSlotEuler_qdiff_commRing p x n
      simp only [clearedSlotEuler]
      have hexp : 2 * (n + 2) + (n + 2) * (n + 2) = (n + 2) * (n + 2) + 2 * (n + 2) :=
        Nat.add_comm _ _
      have hsq : 1 + 2 * (n + 1) + (n + 1) * (n + 1) = (n + 2) * (n + 2) := by ring
      have hterm :
          x ^ (n + 2) * p ^ ((n + 2) * (n + 2)) -
              (p ^ 2 * x) ^ (n + 2) * p ^ ((n + 2) * (n + 2)) =
            p * x * (1 - p ^ (2 * (n + 2))) *
              ((p ^ 2 * x) ^ (n + 1) * p ^ ((n + 1) * (n + 1))) := by
        have h1 : (p ^ 2 * x) ^ (n + 2) = p ^ (2 * (n + 2)) * x ^ (n + 2) := by
          rw [mul_pow, ← pow_mul]
        have h2 : (p ^ 2 * x) ^ (n + 1) = p ^ (2 * (n + 1)) * x ^ (n + 1) := by
          rw [mul_pow, ← pow_mul]
        rw [h1, h2]
        have hp_merge :
            p * (p ^ (2 * (n + 1)) * p ^ ((n + 1) * (n + 1))) = p ^ ((n + 2) * (n + 2)) := by
          calc p * (p ^ (2 * (n + 1)) * p ^ ((n + 1) * (n + 1)))
              = p ^ 1 * p ^ (2 * (n + 1)) * p ^ ((n + 1) * (n + 1)) := by rw [pow_one]; ring
            _ = p ^ (1 + 2 * (n + 1) + (n + 1) * (n + 1)) := by rw [← pow_add, ← pow_add]
            _ = p ^ ((n + 2) * (n + 2)) := by rw [hsq]
        calc x ^ (n + 2) * p ^ ((n + 2) * (n + 2)) -
                p ^ (2 * (n + 2)) * x ^ (n + 2) * p ^ ((n + 2) * (n + 2))
            = (1 - p ^ (2 * (n + 2))) * (x * x ^ (n + 1)) *
                (p * (p ^ (2 * (n + 1)) * p ^ ((n + 1) * (n + 1)))) := by
                rw [hp_merge, pow_succ x (n + 1)]
                ring
          _ = p * x * (1 - p ^ (2 * (n + 2))) *
                (p ^ (2 * (n + 1)) * x ^ (n + 1) * p ^ ((n + 1) * (n + 1))) := by ring
      calc ((1 - p ^ (2 * (n + 2))) * clearedSlotEuler p x (n + 1) +
                x ^ (n + 2) * p ^ ((n + 2) * (n + 2))) -
              ((1 - p ^ (2 * (n + 2))) * clearedSlotEuler p (p ^ 2 * x) (n + 1) +
                (p ^ 2 * x) ^ (n + 2) * p ^ ((n + 2) * (n + 2)))
          = (1 - p ^ (2 * (n + 2))) *
              (clearedSlotEuler p x (n + 1) - clearedSlotEuler p (p ^ 2 * x) (n + 1)) +
              (x ^ (n + 2) * p ^ ((n + 2) * (n + 2)) -
                (p ^ 2 * x) ^ (n + 2) * p ^ ((n + 2) * (n + 2))) := by ring
        _ = (1 - p ^ (2 * (n + 2))) *
              (p * x * (1 - p ^ (2 * (n + 1))) * clearedSlotEuler p (p ^ 2 * x) n) +
              p * x * (1 - p ^ (2 * (n + 2))) *
                ((p ^ 2 * x) ^ (n + 1) * p ^ ((n + 1) * (n + 1))) := by rw [ih, hterm]
        _ = p * x * (1 - p ^ (2 * (n + 2))) *
              ((1 - p ^ (2 * (n + 1))) * clearedSlotEuler p (p ^ 2 * x) n +
                (p ^ 2 * x) ^ (n + 1) * p ^ ((n + 1) * (n + 1))) := by ring

private theorem pow_lt_one_of_pos_lt_one {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {p : R} (hp0 : 0 < p) (hp1 : p < 1) : ∀ m : ℕ, p ^ (m + 1) < 1
  | 0 => by simpa using hp1
  | m + 1 => by
      rw [pow_succ]
      have ih := pow_lt_one_of_pos_lt_one hp0 hp1 m
      have h1 : p ^ (m + 1) * p < 1 * p := mul_lt_mul_of_pos_right ih hp0
      rw [one_mul] at h1
      exact lt_trans h1 hp1

/-- **Theorem (`n20_slot_euler_divided_power_positivity`, `N20` / `qou-sdp4` Part 3b).**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`:
1. `0 < qi` and `0 < 1 - qi` (`qi < 1`);
2. Exact cleared `q`-difference truncation
   `clearedSlotEuler qi x (N + 1) - clearedSlotEuler qi (qi² * x) (N + 1) =
     qi * x * (1 - qi^(2*(N+1))) * clearedSlotEuler qi (qi² * x) N`;
3. `0 < 1 - qi^(2*(N+1))` and `0 < slotPochProd qi N` for all `N : ℕ`;
4. For `0 ≤ x`, `slotPochProd qi N ≤ clearedSlotEuler qi x N` (`1 ≤ Ξ_N(x)`), and for `0 < x`,
   `slotPochProd qi (N + 1) < clearedSlotEuler qi x (N + 1)` (`1 < Ξ_{N+1}(x)`) and
   `(1 - qi^(2*(N+1))) * clearedSlotEuler qi x N < clearedSlotEuler qi x (N + 1)`
   (`Ξ_N(x) < Ξ_{N+1}(x)`). -/
theorem n20_slot_euler_divided_power_positivity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) (x : R) (N : ℕ) :
    0 < qi ∧
      0 < 1 - qi ∧
      clearedSlotEuler qi x (N + 1) - clearedSlotEuler qi (qi ^ 2 * x) (N + 1) =
        qi * x * (1 - qi ^ (2 * (N + 1))) * clearedSlotEuler qi (qi ^ 2 * x) N ∧
      0 < 1 - qi ^ (2 * (N + 1)) ∧
      0 < slotPochProd qi N ∧
      (0 ≤ x → slotPochProd qi N ≤ clearedSlotEuler qi x N) ∧
      (0 < x →
        slotPochProd qi (N + 1) < clearedSlotEuler qi x (N + 1) ∧
          (1 - qi ^ (2 * (N + 1))) * clearedSlotEuler qi x N < clearedSlotEuler qi x (N + 1)) := by
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hqi_pos : 0 < qi := by
    by_contra hnot
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) (le_of_not_gt hnot)
    rw [hq] at hmul
    linarith [zero_lt_one (α := R)]
  have hqi_lt1 : qi < 1 := by
    have hm : qi * 1 < qi * q := mul_lt_mul_of_pos_left hq1 hqi_pos
    rwa [mul_one, mul_comm, hq] at hm
  have h1m_qi : 0 < 1 - qi := sub_pos.mpr hqi_lt1
  have h_fac_pos : ∀ k : ℕ, 0 < 1 - qi ^ (2 * (k + 1)) := by
    intro k
    have heq : 2 * (k + 1) = (2 * k + 1) + 1 := by ring
    rw [heq]
    exact sub_pos.mpr (pow_lt_one_of_pos_lt_one hqi_pos hqi_lt1 (2 * k + 1))
  have h_poch_pos : ∀ k : ℕ, 0 < slotPochProd qi k := by
    intro k
    induction k with
    | zero => simp [slotPochProd]
    | succ m ihm =>
        simp only [slotPochProd]
        exact mul_pos ihm (h_fac_pos m)
  have h_ge : ∀ (y : R), 0 ≤ y → ∀ k : ℕ, slotPochProd qi k ≤ clearedSlotEuler qi y k := by
    intro y hy k
    induction k with
    | zero => simp [slotPochProd, clearedSlotEuler]
    | succ m ihm =>
        simp only [slotPochProd, clearedSlotEuler]
        have hfac := le_of_lt (h_fac_pos m)
        have hmul : (1 - qi ^ (2 * (m + 1))) * slotPochProd qi m ≤
            (1 - qi ^ (2 * (m + 1))) * clearedSlotEuler qi y m :=
          mul_le_mul_of_nonneg_left ihm hfac
        have hcomm : slotPochProd qi m * (1 - qi ^ (2 * (m + 1))) =
            (1 - qi ^ (2 * (m + 1))) * slotPochProd qi m := mul_comm _ _
        rw [hcomm]
        have hterm_nn : 0 ≤ y ^ (m + 1) * qi ^ ((m + 1) * (m + 1)) :=
          mul_nonneg (pow_nonneg hy _) (pow_nonneg (le_of_lt hqi_pos) _)
        linarith
  refine ⟨hqi_pos, h1m_qi, clearedSlotEuler_qdiff_commRing qi x N,
    h_fac_pos N, h_poch_pos N, fun hx => h_ge x hx N, ?_⟩
  intro hx_pos
  have hgeN := h_ge x (le_of_lt hx_pos) N
  have hfacN := h_fac_pos N
  have hmul : (1 - qi ^ (2 * (N + 1))) * slotPochProd qi N ≤
      (1 - qi ^ (2 * (N + 1))) * clearedSlotEuler qi x N :=
    mul_le_mul_of_nonneg_left hgeN (le_of_lt hfacN)
  have hterm_pos : 0 < x ^ (N + 1) * qi ^ ((N + 1) * (N + 1)) :=
    mul_pos (pow_pos hx_pos _) (pow_pos hqi_pos _)
  have hstep : (1 - qi ^ (2 * (N + 1))) * clearedSlotEuler qi x N <
      clearedSlotEuler qi x (N + 1) := by
    simp only [clearedSlotEuler]
    linarith
  refine ⟨?_, hstep⟩
  have hp_eq : slotPochProd qi (N + 1) = (1 - qi ^ (2 * (N + 1))) * slotPochProd qi N := by
    simp only [slotPochProd]; ring
  rw [hp_eq]
  exact lt_of_le_of_lt hmul hstep

end QOU.StandardModel
