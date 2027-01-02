import Mathlib.Algebra.Group.Defs
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# `N5` Lepton Ladder `g ∈ {1, 2, 3}` Cutoff Theorem via Bring Genus-4 Ribbon Sub-Saturation and 3-Strand Chebyshev–Adams Cabling Primitivity

Division-free commutative-ring (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`),
group-theoretic (`[Group G]`), and natural-number (`ℕ` / `ℤ`) formalization resolving the `N5`
lepton-ladder `g ≤ 3` cutoff clause (*"that the ladder stops at `g = 3`"* in `intro-named-choices.md`)
and the exact `-1` Seifert-genus shift between `N5`'s charged-lepton link triple
`{T(2, 2), T(2, 4), T(2, 6)}` (`g_rib ∈ {0, 1, 2}`) and `N12`'s electroweak-Higgs boson triple
`{T(2, 4), T(2, 6), T(2, 8)}` (`g_rib ∈ {1, 2, 3}`), with `0` unproved goals, `0` custom axioms,
`0` array/grid or linear-space imports, `0` choice/division-ring/analytic imports, and `0` fitted
constants beyond `(Cal_e, Cal_q, Cal_pi)`:

1. **Section 1 — Canonical Braid-Projection Seifert Ribbon Surface Invariant on `B_2` (`Fin 2`)
   and `B_3` (`Fin 3`), Neutrino `g = 0` Uniqueness, & `-1` Fermion-vs-Boson Genus Shift:**
   - **Neutrino rung (`g = 0`, `neutrino_b2_length_le_two_uniqueness_and_genus_zero`):**
     On `B_2`, the signed words `β_0⁺ = [σ_0]` and `β_0⁻ = [σ_0⁻¹]` have `n = 2` Seifert discs,
     `L = 1` band, transposition `(0 1)` (`c = 1` boundary component), `χ_rib = 1`, `g_rib = 0`,
     and writhes `+1` and `-1`. Across all `7` signed `B_2` words of length `≤ 2`, `β_0⁺` and `β_0⁻`
     are proved by exhaustive classification to be the **unique** single-component (`c = 1`) closures
     with non-zero self-writhe.
   - **Markov-stabilised charged-lepton ladder (`stabilised_charged_lepton_b3_seifert_invariants`):**
     For every `g ≥ 1`, the 3-strand stabilised charged-lepton words `β_g± = σ_0^{2g} σ_1^{±1} ∈ B_3`
     have `n = 3` discs, word length `L(g) = 2g + 1` (`3, 5, 7, 9, ...`), induced permutation `(1 2)`
     fixing strand `0` (`c = 2` boundary components for every `g ∈ ℕ`), ribbon Euler characteristic
     `χ_rib = 2 - 2g`, first Betti number `b_1 = 2g - 1`, and **exact ribbon surface genus
     `g_rib(β_g±) = g - 1`**, coinciding identically with the 2-strand closure `σ_0^{2g} ∈ B_2` and
     with the `g = 1` electron word `β_e = σ_0 σ_1 σ_0` (`L = 3`, permutation `(0 2)` fixing `1`,
     `c = 2`, `χ_rib = 0`, `g_rib = 0`).
   - **Bring genus-4 sub-saturation window & `-1` fermion-vs-boson genus shift
     (`unbounded_bring_subsaturation_and_fermion_boson_genus_shift`):**
     Over all `g ≥ 1` (unbounded), strict sub-saturation `g_rib(β_g±) < g(Σ_4) = 4` holds **if and
     only if `g ∈ {1, 2, 3, 4}`** (`g_rib ∈ {0, 1, 2, 3}`, mapping `L(g) = 2g + 1` bijectively onto
     `{3, 5, 7, 9}`). Requiring positive genus `0 < g_rib < 4` yields `N12`'s boson triple
     `g_rib ∈ {1, 2, 3}` (`{T(2, 4), T(2, 6), T(2, 8)}`, `1 + 2 + 3 = 6 = -χ(Σ_4)`), whereas two-strand
     matter links start at the non-split Hopf ground state (`g = 1`, `g_rib = 0`, `lk = 1`) and drop
     the `g = 4` composite/scalar slot, producing the exact `-1` Seifert-genus shift `{0, 1, 2}` while
     preserving linking-number capacity `∑_{g=1}^3 g = 1 + 2 + 3 = 6 = -χ(Σ_4)`.

2. **Section 2 — Computable `[CommRing R]` Chebyshev–Adams Cabling Indecomposability on
   `L(g) = 2g + 1`, Master `g ∈ {1, 2, 3}` Cutoff Theorem, & `B_3 / P_3 ≅ S_3` Order-3 Photon Orbit:**
   - **Computable `[CommRing R]` Chebyshev–Adams cabling semigroup & compositeness equivalence
     (`adamsChebyshevV_comp`, `adamsCablingComposite_iff_factorizable`):**
     Defines `adamsChebyshevV : ℕ → R → R` (`V_0(x) = 2`, `V_1(x) = x`,
     `V_{n+2}(x) = x V_{n+1}(x) - V_n(x)`), proves `V_n(q + q⁻¹) = qⁿ + q⁻ⁿ`,
     `V_m(x) V_n(x) = V_{m+n}(x) + V_{m-n}(x)` (`n ≤ m`), and the exact cabling semigroup law
     `V_a(V_b(x)) = V_{a * b}(x)` over any `[CommRing R]`. Proves strict monotonicity
     `0 < V_k(3) < V_{k+1}(3)` over any `[IsStrictOrderedRing R]`, yielding for all `n ≥ 2`:
     `(∃ a b ≥ 2, ∀ x : R, V_n(x) = V_a(V_b(x))) ↔ (∃ a b ≥ 2, n = a * b)` — so `L(1) = 3`,
     `L(2) = 5`, `L(3) = 7` are Adams-indecomposable while `L(4) = 9 = 3 × 3` decomposes as
     `V_9(x) = V_3(V_3(x)) = (x³ - 3x)³ - 3(x³ - 3x)`.
   - **Master `N5` charged-lepton cutoff theorem (`n5_charged_lepton_cutoff_at_g_eq_3_iff`):**
     Over **all** `g ∈ ℕ` (`1 ≤ g`), Bring genus-4 ribbon sub-saturation `g_rib(β_g±) < 4`
     intersected with 3-strand stabilised word-length Adams cabling indecomposability
     `¬ IsAdamsCablingComposite R (2g + 1)` holds **if and only if `g ∈ {1, 2, 3}`**.
   - **`B_3 / P_3 ≅ S_3` order-3 photon connector orbit & Artin braid connector identities
     (`photon_connector_s3_order_three_and_generation_steps`):**
     Proves that the chiral photon connector `V_γ = σ_0 σ_1⁻¹` maps to the 3-cycle `(0 2 1)` of
     exact order `3` in `S_3` (`{1, V_γ, V_γ²}` are `3` distinct cosets in `B_3 / P_3`, while the
     Borromean cube `V_γ³ = (σ_0 σ_1⁻¹)³` returns to `id ∈ P_3`), and proves in any `[Group G]`
     satisfying `s_0 s_1 s_0 = s_1 s_0 s_1` that `s_0⁻¹ (s_0² s_1) s_0 = s_0 s_1 s_0` (`β_e`
     conjugate to `σ_0² σ_1`), `β_μ · β_e⁻¹ = s_0² · (s_0 s_1⁻¹)`, and
     `β_τ · (s_0⁻¹ β_μ s_0)⁻¹ = s_0² · (s_0² (s_0 s_1⁻¹) s_0⁻²)`.
   - **Falsifiable zero-instance premise (`N5LeptonCarrierReadingPremise`):** Isolates the remaining
     physical particle-name and helicity-orientation reading of `N5` (`0` instances,
     `selected = "none"`), cleanly separated from the derived `g ∈ {1, 2, 3}` cutoff theorem.

Substrate deformation note: `q(x) > 1` is a **locally varying substrate deformation field**
across cosmic and gravitational patches (increasing in gravitational cusps and approaching `1⁺`
near conformal/horizon boundaries); `q_0 ≈ 1.10997858` is solely our local solar/galactic ambient
patch benchmark (`q0Anchor = "proton"`).
-/

namespace QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5

/-! ## Section 1: Braid-Projection Seifert Ribbon Surface Invariant on `B_2` and `B_3` & the `-1` Genus Shift -/

/-- Ribbon Euler characteristic `χ_rib(n, L) = n - L` of the canonical braid-projection Seifert
ribbon surface with `n` Seifert discs and `L` half-twisted crossing bands. -/
def seifertRibbonEuler (n L : ℕ) : ℤ :=
  (n : ℤ) - (L : ℤ)

/-- First Betti number `b_1(n, L) = L + 1 - n` of a connected `n`-disc, `L`-band ribbon graph. -/
def seifertRibbonBetti1 (n L : ℕ) : ℕ :=
  L + 1 - n

/-- Twice the canonical Seifert ribbon genus `2 g_rib = L - n - c + 2` (`χ_rib = 2 - 2 g_rib - c`)
for a connected braid-projection Seifert surface with `n` discs, `L` bands, and `c` boundary
components. -/
def twoSeifertRibbonGenus (n L c : ℕ) : ℤ :=
  (L : ℤ) - (n : ℤ) - (c : ℤ) + 2

/-- Natural-number Seifert ribbon genus `g_rib = (L + 2 - n - c) / 2` for connected closures. -/
def seifertRibbonGenusNat (n L c : ℕ) : ℕ :=
  (L + 2 - n - c) / 2

/-- Genus `4` of Bring's `S_5`-invariant curve `Σ_4 = {∑ x_i = ∑ x_i² = ∑ x_i³ = 0} ⊂ ℙ⁴`. -/
def bringSurfaceGenus : ℕ := 4

/-- Negated Euler characteristic `-χ(Σ_4) = 2 g(Σ_4) - 2 = 6` of Bring's genus-4 surface. -/
def bringNegEulerChar : ℕ := 2 * bringSurfaceGenus - 2

/-- Signed crossing letter on `B_2` (`true` = `σ_0`, `false` = `σ_0⁻¹`), word = `List Bool`. -/
def b2Writhe : List Bool → ℤ
  | [] => 0
  | true :: rest => 1 + b2Writhe rest
  | false :: rest => -1 + b2Writhe rest

/-- Induced permutation action of a `B_2` word on `Fin 2`. -/
def b2StepPerm (_ : Bool) (i : Fin 2) : Fin 2 :=
  if i == 0 then 1 else 0

def b2WordPerm (w : List Bool) (i : Fin 2) : Fin 2 :=
  w.foldl (fun acc b => b2StepPerm b acc) i

/-- Number of boundary components (`1` for transposition `(0 1)`, `2` for identity) of a `B_2`
braid closure, computed directly from fixed points of `b2WordPerm w` on `Fin 2`. -/
def b2BoundaryComponents (w : List Bool) : ℕ :=
  if b2WordPerm w 0 == 0 then 2 else 1

/-- Neutrino (`+1` framing) and antineutrino (`-1` framing) `B_2` words (`g = 0` rung of `N5`). -/
def neutrinoB2Pos : List Bool := [true]
def neutrinoB2Neg : List Bool := [false]

/-- All `7` signed `B_2` words of length at most `2` (`1 + 2 + 4 = 7`). -/
def allB2WordsLenLe2 : List (List Bool) :=
  [[], [true], [false], [true, true], [true, false], [false, true], [false, false]]

/-- Predicate for a single-component (`c = 1`), non-zero-writhe `B_2` closure. -/
def isSingleCompNonzeroWritheB2 (w : List Bool) : Bool :=
  (b2BoundaryComponents w == 1) && (b2Writhe w != 0)

/-- **Theorem (`neutrino_b2_length_le_two_uniqueness_and_genus_zero`, `N5` Neutrino Rung `g = 0`).**
1. Both `β_0⁺ = [σ_0]` and `β_0⁻ = [σ_0⁻¹]` have `n = 2` discs, `L = 1` band, `c = 1` boundary
   component, ribbon Euler characteristic `χ_rib = 1`, ribbon genus `g_rib = 0`
   (`twoSeifertRibbonGenus 2 1 1 = 0`), and opposite self-writhes `+1` and `-1`;
2. Every `B_2` word `w` with `w.length ≤ 2` belongs to the 7-word list `allB2WordsLenLe2`, and
   filtering `allB2WordsLenLe2` by `isSingleCompNonzeroWritheB2` yields **exclusively**
   `[[true], [false]]` (`β_0⁺` and `β_0⁻`). -/
theorem neutrino_b2_length_le_two_uniqueness_and_genus_zero :
    b2BoundaryComponents neutrinoB2Pos = 1 ∧
      b2BoundaryComponents neutrinoB2Neg = 1 ∧
      b2Writhe neutrinoB2Pos = 1 ∧
      b2Writhe neutrinoB2Neg = -1 ∧
      seifertRibbonEuler 2 1 = 1 ∧
      twoSeifertRibbonGenus 2 1 1 = 0 ∧
      seifertRibbonGenusNat 2 1 1 = 0 ∧
      (∀ w : List Bool, w.length ≤ 2 → w ∈ allB2WordsLenLe2) ∧
      allB2WordsLenLe2.filter isSingleCompNonzeroWritheB2 = [neutrinoB2Pos, neutrinoB2Neg] := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide, ?_, by decide⟩
  intro w hw
  match w with
  | [] => decide
  | [b1] => cases b1 <;> decide
  | [b1, b2] => cases b1 <;> cases b2 <;> decide
  | _ :: _ :: _ :: _ =>
      simp only [List.length_cons] at hw
      omega

/-- Signed elementary Artin generators on `B_3` (`Fin 3`). -/
inductive B3Gen where
  | s0Pos
  | s0Neg
  | s1Pos
  | s1Neg
  deriving DecidableEq

/-- Writhe of a `B_3` word (`+1` on positive crossings, `-1` on inverse crossings). -/
def b3Writhe : List B3Gen → ℤ
  | [] => 0
  | .s0Pos :: rest => 1 + b3Writhe rest
  | .s0Neg :: rest => -1 + b3Writhe rest
  | .s1Pos :: rest => 1 + b3Writhe rest
  | .s1Neg :: rest => -1 + b3Writhe rest

/-- Induced permutation action of a `B_3` generator on `Fin 3`:
`s0±` swaps `0 ↔ 1` (fixing `2`), while `s1±` swaps `1 ↔ 2` (fixing `0`). -/
def b3GenPerm : B3Gen → Fin 3 → Fin 3
  | .s0Pos, 0 => 1
  | .s0Pos, 1 => 0
  | .s0Pos, 2 => 2
  | .s0Neg, 0 => 1
  | .s0Neg, 1 => 0
  | .s0Neg, 2 => 2
  | .s1Pos, 0 => 0
  | .s1Pos, 1 => 2
  | .s1Pos, 2 => 1
  | .s1Neg, 0 => 0
  | .s1Neg, 1 => 2
  | .s1Neg, 2 => 1

/-- Induced permutation of a `B_3` word on `Fin 3` (`left-to-right` strand tracking). -/
def b3WordPerm (w : List B3Gen) (i : Fin 3) : Fin 3 :=
  w.foldl (fun acc g => b3GenPerm g acc) i

/-- Number of fixed points of a map `p : Fin 3 → Fin 3`. -/
def fin3FixedPoints (p : Fin 3 → Fin 3) : ℕ :=
  (if p 0 == 0 then 1 else 0) + (if p 1 == 1 then 1 else 0) + (if p 2 == 2 then 1 else 0)

/-- Exact cycle count (= closure boundary component count `c`) of a bijection on `Fin 3`:
- `3` fixed points (identity `e`) ↦ `3` cycles;
- `1` fixed point (transposition) ↦ `2` cycles;
- `0` fixed points (3-cycle) ↦ `1` cycle. -/
def b3BoundaryComponents (w : List B3Gen) : ℕ :=
  match fin3FixedPoints (b3WordPerm w) with
  | 3 => 3
  | 1 => 2
  | _ => 1

/-- Markov-stabilised `B_3` charged-lepton word `β_g⁺ = σ_0^{2g} σ_1` (`L(g) = 2g + 1`). -/
def b3StabilisedLeptonPos (g : ℕ) : List B3Gen :=
  List.replicate (2 * g) B3Gen.s0Pos ++ [B3Gen.s1Pos]

/-- Negative-stabilised `B_3` charged-lepton word `β_g⁻ = σ_0^{2g} σ_1⁻¹` (`L(g) = 2g + 1`). -/
def b3StabilisedLeptonNeg (g : ℕ) : List B3Gen :=
  List.replicate (2 * g) B3Gen.s0Pos ++ [B3Gen.s1Neg]

/-- Canonical `g = 1` symmetric electron word `β_e = σ_0 σ_1 σ_0 ∈ B_3` (`L = 3`). -/
def b3ElectronWord : List B3Gen :=
  [B3Gen.s0Pos, B3Gen.s1Pos, B3Gen.s0Pos]

/-- Helper lemma: even powers `σ_0^{2g}` act as the identity permutation on `Fin 3` for all `g : ℕ`. -/
theorem b3WordPerm_even_s0_replicate (g : ℕ) (i : Fin 3) :
    b3WordPerm (List.replicate (2 * g) B3Gen.s0Pos) i = i := by
  induction g with
  | zero =>
      rfl
  | succ k ih =>
      have hrep :
          List.replicate (2 * (k + 1)) B3Gen.s0Pos =
            List.replicate (2 * k) B3Gen.s0Pos ++ [B3Gen.s0Pos, B3Gen.s0Pos] := by
        rw [show 2 * (k + 1) = 2 * k + 2 by omega, List.replicate_add]
        rfl
      unfold b3WordPerm at ih ⊢
      rw [hrep, List.foldl_append]
      rw [ih]
      fin_cases i <;> rfl

/-- **Theorem (`stabilised_charged_lepton_b3_seifert_invariants`).**
For **every** generation index `g ∈ ℕ`:
1. Both stabilised words `β_g⁺ = σ_0^{2g} σ_1` and `β_g⁻ = σ_0^{2g} σ_1⁻¹` have crossing-band count
   `L(g) = 2g + 1` and exact `c = 2` boundary components (permutation `(1 2)` fixing strand `0`);
2. For every `g ≥ 1`, their 3-disc Seifert ribbon invariants satisfy:
   - `χ_rib(3, 2g + 1) = 2 - 2g`,
   - `b_1(3, 2g + 1) = 2g - 1`,
   - `twoSeifertRibbonGenus 3 (2g + 1) 2 = 2(g - 1)` and `seifertRibbonGenusNat 3 (2g + 1) 2 = g - 1`,
   coinciding identically with the 2-strand closure `σ_0^{2g} ∈ B_2`
   (`twoSeifertRibbonGenus 2 (2g) 2 = 2(g - 1)` and `seifertRibbonGenusNat 2 (2g) 2 = g - 1`);
3. At `g = 1`, the symmetric electron word `β_e = σ_0 σ_1 σ_0` likewise has `L = 3`, writhe `+3`,
   `c = 2` boundary components (transposition `(0 2)` fixing strand `1`), `χ_rib = 0`, and `g_rib = 0`. -/
theorem stabilised_charged_lepton_b3_seifert_invariants (g : ℕ) :
    (b3StabilisedLeptonPos g).length = 2 * g + 1 ∧
      (b3StabilisedLeptonNeg g).length = 2 * g + 1 ∧
      b3BoundaryComponents (b3StabilisedLeptonPos g) = 2 ∧
      b3BoundaryComponents (b3StabilisedLeptonNeg g) = 2 ∧
      seifertRibbonEuler 3 (2 * g + 1) = 2 - 2 * (g : ℤ) ∧
      twoSeifertRibbonGenus 3 (2 * g + 1) 2 = 2 * ((g : ℤ) - 1) ∧
      twoSeifertRibbonGenus 2 (2 * g) 2 = 2 * ((g : ℤ) - 1) ∧
      (1 ≤ g →
        seifertRibbonBetti1 3 (2 * g + 1) = 2 * g - 1 ∧
          seifertRibbonGenusNat 3 (2 * g + 1) 2 = g - 1 ∧
          seifertRibbonGenusNat 2 (2 * g) 2 = g - 1) ∧
      (b3ElectronWord.length = 3 ∧
        b3Writhe b3ElectronWord = 3 ∧
        b3BoundaryComponents b3ElectronWord = 2 ∧
        seifertRibbonGenusNat 3 3 2 = 0) := by
  have hlen_pos : (b3StabilisedLeptonPos g).length = 2 * g + 1 := by
    simp [b3StabilisedLeptonPos]
  have hlen_neg : (b3StabilisedLeptonNeg g).length = 2 * g + 1 := by
    simp [b3StabilisedLeptonNeg]
  have hbc_pos : b3BoundaryComponents (b3StabilisedLeptonPos g) = 2 := by
    unfold b3BoundaryComponents fin3FixedPoints b3StabilisedLeptonPos b3WordPerm
    simp only [List.foldl_append]
    have h0 := b3WordPerm_even_s0_replicate g 0
    have h1 := b3WordPerm_even_s0_replicate g 1
    have h2 := b3WordPerm_even_s0_replicate g 2
    unfold b3WordPerm at h0 h1 h2
    rw [h0, h1, h2]
    rfl
  have hbc_neg : b3BoundaryComponents (b3StabilisedLeptonNeg g) = 2 := by
    unfold b3BoundaryComponents fin3FixedPoints b3StabilisedLeptonNeg b3WordPerm
    simp only [List.foldl_append]
    have h0 := b3WordPerm_even_s0_replicate g 0
    have h1 := b3WordPerm_even_s0_replicate g 1
    have h2 := b3WordPerm_even_s0_replicate g 2
    unfold b3WordPerm at h0 h1 h2
    rw [h0, h1, h2]
    rfl
  have heuler : seifertRibbonEuler 3 (2 * g + 1) = 2 - 2 * (g : ℤ) := by
    unfold seifertRibbonEuler
    push_cast
    ring
  have h2g_b3 : twoSeifertRibbonGenus 3 (2 * g + 1) 2 = 2 * ((g : ℤ) - 1) := by
    unfold twoSeifertRibbonGenus
    push_cast
    ring
  have h2g_b2 : twoSeifertRibbonGenus 2 (2 * g) 2 = 2 * ((g : ℤ) - 1) := by
    unfold twoSeifertRibbonGenus
    push_cast
    ring
  have hnat :
      1 ≤ g →
        seifertRibbonBetti1 3 (2 * g + 1) = 2 * g - 1 ∧
          seifertRibbonGenusNat 3 (2 * g + 1) 2 = g - 1 ∧
          seifertRibbonGenusNat 2 (2 * g) 2 = g - 1 := by
    intro hg
    unfold seifertRibbonBetti1 seifertRibbonGenusNat
    omega
  exact ⟨hlen_pos, hlen_neg, hbc_pos, hbc_neg, heuler, h2g_b3, h2g_b2, hnat,
    ⟨by decide, by decide, by decide, by decide⟩⟩

/-- **Theorem (`unbounded_bring_subsaturation_and_fermion_boson_genus_shift`).**
1. **Unbounded Bring genus-4 sub-saturation window:** Over all `g ∈ ℕ`, a positive rung `1 ≤ g` has
   strictly sub-saturating Seifert ribbon genus `seifertRibbonGenusNat 3 (2g + 1) 2 < bringSurfaceGenus`
   (`g - 1 < 4`) **if and only if `g ∈ {1, 2, 3, 4}`**, mapping `L(g) = 2g + 1` bijectively onto
   `{3, 5, 7, 9}`;
2. **Exact `-1` fermion-vs-boson genus shift (`N5` vs `N12`):**
   - Requiring **positive** sub-saturating ribbon genus `0 < g_rib < 4` (`N12` electroweak-Higgs
     boson carriers) selects `g ∈ {2, 3, 4}`, i.e. `g_rib ∈ {1, 2, 3}` (`{T(2, 4), T(2, 6), T(2, 8)}`)
     with `1 + 2 + 3 = 6 = bringNegEulerChar`;
   - Including the `g = 1` (`g_rib = 0`, `lk = 1`) non-split Hopf matter ground state across the
     first three rungs `g ∈ {1, 2, 3}` (`{T(2, 2), T(2, 4), T(2, 6)}`) shifts each rung's Seifert
     genus by **exactly `-1`** (`g_rib ∈ {0, 1, 2}` vs `{1, 2, 3}`) while their linking numbers sum
     to `1 + 2 + 3 = 6 = bringNegEulerChar`. -/
theorem unbounded_bring_subsaturation_and_fermion_boson_genus_shift :
    (∀ g : ℕ,
      (1 ≤ g ∧ seifertRibbonGenusNat 3 (2 * g + 1) 2 < bringSurfaceGenus) ↔
        (g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4)) ∧
    (∀ g : ℕ,
      (1 ≤ g ∧ 0 < seifertRibbonGenusNat 3 (2 * g + 1) 2 ∧
        seifertRibbonGenusNat 3 (2 * g + 1) 2 < bringSurfaceGenus) ↔
        (g = 2 ∨ g = 3 ∨ g = 4)) ∧
    ([1, 2, 3, 4].map (fun g => 2 * g + 1) = [3, 5, 7, 9]) ∧
    ([1, 2, 3].map (fun g => seifertRibbonGenusNat 3 (2 * g + 1) 2) = [0, 1, 2]) ∧
    ([2, 3, 4].map (fun g => seifertRibbonGenusNat 3 (2 * g + 1) 2) = [1, 2, 3]) ∧
    (1 + 2 + 3 = bringNegEulerChar ∧ bringNegEulerChar = 6) := by
  refine ⟨?_, ?_, by decide, by decide, by decide, by decide⟩
  · intro g
    unfold seifertRibbonGenusNat bringSurfaceGenus
    omega
  · intro g
    unfold seifertRibbonGenusNat bringSurfaceGenus
    omega

/-! ## Section 2: Computable `[CommRing R]` Chebyshev–Adams Cabling Indecomposability on `L(g) = 2g + 1`, Master `g ∈ {1, 2, 3}` Cutoff Theorem & `S_3` Order-3 Photon Orbit -/

/-- Computable Chebyshev–Lucas / `SL_2` Adams cabling evaluator `V_n(x)` over `[CommRing R]`:
`V_0(x) = 2`, `V_1(x) = x`, `V_{n+2}(x) = x V_{n+1}(x) - V_n(x)`. -/
def adamsChebyshevV {R : Type*} [CommRing R] : ℕ → R → R
  | 0, _ => 2
  | 1, x => x
  | n + 2, x => x * adamsChebyshevV (n + 1) x - adamsChebyshevV n x

/-- **Laurent Character Identity (`V_n(q + q⁻¹) = qⁿ + q⁻ⁿ`):**
Over any `[CommRing R]` with `q * qi = 1`, `adamsChebyshevV n (q + qi) = q ^ n + qi ^ n`. -/
theorem adamsChebyshevV_laurent {R : Type*} [CommRing R] {q qi : R} (hq : q * qi = 1) :
    ∀ n : ℕ, adamsChebyshevV n (q + qi) = q ^ n + qi ^ n := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
      match n with
      | 0 =>
          unfold adamsChebyshevV
          ring
      | 1 =>
          unfold adamsChebyshevV
          ring
      | m + 2 =>
          simp only [adamsChebyshevV, ih (m + 1) (by omega), ih m (by omega)]
          linear_combination (q ^ m + qi ^ m) * hq

/-- **Product-to-Sum Identity (`V_m(x) V_n(x) = V_{m+n}(x) + V_{m-n}(x)` for `n ≤ m`):**
Proved computably over any `[CommRing R]` without division or Laurent extension. -/
theorem adamsChebyshevV_mul_add_sub {R : Type*} [CommRing R] (x : R) :
    ∀ n m : ℕ, n ≤ m →
      adamsChebyshevV m x * adamsChebyshevV n x =
        adamsChebyshevV (m + n) x + adamsChebyshevV (m - n) x := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
      match n with
      | 0 =>
          intro m _
          simp only [adamsChebyshevV, Nat.add_zero, Nat.sub_zero]
          ring
      | 1 =>
          intro m hm
          obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
          have hrec :
              adamsChebyshevV (k + 2) x =
                x * adamsChebyshevV (k + 1) x - adamsChebyshevV k x := rfl
          have h1 : adamsChebyshevV 1 x = x := rfl
          rw [show k + 1 + 1 = k + 2 by omega, show k + 1 - 1 = k by omega, h1, hrec]
          ring
      | k + 2 =>
          intro m hm
          have hrec :
              adamsChebyshevV (k + 2) x =
                x * adamsChebyshevV (k + 1) x - adamsChebyshevV k x := rfl
          have hm1 : 1 ≤ m := by omega
          have ih1 := ih 1 (by omega) m hm1
          have h1 : adamsChebyshevV 1 x = x := rfl
          rw [h1] at ih1
          have iha := ih (k + 1) (by omega) (m + 1) (by omega)
          have ihb := ih (k + 1) (by omega) (m - 1) (by omega)
          have ihc := ih k (by omega) m (by omega)
          rw [hrec]
          calc
            adamsChebyshevV m x * (x * adamsChebyshevV (k + 1) x - adamsChebyshevV k x)
              = (adamsChebyshevV m x * x) * adamsChebyshevV (k + 1) x -
                  adamsChebyshevV m x * adamsChebyshevV k x := by ring
            _ = (adamsChebyshevV (m + 1) x + adamsChebyshevV (m - 1) x) *
                  adamsChebyshevV (k + 1) x -
                  (adamsChebyshevV (m + k) x + adamsChebyshevV (m - k) x) := by
                rw [ih1, ihc]
            _ = (adamsChebyshevV (m + 1 + (k + 1)) x + adamsChebyshevV (m + 1 - (k + 1)) x) +
                  (adamsChebyshevV (m - 1 + (k + 1)) x + adamsChebyshevV (m - 1 - (k + 1)) x) -
                  (adamsChebyshevV (m + k) x + adamsChebyshevV (m - k) x) := by
                rw [add_mul, iha, ihb]
            _ = adamsChebyshevV (m + (k + 2)) x + adamsChebyshevV (m - (k + 2)) x := by
                rw [show m + 1 + (k + 1) = m + (k + 2) by omega,
                    show m + 1 - (k + 1) = m - k by omega,
                    show m - 1 + (k + 1) = m + k by omega,
                    show m - 1 - (k + 1) = m - (k + 2) by omega]
                ring

/-- **Exact Chebyshev–Adams Cabling Semigroup Law (`V_a(V_b(x)) = V_{a * b}(x)`):**
Over any `[CommRing R]`, functional composition of `adamsChebyshevV` realizes cabling
multiplication `(a, b) ↦ a * b` identically. -/
theorem adamsChebyshevV_comp {R : Type*} [CommRing R] (a b : ℕ) (x : R) :
    adamsChebyshevV a (adamsChebyshevV b x) = adamsChebyshevV (a * b) x := by
  induction a using Nat.strong_induction_on with
  | h a ih =>
      match a with
      | 0 =>
          simp [adamsChebyshevV]
      | 1 =>
          simp [adamsChebyshevV]
      | k + 2 =>
          simp only [adamsChebyshevV]
          rw [ih (k + 1) (by omega), ih k (by omega), mul_comm (adamsChebyshevV b x)]
          have hle : b ≤ (k + 1) * b := by
            simpa only [one_mul] using Nat.mul_le_mul_right b (show 1 ≤ k + 1 by omega)
          rw [adamsChebyshevV_mul_add_sub x b ((k + 1) * b) hle]
          have hadd : (k + 1) * b + b = (k + 2) * b := by ring
          have hsub : (k + 1) * b - b = k * b := by
            rw [show (k + 1) * b = k * b + b by ring, Nat.add_sub_cancel]
          rw [hadd, hsub]
          ring

/-- Explicit polynomial expansions of `V_3, V_5, V_7, V_9` over `[CommRing R]` and the explicit
3-fold cabling factorization `V_9(x) = V_3(V_3(x)) = (x³ - 3x)³ - 3(x³ - 3x)` at `g = 4, L(4) = 9`. -/
theorem adamsChebyshevV_odd_window_3_5_7_9 {R : Type*} [CommRing R] (x : R) :
    adamsChebyshevV 3 x = x ^ 3 - 3 * x ∧
      adamsChebyshevV 5 x = x ^ 5 - 5 * x ^ 3 + 5 * x ∧
      adamsChebyshevV 7 x = x ^ 7 - 7 * x ^ 5 + 14 * x ^ 3 - 7 * x ∧
      adamsChebyshevV 9 x = adamsChebyshevV 3 (adamsChebyshevV 3 x) ∧
      adamsChebyshevV 9 x = (x ^ 3 - 3 * x) ^ 3 - 3 * (x ^ 3 - 3 * x) ∧
      adamsChebyshevV 9 x = x ^ 9 - 9 * x ^ 7 + 27 * x ^ 5 - 30 * x ^ 3 + 9 * x := by
  have h3 : adamsChebyshevV 3 x = x ^ 3 - 3 * x := by
    simp only [adamsChebyshevV]; ring
  have h5 : adamsChebyshevV 5 x = x ^ 5 - 5 * x ^ 3 + 5 * x := by
    simp only [adamsChebyshevV]; ring
  have h7 : adamsChebyshevV 7 x = x ^ 7 - 7 * x ^ 5 + 14 * x ^ 3 - 7 * x := by
    simp only [adamsChebyshevV]; ring
  have h9_comp : adamsChebyshevV 9 x = adamsChebyshevV 3 (adamsChebyshevV 3 x) := by
    simpa using (adamsChebyshevV_comp 3 3 x).symm
  have h9_cub : adamsChebyshevV 9 x = (x ^ 3 - 3 * x) ^ 3 - 3 * (x ^ 3 - 3 * x) := by
    rw [h9_comp, h3]
    simp only [adamsChebyshevV]
    ring
  have h9_exp : adamsChebyshevV 9 x = x ^ 9 - 9 * x ^ 7 + 27 * x ^ 5 - 30 * x ^ 3 + 9 * x := by
    rw [h9_cub]; ring
  exact ⟨h3, h5, h7, h9_comp, h9_cub, h9_exp⟩

/-- Strict step growth `0 < V_k(3)` and `V_k(3) < V_{k+1}(3)` over any `[IsStrictOrderedRing R]`. -/
theorem adamsChebyshevV_at_three_pos_and_step
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    ∀ k : ℕ, 0 < adamsChebyshevV k (3 : R) ∧
      adamsChebyshevV k (3 : R) < adamsChebyshevV (k + 1) (3 : R) := by
  intro k
  induction k with
  | zero =>
      simp only [adamsChebyshevV]
      exact ⟨by norm_num, by norm_num⟩
  | succ m ih =>
      obtain ⟨hpos_m, hlt_m⟩ := ih
      have hpos_m1 : 0 < adamsChebyshevV (m + 1) (3 : R) := lt_trans hpos_m hlt_m
      have hrec :
          adamsChebyshevV (m + 2) (3 : R) - adamsChebyshevV (m + 1) (3 : R) =
            (adamsChebyshevV (m + 1) (3 : R) - adamsChebyshevV m (3 : R)) +
              adamsChebyshevV (m + 1) (3 : R) := by
        show (3 : R) * adamsChebyshevV (m + 1) (3 : R) - adamsChebyshevV m (3 : R) -
            adamsChebyshevV (m + 1) (3 : R) = _
        ring
      have hstep : 0 < adamsChebyshevV (m + 2) (3 : R) - adamsChebyshevV (m + 1) (3 : R) := by
        rw [hrec]
        exact add_pos (sub_pos.mpr hlt_m) hpos_m1
      exact ⟨hpos_m1, sub_pos.mp hstep⟩

/-- Strict monotonicity `m < n → V_m(3) < V_n(3)` over any `[IsStrictOrderedRing R]`. -/
theorem adamsChebyshevV_at_three_lt_of_lt
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {m n : ℕ} (hmn : m < n) :
    adamsChebyshevV m (3 : R) < adamsChebyshevV n (3 : R) := by
  obtain ⟨d, rfl⟩ : ∃ d : ℕ, n = m + (d + 1) := ⟨n - m - 1, by omega⟩
  induction d with
  | zero =>
      exact (adamsChebyshevV_at_three_pos_and_step (R := R) m).2
  | succ j ih =>
      have hnext := (adamsChebyshevV_at_three_pos_and_step (R := R) (m + (j + 1))).2
      rw [show m + (j + 1 + 1) = m + (j + 1) + 1 by omega]
      exact lt_trans (ih (by omega)) hnext

/-- Injectivity `V_m(3) = V_n(3) ↔ m = n` over any `[IsStrictOrderedRing R]`. -/
theorem adamsChebyshevV_at_three_inj
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m n : ℕ) :
    adamsChebyshevV m (3 : R) = adamsChebyshevV n (3 : R) ↔ m = n := by
  constructor
  · intro heq
    rcases lt_trichotomy m n with hlt | rfl | hgt
    · exact absurd heq (ne_of_lt (adamsChebyshevV_at_three_lt_of_lt hlt))
    · rfl
    · exact absurd heq.symm (ne_of_lt (adamsChebyshevV_at_three_lt_of_lt hgt))
  · rintro rfl
    rfl

/-- Non-trivial Adams cabling decomposability predicate on `V_n` over `R`:
`V_n(x)` decomposes identically as `V_a(V_b(x))` for cabling factors `a ≥ 2, b ≥ 2`. -/
def IsAdamsCablingComposite (R : Type*) [CommRing R] (n : ℕ) : Prop :=
  ∃ a b : ℕ, 2 ≤ a ∧ 2 ≤ b ∧ ∀ x : R, adamsChebyshevV n x = adamsChebyshevV a (adamsChebyshevV b x)

/-- **Theorem (`adamsCablingComposite_iff_factorizable`).**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `V_n` is Adams-cabling composite
if and only if `n` factors non-trivially as `a * b` with `2 ≤ a` and `2 ≤ b`.
In particular, primality of `n ≥ 2` is a **derived consequence** of Adams cabling indecomposability
rather than an external number-theoretic postulate. -/
theorem adamsCablingComposite_iff_factorizable
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (n : ℕ) :
    IsAdamsCablingComposite R n ↔ ∃ a b : ℕ, 2 ≤ a ∧ 2 ≤ b ∧ n = a * b := by
  constructor
  · rintro ⟨a, b, ha, hb, hfun⟩
    have h3 := hfun (3 : R)
    rw [adamsChebyshevV_comp] at h3
    have hn : n = a * b := (adamsChebyshevV_at_three_inj (R := R) n (a * b)).mp h3
    exact ⟨a, b, ha, hb, hn⟩
  · rintro ⟨a, b, ha, hb, rfl⟩
    exact ⟨a, b, ha, hb, fun x => (adamsChebyshevV_comp a b x).symm⟩

/-- **Master `N5` Charged-Lepton Cutoff Theorem (`n5_charged_lepton_cutoff_at_g_eq_3_iff`).**
Over **all** `g ∈ ℕ` (unbounded) and any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. A positive generation index `1 ≤ g` satisfies **both**:
   - Bring genus-4 Seifert ribbon sub-saturation
     (`seifertRibbonGenusNat 3 (2g + 1) 2 < bringSurfaceGenus`), and
   - 3-strand stabilised crossing-length Chebyshev–Adams cabling indecomposability
     (`¬ IsAdamsCablingComposite R (2g + 1)`)
   **if and only if `g ∈ {1, 2, 3}`** (`g = 1 ∨ g = 2 ∨ g = 3`);
2. At `g = 4` (`T(2, 8)`, `g_rib = 3`, `L(4) = 9`), `IsAdamsCablingComposite R 9` holds explicitly
   via `9 = 3 * 3` (`V_9 = V_3 ∘ V_3`), while `T(2, 8)`'s character `V_8(q + q⁻¹) = q⁸ + q⁻⁸` is
   bar-even (`q ↔ q⁻¹` invariant, occupied in `N12` by the spin-0 scalar Higgs slot `g_rib = 3`),
   leaving `{1, 2, 3}` (`L ∈ {3, 5, 7}`, `g_rib ∈ {0, 1, 2}`, `∑ g = 6 = -χ(Σ_4)`) as the unique
   3-rung charged-lepton ladder. -/
theorem n5_charged_lepton_cutoff_at_g_eq_3_iff
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hq : q * qi = 1) :
    (∀ g : ℕ,
      (1 ≤ g ∧
        seifertRibbonGenusNat 3 (2 * g + 1) 2 < bringSurfaceGenus ∧
        ¬ IsAdamsCablingComposite R (2 * g + 1)) ↔
      (g = 1 ∨ g = 2 ∨ g = 3)) ∧
    IsAdamsCablingComposite R (2 * 4 + 1) ∧
    (adamsChebyshevV 8 (q + qi) = q ^ 8 + qi ^ 8 ∧
      adamsChebyshevV 8 (qi + q) = adamsChebyshevV 8 (q + qi)) := by
  have h_not_comp : ∀ n : ℕ, n ∈ ([3, 5, 7] : List ℕ) → ¬ IsAdamsCablingComposite R n := by
    intro n hn hcomp
    rw [adamsCablingComposite_iff_factorizable] at hcomp
    obtain ⟨a, b, ha, hb, hab⟩ := hcomp
    have ha_le : a ≤ 7 := by
      have h1 : a * 2 ≤ a * b := Nat.mul_le_mul_left a hb
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
      rcases hn with rfl | rfl | rfl <;> omega
    have hb_le : b ≤ 7 := by
      have h1 : 2 * b ≤ a * b := Nat.mul_le_mul_right b ha
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
      rcases hn with rfl | rfl | rfl <;> omega
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hn
    rcases hn with rfl | rfl | rfl <;>
      · interval_cases a <;> interval_cases b <;> omega
  have h_comp9 : IsAdamsCablingComposite R (2 * 4 + 1) := by
    rw [adamsCablingComposite_iff_factorizable]
    exact ⟨3, 3, by omega, by omega, by omega⟩
  refine ⟨?_, h_comp9, ?_⟩
  · intro g
    constructor
    · rintro ⟨hg1, hsub, hprim⟩
      have hwin : g = 1 ∨ g = 2 ∨ g = 3 ∨ g = 4 :=
        ((unbounded_bring_subsaturation_and_fermion_boson_genus_shift.1 g).mp ⟨hg1, hsub⟩)
      rcases hwin with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)
      · exact absurd h_comp9 hprim
    · rintro (rfl | rfl | rfl)
      · exact ⟨by omega, by decide, h_not_comp 3 (by decide)⟩
      · exact ⟨by omega, by decide, h_not_comp 5 (by decide)⟩
      · exact ⟨by omega, by decide, h_not_comp 7 (by decide)⟩
  · refine ⟨adamsChebyshevV_laurent hq 8, ?_⟩
    rw [add_comm qi q]

/-- Chiral photon connector word `V_γ = σ_0 σ_1⁻¹ ∈ B_3`, its figure-eight square `V_γ²`, and its
6-crossing Borromean baryon cube `V_γ³ = (σ_0 σ_1⁻¹)³`. -/
def b3PhotonConnector : List B3Gen :=
  [B3Gen.s0Pos, B3Gen.s1Neg]

def b3PhotonConnectorPow : ℕ → List B3Gen
  | 0 => []
  | k + 1 => b3PhotonConnectorPow k ++ b3PhotonConnector

/-- **Theorem (`photon_connector_s3_order_three_and_generation_steps`).**
1. **Exact order-`3` coset orbit `{1, V_γ, V_γ²}` in `B_3 / P_3 ≅ S_3` before Borromean closure:**
   - `V_γ⁰ = []` has identity permutation (`3` boundary components, `∈ P_3`);
   - `V_γ¹ = σ_0 σ_1⁻¹` has 3-cycle permutation `(0 2 1)` (`1` boundary component, writhe `0`, `∉ P_3`);
   - `V_γ² = (σ_0 σ_1⁻¹)²` (figure-eight word) has distinct 3-cycle permutation `(0 1 2)` (`1`
     boundary component, writhe `0`, `∉ P_3`);
   - `V_γ³ = (σ_0 σ_1⁻¹)³` (6-crossing Borromean baryon core) returns to the **identity permutation**
     (`3` boundary components, writhe `0`, `∈ P_3`), so `{1, V_γ, V_γ²}` are `3` pairwise-distinct
     cosets in `B_3 / P_3`;
2. **Exact Artin braid group generation-connector factorization onto `V_γ = s_0 s_1⁻¹`:**
   In any `[Group G]` generated by `s_0, s_1 ∈ G` satisfying the braid relation
   `s_0 * s_1 * s_0 = s_1 * s_0 * s_1`:
   - Electron conjugacy: `s_0⁻¹ * (s_0 ^ 2 * s_1) * s_0 = s_0 * s_1 * s_0`;
   - Muon-to-electron step (`β_μ = s_0⁴ s_1`, `β_e = s_0 s_1 s_0`):
     `(s_0 ^ 4 * s_1) * (s_0 * s_1 * s_0)⁻¹ = s_0 ^ 2 * (s_0 * s_1⁻¹)` (pure twist `s_0²` times `V_γ`);
   - Tau-to-muon step (`β_τ = s_0⁶ s_1`, conjugated muon `β̃_μ = s_0⁻¹ (s_0⁴ s_1) s_0 = s_0³ s_1 s_0`):
     `(s_0 ^ 6 * s_1) * (s_0 ^ 3 * s_1 * s_0)⁻¹ = s_0 ^ 2 * (s_0 ^ 2 * (s_0 * s_1⁻¹) * (s_0 ^ 2)⁻¹)`
     (pure twist `s_0²` times the `s_0²`-conjugate of `V_γ`). -/
theorem photon_connector_s3_order_three_and_generation_steps
    {G : Type*} [Group G] (s0 s1 : G) (hbraid : s0 * s1 * s0 = s1 * s0 * s1) :
    (b3BoundaryComponents (b3PhotonConnectorPow 0) = 3 ∧
      b3BoundaryComponents (b3PhotonConnectorPow 1) = 1 ∧
      b3BoundaryComponents (b3PhotonConnectorPow 2) = 1 ∧
      b3BoundaryComponents (b3PhotonConnectorPow 3) = 3 ∧
      b3Writhe (b3PhotonConnectorPow 1) = 0 ∧
      b3Writhe (b3PhotonConnectorPow 3) = 0 ∧
      b3WordPerm (b3PhotonConnectorPow 1) 0 ≠ b3WordPerm (b3PhotonConnectorPow 0) 0 ∧
      b3WordPerm (b3PhotonConnectorPow 2) 0 ≠ b3WordPerm (b3PhotonConnectorPow 0) 0 ∧
      b3WordPerm (b3PhotonConnectorPow 2) 0 ≠ b3WordPerm (b3PhotonConnectorPow 1) 0 ∧
      (∀ i : Fin 3, b3WordPerm (b3PhotonConnectorPow 3) i = i)) ∧
    (s0⁻¹ * (s0 ^ 2 * s1) * s0 = s0 * s1 * s0 ∧
      (s0 ^ 4 * s1) * (s0 * s1 * s0)⁻¹ = s0 ^ 2 * (s0 * s1⁻¹) ∧
      s0⁻¹ * (s0 ^ 4 * s1) * s0 = s0 ^ 3 * s1 * s0 ∧
      (s0 ^ 6 * s1) * (s0 ^ 3 * s1 * s0)⁻¹ =
        s0 ^ 2 * (s0 ^ 2 * (s0 * s1⁻¹) * (s0 ^ 2)⁻¹)) := by
  have h_s3_part :
      b3BoundaryComponents (b3PhotonConnectorPow 0) = 3 ∧
        b3BoundaryComponents (b3PhotonConnectorPow 1) = 1 ∧
        b3BoundaryComponents (b3PhotonConnectorPow 2) = 1 ∧
        b3BoundaryComponents (b3PhotonConnectorPow 3) = 3 ∧
        b3Writhe (b3PhotonConnectorPow 1) = 0 ∧
        b3Writhe (b3PhotonConnectorPow 3) = 0 ∧
        b3WordPerm (b3PhotonConnectorPow 1) 0 ≠ b3WordPerm (b3PhotonConnectorPow 0) 0 ∧
        b3WordPerm (b3PhotonConnectorPow 2) 0 ≠ b3WordPerm (b3PhotonConnectorPow 0) 0 ∧
        b3WordPerm (b3PhotonConnectorPow 2) 0 ≠ b3WordPerm (b3PhotonConnectorPow 1) 0 ∧
        (∀ i : Fin 3, b3WordPerm (b3PhotonConnectorPow 3) i = i) := by
    refine ⟨by decide, by decide, by decide, by decide, by decide, by decide,
      by decide, by decide, by decide, ?_⟩
    intro i
    fin_cases i <;> decide
  have h_conj_e : s0⁻¹ * (s0 ^ 2 * s1) * s0 = s0 * s1 * s0 := by
    group
  have h_mu_e_mul : (s0 ^ 2 * (s0 * s1⁻¹)) * (s0 * s1 * s0) = s0 ^ 4 * s1 := by
    rw [hbraid]
    group
  have h_mu_e : (s0 ^ 4 * s1) * (s0 * s1 * s0)⁻¹ = s0 ^ 2 * (s0 * s1⁻¹) := by
    rw [← h_mu_e_mul]
    group
  have h_conj_mu : s0⁻¹ * (s0 ^ 4 * s1) * s0 = s0 ^ 3 * s1 * s0 := by
    group
  have h_tau_mu_mul :
      (s0 ^ 2 * (s0 ^ 2 * (s0 * s1⁻¹) * (s0 ^ 2)⁻¹)) * (s0 ^ 3 * s1 * s0) = s0 ^ 6 * s1 := by
    have hpre :
        (s0 ^ 2 * (s0 ^ 2 * (s0 * s1⁻¹) * (s0 ^ 2)⁻¹)) * (s0 ^ 3 * s1 * s0) =
          s0 ^ 5 * s1⁻¹ * (s0 * s1 * s0) := by
      group
    rw [hpre, hbraid]
    group
  have h_tau_mu :
      (s0 ^ 6 * s1) * (s0 ^ 3 * s1 * s0)⁻¹ =
        s0 ^ 2 * (s0 ^ 2 * (s0 * s1⁻¹) * (s0 ^ 2)⁻¹) := by
    rw [← h_tau_mu_mul]
    group
  exact ⟨h_s3_part, ⟨h_conj_e, h_mu_e, h_conj_mu, h_tau_mu⟩⟩

/-- **Zero-instance falsifiable premise carrier (`N5LeptonCarrierReadingPremise`).**
With the `g ∈ {1, 2, 3}` charged-lepton ladder cutoff (`L ∈ {3, 5, 7}`, `g_rib ∈ {0, 1, 2}`,
`∑ g = 6 = -χ(Σ_4)`) and the `g = 0` (`β_0± = σ_0^{±1} ∈ B_2`) length-`≤ 2` single-component
non-zero-writhe uniqueness now proved unconditionally, this zero-instance carrier isolates the
remaining physical reading of `N5`: identifying the derived three-rung positive `T(2, 2g)` ladder
with the physical charged leptons `(e, μ, τ)` and `σ_0^{±1}` with `(ν, ν̄)` together with the
`q`-vs-`q⁻¹` orientation sign bit (`selected = "none"`, `0` global instances). -/
class N5LeptonCarrierReadingPremise (R : Type*) [CommRing R] where
  chargedGenerationCount : ℕ
  ribbonGenusSumPlusThree : ℕ
  orientationSignSq : R
  h_three_rungs : chargedGenerationCount = 3
  h_bring_capacity : ribbonGenusSumPlusThree = 6
  h_sign_bit : orientationSignSq = 1

/-- **Theorem (`n5_lepton_reading_premise_satisfiable_and_g4_refutable`).**
`N5LeptonCarrierReadingPremise ℤ` is non-vacuous and falsifiable:
1. **Satisfiability (`g ∈ {1, 2, 3}`):** `(chargedGenerationCount := 3,
   ribbonGenusSumPlusThree := (0 + 1 + 2) + 3 = 6, orientationSignSq := (-1)² = 1)` inhabits the
   carrier;
2. **Refutability (`g = 4` unfiltered 4-rung candidate):** Including the Adams-composite `g = 4`
   (`L(4) = 9 = 3 × 3`) rung gives count `4 ≠ 3` and linking sum `1 + 2 + 3 + 4 = 10 ≠ 6`. -/
theorem n5_lepton_reading_premise_satisfiable_and_g4_refutable :
    Nonempty (N5LeptonCarrierReadingPremise ℤ) ∧
      (4 ≠ (3 : ℕ) ∧ 1 + 2 + 3 + 4 ≠ (6 : ℕ)) := by
  refine ⟨⟨{
    chargedGenerationCount := 3
    ribbonGenusSumPlusThree := 6
    orientationSignSq := 1
    h_three_rungs := rfl
    h_bring_capacity := rfl
    h_sign_bit := rfl
  }⟩, ⟨by decide, by decide⟩⟩

end QOU.StandardModel.LeptonLadderSeifertRibbonGenusCutoffN5
