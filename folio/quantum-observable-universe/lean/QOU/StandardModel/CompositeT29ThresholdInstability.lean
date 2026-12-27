/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic
import QOU.Observations.InhomogeneousLeptonLoopResolvent

set_option autoImplicit false

/-!
# Dynamical 3-Body Threshold & Resolvent-Cut Audit of Composite `T(2,9) → 3 × T(2,3)` in `H₂(q)` / `H₃(q)`

Option 3B backup formalization for Open Gap 3 (bean `qou-618l`, companion to `qou-x4qm` / `qou-xtcl`
and `QOU.Observations.InhomogeneousLeptonLoopResolvent`).

Every declaration in this module is stated over generic commutative rings (`[CommRing R]`),
arbitrary associative `R`-algebras (`[Ring A] [Algebra R A]`), generic fields (`[Field K]`), or
generic ordered fields (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`) per `AGENTS.md §7c`
(zero `ℝ`, zero empirical literals, zero `sorry`, zero custom axioms).

## Main Results

1. **Arithmetic & Topological 3-Body Selection Rules on Bring's Genus-`≤ 4` Window (`{3, 5, 7, 9}`):**
   - `admissibleOddTorusSet_eq`: Seifert's genus bound `g(T_{2,n}) = (n - 1)/2 ≤ 4` on non-trivial
     odd windings `n ≥ 3` selects `{3, 5, 7, 9}`.
   - `torusLink_component_dichotomy` & `no_two_odd_winding_split`: even `n` gives 2-component torus
     links (`gcd(2, n) = 2`, e.g. the Hopf link `T(2,2)`), odd `n` gives single-component torus
     knots (`gcd(2, n) = 1`), and **no** odd `n` splits as `n = n₁ + n₂` into two odd windings.
   - `three_odd_knot_threshold_nine` & `threeOddKnotChannels_bring_window`: any 3-body split
     `n = n₁ + n₂ + n₃` into non-trivial odd torus knots (`nᵢ ≥ 3` odd) satisfies `9 ≤ n`; hence
     `n ∈ {3, 5, 7}` have **empty** 3-knot decay channels, while `n = 9` uniquely reaches the
     threshold via the **unique** channel `(3, 3, 3)` (`seifertGenus_t29_exceeds_three_t23` shows
     Seifert genus is strictly super-additive: `g(T_{2,9}) = 4 > 3 = 3 g(T_{2,3})`).

2. **Universal Hecke Power Reduction, Renormalized Cubic Generator, & Pairwise Bézout Coprimality:**
   - `hecke_pow_succ_eq_continuant`: in *any* associative `R`-algebra (`[CommRing R] [Ring A]
     [Algebra R A]`), any `s ∈ A` obeying `s² = h s + 1` satisfies `s^{n+1} = f_{n+1}(h) s + f_n(h)`
     for all `n : ℕ`.
   - `hecke_pow3_quadratic_and_pow9_fission`: the trefoil generator `Σ := s³` itself obeys the
     renormalized quadratic Hecke law `Σ² = h₃ Σ + 1` with `h₃ = h(h² + 3)`, yielding the **exact
     operator fission split**
     `s⁹ = P₆(h) s³ + h(h² + 3) · 1`, where `P₆(h) = h⁶ + 6h⁴ + 9h² + 1 = h₃² + 1`.
   - `heckeCont_harmonic_and_pairwise_bezout` & `heckeCont_generation_coprime_and_t29_dvd`: over
     every `[CommRing R]`, `{f₃(h), f₅(h), f₇(h)}` are **pairwise Bézout coprime**, while
     `f₃(h) ∣ f₉(h)` and `f₂(h) ∣ f₈(h)`.
   - `r21b_odd_trace_eq_diff` & `tauD3_sigma1_odd_eq_tauTorusOdd`: instantiates the universal
     reduction on `H₃(q)`'s `2 × 2` `(2,1)` hook representation (`χ_{(2,1)}(σ₁^{2m+1}) = q^{2m+1} - q^{-(2m+1)}`)
     and proves exact agreement between `H₃(q)` and `H₂(q)` Convention-D Markov traces, connecting
     directly to `InhomogeneousLoopResolvent.eval_eq_wAlg_of_vol_zero` on zero-volume torus knots.

3. **Exact Two-Arm Sign Dichotomy for `Q₃(q) = E(T_{2,9}; q) - 3 E(T_{2,3}; q)` (`q > 1`):**
   - **Arm A — Unsubtracted Total Trace / Continuant / Toroidal Resolvent Crossover:**
     * `continuant_and_chebyshev_threshold_iff`: `3 f₃(h) < f₉(h) ↔ 2 < h⁶ + 6h⁴ + 9h²` and
       `3(q³ + q⁻³) < q⁹ + q⁻⁹ ↔ 6 < (q³ + q⁻³)²`.
     * `continuant_subadditive_on_low_q` & `tauTorusOdd_subadditive_on_low_q`: for `1 < q ≤ 6/5`
       (continuant/Chebyshev) and `1 < q ≤ 8/7` (Convention-D Markov trace and toroidal
       `InhomogeneousLoopResolvent`, both strictly containing the `q ≈ 1.11` substrate regime),
       unsubtracted traces satisfy `E(T_{2,9}; q) < 3 E(T_{2,3}; q)` (**kinematically closed**),
       crossing into `E(T_{2,9}; q) > 3 E(T_{2,3}; q)` for `4/3 ≤ q`.
   - **Arm B — Universal Super-Additivity of Subtracted / Hook / Quantum-Integer Functionals:**
     For **every** `q > 1` in any ordered field:
     * `hook21_t29_strict_superadditive`: `χ_{(2,1)}(σ₁⁹) - 3 χ_{(2,1)}(σ₁³) = (q³ - q⁻³)³ > 0`.
     * `qIntBal_t29_strict_superadditive`: `[9]_q - 3 [3]_q = (q - q⁻¹)² [3]_q³ > 0`.
     * `deltaContinuant_t29_strict_superadditive`: `(f₉(h) - 1) - 3(f₃(h) - 1) = h²(h⁶ + 7h⁴ + 15h² + 7) > 0`.
     * `deltaTauTorus_t29_strict_superadditive`: `(τ_D(σ₁⁹) - 1/2) - 3(τ_D(σ₁³) - 1/2) > 0` via an
       exact `(q - 1)²` Taylor-positivity factorization over `q⁷(q² + 1)²`.

4. **Self-Energy Resolvent Second-Sheet Pole Shift & Rule-13a Conditional Exclusion Carrier:**
   - `resolvent_stable_below_three_knot_threshold` vs `resolvent_second_sheet_above_threshold`:
     vanishing 3-knot absorptive width keeps `n ∈ {3, 5, 7}` on the real energy axis, whereas any
     open channel `Q₃ > 0` with nonzero coupling `g₃ ≠ 0` eliminates all real-axis poles and shifts
     the `n = 9` pole strictly into the lower half-plane (`z_im = -Γ₉ / 2 < 0`).
   - `CompositeT29DecayExclusionHypothesis` (Rule 13a, **zero instances**): isolates the open
     physical mass-map / Fock-space compositeness bridge required to upgrade 3-body instability into
     exclusion of a 4th fundamental chiral generation.

-- Ref: [leitner2026] beans qou-618l, qou-x4qm, qou-xtcl, qou-91w7
-- Ref: [murasugi1958] K. Murasugi, Osaka Math. J. 10 (1958) 181–189 (alternating crossing number)
-- Ref: [geckpfeiffer2000] M. Geck, G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras
-/

namespace QOU.StandardModel.CompositeT29ThresholdInstability

open Matrix
open QOU.QBeta.WeightSpaceMarkov
open QOU.QBeta.E0WeightCandidates
open QOU.Observations.ElectronUnitSplit
open QOU.Observations.InhomogeneousLeptonLoopResolvent

/-! ## Section 1: Arithmetic & Topological Selection Rules on Bring's Genus-`≤ 4` Window -/

section ArithmeticSelectionRules

/-- Seifert genus `g(T_{2,n}) = (n - 1) / 2` of an odd two-strand torus knot `T(2,n)`. -/
def seifertGenusT2 (n : ℕ) : ℕ := (n - 1) / 2

/-- Link component count `gcd(2, n)` of the two-strand torus closure `T(2, n) = σ₀ⁿ̂`. -/
def torusLinkComponentsT2 (n : ℕ) : ℕ := Nat.gcd 2 n

/-- Non-trivial odd torus-knot windings `n ≥ 3` embedding in Bring's genus-`4` curve `Σ₄`. -/
def admissibleOddTorusSet : Finset ℕ :=
  (Finset.Icc 3 11).filter (fun n => n % 2 = 1 ∧ seifertGenusT2 n ≤ 4)

/-- Finite 3-body odd-knot decay channel set `{(n₁, n₂, n₃) | nᵢ ≥ 3 odd, n₁ + n₂ + n₃ = n}`. -/
def threeOddKnotChannels (n : ℕ) : Finset ((ℕ × ℕ) × ℕ) :=
  ((Finset.Icc 3 9 ×ˢ Finset.Icc 3 9) ×ˢ Finset.Icc 3 9).filter
    (fun t => t.1.1 % 2 = 1 ∧ t.1.2 % 2 = 1 ∧ t.2 % 2 = 1 ∧ t.1.1 + t.1.2 + t.2 = n)

/-- Bring's genus-`≤ 4` bound admits exactly the four non-trivial odd windings `{3, 5, 7, 9}`. -/
theorem admissibleOddTorusSet_eq :
    admissibleOddTorusSet = {3, 5, 7, 9} ∧ admissibleOddTorusSet.card = 4 := by
  decide

/-- **Link-component parity dichotomy:** odd `n` closes to a 1-component knot (`gcd(2, n) = 1`),
whereas even `n` closes to a 2-component link (`gcd(2, n) = 2`, e.g. Hopf link `T(2,2)`). -/
theorem torusLink_component_dichotomy (n : ℕ) :
    (n % 2 = 1 → torusLinkComponentsT2 n = 1) ∧
    (n % 2 = 0 → torusLinkComponentsT2 n = 2) := by
  refine ⟨?_, ?_⟩ <;> intro h <;> rw [torusLinkComponentsT2, Nat.gcd_rec 2 n, h] <;> decide

/-- **Parity exclusion of 2-body odd-knot splits:** no odd winding `n` can split additively into
two odd windings `n₁ + n₂ = n`. -/
theorem no_two_odd_winding_split {n n₁ n₂ : ℕ}
    (hn : n % 2 = 1) (h1 : n₁ % 2 = 1) (h2 : n₂ % 2 = 1) :
    n₁ + n₂ ≠ n := by
  omega

/-- **Universal 3-odd-knot threshold (`3 + 3 + 3 = 9`):** for *any* non-trivial constituents
`n₁, n₂, n₃ ≥ 3` with `n₁ + n₂ + n₃ = n`, we have `9 ≤ n` (forbidding `n ∈ {3, 5, 7}`), and
equality `n = 9` holds if and only if `(n₁, n₂, n₃) = (3, 3, 3)`. -/
theorem three_odd_knot_threshold_nine {n n₁ n₂ n₃ : ℕ}
    (h1 : 3 ≤ n₁) (h2 : 3 ≤ n₂) (h3 : 3 ≤ n₃) (hsum : n₁ + n₂ + n₃ = n) :
    9 ≤ n ∧ n ≠ 3 ∧ n ≠ 5 ∧ n ≠ 7 ∧ (n = 9 ↔ (n₁ = 3 ∧ n₂ = 3 ∧ n₃ = 3)) := by
  omega

/-- **Signed fermion–antifermion crossing-budget barrier:** even under signed writhe conservation
`n₁ - n₂ + n₃ = n` (with an antifermion carrying negative writhe `-n₂`, `nᵢ ≥ 3`), total minimal
crossing number satisfies both `9 ≤ n₁ + n₂ + n₃` (exceeding `n` for `n < 9`) and `n + 6 ≤ n₁ + n₂ + n₃`. -/
theorem signed_three_knot_crossing_budget {n n₁ n₂ n₃ : ℕ}
    (h1 : 3 ≤ n₁) (h2 : 3 ≤ n₂) (h3 : 3 ≤ n₃)
    (hsigned : (n₁ : ℤ) - (n₂ : ℤ) + (n₃ : ℤ) = (n : ℤ)) (hn : n < 9) :
    9 ≤ n₁ + n₂ + n₃ ∧ n < n₁ + n₂ + n₃ ∧ n + 6 ≤ n₁ + n₂ + n₃ := by
  refine ⟨by omega, by omega, by omega⟩

/-- **Exact 3-knot channel census across `{3, 5, 7, 9}`:** `n = 3, 5, 7` have zero channels,
while `n = 9` has the unique channel `((3, 3), 3)`. -/
theorem threeOddKnotChannels_bring_window :
    threeOddKnotChannels 3 = ∅ ∧
    threeOddKnotChannels 5 = ∅ ∧
    threeOddKnotChannels 7 = ∅ ∧
    threeOddKnotChannels 9 = {((3, 3), 3)} ∧
    (threeOddKnotChannels 9).card = 1 := by
  decide

/-- **Topological Seifert-genus super-additivity:** `g(T_{2,9}) = 4 > 3 = 3 g(T_{2,3})`. -/
theorem seifertGenus_t29_exceeds_three_t23 :
    seifertGenusT2 3 = 1 ∧
    seifertGenusT2 9 = 4 ∧
    3 * seifertGenusT2 3 < seifertGenusT2 9 := by
  decide

end ArithmeticSelectionRules

/-! ## Section 2: Universal Hecke Power Reduction, Cubic Fission Split, & `H₃(q)` Bridge -/

section GenericHeckeReduction

/-- Morgan–Voyce / Fibonacci-polynomial continuant `f_n(h)` governing `s^{n+1} = f_{n+1}(h) s + f_n(h)`
for any quadratic Hecke generator `s² = h s + 1`. -/
def heckeCont {R : Type*} [CommRing R] (h : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => h * heckeCont h (n + 1) + heckeCont h n

/-- Degree-6 harmonic cofactor `P₆(h) = h⁶ + 6h⁴ + 9h² + 1` in `f₉(h) = f₃(h) P₆(h)`. -/
def harmonicCofactorP6 {R : Type*} [CommRing R] (h : R) : R :=
  h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 + 1

/-- Renormalized cubic Hecke parameter `h₃(h) = h(h² + 3)` governing `(s³)² = h₃(h) s³ + 1`. -/
def cubicHeckeParam {R : Type*} [CommRing R] (h : R) : R :=
  h * (h ^ 2 + 3)

/-- **Exact harmonic factorization `f₉ = f₃ P₆` and pairwise Bézout identities on `{f₃, f₅, f₇}`**
over any `[CommRing R]`. -/
theorem heckeCont_harmonic_and_pairwise_bezout {R : Type*} [CommRing R] (h : R) :
    heckeCont h 2 = h ∧
    heckeCont h 3 = h ^ 2 + 1 ∧
    heckeCont h 5 = h ^ 4 + 3 * h ^ 2 + 1 ∧
    heckeCont h 7 = h ^ 6 + 5 * h ^ 4 + 6 * h ^ 2 + 1 ∧
    heckeCont h 9 = heckeCont h 3 * harmonicCofactorP6 h ∧
    heckeCont h 8 = heckeCont h 2 * (h ^ 6 + 6 * h ^ 4 + 10 * h ^ 2 + 4) ∧
    harmonicCofactorP6 h = cubicHeckeParam h ^ 2 + 1 ∧
    heckeCont h 3 * (h ^ 2 + 2) - heckeCont h 5 = 1 ∧
    heckeCont h 3 * (h ^ 4 + 4 * h ^ 2 + 2) - heckeCont h 7 = 1 ∧
    heckeCont h 5 * (h ^ 4 + 4 * h ^ 2 + 3) - heckeCont h 7 * (h ^ 2 + 2) = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [heckeCont, harmonicCofactorP6, cubicHeckeParam] <;> ring

/-- **Pairwise `IsCoprime` for `{f₃, f₅, f₇}` vs divisibility `f₃ ∣ f₉` over any `[CommRing R]`.** -/
theorem heckeCont_generation_coprime_and_t29_dvd {R : Type*} [CommRing R] (h : R) :
    IsCoprime (heckeCont h 3) (heckeCont h 5) ∧
    IsCoprime (heckeCont h 3) (heckeCont h 7) ∧
    IsCoprime (heckeCont h 5) (heckeCont h 7) ∧
    heckeCont h 3 ∣ heckeCont h 9 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact ⟨h ^ 2 + 2, -1, by simp only [heckeCont]; ring⟩
  · exact ⟨h ^ 4 + 4 * h ^ 2 + 2, -1, by simp only [heckeCont]; ring⟩
  · exact ⟨h ^ 4 + 4 * h ^ 2 + 3, -(h ^ 2 + 2), by simp only [heckeCont]; ring⟩
  · exact ⟨harmonicCofactorP6 h, (heckeCont_harmonic_and_pairwise_bezout h).2.2.2.2.1⟩

/-- **Universal Hecke power reduction** in any associative `R`-algebra (`A` not assumed commutative):
if `s² = h · s + 1`, then `s^{n+1} = f_{n+1}(h) · s + f_n(h) · 1` for every `n : ℕ`. -/
theorem hecke_pow_succ_eq_continuant {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (h : R) (s : A) (hs : s ^ 2 = algebraMap R A h * s + 1) (n : ℕ) :
    s ^ (n + 1) =
      algebraMap R A (heckeCont h (n + 1)) * s + algebraMap R A (heckeCont h n) := by
  induction n with
  | zero =>
      simp [heckeCont]
  | succ k ih =>
      have hrec : algebraMap R A (heckeCont h (k + 2)) =
          algebraMap R A (heckeCont h (k + 1)) * algebraMap R A h +
            algebraMap R A (heckeCont h k) := by
        simp only [heckeCont]
        rw [mul_comm h (heckeCont h (k + 1))]
        simp only [map_add, map_mul]
      calc
        s ^ (k + 2) = s ^ (k + 1) * s := pow_succ s (k + 1)
        _ = (algebraMap R A (heckeCont h (k + 1)) * s + algebraMap R A (heckeCont h k)) * s := by
            rw [ih]
        _ = algebraMap R A (heckeCont h (k + 1)) * s ^ 2 +
              algebraMap R A (heckeCont h k) * s := by
            rw [add_mul, mul_assoc, ← sq]
        _ = algebraMap R A (heckeCont h (k + 1)) * (algebraMap R A h * s + 1) +
              algebraMap R A (heckeCont h k) * s := by
            rw [hs]
        _ = (algebraMap R A (heckeCont h (k + 1)) * algebraMap R A h +
              algebraMap R A (heckeCont h k)) * s +
              algebraMap R A (heckeCont h (k + 1)) := by
            rw [mul_add, mul_one, ← mul_assoc, add_right_comm, ← add_mul]
        _ = algebraMap R A (heckeCont h (k + 2)) * s + algebraMap R A (heckeCont h (k + 1)) := by
            rw [hrec]

/-- **Renormalized cubic Hecke law & exact `T(2,9)` operator fission split:** in any associative
`R`-algebra where `s² = h s + 1`:
1. `(s³)² = h₃(h) s³ + 1` (`s³` obeys its own quadratic Hecke relation with `h₃ = h(h² + 3)`), and
2. `s⁹ = P₆(h) s³ + h₃(h) · 1` (exact decomposition into descended `s³` harmonic + scalar transient). -/
theorem hecke_pow3_quadratic_and_pow9_fission {R : Type*} [CommRing R] {A : Type*} [Ring A]
    [Algebra R A] (h : R) (s : A) (hs : s ^ 2 = algebraMap R A h * s + 1) :
    (s ^ 3) ^ 2 = algebraMap R A (cubicHeckeParam h) * (s ^ 3) + 1 ∧
    s ^ 9 = algebraMap R A (harmonicCofactorP6 h) * (s ^ 3) + algebraMap R A (cubicHeckeParam h) := by
  have hp3 := hecke_pow_succ_eq_continuant h s hs 2
  have hp6 := hecke_pow_succ_eq_continuant h s hs 5
  have hp9 := hecke_pow_succ_eq_continuant h s hs 8
  have hc61 : heckeCont h 6 = cubicHeckeParam h * heckeCont h 3 := by
    simp only [heckeCont, cubicHeckeParam]; ring
  have hc60 : heckeCont h 5 = cubicHeckeParam h * heckeCont h 2 + 1 := by
    simp only [heckeCont, cubicHeckeParam]; ring
  have hc91 : heckeCont h 9 = harmonicCofactorP6 h * heckeCont h 3 := by
    simp only [heckeCont, harmonicCofactorP6]; ring
  have hc90 : heckeCont h 8 = harmonicCofactorP6 h * heckeCont h 2 + cubicHeckeParam h := by
    simp only [heckeCont, harmonicCofactorP6, cubicHeckeParam]; ring
  refine ⟨?_, ?_⟩
  · calc
      (s ^ 3) ^ 2 = s ^ 6 := by rw [← pow_mul]
      _ = algebraMap R A (heckeCont h 6) * s + algebraMap R A (heckeCont h 5) := hp6
      _ = algebraMap R A (cubicHeckeParam h * heckeCont h 3) * s +
            algebraMap R A (cubicHeckeParam h * heckeCont h 2 + 1) := by rw [hc61, hc60]
      _ = algebraMap R A (cubicHeckeParam h) *
            (algebraMap R A (heckeCont h 3) * s + algebraMap R A (heckeCont h 2)) + 1 := by
          simp only [map_add, map_mul, map_one]
          rw [mul_add, mul_assoc, add_assoc]
      _ = algebraMap R A (cubicHeckeParam h) * (s ^ 3) + 1 := by rw [← hp3]
  · calc
      s ^ 9 = algebraMap R A (heckeCont h 9) * s + algebraMap R A (heckeCont h 8) := hp9
      _ = algebraMap R A (harmonicCofactorP6 h * heckeCont h 3) * s +
            algebraMap R A (harmonicCofactorP6 h * heckeCont h 2 + cubicHeckeParam h) := by
          rw [hc91, hc90]
      _ = algebraMap R A (harmonicCofactorP6 h) *
            (algebraMap R A (heckeCont h 3) * s + algebraMap R A (heckeCont h 2)) +
            algebraMap R A (cubicHeckeParam h) := by
          simp only [map_add, map_mul]
          rw [mul_add, mul_assoc, add_assoc]
      _ = algebraMap R A (harmonicCofactorP6 h) * (s ^ 3) + algebraMap R A (cubicHeckeParam h) := by
          rw [← hp3]

end GenericHeckeReduction

/-! ## Section 3: Exact `H₃(q)` / `H₂(q)` Trace Identities & Binet Formulas Over `[Field K]` -/

section RingTraceIdentities

/-! ### Ring forms of the trace identities

Over a commutative ring, with `q⁻¹` read as `Ring.inverse q` and `≠ 0` as `IsUnit`.  The field
forms below are corollaries through the bridges `tauTorusOdd_eq_R` and `qIntBal_eq_R`. -/

variable {K : Type*} [CommRing K]

/-- `tauTorusOdd` over a commutative ring. -/
noncomputable def tauTorusOddR (q : K) (m : ℕ) : K :=
  q ^ (2 * m + 1) -
    (q ^ (2 * m + 1) + Ring.inverse q ^ (2 * m + 1)) * Ring.inverse ((q + Ring.inverse q) ^ 2)

/-- `qIntBal` over a commutative ring. -/
noncomputable def qIntBalR (q : K) (n : ℕ) : K :=
  (q ^ n - Ring.inverse q ^ n) * Ring.inverse (q - Ring.inverse q)

theorem isUnit_q_add_inverse_sq (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    IsUnit ((q + Ring.inverse q) ^ 2) :=
  (isUnit_q_add_inverse q hq hq2).pow 2

/-- Binet formula for the continuant over a commutative ring with unit `q`. -/
theorem heckeCont_binet_odd_evenR (q : K) (hq : IsUnit q) (m : ℕ) :
    heckeCont (q - Ring.inverse q) (2 * m + 1) * (q + Ring.inverse q) =
        q ^ (2 * m + 1) + Ring.inverse q ^ (2 * m + 1) ∧
    heckeCont (q - Ring.inverse q) (2 * m) * (q + Ring.inverse q) =
        q ^ (2 * m) - Ring.inverse q ^ (2 * m) := by
  have e := Ring.mul_inverse_cancel q hq
  induction m with
  | zero => simp [heckeCont]
  | succ k ih =>
      have h2k2 : 2 * (k + 1) = 2 * k + 2 := by omega
      have h2k3 : 2 * (k + 1) + 1 = 2 * k + 3 := by omega
      have heven : heckeCont (q - Ring.inverse q) (2 * k + 2) * (q + Ring.inverse q) =
          q ^ (2 * k + 2) - Ring.inverse q ^ (2 * k + 2) := by
        calc
          heckeCont (q - Ring.inverse q) (2 * k + 2) * (q + Ring.inverse q)
              = (q - Ring.inverse q) * (heckeCont (q - Ring.inverse q) (2 * k + 1) *
                    (q + Ring.inverse q)) +
                  heckeCont (q - Ring.inverse q) (2 * k) * (q + Ring.inverse q) := by
                simp only [heckeCont]; ring
          _ = (q - Ring.inverse q) * (q ^ (2 * k + 1) + Ring.inverse q ^ (2 * k + 1)) +
                (q ^ (2 * k) - Ring.inverse q ^ (2 * k)) := by rw [ih.1, ih.2]
          _ = q ^ (2 * k + 2) - Ring.inverse q ^ (2 * k + 2) := by
                simp only [pow_add, pow_one]
                linear_combination (Ring.inverse q ^ (2 * k) - q ^ (2 * k)) * e
      refine ⟨?_, ?_⟩
      · rw [h2k3]
        calc
          heckeCont (q - Ring.inverse q) (2 * k + 3) * (q + Ring.inverse q)
              = (q - Ring.inverse q) * (heckeCont (q - Ring.inverse q) (2 * k + 2) *
                    (q + Ring.inverse q)) +
                  heckeCont (q - Ring.inverse q) (2 * k + 1) * (q + Ring.inverse q) := by
                simp only [heckeCont]; ring
          _ = (q - Ring.inverse q) * (q ^ (2 * k + 2) - Ring.inverse q ^ (2 * k + 2)) +
                (q ^ (2 * k + 1) + Ring.inverse q ^ (2 * k + 1)) := by rw [heven, ih.1]
          _ = q ^ (2 * k + 3) + Ring.inverse q ^ (2 * k + 3) := by
                simp only [pow_add, pow_one]
                linear_combination
                  (-(Ring.inverse q ^ (2 * k)) * Ring.inverse q - q ^ (2 * k) * q) * e
      · rwa [h2k2]

/-- `(r21bR q)^{n+1} = f_{n+1}(q - q⁻¹) • r21bR q + f_n(q - q⁻¹) • 1` over a commutative ring. -/
theorem r21bR_pow_succ_eq_continuant (q : K) (hq : IsUnit q) (n : ℕ) :
    (r21bR q) ^ (n + 1) =
      heckeCont (q - Ring.inverse q) (n + 1) • r21bR q +
        heckeCont (q - Ring.inverse q) n • (1 : _) := by
  have hs : (r21bR q) ^ 2 = algebraMap K _ (q - Ring.inverse q) * r21bR q + 1 := by
    rw [sq, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul]
    exact hecke_r21bR q hq
  simpa [Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul] using
    hecke_pow_succ_eq_continuant (q - Ring.inverse q) (r21bR q) hs n

/-- `tr((r21bR q)^{2m+1}) = q^{2m+1} - q^{-(2m+1)}` for units `q`, `q² + 1`. -/
theorem r21bR_odd_trace_eq_diff (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) (m : ℕ) :
    ((r21bR q) ^ (2 * m + 1)).trace = q ^ (2 * m + 1) - Ring.inverse q ^ (2 * m + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have hs := isUnit_q_add_inverse q hq hq2
  rw [r21bR_pow_succ_eq_continuant q hq (2 * m)]
  have htr : (heckeCont (q - Ring.inverse q) (2 * m + 1) • r21bR q +
      heckeCont (q - Ring.inverse q) (2 * m) • (1 : _)).trace =
      heckeCont (q - Ring.inverse q) (2 * m + 1) * (q - Ring.inverse q) +
        2 * heckeCont (q - Ring.inverse q) (2 * m) := by
    simp [r21bR, Matrix.trace_fin_two]
    ring
  rw [htr]
  have hb := heckeCont_binet_odd_evenR q hq m
  apply hs.mul_right_cancel
  calc
    (heckeCont (q - Ring.inverse q) (2 * m + 1) * (q - Ring.inverse q) +
        2 * heckeCont (q - Ring.inverse q) (2 * m)) * (q + Ring.inverse q)
        = (heckeCont (q - Ring.inverse q) (2 * m + 1) * (q + Ring.inverse q)) *
              (q - Ring.inverse q) +
            2 * (heckeCont (q - Ring.inverse q) (2 * m) * (q + Ring.inverse q)) := by ring
    _ = (q ^ (2 * m + 1) + Ring.inverse q ^ (2 * m + 1)) * (q - Ring.inverse q) +
          2 * (q ^ (2 * m) - Ring.inverse q ^ (2 * m)) := by rw [hb.1, hb.2]
    _ = (q ^ (2 * m + 1) - Ring.inverse q ^ (2 * m + 1)) * (q + Ring.inverse q) := by
          simp only [pow_add, pow_one]
          linear_combination (2 * (Ring.inverse q ^ (2 * m) - q ^ (2 * m))) * e

private theorem tauD3R_sigma1_odd_aux1 (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (m : ℕ) : tauD3R q (q ^ (2 * m + 1)) ((r21bR q) ^ (2 * m + 1)) = tauTorusOddR q m := by
  unfold tauD3R y3R y21R tauTorusOddR
  rw [r21bR_odd_trace_eq_diff q hq hq2 m]
  ring

private theorem tauD3R_sigma1_odd_aux2 (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (m : ℕ) :
    y2R q * q ^ (2 * m + 1) + y11R q * (-(Ring.inverse q) ^ (2 * m + 1)) =
      tauTorusOddR q m := by
  have hY : y11R q = Ring.inverse ((q + Ring.inverse q) ^ 2) := by
    unfold y11R
    rw [← Ring.inverse_pow]
    exact (y21R_closed q hq hq2).symm
  unfold y2R tauTorusOddR
  rw [hY]
  ring

private theorem tauD3R_sigma1_odd_aux3 (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (m : ℕ) :
    heckeCont (q - Ring.inverse q) (2 * m + 1) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) +
        heckeCont (q - Ring.inverse q) (2 * m) = tauTorusOddR q m := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ hq2
  have hs := isUnit_q_add_inverse q hq hq2
  have eV := Ring.mul_inverse_cancel _ hs
  have hb := heckeCont_binet_odd_evenR q hq m
  have hT : Ring.inverse ((q + Ring.inverse q) ^ 2) = Ring.inverse (q + Ring.inverse q) ^ 2 :=
    (Ring.inverse_pow _ _).symm
  unfold tauTorusOddR
  rw [hT]
  apply hs.mul_right_cancel
  generalize heckeCont (q - Ring.inverse q) (2 * m + 1) = Ho at hb ⊢
  generalize heckeCont (q - Ring.inverse q) (2 * m) = He at hb ⊢
  obtain ⟨h1, h2⟩ := hb
  simp only [pow_add, pow_one] at h1 h2 ⊢
  generalize q ^ (2 * m) = a at h1 h2 ⊢
  generalize Ring.inverse q ^ (2 * m) = b at h1 h2 ⊢
  linear_combination q ^ 3 * Ring.inverse (q ^ 2 + 1) * h1 + h2 + ((a * q + b * Ring.inverse q) * Ring.inverse (q + Ring.inverse q) + (a * q + b * Ring.inverse q) * q * Ring.inverse (q ^ 2 + 1)) * eV +
    (-a + b - (a * q + b * Ring.inverse q) * Ring.inverse (q + Ring.inverse q) * Ring.inverse (q ^ 2 + 1)) * e + ((a * q + b * Ring.inverse q) * q - (a * q + b * Ring.inverse q) * Ring.inverse (q + Ring.inverse q)) * e2

/-- `H₃ ↔ H₂` Convention-D trace agreement on odd powers, over a commutative ring. -/
theorem tauD3R_sigma1_odd_eq_tauTorusOddR (q : K) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (m : ℕ) :
    tauD3R q (q ^ (2 * m + 1)) ((r21bR q) ^ (2 * m + 1)) = tauTorusOddR q m ∧
    y2R q * q ^ (2 * m + 1) + y11R q * (-(Ring.inverse q) ^ (2 * m + 1)) = tauTorusOddR q m ∧
    heckeCont (q - Ring.inverse q) (2 * m + 1) * (q ^ 3 * Ring.inverse (q ^ 2 + 1)) +
        heckeCont (q - Ring.inverse q) (2 * m) = tauTorusOddR q m :=
  ⟨tauD3R_sigma1_odd_aux1 q hq hq2 m, tauD3R_sigma1_odd_aux2 q hq hq2 m,
    tauD3R_sigma1_odd_aux3 q hq hq2 m⟩

/-- Classical `q = 1` value `tauTorusOddR 1 m = ⅟2`. -/
theorem tauTorusOddR_at_one [Invertible (2 : K)] (m : ℕ) :
    tauTorusOddR (1 : K) m = ⅟2 := by
  have e2 : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  have h4 : ((1 : K) + 1) ^ 2 * (⅟2 * ⅟2) = 1 := by linear_combination (2 * ⅟(2 : K) + 1) * e2
  have hinv : Ring.inverse (((1 : K) + 1) ^ 2) = ⅟2 * ⅟2 :=
    Ring.inverse_unit ⟨_, _, h4, by rw [mul_comm]; exact h4⟩
  unfold tauTorusOddR
  rw [Ring.inverse_one, hinv]
  simp only [one_pow]
  linear_combination (-1 - ⅟(2 : K)) * e2

/-- Toroidal resolvent bridge over a commutative ring. -/
theorem toroidal_resolvent_t29_excessR {ι : Type*} (R : InhomogeneousLoopResolvent ι K)
    {x3 x9 : ι} (hv3 : R.vol x3 = 0) (hv9 : R.vol x9 = 0) (q : K)
    (hw3 : R.wAlg x3 q = tauTorusOddR q 1 * Ring.inverse (tauElectronR q))
    (hw9 : R.wAlg x9 q = tauTorusOddR q 4 * Ring.inverse (tauElectronR q)) :
    R.evalR x9 q - 3 * R.evalR x3 q =
      (tauTorusOddR q 4 - 3 * tauTorusOddR q 1) * Ring.inverse (tauElectronR q) := by
  rw [R.evalR_eq_wAlg_of_vol_zero hv9 q, R.evalR_eq_wAlg_of_vol_zero hv3 q, hw9, hw3]
  ring

/-- Positive degree-18 Taylor quotient `Q₁₈(q)` in `(Δτ_D(9) - 3 Δτ_D(3)) = (q - 1)² Q₁₈(q) / (q⁷(q²+1)²)`. -/
def deltaTauQuotientPoly {R : Type*} [CommRing R] (q : R) : R :=
  let t := q - 1
  t ^ 18 + 20 * t ^ 17 + 191 * t ^ 16 + 1158 * t ^ 15 + 4999 * t ^ 14 +
    16336 * t ^ 13 + 41937 * t ^ 12 + 86606 * t ^ 11 + 146078 * t ^ 10 +
    203025 * t ^ 9 + 233329 * t ^ 8 + 221381 * t ^ 7 + 172152 * t ^ 6 +
    108155 * t ^ 5 + 53561 * t ^ 4 + 20055 * t ^ 3 + 5269 * t ^ 2 + 832 * t + 50

/-- Threshold 3-body decay width `Γ₉ = g₃² φ₃ (E₉ - 3 E₃)²` when the `(3,3,3)` channel is open. -/
def threeBodyThresholdWidth {R : Type*} [CommRing R] (g3 φ3 E3 E9 : R) : R :=
  g3 ^ 2 * φ3 * (E9 - 3 * E3) ^ 2

/-- `resolventInvDenomSq` over a commutative ring with `2` invertible. -/
noncomputable def resolventInvDenomSqR [Invertible (2 : K)] (E Δ Γ zRe zIm : K) : K :=
  (zRe - E - Δ) ^ 2 + (zIm + Γ * ⅟2) ^ 2

end RingTraceIdentities

section RingOrderedSignAudit

/-! ### Ordered-ring forms of the sign audit

Over a strictly ordered commutative ring.  Unit hypotheses (`IsUnit q`, `IsUnit (q² + 1)`,
`IsUnit (q - q⁻¹)`) are automatic over an ordered field; numeral bounds are stated cleared
(`7q ≤ 8` for `q ≤ 8/7`, `4 ≤ 3q` for `4/3 ≤ q`, `5q ≤ 6` for `q ≤ 6/5`). -/

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

private theorem inv_pos_lt_one {q : K} (hq : 1 < q) (hu : IsUnit q) :
    0 < Ring.inverse q ∧ Ring.inverse q < 1 := by
  have e := Ring.mul_inverse_cancel q hu
  have hqi := ringInverse_pos_of_pos hu (by linarith)
  refine ⟨hqi, ?_⟩
  nlinarith

private theorem q_sub_inv_pos {q : K} (hq : 1 < q) (hu : IsUnit q) :
    0 < q - Ring.inverse q := by
  have := (inv_pos_lt_one hq hu).2
  linarith

/-- Threshold equivalence for `f₉ - 3 f₃` and `(q⁹ + q⁻⁹) - 3(q³ + q⁻³)`, over an ordered ring. -/
theorem continuant_and_chebyshev_threshold_iffR {q : K} (hq : 1 < q) (hu : IsUnit q) :
    let h := q - Ring.inverse q
    heckeCont h 9 - 3 * heckeCont h 3 = (h ^ 2 + 1) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2) ∧
    (q ^ 9 + Ring.inverse q ^ 9) - 3 * (q ^ 3 + Ring.inverse q ^ 3) =
      (q ^ 3 + Ring.inverse q ^ 3) * ((q ^ 3 + Ring.inverse q ^ 3) ^ 2 - 6) ∧
    (q ^ 3 + Ring.inverse q ^ 3) ^ 2 - 6 = h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2 ∧
    (3 * heckeCont h 3 < heckeCont h 9 ↔ 2 < h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2) ∧
    (3 * (q ^ 3 + Ring.inverse q ^ 3) < q ^ 9 + Ring.inverse q ^ 9 ↔
      6 < (q ^ 3 + Ring.inverse q ^ 3) ^ 2) := by
  intro h
  have e := Ring.mul_inverse_cancel q hu
  have hqi := (inv_pos_lt_one hq hu).1
  have hq0 : 0 < q := by linarith
  have hfac1 : heckeCont h 9 - 3 * heckeCont h 3 =
      (h ^ 2 + 1) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2) := by
    simp only [heckeCont]; ring
  have hfac2 : (q ^ 9 + Ring.inverse q ^ 9) - 3 * (q ^ 3 + Ring.inverse q ^ 3) =
      (q ^ 3 + Ring.inverse q ^ 3) * ((q ^ 3 + Ring.inverse q ^ 3) ^ 2 - 6) := by
    linear_combination (-3 * (q + Ring.inverse q) * (q ^ 2 - q * Ring.inverse q +
      Ring.inverse q ^ 2) * (q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q + 1)) * e
  have hfac3 : (q ^ 3 + Ring.inverse q ^ 3) ^ 2 - 6 = h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2 := by
    simp only [h]
    linear_combination (6 * q ^ 4 - 15 * q ^ 3 * Ring.inverse q +
      22 * q ^ 2 * Ring.inverse q ^ 2 + 9 * q ^ 2 - 15 * q * Ring.inverse q ^ 3 -
      14 * q * Ring.inverse q + 6 * Ring.inverse q ^ 4 + 9 * Ring.inverse q ^ 2 + 4) * e
  have hb3_pos : 0 < h ^ 2 + 1 := by positivity
  have hc3_pos : 0 < q ^ 3 + Ring.inverse q ^ 3 := by positivity
  refine ⟨hfac1, hfac2, hfac3, ?_, ?_⟩
  · constructor
    · intro hlt
      have hpos : 0 < heckeCont h 9 - 3 * heckeCont h 3 := sub_pos.mpr hlt
      rw [hfac1] at hpos
      have hmul := (mul_pos_iff_of_pos_left hb3_pos).mp hpos
      linarith
    · intro hgt
      have hpos : 0 < heckeCont h 9 - 3 * heckeCont h 3 := by
        rw [hfac1]; exact mul_pos hb3_pos (by linarith)
      linarith
  · constructor
    · intro hlt
      have hpos : 0 < (q ^ 9 + Ring.inverse q ^ 9) - 3 * (q ^ 3 + Ring.inverse q ^ 3) :=
        sub_pos.mpr hlt
      rw [hfac2] at hpos
      have hmul := (mul_pos_iff_of_pos_left hc3_pos).mp hpos
      linarith
    · intro hgt
      have hpos : 0 < (q ^ 9 + Ring.inverse q ^ 9) - 3 * (q ^ 3 + Ring.inverse q ^ 3) := by
        rw [hfac2]; exact mul_pos hc3_pos (by linarith)
      linarith

/-- Continuant / Chebyshev crossover over an ordered ring: sub-additive for `1 < q`, `5q ≤ 6`;
super-additive for `4 ≤ 3q`. -/
theorem continuant_sub_vs_super_crossoverR :
    (∀ q : K, 1 < q → 5 * q ≤ 6 → IsUnit q →
      heckeCont (q - Ring.inverse q) 9 < 3 * heckeCont (q - Ring.inverse q) 3 ∧
      q ^ 9 + Ring.inverse q ^ 9 < 3 * (q ^ 3 + Ring.inverse q ^ 3)) ∧
    (∀ q : K, 4 ≤ 3 * q → IsUnit q →
      3 * heckeCont (q - Ring.inverse q) 3 < heckeCont (q - Ring.inverse q) 9 ∧
      3 * (q ^ 3 + Ring.inverse q ^ 3) < q ^ 9 + Ring.inverse q ^ 9) := by
  refine ⟨?_, ?_⟩
  · intro q hq1 hqle hu
    have e := Ring.mul_inverse_cancel q hu
    have hqi := (inv_pos_lt_one hq1 hu).1
    have hh_pos := q_sub_inv_pos hq1 hu
    have hh_le : 30 * (q - Ring.inverse q) ≤ 11 := by
      have hdiff : 11 - 30 * (q - Ring.inverse q) = (6 - 5 * q) * (6 * q + 5) * Ring.inverse q := by
        linear_combination (30 * q - 11) * e
      have h65 : 0 ≤ 6 - 5 * q := by linarith
      have hnn : 0 ≤ 11 - 30 * (q - Ring.inverse q) := by
        rw [hdiff]; exact mul_nonneg (mul_nonneg h65 (by linarith)) hqi.le
      linarith
    set x := (q - Ring.inverse q) ^ 2 with hx
    have hx0 : 0 ≤ x := sq_nonneg _
    have hx_le : 900 * x ≤ 121 := by nlinarith
    have hpoly_lt : (q - Ring.inverse q) ^ 6 + 6 * (q - Ring.inverse q) ^ 4 +
        9 * (q - Ring.inverse q) ^ 2 < 2 := by
      have h6 : (q - Ring.inverse q) ^ 6 = x ^ 3 := by rw [hx]; ring
      have h4 : (q - Ring.inverse q) ^ 4 = x ^ 2 := by rw [hx]; ring
      rw [h6, h4]
      nlinarith [mul_nonneg hx0 hx0, mul_nonneg (mul_nonneg hx0 hx0) hx0]
    have hiff := continuant_and_chebyshev_threshold_iffR hq1 hu
    have hb3_pos : 0 < (q - Ring.inverse q) ^ 2 + 1 := by positivity
    have hc3_pos : 0 < q ^ 3 + Ring.inverse q ^ 3 := by positivity
    have hneg1 : heckeCont (q - Ring.inverse q) 9 - 3 * heckeCont (q - Ring.inverse q) 3 < 0 := by
      rw [hiff.1]
      exact mul_neg_of_pos_of_neg hb3_pos (by linarith)
    have hneg2 : (q ^ 9 + Ring.inverse q ^ 9) - 3 * (q ^ 3 + Ring.inverse q ^ 3) < 0 := by
      rw [hiff.2.1, hiff.2.2.1]
      exact mul_neg_of_pos_of_neg hc3_pos (by linarith)
    exact ⟨by linarith, by linarith⟩
  · intro q hqge hu
    have hq1 : 1 < q := by linarith
    have e := Ring.mul_inverse_cancel q hu
    have hqi := (inv_pos_lt_one hq1 hu).1
    have hh_ge : 7 ≤ 12 * (q - Ring.inverse q) := by
      have hdiff : 12 * (q - Ring.inverse q) - 7 = (3 * q - 4) * (4 * q + 3) * Ring.inverse q := by
        linear_combination (-12 * q + 7) * e
      have h34 : 0 ≤ 3 * q - 4 := by linarith
      have hnn : 0 ≤ 12 * (q - Ring.inverse q) - 7 := by
        rw [hdiff]; exact mul_nonneg (mul_nonneg h34 (by linarith)) hqi.le
      linarith
    have hh2_gt : 1 < 3 * (q - Ring.inverse q) ^ 2 := by nlinarith
    have hpoly_gt : 2 < (q - Ring.inverse q) ^ 6 + 6 * (q - Ring.inverse q) ^ 4 +
        9 * (q - Ring.inverse q) ^ 2 := by
      have : 0 ≤ (q - Ring.inverse q) ^ 6 := by positivity
      have : 0 ≤ (q - Ring.inverse q) ^ 4 := by positivity
      linarith
    have hiff := continuant_and_chebyshev_threshold_iffR hq1 hu
    have h2 : 6 < (q ^ 3 + Ring.inverse q ^ 3) ^ 2 := by linarith [hiff.2.2.1]
    exact ⟨hiff.2.2.2.1.mpr hpoly_gt, hiff.2.2.2.2.mpr h2⟩

private theorem sq_q_add_inv_gt_four {q : K} (hq1 : 1 < q) (hu : IsUnit q) :
    4 < (q + Ring.inverse q) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hu
  have hh := q_sub_inv_pos hq1 hu
  have hid : (q + Ring.inverse q) ^ 2 - 4 = (q - Ring.inverse q) ^ 2 := by
    linear_combination 4 * e
  have : 0 < (q - Ring.inverse q) ^ 2 := by positivity
  linarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem tauTorusOddR_decomp (q : K) :
    tauTorusOddR q 4 - 3 * tauTorusOddR q 1 =
      (q ^ 9 - 3 * q ^ 3) +
        (3 * (q ^ 3 + Ring.inverse q ^ 3) - (q ^ 9 + Ring.inverse q ^ 9)) *
          Ring.inverse ((q + Ring.inverse q) ^ 2) := by
  unfold tauTorusOddR
  norm_num
  ring

/-- Sub-additivity of `tauTorusOddR` for `1 < q`, `7q ≤ 8`, over an ordered ring. -/
theorem tauTorusOddR_subadditive_low_q (q : K) (hq1 : 1 < q) (hqle : 7 * q ≤ 8)
    (hu : IsUnit q) (hu2 : IsUnit (q ^ 2 + 1)) :
    tauTorusOddR q 4 < 3 * tauTorusOddR q 1 := by
  have e := Ring.mul_inverse_cancel q hu
  have hqi := (inv_pos_lt_one hq1 hu).1
  have hs2_gt4 := sq_q_add_inv_gt_four hq1 hu
  have hsu := isUnit_q_add_inverse_sq q hu hu2
  have eT := Ring.mul_inverse_cancel _ hsu
  have hT := ringInverse_pos_of_pos hsu (by linarith)
  set S : K := q ^ 3 + Ring.inverse q ^ 3 with hS
  have hS_gt2 : 2 < S := by
    have hid : S - 2 = (q ^ 3 - 1) ^ 2 * Ring.inverse q ^ 3 := by
      rw [hS]
      linear_combination (-(q ^ 3 - 2) * (q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q + 1)) * e
    have hq3 : 0 < q ^ 3 - 1 := by nlinarith
    have : 0 < (q ^ 3 - 1) ^ 2 * Ring.inverse q ^ 3 := by positivity
    linarith
  have hnum_lt4 : 3 * S - (q ^ 9 + Ring.inverse q ^ 9) < 4 := by
    have hid : 4 - (3 * S - (q ^ 9 + Ring.inverse q ^ 9)) = (S - 2) * (S ^ 2 + 2 * S - 2) := by
      rw [hS]
      linear_combination (-3 * (q + Ring.inverse q) * (q ^ 2 - q * Ring.inverse q +
        Ring.inverse q ^ 2) * (q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q + 1)) * e
    have hS2 : 0 < S ^ 2 + 2 * S - 2 := by nlinarith
    have hpos : 0 < 4 - (3 * S - (q ^ 9 + Ring.inverse q ^ 9)) := by
      rw [hid]; exact mul_pos (by linarith) hS2
    linarith
  have hfrac_lt1 : (3 * S - (q ^ 9 + Ring.inverse q ^ 9)) *
      Ring.inverse ((q + Ring.inverse q) ^ 2) < 1 := by
    have := mul_lt_mul_of_pos_right (lt_trans hnum_lt4 hs2_gt4) hT
    linarith
  have hx_gt1 : 1 < q ^ 3 := by nlinarith
  have hx_lt : 2 * q ^ 3 < 3 := by
    have h7 : (7 * q) ^ 3 ≤ 8 ^ 3 := pow_le_pow_left₀ (by linarith) hqle 3
    nlinarith
  have hpoly_neg : q ^ 9 - 3 * q ^ 3 + 1 < 0 := by
    have hid : 8 * (q ^ 9 - 3 * q ^ 3 + 1) =
        (2 * q ^ 3 - 3) * (4 * (q ^ 3) ^ 2 + 6 * q ^ 3 - 3) - 1 := by ring
    have hquad : 0 < 4 * (q ^ 3) ^ 2 + 6 * q ^ 3 - 3 := by nlinarith
    have hmul : (2 * q ^ 3 - 3) * (4 * (q ^ 3) ^ 2 + 6 * q ^ 3 - 3) < 0 :=
      mul_neg_of_neg_of_pos (by linarith) hquad
    linarith
  have hdecomp := tauTorusOddR_decomp q
  rw [← hS] at hdecomp
  linarith

/-- Super-additivity of `tauTorusOddR` for `4 ≤ 3q`, over an ordered ring. -/
theorem tauTorusOddR_superadditive_high_q (q : K) (hqge : 4 ≤ 3 * q)
    (hu : IsUnit q) (hu2 : IsUnit (q ^ 2 + 1)) :
    3 * tauTorusOddR q 1 < tauTorusOddR q 4 := by
  have hq1 : 1 < q := by linarith
  have e := Ring.mul_inverse_cancel q hu
  have hqi := inv_pos_lt_one hq1 hu
  have hq0 : 0 < q := by linarith
  have hqi0 := hqi.1
  have hs2_gt4 := sq_q_add_inv_gt_four hq1 hu
  have hsu := isUnit_q_add_inverse_sq q hu hu2
  have eT := Ring.mul_inverse_cancel _ hsu
  have hT := ringInverse_pos_of_pos hsu (by linarith)
  have hq9_inv_lt1 : Ring.inverse q ^ 9 < 1 := pow_lt_one₀ hqi.1.le hqi.2 (by omega)
  have htau9_lb : 3 * q ^ 9 - 1 < 4 * tauTorusOddR q 4 := by
    unfold tauTorusOddR
    norm_num
    have hM : 0 < q ^ 9 + Ring.inverse q ^ 9 := by positivity
    have h4T : 4 * Ring.inverse ((q + Ring.inverse q) ^ 2) < 1 := by
      have := mul_lt_mul_of_pos_right hs2_gt4 hT
      linarith
    have := mul_lt_mul_of_pos_left h4T hM
    linarith
  have htau3_ub : tauTorusOddR q 1 < q ^ 3 := by
    unfold tauTorusOddR
    norm_num
    have : 0 < (q ^ 3 + Ring.inverse q ^ 3) * Ring.inverse ((q + Ring.inverse q) ^ 2) := by
      positivity
    linarith
  set d : K := 3 * q - 4 with hd_def
  have hd : 0 ≤ d := by rw [hd_def]; linarith
  have hexp : 19683 * (3 * q ^ 9 - 1 - 12 * q ^ 3) =
      3 * d ^ 9 + 108 * d ^ 8 + 1728 * d ^ 7 + 16128 * d ^ 6 + 96768 * d ^ 5 +
        387072 * d ^ 4 + 1023444 * d ^ 3 + 1664496 * d ^ 2 + 1349568 * d + 206877 := by
    have h3 : 3 * q = d + 4 := by rw [hd_def]; ring
    have : (19683 : K) * (3 * q ^ 9 - 1 - 12 * q ^ 3) =
        3 * (3 * q) ^ 9 - 19683 - 8748 * (3 * q) ^ 3 := by ring
    rw [this, h3]; ring
  have hpos : (0 : K) < 3 * d ^ 9 + 108 * d ^ 8 + 1728 * d ^ 7 + 16128 * d ^ 6 + 96768 * d ^ 5 +
      387072 * d ^ 4 + 1023444 * d ^ 3 + 1664496 * d ^ 2 + 1349568 * d + 206877 := by
    positivity
  linarith

/-- Arm A summary over an ordered ring. -/
theorem tauTorusOddR_sub_vs_super_crossover :
    (∀ q : K, 1 < q → 7 * q ≤ 8 → IsUnit q → IsUnit (q ^ 2 + 1) →
      tauTorusOddR q 4 < 3 * tauTorusOddR q 1) ∧
    (∀ q : K, 4 ≤ 3 * q → IsUnit q → IsUnit (q ^ 2 + 1) →
      3 * tauTorusOddR q 1 < tauTorusOddR q 4) :=
  ⟨tauTorusOddR_subadditive_low_q, tauTorusOddR_superadditive_high_q⟩

/-- Arm B1 over an ordered ring: `tr(r21bR⁹) - 3 tr(r21bR³) = (q³ - q⁻³)³ > 0`. -/
theorem hook21R_t29_strict_superadditive {q : K} (hq : 1 < q) (hu : IsUnit q)
    (hu2 : IsUnit (q ^ 2 + 1)) :
    ((r21bR q) ^ 9).trace - 3 * ((r21bR q) ^ 3).trace = (q ^ 3 - Ring.inverse q ^ 3) ^ 3 ∧
    3 * ((r21bR q) ^ 3).trace < ((r21bR q) ^ 9).trace := by
  have e := Ring.mul_inverse_cancel q hu
  have hqi := inv_pos_lt_one hq hu
  have ht3 := r21bR_odd_trace_eq_diff q hu hu2 1
  have ht9 := r21bR_odd_trace_eq_diff q hu hu2 4
  norm_num at ht3 ht9
  have hid : ((r21bR q) ^ 9).trace - 3 * ((r21bR q) ^ 3).trace =
      (q ^ 3 - Ring.inverse q ^ 3) ^ 3 := by
    rw [ht9, ht3]
    linear_combination (3 * (q - Ring.inverse q) * (q ^ 2 + q * Ring.inverse q +
      Ring.inverse q ^ 2) * (q ^ 2 * Ring.inverse q ^ 2 + q * Ring.inverse q + 1)) * e
  have hdiff_pos : 0 < q ^ 3 - Ring.inverse q ^ 3 := by
    have h1 : Ring.inverse q ^ 3 < 1 := pow_lt_one₀ hqi.1.le hqi.2 (by omega)
    have h2 : 1 < q ^ 3 := one_lt_pow₀ hq (by norm_num)
    linarith
  have hcube_pos : 0 < (q ^ 3 - Ring.inverse q ^ 3) ^ 3 := pow_pos hdiff_pos 3
  exact ⟨hid, by linarith⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem qIntBalR_three (q : K) (hu : IsUnit q) (hh : IsUnit (q - Ring.inverse q)) :
    qIntBalR q 3 = (q - Ring.inverse q) ^ 2 + 3 := by
  have e := Ring.mul_inverse_cancel q hu
  have eV := Ring.mul_inverse_cancel _ hh
  unfold qIntBalR
  linear_combination ((q - Ring.inverse q) ^ 2 + 3 * q * Ring.inverse q) * eV + 3 * e

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem qIntBalR_nine (q : K) (hu : IsUnit q) (hh : IsUnit (q - Ring.inverse q)) :
    qIntBalR q 9 - 3 * ((q - Ring.inverse q) ^ 2 + 3) =
      (q - Ring.inverse q) ^ 2 * ((q - Ring.inverse q) ^ 2 + 3) ^ 3 := by
  have e := Ring.mul_inverse_cancel q hu
  have eV := Ring.mul_inverse_cancel _ hh
  unfold qIntBalR
  · linear_combination (-q^17*Ring.inverse q^8*Ring.inverse (q - Ring.inverse q)
      + 9*q^16*Ring.inverse q^9*Ring.inverse (q - Ring.inverse q)
      + q^16*Ring.inverse q^8 - q^16*Ring.inverse q^7*Ring.inverse (q - Ring.inverse q)
      - 36*q^15*Ring.inverse q^10*Ring.inverse (q - Ring.inverse q) - 8*q^15*Ring.inverse q^9
      + q^15*Ring.inverse q^7 - q^15*Ring.inverse q^6*Ring.inverse (q - Ring.inverse q)
      + 84*q^14*Ring.inverse q^11*Ring.inverse (q - Ring.inverse q) + 28*q^14*Ring.inverse q^10
      + 27*q^14*Ring.inverse q^9*Ring.inverse (q - Ring.inverse q) + q^14*Ring.inverse q^8
      + q^14*Ring.inverse q^6 - q^14*Ring.inverse q^5*Ring.inverse (q - Ring.inverse q)
      - 126*q^13*Ring.inverse q^12*Ring.inverse (q - Ring.inverse q) - 56*q^13*Ring.inverse q^11
      - 105*q^13*Ring.inverse q^10*Ring.inverse (q - Ring.inverse q) - 26*q^13*Ring.inverse q^9
      + q^13*Ring.inverse q^7
      + q^13*Ring.inverse q^5 - q^13*Ring.inverse q^4*Ring.inverse (q - Ring.inverse q)
      + 126*q^12*Ring.inverse q^13*Ring.inverse (q - Ring.inverse q) + 70*q^12*Ring.inverse q^12
      + 189*q^12*Ring.inverse q^11*Ring.inverse (q - Ring.inverse q) + 79*q^12*Ring.inverse q^10
      + 30*q^12*Ring.inverse q^9*Ring.inverse (q - Ring.inverse q) + q^12*Ring.inverse q^8
      + q^12*Ring.inverse q^6
      + q^12*Ring.inverse q^4 - q^12*Ring.inverse q^3*Ring.inverse (q - Ring.inverse q)
      - 84*q^11*Ring.inverse q^14*Ring.inverse (q - Ring.inverse q) - 56*q^11*Ring.inverse q^13
      - 189*q^11*Ring.inverse q^12*Ring.inverse (q - Ring.inverse q) - 110*q^11*Ring.inverse q^11
      - 81*q^11*Ring.inverse q^10*Ring.inverse (q - Ring.inverse q) - 29*q^11*Ring.inverse q^9
      + q^11*Ring.inverse q^7 + q^11*Ring.inverse q^5
      + q^11*Ring.inverse q^3 - q^11*Ring.inverse q^2*Ring.inverse (q - Ring.inverse q)
      + 36*q^10*Ring.inverse q^15*Ring.inverse (q - Ring.inverse q) + 28*q^10*Ring.inverse q^14
      + 105*q^10*Ring.inverse q^13*Ring.inverse (q - Ring.inverse q) + 79*q^10*Ring.inverse q^12
      + 81*q^10*Ring.inverse q^11*Ring.inverse (q - Ring.inverse q) + 52*q^10*Ring.inverse q^10
      + 9*q^10*Ring.inverse q^9*Ring.inverse (q - Ring.inverse q) + q^10*Ring.inverse q^8
      + q^10*Ring.inverse q^6 + q^10*Ring.inverse q^4
      + q^10*Ring.inverse q^2 - q^10*Ring.inverse q*Ring.inverse (q - Ring.inverse q)
      - 9*q^9*Ring.inverse q^16*Ring.inverse (q - Ring.inverse q) - 8*q^9*Ring.inverse q^15
      - 27*q^9*Ring.inverse q^14*Ring.inverse (q - Ring.inverse q) - 26*q^9*Ring.inverse q^13
      - 30*q^9*Ring.inverse q^12*Ring.inverse (q - Ring.inverse q) - 29*q^9*Ring.inverse q^11
      - 9*q^9*Ring.inverse q^10*Ring.inverse (q - Ring.inverse q) - 8*q^9*Ring.inverse q^9
      + q^9*Ring.inverse q^7 + q^9*Ring.inverse q^5 + q^9*Ring.inverse q^3
      + q^9*Ring.inverse q - q^9*Ring.inverse (q - Ring.inverse q)
      + q^8*Ring.inverse q^17*Ring.inverse (q - Ring.inverse q) + q^8*Ring.inverse q^16
      + q^8*Ring.inverse q^14 + q^8*Ring.inverse q^12 + q^8*Ring.inverse q^10
      + q^8*Ring.inverse q^8 + q^8*Ring.inverse q^6 + q^8*Ring.inverse q^4 + q^8*Ring.inverse q^2
      + q^8 + q^7*Ring.inverse q^16*Ring.inverse (q - Ring.inverse q) + q^7*Ring.inverse q^15
      + q^7*Ring.inverse q^13 + q^7*Ring.inverse q^11 + q^7*Ring.inverse q^9
      + q^7*Ring.inverse q^7 + q^7*Ring.inverse q^5 + q^7*Ring.inverse q^3 + q^7*Ring.inverse q
      + q^6*Ring.inverse q^15*Ring.inverse (q - Ring.inverse q) + q^6*Ring.inverse q^14
      + q^6*Ring.inverse q^12 + q^6*Ring.inverse q^10 + q^6*Ring.inverse q^8
      + q^6*Ring.inverse q^6 + q^6*Ring.inverse q^4 + q^6*Ring.inverse q^2 + 9*q^6
      + q^5*Ring.inverse q^14*Ring.inverse (q - Ring.inverse q) + q^5*Ring.inverse q^13
      + q^5*Ring.inverse q^11 + q^5*Ring.inverse q^9 + q^5*Ring.inverse q^7
      + q^5*Ring.inverse q^5 + q^5*Ring.inverse q^3 - 27*q^5*Ring.inverse q
      + q^4*Ring.inverse q^13*Ring.inverse (q - Ring.inverse q) + q^4*Ring.inverse q^12
      + q^4*Ring.inverse q^10 + q^4*Ring.inverse q^8 + q^4*Ring.inverse q^6
      + q^4*Ring.inverse q^4 + 57*q^4*Ring.inverse q^2 + 27*q^4
      + q^3*Ring.inverse q^12*Ring.inverse (q - Ring.inverse q) + q^3*Ring.inverse q^11
      + q^3*Ring.inverse q^9 + q^3*Ring.inverse q^7
      + q^3*Ring.inverse q^5 - 69*q^3*Ring.inverse q^3 - 78*q^3*Ring.inverse q
      + q^2*Ring.inverse q^11*Ring.inverse (q - Ring.inverse q) + q^2*Ring.inverse q^10
      + q^2*Ring.inverse q^8 + q^2*Ring.inverse q^6 + 57*q^2*Ring.inverse q^4
      + 111*q^2*Ring.inverse q^2 + 30*q^2 + q*Ring.inverse q^10*Ring.inverse (q - Ring.inverse q)
      + q*Ring.inverse q^9
      + q*Ring.inverse q^7 - 27*q*Ring.inverse q^5 - 78*q*Ring.inverse q^3 - 51*q*Ring.inverse q
      + Ring.inverse q^9*Ring.inverse (q - Ring.inverse q) + Ring.inverse q^8
      + 9*Ring.inverse q^6 + 27*Ring.inverse q^4 + 30*Ring.inverse q^2 + 9) * e
      + (q^9*Ring.inverse q^9*(q^2 - 2*q*Ring.inverse q + Ring.inverse q^2
      + 3)*(q^6 - 6*q^5*Ring.inverse q + 15*q^4*Ring.inverse q^2
      + 6*q^4 - 20*q^3*Ring.inverse q^3 - 24*q^3*Ring.inverse q + 15*q^2*Ring.inverse q^4
      + 36*q^2*Ring.inverse q^2
      + 9*q^2 - 6*q*Ring.inverse q^5 - 24*q*Ring.inverse q^3 - 18*q*Ring.inverse q
      + Ring.inverse q^6 + 6*Ring.inverse q^4 + 9*Ring.inverse q^2 + 3)) * eV

/-- Arm B2 over an ordered ring: `[9] - 3[3] = (q - q⁻¹)² [3]³ > 0`. -/
theorem qIntBalR_t29_strict_superadditive {q : K} (hq : 1 < q) (hu : IsUnit q)
    (hh : IsUnit (q - Ring.inverse q)) :
    qIntBalR q 9 - 3 * qIntBalR q 3 = (q - Ring.inverse q) ^ 2 * (qIntBalR q 3) ^ 3 ∧
    qIntBalR q 3 = (q - Ring.inverse q) ^ 2 + 3 ∧
    3 * qIntBalR q 3 < qIntBalR q 9 := by
  have hh_pos := q_sub_inv_pos hq hu
  have hq3_eq := qIntBalR_three q hu hh
  have hid : qIntBalR q 9 - 3 * qIntBalR q 3 =
      (q - Ring.inverse q) ^ 2 * (qIntBalR q 3) ^ 3 := by
    rw [hq3_eq]; exact qIntBalR_nine q hu hh
  have hpos : 0 < (q - Ring.inverse q) ^ 2 * (qIntBalR q 3) ^ 3 := by
    rw [hq3_eq]; positivity
  exact ⟨hid, hq3_eq, by linarith⟩

/-- Arm B3 over an ordered ring (no unit hypothesis beyond `IsUnit q`). -/
theorem deltaContinuantR_t29_strict_superadditive {q : K} (hq : 1 < q) (hu : IsUnit q) :
    let h := q - Ring.inverse q
    (heckeCont h 9 - 1) - 3 * (heckeCont h 3 - 1) =
      h ^ 2 * (h ^ 6 + 7 * h ^ 4 + 15 * h ^ 2 + 7) ∧
    3 * (heckeCont h 3 - 1) < heckeCont h 9 - 1 := by
  intro h
  have hh_pos : 0 < h := q_sub_inv_pos hq hu
  have hid : (heckeCont h 9 - 1) - 3 * (heckeCont h 3 - 1) =
      h ^ 2 * (h ^ 6 + 7 * h ^ 4 + 15 * h ^ 2 + 7) := by
    simp only [heckeCont]; ring
  have hpos : 0 < h ^ 2 * (h ^ 6 + 7 * h ^ 4 + 15 * h ^ 2 + 7) := by positivity
  exact ⟨hid, by linarith⟩

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem deltaTauR_identity (q : K) (hu : IsUnit q) (hu2 : IsUnit (q ^ 2 + 1)) :
    tauTorusOddR q 4 - 3 * tauTorusOddR q 1 + 1 =
      (q - 1) ^ 2 * deltaTauQuotientPoly q * Ring.inverse (q ^ 7 * (q ^ 2 + 1) ^ 2) := by
  have e := Ring.mul_inverse_cancel q hu
  have e2 := Ring.mul_inverse_cancel _ hu2
  have hT : Ring.inverse ((q + Ring.inverse q) ^ 2) =
      q ^ 2 * Ring.inverse (q ^ 2 + 1) ^ 2 := y21R_closed q hu hu2
  have hP : Ring.inverse (q ^ 7 * (q ^ 2 + 1) ^ 2) =
      Ring.inverse q ^ 7 * Ring.inverse (q ^ 2 + 1) ^ 2 := by
    rw [Ring.mul_inverse_rev, Ring.inverse_pow, Ring.inverse_pow, mul_comm]
  rw [tauTorusOddR_decomp, hT, hP]
  unfold deltaTauQuotientPoly
  dsimp only
  · linear_combination (q^21*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2
      + q^20*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^19*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2
      + 2*q^18*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2
      + q^17*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2 - q^17*Ring.inverse q^8
      + q^17*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2
      + q^16*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2 - q^16*Ring.inverse q^7
      + q^16*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^15*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2 - q^15*Ring.inverse q^6
      + q^15*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^14*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2 - q^14*Ring.inverse q^5
      + q^14*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^2 - 6*q^13*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2 - q^13*Ring.inverse q^4
      + q^13*Ring.inverse q^2*Ring.inverse (q ^ 2 + 1)^2
      + q^12*Ring.inverse q^8*Ring.inverse (q ^ 2
      + 1)^2 - 6*q^12*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2 - q^12*Ring.inverse q^3
      + q^12*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^11*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2 + 3*q^11*Ring.inverse q^8
      + q^11*Ring.inverse q^7*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^11*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2 - q^11*Ring.inverse q^2
      + q^11*Ring.inverse (q ^ 2 + 1)^2 + 2*q^10*Ring.inverse q^8*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^10*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2
      + 3*q^10*Ring.inverse q^7 - 3*q^10*Ring.inverse q^5*Ring.inverse (q ^ 2
      + 1)^2 - q^10*Ring.inverse q + 2*q^9*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2
      + 3*q^9*Ring.inverse q^6 - 3*q^9*Ring.inverse q^4*Ring.inverse (q ^ 2 + 1)^2 - q^9
      + q^8*Ring.inverse q^8*Ring.inverse (q ^ 2 + 1)^2 - q^8*Ring.inverse q^8
      + 3*q^8*Ring.inverse q^5 - 3*q^8*Ring.inverse q^3*Ring.inverse (q ^ 2 + 1)^2
      + q^7*Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2 - q^7*Ring.inverse q^7
      + 3*q^7*Ring.inverse q^4 - 3*q^7*Ring.inverse q^2*Ring.inverse (q ^ 2
      + 1)^2 - q^6*Ring.inverse q^6
      + 3*q^6*Ring.inverse q^3 - 3*q^6*Ring.inverse q*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^5*Ring.inverse q^6*Ring.inverse (q ^ 2 + 1)^2 - q^5*Ring.inverse q^5
      + 3*q^5*Ring.inverse q^2 - 3*q^5*Ring.inverse (q ^ 2
      + 1)^2 - 3*q^4*Ring.inverse q^5*Ring.inverse (q ^ 2 + 1)^2 - q^4*Ring.inverse q^4
      + 3*q^4*Ring.inverse q - 3*q^3*Ring.inverse q^4*Ring.inverse (q ^ 2
      + 1)^2 - q^3*Ring.inverse q^3 + 3*q^3 - 3*q^2*Ring.inverse q^3*Ring.inverse (q ^ 2
      + 1)^2 - q^2*Ring.inverse q^2 - q*Ring.inverse q^8*Ring.inverse (q ^ 2
      + 1)^2 - q*Ring.inverse q - Ring.inverse q^7*Ring.inverse (q ^ 2 + 1)^2 - 1) * e
      + (-q^9*Ring.inverse q^9*(q^9 - 3*q^3 + 1)*(q^2*Ring.inverse (q ^ 2 + 1)
      + Ring.inverse (q ^ 2 + 1) + 1)) * e2

/-- Arm B4 over an ordered ring: subtracted Convention-D trace super-additivity, stated with
the two `q = 1` baselines `⅟2` cleared: `τ(9) - 3τ(3) + 1 = (q - 1)² Q₁₈ / (q⁷(q²+1)²) > 0`. -/
theorem deltaTauTorusR_t29_strict_superadditive {q : K} (hq : 1 < q) (hu : IsUnit q)
    (hu2 : IsUnit (q ^ 2 + 1)) :
    tauTorusOddR q 4 - 3 * tauTorusOddR q 1 + 1 =
      (q - 1) ^ 2 * deltaTauQuotientPoly q * Ring.inverse (q ^ 7 * (q ^ 2 + 1) ^ 2) ∧
    3 * tauTorusOddR q 1 < tauTorusOddR q 4 + 1 := by
  have ht : 0 < q - 1 := sub_pos.mpr hq
  have hid := deltaTauR_identity q hu hu2
  have hQ_pos : 0 < deltaTauQuotientPoly q := by
    unfold deltaTauQuotientPoly
    dsimp only
    positivity
  have hDu : IsUnit (q ^ 7 * (q ^ 2 + 1) ^ 2) := (hu.pow 7).mul (hu2.pow 2)
  have hD := ringInverse_pos_of_pos hDu (by positivity)
  have hpos : 0 < (q - 1) ^ 2 * deltaTauQuotientPoly q *
      Ring.inverse (q ^ 7 * (q ^ 2 + 1) ^ 2) := by positivity
  exact ⟨hid, by linarith⟩

/-- Below-threshold stability over an ordered ring with `2` invertible. -/
theorem resolvent_stable_below_three_knot_thresholdR [Invertible (2 : K)] (E Δ zRe zIm : K) :
    resolventInvDenomSqR E Δ 0 zRe zIm = 0 ↔ (zRe = E + Δ ∧ zIm = 0) := by
  unfold resolventInvDenomSqR
  rw [zero_mul, add_zero]
  constructor
  · intro hz
    have h1 : (zRe - E - Δ) ^ 2 = 0 := by nlinarith [sq_nonneg (zRe - E - Δ), sq_nonneg zIm]
    have h2 : zIm ^ 2 = 0 := by nlinarith [sq_nonneg (zRe - E - Δ), sq_nonneg zIm]
    have hr : zRe - E - Δ = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h1
    have hi : zIm = 0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h2
    exact ⟨by linarith, hi⟩
  · rintro ⟨rfl, rfl⟩
    ring

/-- Above-threshold second-sheet instability over an ordered ring with `2` invertible. -/
theorem resolvent_second_sheet_above_thresholdR [Invertible (2 : K)] {g3 φ3 E3 E9 Δ9 : K}
    (hg : g3 ≠ 0) (hφ : 0 < φ3) (hopen : 3 * E3 < E9) :
    let Γ9 := threeBodyThresholdWidth g3 φ3 E3 E9
    0 < Γ9 ∧
    (∀ zRe : K, (Γ9 * ⅟2) ^ 2 ≤ resolventInvDenomSqR E9 Δ9 Γ9 zRe 0 ∧
      resolventInvDenomSqR E9 Δ9 Γ9 zRe 0 ≠ 0) ∧
    -Γ9 * ⅟2 < 0 ∧
    resolventInvDenomSqR E9 Δ9 Γ9 (E9 + Δ9) (-Γ9 * ⅟2) = 0 := by
  have e2 : (2 : K) * ⅟2 = 1 := mul_invOf_self _
  have hi2 : (0 : K) < ⅟2 := by
    by_contra h
    push_neg at h
    nlinarith
  have hg2 : 0 < g3 ^ 2 := by positivity
  have hQ : 0 < E9 - 3 * E3 := sub_pos.mpr hopen
  have hΓ : 0 < threeBodyThresholdWidth g3 φ3 E3 E9 := by
    unfold threeBodyThresholdWidth
    positivity
  refine ⟨hΓ, ?_, ?_, ?_⟩
  · intro zRe
    unfold resolventInvDenomSqR
    rw [zero_add]
    have hsq : 0 ≤ (zRe - E9 - Δ9) ^ 2 := sq_nonneg _
    have hhalf_pos : 0 < (threeBodyThresholdWidth g3 φ3 E3 E9 * ⅟2) ^ 2 := by positivity
    exact ⟨by linarith, by linarith⟩
  · have := mul_pos hΓ hi2
    linarith
  · unfold resolventInvDenomSqR
    ring

end RingOrderedSignAudit

/-- **Rule-13a Conditional Conjecture Carrier (Zero Instances):**
Isolates the open physical bridge needed for Option 3B (`qou-618l`) to exclude `T(2,9)` as a 4th
fundamental chiral generation:
1. `energyMap : ℕ → K` assigns single-fermion rest energy to odd windings `n ∈ admissibleOddTorusSet`
   with `3 * energyMap 3 < energyMap 9` (satisfied unconditionally by Arm B functionals for all
   `q > 1`, but open because the physical `T(2,n) ↦ m_phys(n)` mass map is still open),
2. `fissionCoupling_ne_zero`: nonzero 3-body transition vertex `g₃ ≠ 0` on `(3, 3, 3)`, and
3. `fundamentalGen_iff_zero_threeKnotWidth`: a genus-`≤ 4` odd torus winding defines an independent
   asymptotic chiral generation if and only if its 3-body odd-knot fission width vanishes
   (encoding Fock-space compositeness / continuum dissolution of `σ₁⁹ ∈ ℤ[h][σ₁³]`).

    **Base ring (Carl's card, Dec 26 21:58Z).**  Stated over a strictly ordered commutative ring;
    the body uses no field operation (`threeBodyThresholdWidth` is division-free), so over an
    ordered field it is exactly the former field class, and over rings it is a STRONGER
    conjecture.  `compositeT29DecayExclusionHypothesis_iff_fieldForm` unfolds its content. -/
class CompositeT29DecayExclusionHypothesis (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] where
  energyMap : ℕ → K
  fissionCoupling : K
  phaseSpaceFactor : K
  fundamentalGenPred : ℕ → Prop
  energy_t29_superadditive : 3 * energyMap 3 < energyMap 9
  fissionCoupling_ne_zero : fissionCoupling ≠ 0
  phaseSpaceFactor_pos : 0 < phaseSpaceFactor
  threeKnotWidth : ℕ → K := fun n =>
    if (threeOddKnotChannels n).Nonempty then
      threeBodyThresholdWidth fissionCoupling phaseSpaceFactor (energyMap 3) (energyMap n)
    else 0
  threeKnotWidth_def : ∀ n, threeKnotWidth n =
    if (threeOddKnotChannels n).Nonempty then
      threeBodyThresholdWidth fissionCoupling phaseSpaceFactor (energyMap 3) (energyMap n)
    else 0
  fundamentalGen_iff_zero_threeKnotWidth :
    ∀ n ∈ admissibleOddTorusSet, fundamentalGenPred n ↔ threeKnotWidth n = 0

/-- **Content of `CompositeT29DecayExclusionHypothesis`**, unfolded: an instance exists exactly
when there are an energy map, a nonzero fission coupling and a positive phase-space factor with
`3 E(3) < E(9)` and a generation predicate that holds on the admissible windings exactly where the
3-body width vanishes.  Over an ordered field this is the former field statement verbatim. -/
theorem compositeT29DecayExclusionHypothesis_iff_fieldForm (K : Type*) [CommRing K]
    [LinearOrder K] [IsStrictOrderedRing K] :
    Nonempty (CompositeT29DecayExclusionHypothesis K) ↔
      ∃ (E : ℕ → K) (g ph : K) (P : ℕ → Prop),
        3 * E 3 < E 9 ∧ g ≠ 0 ∧ 0 < ph ∧
        ∀ n ∈ admissibleOddTorusSet, P n ↔
          (if (threeOddKnotChannels n).Nonempty then threeBodyThresholdWidth g ph (E 3) (E n)
            else 0) = 0 := by
  constructor
  · rintro ⟨ctx⟩
    refine ⟨ctx.energyMap, ctx.fissionCoupling, ctx.phaseSpaceFactor, ctx.fundamentalGenPred,
      ctx.energy_t29_superadditive, ctx.fissionCoupling_ne_zero, ctx.phaseSpaceFactor_pos,
      fun n hn => ?_⟩
    rw [ctx.fundamentalGen_iff_zero_threeKnotWidth n hn, ctx.threeKnotWidth_def]
  · rintro ⟨E, g, ph, P, hE, hg, hph, hP⟩
    exact ⟨⟨E, g, ph, P, hE, hg, hph, fun n => if (threeOddKnotChannels n).Nonempty then
      threeBodyThresholdWidth g ph (E 3) (E n) else 0, fun _ => rfl, hP⟩⟩

/-- **Conditional 3-Generation Stability Theorem (`qou-618l`):** under
`CompositeT29DecayExclusionHypothesis`, `n ∈ {3, 5, 7}` have `threeKnotWidth n = 0` (surviving as
stable generations), while `n = 9` has `0 < threeKnotWidth 9` (excluded), leaving exactly `{3, 5, 7}`. -/
theorem surviving_generations_eq_three_five_seven_of_hypothesis {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [ctx : CompositeT29DecayExclusionHypothesis K] :
    ctx.threeKnotWidth 3 = 0 ∧
    ctx.threeKnotWidth 5 = 0 ∧
    ctx.threeKnotWidth 7 = 0 ∧
    0 < ctx.threeKnotWidth 9 ∧
    (ctx.fundamentalGenPred 3 ∧ ctx.fundamentalGenPred 5 ∧
      ctx.fundamentalGenPred 7 ∧ ¬ ctx.fundamentalGenPred 9) := by
  have hch := threeOddKnotChannels_bring_window
  have hw3 : ctx.threeKnotWidth 3 = 0 := by rw [ctx.threeKnotWidth_def, hch.1]; simp
  have hw5 : ctx.threeKnotWidth 5 = 0 := by rw [ctx.threeKnotWidth_def, hch.2.1]; simp
  have hw7 : ctx.threeKnotWidth 7 = 0 := by rw [ctx.threeKnotWidth_def, hch.2.2.1]; simp
  have hne9 : (threeOddKnotChannels 9).Nonempty := by
    rw [hch.2.2.2.1]; exact Finset.singleton_nonempty _
  have hw9_pos : 0 < ctx.threeKnotWidth 9 := by
    rw [ctx.threeKnotWidth_def, if_pos hne9]
    have hg := ctx.fissionCoupling_ne_zero
    have hφ := ctx.phaseSpaceFactor_pos
    have hQ : 0 < ctx.energyMap 9 - 3 * ctx.energyMap 3 := sub_pos.mpr ctx.energy_t29_superadditive
    unfold threeBodyThresholdWidth
    positivity
  have hadm : (3 : ℕ) ∈ admissibleOddTorusSet ∧ (5 : ℕ) ∈ admissibleOddTorusSet ∧
      (7 : ℕ) ∈ admissibleOddTorusSet ∧ (9 : ℕ) ∈ admissibleOddTorusSet := by
    rw [admissibleOddTorusSet_eq.1]; decide
  refine ⟨hw3, hw5, hw7, hw9_pos, ?_, ?_, ?_, ?_⟩
  · exact (ctx.fundamentalGen_iff_zero_threeKnotWidth 3 hadm.1).mpr hw3
  · exact (ctx.fundamentalGen_iff_zero_threeKnotWidth 5 hadm.2.1).mpr hw5
  · exact (ctx.fundamentalGen_iff_zero_threeKnotWidth 7 hadm.2.2.1).mpr hw7
  · intro h9
    have hz := (ctx.fundamentalGen_iff_zero_threeKnotWidth 9 hadm.2.2.2).mp h9
    linarith

/-- **Refutation of `CompositeT29DecayExclusionHypothesis` on Bounded/Subadditive Towers:**
Any model whose single-braid energy satisfies `E(9) ≤ 3 · E(3)` (including the bounded
colour-fidelity slot tower `ProtonTowerBound`) contradicts `energy_t29_superadditive`. Together
with the corpus transition to the `N5` Whitehead connector ladder (`MuonN5ConnectorAndFrechet`),
this formally retires `CompositeT29DecayExclusionHypothesis`. -/
theorem not_compositeT29DecayExclusion_of_subadditive {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (ctx : CompositeT29DecayExclusionHypothesis K)
    (hsub : ctx.energyMap 9 ≤ 3 * ctx.energyMap 3) : False :=
  not_lt_of_ge hsub ctx.energy_t29_superadditive

/-! ### Field forms (corollaries of the ring forms). -/

section FieldForm

variable {K : Type*} [Field K]

/-- Closed-form Convention-D Markov trace of odd torus powers `σ₁^{2m+1}` (shared by `H₂(q)` and `H₃(q)`). -/
def tauTorusOdd (q : K) (m : ℕ) : K :=
  q ^ (2 * m + 1) - (q ^ (2 * m + 1) + (q⁻¹) ^ (2 * m + 1)) / (q + q⁻¹) ^ 2

/-- Balanced quantum integer `[n]_q = (q^n - q^{-n}) / (q - q⁻¹)`. -/
def qIntBal (q : K) (n : ℕ) : K :=
  (q ^ n - (q⁻¹) ^ n) / (q - q⁻¹)

theorem tauTorusOdd_eq_R (q : K) (m : ℕ) : tauTorusOdd q m = tauTorusOddR q m := by
  simp only [tauTorusOdd, tauTorusOddR, Ring.inverse_eq_inv', div_eq_mul_inv]

theorem qIntBal_eq_R (q : K) (n : ℕ) : qIntBal q n = qIntBalR q n := by
  simp only [qIntBal, qIntBalR, Ring.inverse_eq_inv', div_eq_mul_inv]

/-- **Exact Binet formula for all `n`:**
`f_{n+1}(q - q⁻¹) · (q + q⁻¹) = q^{n+1} - (-q⁻¹)^{n+1}` and
`f_{2m+1}(q - q⁻¹) · (q + q⁻¹) = q^{2m+1} + (q⁻¹)^{2m+1}`, `f_{2m}(q - q⁻¹) · (q + q⁻¹) = q^{2m} - (q⁻¹)^{2m}`. -/
theorem heckeCont_binet_odd_even (q : K) (hq : q ≠ 0) (m : ℕ) :
    heckeCont (q - q⁻¹) (2 * m + 1) * (q + q⁻¹) = q ^ (2 * m + 1) + (q⁻¹) ^ (2 * m + 1) ∧
    heckeCont (q - q⁻¹) (2 * m) * (q + q⁻¹) = q ^ (2 * m) - (q⁻¹) ^ (2 * m) := by
  have h := heckeCont_binet_odd_evenR q (isUnit_iff_ne_zero.mpr hq) m
  simpa only [Ring.inverse_eq_inv] using h

/-- **Instantiation on `H₃(q)`'s `2 × 2` `(2,1)` hook matrix `r21b q`:**
`(r21b q)^{n+1} = f_{n+1}(q - q⁻¹) • r21b q + f_n(q - q⁻¹) • 1`. -/
theorem r21b_pow_succ_eq_continuant (q : K) (hq : q ≠ 0) (n : ℕ) :
    (r21b q) ^ (n + 1) =
      heckeCont (q - q⁻¹) (n + 1) • r21b q +
        heckeCont (q - q⁻¹) n • (1 : Matrix (Fin 2) (Fin 2) K) := by
  have h := r21bR_pow_succ_eq_continuant q (isUnit_iff_ne_zero.mpr hq) n
  simpa only [← r21b_eq_R, Ring.inverse_eq_inv] using h

/-- **Exact `(2,1)` hook trace of odd powers `σ₁^{2m+1}` in `H₃(q)`:**
`tr((r21b q)^{2m+1}) = q^{2m+1} - (q⁻¹)^{2m+1}`. -/
theorem r21b_odd_trace_eq_diff (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) (m : ℕ) :
    ((r21b q) ^ (2 * m + 1)).trace = q ^ (2 * m + 1) - (q⁻¹) ^ (2 * m + 1) := by
  have h := r21bR_odd_trace_eq_diff q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2) m
  simpa only [← r21b_eq_R, Ring.inverse_eq_inv] using h

/-- **Exact `H₃(q) ↔ H₂(q)` Convention-D Markov trace agreement for all odd powers `2m + 1`:**
1. `τ_D^{(3)}(σ₁^{2m+1}) = tauTorusOdd q m`,
2. `y₂(q) q^{2m+1} + y₁₁(q) (-(q⁻¹)^{2m+1}) = tauTorusOdd q m`, and
3. `f_{2m+1}(q - q⁻¹) · (q³ / (q² + 1)) + f_{2m}(q - q⁻¹) = tauTorusOdd q m`. -/
theorem tauD3_sigma1_odd_eq_tauTorusOdd (q : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0) (m : ℕ) :
    tauD3 q (q ^ (2 * m + 1)) ((r21b q) ^ (2 * m + 1)) = tauTorusOdd q m ∧
    y2 q * q ^ (2 * m + 1) + y11 q * (-(q⁻¹) ^ (2 * m + 1)) = tauTorusOdd q m ∧
    heckeCont (q - q⁻¹) (2 * m + 1) * (q ^ 3 / (q ^ 2 + 1)) + heckeCont (q - q⁻¹) (2 * m) =
      tauTorusOdd q m := by
  have h := tauD3R_sigma1_odd_eq_tauTorusOddR q (isUnit_iff_ne_zero.mpr hq) (isUnit_iff_ne_zero.mpr hq2) m
  simp only [← r21b_eq_R, ← tauD3_eq_R, ← y2_eq_R, ← y11_eq_R, ← tauTorusOdd_eq_R,
    Ring.inverse_eq_inv] at h
  simpa only [div_eq_mul_inv] using h

/-- Classical `q = 1` value of `tauTorusOdd`: `tauTorusOdd 1 m = 1 / 2` for **every** `m : ℕ`. -/
theorem tauTorusOdd_at_one (h2 : (2 : K) ≠ 0) (m : ℕ) :
    tauTorusOdd (1 : K) m = 1 / 2 := by
  letI := invertibleOfNonzero h2
  rw [tauTorusOdd_eq_R, tauTorusOddR_at_one, invOf_eq_inv, one_div]

/-- **Toroidal Inhomogeneous Resolvent Bridge (`#9213`):** because every torus knot `T(2, 2m+1)`
has `Vol = 0`, `InhomogeneousLoopResolvent.eval` reduces identically to `wAlg` (`τ_D / τ_e`), so
its 3-body excess equals `(tauTorusOdd q 4 - 3 * tauTorusOdd q 1) / tauElectron q`. -/
theorem toroidal_resolvent_t29_excess {ι : Type*} (R : InhomogeneousLoopResolvent ι K)
    {x3 x9 : ι} (hv3 : R.vol x3 = 0) (hv9 : R.vol x9 = 0) (q : K)
    (hw3 : R.wAlg x3 q = tauTorusOdd q 1 / tauElectron q)
    (hw9 : R.wAlg x9 q = tauTorusOdd q 4 / tauElectron q) :
    R.eval x9 q - 3 * R.eval x3 q =
      (tauTorusOdd q 4 - 3 * tauTorusOdd q 1) / tauElectron q := by
  rw [div_eq_mul_inv, tauTorusOdd_eq_R, tauElectron_eq_R, ← Ring.inverse_eq_inv] at hw3
  rw [div_eq_mul_inv, tauTorusOdd_eq_R, tauElectron_eq_R, ← Ring.inverse_eq_inv] at hw9
  rw [R.eval_eq_R x9 q, R.eval_eq_R x3 q, div_eq_mul_inv, tauTorusOdd_eq_R, tauTorusOdd_eq_R, tauElectron_eq_R,
    ← Ring.inverse_eq_inv]
  exact toroidal_resolvent_t29_excessR R hv3 hv9 q hw3 hw9

/-! ### Ordered-field sign audit -/

/-! ### Arm A: Unsubtracted Trace / Continuant / Toroidal Resolvent Crossover -/

/-- **Exact polynomial threshold equivalence for `f₉(h) - 3 f₃(h)` and `(q⁹ + q⁻⁹) - 3(q³ + q⁻³)`:**
both change sign at the *same* critical locus `(q³ + q⁻³)² = 6 ↔ h⁶ + 6h⁴ + 9h² = 2`. -/
theorem continuant_and_chebyshev_threshold_iff [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 1 < q) :
    let h := q - q⁻¹
    heckeCont h 9 - 3 * heckeCont h 3 = (h ^ 2 + 1) * (h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2) ∧
    (q ^ 9 + (q⁻¹) ^ 9) - 3 * (q ^ 3 + (q⁻¹) ^ 3) =
      (q ^ 3 + (q⁻¹) ^ 3) * ((q ^ 3 + (q⁻¹) ^ 3) ^ 2 - 6) ∧
    (q ^ 3 + (q⁻¹) ^ 3) ^ 2 - 6 = h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2 - 2 ∧
    (3 * heckeCont h 3 < heckeCont h 9 ↔ 2 < h ^ 6 + 6 * h ^ 4 + 9 * h ^ 2) ∧
    (3 * (q ^ 3 + (q⁻¹) ^ 3) < q ^ 9 + (q⁻¹) ^ 9 ↔ 6 < (q ^ 3 + (q⁻¹) ^ 3) ^ 2) := by
  have hq0 : (0 : K) < q := by linarith
  have h := continuant_and_chebyshev_threshold_iffR hq (isUnit_iff_ne_zero.mpr hq0.ne')
  simpa only [Ring.inverse_eq_inv] using h

/-- **Arm A Sub-Additivity (`1 < q ≤ 6/5`) vs Super-Additivity (`4/3 ≤ q`) for `f_n` and `q^n + q⁻ⁿ`:**
in the low-`q` window `1 < q ≤ 6/5` (which contains the `q ≈ 1.11` substrate regime), unsubtracted
continuants and Chebyshev sums are **strictly sub-additive** (`E(9) < 3 E(3)`), whereas for `q ≥ 4/3`
they are **strictly super-additive** (`3 E(3) < E(9)`). -/
theorem continuant_sub_vs_super_crossover [LinearOrder K] [IsStrictOrderedRing K] :
    (∀ q : K, 1 < q → q ≤ 6 / 5 →
      heckeCont (q - q⁻¹) 9 < 3 * heckeCont (q - q⁻¹) 3 ∧
      q ^ 9 + (q⁻¹) ^ 9 < 3 * (q ^ 3 + (q⁻¹) ^ 3)) ∧
    (∀ q : K, 4 / 3 ≤ q →
      3 * heckeCont (q - q⁻¹) 3 < heckeCont (q - q⁻¹) 9 ∧
      3 * (q ^ 3 + (q⁻¹) ^ 3) < q ^ 9 + (q⁻¹) ^ 9) := by
  obtain ⟨h1, h2⟩ := continuant_sub_vs_super_crossoverR (K := K)
  refine ⟨fun q hq1 hqle => ?_, fun q hqge => ?_⟩
  · have h := h1 q hq1 (by linarith) (isUnit_iff_ne_zero.mpr (show (0 : K) < q by linarith).ne')
    simpa only [Ring.inverse_eq_inv] using h
  · have h := h2 q (by linarith) (isUnit_iff_ne_zero.mpr (show (0 : K) < q by linarith).ne')
    simpa only [Ring.inverse_eq_inv] using h

/-- **Arm A Sub-Additivity (`1 < q ≤ 8/7`) for Convention-D Markov Trace `tauTorusOdd`:**
in the low-`q` substrate window `1 < q ≤ 8/7` (`8/7 ≈ 1.1428 > q₀`), unsubtracted
`τ_D(σ₁⁹) < 3 τ_D(σ₁³)` (3-body channel kinematically closed). -/
theorem tauTorusOdd_subadditive_low_q [LinearOrder K] [IsStrictOrderedRing K] (q : K) (hq1 : 1 < q) (hqle : q ≤ 8 / 7) :
    tauTorusOdd q 4 < 3 * tauTorusOdd q 1 := by
  have hq0 : (0 : K) < q := by linarith
  rw [tauTorusOdd_eq_R, tauTorusOdd_eq_R]
  exact tauTorusOddR_subadditive_low_q q hq1 (by linarith) (isUnit_iff_ne_zero.mpr hq0.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **Arm A Super-Additivity (`4/3 ≤ q`) for Convention-D Markov Trace `tauTorusOdd`:**
above the critical window (`q ≥ 4/3`), unsubtracted `3 τ_D(σ₁³) < τ_D(σ₁⁹)`. -/
theorem tauTorusOdd_superadditive_high_q [LinearOrder K] [IsStrictOrderedRing K] (q : K) (hqge : 4 / 3 ≤ q) :
    3 * tauTorusOdd q 1 < tauTorusOdd q 4 := by
  have hq0 : (0 : K) < q := by linarith
  rw [tauTorusOdd_eq_R, tauTorusOdd_eq_R]
  exact tauTorusOddR_superadditive_high_q q (by linarith) (isUnit_iff_ne_zero.mpr hq0.ne') (isUnit_iff_ne_zero.mpr (by positivity))

/-- **Arm A Sub-Additivity (`1 < q ≤ 8/7`) vs Super-Additivity (`4/3 ≤ q`) Summary for `tauTorusOdd`.** -/
theorem tauTorusOdd_sub_vs_super_crossover [LinearOrder K] [IsStrictOrderedRing K] :
    (∀ q : K, 1 < q → q ≤ 8 / 7 → tauTorusOdd q 4 < 3 * tauTorusOdd q 1) ∧
    (∀ q : K, 4 / 3 ≤ q → 3 * tauTorusOdd q 1 < tauTorusOdd q 4) :=
  ⟨tauTorusOdd_subadditive_low_q, tauTorusOdd_superadditive_high_q⟩

/-! ### Arm B: Universal Strict Super-Additivity (`3 E(3) < E(9)` for ALL `q > 1`) -/

/-- **Arm B1 — Universal `(2,1)` hook trace super-additivity (`∀ q > 1`):**
`tr((r21b q)⁹) - 3 tr((r21b q)³) = (q³ - (q⁻¹)³)³ > 0`. -/
theorem hook21_t29_strict_superadditive [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 1 < q) :
    ((r21b q) ^ 9).trace - 3 * ((r21b q) ^ 3).trace = (q ^ 3 - (q⁻¹) ^ 3) ^ 3 ∧
    3 * ((r21b q) ^ 3).trace < ((r21b q) ^ 9).trace := by
  have hq0 : (0 : K) < q := by linarith
  have h := hook21R_t29_strict_superadditive hq (isUnit_iff_ne_zero.mpr hq0.ne') (isUnit_iff_ne_zero.mpr (by positivity))
  simpa only [← r21b_eq_R, Ring.inverse_eq_inv] using h

/-- **Arm B2 — Universal balanced quantum-integer super-additivity (`∀ q > 1`):**
`[9]_q - 3 [3]_q = (q - q⁻¹)² [3]_q³ = (q - q⁻¹)² ((q - q⁻¹)² + 3)³ > 0`. -/
theorem qIntBal_t29_strict_superadditive [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 1 < q) :
    qIntBal q 9 - 3 * qIntBal q 3 = (q - q⁻¹) ^ 2 * (qIntBal q 3) ^ 3 ∧
    qIntBal q 3 = (q - q⁻¹) ^ 2 + 3 ∧
    3 * qIntBal q 3 < qIntBal q 9 := by
  have hq0 : (0 : K) < q := by linarith
  have hh := q_sub_inv_pos hq (isUnit_iff_ne_zero.mpr hq0.ne')
  have h := qIntBalR_t29_strict_superadditive hq (isUnit_iff_ne_zero.mpr hq0.ne') (isUnit_iff_ne_zero.mpr hh.ne')
  simpa only [← qIntBal_eq_R, Ring.inverse_eq_inv] using h

/-- **Arm B3 — Universal subtracted continuant super-additivity (`∀ q > 1`):**
`(f₉(h) - 1) - 3(f₃(h) - 1) = h²(h⁶ + 7h⁴ + 15h² + 7) > 0`. -/
theorem deltaContinuant_t29_strict_superadditive [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 1 < q) :
    let h := q - q⁻¹
    (heckeCont h 9 - 1) - 3 * (heckeCont h 3 - 1) =
      h ^ 2 * (h ^ 6 + 7 * h ^ 4 + 15 * h ^ 2 + 7) ∧
    3 * (heckeCont h 3 - 1) < heckeCont h 9 - 1 := by
  have hq0 : (0 : K) < q := by linarith
  have h := deltaContinuantR_t29_strict_superadditive hq (isUnit_iff_ne_zero.mpr hq0.ne')
  simpa only [Ring.inverse_eq_inv] using h

/-- **Arm B4 — Universal subtracted Convention-D Markov trace super-additivity (`∀ q > 1`):**
subtracting the classical `q = 1` transposition baseline `τ_D(σ₁^{2m+1}; 1) = 1/2` gives
`(τ_D(σ₁⁹) - 1/2) - 3(τ_D(σ₁³) - 1/2) = (q - 1)² Q₁₈(q) / (q⁷ (q² + 1)²) > 0` for **all** `q > 1`. -/
theorem deltaTauTorus_t29_strict_superadditive [LinearOrder K] [IsStrictOrderedRing K] {q : K} (hq : 1 < q) :
    (tauTorusOdd q 4 - 1 / 2) - 3 * (tauTorusOdd q 1 - 1 / 2) =
      (q - 1) ^ 2 * deltaTauQuotientPoly q / (q ^ 7 * (q ^ 2 + 1) ^ 2) ∧
    3 * (tauTorusOdd q 1 - 1 / 2) < tauTorusOdd q 4 - 1 / 2 := by
  have hq0 : (0 : K) < q := by linarith
  obtain ⟨h1, h2⟩ := deltaTauTorusR_t29_strict_superadditive hq (isUnit_iff_ne_zero.mpr hq0.ne') (isUnit_iff_ne_zero.mpr (by positivity))
  simp only [← tauTorusOdd_eq_R, Ring.inverse_eq_inv, ← div_eq_mul_inv] at h1 h2
  exact ⟨by rw [← h1]; ring, by linarith⟩

/-! ### Resolvent threshold instability -/

/-- Squared modulus `|z - E - Δ + i Γ / 2|² = (zRe - E - Δ)² + (zIm + Γ / 2)²` of the inverse
dressed propagator `G_n(z)⁻¹` at complex energy `z = zRe + i zIm`. -/
def resolventInvDenomSq (E Δ Γ zRe zIm : K) : K :=
  (zRe - E - Δ) ^ 2 + (zIm + Γ / 2) ^ 2

theorem resolventInvDenomSq_eq_R [Invertible (2 : K)] (E Δ Γ zRe zIm : K) :
    resolventInvDenomSq E Δ Γ zRe zIm = resolventInvDenomSqR E Δ Γ zRe zIm := by
  simp only [resolventInvDenomSq, resolventInvDenomSqR, div_eq_mul_inv, invOf_eq_inv]

/-- **Below-threshold real-axis stability (`n ∈ {3, 5, 7}`, `Γ_n = 0`):** when the 3-knot
absorptive width vanishes, `G_n(z)⁻¹` has a unique zero on the real energy axis at
`(zRe, zIm) = (E + Δ, 0)`. -/
theorem resolvent_stable_below_three_knot_threshold [LinearOrder K] [IsStrictOrderedRing K] (E Δ zRe zIm : K) :
    resolventInvDenomSq E Δ 0 zRe zIm = 0 ↔ (zRe = E + Δ ∧ zIm = 0) := by
  letI : Invertible (2 : K) := invertibleOfNonzero two_ne_zero
  rw [resolventInvDenomSq_eq_R]
  exact resolvent_stable_below_three_knot_thresholdR E Δ zRe zIm

/-- **Above-threshold second-sheet instability (`n = 9`, `3 E₃ < E₉`, `g₃ ≠ 0`):**
1. `0 < Γ₉`,
2. For **every** real energy `zRe : K`, `0 < (Γ₉ / 2)² ≤ |G₉(zRe + i 0)⁻¹|²` (hence **no** real pole),
3. The dressed pole moves strictly into the lower half-plane at `(E₉ + Δ₉, -Γ₉ / 2)` (`zIm < 0`). -/
theorem resolvent_second_sheet_above_threshold [LinearOrder K] [IsStrictOrderedRing K] {g3 φ3 E3 E9 Δ9 : K}
    (hg : g3 ≠ 0) (hφ : 0 < φ3) (hopen : 3 * E3 < E9) :
    let Γ9 := threeBodyThresholdWidth g3 φ3 E3 E9
    0 < Γ9 ∧
    (∀ zRe : K, (Γ9 / 2) ^ 2 ≤ resolventInvDenomSq E9 Δ9 Γ9 zRe 0 ∧
      resolventInvDenomSq E9 Δ9 Γ9 zRe 0 ≠ 0) ∧
    -Γ9 / 2 < 0 ∧
    resolventInvDenomSq E9 Δ9 Γ9 (E9 + Δ9) (-Γ9 / 2) = 0 := by
  letI : Invertible (2 : K) := invertibleOfNonzero two_ne_zero
  have h := resolvent_second_sheet_above_thresholdR (Δ9 := Δ9) hg hφ hopen
  simpa only [resolventInvDenomSq_eq_R, div_eq_mul_inv, invOf_eq_inv] using h

end FieldForm

end QOU.StandardModel.CompositeT29ThresholdInstability
