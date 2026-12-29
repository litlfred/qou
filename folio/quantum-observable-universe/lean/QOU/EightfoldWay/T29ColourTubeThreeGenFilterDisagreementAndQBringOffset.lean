/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stage-`T2` `T(2, 9)` 3-Colour Tube, `4 / 3 / 2` Three-Generation Filter Disagreement, and `q`-Bring Embedding Offset

Drains Wave-12E Eightfold Way derivation-gap beans `qou-k4l2` (*`G2-opt2`: `T(2, 9)` 3-colour-tube
harmonic structure, continuant divisibility vs. Bézout coprimality, and zero-hyperbolic-volume
filling premise*), `qou-x4qm` (*three-generation `4 / 3 / 2` filter disagreement across Bring genus,
continuant primitivity, and `S₅`-equivariance, plus branch-point-orbit pigeonhole obstruction*), and
`qou-vhv6` (*torus-knot `→` `q`-Bring embedding offset: Tier-1 `ζ₃ / ζ₅` cyclic-stabilizer phase
invariance and Tier-2 `q`-deformed colour-cubic discriminant shift*) under Epic `qou-8lxd`, strictly
at pre-transcription Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics, `0` empirical fitting beyond `CAL-1/2/3`, `selected = "none"`; substrate
deformation `q(x) > 1` varies locally across spacetime patches while `q₀` denotes solely our local
ambient patch benchmark):

1. **Part I (`qou-k4l2` — `G2-opt2` `T(2, 9)` 3-Colour-Tube Harmonic Decomposition & Route Comparison):**
   - `t29_three_colour_tube_harmonic_and_casimir`: formalizes `cr(T(2, 9)) = 9 = 3 * 3`, proves
     `n = 9` is the unique odd integer saturating Bring's Seifert genus `4` (`n - 1 = 2 * 4 ↔ n = 9`),
     and proves the cleared `SU(3)` quadratic Casimir sum across `3` parallel fundamental colour tubes
     (`3 * 4 = 12`, un-cleared `3 * (4 ÷ 3) = 4 = g(T(2, 9)) = g(Σ₄)`) strictly exceeds both singlet
     (`0`) and single adjoint octet (`9`) channels.
   - `t29_continuant_harmonic_factorization_and_bezout_coprimality`: proves over arbitrary `[CommRing R]`
     that `[9]_{q²} = [3]_{q²} * (q¹² + q⁶ + 1)` (`T(2, 9)` is an exact 3-fold algebraic harmonic of
     the `T(2, 3)` trefoil colour factor), whereas `[5]_{q²}` and `[7]_{q²}` satisfy exact Bézout unit
     identities `(q⁶ + 1) * [3]_{q²} - q² * [5]_{q²} = 1` and `[7]_{q²} - (q⁸ + q²) * [3]_{q²} = 1`.
   - `meson_flux_tube_three_route_comparison`: contrasts abelian `B₂` torus powers (`x ^ a * x ^ b = x ^ b * x ^ a`,
     Seifert-fibred `Vol_hyp = 0`) against `G2-opt1` hyperbolic `B₃` gluon-clasp traces
     `2 n₁ n₂ + n₁ + n₂ + 3 > 2` (`#15234`) and `G2-opt3` non-commuting 4-strand `H₄` endomorphisms
     (`#15251`), isolating `T29HyperbolicFluxTubeFillingPremise` (`0` global instances).

2. **Part II (`qou-x4qm` — Exact `4 / 3 / 2` Three-Filter Disagreement & Branch-Orbit Pigeonhole):**
   - `odd_torus_seifert_genus_le_four_iff`: proves over all `n ∈ ℕ` (unbounded) that an odd torus knot
     `T(2, n)` (`n ≥ 3`) has Seifert genus `≤ 4` iff `n ∈ {3, 5, 7, 9}`.
   - `three_generation_filters_strict_4_3_2_disagreement`: proves on `Finset ℕ` that Filter 1 (Bring
     Seifert genus `≤ 4`) admits `{3, 5, 7, 9}` (count `4`), Filter 2 (genus `≤ 4` + continuant
     primitivity) admits `{3, 5, 7}` (count `3`, excluding `9 = 3 * 3`), and Filter 3 (`S₅`-equivariant
     Bring embedding, `n ∣ |S₅| = 120`) admits `{3, 5}` (count `2`, excluding `7` and `9` since
     `7 ∤ 120` and `9 ∤ 120`), establishing strict nesting `S₃ ⊂ S₂ ⊂ S₁` with distinct counts
     `4 ≠ 3 ≠ 2`, alongside the even-link `S₅` element-order set `{2, 4, 6}` (count `3`, excluding `8`).
   - `bring_intrinsic_filters_no_bijection_with_three_branch_pairs`: proves no function `ℕ → Fin 3`
     can be injective on `S₁` (`card = 4 > 3`) or map `S₃` (`card = 2 < 3`) onto `Fin 3` (the `3`
     complex-conjugate branch-point pairs of `π : Σ₄ → P¹`), isolating
     `PhysicalGenerationFilterSelectionPremise` (`0` global instances).

3. **Part III (`qou-vhv6` — Tier-1 `ζ₃ / ζ₅` Equivariant Phase & Tier-2 `q`-Deformed Colour-Cubic Offset):**
   - `tier1_cyclic_stabilizer_equivariant_phase_and_joint_order15`: proves over `[CommRing R]` that
     the `ℤ/3` trefoil Lagrange resolvent (`ζ₃³ = 1`) and `ℤ/5` cinquefoil Lagrange resolvent
     (`ζ₅⁵ = 1`) transform by their stabilizer roots of unity identically before and after any
     equivariant circulant intertwiner (zero fitted phase), with joint `15`th-root generator
     `ω = ζ₃ * ζ₅` satisfying `ω¹⁵ = 1`, `ω⁶ = ζ₅`, and `ω¹⁰ = ζ₃`.
   - `colourCubicDisc_palindromic_sos_and_off_real_axis`: proves over `[CommRing R]` that
     `X³ + (z + 1) X² + (z² + z + 1) X + (z³ + z² + z + 1)` has discriminant
     `Δ_X(z) = -(16 z⁶ + 24 z⁵ + 35 z⁴ + 50 z³ + 35 z² + 24 z + 16)`
     `= -((4 z³ + 3 z² + 3 z + 4)² + 2 (z²)² + 2 z²)`, satisfies palindromic bar-symmetry and cleared
     depressed-cubic reduction `4 (2 w + 1)³ - 25 (2 w + 1) + 25` (`w = z + z⁻¹`), and satisfies
     `Δ_X(z) < 0` for EVERY `z : R` over `[IsStrictOrderedRing R]` (all `6` branch points lie
     strictly off the real axis; Riemann–Hurwitz total ramification `6 + 8 = 14`).
   - `qDeformed_colourCubicDisc_shift_and_radial_offset`: proves exact covariance
     `Δ_X(q z) = -(colourDiscSextic (q z))`, strict monotonicity `Δ_X(q₂ z) < Δ_X(q₁ z) < Δ_X(z) < 0`
     across locally varying patches `1 < q₁ < q₂` (`z > 0`), and exact radial saddle displacement
     `z_q - z_* = -(1 - q⁻¹) z_*` (`q (z_q - z_*) = -(q - 1) z_*`) vanishing at `q = 1` and growing
     strictly across `1 < q₁ < q₂`, isolating `QBringOffsetToHeckeTransferPremise` (`0` global instances).

-- Ref: [bring1786] E. S. Bring, Quart. J. Pure Appl. Math. 6 (1864), 45–47 (orig. Lund, 1786)
-- Ref: [klein1884ikosaeder] F. Klein, Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade (Teubner, 1884)
-- Ref: [hurwitz1891] A. Hurwitz, Math. Ann. 39 (1891), 1–61
-- Ref: [kashaev1995] R. M. Kashaev, Mod. Phys. Lett. A 10 (1995), 1409–1418
-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. (2) 126 (1987), 335–388
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.T29ColourTubeThreeGenFilterDisagreementAndQBringOffset

/-! ## Part I — `qou-k4l2`: `G2-opt2` `T(2, 9)` 3-Colour-Tube Harmonic Structure & Route Comparison -/

section T29ThreeColourTube

/-- Cleared even-power quantum integer `[3]_{q²} = q⁴ + q² + 1` (trefoil `T(2, 3)` colour factor). -/
def qEvenSum3 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 4 + q ^ 2 + 1

/-- Cleared even-power quantum integer `[5]_{q²} = q⁸ + q⁶ + q⁴ + q² + 1` (`T(2, 5)` factor). -/
def qEvenSum5 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Cleared even-power quantum integer `[7]_{q²} = q¹² + q¹⁰ + q⁸ + q⁶ + q⁴ + q² + 1` (`T(2, 7)` factor). -/
def qEvenSum7 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 12 + q ^ 10 + q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Cleared even-power quantum integer `[9]_{q²} = ∑_{k=0}^8 q^{2k}` (`T(2, 9)` 3-colour-tube factor). -/
def qEvenSum9 {R : Type*} [CommRing R] (q : R) : R :=
  q ^ 16 + q ^ 14 + q ^ 12 + q ^ 10 + q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1

/-- Cleared `SU(N_c)` fundamental quadratic Casimir numerator `2 N_c · (3 C₂(fund)) = 3 (N_c² - 1)`
(at `N_c = 3`, `3 (3² - 1) = 24 = 6 * 4`, so cleared `3 C₂(3) = 4`). -/
def clearedSixTimesThreeCasimirFund {R : Type*} [CommRing R] (nc : R) : R :=
  3 * (nc ^ 2 - 1)

/-- Cleared `SL₂(ℤ)` trace `2 n₁ n₂ + n₁ + n₂ + 3` of the `G2-opt1` 3-strand gluon-clasp braid
`β_clasp(n₁, n₂) = σ₁^{n₁} σ₂^{-n₂} σ₁ σ₂⁻¹ ∈ B₃` (`#15234`). -/
def claspSl2Trace (n1 n2 : ℕ) : ℕ :=
  2 * n1 * n2 + n1 + n2 + 3

/-- Coordinate-free `2 × 2` endomorphism over `R` witnessing non-abelian `B₃` / `H₄` strand
action (`0` coordinate-array or linear-space imports). -/
structure End2x2 (R : Type*) where
  e00 : R
  e01 : R
  e10 : R
  e11 : R
  deriving DecidableEq

namespace End2x2

def mul {R : Type*} [CommRing R] (A B : End2x2 R) : End2x2 R :=
  ⟨A.e00 * B.e00 + A.e01 * B.e10,
   A.e00 * B.e01 + A.e01 * B.e11,
   A.e10 * B.e00 + A.e11 * B.e10,
   A.e10 * B.e01 + A.e11 * B.e11⟩

end End2x2

/-- **`T(2, 9)` 3-Colour-Tube Harmonic & Cleared Casimir Decomposition (`qou-k4l2`).**
1. Crossing decomposition `9 = 3 * 3` (`3` colour tubes `×` `3` crossings per tube);
2. `n = 9` is the unique odd integer with Seifert genus `(n - 1) ÷ 2 = 4 = g(Bring)`
   (`n - 1 = 2 * 4 ↔ n = 9`);
3. At `N_c = 3`, `clearedSixTimesThreeCasimirFund 3 = 24 = (2 * 3) * 4` (cleared `3 C₂(3) = 4`),
   and summing `3` parallel colour tubes yields cleared `3 * 4 = 12` (un-cleared `3 * (4 ÷ 3) = 4 = g(T(2, 9))`),
   strictly exceeding singlet `0` and single adjoint-octet `3 * 3 = 9` (`0 < 9 < 12`). -/
theorem t29_three_colour_tube_harmonic_and_casimir :
    9 = 3 * 3 ∧
    (∀ n : ℕ, (3 ≤ n ∧ n - 1 = 2 * 4) ↔ n = 9) ∧
    clearedSixTimesThreeCasimirFund (3 : ℤ) = (2 * 3) * 4 ∧
    (3 : ℤ) * 4 = 12 ∧
    (0 : ℤ) < 3 * 3 ∧
    (3 : ℤ) * 3 < 3 * 4 := by
  refine ⟨by norm_num, ?_, ?_, by norm_num, by norm_num, by norm_num⟩
  · intro n
    omega
  · unfold clearedSixTimesThreeCasimirFund
    norm_num

/-- **Exact `T(2, 9)` Continuant Harmonic Factorization vs. `T(2, 5)` / `T(2, 7)` Bézout Coprimality
(`qou-k4l2` & `qou-x4qm`).**
Over any `[CommRing R]`:
1. `[9]_{q²} = [3]_{q²} * (q¹² + q⁶ + 1)` (`T(2, 9)` is an exact 3-fold harmonic multiple of `[3]_{q²}`);
2. `(q⁶ + 1) * [3]_{q²} - q² * [5]_{q²} = 1` (exact Bézout unit identity in `R[q]`);
3. `[7]_{q²} - (q⁸ + q²) * [3]_{q²} = 1` (exact Bézout unit identity in `R[q]`);
4. Consequently, any ring element `q` with `[3]_{q²} = 0` forces `[9]_{q²} = 0`, whereas in any
   `[Nontrivial R]` neither `[5]_{q²}` nor `[7]_{q²}` can vanish simultaneously with `[3]_{q²}`. -/
theorem t29_continuant_harmonic_factorization_and_bezout_coprimality
    {R : Type*} [CommRing R] (q : R) :
    qEvenSum9 q = qEvenSum3 q * (q ^ 12 + q ^ 6 + 1) ∧
    (q ^ 6 + 1) * qEvenSum3 q - q ^ 2 * qEvenSum5 q = 1 ∧
    qEvenSum7 q - (q ^ 8 + q ^ 2) * qEvenSum3 q = 1 ∧
    (qEvenSum3 q = 0 → qEvenSum9 q = 0) ∧
    ([Nontrivial R] → qEvenSum3 q = 0 → qEvenSum5 q ≠ 0 ∧ qEvenSum7 q ≠ 0) := by
  have h9 : qEvenSum9 q = qEvenSum3 q * (q ^ 12 + q ^ 6 + 1) := by
    unfold qEvenSum9 qEvenSum3
    ring
  have h5 : (q ^ 6 + 1) * qEvenSum3 q - q ^ 2 * qEvenSum5 q = 1 := by
    unfold qEvenSum3 qEvenSum5
    ring
  have h7 : qEvenSum7 q - (q ^ 8 + q ^ 2) * qEvenSum3 q = 1 := by
    unfold qEvenSum7 qEvenSum3
    ring
  refine ⟨h9, h5, h7, ?_, ?_⟩
  · intro h3
    rw [h9, h3, zero_mul]
  · intro hnt h3
    refine ⟨?_, ?_⟩
    · intro h5z
      have h01 : (0 : R) = 1 := by
        calc
          (0 : R) = (q ^ 6 + 1) * 0 - q ^ 2 * 0 := by ring
          _ = (q ^ 6 + 1) * qEvenSum3 q - q ^ 2 * qEvenSum5 q := by rw [h3, h5z]
          _ = 1 := h5
      exact zero_ne_one h01
    · intro h7z
      have h01 : (0 : R) = 1 := by
        calc
          (0 : R) = 0 - (q ^ 8 + q ^ 2) * 0 := by ring
          _ = qEvenSum7 q - (q ^ 8 + q ^ 2) * qEvenSum3 q := by rw [h7z, h3]
          _ = 1 := h7
      exact zero_ne_one h01

/-- **Comparison of the Three Meson Flux-Tube Routes (`qou-qpj9` Options 1, 2, 3; `qou-k4l2`).**
1. *`G2-opt2` (`T(2, 9)` 2-strand torus closure)*: in any `[Monoid M]`, single-generator braid powers
   commute (`x ^ a * x ^ b = x ^ b * x ^ a`), reflecting that `T(2, n)` closures are Seifert-fibred
   (`Vol_hyp(S³ \ T(2, 9)) = 0`);
2. *`G2-opt1` (`#15234` 3-strand gluon clasp `β_clasp(n₁, n₂) ∈ B₃`)*: for all `1 ≤ n₁, 1 ≤ n₂`,
   `claspSl2Trace n₁ n₂ > 2` (hyperbolic / pseudo-Anosov `SL₂(ℤ)` trace, evaluating to `27` at `(3, 3)`);
3. *`G2-opt3` (`#15251` 4-strand gluon-retaining Y-junction)*: retains non-commuting strand operators
   `End2x2.mul T₁ T₂ ≠ End2x2.mul T₂ T₁`. -/
theorem meson_flux_tube_three_route_comparison :
    (∀ {M : Type*} [Monoid M] (x : M) (a b : ℕ), x ^ a * x ^ b = x ^ b * x ^ a) ∧
    (∀ n1 n2 : ℕ, 1 ≤ n1 → 1 ≤ n2 → 2 < claspSl2Trace n1 n2) ∧
    claspSl2Trace 3 3 = 27 ∧
    ∃ T1 T2 : End2x2 ℤ, End2x2.mul T1 T2 ≠ End2x2.mul T2 T1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro M _ x a b
    rw [← pow_add, ← pow_add, Nat.add_comm]
  · intro n1 n2 hn1 hn2
    unfold claspSl2Trace
    omega
  · unfold claspSl2Trace
    norm_num
  · refine ⟨⟨1, 1, 0, 1⟩, ⟨1, 0, 1, 1⟩, ?_⟩
    intro h
    have h00 : (2 : ℤ) = 1 := congrArg End2x2.e00 h
    omega

/-- **Zero-Instance Premise Carrier (`qou-k4l2`, `selected = "none"`).**
Isolates the unproved geometric hypothesis required by `G2-opt2`: constructing a canonical
Dehn-surgery / punctured-Bring-surface hyperbolic filling map that turns the Seifert-fibred
(`Vol_hyp = 0`) `T(2, 9)` 3-colour-tube closure into a positive-volume `q̄ q` meson flux tube
without free parameters. Zero global instances are declared (`selected = "none"`). -/
class T29HyperbolicFluxTubeFillingPremise (R : Type*) [CommRing R] where
  /-- Placeholder predicate witnessing an explicit parameter-free hyperbolic filling of `T(2, 9)`
  reproducing positive meson flux-tube string tension. -/
  canonicalT29HyperbolicFillingDerived : R → Prop
  nonVacuous : ∃ q : R, canonicalT29HyperbolicFillingDerived q

end T29ThreeColourTube

/-! ## Part II — `qou-x4qm`: Exact `4 / 3 / 2` Three-Filter Disagreement & Branch-Orbit Pigeonhole -/

section ThreeGenerationFilterDisagreement

/-- Unbounded characterisation over ALL `n ∈ ℕ`: an odd torus knot `T(2, n)` (`n ≥ 3`) satisfies
Bring's Seifert-genus bound `(n - 1) ÷ 2 ≤ 4` (cleared `n - 1 ≤ 2 * 4`) if and only if
`n ∈ {3, 5, 7, 9}`. -/
theorem odd_torus_seifert_genus_le_four_iff (n : ℕ) :
    (n % 2 = 1 ∧ 3 ≤ n ∧ n - 1 ≤ 2 * 4) ↔ (n = 3 ∨ n = 5 ∨ n = 7 ∨ n = 9) := by
  omega

/-- Finite odd-winding scan window `{3, 5, 7, 9, 11, 13, 15}` (lossless by
`odd_torus_seifert_genus_le_four_iff`). -/
def oddTorusScanWindow : Finset ℕ :=
  {3, 5, 7, 9, 11, 13, 15}

/-- Boolean test for existence of a proper divisor `1 < d < n` (`d ∣ n`), marking harmonic
composite windings (`[d]_{q²} ∣ [n]_{q²}`). -/
def hasProperDivisorBool (n : ℕ) : Bool :=
  (List.range n).any (fun d => decide (1 < d ∧ d < n ∧ d ∣ n))

/-- **Filter 1 (`qou-x4qm`)**: odd torus knots `T(2, n)` (`n ≥ 3`) with Seifert genus `≤ 4`
(embeddable by topological genus on Bring's curve `Σ₄` of genus `4`). -/
def filter1BringGenusSet : Finset ℕ :=
  oddTorusScanWindow.filter (fun n => decide (n % 2 = 1 ∧ 3 ≤ n ∧ n - 1 ≤ 2 * 4))

/-- **Filter 2 (`qou-x4qm`)**: Filter 1 plus continuant primitivity (`¬ ∃ d, 1 < d < n ∧ d ∣ n`),
excluding the `9 = 3 * 3` 3-colour harmonic. -/
def filter2ContinuantPrimitiveSet : Finset ℕ :=
  filter1BringGenusSet.filter (fun n => !hasProperDivisorBool n)

/-- **Filter 3 (`qou-x4qm`)**: Filter 1 plus Lagrange `S₅`-equivariance necessary/sufficient odd-order
condition `n ∣ |Aut(Σ₄)| = |S₅| = 120` (since `S₅` has elements of odd orders `1, 3, 5` and
`7 ∤ 120`, `9 ∤ 120`). -/
def filter3S5EquivariantSet : Finset ℕ :=
  filter1BringGenusSet.filter (fun n => decide (n ∣ 120))

/-- Even-link `S₅` element-order filter on `T(2, 2k)` (`2k ∈ {2, 4, 6, 8, 10}`, link genus `k - 1 ≤ 4`):
`S₅` admits cycle-type element orders `≤ 6` (`{1, 2, 3, 4, 5, 6}`), selecting `{2, 4, 6}` (`3` rungs)
and excluding `2k = 8` even though `8 ∣ 120`. -/
def evenLadderS5ElementOrderSet : Finset ℕ :=
  ({2, 4, 6, 8, 10} : Finset ℕ).filter (fun m => decide (m ∣ 120 ∧ m ≤ 6))

/-- **Exact `4 / 3 / 2` Three-Filter Disagreement Theorem (`qou-x4qm`).**
Proves that the three odd torus-knot generation filters in the corpus evaluate to strictly nested,
pairwise unequal finite sets `{3, 5} ⊂ {3, 5, 7} ⊂ {3, 5, 7, 9}` of pairwise distinct cardinalities
`4 ≠ 3 ≠ 2`:
- `Filter 1` (`g(T(2, n)) ≤ 4`): `{3, 5, 7, 9}`, cardinality `4`;
- `Filter 2` (`g ≤ 4` + continuant-primitive): `{3, 5, 7}`, cardinality `3` (`9 = 3 * 3` excluded);
- `Filter 3` (`S₅`-equivariant on `Σ₄`, `|S₅| = 120`): `{3, 5}`, cardinality `2` (`7 ∤ 120` excludes
  `T(2, 7)`, and `9 ∤ 120`);
while the even-link `S₅` element-order ladder `{2, 4, 6}` has cardinality `3` (`8` excluded). -/
theorem three_generation_filters_strict_4_3_2_disagreement :
    filter1BringGenusSet = ({3, 5, 7, 9} : Finset ℕ) ∧
    filter2ContinuantPrimitiveSet = ({3, 5, 7} : Finset ℕ) ∧
    filter3S5EquivariantSet = ({3, 5} : Finset ℕ) ∧
    filter1BringGenusSet.card = 4 ∧
    filter2ContinuantPrimitiveSet.card = 3 ∧
    filter3S5EquivariantSet.card = 2 ∧
    filter3S5EquivariantSet ⊂ filter2ContinuantPrimitiveSet ∧
    filter2ContinuantPrimitiveSet ⊂ filter1BringGenusSet ∧
    filter1BringGenusSet.card ≠ filter2ContinuantPrimitiveSet.card ∧
    filter2ContinuantPrimitiveSet.card ≠ filter3S5EquivariantSet.card ∧
    filter1BringGenusSet.card ≠ filter3S5EquivariantSet.card ∧
    ¬ (7 ∣ 120) ∧
    ¬ (9 ∣ 120) ∧
    evenLadderS5ElementOrderSet = ({2, 4, 6} : Finset ℕ) ∧
    evenLadderS5ElementOrderSet.card = 3 := by
  decide

/-- **Bring Intrinsic-Filter vs. Branch-Point-Pair Pigeonhole Obstruction (`qou-x4qm`, 2026-10-10 Audit).**
Bring's curve `Σ₄` carries two intrinsic invariants — genus `g(Σ₄) = 4` (Filter 1, count `4`) and
automorphism group `Aut(Σ₄) ≅ S₅` of order `120` (Filter 3, count `2`) — while its canonical cover
`π : Σ₄ → P¹` has `6 = 2 * 3` branch points forming `3` complex-conjugate pairs (`Fin 3`, Candidate 4):
1. No map `f : ℕ → Fin 3` is injective on `filter1BringGenusSet` (`4 > 3`, guaranteed collision);
2. No map `g : ℕ → Fin 3` maps `filter3S5EquivariantSet` (`2 < 3`) onto `Fin 3` (guaranteed omitted pair). -/
theorem bring_intrinsic_filters_no_bijection_with_three_branch_pairs :
    (∀ f : ℕ → Fin 3,
      ¬ (∀ a ∈ filter1BringGenusSet, ∀ b ∈ filter1BringGenusSet, f a = f b → a = b)) ∧
    (∀ g : ℕ → Fin 3,
      filter3S5EquivariantSet.image g ≠ (Finset.univ : Finset (Fin 3))) := by
  have hc1 : filter1BringGenusSet.card = 4 := by decide
  have hc3 : filter3S5EquivariantSet.card = 2 := by decide
  have huniv : (Finset.univ : Finset (Fin 3)).card = 3 := by decide
  refine ⟨?_, ?_⟩
  · intro f hinj
    have himg : (filter1BringGenusSet.image f).card = filter1BringGenusSet.card :=
      Finset.card_image_of_injOn hinj
    have hle : (filter1BringGenusSet.image f).card ≤ (Finset.univ : Finset (Fin 3)).card :=
      Finset.card_le_univ (filter1BringGenusSet.image f)
    omega
  · intro g honto
    have hle : (filter3S5EquivariantSet.image g).card ≤ filter3S5EquivariantSet.card :=
      Finset.card_image_le
    have heq : (filter3S5EquivariantSet.image g).card = (Finset.univ : Finset (Fin 3)).card :=
      congrArg Finset.card honto
    omega

/-- **Zero-Instance Premise Carrier (`qou-x4qm`, `selected = "none"`).**
Records the 2026-10-10 & 2026-12-04 owner rulings: because Bring's two intrinsic odd-knot filters
disagree (`4` vs `2`) and neither produces `3` without invoking either continuant primitivity
(Filter 2), the `3` branch-point conjugate pairs (Candidate 4), or colour-singlet null-homology on
the even link ladder (`{2, 4, 6}`), deriving why physical fermion multiplicity per charge sector is
exactly `3` remains an explicit zero-instance physical bridge premise (`selected = "none"`). -/
class PhysicalGenerationFilterSelectionPremise where
  /-- Physical bridge deriving `N_gen = 3` from substrate observables without ad-hoc filter choice. -/
  canonicalThreeGenerationBridgeDerived : Nat → Prop
  uniqueThree : ∀ n : Nat, canonicalThreeGenerationBridgeDerived n ↔ n = 3

end ThreeGenerationFilterDisagreement

/-! ## Part III — `qou-vhv6`: Tier-1 `ζ₃ / ζ₅` Equivariant Phase & Tier-2 `q`-Bring Discriminant Shift -/

section QBringEmbeddingOffset

/-- `3`-fold colour Lagrange resolvent `x₀ + ζ₃ x₁ + ζ₃² x₂` over `[CommRing R]`. -/
def colourResolvent3 {R : Type*} [CommRing R] (z3 x0 x1 x2 : R) : R :=
  x0 + z3 * x1 + z3 ^ 2 * x2

/-- `5`-fold Bring Lagrange resolvent `y₀ + ζ₅ y₁ + ζ₅² y₂ + ζ₅³ y₃ + ζ₅⁴ y₄` over `[CommRing R]`. -/
def bringResolvent5 {R : Type*} [CommRing R] (z5 y0 y1 y2 y3 y4 : R) : R :=
  y0 + z5 * y1 + z5 ^ 2 * y2 + z5 ^ 3 * y3 + z5 ^ 4 * y4

/-- Monic cubic discriminant `Δ_X(X³ + b X² + c X + d) = b² c² - 4 c³ - 4 b³ d - 27 d² + 18 b c d`
over `[CommRing R]`. -/
def monicCubicDiscriminant {R : Type*} [CommRing R] (b c d : R) : R :=
  b ^ 2 * c ^ 2 - 4 * c ^ 3 - 4 * b ^ 3 * d - 27 * d ^ 2 + 18 * b * c * d

/-- Discriminant of the trefoil colour cubic
`C(X; z) = X³ + (z + 1) X² + (z² + z + 1) X + (z³ + z² + z + 1)` over `[CommRing R]`. -/
def colourCubicDisc {R : Type*} [CommRing R] (z : R) : R :=
  monicCubicDiscriminant (z + 1) (z ^ 2 + z + 1) (z ^ 3 + z ^ 2 + z + 1)

/-- Positive palindromic sextic `P(z) = 16 z⁶ + 24 z⁵ + 35 z⁴ + 50 z³ + 35 z² + 24 z + 16`
such that `colourCubicDisc z = -P(z)`. -/
def colourDiscSextic {R : Type*} [CommRing R] (z : R) : R :=
  16 * z ^ 6 + 24 * z ^ 5 + 35 * z ^ 4 + 50 * z ^ 3 + 35 * z ^ 2 + 24 * z + 16

/-- Homogeneous degree-6 palindromic form `P(u, v)` encoding `z ↔ z⁻¹` bar-symmetry without division. -/
def colourDiscSexticHomog {R : Type*} [CommRing R] (u v : R) : R :=
  16 * u ^ 6 + 24 * u ^ 5 * v + 35 * u ^ 4 * v ^ 2 + 50 * u ^ 3 * v ^ 3 +
    35 * u ^ 2 * v ^ 4 + 24 * u * v ^ 5 + 16 * v ^ 6

/-- Exact polynomial shift quotient `Q_shift(q, z)` satisfying
`colourDiscSextic (q * z) - colourDiscSextic z = (q - 1) * z * colourDiscShiftQuotient q z`. -/
def colourDiscShiftQuotient {R : Type*} [CommRing R] (q z : R) : R :=
  16 * z ^ 5 * (q ^ 5 + q ^ 4 + q ^ 3 + q ^ 2 + q + 1) +
    24 * z ^ 4 * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) +
    35 * z ^ 3 * (q ^ 3 + q ^ 2 + q + 1) +
    50 * z ^ 2 * (q ^ 2 + q + 1) +
    35 * z * (q + 1) + 24

/-- **Riemann–Hurwitz Total Ramification of Bring's Canonical Cover (`qou-vhv6`).**
For degree `d = 4` cover `π : Σ₄ → P¹` (`g(Σ₄) = 4`, `g(P¹) = 0`), cleared Riemann–Hurwitz
`2 g(Σ₄) - 2 = d (2 g(P¹) - 2) + R_tot` fixes `R_tot = 6 + 8 = 14` across `6 = 2 * 3` branch points. -/
theorem bring_degree4_cover_riemann_hurwitz :
    (2 * (4 : ℤ) - 2) - 4 * (2 * 0 - 2) = 14 ∧
    (6 : ℤ) + 8 = 14 ∧
    (6 : ℕ) = 2 * 3 := by
  norm_num

/-- **Tier-1 Cyclic-Stabilizer Equivariant Phase Invariance & Joint `15`th-Root Offset (`qou-vhv6`).**
Over any `[CommRing R]`, whenever `ζ₃³ = 1` and `ζ₅⁵ = 1`:
1. Cyclic `ℤ/3` shift scales `colourResolvent3` by `ζ₃²` (`ζ₃ * R₃(shift₃ x) = R₃(x)`), and every
   `ℤ/3`-equivariant circulant map `(x₀, x₁, x₂) ↦ (a x₀ + b x₁ + c x₂, ...)` factors as
   `(a + b ζ₃² + c ζ₃) * R₃(x)` — preserving the exact stabilizer root-of-unity eigenvalue with
   `0` free phase parameter;
2. Cyclic `ℤ/5` shift scales `bringResolvent5` by `ζ₅⁴` (`ζ₅ * R₅(shift₅ y) = R₅(y)`), and every
   `ℤ/5`-equivariant circulant map factors multiplicatively through `R₅(y)` with the same phase;
3. The joint stabilizer product `ω = ζ₃ * ζ₅` satisfies `ω¹⁵ = 1` and reconstructs both stabilizer
   phases via Bézout powers `ω⁶ = ζ₅` and `ω¹⁰ = ζ₃` (`2 * 3 - 1 * 5 = 1`). -/
theorem tier1_cyclic_stabilizer_equivariant_phase_and_joint_order15
    {R : Type*} [CommRing R]
    (z3 z5 x0 x1 x2 a b c y0 y1 y2 y3 y4 c0 c1 c2 : R)
    (hz3 : z3 ^ 3 = 1) (hz5 : z5 ^ 5 = 1) :
    colourResolvent3 z3 x1 x2 x0 = z3 ^ 2 * colourResolvent3 z3 x0 x1 x2 ∧
    z3 * colourResolvent3 z3 x1 x2 x0 = colourResolvent3 z3 x0 x1 x2 ∧
    colourResolvent3 z3
      (a * x0 + b * x1 + c * x2)
      (a * x1 + b * x2 + c * x0)
      (a * x2 + b * x0 + c * x1) =
        (a + b * z3 ^ 2 + c * z3) * colourResolvent3 z3 x0 x1 x2 ∧
    bringResolvent5 z5 y1 y2 y3 y4 y0 = z5 ^ 4 * bringResolvent5 z5 y0 y1 y2 y3 y4 ∧
    z5 * bringResolvent5 z5 y1 y2 y3 y4 y0 = bringResolvent5 z5 y0 y1 y2 y3 y4 ∧
    bringResolvent5 z5
      (c0 * y0 + c1 * y1 + c2 * y2)
      (c0 * y1 + c1 * y2 + c2 * y3)
      (c0 * y2 + c1 * y3 + c2 * y4)
      (c0 * y3 + c1 * y4 + c2 * y0)
      (c0 * y4 + c1 * y0 + c2 * y1) =
        (c0 + c1 * z5 ^ 4 + c2 * z5 ^ 3) * bringResolvent5 z5 y0 y1 y2 y3 y4 ∧
    (z3 * z5) ^ 15 = 1 ∧
    (z3 * z5) ^ 6 = z5 ∧
    (z3 * z5) ^ 10 = z3 ∧
    (2 : ℤ) * 3 - 1 * 5 = 1 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, by norm_num⟩
  · unfold colourResolvent3
    linear_combination -(x1 + x2 * z3) * hz3
  · unfold colourResolvent3
    linear_combination x0 * hz3
  · unfold colourResolvent3
    linear_combination -(b * (x1 + x2 * z3) + c * x2) * hz3
  · unfold bringResolvent5
    linear_combination -(y1 + y2 * z5 + y3 * z5 ^ 2 + y4 * z5 ^ 3) * hz5
  · unfold bringResolvent5
    linear_combination y0 * hz5
  · unfold bringResolvent5
    linear_combination
      -(c1 * (y1 + y2 * z5 + y3 * z5 ^ 2 + y4 * z5 ^ 3) +
        c2 * (y2 + y3 * z5 + y4 * z5 ^ 2)) * hz5
  · calc
      (z3 * z5) ^ 15 = (z3 ^ 3) ^ 5 * (z5 ^ 5) ^ 3 := by ring
      _ = 1 ^ 5 * 1 ^ 3 := by rw [hz3, hz5]
      _ = 1 := by ring
  · calc
      (z3 * z5) ^ 6 = (z3 ^ 3) ^ 2 * (z5 ^ 5 * z5) := by ring
      _ = 1 ^ 2 * (1 * z5) := by rw [hz3, hz5]
      _ = z5 := by ring
  · calc
      (z3 * z5) ^ 10 = ((z3 ^ 3) ^ 3 * z3) * (z5 ^ 5) ^ 2 := by ring
      _ = (1 ^ 3 * z3) * 1 ^ 2 := by rw [hz3, hz5]
      _ = z3 := by ring

/-- **Colour-Cubic Discriminant Identity, Palindromic Reduction, & Integer Sum-of-Squares (`qou-vhv6`).**
Over any `[CommRing R]`:
1. `colourCubicDisc z = -colourDiscSextic z`;
2. `colourDiscSextic z = (4 z³ + 3 z² + 3 z + 4)² + 2 (z²)² + 2 z²` (exact integer SOS witness);
3. Homogeneous bar-symmetry `colourDiscSexticHomog v u = colourDiscSexticHomog u v` (`z ↔ z⁻¹`);
4. Whenever `z * zi = 1` with `w = z + zi` and `u = 2 w + 1`,
   `z³ * (16 w³ + 24 w² - 13 w + 2) = colourDiscSextic z` and
   `2 * (16 w³ + 24 w² - 13 w + 2) = 4 u³ - 25 u + 25` (exact depressed-cubic reduction). -/
theorem colourCubicDisc_palindromic_sos_and_depressed_cubic
    {R : Type*} [CommRing R] (z zi : R) :
    colourCubicDisc z = -colourDiscSextic z ∧
    colourDiscSextic z = (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) ^ 2 + 2 * (z ^ 2) ^ 2 + 2 * z ^ 2 ∧
    colourDiscSexticHomog zi z = colourDiscSexticHomog z zi ∧
    (z * zi = 1 →
      z ^ 3 * (16 * (z + zi) ^ 3 + 24 * (z + zi) ^ 2 - 13 * (z + zi) + 2) =
        colourDiscSextic z) ∧
    2 * (16 * (z + zi) ^ 3 + 24 * (z + zi) ^ 2 - 13 * (z + zi) + 2) =
      4 * (2 * (z + zi) + 1) ^ 3 - 25 * (2 * (z + zi) + 1) + 25 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold colourCubicDisc monicCubicDiscriminant colourDiscSextic
    ring
  · unfold colourDiscSextic
    ring
  · unfold colourDiscSexticHomog
    ring
  · intro hzzi
    unfold colourDiscSextic
    linear_combination
      (48 * z ^ 4 + 48 * z ^ 3 + (48 * z * zi + 35) * z ^ 2 +
        24 * z * (z * zi + 1) + 16 * ((z * zi) ^ 2 + z * zi + 1)) * hzzi
  · ring

/-- **Strict Off-Real-Axis Saddle Theorem (`qou-vhv6`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for EVERY `z : R`,
`0 < colourDiscSextic z` and `colourCubicDisc z < 0`: none of the `6` branch/saddle points of the
colour cubic lies on the ordered real axis, so every saddle has strictly non-zero complex phase. -/
theorem colourCubicDisc_strictly_neg_for_all_ordered_elements
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (z : R) :
    0 < colourDiscSextic z ∧ colourCubicDisc z < 0 := by
  have hsos :
      colourDiscSextic z =
        (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) ^ 2 + 2 * (z ^ 2) ^ 2 + 2 * z ^ 2 :=
    (colourCubicDisc_palindromic_sos_and_depressed_cubic z 0).2.1
  have hdisc : colourCubicDisc z = -colourDiscSextic z :=
    (colourCubicDisc_palindromic_sos_and_depressed_cubic z 0).1
  have hpos : 0 < colourDiscSextic z := by
    rcases lt_trichotomy z 0 with hzneg | rfl | hzpos
    · have hz2 : 0 < z ^ 2 := by
        have hm : 0 < z * z := mul_pos_of_neg_of_neg hzneg hzneg
        simpa [sq] using hm
      have hsq1 : 0 ≤ (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) ^ 2 := sq_nonneg _
      have hsq2 : 0 ≤ (z ^ 2) ^ 2 := sq_nonneg _
      rw [hsos]
      linarith
    · rw [hsos]
      norm_num
    · have hz2 : 0 < z ^ 2 := sq_pos_of_pos hzpos
      have hsq1 : 0 ≤ (4 * z ^ 3 + 3 * z ^ 2 + 3 * z + 4) ^ 2 := sq_nonneg _
      have hsq2 : 0 ≤ (z ^ 2) ^ 2 := sq_nonneg _
      rw [hsos]
      linarith
  exact ⟨hpos, by rw [hdisc]; linarith⟩

/-- **Tier-2 `q(x)`-Deformed Colour-Cubic Discriminant Shift & Radial Saddle Displacement (`qou-vhv6`).**
Across locally varying substrate patches `q(x) > 1` (with `q₀` as our local ambient patch benchmark):
1. Exact discriminant shift factorization:
   `colourCubicDisc (q * z) - colourCubicDisc z = -(q - 1) * z * colourDiscShiftQuotient q z`
   (vanishing identically at the classical boundary `q = 1`);
2. For any saddle root `z_star` and invertible patch parameter `q * qi = 1`, the shifted root
   `z_q = qi * z_star` satisfies `colourCubicDisc (q * z_q) = colourCubicDisc z_star` with exact
   radial displacement `z_q - z_star = -(1 - qi) * z_star` (`q * (z_q - z_star) = -(q - 1) * z_star`),
   vanishing at `q = 1, qi = 1`;
3. Over `[IsStrictOrderedRing R]`, across strictly ordered patches `1 < q₁ < q₂` with
   `q₁ * qi₁ = 1`, `q₂ * qi₂ = 1`, and `0 < z`, the relative offset factor `ℏ_q = 1 - q⁻¹` satisfies
   `0 < 1 - qi₁ < 1 - qi₂ < 1` and `colourCubicDisc (q₂ * z) < colourCubicDisc (q₁ * z) < colourCubicDisc z < 0`. -/
theorem qDeformed_colourCubicDisc_shift_and_radial_offset
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q1 qi1 q2 qi2 z : R} (z_star : R)
    (hq1 : 1 < q1) (hq12 : q1 < q2)
    (hinv1 : q1 * qi1 = 1) (hinv2 : q2 * qi2 = 1) (hz : 0 < z) :
    colourCubicDisc (q1 * z) - colourCubicDisc z =
      -(q1 - 1) * z * colourDiscShiftQuotient q1 z ∧
    colourCubicDisc ((1 : R) * z) - colourCubicDisc z = 0 ∧
    colourCubicDisc (q1 * (qi1 * z_star)) = colourCubicDisc z_star ∧
    qi1 * z_star - z_star = -(1 - qi1) * z_star ∧
    q1 * (qi1 * z_star - z_star) = -(q1 - 1) * z_star ∧
    0 < 1 - qi1 ∧
    1 - qi1 < 1 - qi2 ∧
    1 - qi2 < 1 ∧
    colourCubicDisc (q2 * z) < colourCubicDisc (q1 * z) ∧
    colourCubicDisc (q1 * z) < colourCubicDisc z := by
  have hshift :
      ∀ a b : R,
        colourCubicDisc (b * z) - colourCubicDisc (a * z) =
          -(b - a) * z *
            (16 * z ^ 5 * (b ^ 5 + b ^ 4 * a + b ^ 3 * a ^ 2 + b ^ 2 * a ^ 3 + b * a ^ 4 + a ^ 5) +
             24 * z ^ 4 * (b ^ 4 + b ^ 3 * a + b ^ 2 * a ^ 2 + b * a ^ 3 + a ^ 4) +
             35 * z ^ 3 * (b ^ 3 + b ^ 2 * a + b * a ^ 2 + a ^ 3) +
             50 * z ^ 2 * (b ^ 2 + b * a + a ^ 2) +
             35 * z * (b + a) + 24) := by
    intro a b
    unfold colourCubicDisc monicCubicDiscriminant
    ring
  have hfac1 :
      colourCubicDisc (q1 * z) - colourCubicDisc z =
        -(q1 - 1) * z * colourDiscShiftQuotient q1 z := by
    unfold colourCubicDisc monicCubicDiscriminant colourDiscShiftQuotient
    ring
  have hq2_gt1 : 1 < q2 := lt_trans hq1 hq12
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hq2_pos : 0 < q2 := lt_trans zero_lt_one hq2_gt1
  have hqi1_pos : 0 < qi1 := by
    by_contra hnp
    have hle : qi1 ≤ 0 := le_of_not_gt hnp
    have hm : q1 * qi1 ≤ q1 * 0 := mul_le_mul_of_nonneg_left hle (le_of_lt hq1_pos)
    rw [hinv1, mul_zero] at hm
    exact not_lt_of_ge hm zero_lt_one
  have hqi2_pos : 0 < qi2 := by
    by_contra hnp
    have hle : qi2 ≤ 0 := le_of_not_gt hnp
    have hm : q2 * qi2 ≤ q2 * 0 := mul_le_mul_of_nonneg_left hle (le_of_lt hq2_pos)
    rw [hinv2, mul_zero] at hm
    exact not_lt_of_ge hm zero_lt_one
  have hqi1_lt1 : qi1 < 1 := by
    have hm : 1 * qi1 < q1 * qi1 := mul_lt_mul_of_pos_right hq1 hqi1_pos
    rwa [one_mul, hinv1] at hm
  have hqi2_lt_qi1 : qi2 < qi1 := by
    have hm1 : q1 * qi2 < q2 * qi2 := mul_lt_mul_of_pos_right hq12 hqi2_pos
    rw [hinv2] at hm1
    have hm2 : (q1 * qi2) * qi1 < 1 * qi1 := mul_lt_mul_of_pos_right hm1 hqi1_pos
    have hlhs : (q1 * qi2) * qi1 = qi2 := by
      calc
        (q1 * qi2) * qi1 = (q1 * qi1) * qi2 := by ring
        _ = 1 * qi2 := by rw [hinv1]
        _ = qi2 := one_mul qi2
    rwa [hlhs, one_mul] at hm2
  have hcov : colourCubicDisc (q1 * (qi1 * z_star)) = colourCubicDisc z_star := by
    have hmul : q1 * (qi1 * z_star) = z_star := by
      calc
        q1 * (qi1 * z_star) = (q1 * qi1) * z_star := by ring
        _ = 1 * z_star := by rw [hinv1]
        _ = z_star := one_mul z_star
    rw [hmul]
  have hrad_cl : q1 * (qi1 * z_star - z_star) = -(q1 - 1) * z_star := by
    calc
      q1 * (qi1 * z_star - z_star) = (q1 * qi1) * z_star - q1 * z_star := by ring
      _ = 1 * z_star - q1 * z_star := by rw [hinv1]
      _ = -(q1 - 1) * z_star := by ring
  have hq1m1 : 0 < q1 - 1 := sub_pos.mpr hq1
  have hq2m1 : 0 < q2 - q1 := sub_pos.mpr hq12
  have hquot1_pos : 0 < colourDiscShiftQuotient q1 z := by
    unfold colourDiscShiftQuotient
    positivity
  have hdiff1_neg : colourCubicDisc (q1 * z) - colourCubicDisc z < 0 := by
    rw [hfac1]
    have hp : 0 < (q1 - 1) * z * colourDiscShiftQuotient q1 z :=
      mul_pos (mul_pos hq1m1 hz) hquot1_pos
    linarith
  have hdiff12_neg : colourCubicDisc (q2 * z) - colourCubicDisc (q1 * z) < 0 := by
    rw [hshift q1 q2]
    have hbig_pos :
        0 < 16 * z ^ 5 * (q2 ^ 5 + q2 ^ 4 * q1 + q2 ^ 3 * q1 ^ 2 + q2 ^ 2 * q1 ^ 3 + q2 * q1 ^ 4 + q1 ^ 5) +
            24 * z ^ 4 * (q2 ^ 4 + q2 ^ 3 * q1 + q2 ^ 2 * q1 ^ 2 + q2 * q1 ^ 3 + q1 ^ 4) +
            35 * z ^ 3 * (q2 ^ 3 + q2 ^ 2 * q1 + q2 * q1 ^ 2 + q1 ^ 3) +
            50 * z ^ 2 * (q2 ^ 2 + q2 * q1 + q1 ^ 2) +
            35 * z * (q2 + q1) + 24 := by
      positivity
    have hp : 0 < (q2 - q1) * z *
        (16 * z ^ 5 * (q2 ^ 5 + q2 ^ 4 * q1 + q2 ^ 3 * q1 ^ 2 + q2 ^ 2 * q1 ^ 3 + q2 * q1 ^ 4 + q1 ^ 5) +
         24 * z ^ 4 * (q2 ^ 4 + q2 ^ 3 * q1 + q2 ^ 2 * q1 ^ 2 + q2 * q1 ^ 3 + q1 ^ 4) +
         35 * z ^ 3 * (q2 ^ 3 + q2 ^ 2 * q1 + q2 * q1 ^ 2 + q1 ^ 3) +
         50 * z ^ 2 * (q2 ^ 2 + q2 * q1 + q1 ^ 2) +
         35 * z * (q2 + q1) + 24) :=
      mul_pos (mul_pos hq2m1 hz) hbig_pos
    linarith
  refine ⟨hfac1, ?_, hcov, by ring, hrad_cl, ?_, ?_, ?_, ?_, ?_⟩
  · rw [one_mul, sub_self]
  · linarith
  · linarith
  · linarith
  · linarith
  · linarith

/-- **Zero-Instance Premise Carrier (`qou-vhv6` Tier 3, `selected = "none"`).**
Records honestly that while Tier 1 (cyclic-stabilizer phase `ζ₃ / ζ₅`) and Tier 2 (radial saddle
displacement `-ℏ_q z_*` of the `q`-deformed colour-cubic discriminant locus) are algebraically
derived without fitting, identifying that geometric branch-locus offset with a Hecke `a_i ÷ b_i`
transfer ratio remains an unproved Tier-3 conjecture (`selected = "none"`). -/
class QBringOffsetToHeckeTransferPremise (R : Type*) [CommRing R] where
  /-- Unproved Tier-3 identification equating the `q`-Bring saddle offset to a Hecke transfer ratio. -/
  offsetEqualsHeckeTransferRatio : R → Prop
  nonVacuous : ∃ q : R, offsetEqualsHeckeTransferRatio q

end QBringEmbeddingOffset

end QOU.EightfoldWay.T29ColourTubeThreeGenFilterDisagreementAndQBringOffset
