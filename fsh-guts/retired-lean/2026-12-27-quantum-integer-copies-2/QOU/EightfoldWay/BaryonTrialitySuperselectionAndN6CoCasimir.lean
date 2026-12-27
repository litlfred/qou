/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` Baryon Modulo-3 Triality Superselection, `n = 6` Cleared Co-Casimir Trace, and `S_4` Marked-Pair Premise Independence

Drains three open Eightfold Way and hadron derivation-gap beans under Epic `qou-8lxd` / `qou-dtrs`
strictly at pre-transcription Stage `T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` custom axioms,
`0` coordinate-array or linear-map types, `0` `[Field]`, `0` `Classical`, `0` `ℝ`/`ℂ`,
`0` measured empirical values; substrate deformation `q(x) > 1` varies locally across patches):

1. **Part I (`qou-gn6z` — `ℤ/3ℤ` Colour-Centre Triality on `Λ^p W`, `B mod 3` Conservation, and
   Lowest-Positive-Baryon Minimality):**
   - `extRank3_profile_and_cutoff` & `trialityProjectorSum_selects_mod_three`: on the rank-3 colour
     exterior algebra `Λ^p W` (`dim W = 3`, `Nat.choose 3 p` = `[1, 3, 3, 1]` for `p = 0..3` and
     `0` for `p > 3`), any primitive cube-root colour-centre phase `ω ∈ R` (`1 + ω + ω² = 0`, so
     `ω³ = 1`) has `ℤ/3ℤ`-averaged triality sum `1 + ω^p + (ω²)^p = 3` iff `p % 3 = 0` (`p ∈ {0, 3}`,
     selecting vacuum/meson singlets `B = 0` and antisymmetric baryon singlets `Λ³ W ≅ R`, `B = ±1`)
     and `= 0` for `p % 3 ∈ {1, 2}` (projecting out open quark `3` and diquark `3̄` states).
   - `triality_additive_and_thooft_mod3_conservation`: additive conservation of `(q_net₁ + q_net₂) % 3`
     under composite tensor products and invariance of `B ≡ B₀ [ZMOD 3]` under arbitrary `'t Hooft`
     `N_g = 3` anomaly jumps `ΔB = 3 k`.
   - `mod_three_class_one_minimality` & `proton_mod3_stability_from_cluster_floor`: proves `B = 1`
     is the unique minimum positive integer in `{B : ℤ | B ≡ 1 [ZMOD 3]}` and every other member
     satisfies `2 ≤ |B|` (`B ≤ -2` or `4 ≤ B`), reducing `conj:baryon-number-superselection` to
     single-baryon `B = 1` minimality plus the multi-(anti)baryon `|B| ≥ 2` rest-energy floor.

2. **Part II (`qou-ibck` — Exact Cleared Frobenius Co-Casimir Trace Across All `p(6) = 11` Partitions):**
   - Enumerates all `11` partitions `Partition6` of `n = 6` with their exact 6-cell Young-diagram
     hook lists `hooks6` and balanced Laurent polynomials `dimQ6 q qi lam` factored over the five
     cyclotomic building blocks `Φ₂ = q + qi`, `Φ₃ = q² + 1 + qi²`, `Φ₄ = q² + qi²`,
     `Φ₅ = q⁴ + q² + 1 + qi² + qi⁴`, `Φ₆ = q² - 1 + qi²`.
   - `dimQ6_mul_hookProd_eq_qFact6`: proves division-freely over `[CommRing R]` (`q * qi = 1`) from
     the explicit cell hooks that `dimQ6 q qi lam * ∏_{h ∈ hooks6 lam} [h]_q = [6]_q!` for all `11`
     partitions, together with the `q = 1` Burnside sum `∑_{λ ⊢ 6} dimQ6(1, 1, λ)² = 720 = 6!`.
   - `cofactorQ6_mul_dimQ6_eq_lcmDenomQ6` & `cleared_n6_coCasimir_trace_pinned`: proves that the
     least common denominator `D₆(q) = Φ₂³ Φ₃² Φ₄ Φ₅ Φ₆` clears every `1 / dim_q(λ)` across
     `λ ⊢ 6`, uniquely pinning `D₆(q) · coCasimir6 = clearedCoCasimirNum6(q, qi)` over `[CommRing R]`
     (`2365 / 720 = 473 / 144` at `q = 1`, strictly positive across every local patch `q(x) > 1`).

3. **Part III (`qou-8p1e` — `S_4` Marked-Pair Exclusion & Minimal-Premise Independence):**
   - `a4_no_invariant_projective_line_in_three_space`: proves purely over `[CommRing R]` that any
     vector `(v₀, v₁, v₂)` scaled into itself by `g₁, g₂ ∈ V₄ ⊂ A₄` and the 3-cycle `c₃ ∈ A₄`
     satisfies `2 v₀² = 2 v₁² = 2 v₂² = 0` (`v = 0` over `[IsStrictOrderedRing R]`), forbidding
     `S_4`-orbits of size `≤ 2` on `ℙ²`, while `[1 : 0 : 0]` realizes minimum orbit size `3`.
   - `marked_pair_three_premises_inconsistent` & `marked_pair_minimal_premise_independence`: proves
     `H1 ∧ H2 ∧ H3 → False` and exhibits three explicit Stage-`T2` models satisfying `(H1 ∧ H2 ∧ ¬H3)`
     (hyperelliptic genus-3 escape), `(¬H1 ∧ H2 ∧ H3)` (multi-node `δ = 3` escape), and
     `(H1 ∧ ¬H2 ∧ H3)` (non-faithful `S_4 / V_4 ≅ S_3` quotient escape).

-- Ref: [thooft1976] G. 't Hooft, Phys. Rev. Lett. 37 (1976), 8–11
-- Ref: [pusz-woronowicz1978] W. Pusz & S. L. Woronowicz, Comm. Math. Phys. 58 (1978), 273–290
-- Ref: [geck-pfeiffer2000] M. Geck & G. Pfeiffer, Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras, OUP (2000)
-- Ref: [macdonald1995] I. G. Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., OUP (1995)
-- Ref: [dolgachev2012] I. V. Dolgachev, Classical Algebraic Geometry: A Modern View, CUP (2012), Ch. 6
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.BaryonTrialitySuperselectionAndN6CoCasimir

/-! ## Part I — `qou-gn6z`: `ℤ/3ℤ` Colour Triality on `Λ^p W` and `B mod 3` Ground Minimality -/

section BaryonTrialitySuperselection

/-- Dimension `C(3, p)` of the `p`-th exterior power `Λ^p W` of the rank-3 colour fundamental `W`. -/
def extRank3 (p : ℕ) : ℕ :=
  Nat.choose 3 p

/-- Unnormalized `ℤ/3ℤ` colour-centre triality projector sum `1 + ω^p + (ω²)^p` on `Λ^p W`. -/
def trialityProjectorSum {R : Type*} [CommRing R] (omega : R) (p : ℕ) : R :=
  1 + omega ^ p + (omega ^ 2) ^ p

/-- Rank profile `[1, 3, 3, 1]` of `Λ^p W` (`dim W = 3`) on `0 ≤ p ≤ 3` and vanishing for `p ≥ 4`. -/
theorem extRank3_profile_and_cutoff :
    extRank3 0 = 1 ∧
    extRank3 1 = 3 ∧
    extRank3 2 = 3 ∧
    extRank3 3 = 1 ∧
    (∀ p : ℕ, 4 ≤ p → extRank3 p = 0) := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro p hp
  unfold extRank3
  exact Nat.choose_eq_zero_of_lt (by omega)

/-- Any `ω : R` satisfying the primitive cube-root cyclotomic relation `1 + ω + ω² = 0` satisfies
`ω³ = 1` and `ω^(3 * q + r) = ω^r` for all `q r : ℕ`. -/
theorem omega_cube_eq_one_and_pow_mod {R : Type*} [CommRing R]
    (omega : R) (hcyc : 1 + omega + omega ^ 2 = 0) (q r : ℕ) :
    omega ^ 3 = 1 ∧ omega ^ (3 * q + r) = omega ^ r := by
  have h3 : omega ^ 3 = 1 := by
    have hfac : omega ^ 3 - 1 = (omega - 1) * (1 + omega + omega ^ 2) := by ring
    rw [hcyc, mul_zero] at hfac
    linear_combination hfac
  refine ⟨h3, ?_⟩
  rw [pow_add, pow_mul, h3, one_pow, one_mul]

/-- **`ℤ/3ℤ` Colour-Centre Triality Singlet Selection (`qou-gn6z`):**
Over every `[CommRing R]` with `1 + ω + ω² = 0`:
1. `trialityProjectorSum ω p = 3` whenever `p % 3 = 0` (selecting `p = 0` vacuum/mesons `Λ⁰ W`
   and `p = 3` antisymmetric baryon singlets `Λ³ W ≅ R`);
2. `trialityProjectorSum ω p = 0` whenever `p % 3 = 1` or `p % 3 = 2` (annihilating open quark
   `p = 1` triplets and `p = 2` diquarks/antitriplets). -/
theorem trialityProjectorSum_selects_mod_three {R : Type*} [CommRing R]
    (omega : R) (hcyc : 1 + omega + omega ^ 2 = 0) (p : ℕ) :
    (p % 3 = 0 → trialityProjectorSum omega p = 3) ∧
    (p % 3 = 1 → trialityProjectorSum omega p = 0) ∧
    (p % 3 = 2 → trialityProjectorSum omega p = 0) := by
  have hdiv : 3 * (p / 3) + p % 3 = p := Nat.div_add_mod p 3
  have hpow1 : omega ^ p = omega ^ (p % 3) := by
    conv_lhs => rw [← hdiv]
    exact (omega_cube_eq_one_and_pow_mod omega hcyc (p / 3) (p % 3)).2
  have h3 : omega ^ 3 = 1 := (omega_cube_eq_one_and_pow_mod omega hcyc 0 0).1
  have hpow2 : (omega ^ 2) ^ p = (omega ^ 2) ^ (p % 3) := by
    have hsq_cyc : 1 + omega ^ 2 + (omega ^ 2) ^ 2 = 0 := by
      calc
        1 + omega ^ 2 + (omega ^ 2) ^ 2 = 1 + omega ^ 2 + omega ^ 3 * omega := by ring
        _ = 1 + omega + omega ^ 2 := by rw [h3]; ring
        _ = 0 := hcyc
    conv_lhs => rw [← hdiv]
    exact (omega_cube_eq_one_and_pow_mod (omega ^ 2) hsq_cyc (p / 3) (p % 3)).2
  unfold trialityProjectorSum
  rw [hpow1, hpow2]
  refine ⟨?_, ?_, ?_⟩
  · intro h0; rw [h0]; norm_num
  · intro h1; rw [h1]; simpa [pow_one] using hcyc
  · intro h2
    rw [h2]
    calc
      1 + omega ^ 2 + (omega ^ 2) ^ 2 = 1 + omega ^ 2 + omega ^ 3 * omega := by ring
      _ = 1 + omega + omega ^ 2 := by rw [h3]; ring
      _ = 0 := hcyc

/-- **Additive Triality Conservation & `'t Hooft` `N_g = 3` Anomaly `B mod 3` Superselection:**
1. Net quark-minus-antiquark count `q_net = n_q - n_{q̄}` adds under composite tensor products,
   and colour-singlet confinement `3 ∣ q_net` (`q_net = 3 * B`) forces integer baryon number `B : ℤ`.
2. Any transition shifting baryon number by `k` three-generation `'t Hooft` anomaly jumps
   (`B' = B + 3 * k`, `N_g = 3`) preserves `B' ≡ B [ZMOD 3]`. -/
theorem triality_additive_and_thooft_mod3_conservation
    (qNet1 qNet2 B1 B2 B k : ℤ)
    (hsing1 : qNet1 = 3 * B1) (hsing2 : qNet2 = 3 * B2) :
    qNet1 + qNet2 = 3 * (B1 + B2) ∧
    (B + 3 * k) ≡ B [ZMOD 3] := by
  refine ⟨by linarith, ?_⟩
  rw [Int.modEq_iff_dvd]
  exact ⟨-k, by ring⟩

/-- **Minimality of `B = 1` in the `B ≡ 1 (mod 3)` Superselection Sector (`qou-gn6z`):**
For every integer baryon number `B : ℤ` satisfying `B ≡ 1 [ZMOD 3]`:
1. If `0 < B`, then `1 ≤ B`, and if `B ≠ 1`, then `4 ≤ B` (`B = 1` is the unique lowest positive
   baryon number in its mod-3 class);
2. Either `B = 1`, or `B ≤ -2`, or `4 ≤ B` — in particular, every state with `B ≡ 1 [ZMOD 3]` and
   `B ≠ 1` carries at least two baryons or antibaryons (`2 ≤ |B|`). -/
theorem mod_three_class_one_minimality (B : ℤ) (hmod : B ≡ 1 [ZMOD 3]) :
    (0 < B → 1 ≤ B ∧ (B ≠ 1 → 4 ≤ B)) ∧
    (B = 1 ∨ B ≤ -2 ∨ 4 ≤ B) ∧
    (B ≠ 1 → 2 ≤ |B|) := by
  rw [Int.modEq_iff_dvd] at hmod
  rcases hmod with ⟨m, hm⟩
  have hB : B = 1 - 3 * m := by omega
  refine ⟨?_, ?_, ?_⟩
  · intro hpos
    exact ⟨by omega, fun hne => by omega⟩
  · omega
  · intro hne
    rcases le_or_gt 0 B with hnonneg | hneg
    · rw [abs_of_nonneg hnonneg]; omega
    · rw [abs_of_neg hneg]; omega

/-- **Stage-`T2` Reduction of `conj:baryon-number-superselection` (`Γ_p = 0`):**
On any state space `ι` with integer baryon numbers `B : ι → ℤ`, energies `E : ι → R` over
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, proton state `p : ι` (`B p = 1`), and
allowed transitions `allowed : ι → Prop` generated by colour-singlet + `N_g = 3` `'t Hooft` steps
(`∃ k : ℤ, B i = B p + 3 * k`), assuming:
- `h_single_baryon_min`: `p` is the lowest `B = 1` state (`∀ i, B i = 1 → E p ≤ E i`), and
- `h_multi_cluster_floor`: every multi-(anti)baryon state with `2 ≤ |B i|` satisfies `E p ≤ E i`,
then `p` is the global ground state of the `B ≡ 1 [ZMOD 3]` sector and has zero energetically open
decay channels (`∀ i, allowed i → ¬ E i < E p`). -/
theorem proton_mod3_stability_from_cluster_floor
    {ι R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B : ι → ℤ) (E : ι → R) (p : ι) (allowed : ι → Prop)
    (hp : B p = 1)
    (h_allowed_mod3 : ∀ i : ι, allowed i → ∃ k : ℤ, B i = B p + 3 * k)
    (h_single_baryon_min : ∀ i : ι, B i = 1 → E p ≤ E i)
    (h_multi_cluster_floor : ∀ i : ι, 2 ≤ |B i| → E p ≤ E i) :
    (∀ i : ι, B i ≡ 1 [ZMOD 3] → E p ≤ E i) ∧
    (∀ i : ι, allowed i → ¬ E i < E p) := by
  have hground : ∀ i : ι, B i ≡ 1 [ZMOD 3] → E p ≤ E i := by
    intro i hmod
    by_cases h1 : B i = 1
    · exact h_single_baryon_min i h1
    · exact h_multi_cluster_floor i ((mod_three_class_one_minimality (B i) hmod).2.2 h1)
  refine ⟨hground, ?_⟩
  intro i hall
  rcases h_allowed_mod3 i hall with ⟨k, hk⟩
  have hmod : B i ≡ 1 [ZMOD 3] := by
    rw [hk, hp]
    exact (triality_additive_and_thooft_mod3_conservation 0 0 0 0 1 k (by ring) (by ring)).2
  exact not_lt_of_ge (hground i hmod)

end BaryonTrialitySuperselection

/-! ## Part II — `qou-ibck`: Cleared Frobenius Co-Casimir Trace Across All `p(6) = 11` Partitions -/

section N6CoCasimirTrace

/-- Balanced quantum integer `[k]_q` over `[CommRing R]` (`[0]_q = 0`, `[1]_q = 1`,
`[k+2]_q = (q + qi) [k+1]_q - [k]_q`). -/
def qIntBalRing {R : Type*} [CommRing R] (q qi : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | k + 2 => (q + qi) * qIntBalRing q qi (k + 1) - qIntBalRing q qi k

/-- Balanced quantum factorial `[6]_q! = ∏_{k=1}^6 [k]_q` over `[CommRing R]`. -/
def qFact6 {R : Type*} [CommRing R] (q qi : R) : R :=
  qIntBalRing q qi 1 * qIntBalRing q qi 2 * qIntBalRing q qi 3 *
    qIntBalRing q qi 4 * qIntBalRing q qi 5 * qIntBalRing q qi 6

/-- Product `∏_{h ∈ hs} [h]_q` of balanced quantum hook lengths over `[CommRing R]`. -/
def qHookListProd {R : Type*} [CommRing R] (q qi : R) : List ℕ → R
  | [] => 1
  | h :: tl => qIntBalRing q qi h * qHookListProd q qi tl

/-- Enumeration of all `p(6) = 11` partitions of `n = 6` in reverse-lexicographic order. -/
inductive Partition6 where
  | p6
  | p51
  | p42
  | p411
  | p33
  | p321
  | p3111
  | p222
  | p2211
  | p21111
  | p111111
  deriving DecidableEq, Repr

/-- Exhaustive list of the `11` partitions of `n = 6`. -/
def allPartitions6 : List Partition6 :=
  [.p6, .p51, .p42, .p411, .p33, .p321, .p3111, .p222, .p2211, .p21111, .p111111]

/-- Exact 6-cell Young-diagram hook-length multiset `h(i, j)` for each `λ ⊢ 6`. -/
def hooks6 : Partition6 → List ℕ
  | .p6      => [6, 5, 4, 3, 2, 1]
  | .p51     => [6, 4, 3, 2, 1, 1]
  | .p42     => [5, 4, 2, 1, 2, 1]
  | .p411    => [6, 3, 2, 1, 2, 1]
  | .p33     => [4, 3, 2, 3, 2, 1]
  | .p321    => [5, 3, 1, 3, 1, 1]
  | .p3111   => [6, 2, 1, 3, 2, 1]
  | .p222    => [4, 3, 3, 2, 2, 1]
  | .p2211   => [5, 2, 4, 1, 2, 1]
  | .p21111  => [6, 1, 4, 3, 2, 1]
  | .p111111 => [6, 5, 4, 3, 2, 1]

/-- Balanced cyclotomic Laurent factors `Φ₂, Φ₃, Φ₄, Φ₅, Φ₆ ∈ R[q, q⁻¹]`:
`Φ₂ = q + qi`, `Φ₃ = q² + 1 + qi²`, `Φ₄ = q² + qi²`,
`Φ₅ = q⁴ + q² + 1 + qi² + qi⁴`, `Φ₆ = q² - 1 + qi²`. -/
def cycPhi2 {R : Type*} [CommRing R] (q qi : R) : R := q + qi
def cycPhi3 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + 1 + qi ^ 2
def cycPhi4 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 + qi ^ 2
def cycPhi5 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 4 + q ^ 2 + 1 + qi ^ 2 + qi ^ 4
def cycPhi6 {R : Type*} [CommRing R] (q qi : R) : R := q ^ 2 - 1 + qi ^ 2

/-- Exact balanced `q`-hook dimension `dim_q(λ) ∈ R[q, q⁻¹]` for each `λ ⊢ 6`. -/
def dimQ6 {R : Type*} [CommRing R] (q qi : R) : Partition6 → R
  | .p6      => 1
  | .p51     => cycPhi5 q qi
  | .p42     => cycPhi3 q qi ^ 2 * cycPhi6 q qi
  | .p411    => cycPhi4 q qi * cycPhi5 q qi
  | .p33     => cycPhi5 q qi * cycPhi6 q qi
  | .p321    => cycPhi2 q qi ^ 3 * cycPhi4 q qi * cycPhi6 q qi
  | .p3111   => cycPhi4 q qi * cycPhi5 q qi
  | .p222    => cycPhi5 q qi * cycPhi6 q qi
  | .p2211   => cycPhi3 q qi ^ 2 * cycPhi6 q qi
  | .p21111  => cycPhi5 q qi
  | .p111111 => 1

/-- Least common denominator `D₆(q) = Φ₂³ Φ₃² Φ₄ Φ₅ Φ₆` of `{1 / dim_q(λ) : λ ⊢ 6}`. -/
def lcmDenomQ6 {R : Type*} [CommRing R] (q qi : R) : R :=
  cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi4 q qi * cycPhi5 q qi * cycPhi6 q qi

/-- Cleared cofactor `D₆(q) / dim_q(λ)` in `R[q, q⁻¹]` for each `λ ⊢ 6`. -/
def cofactorQ6 {R : Type*} [CommRing R] (q qi : R) : Partition6 → R
  | .p6      => lcmDenomQ6 q qi
  | .p51     => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi4 q qi * cycPhi6 q qi
  | .p42     => cycPhi2 q qi ^ 3 * cycPhi4 q qi * cycPhi5 q qi
  | .p411    => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi6 q qi
  | .p33     => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi4 q qi
  | .p321    => cycPhi3 q qi ^ 2 * cycPhi5 q qi
  | .p3111   => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi6 q qi
  | .p222    => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi4 q qi
  | .p2211   => cycPhi2 q qi ^ 3 * cycPhi4 q qi * cycPhi5 q qi
  | .p21111  => cycPhi2 q qi ^ 3 * cycPhi3 q qi ^ 2 * cycPhi4 q qi * cycPhi6 q qi
  | .p111111 => lcmDenomQ6 q qi

/-- Cleared `n = 6` Frobenius co-Casimir numerator `N₆(q) = ∑_{λ ⊢ 6} cofactorQ6(q, qi, λ)`. -/
def clearedCoCasimirNum6 {R : Type*} [CommRing R] (q qi : R) : R :=
  (allPartitions6.map (cofactorQ6 q qi)).sum

/-- Cyclotomic factorization of `[1]_q .. [6]_q` over `[CommRing R]` when `q * qi = 1`. -/
theorem qIntBalRing_one_to_six_factor {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    qIntBalRing q qi 1 = 1 ∧
    qIntBalRing q qi 2 = cycPhi2 q qi ∧
    qIntBalRing q qi 3 = cycPhi3 q qi ∧
    qIntBalRing q qi 4 = cycPhi2 q qi * cycPhi4 q qi ∧
    qIntBalRing q qi 5 = cycPhi5 q qi ∧
    qIntBalRing q qi 6 = cycPhi2 q qi * cycPhi3 q qi * cycPhi6 q qi := by
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 := by rw [hq]; norm_num
  have h1 : qIntBalRing q qi 1 = 1 := rfl
  have h2 : qIntBalRing q qi 2 = cycPhi2 q qi := by
    simp [qIntBalRing, cycPhi2]
  have h3 : qIntBalRing q qi 3 = cycPhi3 q qi := by
    change (q + qi) * qIntBalRing q qi 2 - qIntBalRing q qi 1 = cycPhi3 q qi
    rw [h2, h1]
    unfold cycPhi2 cycPhi3
    linear_combination 2 * hq
  have h4 : qIntBalRing q qi 4 = cycPhi2 q qi * cycPhi4 q qi := by
    change (q + qi) * qIntBalRing q qi 3 - qIntBalRing q qi 2 = cycPhi2 q qi * cycPhi4 q qi
    rw [h3, h2]
    unfold cycPhi2 cycPhi3 cycPhi4
    ring
  have h5 : qIntBalRing q qi 5 = cycPhi5 q qi := by
    change (q + qi) * qIntBalRing q qi 4 - qIntBalRing q qi 3 = cycPhi5 q qi
    rw [h4, h3]
    unfold cycPhi2 cycPhi3 cycPhi4 cycPhi5
    linear_combination 2 * (q ^ 2 + qi ^ 2) * hq + 2 * hq2
  have h6 : qIntBalRing q qi 6 = cycPhi2 q qi * cycPhi3 q qi * cycPhi6 q qi := by
    change (q + qi) * qIntBalRing q qi 5 - qIntBalRing q qi 4 =
      cycPhi2 q qi * cycPhi3 q qi * cycPhi6 q qi
    rw [h5, h4]
    unfold cycPhi2 cycPhi3 cycPhi4 cycPhi5 cycPhi6
    linear_combination -2 * (q + qi) * hq2
  exact ⟨h1, h2, h3, h4, h5, h6⟩

/-- **Division-Free `q`-Hook-Length Theorem Across All `11` Partitions of `n = 6` (`qou-ibck`):**
For every `λ : Partition6` and `q * qi = 1` over `[CommRing R]`, `hooks6 λ` has length `6` and
`dimQ6 q qi λ * ∏_{h ∈ hooks6 λ} [h]_q = [6]_q!`, while at `q = qi = 1` the Burnside sum of
squares evaluates to `6! = 720`. -/
theorem dimQ6_mul_hookProd_eq_qFact6 {R : Type*} [CommRing R]
    (q qi : R) (hq : q * qi = 1) :
    allPartitions6.length = 11 ∧
    (∀ lam : Partition6, (hooks6 lam).length = 6) ∧
    (∀ lam : Partition6, dimQ6 q qi lam * qHookListProd q qi (hooks6 lam) = qFact6 q qi) ∧
    ((allPartitions6.map (fun lam => dimQ6 (1 : ℤ) 1 lam ^ 2)).sum = 720) := by
  have hf := qIntBalRing_one_to_six_factor q qi hq
  rcases hf with ⟨h1, h2, h3, h4, h5, h6⟩
  refine ⟨by decide, ?_, ?_, by decide⟩
  · intro lam; cases lam <;> rfl
  · intro lam
    cases lam <;>
      simp only [dimQ6, hooks6, qHookListProd, qFact6, h1, h2, h3, h4, h5, h6] <;>
      ring

/-- **Exact Cofactor & Cleared `n = 6` Frobenius Co-Casimir Pin (`qou-ibck`):**
1. For every `λ : Partition6`, `cofactorQ6 q qi λ * dimQ6 q qi λ = lcmDenomQ6 q qi` identically;
2. Whenever `invDim : Partition6 → R` satisfies `dimQ6 q qi λ * invDim λ = 1` for all `λ : Partition6`
   and `coCasimir6 = ∑_{λ ∈ allPartitions6} invDim λ`, multiplying by `lcmDenomQ6 q qi` uniquely
   pins `lcmDenomQ6 q qi * coCasimir6 = clearedCoCasimirNum6 q qi` with zero free parameters;
3. At the classical point `q = qi = 1`, `lcmDenomQ6 1 1 = 720` and `clearedCoCasimirNum6 1 1 = 2365`
   (`144 * 2365 = 720 * 473`, matching `∑_{λ ⊢ 6} 1 / f^λ = 473 / 144`). -/
theorem cleared_n6_coCasimir_trace_pinned {R : Type*} [CommRing R]
    (q qi coCasimir6 : R) (invDim : Partition6 → R)
    (hinv : ∀ lam : Partition6, dimQ6 q qi lam * invDim lam = 1)
    (hsum : coCasimir6 = (allPartitions6.map invDim).sum) :
    (∀ lam : Partition6, cofactorQ6 q qi lam * dimQ6 q qi lam = lcmDenomQ6 q qi) ∧
    lcmDenomQ6 q qi * coCasimir6 = clearedCoCasimirNum6 q qi ∧
    lcmDenomQ6 (1 : ℤ) 1 = 720 ∧
    clearedCoCasimirNum6 (1 : ℤ) 1 = 2365 ∧
    (144 * 2365 : ℤ) = 720 * 473 := by
  have hcof : ∀ lam : Partition6, cofactorQ6 q qi lam * dimQ6 q qi lam = lcmDenomQ6 q qi := by
    intro lam
    cases lam <;> simp only [cofactorQ6, dimQ6, lcmDenomQ6] <;> ring
  have hterm : ∀ lam : Partition6, lcmDenomQ6 q qi * invDim lam = cofactorQ6 q qi lam := by
    intro lam
    calc
      lcmDenomQ6 q qi * invDim lam = (cofactorQ6 q qi lam * dimQ6 q qi lam) * invDim lam := by
        rw [hcof lam]
      _ = cofactorQ6 q qi lam * (dimQ6 q qi lam * invDim lam) := by ring
      _ = cofactorQ6 q qi lam := by rw [hinv lam, mul_one]
  refine ⟨hcof, ?_, by decide, by decide, by decide⟩
  rw [hsum]
  unfold clearedCoCasimirNum6 allPartitions6
  simp only [List.map, List.sum_cons, List.sum_nil, add_zero]
  rw [mul_add, mul_add, mul_add, mul_add, mul_add, mul_add, mul_add, mul_add, mul_add, mul_add]
  simp only [hterm]

/-- **Strict Positivity of All `11` `q`-Hook Dimensions and Cleared `n = 6` Co-Casimir Factors
Across Locally Varying Patches `q(x) > 1` (`[IsStrictOrderedRing R]`):**
For any local patch value `1 < q` with `q * qi = 1`, `0 < qi`, `0 < cycPhi6 q qi`
(`q² - 1 + qi² = (q - qi)² + 1 > 0`), `0 < lcmDenomQ6 q qi`, `0 < clearedCoCasimirNum6 q qi`, and
`0 < dimQ6 q qi λ` for every `λ : Partition6`. -/
theorem n6_coCasimir_strict_pos_across_local_patches
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq1 : 1 < q) (hq : q * qi = 1) :
    0 < lcmDenomQ6 q qi ∧
    0 < clearedCoCasimirNum6 q qi ∧
    (∀ lam : Partition6, 0 < dimQ6 q qi lam) := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    rcases lt_trichotomy 0 qi with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at hq; linarith
    · have : q * qi < 0 := by nlinarith
      linarith
  have hq2 : 0 < q ^ 2 := by rw [sq]; exact mul_pos hq0 hq0
  have hqi2 : 0 < qi ^ 2 := by rw [sq]; exact mul_pos hqi0 hqi0
  have hq4 : 0 < q ^ 4 := by
    have : q ^ 4 = q ^ 2 * q ^ 2 := by ring
    rw [this]; exact mul_pos hq2 hq2
  have hqi4 : 0 < qi ^ 4 := by
    have : qi ^ 4 = qi ^ 2 * qi ^ 2 := by ring
    rw [this]; exact mul_pos hqi2 hqi2
  have hphi2 : 0 < cycPhi2 q qi := by unfold cycPhi2; linarith
  have hphi3 : 0 < cycPhi3 q qi := by unfold cycPhi3; linarith
  have hphi4 : 0 < cycPhi4 q qi := by unfold cycPhi4; linarith
  have hphi5 : 0 < cycPhi5 q qi := by unfold cycPhi5; linarith
  have hphi6 : 0 < cycPhi6 q qi := by
    have h6eq : cycPhi6 q qi = (q - qi) ^ 2 + 1 := by
      unfold cycPhi6
      linear_combination 2 * hq
    have hsq_nonneg : 0 ≤ (q - qi) ^ 2 := by nlinarith
    linarith
  have hphi2_3 : 0 < cycPhi2 q qi ^ 3 := by
    have : cycPhi2 q qi ^ 3 = cycPhi2 q qi * (cycPhi2 q qi * cycPhi2 q qi) := by ring
    rw [this]; exact mul_pos hphi2 (mul_pos hphi2 hphi2)
  have hphi3_2 : 0 < cycPhi3 q qi ^ 2 := by
    rw [sq]; exact mul_pos hphi3 hphi3
  have hlcm : 0 < lcmDenomQ6 q qi := by
    unfold lcmDenomQ6
    exact mul_pos (mul_pos (mul_pos (mul_pos hphi2_3 hphi3_2) hphi4) hphi5) hphi6
  have hcof_pos : ∀ lam : Partition6, 0 < cofactorQ6 q qi lam := by
    intro lam
    cases lam
    · exact hlcm
    · unfold cofactorQ6; exact mul_pos (mul_pos (mul_pos hphi2_3 hphi3_2) hphi4) hphi6
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi4) hphi5
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi3_2) hphi6
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi3_2) hphi4
    · unfold cofactorQ6; exact mul_pos hphi3_2 hphi5
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi3_2) hphi6
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi3_2) hphi4
    · unfold cofactorQ6; exact mul_pos (mul_pos hphi2_3 hphi4) hphi5
    · unfold cofactorQ6; exact mul_pos (mul_pos (mul_pos hphi2_3 hphi3_2) hphi4) hphi6
    · exact hlcm
  have hnum : 0 < clearedCoCasimirNum6 q qi := by
    unfold clearedCoCasimirNum6 allPartitions6
    simp only [List.map, List.sum_cons, List.sum_nil, add_zero]
    have p0 := hcof_pos .p6
    have p1 := hcof_pos .p51
    have p2 := hcof_pos .p42
    have p3 := hcof_pos .p411
    have p4 := hcof_pos .p33
    have p5 := hcof_pos .p321
    have p6' := hcof_pos .p3111
    have p7 := hcof_pos .p222
    have p8 := hcof_pos .p2211
    have p9 := hcof_pos .p21111
    have p10 := hcof_pos .p111111
    linarith
  refine ⟨hlcm, hnum, ?_⟩
  intro lam
  cases lam
  · unfold dimQ6; norm_num
  · unfold dimQ6; exact hphi5
  · unfold dimQ6; exact mul_pos hphi3_2 hphi6
  · unfold dimQ6; exact mul_pos hphi4 hphi5
  · unfold dimQ6; exact mul_pos hphi5 hphi6
  · unfold dimQ6; exact mul_pos (mul_pos hphi2_3 hphi4) hphi6
  · unfold dimQ6; exact mul_pos hphi4 hphi5
  · unfold dimQ6; exact mul_pos hphi5 hphi6
  · unfold dimQ6; exact mul_pos hphi3_2 hphi6
  · unfold dimQ6; exact hphi5
  · unfold dimQ6; norm_num

end N6CoCasimirTrace

/-! ## Part III — `qou-8p1e`: `S_4` Marked-Pair Exclusion & Minimal-Premise Independence -/

section MarkedPairPremiseIndependence

/-- Klein-four generator `g₁(v₀, v₁, v₂) = (v₀, -v₁, -v₂)` of `V₄ ⊂ A₄ ⊂ S₄` on `R³`. -/
def a4Flip1 {R : Type*} [CommRing R] (v : Fin 3 → R) : Fin 3 → R
  | ⟨0, _⟩ => v 0
  | ⟨1, _⟩ => -v 1
  | ⟨2, _⟩ => -v 2

/-- Klein-four generator `g₂(v₀, v₁, v₂) = (-v₀, v₁, -v₂)` of `V₄ ⊂ A₄ ⊂ S₄` on `R³`. -/
def a4Flip2 {R : Type*} [CommRing R] (v : Fin 3 → R) : Fin 3 → R
  | ⟨0, _⟩ => -v 0
  | ⟨1, _⟩ => v 1
  | ⟨2, _⟩ => -v 2

/-- Alternating 3-cycle generator `c₃(v₀, v₁, v₂) = (v₁, v₂, v₀)` of `A₄ ⊂ S₄` on `R³`. -/
def a4Cycle3 {R : Type*} [CommRing R] (v : Fin 3 → R) : Fin 3 → R
  | ⟨0, _⟩ => v 1
  | ⟨1, _⟩ => v 2
  | ⟨2, _⟩ => v 0

/-- **`A₄` Has Zero Invariant Projective Lines in `R³` (`qou-8p1e` Scope-(b) Obstruction Core):**
1. Over any `[CommRing R]`, if `v : Fin 3 → R` is scaled into itself by `a4Flip1`, `a4Flip2`, and
   `a4Cycle3` (which occurs for every projective point in an `S_4`-orbit of size `≤ 2`, since the
   point stabilizer has index `≤ 2` in `S_4` and therefore contains the unique index-2 subgroup
   `A_4`), then `2 * (v 0)² = 0 ∧ 2 * (v 1)² = 0 ∧ 2 * (v 2)² = 0`.
2. Consequently, over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `v = 0`
   (no projective point `[v₀ : v₁ : v₂] ∈ ℙ²` has `S_4`-orbit size `≤ 2`), whereas the coordinate
   axes `(1, 0, 0), (0, 1, 0), (0, 0, 1)` form an `A_4`/`S_4` projective orbit of size `3`. -/
theorem a4_no_invariant_projective_line_in_three_space {R : Type*} [CommRing R]
    (v : Fin 3 → R) (lam1 lam2 mu : R)
    (hg1 : ∀ k : Fin 3, a4Flip1 v k = lam1 * v k)
    (hg2 : ∀ k : Fin 3, a4Flip2 v k = lam2 * v k)
    (hc3 : ∀ k : Fin 3, a4Cycle3 v k = mu * v k) :
    2 * v 0 ^ 2 = 0 ∧ 2 * v 1 ^ 2 = 0 ∧ 2 * v 2 ^ 2 = 0 := by
  have h10 := hg1 0; simp only [a4Flip1] at h10
  have h11 := hg1 1; simp only [a4Flip1] at h11
  have h12 := hg1 2; simp only [a4Flip1] at h12
  have h20 := hg2 0; simp only [a4Flip2] at h20
  have h21 := hg2 1; simp only [a4Flip2] at h21
  have hc0 := hc3 0; simp only [a4Cycle3] at hc0
  have hc1 := hc3 1; simp only [a4Cycle3] at hc1
  have hc2 := hc3 2; simp only [a4Cycle3] at hc2
  have hp01 : 2 * (v 0 * v 1) = 0 := by linear_combination v 1 * h10 - v 0 * h11
  have hp02 : 2 * (v 0 * v 2) = 0 := by linear_combination v 2 * h10 - v 0 * h12
  have hp12' : 2 * (v 1 * v 2) = 0 := by
    have h22 := hg2 2; simp only [a4Flip2] at h22
    linear_combination v 2 * h21 - v 1 * h22
  refine ⟨?_, ?_, ?_⟩
  · linear_combination 2 * v 0 * hc2 + mu * hp02
  · linear_combination 2 * v 1 * hc0 + mu * hp01
  · linear_combination 2 * v 2 * hc1 + mu * hp12'

/-- Data record for a Bring (`g_src = 4`) → genus-`g_norm` degeneration candidate (`qou-8p1e`),
testing the three independent premises `H1`, `H2`, `H3` of the marked-pair exclusion. -/
structure PinchDegenerationCandidate (R : Type*) [CommRing R] where
  gArith : ℕ
  nodes : ℕ
  gNorm : ℕ
  markedPoints : ℕ
  survivingGroupOrder : ℕ
  orbitSize : ℕ
  isNonHyperellipticP2 : Bool
  p2OrbitRep : Fin 3 → R
  lam1 : R
  lam2 : R
  mu : R
  h_genus_bookkeeping : gNorm + nodes = gArith ∧ markedPoints = 2 * nodes
  h_orbit_bound : 1 ≤ orbitSize ∧ orbitSize ≤ markedPoints

/-- **Premise `H1`:** Single non-separating node pinch from `g_arith = 4` to `g_norm = 3`
(`nodes = 1`, `markedPoints = 2`). -/
def PremiseH1 {R : Type*} [CommRing R] (C : PinchDegenerationCandidate R) : Prop :=
  C.gArith = 4 ∧ C.nodes = 1

/-- **Premise `H2`:** Full faithful `S_4` (`|S_4| = 24`) survives on the normalization, so any
orbit of size `≤ 2` has stabilizer containing `A_4` (order `12`). -/
def PremiseH2 {R : Type*} [CommRing R] (C : PinchDegenerationCandidate R) : Prop :=
  C.survivingGroupOrder = 24

/-- **Premise `H3`:** The normalization is non-hyperelliptic (`isNonHyperellipticP2 = true`), so
its canonical model embeds in `ℙ²` with non-zero representative `p2OrbitRep` stabilized
projectively by `A_4` whenever `survivingGroupOrder = 24 ∧ orbitSize ≤ 2`. -/
def PremiseH3 {R : Type*} [CommRing R] (C : PinchDegenerationCandidate R) : Prop :=
  C.isNonHyperellipticP2 = true ∧
  (C.p2OrbitRep 0 ≠ 0 ∨ C.p2OrbitRep 1 ≠ 0 ∨ C.p2OrbitRep 2 ≠ 0) ∧
  (C.survivingGroupOrder = 24 → C.orbitSize ≤ 2 →
    (∀ k : Fin 3, a4Flip1 C.p2OrbitRep k = C.lam1 * C.p2OrbitRep k) ∧
    (∀ k : Fin 3, a4Flip2 C.p2OrbitRep k = C.lam2 * C.p2OrbitRep k) ∧
    (∀ k : Fin 3, a4Cycle3 C.p2OrbitRep k = C.mu * C.p2OrbitRep k))

/-- **Joint Scope-(b) Exclusion (`H1 ∧ H2 ∧ H3 → False`, `qou-8p1b` / `qou-8p1e`):**
Over every strictly ordered commutative ring `R`, no `PinchDegenerationCandidate R` can satisfy
`PremiseH1`, `PremiseH2`, and `PremiseH3` simultaneously. -/
theorem marked_pair_three_premises_inconsistent
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (C : PinchDegenerationCandidate R)
    (h1 : PremiseH1 C) (h2 : PremiseH2 C) (h3 : PremiseH3 C) : False := by
  have hm2 : C.markedPoints = 2 := by
    have hb := C.h_genus_bookkeeping.2
    have hn1 := h1.2
    omega
  have horb2 : C.orbitSize ≤ 2 := by
    have hob := C.h_orbit_bound.2
    omega
  have ha4 := h3.2.2 h2 horb2
  have hsq0 :=
    a4_no_invariant_projective_line_in_three_space C.p2OrbitRep C.lam1 C.lam2 C.mu
      ha4.1 ha4.2.1 ha4.2.2
  have hv0 : C.p2OrbitRep 0 = 0 := by nlinarith [hsq0.1]
  have hv1 : C.p2OrbitRep 1 = 0 := by nlinarith [hsq0.2.1]
  have hv2 : C.p2OrbitRep 2 = 0 := by nlinarith [hsq0.2.2]
  rcases h3.2.1 with hne0 | hne1 | hne2
  · exact hne0 hv0
  · exact hne1 hv1
  · exact hne2 hv2

/-- **Escape 1 Witness (Drop `H3` only — Hyperelliptic Genus-3 Target `y² = x⁸ + 14 x⁴ + 1`):**
Satisfies `H1` (`g_arith = 4 → g_norm = 3`, `1` node, `2` marked points) and `H2` (faithful `S_4`
of order `24` inside `|Aut| = 48`), while dropping `H3` (`isNonHyperellipticP2 = false`). -/
def escapeDropH3_hyperelliptic (R : Type*) [CommRing R] : PinchDegenerationCandidate R where
  gArith := 4
  nodes := 1
  gNorm := 3
  markedPoints := 2
  survivingGroupOrder := 24
  orbitSize := 2
  isNonHyperellipticP2 := false
  p2OrbitRep := fun _ => 0
  lam1 := 1
  lam2 := 1
  mu := 1
  h_genus_bookkeeping := ⟨by decide, by decide⟩
  h_orbit_bound := ⟨by decide, by decide⟩

/-- **Escape 2 Witness (Drop `H1` only — Multi-Node `δ = 3` Pinch Supplying `6 ≥ 3` Marked Points):**
Satisfies `H2` (faithful `S_4` of order `24`) and `H3` (non-hyperelliptic `ℙ²` embedding with the
size-`3` coordinate-axis orbit `[1 : 0 : 0]`, `orbitSize = 3 ≤ 6`), while dropping `H1`
(`nodes = 3 ≠ 1`). -/
def escapeDropH1_threeNode (R : Type*) [CommRing R] : PinchDegenerationCandidate R where
  gArith := 6
  nodes := 3
  gNorm := 3
  markedPoints := 6
  survivingGroupOrder := 24
  orbitSize := 3
  isNonHyperellipticP2 := true
  p2OrbitRep := fun k => if k = 0 then 1 else 0
  lam1 := 1
  lam2 := -1
  mu := 1
  h_genus_bookkeeping := ⟨by decide, by decide⟩
  h_orbit_bound := ⟨by decide, by decide⟩

/-- **Escape 3 Witness (Drop `H2` only — Non-Faithful `S_4 / V_4 ≅ S_3` Action of Order `6`):**
Satisfies `H1` (`g_arith = 4 → g_norm = 3`, `1` node, `2` marked points) and `H3`
(non-hyperelliptic `ℙ²` embedding where the quotient `S_3` fixes the symmetric diagonal line
`[1 : 1 : 1]`), while dropping `H2` (`survivingGroupOrder = 6 ≠ 24`). -/
def escapeDropH2_quotientS3 (R : Type*) [CommRing R] : PinchDegenerationCandidate R where
  gArith := 4
  nodes := 1
  gNorm := 3
  markedPoints := 2
  survivingGroupOrder := 6
  orbitSize := 1
  isNonHyperellipticP2 := true
  p2OrbitRep := fun _ => 1
  lam1 := 1
  lam2 := 1
  mu := 1
  h_genus_bookkeeping := ⟨by decide, by decide⟩
  h_orbit_bound := ⟨by decide, by decide⟩

/-- **Minimal-Premise Independence Theorem (`qou-8p1e`):**
While `PremiseH1 ∧ PremiseH2 ∧ PremiseH3` is inconsistent (`marked_pair_three_premises_inconsistent`),
dropping any single premise among `{H1, H2, H3}` yields a consistent Stage-`T2` model over every
strictly ordered commutative ring `R`:
1. `escapeDropH3_hyperelliptic R` satisfies `H1 ∧ H2 ∧ ¬H3`;
2. `escapeDropH1_threeNode R` satisfies `¬H1 ∧ H2 ∧ H3`;
3. `escapeDropH2_quotientS3 R` satisfies `H1 ∧ ¬H2 ∧ H3`. -/
theorem marked_pair_minimal_premise_independence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (PremiseH1 (escapeDropH3_hyperelliptic R) ∧
      PremiseH2 (escapeDropH3_hyperelliptic R) ∧
      ¬PremiseH3 (escapeDropH3_hyperelliptic R)) ∧
    (¬PremiseH1 (escapeDropH1_threeNode R) ∧
      PremiseH2 (escapeDropH1_threeNode R) ∧
      PremiseH3 (escapeDropH1_threeNode R)) ∧
    (PremiseH1 (escapeDropH2_quotientS3 R) ∧
      ¬PremiseH2 (escapeDropH2_quotientS3 R) ∧
      PremiseH3 (escapeDropH2_quotientS3 R)) := by
  refine ⟨⟨⟨rfl, rfl⟩, rfl, ?_⟩, ⟨?_, rfl, ?_⟩, ⟨⟨rfl, rfl⟩, ?_, ?_⟩⟩
  · intro h3
    have hfalse : false = true := h3.1
    cases hfalse
  · intro h1
    have h31 : (3 : ℕ) = 1 := h1.2
    omega
  · refine ⟨rfl, Or.inl (by simp [escapeDropH1_threeNode]), ?_⟩
    intro _ horb
    simp [escapeDropH1_threeNode] at horb
  · intro h2
    have h624 : (6 : ℕ) = 24 := h2
    omega
  · refine ⟨rfl, Or.inl (by simp [escapeDropH2_quotientS3]), ?_⟩
    intro h24 _
    simp [escapeDropH2_quotientS3] at h24

end MarkedPairPremiseIndependence

end QOU.EightfoldWay.BaryonTrialitySuperselectionAndN6CoCasimir
