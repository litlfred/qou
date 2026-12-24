import QOU.Nuclear.BondWordOptions

/-!
# The junction alphabet at `q = 1`: its group, and the isospin sign of every element

Issue #11077, PR #11078. Audit `docs/audits/2026-12-03-bond-letter-comparison.md` §2 and §7.
Owner ruling 2026-12-03 (option 2): bond words use only the two junction vertices
`V(1) = σ₁σ₂⁻¹` and `V(2) = σ₂σ₃⁻¹` of the six-strand deuteron.

This file proves the `q = 1` facts that the conjecture class
`QOU.Nuclear.JunctionBondSelection` (separate file) rests on. Everything is a finite, exact
computation over `ℤ` and `Perm (Fin 6)`; no measured value enters.

1. **The junction group** (§2). The `q = 1` image `jword w` of any junction word `w` lies in an
   explicit 12-element set `junctionGroup`; every element is even and fixes strands `0` and `5`.
   So the group is `A₄` on strands `1..4`.
2. **The isospin pair-channel weight** (§1). On `(ℂ²)^{⊗6}` let `P_T` be the projector onto
   nucleon spins `1/2` on strands `{0,1,2}` and `{3,4,5}` and total isospin `T`. With the Casimir
   identities `S_A² = 3/4 + Y_A` (`Y_A` = sum of the three transpositions in block `A`) and, on
   that subspace, `S² = X − 3` (`X` = sum of the nine cross transpositions),
   `18·P_0 = (5 − X)(3 − Y_A)(3 − Y_B)` and `18·P_1 = (X − 3)(3 − Y_A)(3 − Y_B)`. These are the
   group-algebra elements `isoN 0`, `isoN 1` below. Since `tr W_σ = 2^{c(σ)}` on `(ℂ²)^{⊗6}`,
   the channel weight of a permutation `π` is `isoTr T π = Σ c_σ 2^{c(σπ)} = 18·tr(P_T W_π)`, and
   the probe's ratio is `r_T(π) = isoTr T π / isoTr T 1`, with `isoTr 0 1 = 72`, `isoTr 1 1 = 216`
   (dimensions 4 and 12). Calibration against the probe: the swap `σ₂` gives `r = (1/3, 5/9)`,
   `B10` gives `(−1/6, 1/18)`.
3. **The sign** (§3). Every element of the junction group has `r₀ ≤ r₁` (the `T = 0` channel binds
   at least as much): four classes, `(1,1)`, `(−1/6, 1/18)`, `(1/6, 7/18)`, `(0,0)`.
   On the full γγ alphabet this fails: `V(2)V(3)` has `r₀ = 1/3 > r₁ = −1/9`.

Scope (a): this is the sign at `q = 1` only. It says nothing about which junction word is
selected; that is the conjecture class.
-/

namespace QOU.Nuclear.JunctionIsospinSign

open Equiv Equiv.Perm _root_.OrbitCount QOU.Nuclear.BondWordOptions

set_option maxRecDepth 100000

/-! ## 1. The isospin channel weight, as an integer group-algebra element -/

/-- A finitely supported integer combination of permutations, as a list of terms. -/
abbrev GA := List (ℤ × Perm (Fin 6))

/-- Product in the group algebra. -/
def gmul (x y : GA) : GA := x.flatMap fun a => y.map fun b => (a.1 * b.1, a.2 * b.2)

/-- Sum of the transpositions on the listed pairs. -/
def swapSum (l : List (Fin 6 × Fin 6)) : GA := l.map fun p => ((1 : ℤ), swap p.1 p.2)

/-- The nine cross transpositions between the nucleon blocks `{0,1,2}` and `{3,4,5}`. -/
def crossX : GA := swapSum [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5)]

/-- The three transpositions inside block `A = {0,1,2}`. -/
def blockYA : GA := swapSum [(0, 1), (0, 2), (1, 2)]

/-- The three transpositions inside block `B = {3,4,5}`. -/
def blockYB : GA := swapSum [(3, 4), (3, 5), (4, 5)]

/-- The scalar `c` in the group algebra. -/
def gconst (c : ℤ) : GA := [(c, 1)]

/-- Negation in the group algebra. -/
def gneg (x : GA) : GA := x.map fun a => (-a.1, a.2)

/-- `9·P_{1/2}(A)·P_{1/2}(B) = (3 − Y_A)(3 − Y_B)`. -/
def spinHalfBoth : GA := gmul (gconst 3 ++ gneg blockYA) (gconst 3 ++ gneg blockYB)

/-- `18·P_T` for isospin `T ∈ {0, 1}` (any `T ≠ 0` is read as `1`). -/
def isoN (T : ℕ) : GA :=
  if T = 0 then gmul (gconst 5 ++ gneg crossX) spinHalfBoth
  else gmul (crossX ++ gconst (-3)) spinHalfBoth

/-- `18·tr(P_T W_π)` on `(ℂ²)^{⊗6}`, using `tr W_σ = 2^{c(σ)}`. -/
def isoTr (T : ℕ) (π : Perm (Fin 6)) : ℤ :=
  ((isoN T).map fun a => a.1 * 2 ^ orbitCount (a.2 * π)).sum

/-- The pair-channel ratio `r_T(π)`. -/
def rT (T : ℕ) (π : Perm (Fin 6)) : ℚ := (isoTr T π : ℚ) / (isoTr T 1 : ℚ)

/-- The channel dimensions: `T = 0` has dimension 4, `T = 1` dimension 12. -/
theorem isoTr_one : isoTr 0 1 = 72 ∧ isoTr 1 1 = 216 := by decide

/-- Calibration against the probe: the swap `σ₂` gives `(r₀, r₁) = (1/3, 5/9)`. -/
theorem isoTr_swap : isoTr 0 (swap 2 3) = 24 ∧ isoTr 1 (swap 2 3) = 120 := by decide

/-- Calibration against the probe: `B10` gives `(r₀, r₁) = (−1/6, 1/18)`. -/
theorem isoTr_bondB10 : isoTr 0 bondB10 = -12 ∧ isoTr 1 bondB10 = 12 := by decide

theorem rT_bondB10 : rT 0 bondB10 = -1 / 6 ∧ rT 1 bondB10 = 1 / 18 := by
  unfold rT
  rw [isoTr_bondB10.1, isoTr_bondB10.2, isoTr_one.1, isoTr_one.2]
  norm_num

/-! ## 2. The junction group -/

/-- The `q = 1` image of a junction word: `false ↦ V(1)`, `true ↦ V(2)`, read left to right. -/
def jletter (b : Bool) : Perm (Fin 6) :=
  if b then vertex 2 (by omega) else vertex 1 (by omega)

/-- The `q = 1` image of a junction word, as a left-to-right product. -/
def jword : List Bool → Perm (Fin 6)
  | [] => 1
  | b :: w => jletter b * jword w

/-- `B10 = V(1)V(2)²V(1)V(2)²` is the junction word `[f,t,t,f,t,t]`. -/
theorem jword_bondB10 : jword [false, true, true, false, true, true] = bondB10 := by decide

/-- One shortest junction word for each of the 12 elements of the `q = 1` group. -/
def junctionReps : List (List Bool) :=
  [[], [false], [true], [false, false], [false, true], [true, false], [true, true], [false, false, true], [false, true, true], [true, false, false], [true, true, false], [false, true, true, false]]

/-- The `q = 1` images of the representative junction words. -/
def junctionGroup : Finset (Perm (Fin 6)) := (junctionReps.map jword).toFinset

theorem junctionGroup_card : junctionGroup.card = 12 := by decide

/-- `junctionGroup` is closed under left multiplication by both junction vertices. -/
theorem junctionGroup_closed : ∀ g ∈ junctionGroup, ∀ b : Bool, jletter b * g ∈ junctionGroup := by
  decide

/-- **Every junction word lands in the 12-element group.** -/
theorem jword_mem (w : List Bool) : jword w ∈ junctionGroup := by
  induction w with
  | nil => decide
  | cons b w ih => exact junctionGroup_closed _ ih b

/-- Every element is even and fixes strands `0` and `5`: the group is `A₄` on strands `1..4`. -/
theorem junctionGroup_even_fix :
    ∀ g ∈ junctionGroup, sign g = 1 ∧ g 0 = 0 ∧ g 5 = 5 := by decide

/-! ## 3. The isospin sign on the junction group -/

theorem isoTr_rep0 : isoTr 0 (jword []) = 72 ∧ isoTr 1 (jword []) = 216 := by
  decide +kernel

theorem isoTr_rep1 : isoTr 0 (jword [false]) = -12 ∧ isoTr 1 (jword [false]) = 12 := by
  decide +kernel

theorem isoTr_rep2 : isoTr 0 (jword [true]) = -12 ∧ isoTr 1 (jword [true]) = 12 := by
  decide +kernel

theorem isoTr_rep3 : isoTr 0 (jword [false, false]) = -12 ∧ isoTr 1 (jword [false, false]) = 12 := by
  decide +kernel

theorem isoTr_rep4 : isoTr 0 (jword [false, true]) = 0 ∧ isoTr 1 (jword [false, true]) = 0 := by
  decide +kernel

theorem isoTr_rep5 : isoTr 0 (jword [true, false]) = 12 ∧ isoTr 1 (jword [true, false]) = 84 := by
  decide +kernel

theorem isoTr_rep6 : isoTr 0 (jword [true, true]) = -12 ∧ isoTr 1 (jword [true, true]) = 12 := by
  decide +kernel

theorem isoTr_rep7 : isoTr 0 (jword [false, false, true]) = -12 ∧ isoTr 1 (jword [false, false, true]) = 12 := by
  decide +kernel

theorem isoTr_rep8 : isoTr 0 (jword [false, true, true]) = -12 ∧ isoTr 1 (jword [false, true, true]) = 12 := by
  decide +kernel

theorem isoTr_rep9 : isoTr 0 (jword [true, false, false]) = -12 ∧ isoTr 1 (jword [true, false, false]) = 12 := by
  decide +kernel

theorem isoTr_rep10 : isoTr 0 (jword [true, true, false]) = -12 ∧ isoTr 1 (jword [true, true, false]) = 12 := by
  decide +kernel

theorem isoTr_rep11 : isoTr 0 (jword [false, true, true, false]) = 12 ∧ isoTr 1 (jword [false, true, true, false]) = 84 := by
  decide +kernel

/-- The four `(18·tr P₀W, 18·tr P₁W)` classes of the junction group:
identity `(72, 216)`, eight 3-cycles `(−12, 12)`, two double transpositions `(12, 84)`, and the
double transposition `(1 2)(3 4)` (within each nucleon block) `(0, 0)`. One kernel check per
element keeps memory bounded. -/
theorem junctionGroup_classes :
    ∀ g ∈ junctionGroup,
      (isoTr 0 g = 72 ∧ isoTr 1 g = 216) ∨ (isoTr 0 g = -12 ∧ isoTr 1 g = 12) ∨
      (isoTr 0 g = 12 ∧ isoTr 1 g = 84) ∨ (isoTr 0 g = 0 ∧ isoTr 1 g = 0) := by
  intro g hg
  simp only [junctionGroup, junctionReps, List.map_cons, List.map_nil, List.toFinset_cons,
    List.toFinset_nil, Finset.mem_insert, Finset.notMem_empty, or_false] at hg
  rcases hg with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · left; exact isoTr_rep0
  · right; left; exact isoTr_rep1
  · right; left; exact isoTr_rep2
  · right; left; exact isoTr_rep3
  · right; right; right; exact isoTr_rep4
  · right; right; left; exact isoTr_rep5
  · right; left; exact isoTr_rep6
  · right; left; exact isoTr_rep7
  · right; left; exact isoTr_rep8
  · right; left; exact isoTr_rep9
  · right; left; exact isoTr_rep10
  · right; right; left; exact isoTr_rep11

/-- **The physical sign on the junction alphabet**: every junction word has `r₀ ≤ r₁`. -/
theorem jword_rT_le (w : List Bool) : rT 0 (jword w) ≤ rT 1 (jword w) := by
  unfold rT
  rw [isoTr_one.1, isoTr_one.2]
  rcases junctionGroup_classes _ (jword_mem w) with h | h | h | h <;>
    rw [h.1, h.2] <;> norm_num

/-- **Contrast: the full γγ alphabet does not force the sign.** `V(2)V(3)` has
`r₀ = 1/3 > r₁ = −1/9`. -/
theorem rT_V2V3_wrong :
    isoTr 0 (vertex 2 (by omega) * vertex 3 (by omega)) = 24 ∧
      isoTr 1 (vertex 2 (by omega) * vertex 3 (by omega)) = -24 := by
  decide

end QOU.Nuclear.JunctionIsospinSign
