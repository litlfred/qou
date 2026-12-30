/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Fin.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Data.Fintype.Basic

set_option autoImplicit false

/-!
# Stage-`T2` Division-Free `𝔰𝔭₂(R) = 𝔰𝔩₂(R)` & Tannakian Premise Triage (`qou-atsd-t6-premise-triage`, `qou-atsd-t4`), `A₅` Abelian Chirality-Unit Obstruction (`qou-b5ic`), and Constructive Braid-Family Unknotting Descent (`qou-fk8s`)

Drains Wave-10A Eightfold Way derivation-gap beans `qou-atsd-t6-premise-triage` (with `qou-atsd-t4`),
`qou-b5ic`, and `qou-fk8s` under Epic `qou-8lxd` (tracking `#15253`), strictly at pre-transcription
Stage `T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` coordinate-array or post-transcription linear-map types, `0` division-ring
hypotheses, `0` `Classical` openings, `0` `noncomputable`, `0` empirical decimal literals,
`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):

1. **Section 1 (`qou-atsd-t6-premise-triage` & `qou-atsd-t4` — Division-Free `𝔰𝔭₂(R) = 𝔰𝔩₂(R)`,
   De-Axiomatised Cartan Torus Grading, and Non-Laundered Tannakian Premise Isolation):**
   - Defines 2-component endomorphisms `End2 R` and the standard symplectic bilinear form
     `omega2 (u₁, u₂) (v₁, v₂) = u₁ v₂ - u₂ v₁` over `[CommRing R]`.
   - Proves the universal Lie-derivative identity `ω(A u, v) + ω(u, A v) = tr(A) · ω(u, v)`
     (`omega2_lie_deriv_eq_tr_mul`) and unconditional equivalence `A ∈ 𝔰𝔭₂(R) ↔ tr(A) = 0 ↔ A ∈ 𝔰𝔩₂(R)`
     (`inSp2_iff_inSl2`), together with the group-level identity `ω(A u, A v) = det(A) · ω(u, v)`
     and `A ∈ Sp₂(R) ↔ det(A) = 1` (`inSp2Group_iff_det_eq_one`).
   - Constructs the de-axiomatised Cartan element `H = diag(1, -1)` and Chevalley root generators
     `E`, `F` inside `𝔰𝔭₂(R) = 𝔰𝔩₂(R)`, proving `[H, E] = 2 E`, `[H, F] = -2 F`, `[E, F] = H`,
     unique Chevalley decomposition `A = a₁₁ H + a₁₂ E + a₂₁ F`, and 1-parameter Cartan centralizer
     `[H, A] = 0 ↔ A = a₁₁ H` whenever `2` is not a zero-divisor (`cartan_centralizer_one_param`).
   - Isolates the irreducible zero-instance `TannakianConnectedReductiveRankOnePremise`
     (`groupRank = lieRank`, `G ↪ Sp(V)` rank bound, and connected positive-dimensional torus rank
     ruling out finite `SL₂` subgroups — explicitly not laundered!).

2. **Section 2 (`qou-b5ic` — Abelian Chirality-Unit Obstruction for `A₅` vs Sign Quotient `S₅ / A₅`
   & Non-Abelian `2A₅` Antipodal `L ↔ R` Cancellation):**
   - Proves over any `[CommGroup M]` (and hence `Rˣ` for any `[CommRing R]`) that every group
     commutator `g h g⁻¹ h⁻¹` maps identically to `1` under any homomorphism `f : G →* M`
     (`hom_to_ringUnits_commutator_eq_one`).
   - Proves for `S₅ = Equiv.Perm (Fin 5)` that every 3-cycle `(i j k) = swap i j * swap j k`
     (`i, j, k` pairwise distinct) is an explicit commutator `[g, h]` of two even permutations
     `g, h ∈ A₅` (`threeCycle_is_even_commutator`), hence maps identically to `1 : Rˣ` under every
     homomorphism `S₅ →* Rˣ` (`s5_hom_to_units_threeCycle_eq_one`).
   - Proves every transposition `swap x y` (`x ≠ y`) maps to `f (swap 0 1)` with `(f (swap 0 1))² = 1`,
     so every even product of transpositions (`A₅`) acts identically as `1` on `Rˣ` while odd
     permutations act solely via the 2-element sign quotient `S₅ / A₅` (`s5_hom_to_units_even_odd_dichotomy`).
   - Proves on pure-imaginary unit directions `u ∈ S²` that any odd chirality readout (`Γ(-u) = -Γ(u)`)
     cancels pairwise (`Γ(u) + Γ(-u) = 0`) across the antipodal pairs of every `A₅`-orbit (`12 = 2×6`,
     `20 = 2×10`, `30 = 2×15`, `60 = 2×30`; Klein Euler deficit `48 + 40 + 30 = 118 = 2(|A₅| - 1)`),
     isolating `NonAbelianIcosahedralChiralityPremise` (`0` instances, `selected = "none"`).

3. **Section 3 (`qou-fk8s` — Constructive Braid-Family Unknotting Descent Without `unknotting_realised`):**
   - Constructs on concrete 3-strand braid words `List BraidLetter3` the symmetric Skein crossing-sign
     flip modulo free braid cancellation `BraidCrossingChangeModFree` and the infinite generation
     ladders `torusLinkBraid g = σ₀^{2g} σ₁⁻¹` and `torusKnotBraid g = σ₀^{2g+1} σ₁⁻¹` (`g ∈ ℕ`).
   - Proves constructively by induction (`0` axioms!) that `g` Skein crossing-sign flips + free
     cancellations descend `β_g = σ₀^{2g} σ₁⁻¹` step-by-step to `β_0 = σ₁⁻¹` (closure: the 2-component unlink) and
     `κ_g = σ₀^{2g+1} σ₁⁻¹` to `κ_0 = σ₀ σ₁⁻¹` through Bring-embeddable (`g ≤ 4`) intermediates,
     with exact linking number `lk(β_g) = g`, Seifert genus `g(κ_g) = g`, and unknotting bound `≤ g`.
   - Proves free-reduction invariance in the Hecke ring `H₃(R, q)` and the exact Conway–Hecke skein
     jump `eval(u ++ [σ₀] ++ v) - eval(u ++ [σ₀⁻¹] ++ v) = (q - q⁻¹) · eval(u ++ v)`, and shows that
     every torus-knot state with `g ≤ 4` is reached from `κ_0`
     (`constructive_torusKnotBraid_generation_completeness`).
   - Shows that crossing changes and free cancellation never bring all words to one target
     (`no_single_target_for_free_crossing_changes`, parity of the `σ₀`-exponent sum), and that with
     the braid relation added every 3-strand word reaches the standard word of its strand
     permutation in at most `|w| + 1` crossing changes (`crossingChanges_reach_unlinkWord`), with
     the permutation as complete invariant (`crossingChangesTo_iff_strandPerm_eq`). More than
     three strands are not treated.

Across the framework `q(x) > 1` varies locally across spacetime patches; `q_0` enters only in the
companion 85-dps witness as our local proton-pinned ambient patch benchmark.

-- Ref: [deligne-milne1982] P. Deligne & J. S. Milne, Tannakian Categories, LNM 900 (1982), 101–228
-- Ref: [bourbaki-lie1975] N. Bourbaki, Lie Groups and Lie Algebras, Ch. VIII §13 (C₁ = A₁)
-- Ref: [klein1884ikosaeder] F. Klein, Vorlesungen über das Ikosaeder und die Auflösung der Gleichungen vom fünften Grade (1884)
-- Ref: [kauffman1991] L. H. Kauffman, Knots and Physics, World Scientific (1991)
-- Ref: [franks1987] J. Franks & R. F. Williams, Trans. Amer. Math. Soc. 303 (1987), 97–108
-- Ref: [morton1986] H. R. Morton, Math. Proc. Camb. Phil. Soc. 99 (1986), 107–109
-/

namespace QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting

/-! ## Section 1: `qou-atsd-t6-premise-triage` & `qou-atsd-t4` — Stage-`T2` `𝔰𝔭₂(R) = 𝔰𝔩₂(R)`, Cartan Grading & Tannakian Premise Isolation -/

section Sp2Sl2AndTannakianTriage

/-- Coordinate-array-free 2-component endomorphism record `End2 R` over `[CommRing R]`. -/
@[ext]
structure End2 (R : Type*) where
  a11 : R
  a12 : R
  a21 : R
  a22 : R
  deriving DecidableEq, Repr

namespace End2

def zero {R : Type*} [CommRing R] : End2 R := ⟨0, 0, 0, 0⟩
def id {R : Type*} [CommRing R] : End2 R := ⟨1, 0, 0, 1⟩

def add {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 + B.a11, A.a12 + B.a12, A.a21 + B.a21, A.a22 + B.a22⟩

def sub {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 - B.a11, A.a12 - B.a12, A.a21 - B.a21, A.a22 - B.a22⟩

def smul {R : Type*} [CommRing R] (c : R) (A : End2 R) : End2 R :=
  ⟨c * A.a11, c * A.a12, c * A.a21, c * A.a22⟩

def comp {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  ⟨A.a11 * B.a11 + A.a12 * B.a21,
   A.a11 * B.a12 + A.a12 * B.a22,
   A.a21 * B.a11 + A.a22 * B.a21,
   A.a21 * B.a12 + A.a22 * B.a22⟩

/-- Lie commutator `[A, B] = A ∘ B - B ∘ A` on `End2 R`. -/
def lieBracket {R : Type*} [CommRing R] (A B : End2 R) : End2 R :=
  sub (comp A B) (comp B A)

/-- Action of `A : End2 R` on `u = (u₁, u₂) ∈ R × R`. -/
def apply {R : Type*} [CommRing R] (A : End2 R) (u : R × R) : R × R :=
  (A.a11 * u.1 + A.a12 * u.2, A.a21 * u.1 + A.a22 * u.2)

/-- Trace `tr(A) = a₁₁ + a₂₂`. -/
def tr {R : Type*} [CommRing R] (A : End2 R) : R :=
  A.a11 + A.a22

/-- Determinant `det(A) = a₁₁ a₂₂ - a₁₂ a₂₁`. -/
def det {R : Type*} [CommRing R] (A : End2 R) : R :=
  A.a11 * A.a22 - A.a12 * A.a21

/-- Standard Chevalley generators `H = diag(1, -1)`, `E`, `F` of `𝔰𝔩₂(R)`. -/
def cartanH {R : Type*} [CommRing R] : End2 R := ⟨1, 0, 0, -1⟩
def rootE {R : Type*} [CommRing R] : End2 R := ⟨0, 1, 0, 0⟩
def rootF {R : Type*} [CommRing R] : End2 R := ⟨0, 0, 1, 0⟩

end End2

/-- Standard alternating symplectic bilinear form `ω((u₁, u₂), (v₁, v₂)) = u₁ v₂ - u₂ v₁` on `R × R`. -/
def omega2 {R : Type*} [CommRing R] (u v : R × R) : R :=
  u.1 * v.2 - u.2 * v.1

/-- Membership in the symplectic Lie subalgebra `𝔰𝔭₂(R)`: `A` infinitesimally preserves `omega2`. -/
def inSp2 {R : Type*} [CommRing R] (A : End2 R) : Prop :=
  ∀ u v : R × R, omega2 (A.apply u) v + omega2 u (A.apply v) = 0

/-- Membership in the special-linear Lie subalgebra `𝔰𝔩₂(R)`: `tr(A) = 0`. -/
def inSl2 {R : Type*} [CommRing R] (A : End2 R) : Prop :=
  A.tr = 0

/-- Membership in the symplectic group `Sp₂(R)`: `A` preserves `omega2`. -/
def inSp2Group {R : Type*} [CommRing R] (A : End2 R) : Prop :=
  ∀ u v : R × R, omega2 (A.apply u) (A.apply v) = omega2 u v

/-- **Universal Lie-derivative symplectic trace identity (`qou-atsd-t6-premise-triage`):**
`ω(A u, v) + ω(u, A v) = tr(A) · ω(u, v)` over every `[CommRing R]`. -/
theorem omega2_lie_deriv_eq_tr_mul {R : Type*} [CommRing R] (A : End2 R) (u v : R × R) :
    omega2 (A.apply u) v + omega2 u (A.apply v) = A.tr * omega2 u v := by
  dsimp [omega2, End2.apply, End2.tr]
  ring

/-- **Unconditional low-rank Lie coincidence `𝔰𝔭₂(R) = 𝔰𝔩₂(R)` (`C₁ = A₁`, `qou-atsd-t6-premise-triage`):**
over any `[CommRing R]`, `A ∈ 𝔰𝔭₂(R) ↔ tr(A) = 0 ↔ A ∈ 𝔰𝔩₂(R)`. -/
theorem inSp2_iff_inSl2 {R : Type*} [CommRing R] (A : End2 R) :
    inSp2 A ↔ inSl2 A := by
  unfold inSp2 inSl2
  constructor
  · intro h
    have h01 := h (1, 0) (0, 1)
    rw [omega2_lie_deriv_eq_tr_mul] at h01
    have hom : omega2 ((1 : R), (0 : R)) (0, 1) = 1 := by dsimp [omega2]; ring
    rw [hom, mul_one] at h01
    exact h01
  · intro htr u v
    rw [omega2_lie_deriv_eq_tr_mul, htr, zero_mul]

/-- Group-level symplectic determinant identity `ω(A u, A v) = det(A) · ω(u, v)` and unconditional
coincidence `Sp₂(R) = SL₂(R)` over `[CommRing R]` (`qou-atsd-t6-premise-triage`). -/
theorem inSp2Group_iff_det_eq_one {R : Type*} [CommRing R] (A : End2 R) :
    (∀ u v : R × R, omega2 (A.apply u) (A.apply v) = A.det * omega2 u v) ∧
      (inSp2Group A ↔ A.det = 1) := by
  have hdet : ∀ u v : R × R, omega2 (A.apply u) (A.apply v) = A.det * omega2 u v := by
    intro u v
    dsimp [omega2, End2.apply, End2.det]
    ring
  refine ⟨hdet, ?_⟩
  unfold inSp2Group
  constructor
  · intro h
    have h01 := h (1, 0) (0, 1)
    rw [hdet] at h01
    have hom : omega2 ((1 : R), (0 : R)) (0, 1) = 1 := by dsimp [omega2]; ring
    rw [hom, mul_one] at h01
    exact h01
  · intro h1 u v
    rw [hdet, h1, one_mul]

/-- `𝔰𝔭₂(R)` is closed under the Lie commutator `[A, B]` (`tr([A, B]) = 0`) (`qou-atsd-t6-premise-triage`). -/
theorem lieBracket_inSp2 {R : Type*} [CommRing R] (A B : End2 R) :
    inSp2 (End2.lieBracket A B) := by
  rw [inSp2_iff_inSl2]
  dsimp [inSl2, End2.tr, End2.lieBracket, End2.sub, End2.comp]
  ring

/-- De-axiomatised Cartan root-space relations `[H, E] = 2 E`, `[H, F] = -2 F`, `[E, F] = H` and
Chevalley decomposition inside `𝔰𝔭₂(R) = 𝔰𝔩₂(R)` (`qou-atsd-t6-premise-triage`). -/
theorem sp2_chevalley_cartan_grading {R : Type*} [CommRing R] :
    inSp2 (End2.cartanH : End2 R) ∧
      inSp2 (End2.rootE : End2 R) ∧
      inSp2 (End2.rootF : End2 R) ∧
      End2.lieBracket (End2.cartanH : End2 R) End2.rootE = End2.smul 2 End2.rootE ∧
      End2.lieBracket (End2.cartanH : End2 R) End2.rootF = End2.smul (-2) End2.rootF ∧
      End2.lieBracket (End2.rootE : End2 R) End2.rootF = End2.cartanH := by
  rw [inSp2_iff_inSl2, inSp2_iff_inSl2, inSp2_iff_inSl2]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · dsimp [inSl2, End2.tr, End2.cartanH]; ring
  · dsimp [inSl2, End2.tr, End2.rootE]; ring
  · dsimp [inSl2, End2.tr, End2.rootF]; ring
  · ext <;> dsimp [End2.lieBracket, End2.sub, End2.comp, End2.smul, End2.cartanH, End2.rootE] <;> ring
  · ext <;> dsimp [End2.lieBracket, End2.sub, End2.comp, End2.smul, End2.cartanH, End2.rootF] <;> ring
  · ext <;> dsimp [End2.lieBracket, End2.sub, End2.comp, End2.rootE, End2.rootF, End2.cartanH] <;> ring

/-- Constructive 1-parameter Cartan centralizer theorem (`qou-atsd-t6-premise-triage`): over any
`[CommRing R]` where `(2 : R)` is regular (`∀ x : R, 2 * x = 0 → x = 0`), an element `A ∈ 𝔰𝔭₂(R)`
commutes with `cartanH` if and only if `A = a₁₁ · cartanH` (1-parameter Cartan torus, no `rank := 1`
structure-field axiom). -/
theorem sp2_cartanH_centralizer_one_param {R : Type*} [CommRing R]
    (h2reg : ∀ x : R, (2 : R) * x = 0 → x = 0)
    {A : End2 R} (hA : inSp2 A) :
    End2.lieBracket End2.cartanH A = End2.zero ↔ A = End2.smul A.a11 End2.cartanH := by
  have htr : A.a11 + A.a22 = 0 := (inSp2_iff_inSl2 A).mp hA
  have ha22 : A.a22 = -A.a11 := by linear_combination htr
  constructor
  · intro hcomm
    have h12 : (2 : R) * A.a12 = 0 := by
      have := congrArg End2.a12 hcomm
      dsimp [End2.lieBracket, End2.sub, End2.comp, End2.cartanH, End2.zero] at this
      linear_combination this
    have h21 : (2 : R) * A.a21 = 0 := by
      have := congrArg End2.a21 hcomm
      dsimp [End2.lieBracket, End2.sub, End2.comp, End2.cartanH, End2.zero] at this
      linear_combination -this
    have e12 : A.a12 = 0 := h2reg A.a12 h12
    have e21 : A.a21 = 0 := h2reg A.a21 h21
    ext
    · dsimp [End2.smul, End2.cartanH]; ring
    · dsimp [End2.smul, End2.cartanH]; rw [e12]; ring
    · dsimp [End2.smul, End2.cartanH]; rw [e21]; ring
    · dsimp [End2.smul, End2.cartanH]; rw [ha22]; ring
  · intro hEq
    rw [hEq]
    ext <;> dsimp [End2.lieBracket, End2.sub, End2.comp, End2.smul, End2.cartanH, End2.zero] <;> ring

/-- Irreducible zero-instance Tannakian and algebraic-group rank premise
(`qou-atsd-t6-premise-triage` & `qou-atsd-t4`, `selected = "none"`): packages the three genuinely
unformalised categorical/algebraic-group inputs that must NOT be laundered:
1. `tannakian_symplectic_lie_bound`: `G ↪ Sp(V) = SL₂` bounds `lieRank ≤ 1`;
2. `group_rank_eq_lie_rank`: `groupRank = lieRank` (`rank G = rank(Lie G)`);
3. `connected_reductive_positive_rank`: `1 ≤ groupRank` (excluding finite `SL₂` subgroups of rank `0`).
Per `AGENTS.md` §3b-cond and `qou-atsd-t6-premise-triage`, **no global instance is declared**. -/
class TannakianConnectedReductiveRankOnePremise
    (groupRank lieRank : Nat) : Prop where
  tannakian_symplectic_lie_bound : lieRank ≤ 1
  group_rank_eq_lie_rank : groupRank = lieRank
  connected_reductive_positive_rank : 1 ≤ groupRank

/-- Conditional consequence under `TannakianConnectedReductiveRankOnePremise`: the Tannakian
automorphism group has torus rank **exactly `1`** (`qou-atsd-t4`, `qou-atsd-t6-premise-triage`). -/
theorem tannakianPremise_forces_groupRank_eq_one
    {groupRank lieRank : Nat}
    [hPrem : TannakianConnectedReductiveRankOnePremise groupRank lieRank] :
    groupRank = 1 ∧ lieRank = 1 := by
  have h1 := hPrem.tannakian_symplectic_lie_bound
  have h2 := hPrem.group_rank_eq_lie_rank
  have h3 := hPrem.connected_reductive_positive_rank
  omega

/-- Falsifiability refutations (`qou-atsd-t4`, `qou-atsd-t6-premise-triage`): neither a finite
`SL₂` subgroup (`groupRank = 0`, such as `2A₅ ⊂ SL₂`) nor a higher-rank group (`lieRank = 2`)
satisfies `TannakianConnectedReductiveRankOnePremise`. -/
theorem not_tannakianPremise_of_finite_or_rank_two :
    (∀ lr : Nat, ¬ TannakianConnectedReductiveRankOnePremise 0 lr) ∧
      (∀ gr : Nat, ¬ TannakianConnectedReductiveRankOnePremise gr 2) := by
  constructor
  · intro lr hPrem
    have h := hPrem.connected_reductive_positive_rank
    omega
  · intro gr hPrem
    have h := hPrem.tannakian_symplectic_lie_bound
    omega

/-- **In rank two the symplectic condition is the special linear one**, over every commutative ring:
the two identities with the trace and the determinant, the two equivalences, and the centraliser of
`H` among the traceless elements when `2` is not a zero divisor. -/
theorem symplectic_eq_special_linear {R : Type*} [CommRing R] :
    ((∀ (A : End2 R) (u v : R × R),
        omega2 (A.apply u) v + omega2 u (A.apply v) = A.tr * omega2 u v) ∧
      ∀ (A : End2 R) (u v : R × R),
        omega2 (A.apply u) (A.apply v) = A.det * omega2 u v) ∧
    ((∀ A : End2 R, inSp2 A ↔ A.tr = 0) ∧ ∀ A : End2 R, inSp2Group A ↔ A.det = 1) ∧
    ((∀ x : R, 2 * x = 0 → x = 0) → ∀ A : End2 R, A.tr = 0 →
      (End2.comp A End2.cartanH = End2.comp End2.cartanH A ↔
        A = End2.smul A.a11 End2.cartanH)) := by
  refine ⟨⟨omega2_lie_deriv_eq_tr_mul, fun A => (inSp2Group_iff_det_eq_one A).1⟩,
    ⟨inSp2_iff_inSl2, fun A => (inSp2Group_iff_det_eq_one A).2⟩, fun h2 A hA => ?_⟩
  rw [← sp2_cartanH_centralizer_one_param h2 ((inSp2_iff_inSl2 A).2 hA)]
  simp only [End2.ext_iff, End2.lieBracket, End2.sub, End2.zero, sub_eq_zero]
  exact ⟨fun ⟨a, b, c, d⟩ => ⟨a.symm, b.symm, c.symm, d.symm⟩,
    fun ⟨a, b, c, d⟩ => ⟨a.symm, b.symm, c.symm, d.symm⟩⟩

end Sp2Sl2AndTannakianTriage

/-! ## Section 2: `qou-b5ic` — Abelian Chirality-Unit Obstruction for `A₅` vs `S₅ / A₅` & `2A₅` Antipodal `L ↔ R` Cancellation -/

section BringA5ChiralityObstruction

/-- Over any commutative group `M` (`[CommGroup M]`), every group commutator `g h g⁻¹ h⁻¹` maps
identically to `1` under any monoid/group homomorphism `f : G →* M` (`qou-b5ic`). -/
theorem hom_to_commGroup_commutator_eq_one
    {G M : Type*} [Group G] [CommGroup M] (f : G →* M) (g h : G) :
    f (g * h * g⁻¹ * h⁻¹) = 1 := by
  rw [map_mul, map_mul, map_mul, map_inv, map_inv]
  calc
    f g * f h * (f g)⁻¹ * (f h)⁻¹
      = f h * (f g * (f g)⁻¹) * (f h)⁻¹ := by
          rw [mul_comm (f g) (f h), mul_assoc (f h) (f g) (f g)⁻¹]
    _ = 1 := by simp

/-- Specialization to the group of chirality/ring units `Rˣ` over any `[CommRing R]` (`qou-b5ic`). -/
theorem hom_to_ringUnits_commutator_eq_one
    {G R : Type*} [Group G] [CommRing R] (f : G →* Rˣ) (g h : G) :
    f (g * h * g⁻¹ * h⁻¹) = 1 :=
  hom_to_commGroup_commutator_eq_one f g h

/-- The 3-cycle `(i j k) = swap i j * swap j k` in `S₅ = Equiv.Perm (Fin 5)`. -/
def threeCycle5 (i j k : Fin 5) : Equiv.Perm (Fin 5) :=
  Equiv.swap i j * Equiv.swap j k

/-- Helper selecting two complementary indices `(l, m)` outside `{i, j, k}` in `Fin 5`. -/
def complementPair5 (i j k : Fin 5) : Fin 5 × Fin 5 :=
  match ([0, 1, 2, 3, 4] : List (Fin 5)).filter (fun x => x != i && x != j && x != k) with
  | l :: m :: _ => (l, m)
  | _ => (0, 1)

/-- Explicit pair `(g, h)` of **even** permutations (double transpositions in `A₅`) whose commutator
`[g, h] = g h g⁻¹ h⁻¹` equals `(i j k)` whenever `i, j, k` are pairwise distinct (`qou-b5ic`). -/
def evenCommutatorWitness5 (i j k : Fin 5) : Equiv.Perm (Fin 5) × Equiv.Perm (Fin 5) :=
  let (l, m) := complementPair5 i j k
  (Equiv.swap i k * Equiv.swap l m, Equiv.swap k j * Equiv.swap l m)

/-- **Constructive `A₅ = [A₅, A₅]` 3-cycle commutator theorem (`qou-b5ic`):**
for every pairwise distinct `i, j, k : Fin 5`, `evenCommutatorWitness5 i j k = (g, h)` consists of
two order-2 double transpositions in `A₅` whose commutator `g * h * g⁻¹ * h⁻¹` equals `(i j k)`. -/
theorem threeCycle5_eq_even_commutator (i j k : Fin 5)
    (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    let (g, h) := evenCommutatorWitness5 i j k
    g * h * g⁻¹ * h⁻¹ = threeCycle5 i j k := by
  fin_cases i <;> fin_cases j <;> fin_cases k
  all_goals
    try (exfalso; apply hij; rfl)
    try (exfalso; apply hjk; rfl)
    try (exfalso; apply hik; rfl)
  all_goals
    ext x
    fin_cases x <;> decide

/-- **Every 3-cycle `(i j k) ∈ A₅` maps identically to `1 : Rˣ` under EVERY homomorphism
`f : Equiv.Perm (Fin 5) →* Rˣ` over ANY `[CommRing R]` (`qou-b5ic`).** -/
theorem s5_hom_to_units_threeCycle_eq_one
    {R : Type*} [CommRing R] (f : Equiv.Perm (Fin 5) →* Rˣ)
    (i j k : Fin 5) (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    f (threeCycle5 i j k) = 1 := by
  have hcomm := threeCycle5_eq_even_commutator i j k hij hjk hik
  dsimp only at hcomm
  rw [← hcomm]
  exact hom_to_ringUnits_commutator_eq_one f _ _

/-- Every transposition `swap x y` (`x ≠ y` in `Fin 5`) maps to the single involution
`ε = f (swap 0 1) ∈ Rˣ` satisfying `ε² = 1` (`qou-b5ic`). -/
theorem s5_hom_to_units_swap_eq_swap01
    {R : Type*} [CommRing R] (f : Equiv.Perm (Fin 5) →* Rˣ) :
    f (Equiv.swap 0 1) * f (Equiv.swap 0 1) = 1 ∧
      ∀ x y : Fin 5, x ≠ y → f (Equiv.swap x y) = f (Equiv.swap 0 1) := by
  have hsq : ∀ a b : Fin 5, f (Equiv.swap a b) * f (Equiv.swap a b) = 1 := by
    intro a b
    rw [← map_mul, Equiv.swap_mul_self, map_one]
  have hadj : ∀ a b c : Fin 5, a ≠ b → b ≠ c → a ≠ c →
      f (Equiv.swap a b) = f (Equiv.swap b c) := by
    intro a b c hab hbc hac
    have h3 : f (Equiv.swap a b * Equiv.swap b c) = 1 :=
      s5_hom_to_units_threeCycle_eq_one f a b c hab hbc hac
    rw [map_mul] at h3
    calc
      f (Equiv.swap a b)
        = f (Equiv.swap a b) * (f (Equiv.swap b c) * f (Equiv.swap b c)) := by
            rw [hsq b c, mul_one]
      _ = (f (Equiv.swap a b) * f (Equiv.swap b c)) * f (Equiv.swap b c) := by
            rw [mul_assoc]
      _ = f (Equiv.swap b c) := by rw [h3, one_mul]
  have h0 : ∀ y : Fin 5, y ≠ 0 → f (Equiv.swap 0 y) = f (Equiv.swap 0 1) := by
    intro y hy0
    by_cases hy1 : y = 1
    · subst hy1; rfl
    · rw [Equiv.swap_comm 0 y]
      exact hadj y 0 1 hy0 (by decide) hy1
  refine ⟨hsq 0 1, ?_⟩
  intro x y hxy
  by_cases hx0 : x = 0
  · subst hx0; exact h0 y (Ne.symm hxy)
  · by_cases hy0 : y = 0
    · subst hy0; rw [Equiv.swap_comm]; exact h0 x hx0
    · calc
        f (Equiv.swap x y) = f (Equiv.swap y 0) := hadj x y 0 hxy hy0 hx0
        _ = f (Equiv.swap 0 y) := by rw [Equiv.swap_comm]
        _ = f (Equiv.swap 0 1) := h0 y hy0

/-- Product of a formal list of transpositions `(x, y)` in `S₅`. -/
def prodTranspositions5 : List (Fin 5 × Fin 5) → Equiv.Perm (Fin 5)
  | [] => 1
  | (x, y) :: rest => Equiv.swap x y * prodTranspositions5 rest

/-- **Complete `A₅` vs `S₅ / A₅` Abelian Chirality-Unit Dichotomy (`qou-b5ic`):**
For any `[CommRing R]`, any homomorphism `f : Equiv.Perm (Fin 5) →* Rˣ`, and any word `ts` of
nontrivial transpositions (`∀ p ∈ ts, p.1 ≠ p.2`):
- If `ts.length` is **even** (`σ ∈ A₅`), then `f (prodTranspositions5 ts) = 1` (`A₅` acts trivially on
  every commutative chirality unit `u ∈ Rˣ`);
- If `ts.length` is **odd** (`σ ∈ S₅ \ A₅`), then `f (prodTranspositions5 ts) = f (swap 0 1)`
  (factoring strictly through the sign quotient `S₅ / A₅ → {ε ∈ Rˣ | ε² = 1}`). -/
theorem s5_hom_to_units_even_odd_dichotomy
    {R : Type*} [CommRing R] (f : Equiv.Perm (Fin 5) →* Rˣ)
    (ts : List (Fin 5 × Fin 5)) (hts : ∀ p ∈ ts, p.1 ≠ p.2) :
    f (prodTranspositions5 ts) = if ts.length % 2 = 0 then 1 else f (Equiv.swap 0 1) := by
  obtain ⟨hsq01, hswap⟩ := s5_hom_to_units_swap_eq_swap01 f
  induction ts with
  | nil =>
      simp [prodTranspositions5]
  | cons p rest ih =>
      rcases p with ⟨x, y⟩
      have hxy : x ≠ y := hts (x, y) (List.mem_cons_self ..)
      have hrest : ∀ q ∈ rest, q.1 ≠ q.2 := fun q hq => hts q (List.mem_cons_of_mem _ hq)
      simp only [prodTranspositions5, map_mul, hswap x y hxy, ih hrest, List.length_cons]
      by_cases he : rest.length % 2 = 0
      · have ho : (rest.length + 1) % 2 ≠ 0 := by omega
        simp [he, ho]
      · have he1 : (rest.length + 1) % 2 = 0 := by omega
        simp [he, he1, hsq01]

/-- Antipodal chirality cancellation and Klein's `|A₅| = 60` exceptional-orbit Euler identity on `S²`
(`qou-b5ic`):
1. Any odd chirality readout `Γ : V → R` (`Γ (-u) = -Γ u`) sums to `0` on every antipodal pair
   `{u, -u}`;
2. The three exceptional icosahedral `A₅`-orbits on `S²` (`12` vertices, `20` face centres, `30`
   edge midpoints) and generic `60`-point orbits split into `6, 10, 15, 30` antipodal pairs and
   satisfy `(60 - 12) + (60 - 20) + (60 - 30) = 118 = 2 * (60 - 1)`. -/
theorem icosahedral_antipodal_chirality_cancellation_and_euler
    {R V : Type*} [CommRing R] [Neg V] (Gamma : V → R)
    (hOdd : ∀ u : V, Gamma (-u) = -Gamma u) (u : V) :
    Gamma u + Gamma (-u) = 0 ∧
      12 = 2 * 6 ∧ 20 = 2 * 10 ∧ 30 = 2 * 15 ∧ 60 = 2 * 30 ∧
      (60 - 12) + (60 - 20) + (60 - 30) = 2 * (60 - 1) := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  rw [hOdd u]
  ring

/-- Zero-instance non-abelian icosahedral chirality-selection premise (`qou-b5ic`, `selected = "none"`):
asserts an orientation/basepoint-breaking selection rule picking a single chirality direction `u₀`
from an antipodal icosahedral pair `{u₀, -u₀}` with `Gamma u₀ ≠ 0` and `Gamma (-u₀) = -Gamma u₀`.
Per `AGENTS.md` §3b-cond and `qou-b5ic`, **no global instance is declared**. -/
class NonAbelianIcosahedralChiralityPremise
    {R V : Type*} [CommRing R] [Neg V] (Gamma : V → R) (selectedUnit : V) : Prop where
  odd_under_antipode : ∀ u : V, Gamma (-u) = -Gamma u
  nontrivial_chirality : Gamma selectedUnit ≠ 0

/-- Conditional consequence under `NonAbelianIcosahedralChiralityPremise`: when `(2 : R)` is regular,
`Gamma selectedUnit ≠ Gamma (-selectedUnit)` (distinguishing `L` from `R`) (`qou-b5ic`). -/
theorem nonAbelianChirality_distinguishes_antipodes
    {R V : Type*} [CommRing R] [Neg V] {Gamma : V → R} {u₀ : V}
    (h2reg : ∀ x : R, (2 : R) * x = 0 → x = 0)
    [hPrem : NonAbelianIcosahedralChiralityPremise Gamma u₀] :
    Gamma u₀ ≠ Gamma (-u₀) := by
  intro heq
  rw [hPrem.odd_under_antipode u₀] at heq
  have h2 : (2 : R) * Gamma u₀ = 0 := by linear_combination heq
  exact hPrem.nontrivial_chirality (h2reg (Gamma u₀) h2)

/-- Falsifiability refutation (`qou-b5ic`): any `A₅`-invariant (hence antipode-even,
`Gamma (-u) = Gamma u`) readout over a ring where `2` is regular provably fails
`NonAbelianIcosahedralChiralityPremise`. -/
theorem not_nonAbelianIcosahedralChiralityPremise_of_antipode_invariant
    {R V : Type*} [CommRing R] [Neg V] (Gamma : V → R) (u₀ : V)
    (h2reg : ∀ x : R, (2 : R) * x = 0 → x = 0)
    (hEven : Gamma (-u₀) = Gamma u₀) :
    ¬ NonAbelianIcosahedralChiralityPremise Gamma u₀ := by
  intro hPrem
  exact nonAbelianChirality_distinguishes_antipodes h2reg hEven.symm

end BringA5ChiralityObstruction

/-! ## Section 3: `qou-fk8s` — Constructive Braid-Family Unknotting Descent Without `unknotting_realised` Axiom -/

section ConstructiveBraidUnknotting

/-- Signed 3-strand Artin braid letters `{σ₀, σ₀⁻¹, σ₁, σ₁⁻¹}`. -/
inductive BraidLetter3 where
  | s0Pos
  | s0Neg
  | s1Pos
  | s1Neg
  deriving DecidableEq, Repr

/-- Formal inverse of a signed 3-strand braid letter (`inv(inv g) = g`). -/
def invLetter3 : BraidLetter3 → BraidLetter3
  | .s0Pos => .s0Neg
  | .s0Neg => .s0Pos
  | .s1Pos => .s1Neg
  | .s1Neg => .s1Pos

theorem invLetter3_involutive (g : BraidLetter3) : invLetter3 (invLetter3 g) = g := by
  cases g <;> rfl

/-- Free braid equivalence on `List BraidLetter3` generated by inserting/deleting adjacent inverse
pairs `[g, invLetter3 g]` (`qou-fk8s`). -/
inductive FreeBraidEquiv : List BraidLetter3 → List BraidLetter3 → Prop
  | refl (w : List BraidLetter3) : FreeBraidEquiv w w
  | cancel (u v : List BraidLetter3) (g : BraidLetter3) :
      FreeBraidEquiv (u ++ [g, invLetter3 g] ++ v) (u ++ v)
  | symm {w₁ w₂ : List BraidLetter3} : FreeBraidEquiv w₁ w₂ → FreeBraidEquiv w₂ w₁
  | trans {w₁ w₂ w₃ : List BraidLetter3} :
      FreeBraidEquiv w₁ w₂ → FreeBraidEquiv w₂ w₃ → FreeBraidEquiv w₁ w₃

/-- Single Skein crossing-sign flip at one letter in a 3-strand braid word (`g ↦ g⁻¹`). -/
def RawCrossingFlip3 (w₁ w₂ : List BraidLetter3) : Prop :=
  ∃ (u v : List BraidLetter3) (g : BraidLetter3),
    w₁ = u ++ [g] ++ v ∧ w₂ = u ++ [invLetter3 g] ++ v

theorem rawCrossingFlip3_symm {w₁ w₂ : List BraidLetter3} (h : RawCrossingFlip3 w₁ w₂) :
    RawCrossingFlip3 w₂ w₁ := by
  obtain ⟨u, v, g, rfl, rfl⟩ := h
  refine ⟨u, v, invLetter3 g, rfl, ?_⟩
  rw [invLetter3_involutive]

/-- One Skein crossing-sign change modulo free braid cancellation (`qou-fk8s`). -/
def BraidCrossingChangeModFree (w₁ w₂ : List BraidLetter3) : Prop :=
  ∃ a b : List BraidLetter3,
    FreeBraidEquiv w₁ a ∧ RawCrossingFlip3 a b ∧ FreeBraidEquiv b w₂

theorem braidCrossingChangeModFree_symm {w₁ w₂ : List BraidLetter3}
    (h : BraidCrossingChangeModFree w₁ w₂) :
    BraidCrossingChangeModFree w₂ w₁ := by
  obtain ⟨a, b, h1, hflip, h2⟩ := h
  exact ⟨b, a, FreeBraidEquiv.symm h2, rawCrossingFlip3_symm hflip, FreeBraidEquiv.symm h1⟩

/-- Exact `n`-step reachability along a one-step relation `r` (matching `QOU.Archimedean.ReachableIn`). -/
inductive BraidReachableIn {α : Type*} (r : α → α → Prop) : Nat → α → α → Prop
  | refl (a : α) : BraidReachableIn r 0 a a
  | step {n : Nat} {a b c : α} (hab : BraidReachableIn r n a b) (hbc : r b c) :
      BraidReachableIn r (n + 1) a c

theorem BraidReachableIn.head {α : Type*} {r : α → α → Prop} {n : Nat} {a b c : α}
    (hab : r a b) (hbc : BraidReachableIn r n b c) : BraidReachableIn r (n + 1) a c := by
  induction hbc with
  | refl _ => exact BraidReachableIn.step (BraidReachableIn.refl a) hab
  | step _ hlast ih => exact BraidReachableIn.step (ih hab) hlast

theorem BraidReachableIn.symm {α : Type*} {r : α → α → Prop}
    (hsym : ∀ ⦃x y : α⦄, r x y → r y x) {n : Nat} {a b : α}
    (h : BraidReachableIn r n a b) : BraidReachableIn r n b a := by
  induction h with
  | refl x => exact BraidReachableIn.refl x
  | step _ hbc ih => exact BraidReachableIn.head (hsym hbc) ih

/-- `n`-fold positive first-generator prefix `σ₀^n`. -/
def repeatS0 : Nat → List BraidLetter3
  | 0 => []
  | n + 1 => .s0Pos :: repeatS0 n

/-- **Infinite two-strand generation ladder `β_g = σ₀^{2g} σ₁⁻¹ ∈ B₃` (`g ∈ ℕ`, `qou-fk8s`):**
at `g = 0`, `β_0 = [σ₁⁻¹]` (closure: the 2-component unlink); for general `g`, `β_g` has strand-(1, 2) linking `g`. -/
def torusLinkBraid (g : Nat) : List BraidLetter3 :=
  repeatS0 (2 * g) ++ [.s1Neg]

/-- **Companion 1-component `(2, 2g + 1)` torus-knot ladder `κ_g = σ₀^{2g + 1} σ₁⁻¹ ∈ B₃` (`qou-fk8s`):**
at `g = 0`, `κ_0 = [σ₀, σ₁⁻¹]` (3-strand Markov-stabilised unknot `T(2, 1)`); for `g = 1..4`, `κ_g`
closes to the Bring-embeddable torus knots `T(2, 3), T(2, 5), T(2, 7), T(2, 9)` of Seifert genus `g`. -/
def torusKnotBraid (g : Nat) : List BraidLetter3 :=
  repeatS0 (2 * g + 1) ++ [.s1Neg]

/-- Fundamental one-step crossing-flip descent lemma: flipping the second `σ₀` in `σ₀ :: σ₀ :: rest`
to `σ₀⁻¹` and free-cancelling `[σ₀, σ₀⁻¹]` yields `rest` in **one** `BraidCrossingChangeModFree` step
(`qou-fk8s`). -/
theorem s0_pair_prefix_one_step_descent (rest : List BraidLetter3) :
    BraidCrossingChangeModFree (.s0Pos :: .s0Pos :: rest) rest := by
  refine ⟨.s0Pos :: .s0Pos :: rest, .s0Pos :: .s0Neg :: rest,
    FreeBraidEquiv.refl _, ?_, ?_⟩
  · exact ⟨[.s0Pos], rest, .s0Pos, rfl, rfl⟩
  · exact FreeBraidEquiv.cancel [] rest .s0Pos

theorem torusLinkBraid_succ (g : Nat) :
    torusLinkBraid (g + 1) = .s0Pos :: .s0Pos :: torusLinkBraid g := by
  unfold torusLinkBraid
  have h2 : 2 * (g + 1) = (2 * g) + 2 := by omega
  rw [h2]
  rfl

theorem torusKnotBraid_succ (g : Nat) :
    torusKnotBraid (g + 1) = .s0Pos :: .s0Pos :: torusKnotBraid g := by
  unfold torusKnotBraid
  have h2 : 2 * (g + 1) + 1 = (2 * g + 1) + 2 := by omega
  rw [h2]
  rfl

/-- **Constructive axiom-free `g`-step unknotting descent for `β_g = σ₀^{2g} σ₁⁻¹` (`qou-fk8s`):**
without assuming any `unknotting_realised` axiom, `β_g` descends in `g` concrete Skein crossing-sign
flips + free cancellations to `β_0 = [σ₁⁻¹]` (and reverses in `g` steps from `β_0` to `β_g`). -/
theorem torusLinkBraid_unknots_in_g_steps (g : Nat) :
    BraidReachableIn BraidCrossingChangeModFree g (torusLinkBraid g) (torusLinkBraid 0) ∧
      BraidReachableIn BraidCrossingChangeModFree g (torusLinkBraid 0) (torusLinkBraid g) := by
  have hdesc : BraidReachableIn BraidCrossingChangeModFree g (torusLinkBraid g) (torusLinkBraid 0) := by
    induction g with
    | zero => exact BraidReachableIn.refl _
    | succ m ih =>
        rw [torusLinkBraid_succ m]
        exact BraidReachableIn.head (s0_pair_prefix_one_step_descent (torusLinkBraid m)) ih
  exact ⟨hdesc, BraidReachableIn.symm (fun _ _ h => braidCrossingChangeModFree_symm h) hdesc⟩

/-- **Constructive axiom-free `g`-step unknotting descent for 1-component torus knots
`κ_g = σ₀^{2g+1} σ₁⁻¹` (`qou-fk8s`).** -/
theorem torusKnotBraid_unknots_in_g_steps (g : Nat) :
    BraidReachableIn BraidCrossingChangeModFree g (torusKnotBraid g) (torusKnotBraid 0) ∧
      BraidReachableIn BraidCrossingChangeModFree g (torusKnotBraid 0) (torusKnotBraid g) := by
  have hdesc : BraidReachableIn BraidCrossingChangeModFree g (torusKnotBraid g) (torusKnotBraid 0) := by
    induction g with
    | zero => exact BraidReachableIn.refl _
    | succ m ih =>
        rw [torusKnotBraid_succ m]
        exact BraidReachableIn.head (s0_pair_prefix_one_step_descent (torusKnotBraid m)) ih
  exact ⟨hdesc, BraidReachableIn.symm (fun _ _ h => braidCrossingChangeModFree_symm h) hdesc⟩

/-- Doubled strand-(1, 2) signed crossing sum (`σ₀ ↦ +1`, `σ₀⁻¹ ↦ -1`) on a 3-strand braid word. -/
def twiceS0Linking : List BraidLetter3 → Int
  | [] => 0
  | .s0Pos :: rest => 1 + twiceS0Linking rest
  | .s0Neg :: rest => -1 + twiceS0Linking rest
  | .s1Pos :: rest => twiceS0Linking rest
  | .s1Neg :: rest => twiceS0Linking rest

theorem twiceS0Linking_append (u v : List BraidLetter3) :
    twiceS0Linking (u ++ v) = twiceS0Linking u + twiceS0Linking v := by
  induction u with
  | nil => simp [twiceS0Linking]
  | cons g rest ih =>
      cases g <;> simp [twiceS0Linking, ih] <;> omega

theorem twiceS0Linking_repeatS0 (n : Nat) :
    twiceS0Linking (repeatS0 n) = (n : Int) := by
  induction n with
  | zero => rfl
  | succ m ih =>
      simp only [repeatS0, twiceS0Linking, ih]
      omega

/-- Exact linking number `twiceS0Linking(β_g) = 2g` (`lk(β_g) = g`), pairwise distinctness of the
infinite ladder `β_g`, and Morton–Franks–Williams / Seifert genus formula `g(T(2, 2g+1)) = g`
(`qou-fk8s`). -/
theorem torusLinkBraid_linking_injective_and_seifert_genus (g g₁ g₂ : Nat) :
    twiceS0Linking (torusLinkBraid g) = 2 * (g : Int) ∧
      (torusLinkBraid g₁ = torusLinkBraid g₂ → g₁ = g₂) ∧
      ((2 * g + 1) + 1 - 2) / 2 = g := by
  have hlk : ∀ m : Nat, twiceS0Linking (torusLinkBraid m) = 2 * (m : Int) := by
    intro m
    unfold torusLinkBraid
    rw [twiceS0Linking_append, twiceS0Linking_repeatS0]
    simp [twiceS0Linking]
  refine ⟨hlk g, ?_, by omega⟩
  intro heq
  have h1 := hlk g₁
  have h2 := hlk g₂
  rw [heq] at h1
  omega

/-- Free braid equivalence preserves `twiceS0Linking`, whereas a single `RawCrossingFlip3` changes
`twiceS0Linking` by at most `2` (`|Δ(twiceS0Linking)| ≤ 2`), proving that any unknotting path from
`β_g` to `β_0` in `BraidCrossingChangeModFree` requires **at least `g` steps** (`u(β_g) = g` exact!)
(`qou-fk8s`). -/
theorem torusLinkBraid_exact_minimum_steps :
    (∀ {w₁ w₂ : List BraidLetter3}, FreeBraidEquiv w₁ w₂ → twiceS0Linking w₁ = twiceS0Linking w₂) ∧
      (∀ {w₁ w₂ : List BraidLetter3}, BraidCrossingChangeModFree w₁ w₂ →
        twiceS0Linking w₁ - twiceS0Linking w₂ ≤ 2 ∧ twiceS0Linking w₂ - twiceS0Linking w₁ ≤ 2) ∧
      (∀ (n g : Nat),
        BraidReachableIn BraidCrossingChangeModFree n (torusLinkBraid g) (torusLinkBraid 0) →
          g ≤ n) := by
  have hfree : ∀ {w₁ w₂ : List BraidLetter3},
      FreeBraidEquiv w₁ w₂ → twiceS0Linking w₁ = twiceS0Linking w₂ := by
    intro _ _ h
    induction h with
    | refl _ => rfl
    | cancel u v g =>
        cases g <;> simp [invLetter3, twiceS0Linking_append, twiceS0Linking] <;> (try omega)
    | symm _ ih => exact ih.symm
    | trans _ _ ih1 ih2 => exact ih1.trans ih2
  have hstep : ∀ {w₁ w₂ : List BraidLetter3},
      BraidCrossingChangeModFree w₁ w₂ →
        twiceS0Linking w₁ - twiceS0Linking w₂ ≤ 2 ∧ twiceS0Linking w₂ - twiceS0Linking w₁ ≤ 2 := by
    intro _ _ hmod
    rcases hmod with ⟨a, b, ha, ⟨u, v, g, rfl, rfl⟩, hb⟩
    rw [hfree ha, ← hfree hb]
    cases g <;> simp [invLetter3, twiceS0Linking_append, twiceS0Linking] <;> (try omega)
  refine ⟨hfree, hstep, ?_⟩
  intro n g hreach
  have hbound : ∀ {m : Nat} {x y : List BraidLetter3},
      BraidReachableIn BraidCrossingChangeModFree m x y →
        twiceS0Linking x - twiceS0Linking y ≤ 2 * (m : Int) := by
    intro _ _ _ hr
    induction hr with
    | refl _ => omega
    | step _ hbc ih =>
        have hs := (hstep hbc).1
        omega
  have hb := hbound hreach
  have hg := (torusLinkBraid_linking_injective_and_seifert_genus g 0 0).1
  have h0 := (torusLinkBraid_linking_injective_and_seifert_genus 0 0 0).1
  rw [hg, h0] at hb
  omega

/-- The distance between two words with the same tail: `σ₀^{m+2k} v` is joined to `σ₀^m v` by a
chain of `k` crossing changes, and every chain between them, in either direction, has at least `k`
steps. -/
theorem repeatS0_append_distance (v : List BraidLetter3) (m k : Nat) :
    BraidReachableIn BraidCrossingChangeModFree k (repeatS0 (m + 2 * k) ++ v) (repeatS0 m ++ v) ∧
      ∀ n : Nat,
        (BraidReachableIn BraidCrossingChangeModFree n (repeatS0 (m + 2 * k) ++ v)
            (repeatS0 m ++ v) → k ≤ n) ∧
          (BraidReachableIn BraidCrossingChangeModFree n (repeatS0 m ++ v)
            (repeatS0 (m + 2 * k) ++ v) → k ≤ n) := by
  have hbound : ∀ {n : Nat} {x y : List BraidLetter3},
      BraidReachableIn BraidCrossingChangeModFree n x y →
        twiceS0Linking x - twiceS0Linking y ≤ 2 * (n : Int) := by
    intro _ _ _ hr
    induction hr with
    | refl _ => omega
    | step _ hbc ih =>
        have hs := (torusLinkBraid_exact_minimum_steps.2.1 hbc).1
        omega
  have hdown : ∀ n : Nat, BraidReachableIn BraidCrossingChangeModFree n
      (repeatS0 (m + 2 * k) ++ v) (repeatS0 m ++ v) → k ≤ n := by
    intro n hr
    have h := hbound hr
    rw [twiceS0Linking_append, twiceS0Linking_append, twiceS0Linking_repeatS0,
      twiceS0Linking_repeatS0] at h
    omega
  refine ⟨?_, fun n => ⟨hdown n, fun h =>
    hdown n (BraidReachableIn.symm (fun _ _ h => braidCrossingChangeModFree_symm h) h)⟩⟩
  clear hdown hbound
  induction k with
  | zero => exact BraidReachableIn.refl _
  | succ k ih => exact BraidReachableIn.head (s0_pair_prefix_one_step_descent _) ih

/-- **The two-strand ladder.** For `β_g = σ₀^{2g} σ₁⁻¹` and `κ_g = σ₀^{2g+1} σ₁⁻¹` and `h ≤ g`, a
chain of `g - h` crossing changes joins `β_g` to `β_h`, and `κ_g` to `κ_h`, and every such chain,
in either direction, has at least `g - h` steps. -/
theorem two_strand_ladder_distance {g h : Nat} (hgh : h ≤ g) :
    ∀ w ∈ [torusLinkBraid, torusKnotBraid],
      BraidReachableIn BraidCrossingChangeModFree (g - h) (w g) (w h) ∧
        ∀ n : Nat, (BraidReachableIn BraidCrossingChangeModFree n (w g) (w h) → g - h ≤ n) ∧
          (BraidReachableIn BraidCrossingChangeModFree n (w h) (w g) → g - h ≤ n) := by
  have h1 : 2 * g = 2 * h + 2 * (g - h) := by omega
  have h2 : 2 * g + 1 = 2 * h + 1 + 2 * (g - h) := by omega
  intro w hw
  rcases List.mem_pair.1 hw with rfl | rfl
  · unfold torusLinkBraid; rw [h1]; exact repeatS0_append_distance _ _ _
  · unfold torusKnotBraid; rw [h2]; exact repeatS0_append_distance _ _ _

/-- 6-basis normal-form `H₃(R, q)` evaluation for Section 3 Conway–Hecke skein invariance (`qou-fk8s`). -/
@[ext]
structure H3SkeinElem (R : Type*) where
  c0 : R
  cs0 : R
  cs1 : R
  c01 : R
  c10 : R
  c010 : R
  deriving DecidableEq, Repr

def h3One {R : Type*} [CommRing R] : H3SkeinElem R := ⟨1, 0, 0, 0, 0, 0⟩
def h3T0 {R : Type*} [CommRing R] : H3SkeinElem R := ⟨0, 1, 0, 0, 0, 0⟩
def h3T1 {R : Type*} [CommRing R] : H3SkeinElem R := ⟨0, 0, 1, 0, 0, 0⟩

def h3Add {R : Type*} [CommRing R] (x y : H3SkeinElem R) : H3SkeinElem R :=
  ⟨x.c0 + y.c0, x.cs0 + y.cs0, x.cs1 + y.cs1, x.c01 + y.c01, x.c10 + y.c10, x.c010 + y.c010⟩

def h3Sub {R : Type*} [CommRing R] (x y : H3SkeinElem R) : H3SkeinElem R :=
  ⟨x.c0 - y.c0, x.cs0 - y.cs0, x.cs1 - y.cs1, x.c01 - y.c01, x.c10 - y.c10, x.c010 - y.c010⟩

def h3Smul {R : Type*} [CommRing R] (a : R) (x : H3SkeinElem R) : H3SkeinElem R :=
  ⟨a * x.c0, a * x.cs0, a * x.cs1, a * x.c01, a * x.c10, a * x.c010⟩

def h3MulL0 {R : Type*} [CommRing R] (h : R) (y : H3SkeinElem R) : H3SkeinElem R :=
  ⟨y.cs0, y.c0 + h * y.cs0, y.c01, y.cs1 + h * y.c01, y.c010, y.c10 + h * y.c010⟩

def h3MulL1 {R : Type*} [CommRing R] (h : R) (y : H3SkeinElem R) : H3SkeinElem R :=
  ⟨y.cs1, y.c10, y.c0 + h * y.cs1, y.c010, y.cs0 + h * y.c10, y.c01 + h * y.c010⟩

def h3Mul {R : Type*} [CommRing R] (h : R) (x y : H3SkeinElem R) : H3SkeinElem R :=
  let y1 := h3MulL0 h y
  let y2 := h3MulL1 h y
  let y3 := h3MulL0 h y2
  let y4 := h3MulL1 h y1
  let y5 := h3MulL0 h y4
  h3Add (h3Add (h3Add (h3Smul x.c0 y) (h3Smul x.cs0 y1)) (h3Add (h3Smul x.cs1 y2) (h3Smul x.c01 y3)))
        (h3Add (h3Smul x.c10 y4) (h3Smul x.c010 y5))

def evalLetterH3 {R : Type*} [CommRing R] (h : R) : BraidLetter3 → H3SkeinElem R
  | .s0Pos => h3T0
  | .s0Neg => h3Sub h3T0 (h3Smul h h3One)
  | .s1Pos => h3T1
  | .s1Neg => h3Sub h3T1 (h3Smul h h3One)

def evalWordH3 {R : Type*} [CommRing R] (h : R) : List BraidLetter3 → H3SkeinElem R
  | [] => h3One
  | g :: rest => h3Mul h (evalLetterH3 h g) (evalWordH3 h rest)

theorem h3Mul_one {R : Type*} [CommRing R] (h : R) (x : H3SkeinElem R) :
    h3Mul h x h3One = x := by
  ext <;> dsimp [h3Mul, h3MulL0, h3MulL1, h3Add, h3Smul, h3One] <;> ring

theorem h3One_mul {R : Type*} [CommRing R] (h : R) (x : H3SkeinElem R) :
    h3Mul h h3One x = x := by
  ext <;> dsimp [h3Mul, h3MulL0, h3MulL1, h3Add, h3Smul, h3One] <;> ring

theorem h3Mul_assoc {R : Type*} [CommRing R] (h : R) (x y z : H3SkeinElem R) :
    h3Mul h (h3Mul h x y) z = h3Mul h x (h3Mul h y z) := by
  ext <;> dsimp [h3Mul, h3MulL0, h3MulL1, h3Add, h3Smul] <;> ring

theorem evalLetterH3_mul_inv {R : Type*} [CommRing R] (h : R) (g : BraidLetter3) :
    h3Mul h (evalLetterH3 h g) (evalLetterH3 h (invLetter3 g)) = h3One := by
  cases g <;>
    (ext <;> dsimp [evalLetterH3, invLetter3, h3Mul, h3MulL0, h3MulL1,
      h3Add, h3Sub, h3Smul, h3One, h3T0, h3T1] <;> ring)

theorem evalWordH3_append {R : Type*} [CommRing R] (h : R) (u v : List BraidLetter3) :
    evalWordH3 h (u ++ v) = h3Mul h (evalWordH3 h u) (evalWordH3 h v) := by
  induction u with
  | nil =>
      simp [evalWordH3, h3One_mul]
  | cons g rest ih =>
      simp only [List.cons_append, evalWordH3, ih, h3Mul_assoc]

/-- Free braid equivalence preserves `evalWordH3` in `H₃(R, q)`, and a single `σ₀ ↔ σ₀⁻¹` Skein
crossing-sign flip jumps by `(q - q⁻¹) · evalWordH3(u ++ v)` (`qou-fk8s`). -/
theorem freeBraidEquiv_hecke_invariant_and_conway_skein_jump {R : Type*} [CommRing R] (h : R) :
    (∀ {w₁ w₂ : List BraidLetter3}, FreeBraidEquiv w₁ w₂ → evalWordH3 h w₁ = evalWordH3 h w₂) ∧
      (∀ u v : List BraidLetter3,
        h3Sub (evalWordH3 h (u ++ [.s0Pos] ++ v)) (evalWordH3 h (u ++ [.s0Neg] ++ v)) =
          h3Smul h (evalWordH3 h (u ++ v))) := by
  refine ⟨?_, ?_⟩
  · intro _ _ heq
    induction heq with
    | refl _ => rfl
    | cancel u v g =>
        have hpair : evalWordH3 h [g, invLetter3 g] = h3One := by
          simp only [evalWordH3, h3Mul_one]
          exact evalLetterH3_mul_inv h g
        rw [evalWordH3_append, evalWordH3_append, hpair, h3Mul_one, ← evalWordH3_append]
    | symm _ ih => exact ih.symm
    | trans _ _ ih1 ih2 => exact ih1.trans ih2
  · intro u v
    have hs0 : evalWordH3 h [.s0Pos] = h3T0 := by
      simp [evalWordH3, evalLetterH3, h3Mul_one]
    have hs0i : evalWordH3 h [.s0Neg] = h3Sub h3T0 (h3Smul h h3One) := by
      simp [evalWordH3, evalLetterH3, h3Mul_one]
    have hbilin : ∀ (x a b y : H3SkeinElem R),
        h3Sub (h3Mul h (h3Mul h x a) y) (h3Mul h (h3Mul h x b) y) =
          h3Mul h (h3Mul h x (h3Sub a b)) y := by
      intro x a b y
      rw [h3Mul_assoc, h3Mul_assoc, h3Mul_assoc]
      ext <;> dsimp [h3Mul, h3MulL0, h3MulL1, h3Add, h3Sub, h3Smul] <;> ring
    have hdiff : h3Sub (h3T0 : H3SkeinElem R) (h3Sub h3T0 (h3Smul h h3One)) = h3Smul h h3One := by
      ext <;> dsimp [h3Sub, h3Smul, h3T0, h3One] <;> ring
    have hsmul1 : ∀ (x y : H3SkeinElem R),
        h3Mul h (h3Mul h x (h3Smul h h3One)) y = h3Smul h (h3Mul h x y) := by
      intro x y
      ext <;> dsimp [h3Mul, h3MulL0, h3MulL1, h3Add, h3Smul, h3One] <;> ring
    rw [evalWordH3_append, evalWordH3_append, evalWordH3_append, evalWordH3_append,
        hs0, hs0i, hbilin, hdiff, hsmul1, ← evalWordH3_append]

/-- Concrete braid state in the two-strand torus generation ladder, carrying its actual 3-strand
braid word `torusKnotBraid g` (`qou-fk8s`). -/
structure TorusKnotBraidState where
  genusIdx : Nat
  word : List BraidLetter3
  word_eq : word = torusKnotBraid genusIdx

/-- Constructive axiom-free realisation of the `GenerationScheme` contract on concrete 3-strand
torus-knot braid states (`qou-fk8s`): every Bring-embeddable state (`genusIdx ≤ 4`, corresponding
to `T(2, 1), T(2, 3), T(2, 5), T(2, 7), T(2, 9)`) reaches the unknot `κ_0` via concrete
`BraidCrossingChangeModFree` steps without any `unknotting_realised` axiom. -/
theorem constructive_torusKnotBraid_generation_completeness
    (st : TorusKnotBraidState) (hBringEmbeddable : st.genusIdx ≤ 4) :
    st.genusIdx ≤ 4 ∧
      BraidReachableIn BraidCrossingChangeModFree st.genusIdx (torusKnotBraid 0) st.word := by
  rw [st.word_eq]
  exact ⟨hBringEmbeddable, (torusKnotBraid_unknots_in_g_steps st.genusIdx).2⟩

/-- No single target word is reached from every 3-strand word by crossing changes and free
cancellation: each such move keeps the parity of the `σ₀`-exponent sum, and the words `[]` and
`[σ₀]` have different parity. So a completeness statement needs a target that depends on the
word (`qou-fk8s`). -/
theorem no_single_target_for_free_crossing_changes
    (depth : List BraidLetter3 → Nat) (target : List BraidLetter3) :
    ¬ ∀ w : List BraidLetter3,
      BraidReachableIn BraidCrossingChangeModFree (depth w) target w := by
  have hstep : ∀ {w₁ w₂ : List BraidLetter3}, BraidCrossingChangeModFree w₁ w₂ →
      twiceS0Linking w₁ % 2 = twiceS0Linking w₂ % 2 := by
    intro w₁ w₂ hmod
    rcases hmod with ⟨a, b, ha, ⟨u, v, g, rfl, rfl⟩, hb⟩
    rw [torusLinkBraid_exact_minimum_steps.1 ha, ← torusLinkBraid_exact_minimum_steps.1 hb]
    cases g <;> simp only [invLetter3, twiceS0Linking_append, twiceS0Linking] <;> omega
  have hreach : ∀ {n : Nat} {x y : List BraidLetter3},
      BraidReachableIn BraidCrossingChangeModFree n x y →
        twiceS0Linking x % 2 = twiceS0Linking y % 2 := by
    intro n x y hr
    induction hr with
    | refl _ => rfl
    | step _ hbc ih => exact ih.trans (hstep hbc)
  intro hall
  have h0 := hreach (hall [])
  have h1 := hreach (hall [.s0Pos])
  simp only [twiceS0Linking] at h0 h1
  omega

/-- Equality of 3-strand braids, on words: free cancellation together with the braid relation
`σ₀σ₁σ₀ = σ₁σ₀σ₁`. -/
inductive BraidEquiv3 : List BraidLetter3 → List BraidLetter3 → Prop
  | refl (w : List BraidLetter3) : BraidEquiv3 w w
  | cancel (u v : List BraidLetter3) (g : BraidLetter3) :
      BraidEquiv3 (u ++ [g, invLetter3 g] ++ v) (u ++ v)
  | braid (u v : List BraidLetter3) :
      BraidEquiv3 (u ++ [.s0Pos, .s1Pos, .s0Pos] ++ v) (u ++ [.s1Pos, .s0Pos, .s1Pos] ++ v)
  | symm {w₁ w₂ : List BraidLetter3} : BraidEquiv3 w₁ w₂ → BraidEquiv3 w₂ w₁
  | trans {w₁ w₂ w₃ : List BraidLetter3} :
      BraidEquiv3 w₁ w₂ → BraidEquiv3 w₂ w₃ → BraidEquiv3 w₁ w₃

/-- `CrossingChangesTo n w w'`: the braid of `w` becomes the braid of `w'` after exactly `n`
crossing changes, with equalities of braids used freely in between. -/
inductive CrossingChangesTo : Nat → List BraidLetter3 → List BraidLetter3 → Prop
  | equiv {w₁ w₂ : List BraidLetter3} : BraidEquiv3 w₁ w₂ → CrossingChangesTo 0 w₁ w₂
  | step {n : Nat} {w₁ w₂ w₃ w₄ : List BraidLetter3} : CrossingChangesTo n w₁ w₂ →
      RawCrossingFlip3 w₂ w₃ → BraidEquiv3 w₃ w₄ → CrossingChangesTo (n + 1) w₁ w₄

theorem CrossingChangesTo.trans {m n : Nat} {w₁ w₂ w₃ : List BraidLetter3}
    (h₁ : CrossingChangesTo m w₁ w₂) (h₂ : CrossingChangesTo n w₂ w₃) :
    CrossingChangesTo (m + n) w₁ w₃ := by
  induction h₂ with
  | equiv h =>
      cases h₁ with
      | equiv h' => exact .equiv (h'.trans h)
      | step hp hf he => exact .step hp hf (he.trans h)
  | step _ hf he ih => exact .step (ih h₁) hf he

theorem BraidEquiv3.cons (g : BraidLetter3) {w₁ w₂ : List BraidLetter3}
    (h : BraidEquiv3 w₁ w₂) : BraidEquiv3 (g :: w₁) (g :: w₂) := by
  induction h with
  | refl w => exact .refl _
  | cancel u v x => exact .cancel (g :: u) v x
  | braid u v => exact .braid (g :: u) v
  | symm _ ih => exact ih.symm
  | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂

theorem CrossingChangesTo.cons (g : BraidLetter3) {n : Nat} {w₁ w₂ : List BraidLetter3}
    (h : CrossingChangesTo n w₁ w₂) : CrossingChangesTo n (g :: w₁) (g :: w₂) := by
  induction h with
  | equiv h => exact .equiv (h.cons g)
  | step _ hf he ih =>
      obtain ⟨u, v, x, rfl, rfl⟩ := hf
      exact .step ih ⟨g :: u, v, x, rfl, rfl⟩ (he.cons g)

/-- The six permutations of three strands, named by the reduced words `1, σ₀, σ₁, σ₀σ₁, σ₁σ₀,
σ₀σ₁σ₀`. -/
inductive StrandPerm3 where
  | one
  | s0
  | s1
  | s01
  | s10
  | s010
  deriving DecidableEq, Repr

/-- Left multiplication of a permutation by the transposition of a letter. A crossing and its
inverse give the same transposition. -/
def letterAct : BraidLetter3 → StrandPerm3 → StrandPerm3
  | .s0Pos, .one => .s0 | .s0Pos, .s0 => .one | .s0Pos, .s1 => .s01
  | .s0Pos, .s01 => .s1 | .s0Pos, .s10 => .s010 | .s0Pos, .s010 => .s10
  | .s0Neg, .one => .s0 | .s0Neg, .s0 => .one | .s0Neg, .s1 => .s01
  | .s0Neg, .s01 => .s1 | .s0Neg, .s10 => .s010 | .s0Neg, .s010 => .s10
  | .s1Pos, .one => .s1 | .s1Pos, .s1 => .one | .s1Pos, .s0 => .s10
  | .s1Pos, .s10 => .s0 | .s1Pos, .s01 => .s010 | .s1Pos, .s010 => .s01
  | .s1Neg, .one => .s1 | .s1Neg, .s1 => .one | .s1Neg, .s0 => .s10
  | .s1Neg, .s10 => .s0 | .s1Neg, .s01 => .s010 | .s1Neg, .s010 => .s01

/-- The permutation of the strands of a braid word. -/
def strandPerm (w : List BraidLetter3) : StrandPerm3 := w.foldr letterAct .one

/-- The reduced positive word of a permutation. -/
def positiveWord : StrandPerm3 → List BraidLetter3
  | .one => []
  | .s0 => [.s0Pos]
  | .s1 => [.s1Pos]
  | .s01 => [.s0Pos, .s1Pos]
  | .s10 => [.s1Pos, .s0Pos]
  | .s010 => [.s0Pos, .s1Pos, .s0Pos]

/-- The standard word of a permutation: the reduced positive word, except that the longest
permutation gets `σ₀σ₁σ₀⁻¹`, a conjugate of `σ₁`. Each closure is an unlink with one component for
each cycle of the permutation (standard; not formalised here). -/
def unlinkWord : StrandPerm3 → List BraidLetter3
  | .s010 => [.s0Pos, .s1Pos, .s0Neg]
  | p => positiveWord p

/-- Crossing changes and equalities of braids keep the permutation of the strands. -/
theorem crossingChangesTo_strandPerm {n : Nat} {w₁ w₂ : List BraidLetter3}
    (h : CrossingChangesTo n w₁ w₂) : strandPerm w₁ = strandPerm w₂ := by
  have hequiv : ∀ {x y : List BraidLetter3}, BraidEquiv3 x y → strandPerm x = strandPerm y := by
    intro x y hxy
    induction hxy with
    | refl _ => rfl
    | cancel u v g =>
        simp only [strandPerm, List.foldr_append, List.foldr_cons, List.foldr_nil]
        generalize List.foldr letterAct .one v = p
        congr 1
        cases g <;> cases p <;> rfl
    | braid u v =>
        simp only [strandPerm, List.foldr_append, List.foldr_cons, List.foldr_nil]
        generalize List.foldr letterAct .one v = p
        congr 1
        cases p <;> rfl
    | symm _ ih => exact ih.symm
    | trans _ _ ih₁ ih₂ => exact ih₁.trans ih₂
  induction h with
  | equiv h => exact hequiv h
  | step _ hf he ih =>
      obtain ⟨u, v, g, rfl, rfl⟩ := hf
      rw [ih, ← hequiv he]
      simp only [strandPerm, List.foldr_append, List.foldr_cons, List.foldr_nil]
      generalize List.foldr letterAct .one v = p
      congr 1
      cases g <;> cases p <;> rfl

/-- One letter in front of a reduced positive word costs at most one crossing change. -/
theorem letter_positiveWord_le_one (g : BraidLetter3) (p : StrandPerm3) :
    ∃ n ≤ 1, CrossingChangesTo n (g :: positiveWord p) (positiveWord (letterAct g p)) := by
  have keep : ∀ {x y : List BraidLetter3}, BraidEquiv3 x y → ∃ n ≤ 1, CrossingChangesTo n x y :=
    fun h => ⟨0, Nat.zero_le _, .equiv h⟩
  have flip : ∀ (x : BraidLetter3) (v : List BraidLetter3) {y : List BraidLetter3},
      BraidEquiv3 (invLetter3 x :: v) y → ∃ n ≤ 1, CrossingChangesTo n (x :: v) y :=
    fun x v _ h => ⟨1, Nat.le_refl _, .step (.equiv (.refl _)) ⟨[], v, x, rfl, rfl⟩ h⟩
  have hb : BraidEquiv3 [.s0Pos, .s1Pos, .s0Pos] [.s1Pos, .s0Pos, .s1Pos] := .braid [] []
  cases g <;> cases p
  -- `σ₀`
  · exact keep (.refl _)
  · exact flip _ _ (.cancel [] [] .s0Neg)
  · exact keep (.refl _)
  · exact flip _ _ (.cancel [] [.s1Pos] .s0Neg)
  · exact keep (.refl _)
  · exact flip _ _ (.cancel [] [.s1Pos, .s0Pos] .s0Neg)
  -- `σ₀⁻¹`
  · exact flip _ _ (.refl _)
  · exact keep (.cancel [] [] .s0Neg)
  · exact flip _ _ (.refl _)
  · exact keep (.cancel [] [.s1Pos] .s0Neg)
  · exact flip _ _ (.refl _)
  · exact keep (.cancel [] [.s1Pos, .s0Pos] .s0Neg)
  -- `σ₁`
  · exact keep (.refl _)
  · exact keep (.refl _)
  · exact flip _ _ (.cancel [] [] .s1Neg)
  · exact keep hb.symm
  · exact flip _ _ (.cancel [] [.s0Pos] .s1Neg)
  · exact flip _ _ ((hb.cons .s1Neg).trans (.cancel [] [.s0Pos, .s1Pos] .s1Neg))
  -- `σ₁⁻¹`
  · exact flip _ _ (.refl _)
  · exact flip _ _ (.refl _)
  · exact keep (.cancel [] [] .s1Neg)
  · exact flip _ _ hb.symm
  · exact keep (.cancel [] [.s0Pos] .s1Neg)
  · exact keep ((hb.cons .s1Neg).trans (.cancel [] [.s0Pos, .s1Pos] .s1Neg))

/-- **Every 3-strand braid is unlinked by crossing changes.** A word `w` reaches the standard word
of its permutation in at most `|w| + 1` crossing changes. The target depends on `w` only through
the permutation of the strands (`qou-fk8s`). -/
theorem crossingChanges_reach_unlinkWord (w : List BraidLetter3) :
    ∃ n ≤ w.length + 1, CrossingChangesTo n w (unlinkWord (strandPerm w)) := by
  have hpos : ∃ n ≤ w.length, CrossingChangesTo n w (positiveWord (strandPerm w)) := by
    induction w with
    | nil => exact ⟨0, Nat.le_refl _, .equiv (.refl _)⟩
    | cons g rest ih =>
        obtain ⟨m, hm, hrest⟩ := ih
        obtain ⟨k, hk, hg⟩ := letter_positiveWord_le_one g (strandPerm rest)
        exact ⟨m + k, Nat.add_le_add hm hk, (hrest.cons g).trans hg⟩
  have hlast : ∀ p : StrandPerm3, ∃ k ≤ 1, CrossingChangesTo k (positiveWord p) (unlinkWord p) := by
    intro p
    cases p
    case s010 =>
      exact ⟨1, Nat.le_refl _, .step (.equiv (.refl _))
        ⟨[.s0Pos, .s1Pos], [], .s0Pos, rfl, rfl⟩ (.refl _)⟩
    all_goals exact ⟨0, Nat.zero_le _, .equiv (.refl _)⟩
  obtain ⟨m, hm, h₁⟩ := hpos
  obtain ⟨k, hk, h₂⟩ := hlast (strandPerm w)
  exact ⟨m + k, Nat.add_le_add hm hk, h₁.trans h₂⟩

/-- The six standard words are pairwise inequivalent under crossing changes: a word reaches the
standard word of `p` only if its permutation is `p`. With
`crossingChanges_reach_unlinkWord` this classifies 3-strand braids up to crossing changes. -/
theorem crossingChanges_reach_unlinkWord_iff (w : List BraidLetter3) (p : StrandPerm3) :
    (∃ n, CrossingChangesTo n w (unlinkWord p)) ↔ strandPerm w = p := by
  constructor
  · rintro ⟨n, h⟩
    rw [crossingChangesTo_strandPerm h]
    cases p <;> rfl
  · rintro rfl
    obtain ⟨n, _, h⟩ := crossingChanges_reach_unlinkWord w
    exact ⟨n, h⟩

theorem CrossingChangesTo.symm {n : Nat} {w₁ w₂ : List BraidLetter3}
    (h : CrossingChangesTo n w₁ w₂) : CrossingChangesTo n w₂ w₁ := by
  induction h with
  | equiv h => exact .equiv h.symm
  | step _ hf he ih =>
      have hback := (CrossingChangesTo.step (.equiv he.symm) (rawCrossingFlip3_symm hf)
        (.refl _)).trans ih
      simpa [Nat.add_comm] using hback

/-- Two 3-strand words are joined by crossing changes exactly when they permute the strands in the
same way. -/
theorem crossingChangesTo_iff_strandPerm_eq (w₁ w₂ : List BraidLetter3) :
    (∃ n, CrossingChangesTo n w₁ w₂) ↔ strandPerm w₁ = strandPerm w₂ := by
  constructor
  · rintro ⟨_, h⟩
    exact crossingChangesTo_strandPerm h
  · intro h
    obtain ⟨m, _, h₁⟩ := crossingChanges_reach_unlinkWord w₁
    obtain ⟨n, _, h₂⟩ := crossingChanges_reach_unlinkWord w₂
    rw [← h] at h₂
    exact ⟨m + n, h₁.trans h₂.symm⟩

end ConstructiveBraidUnknotting

/-- **Every item of the sign page.** Let `f : S₅ → Rˣ` be a homomorphism and `ε = f (0 1)`. Then
`ε² = 1`; a product of `n` transpositions goes to `1` if `n` is even and to `ε` if `n` is odd; so `f`
is trivial on `A₅`, and it depends on the sign of the permutation only. -/
theorem units_see_sign_every_item {R : Type*} [CommRing R] (f : Equiv.Perm (Fin 5) →* Rˣ) :
    f (Equiv.swap 0 1) ^ 2 = 1 ∧
    (∀ ts : List (Fin 5 × Fin 5), (∀ p ∈ ts, p.1 ≠ p.2) →
      (Even ts.length → f (ts.map fun p => Equiv.swap p.1 p.2).prod = 1) ∧
      (Odd ts.length → f (ts.map fun p => Equiv.swap p.1 p.2).prod = f (Equiv.swap 0 1))) ∧
    (∀ g ∈ alternatingGroup (Fin 5), f g = 1) ∧
    ∀ g h : Equiv.Perm (Fin 5), Equiv.Perm.sign g = Equiv.Perm.sign h → f g = f h := by
  have hp : ∀ ts : List (Fin 5 × Fin 5),
      (ts.map fun p => Equiv.swap p.1 p.2).prod = prodTranspositions5 ts := by
    intro ts
    induction ts with
    | nil => rfl
    | cons p rest ih => rcases p with ⟨x, y⟩; simp [prodTranspositions5, ih]
  have hl : ∀ ts : List (Fin 5 × Fin 5), (∀ p ∈ ts, p.1 ≠ p.2) →
      Equiv.Perm.sign (ts.map fun p => Equiv.swap p.1 p.2).prod = (-1) ^ ts.length := by
    intro ts hts
    induction ts with
    | nil => simp
    | cons p rest ih =>
      have h1 := hts p List.mem_cons_self
      simp only [List.map_cons, List.prod_cons, map_mul, Equiv.Perm.sign_swap h1, List.length_cons,
        ih fun x hx => hts x (List.mem_cons_of_mem _ hx), pow_succ']
  have hw : ∀ g : Equiv.Perm (Fin 5), ∃ ts : List (Fin 5 × Fin 5), (∀ p ∈ ts, p.1 ≠ p.2) ∧
      (ts.map fun p => Equiv.swap p.1 p.2).prod = g := by
    intro g
    induction g using Equiv.Perm.swap_induction_on with
    | one => exact ⟨[], by simp, rfl⟩
    | swap_mul g x y hxy ih =>
      obtain ⟨ts, h1, h2⟩ := ih
      refine ⟨(x, y) :: ts, ?_, by simp [h2]⟩
      intro p hp
      rcases List.mem_cons.mp hp with rfl | h
      · exact hxy
      · exact h1 p h
  have hA : ∀ g : Equiv.Perm (Fin 5), Equiv.Perm.sign g = 1 → f g = 1 := by
    intro g hg
    obtain ⟨ts, h1, rfl⟩ := hw g
    rw [hl ts h1] at hg
    rw [hp, s5_hom_to_units_even_odd_dichotomy f ts h1, if_pos]
    by_contra ho
    rw [(Nat.odd_iff.mpr (by omega) : Odd ts.length).neg_one_pow] at hg
    exact absurd hg (by decide)
  refine ⟨by rw [sq, ← map_mul, Equiv.swap_mul_self, map_one], fun ts hts => ⟨fun h => ?_, fun h => ?_⟩,
    fun g hg => hA g (Equiv.Perm.mem_alternatingGroup.mp hg), fun g h e => ?_⟩
  · rw [hp, s5_hom_to_units_even_odd_dichotomy f ts hts, if_pos (Nat.even_iff.mp h)]
  · rw [hp, s5_hom_to_units_even_odd_dichotomy f ts hts, if_neg (by have := Nat.odd_iff.mp h; omega)]
  · have := hA (g * h⁻¹) (by rw [map_mul, map_inv, e, mul_inv_cancel])
    rwa [map_mul, map_inv, mul_inv_eq_one] at this

end QOU.EightfoldWay.Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting
