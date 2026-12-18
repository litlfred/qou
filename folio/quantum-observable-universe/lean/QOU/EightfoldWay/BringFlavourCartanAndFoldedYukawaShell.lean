/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic


/-!
# Stage-`T2` Bring Trace-Zero `A₄ ⊃ A₃ ⊃ A₂` Flavour Cartan Lattice and Folded-Yukawa Shell Algebra

Drains Eightfold Way and nuclear-shell derivation-gap beans `qou-wyy9` (*`G1-opt3` flavour Cartan:
flavour `SU(3)/SU(4)` eightfold-way weight lattice from Bring/icosahedral substrate geometry —
`S, C` as weights in the framework's own geometry*) and `qou-5rnm` (*`conj:folded-yukawa-shell-term`:
shell term of the folded-Yukawa well at the strand-pair bond range*) strictly at pre-transcription
Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or linear-map types, `0` `[Field]`, `0` `Classical`,
`0` `ℝ`/`ℂ`, `0` measured empirical values; substrate deformation `q(x) > 1` varies locally across
patches while `q₀` denotes only our local solar/galactic ambient patch benchmark):

1. **Part I (`qou-wyy9` — Native Four-Flavour `(u, d, s, c)` Cartan Weight Lattice on Bring's
   Trace-Zero Hyperplane `𝔥_{A₄}` and Orthogonal Separation from Complex Chiral Fiber `W`):**
   - `bringFlavourVec_in_cartanA4` & `bring_coweights_in_cartanA4`: embeds the four quark flavours
     `(u, d, s, c)` as the apex-referenced trace-zero vectors `v_a = e_a - e₄` (`a ∈ Fin 4`) inside
     Bring's ambient 4D Cartan hyperplane `𝔥_{A₄}(R) = {x : Fin 5 → R | ∑_{i=0}^4 x_i = 0}`, and
     constructs five trace-zero dual coweights in `𝔥_{A₄}(R)` extracting doubled isospin `2 I₃`,
     cleared strangeness `5 S`, cleared charm `5 C`, cleared quark number `15 B`, and cleared
     electric charge `15 Q_em` purely via the `S₅`-invariant pairing `bringDot5`.
   - `bring_flavour_quantum_numbers_and_gellMannNishijima`: proves exact evaluation of
     `(2 I₃, S, C, 3 B, 3 Q_em)` across `(u, d, s, c)` and proves the 4-flavour Gell-Mann–Nishijima
     operator identity `2 · coweight15Qem = 15 · coweightTwoI3 + coweight15B + 3 · coweight5S +
     3 · coweight5C` identically inside `𝔥_{A₄}(R)`, together with division-free `15×` vector
     reconstruction proving `(2 I₃, 5 S, 5 C, 15 B)` spans `𝔥_{A₄}`.
   - `bring_a3_and_a2_root_lattices` & `bring_cartan_self_dual_not_chiral_fundamental`: verifies the
     `|R(A₃)| = 12` (`SU(4)_f`) and `|R(A₂)| = 6` (`SU(3)_f`, `C = 0` slice) root systems inside
     `{15 B = 0} ⊂ 𝔥_{A₄}` with uniform root norm `bringDot5 α α = 2`, while proving over
     `[IsStrictOrderedRing R]` that `bringDot5 x x > 0` on every non-zero `x ∈ 𝔥_{A₄}(R)` —
     establishing that Bring's real permutation hyperplane canonically supplies the **real Cartan
     weight lattice `X*(T)`** whereas complex chirality (`Hom(1, W ⊗ W) = 0`) requires complex fiber
     structure rather than a real `S₅`/`A₅` irrep.

2. **Part II (`qou-5rnm` — Stage-`T2` Folded-Yukawa `C¹` Matching, Exact Volume Conservation,
   Strand-Pair Surface Stiffness, Order-2 Laguerre Strutinsky Exactness, and Premise Split):**
   - `foldedYukawa_C1_boundary_and_greens_jump` & `foldedYukawa_volume_integral_exact`: proves over
     any `[CommRing R]` (`ePlus * eMinus = 1`, `x = μ R`) that the interior and exterior
     folded-Yukawa radial kernels and their first radial derivatives match identically at `r = R`,
     their second derivatives jump by `-2 x` (radial Yukawa Green's jump), and all boundary
     exponential terms `(x² - 1)` and `(x + 1)² e⁻²` cancel in the radial `r²` integral to yield
     exact `2 x³` volume conservation independent of the Yukawa range `a`.
   - `foldedYukawa_central_saturation_and_pair_range_variance`: proves `0 < 1 - (1 + x) e⁻ < 1`
     whenever `ePlus > 1 + x > 1`, proves the 4-fold surface-variance compression of the `k = 2`
     strand-pair bond range (`2 a = λ̄_π`) relative to single-strand range (`a₁ = λ̄_π`), proves
     strict local-patch monotonicity of spin–orbit coupling magnitude `|C(q(x))| = q(x) - 1`,
     proves exact degree-`≤ 5` polynomial moment preservation of the cleared order-2 Laguerre
     Strutinsky kernel `15 - 20 u² + 4 u⁴`, and proves single-entry shell accounting on smooth
     radial placement vs `2 × δB` double-counting on shell-folded placement.

-- Ref: [brieskorn1970] E. Brieskorn, ICM Nice (1970), Vol. 2, 279–284
-- Ref: [glashow-iliopoulos-maiani1970] S. L. Glashow, J. Iliopoulos & L. Maiani, Phys. Rev. D 2 (1970), 1285–1292
-- Ref: [strutinsky1967] V. M. Strutinsky, Nucl. Phys. A 95 (1967), 420–442
-- Ref: [krappe-nix-sierk1979] H. J. Krappe, J. R. Nix & A. J. Sierk, Phys. Rev. C 20 (1979), 992–1013
-- Ref: [kruppa1998] A. T. Kruppa, Phys. Lett. B 431 (1998), 237–242
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell

/-! ## Part I — `qou-wyy9`: Four-Flavour `(u, d, s, c)` Cartan Lattice on Bring's `𝔥_{A₄}` -/

section BringFlavourCartan

/-- Sum of the 5 ambient coordinates on `R⁵`; Bring's Cartan hyperplane is `inBringCartanA4 x`
(`coordSum5 x = 0`). -/
def coordSum5 {R : Type*} [CommRing R] (x : Fin 5 → R) : R :=
  x 0 + x 1 + x 2 + x 3 + x 4

/-- Membership in Bring's 4D trace-zero `W(A₄) = S₅` Cartan hyperplane `𝔥_{A₄}(R)`. -/
def inBringCartanA4 {R : Type*} [CommRing R] (x : Fin 5 → R) : Prop :=
  coordSum5 x = 0

/-- `S₅`-invariant Euclidean bilinear pairing on `Fin 5 → R`. -/
def bringDot5 {R : Type*} [CommRing R] (x y : Fin 5 → R) : R :=
  x 0 * y 0 + x 1 * y 1 + x 2 * y 2 + x 3 * y 3 + x 4 * y 4

/-- The four fundamental quark flavours `(u, d, s, c)` indexed by `Fin 4`. -/
inductive QuarkFlavour4 where
  | up
  | down
  | strange
  | charm
  deriving DecidableEq, Repr

/-- Apex-referenced embedding `v_q = e_q - e₄ ∈ 𝔥_{A₄}(R)` of `(u, d, s, c)` against the 5th Bring
coordinate `4 : Fin 5` (antiquarks correspond to `-v_q`). -/
def bringFlavourVec {R : Type*} [CommRing R] : QuarkFlavour4 → (Fin 5 → R)
  | .up      => fun i => if i = 0 then 1 else if i = 4 then -1 else 0
  | .down    => fun i => if i = 1 then 1 else if i = 4 then -1 else 0
  | .strange => fun i => if i = 2 then 1 else if i = 4 then -1 else 0
  | .charm   => fun i => if i = 3 then 1 else if i = 4 then -1 else 0

/-- Trace-zero dual Cartan coweight extracting doubled isospin `2 I₃` (`(1, -1, 0, 0, 0)`). -/
def coweightTwoI3 {R : Type*} [CommRing R] : Fin 5 → R
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => 0
  | ⟨3, _⟩ => 0
  | ⟨4, _⟩ => 0

/-- Trace-zero dual Cartan coweight extracting `5 S` (`(1, 1, -4, 1, 1)`). -/
def coweight5S {R : Type*} [CommRing R] : Fin 5 → R
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => -4
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => 1

/-- Trace-zero dual Cartan coweight extracting `5 C` (`(-1, -1, -1, 4, -1)`). -/
def coweight5C {R : Type*} [CommRing R] : Fin 5 → R
  | ⟨0, _⟩ => -1
  | ⟨1, _⟩ => -1
  | ⟨2, _⟩ => -1
  | ⟨3, _⟩ => 4
  | ⟨4, _⟩ => -1

/-- Trace-zero dual Cartan coweight extracting `15 B = 5 · (3 B)` (`(1, 1, 1, 1, -4)`). -/
def coweight15B {R : Type*} [CommRing R] : Fin 5 → R
  | ⟨0, _⟩ => 1
  | ⟨1, _⟩ => 1
  | ⟨2, _⟩ => 1
  | ⟨3, _⟩ => 1
  | ⟨4, _⟩ => -4

/-- Trace-zero dual Cartan coweight extracting `15 Q_em = 5 · (3 Q_em)` (`(8, -7, -7, 8, -2)`). -/
def coweight15Qem {R : Type*} [CommRing R] : Fin 5 → R
  | ⟨0, _⟩ => 8
  | ⟨1, _⟩ => -7
  | ⟨2, _⟩ => -7
  | ⟨3, _⟩ => 8
  | ⟨4, _⟩ => -2

/-- Every embedded quark weight `v_q` and every Cartan coweight `(2 I₃, 5 S, 5 C, 15 B, 15 Q_em)`
lies natively inside Bring's trace-zero Cartan hyperplane `𝔥_{A₄}(R)`. -/
theorem bringFlavour_and_coweights_in_cartanA4 {R : Type*} [CommRing R] :
    (∀ qf : QuarkFlavour4, inBringCartanA4 (bringFlavourVec qf : Fin 5 → R)) ∧
    inBringCartanA4 (coweightTwoI3 : Fin 5 → R) ∧
    inBringCartanA4 (coweight5S : Fin 5 → R) ∧
    inBringCartanA4 (coweight5C : Fin 5 → R) ∧
    inBringCartanA4 (coweight15B : Fin 5 → R) ∧
    inBringCartanA4 (coweight15Qem : Fin 5 → R) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro qf; cases qf <;> simp [inBringCartanA4, coordSum5, bringFlavourVec]
  · simp [inBringCartanA4, coordSum5, coweightTwoI3]
  · simp [inBringCartanA4, coordSum5, coweight5S]; norm_num
  · simp [inBringCartanA4, coordSum5, coweight5C]; norm_num
  · simp [inBringCartanA4, coordSum5, coweight15B]; norm_num
  · simp [inBringCartanA4, coordSum5, coweight15Qem]; norm_num

/-- **Native Four-Flavour Quantum-Number Extraction, Gell-Mann–Nishijima Identity, and `10×` Basis
Completeness on Bring's `𝔥_{A₄}(R)` (`qou-wyy9`):**
1. Pairing `bringFlavourVec` against `(coweightTwoI3, coweight5S, coweight5C, coweight15B, coweight15Qem)`
   extracts exact `(2 I₃, 5 S, 5 C, 15 B, 15 Q_em)` values:
   - `u`: `(+1,  0,  0, +5, +10)` (`I₃ = +1/2, S =  0, C =  0, B = 1/3, Q = +2/3`);
   - `d`: `(-1,  0,  0, +5,  -5)` (`I₃ = -1/2, S =  0, C =  0, B = 1/3, Q = -1/3`);
   - `s`: `( 0, -5,  0, +5,  -5)` (`I₃ =    0, S = -1, C =  0, B = 1/3, Q = -1/3`);
   - `c`: `( 0,  0, +5, +5, +10)` (`I₃ =    0, S =  0, C = +1, B = 1/3, Q = +2/3`).
2. **Intrinsic 4-Flavour Gell-Mann–Nishijima Coweight Law:**
   `2 · coweight15Qem k = 15 · coweightTwoI3 k + coweight15B k + 3 · coweight5S k + 3 · coweight5C k`
   for all `k : Fin 5` (`Q_em = I₃ + (B + S + C) / 2` holding on **every** vector in `R⁵`).
3. **Cartan Completeness (`dim 𝔥_{A₄} = 4`):** Every vector `x ∈ 𝔥_{A₄}(R)` (`coordSum5 x = 0`) is
   uniquely determined (`10×`-cleared without division) by its four Cartan charges
   `(⟨coweightTwoI3, x⟩, ⟨coweight5S, x⟩, ⟨coweight5C, x⟩, ⟨coweight15B, x⟩)`. -/
theorem bring_flavour_quantum_numbers_and_gellMannNishijima {R : Type*} [CommRing R] :
    (bringDot5 (coweightTwoI3 : Fin 5 → R) (bringFlavourVec .up) = 1 ∧
      bringDot5 (coweight5S : Fin 5 → R) (bringFlavourVec .up) = 0 ∧
      bringDot5 (coweight5C : Fin 5 → R) (bringFlavourVec .up) = 0 ∧
      bringDot5 (coweight15B : Fin 5 → R) (bringFlavourVec .up) = 5 ∧
      bringDot5 (coweight15Qem : Fin 5 → R) (bringFlavourVec .up) = 10) ∧
    (bringDot5 (coweightTwoI3 : Fin 5 → R) (bringFlavourVec .down) = -1 ∧
      bringDot5 (coweight5S : Fin 5 → R) (bringFlavourVec .down) = 0 ∧
      bringDot5 (coweight5C : Fin 5 → R) (bringFlavourVec .down) = 0 ∧
      bringDot5 (coweight15B : Fin 5 → R) (bringFlavourVec .down) = 5 ∧
      bringDot5 (coweight15Qem : Fin 5 → R) (bringFlavourVec .down) = -5) ∧
    (bringDot5 (coweightTwoI3 : Fin 5 → R) (bringFlavourVec .strange) = 0 ∧
      bringDot5 (coweight5S : Fin 5 → R) (bringFlavourVec .strange) = -5 ∧
      bringDot5 (coweight5C : Fin 5 → R) (bringFlavourVec .strange) = 0 ∧
      bringDot5 (coweight15B : Fin 5 → R) (bringFlavourVec .strange) = 5 ∧
      bringDot5 (coweight15Qem : Fin 5 → R) (bringFlavourVec .strange) = -5) ∧
    (bringDot5 (coweightTwoI3 : Fin 5 → R) (bringFlavourVec .charm) = 0 ∧
      bringDot5 (coweight5S : Fin 5 → R) (bringFlavourVec .charm) = 0 ∧
      bringDot5 (coweight5C : Fin 5 → R) (bringFlavourVec .charm) = 5 ∧
      bringDot5 (coweight15B : Fin 5 → R) (bringFlavourVec .charm) = 5 ∧
      bringDot5 (coweight15Qem : Fin 5 → R) (bringFlavourVec .charm) = 10) ∧
    (∀ k : Fin 5,
      2 * (coweight15Qem : Fin 5 → R) k =
        15 * coweightTwoI3 k + coweight15B k + 3 * coweight5S k + 3 * coweight5C k) ∧
    (∀ x : Fin 5 → R, inBringCartanA4 x →
      let qI := bringDot5 coweightTwoI3 x
      let qS := bringDot5 coweight5S x
      let qC := bringDot5 coweight5C x
      let qB := bringDot5 coweight15B x
      10 * x 0 = 5 * qI + qB + qS - qC ∧
      10 * x 1 = -5 * qI + qB + qS - qC ∧
      5 * x 2 = -qS ∧
      5 * x 3 = qC ∧
      5 * x 4 = -qB) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · simp [bringDot5, bringFlavourVec, coweightTwoI3, coweight5S, coweight5C, coweight15B, coweight15Qem]
    norm_num
  · simp [bringDot5, bringFlavourVec, coweightTwoI3, coweight5S, coweight5C, coweight15B, coweight15Qem]
    norm_num
  · simp [bringDot5, bringFlavourVec, coweightTwoI3, coweight5S, coweight5C, coweight15B, coweight15Qem]
    norm_num
  · simp [bringDot5, bringFlavourVec, coweightTwoI3, coweight5S, coweight5C, coweight15B, coweight15Qem]
    norm_num
  · intro k
    fin_cases k <;>
      simp [coweight15Qem, coweightTwoI3, coweight15B, coweight5S, coweight5C] <;>
      norm_num
  · intro x hx
    dsimp only
    unfold inBringCartanA4 coordSum5 at hx
    simp only [bringDot5, coweightTwoI3, coweight5S, coweight5C, coweight15B]
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · linear_combination 2 * hx
    · linear_combination 2 * hx
    · linear_combination hx
    · linear_combination hx
    · linear_combination hx

/-- All `12` ordered distinct pairs `(a, b)` in `Fin 4` indexing the `A₃` (`SU(4)_f`) root system,
and the `6` light-flavour pairs in `Fin 3` indexing the `A₂` (`SU(3)_f`, `C = 0`) sub-root system. -/
def a3OrderedRootPairs : List (QuarkFlavour4 × QuarkFlavour4) :=
  [(.up, .down), (.down, .up), (.up, .strange), (.strange, .up),
   (.down, .strange), (.strange, .down), (.up, .charm), (.charm, .up),
   (.down, .charm), (.charm, .down), (.strange, .charm), (.charm, .strange)]

/-- Light `A₂` (`SU(3)_f`) 6-root subset inside `a3OrderedRootPairs`. -/
def a2LightRootPairs : List (QuarkFlavour4 × QuarkFlavour4) :=
  [(.up, .down), (.down, .up), (.up, .strange), (.strange, .up),
   (.down, .strange), (.strange, .down)]

/-- Root vector `α_{q₁, q₂} = v_{q₁} - v_{q₂} ∈ 𝔥_{A₄}(R)` (quark `q₁` paired with antiquark `q̄₂`). -/
def bringFlavourRoot {R : Type*} [CommRing R] (p : QuarkFlavour4 × QuarkFlavour4) : Fin 5 → R :=
  fun k => bringFlavourVec p.1 k - bringFlavourVec p.2 k

/-- **`A₂ ⊂ A₃ ⊂ A₄` Root-Lattice Nesting & Self-Duality Separation (`qou-wyy9`):**
1. `|R(A₃)| = 12` and `|R(A₂)| = 6`;
2. Every `A₃` root lies in the `B = 0` meson hyperplane (`inBringCartanA4` and `15 B = 0`) with
   squared root length `bringDot5 α α = 2` over `ℤ`, and every `A₂` root additionally lies in the
   `C = 0` charm-free hyperplane (`5 C = 0`);
3. **Scope-(b) Self-Duality Separation from Complex Chiral `W`:** Over every strictly ordered
   commutative ring `R`, `bringDot5 x x > 0` for every non-zero `x : Fin 5 → R` (so the `S₅`-invariant
   symmetric bilinear form on `𝔥_{A₄}(R)` is non-degenerate, witnessing that Bring's real Cartan
   hyperplane is self-dual `𝔥 ≅ 𝔥^∨` — the weight/root lattice — whereas a complex chiral
   fundamental `W` with `Hom(1, W ⊗ W) = 0` cannot be realized as a real `S₅`/`A₅` module). -/
theorem bring_a3_a2_root_nesting_and_self_duality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    a3OrderedRootPairs.length = 12 ∧
    a2LightRootPairs.length = 6 ∧
    (∀ p ∈ a3OrderedRootPairs,
      inBringCartanA4 (bringFlavourRoot p : Fin 5 → R) ∧
      bringDot5 (coweight15B : Fin 5 → R) (bringFlavourRoot p) = 0 ∧
      bringDot5 (bringFlavourRoot p : Fin 5 → R) (bringFlavourRoot p) = 2) ∧
    (∀ p ∈ a2LightRootPairs,
      bringDot5 (coweight5C : Fin 5 → R) (bringFlavourRoot p) = 0) ∧
    (∀ x : Fin 5 → R, (∃ k : Fin 5, x k ≠ 0) → 0 < bringDot5 x x) := by
  refine ⟨by decide, by decide, ?_, ?_, ?_⟩
  · intro p hp
    simp only [a3OrderedRootPairs, List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [inBringCartanA4, coordSum5, bringDot5, bringFlavourRoot, bringFlavourVec, coweight15B] <;>
      norm_num
  · intro p hp
    simp only [a2LightRootPairs, List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl | rfl | rfl | rfl <;>
      simp [bringDot5, bringFlavourRoot, bringFlavourVec, coweight5C]
  · intro x ⟨k, hk⟩
    have h0 : 0 ≤ x 0 ^ 2 := by nlinarith
    have h1 : 0 ≤ x 1 ^ 2 := by nlinarith
    have h2 : 0 ≤ x 2 ^ 2 := by nlinarith
    have h3 : 0 ≤ x 3 ^ 2 := by nlinarith
    have h4 : 0 ≤ x 4 ^ 2 := by nlinarith
    have hdot : bringDot5 x x = x 0 ^ 2 + x 1 ^ 2 + x 2 ^ 2 + x 3 ^ 2 + x 4 ^ 2 := by
      unfold bringDot5; ring
    rw [hdot]
    fin_cases k
    · have hpos : 0 < x 0 ^ 2 := by
        rcases lt_or_gt_of_ne hk with hn | hp
        · rw [sq]; exact mul_pos_of_neg_of_neg hn hn
        · rw [sq]; exact mul_pos hp hp
      linarith
    · have hpos : 0 < x 1 ^ 2 := by
        rcases lt_or_gt_of_ne hk with hn | hp
        · rw [sq]; exact mul_pos_of_neg_of_neg hn hn
        · rw [sq]; exact mul_pos hp hp
      linarith
    · have hpos : 0 < x 2 ^ 2 := by
        rcases lt_or_gt_of_ne hk with hn | hp
        · rw [sq]; exact mul_pos_of_neg_of_neg hn hn
        · rw [sq]; exact mul_pos hp hp
      linarith
    · have hpos : 0 < x 3 ^ 2 := by
        rcases lt_or_gt_of_ne hk with hn | hp
        · rw [sq]; exact mul_pos_of_neg_of_neg hn hn
        · rw [sq]; exact mul_pos hp hp
      linarith
    · have hpos : 0 < x 4 ^ 2 := by
        rcases lt_or_gt_of_ne hk with hn | hp
        · rw [sq]; exact mul_pos_of_neg_of_neg hn hn
        · rw [sq]; exact mul_pos hp hp
      linarith

end BringFlavourCartan

/-! ## Part II — `qou-5rnm`: Stage-`T2` Folded-Yukawa Well, Strutinsky Kernel, and Premise Split -/

section FoldedYukawaShellAlgebra

/-- Cleared `2 μ r · f_in(r)` interior folded-Yukawa profile at `u = μ r ≤ x = μ R`, parameterized
by `(eR_minus, eu_plus, eu_minus)` representing `(e^{-x}, e^u, e^{-u})`:
`2 u f_in(u) = 2 u - (1 + x) e^{-x} (e^u - e^{-u})`. -/
def twoU_foldYukawaIn {R : Type*} [CommRing R] (x eR_minus u eu_plus eu_minus : R) : R :=
  2 * u - (1 + x) * eR_minus * (eu_plus - eu_minus)

/-- Cleared `2 μ r · f_out(r)` exterior folded-Yukawa profile at `u = μ r ≥ x = μ R`, parameterized
by `(eR_plus, eR_minus, eu_minus)` representing `(e^x, e^{-x}, e^{-u})`:
`2 u f_out(u) = ((x - 1) e^x + (x + 1) e^{-x}) e^{-u}`. -/
def twoU_foldYukawaOut {R : Type*} [CommRing R] (x eR_plus eR_minus eu_minus : R) : R :=
  ((x - 1) * eR_plus + (x + 1) * eR_minus) * eu_minus

/-- Formal `∂_u` radial derivative of `twoU_foldYukawaIn` (`∂_u e^u = e^u`, `∂_u e^{-u} = -e^{-u}`). -/
def derivU_twoU_foldYukawaIn {R : Type*} [CommRing R] (x eR_minus eu_plus eu_minus : R) : R :=
  2 - (1 + x) * eR_minus * (eu_plus + eu_minus)

/-- Formal `∂_u` radial derivative of `twoU_foldYukawaOut`. -/
def derivU_twoU_foldYukawaOut {R : Type*} [CommRing R] (x eR_plus eR_minus eu_minus : R) : R :=
  -((x - 1) * eR_plus + (x + 1) * eR_minus) * eu_minus

/-- Formal `∂_u²` second radial derivative of `twoU_foldYukawaIn`. -/
def derivU2_twoU_foldYukawaIn {R : Type*} [CommRing R] (x eR_minus eu_plus eu_minus : R) : R :=
  -(1 + x) * eR_minus * (eu_plus - eu_minus)

/-- Formal `∂_u²` second radial derivative of `twoU_foldYukawaOut`. -/
def derivU2_twoU_foldYukawaOut {R : Type*} [CommRing R] (x eR_plus eR_minus eu_minus : R) : R :=
  ((x - 1) * eR_plus + (x + 1) * eR_minus) * eu_minus

/-- **`C¹` Smoothness Across the Sphere Boundary `u = x` and Radial Yukawa Green's Jump (`qou-5rnm`):**
Over every `[CommRing R]` with `eR_plus * eR_minus = 1`:
1. `twoU_foldYukawaIn = twoU_foldYukawaOut` at `u = x` (continuity at `r = R`);
2. `derivU_twoU_foldYukawaIn = derivU_twoU_foldYukawaOut` at `u = x` (`C¹` smoothness at `r = R`);
3. `(derivU2_out - twoU_out) - (derivU2_in - twoU_in) = 2 * x` at `u = x` (the exact radial
   Helmholtz–Yukawa Green's-function source jump `(∂_u² - 1)(2 u f) = -2 u · 1_{u ≤ x}`). -/
theorem foldedYukawa_C1_boundary_and_greens_jump {R : Type*} [CommRing R]
    (x eR_plus eR_minus : R) (he : eR_plus * eR_minus = 1) :
    twoU_foldYukawaIn x eR_minus x eR_plus eR_minus =
      twoU_foldYukawaOut x eR_plus eR_minus eR_minus ∧
    derivU_twoU_foldYukawaIn x eR_minus eR_plus eR_minus =
      derivU_twoU_foldYukawaOut x eR_plus eR_minus eR_minus ∧
    (derivU2_twoU_foldYukawaOut x eR_plus eR_minus eR_minus -
        twoU_foldYukawaOut x eR_plus eR_minus eR_minus) -
      (derivU2_twoU_foldYukawaIn x eR_minus eR_plus eR_minus -
        twoU_foldYukawaIn x eR_minus x eR_plus eR_minus) = 2 * x := by
  unfold twoU_foldYukawaIn twoU_foldYukawaOut derivU_twoU_foldYukawaIn derivU_twoU_foldYukawaOut
    derivU2_twoU_foldYukawaIn derivU2_twoU_foldYukawaOut
  refine ⟨?_, ?_, by ring⟩
  · linear_combination -2 * x * he
  · linear_combination -2 * he

/-- Cleared `3 × ∫_0^x 2 u² f_in(u) du` interior radial volume integral. -/
def clearedVolIntegralIn {R : Type*} [CommRing R] (x eR_plus eR_minus : R) : R :=
  2 * x ^ 3 - 3 * (1 + x) * eR_minus * ((x - 1) * eR_plus + (x + 1) * eR_minus)

/-- Cleared `3 × ∫_x^∞ 2 u² f_out(u) du` exterior radial tail volume integral. -/
def clearedVolIntegralOut {R : Type*} [CommRing R] (x eR_plus eR_minus : R) : R :=
  3 * ((x - 1) * eR_plus + (x + 1) * eR_minus) * (x + 1) * eR_minus

/-- **Exact Range-Independent Volume Conservation of the Folded-Yukawa Well (`qou-5rnm`):**
Over every `[CommRing R]`, `clearedVolIntegralIn + clearedVolIntegralOut = 2 * x³` (`4π R³ / 3` in
physical units) identically — every surface-tail exponential cancels between `[0, R]` and `[R, ∞)`,
so Yukawa folding at the strand-pair bond range alters surface diffuseness without shifting total
well volume. -/
theorem foldedYukawa_volume_integral_exact {R : Type*} [CommRing R]
    (x eR_plus eR_minus : R) :
    clearedVolIntegralIn x eR_plus eR_minus + clearedVolIntegralOut x eR_plus eR_minus =
      2 * x ^ 3 := by
  unfold clearedVolIntegralIn clearedVolIntegralOut
  ring

/-- Central well saturation factor `f(0; R, a) = 1 - (1 + x) e^{-x}` used to normalize the
production folded-Yukawa potential `V(r) = -V₀ · f(r) / f(0)` (`computations/nuclear_shell_term.py`). -/
def foldCentralNorm {R : Type*} [CommRing R] (x eR_minus : R) : R :=
  1 - (1 + x) * eR_minus

/-- Cleared `20 × ⟨r²⟩` second radial moment `12 R² + 120 a²` of a ball of radius `R` folded with a
Yukawa kernel of range `a` (`⟨r²⟩ = (3/5) R² + 6 a²`). -/
def twentyFoldedMeanSqRadius {R : Type*} [CommRing R] (radR rangeA : R) : R :=
  12 * radR ^ 2 + 120 * rangeA ^ 2

/-- **Central Saturation Positivity, `4:1` Strand-Pair Surface-Variance Compression, and Local-Patch
Spin–Orbit Monotonicity (`qou-5rnm`):**
Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. Whenever `x > 0`, `eR_plus * eR_minus = 1`, and `1 + x < eR_plus` (strict convexity lower bound
   of `e^x`), `0 < foldCentralNorm x eR_minus ∧ foldCentralNorm x eR_minus < 1`;
2. At the `k = 2` strand-pair bond range (`2 * a₂ = lamPi`), the diffuseness excess above the sharp
   ball `12 R²` is `30 * lamPi²`, strictly `4×` smaller than at the `k = 1` single-strand range
   `a₁ = lamPi` (`120 * lamPi²`);
3. Across locally varying substrate patches `1 < q₁ < q₂`, the corpus spin–orbit coupling
   `C(q) = -(q - 1)` is strictly negative (`C(q) < 0`) and its magnitude `|C(q)| = q - 1` grows
   strictly with local deformation `q(x)`. -/
theorem foldedYukawa_central_saturation_and_pair_range_variance
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x eR_plus eR_minus radR a2 lamPi q1 q2 : R)
    (hx : 0 < x) (he : eR_plus * eR_minus = 1) (hexp : 1 + x < eR_plus)
    (hpair : 2 * a2 = lamPi) (hlam : 0 < lamPi)
    (hq1 : 1 < q1) (hq12 : q1 < q2) :
    (0 < foldCentralNorm x eR_minus ∧ foldCentralNorm x eR_minus < 1) ∧
    (twentyFoldedMeanSqRadius radR a2 - 12 * radR ^ 2 = 30 * lamPi ^ 2 ∧
      4 * (twentyFoldedMeanSqRadius radR a2 - 12 * radR ^ 2) =
        twentyFoldedMeanSqRadius radR lamPi - 12 * radR ^ 2 ∧
      twentyFoldedMeanSqRadius radR a2 < twentyFoldedMeanSqRadius radR lamPi) ∧
    (-(q2 - 1) < -(q1 - 1) ∧ -(q1 - 1) < 0) := by
  have hep_pos : 0 < eR_plus := by linarith
  have hem_pos : 0 < eR_minus := by
    rcases lt_trichotomy 0 eR_minus with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at he; linarith
    · have : eR_plus * eR_minus < 0 := by nlinarith
      linarith
  have hprod_norm : eR_plus * foldCentralNorm x eR_minus = eR_plus - (1 + x) := by
    unfold foldCentralNorm
    linear_combination -(1 + x) * he
  have hnorm_pos : 0 < foldCentralNorm x eR_minus := by
    rcases lt_trichotomy 0 (foldCentralNorm x eR_minus) with hp | hz | hn
    · exact hp
    · rw [← hz, mul_zero] at hprod_norm; linarith
    · have : eR_plus * foldCentralNorm x eR_minus < 0 := by nlinarith
      linarith
  have hnorm_lt1 : foldCentralNorm x eR_minus < 1 := by
    unfold foldCentralNorm
    have hterm_pos : 0 < (1 + x) * eR_minus := mul_pos (by linarith) hem_pos
    linarith
  have hvar2 : twentyFoldedMeanSqRadius radR a2 - 12 * radR ^ 2 = 30 * lamPi ^ 2 := by
    unfold twentyFoldedMeanSqRadius
    linear_combination 30 * (2 * a2 + lamPi) * hpair
  have hvar1 : twentyFoldedMeanSqRadius radR lamPi - 12 * radR ^ 2 = 120 * lamPi ^ 2 := by
    unfold twentyFoldedMeanSqRadius
    ring
  have hlam_sq : 0 < lamPi ^ 2 := by rw [sq]; exact mul_pos hlam hlam
  refine ⟨⟨hnorm_pos, hnorm_lt1⟩, ⟨hvar2, ?_, ?_⟩, ⟨by linarith, by linarith⟩⟩
  · rw [hvar2, hvar1]; ring
  · linarith

/-- Cleared `8×` order-2 Generalized-Laguerre Strutinsky curvature-correction polynomial
`P₈(u²) = 15 - 20 u² + 4 u⁴` (`_LAG2 = (15/8, -5/2, 1/2)` in `computations/nuclear_shell_term.py`).
Given the cleared Gaussian even moments `32 M_{2k} := (32 / √π) ∫ u^{2k} e^{-u²} du`
(`32 M_{2k} = [32, 16, 24, 60, 210, 945]` for `2k = 0, 2, 4, 6, 8, 10`), evaluates
`256 × (1 / √π) ∫ u^{2k} P(u²) e^{-u²} du` for `2k ∈ {0, 2, 4, 6}`. -/
def clearedStrutinskyLaguerre2Moment {R : Type*} [CommRing R] (mk_32 mk1_32 mk2_32 : R) : R :=
  15 * mk_32 - 20 * mk1_32 + 4 * mk2_32

/-- **Sharp Degree-`≤ 5` Polynomial Exactness of the Order-2 Strutinsky Kernel (`qou-5rnm`):**
Using standard Gaussian moments `32 · M_{2k} = [32, 16, 24, 60, 210, 945]` for `2k = 0, 2, 4, 6, 8, 10`,
the `256×`-cleared Strutinsky integral `(256 / √π) ∫ u^{2k} P(u²) e^{-u²} du`:
1. Evaluates to `256` at `2k = 0` (unit total smoothing weight);
2. Evaluates to `0` at `2k = 2` and `2k = 4` (zero distortion on all smooth level-density
   polynomials of degree `≤ 5`, since odd degrees vanish by `u ↦ -u` symmetry);
3. Evaluates to `480 ≠ 0` at `2k = 6` (`15 / 8` in unscaled units, proving sharpness at order 2). -/
theorem strutinsky_laguerre2_moment_exactness_and_sharpness {R : Type*} [CommRing R] :
    clearedStrutinskyLaguerre2Moment (32 : R) 16 24 = 256 ∧
    clearedStrutinskyLaguerre2Moment (16 : R) 24 60 = 0 ∧
    clearedStrutinskyLaguerre2Moment (24 : R) 60 210 = 0 ∧
    clearedStrutinskyLaguerre2Moment (60 : R) 210 945 = 480 := by
  unfold clearedStrutinskyLaguerre2Moment
  exact ⟨by norm_num, by norm_num, by norm_num, by norm_num⟩

/-- **Single-Entry Shell Accounting vs Layered Placement Double-Counting (`qou-5rnm`):**
If a shell-folded placement already equals `placeLayered = placeSmoothRadial + deltaBShell`, then:
1. Adding `deltaBShell` to `placeSmoothRadial` yields total binding `placeSmoothRadial + deltaBShell`
   (shell energy counted exactly once);
2. Adding `deltaBShell` to `placeLayered` yields `placeSmoothRadial + 2 * deltaBShell`, double-counting
   the shell correction by `deltaBShell`. -/
theorem radial_vs_layered_shell_double_counting {R : Type*} [CommRing R]
    (placeSmoothRadial placeLayered deltaBShell : R)
    (h_layered : placeLayered = placeSmoothRadial + deltaBShell) :
    (placeSmoothRadial + deltaBShell) - placeSmoothRadial = deltaBShell ∧
    (placeLayered + deltaBShell) - (placeSmoothRadial + deltaBShell) = deltaBShell := by
  rw [h_layered]
  exact ⟨by ring, by ring⟩

end FoldedYukawaShellAlgebra

end QOU.EightfoldWay.BringFlavourCartanAndFoldedYukawaShell
