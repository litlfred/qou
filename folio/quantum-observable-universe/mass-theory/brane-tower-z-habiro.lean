import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-!
# Brane tower lives in the $z$-Habiro ring (conjecture classes, symbolic)

`conj:brane-tower-z-habiro` makes two independent claims, stated here as
two content-bearing classes with **no instance** (both are open):

1. `BraneTowerZHabiro` (primary, ring-first): the brane-tower partial sums
   `S_N = Σ_{i ≤ N} Trunc[Φ_q(V̂_i)] ∈ R[z]` are Cauchy in the `z`-Habiro
   topology, i.e. for every level `n` they eventually agree modulo the
   `z`-Pochhammer `P_n(q, z) = ∏_{k=1}^{n} (1 − q^{−k} z)`.  The partial
   sums are built from the per-generator volumes (`towerPartialSum`), and
   Cauchy-ness is shown equivalent to the summands being eventually
   divisible by every `P_n` (`isZHabiroCauchy_towerPartialSum_iff`).
2. `BraneTowerLevelSelection` (archimedean): a level-selection rule `n⋆`
   such that the cyclotomic projection at level `n⋆(𝔥)` is within relative
   error `ε` of the target binding `B(𝔥)` for every confined particle `𝔥`.
   This claim is refuted across six probed families (see the `.md`).

Every input is a symbol: the unit `q`, the partial sums, the projections,
the target `B` and the tolerance `ε`.  No measured value enters a
statement or a proof (owner ruling 2026-12-11, "Symbolic + remark
(Recommended)").  The AME binding energies, the 5 % / 10 % thresholds and
the per-family worst-case errors are in
`rem:brane-tower-z-habiro-measured-comparison`.

The previous file carried a `True`-valued `recoversBinding` with a global
instance that discharged the conjecture everywhere, the AME light-isotope
values as definitions, and six `norm_num` comparisons of recorded errors
against the threshold.  It is kept byte-identical in the Recycle Bin at
`fsh-guts/retired-lean/measured-to-symbolic-2026-12-11/mass-theory/brane-tower-z-habiro.lean`
(fsh-guts commit 7726067ad).

## References
- [leitner2026] conj:brane-tower-z-habiro
- [leitner2026] def:z-habiro-ring
- [leitner2026] conj:atom-knot-mass-derivation
-/

namespace QOU.BraidKnot

open Polynomial

section ZHabiro

variable {R : Type*} [CommRing R]

/-- The `z`-Pochhammer `P_n(q, z) = ∏_{k=1}^{n} (1 − q^{−k} z)` in `R[z]`,
    for a unit `q` (ring-first form of `QOU.HabiroRing.zPochhammer`). -/
noncomputable def zPochhammerUnit (q : Rˣ) (n : ℕ) : R[X] :=
  ∏ k ∈ Finset.range n, (1 - C (((q⁻¹ : Rˣ) : R) ^ (k + 1)) * X)

/-- `P_{n+1} = P_n · (1 − q^{−(n+1)} z)`. -/
theorem zPochhammerUnit_succ (q : Rˣ) (n : ℕ) :
    zPochhammerUnit q (n + 1) =
      zPochhammerUnit q n * (1 - C (((q⁻¹ : Rˣ) : R) ^ (n + 1)) * X) := by
  simp [zPochhammerUnit, Finset.prod_range_succ]

/-- The `z`-Habiro ideals decrease: `P_m ∣ P_n` for `m ≤ n`. -/
theorem zPochhammerUnit_dvd (q : Rˣ) {m n : ℕ} (h : m ≤ n) :
    zPochhammerUnit q m ∣ zPochhammerUnit q n := by
  unfold zPochhammerUnit
  exact Finset.prod_dvd_prod_of_subset _ _ _ (Finset.range_subset_range.mpr h)

/-- A sequence in `R[z]` is **Cauchy in the `z`-Habiro topology** if for
    every level `n` its terms eventually agree modulo `P_n(q, z)`. -/
def IsZHabiroCauchy (q : Rˣ) (S : ℕ → R[X]) : Prop :=
  ∀ n : ℕ, ∃ N : ℕ, ∀ M : ℕ, N ≤ M → zPochhammerUnit q n ∣ S M - S N

/-- Cauchy at level `n` implies Cauchy at every lower level, since the
    ideals decrease. -/
theorem IsZHabiroCauchy.at_level {q : Rˣ} {S : ℕ → R[X]}
    (h : IsZHabiroCauchy q S) {m n : ℕ} (hmn : m ≤ n) :
    ∃ N : ℕ, ∀ M : ℕ, N ≤ M → zPochhammerUnit q m ∣ S M - S N := by
  obtain ⟨N, hN⟩ := h n
  exact ⟨N, fun M hM => dvd_trans (zPochhammerUnit_dvd q hmn) (hN M hM)⟩

/-- A sequence that is eventually constant is `z`-Habiro Cauchy (the case
    of a tower that stops after finitely many generators). -/
theorem isZHabiroCauchy_of_eventually_const (q : Rˣ) (S : ℕ → R[X]) (N₀ : ℕ)
    (h : ∀ M, N₀ ≤ M → S M = S N₀) : IsZHabiroCauchy q S := by
  intro n
  refine ⟨N₀, fun M hM => ?_⟩
  rw [h M hM, sub_self]
  exact dvd_zero _

/-! ### The partial sums, built from the volumes (added 2026-12-11)

The brane tower of a particle is `Σ_i Φ_q(V̂_i)`, one summand per generator.
The partial sums are now constructed: given the per-generator volumes
`V : ℕ → R` and the per-generator summand `Φ : R → R[X]` (the truncated quantum
dilogarithm in `z`, evaluated on a volume), `S_N = Σ_{i < N} Φ(V i)`.  Because
the `z`-Habiro ideals form a descending chain, Cauchy-ness of `S` is a condition
on the summands alone: the partial sums are Cauchy exactly when, at every level
`n`, the summands are eventually divisible by `P_n` (the non-archimedean
"terms tend to zero" criterion). -/

/-- The brane-tower partial sum `S_N = Σ_{i < N} Φ(V̂_i)` built from the
    per-generator volumes `V` and the per-generator summand `Φ`. -/
noncomputable def towerPartialSum (Φ : R → R[X]) (V : ℕ → R) (N : ℕ) : R[X] :=
  ∑ i ∈ Finset.range N, Φ (V i)

/-- Each step adds one generator: `S_{N+1} = S_N + Φ(V̂_N)`. -/
theorem towerPartialSum_succ (Φ : R → R[X]) (V : ℕ → R) (N : ℕ) :
    towerPartialSum Φ V (N + 1) = towerPartialSum Φ V N + Φ (V N) := by
  simp [towerPartialSum, Finset.sum_range_succ]

/-- The difference of two partial sums is the sum of the summands in between. -/
theorem towerPartialSum_sub (Φ : R → R[X]) (V : ℕ → R) {N M : ℕ} (h : N ≤ M) :
    towerPartialSum Φ V M - towerPartialSum Φ V N = ∑ i ∈ Finset.Ico N M, Φ (V i) := by
  unfold towerPartialSum
  rw [Finset.sum_Ico_eq_sub _ h]

/-- **Cauchy criterion for the brane tower.**  The partial sums built from the
    volumes are `z`-Habiro Cauchy if and only if, for every level `n`, the
    summands `Φ(V̂_i)` are divisible by `P_n(q, z)` for all large `i`. -/
theorem isZHabiroCauchy_towerPartialSum_iff (q : Rˣ) (Φ : R → R[X]) (V : ℕ → R) :
    IsZHabiroCauchy q (towerPartialSum Φ V) ↔
      ∀ n : ℕ, ∃ N : ℕ, ∀ i : ℕ, N ≤ i → zPochhammerUnit q n ∣ Φ (V i) := by
  constructor
  · intro h n
    obtain ⟨N, hN⟩ := h n
    refine ⟨N, fun i hi => ?_⟩
    have h1 := hN (i + 1) (by omega)
    have h2 := hN i hi
    have : Φ (V i) = (towerPartialSum Φ V (i + 1) - towerPartialSum Φ V N) -
        (towerPartialSum Φ V i - towerPartialSum Φ V N) := by
      rw [towerPartialSum_succ]; ring
    rw [this]; exact dvd_sub h1 h2
  · intro h n
    obtain ⟨N, hN⟩ := h n
    refine ⟨N, fun M hM => ?_⟩
    rw [towerPartialSum_sub Φ V hM]
    exact Finset.dvd_sum fun i hi => hN i (Finset.mem_Ico.mp hi).1

/-- A tower whose summands vanish beyond some generator (finitely many
    generators contribute) is `z`-Habiro Cauchy. -/
theorem isZHabiroCauchy_towerPartialSum_of_vanish (q : Rˣ) (Φ : R → R[X]) (V : ℕ → R)
    (N₀ : ℕ) (h : ∀ i, N₀ ≤ i → Φ (V i) = 0) :
    IsZHabiroCauchy q (towerPartialSum Φ V) :=
  (isZHabiroCauchy_towerPartialSum_iff q Φ V).mpr fun _ =>
    ⟨N₀, fun i hi => by rw [h i hi]; exact dvd_zero _⟩

/-- A summand divisible by `P_m` is divisible by every `P_n` with `n ≤ m`, so it
    suffices that the summands are eventually divisible by `P_{n(i)}` with
    `n(i)` unbounded (monotone criterion). -/
theorem isZHabiroCauchy_towerPartialSum_of_depth (q : Rˣ) (Φ : R → R[X]) (V : ℕ → R)
    (depth : ℕ → ℕ) (hdepth : ∀ n, ∃ N, ∀ i, N ≤ i → n ≤ depth i)
    (hdiv : ∀ i, zPochhammerUnit q (depth i) ∣ Φ (V i)) :
    IsZHabiroCauchy q (towerPartialSum Φ V) :=
  (isZHabiroCauchy_towerPartialSum_iff q Φ V).mpr fun n => by
    obtain ⟨N, hN⟩ := hdepth n
    exact ⟨N, fun i hi => dvd_trans (zPochhammerUnit_dvd q (hN i hi)) (hdiv i)⟩

-- Ref: [leitner2026] conj:brane-tower-z-habiro
-- Ref: [leitner2026] def:z-habiro-ring
/-- **BraneTowerZHabiro** — claim (1) of the conjecture, open.

    For the aether unit `q`, the per-generator volumes `V` of a confined
    particle and the per-generator summand `Φ` (the truncated quantum
    dilogarithm), the brane-tower partial sums `towerPartialSum Φ V` are
    Cauchy in the `z`-Habiro topology.  Equivalent, by
    `isZHabiroCauchy_towerPartialSum_iff`, to the summands tending to zero
    `z`-Habiro-adically.  No instance is given: which summand family `Φ`
    reproduces `Φ_q` is the open algebraic gap. -/
class BraneTowerZHabiro (q : Rˣ) (Φ : R → R[X]) (V : ℕ → R) : Prop where
  cauchy : IsZHabiroCauchy q (towerPartialSum Φ V)

/-- The conjecture's claim (1), restated on the summands. -/
theorem braneTowerZHabiro_iff (q : Rˣ) (Φ : R → R[X]) (V : ℕ → R) :
    BraneTowerZHabiro q Φ V ↔
      ∀ n : ℕ, ∃ N : ℕ, ∀ i : ℕ, N ≤ i → zPochhammerUnit q n ∣ Φ (V i) :=
  ⟨fun h => (isZHabiroCauchy_towerPartialSum_iff q Φ V).mp h.cauchy,
   fun h => ⟨(isZHabiroCauchy_towerPartialSum_iff q Φ V).mpr h⟩⟩

end ZHabiro

-- Ref: [leitner2026] conj:brane-tower-z-habiro
/-- **BraneTowerLevelSelection** — claim (2) of the conjecture,
    refuted across the six probed families (no instance).

    `proj n p` is the cyclotomic projection at level `n` of the tower of
    particle `p`, evaluated at the aether point; `B p` is the target
    binding and `ε` the relative tolerance.  All three are symbols.  The
    requirement that `n⋆` be derivable from aether data alone is not
    encoded. -/
class BraneTowerLevelSelection {P : Type*} (proj : ℕ → P → ℝ) (B : P → ℝ)
    (ε : ℝ) where
  /-- The level-selection rule. -/
  nStar : P → ℕ
  nStar_pos : ∀ p, 0 < nStar p
  /-- Recovery within relative error `ε`, uniformly in `p`. -/
  recovers : ∀ p, |proj (nStar p) p - B p| ≤ ε * |B p|

/-- **How a probe refutes the level-selection claim (symbolic).**  If for
    one particle `p` every positive level misses the target by more than
    `ε · |B p|`, no level-selection rule exists for `(proj, B, ε)`.  This is
    the logical form of each of the six probe refutations; the recorded
    errors that meet its hypothesis are in
    `rem:brane-tower-z-habiro-measured-comparison`. -/
theorem levelSelection_isEmpty_of_miss {P : Type*} (proj : ℕ → P → ℝ)
    (B : P → ℝ) (ε : ℝ) (p : P)
    (hmiss : ∀ n, 0 < n → ε * |B p| < |proj n p - B p|) :
    IsEmpty (BraneTowerLevelSelection proj B ε) := by
  refine ⟨fun h => ?_⟩
  have h1 := h.recovers p
  have h2 := hmiss (h.nStar p) (h.nStar_pos p)
  linarith

/-- A uniform truncation depth `k` is the special case `n⋆ ≡ k`; it fails
    as soon as one particle misses at depth `k`. -/
theorem uniform_depth_fails {P : Type*} (proj : ℕ → P → ℝ) (B : P → ℝ)
    (ε : ℝ) (k : ℕ) (p : P) (hmiss : ε * |B p| < |proj k p - B p|) :
    ¬ ∀ q : P, |proj k q - B q| ≤ ε * |B q| := by
  intro h
  have := h p
  linarith

/-- Structural finding from the same pair-knot witness: the
    **operator-selection LP dual** (per `prop:operator-selection-lp`
    and AGENTS.md "LP / SDP duals — first-class infra") selects
    the pair-knot composite operators `σ_{pp}` / `σ_{nn}` in the
    active set EXACTLY for magic-shell atoms.

    Active sets per atom (operator-selection LP, diagonal Frobenius
    Gram, strong duality verified gap = 0):
      D (no magic):           σ_pp, σ_nn absent (no pair-knot in basis)
      T (N=2 magic):          σ_nn active
      ³He (Z=2 magic):        σ_pp active
      ⁴He (Z=2 + N=2 magic):  both σ_pp and σ_nn active

    This is the operator-level signature that pair-knot composites
    are structurally distinguishable from per-generator operators
    at exactly the magic configurations.  A boolean record that the
    LP-dual produced this active-set pattern (used by audit
    tooling; carries no logical content beyond what the witness
    asserts). -/
structure LPDualActiveSet where
  hasSigmaPP : Bool
  hasSigmaNN : Bool
deriving DecidableEq

/-- Active-set pattern at each canonical (Z, N) atom, per the LP-dual
    witness on the operator-valued tower. -/
def magicShellActiveSet : ℕ → ℕ → LPDualActiveSet
  | 1, 1 => ⟨false, false⟩  -- D (no magic): no pair-knot ops
  | 1, 2 => ⟨false, true⟩   -- T (N=2 magic): σ_nn active
  | 2, 1 => ⟨true, false⟩   -- ³He (Z=2 magic): σ_pp active
  | 2, 2 => ⟨true, true⟩    -- ⁴He (both magic): both active
  | _, _ => ⟨false, false⟩

/-- The LP-dual active set on the canonical magic-shell atoms
    matches the substrate's magic-shell signature: pair-knot
    operators are active iff the corresponding magic-number
    condition is satisfied. -/
def lpDualActiveSetIncludesPairKnotAtMagicShells : Prop :=
  magicShellActiveSet 1 1 = ⟨false, false⟩ ∧
  magicShellActiveSet 1 2 = ⟨false, true⟩ ∧
  magicShellActiveSet 2 1 = ⟨true, false⟩ ∧
  magicShellActiveSet 2 2 = ⟨true, true⟩

end QOU.BraidKnot
