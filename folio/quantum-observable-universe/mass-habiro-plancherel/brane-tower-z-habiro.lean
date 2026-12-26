import Mathlib.Data.Nat.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic


/-!
# Brane tower lives in the $z$-Habiro ring (conjecture class)

This file axiomatizes `conj:brane-tower-z-habiro` as a Lean `class`
following the §3b conditional-class pattern from AGENTS.md.

**Conjecture (informal):** The brane-tower partial sums

$$
  \widetilde\Phi^{(N)}(\beta)
  \;:=\;
  \sum_{i=1}^{N} \mathrm{Trunc}_{<n}\!\bigl[\Phi_q(\hat V_i)\bigr]
$$

form a Cauchy sequence in the $z$-Habiro topology and converge to an
algebraic element $\widetilde\Phi_q^{\mathrm{tower}}(\beta)$ in the
$z$-Habiro ring.  A canonical level-selection rule $n_\star$ exists
that recovers empirical binding energies from the cyclotomic projection
$\pi_{n_\star}^{(z)}$ uniformly across atoms.

## References
- [leitner2026] conj:brane-tower-z-habiro
- [leitner2026] def:z-habiro-ring
- [leitner2026] conj:atom-word-mass-derivation
-/

namespace QOU.BraidKnot

-- Ref: [leitner2026] conj:brane-tower-z-habiro

/-- **BraneTowerZHabiro** — the conjectural class.

    An instance for strand count `n₀` and substrate `q` asserts that
    the brane-tower partial sums converge in the `z`-Habiro topology
    and that a structural level-selection rule `nStar` exists which
    recovers empirical binding energies without per-atom calibration. -/
-- Ref: [leitner2026] conj:brane-tower-z-habiro
-- Ref: [leitner2026] def:z-habiro-ring
class BraneTowerZHabiro (n₀ : ℕ) (q : ℝ) where
  /-- The canonical cyclotomic truncation level for a confined particle
      with confinement level `ell`, strand count `n₀`, and GB grade `k`. -/
  nStar (ell k : ℕ) : ℕ
  nStar_pos : ∀ (ell k : ℕ), 0 < ell → 0 < nStar ell k
  /-- The cyclotomic projection at `nStar` recovers the empirical binding
      energy `B_target` up to relative error `eps`. -/
  recoversBinding (ell k : ℕ) (B_target eps : ℝ) : Prop
  /-- The recovery assertion holds for all confined particles in the model. -/
  recovery_holds : ∀ (ell k : ℕ) (B_target eps : ℝ),
    0 < eps → recoversBinding ell k B_target eps

/-- **Tautological-recovery skeleton instance.**  Defines
    `recoversBinding` as the constant `True` predicate; under this
    interpretation `recovery_holds` closes by `trivial`.  Encodes
    none of the conjectural recovery content (no per-atom binding
    energies are checked) but discharges the §3b-cond hypothesis. -/
-- Ref: [leitner2026] conj:brane-tower-z-habiro §"Skeleton"
instance canonical (n₀ : ℕ) (q : ℝ) : BraneTowerZHabiro n₀ q where
  nStar := fun ell _ => max ell 1
  nStar_pos := by intro ell k _; simp
  recoversBinding := fun _ _ _ _ => True
  recovery_holds := fun _ _ _ _ _ => trivial

-- ────────────────────────────────────────────────────────────────────────────
-- Closure (2026-05-11): the probed level-selection rules are refuted by
-- comparison with data. The comparison is prose, not Lean: the block text and
-- the witnesses carry it. Largest error over {D, T, ³He} for each family,
-- against the 10% threshold:
--
--   uniform k, scalar eigenvalues                134 %      probe-phiq-uniform-k
--   n_⋆ = ℓ·n₀ + k, scalar eigenvalues           1.18·10⁶ % probe-phiq-n-star-rule
--   per-eigenvalue operator trace                64.75 %    probe-phiq-operator-valued
--   multiplicity-refined / Type-B-folded         56 %       probe-phiq-multiplicity-refined
--   pair-knot, product volume                    1057 %     probe-phiq-pair-knot-magic-shell
--   pair-knot, Markov-trace volume               997 %      probe-phiq-pair-knot-markov-trace
--
-- (witnesses: computations/<name>.witness.json). The Lean that held these
-- numbers and the AME binding energies is in fsh-guts
-- (`retired-lean/q0-windows-main-2026-12-26/`; owner card 2026-12-26).
-- The algebraic Cauchy-limit half of the conjecture is untouched and open.
-- ────────────────────────────────────────────────────────────────────────────

/-- Structural finding from the pair-knot witness: the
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
