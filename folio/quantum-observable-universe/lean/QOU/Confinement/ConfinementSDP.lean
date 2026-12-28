import QOU.MassTheory.HeckeH3
import QOU.MassTheory.HeckeRep
import HeckeTemperleyLieb.GroundRing
import QOU.Confinement.ConfinementLP
import QOU.Confinement.BorromeanUnique
import QOU.Confinement.GramIndefinite
import Mathlib.LinearAlgebra.Matrix.PosDef

/-!
# Confinement SDP: matrix Frobenius positivity

The confinement SDP is the full matrix-valued problem whose scalar
diagonal projection is `QOU.Interactions.ConfinementLP`. It selects
the confined operator via a primal-dual pair of semidefinite
programs over `End(H_n(q))`, with matrix complementary slackness
capturing multi-operator binding.

The scalar LP obtains only when every Wedderburn block decouples;
in general the multi-operator regime (binding multiplicity μ ≥ 2)
is structural, not exceptional.

## References

- [prop:confinement-sdp]
- [prop:confinement-lp]  (scalar diagonal projection)
- [prop:frobenius-gram-matrix]
- [boyd-vandenberghe-2004]
-/

namespace QOU.Interactions

open QOU.Archimedean

/-! ## §1  SDP data on `H_n(q)` (typeclass-supplied per `n`)

The full confinement-SDP solution `(Φ*, y₀*, …)` requires solving
a semidefinite program at strand count `n`, which depends on
Mathlib SDP infrastructure not yet available. Rather than
`opaque`-stubbing each datum, we package them as a typeclass
`HasConfinementSDPData (n)` so callers supply (typically from a
numerical SDP solver, e.g. CVXPY/SCS) the cost matrix, primal
optimum, target, dual shadow price, and Slater-feasibility
predicate. -/

/-- **Per-`n` SDP data — class-supplied.** -/
class HasConfinementSDPData (n : ℕ) where
  /-- Cost operator `T` of the confinement SDP. -/
  sdpCost : Matrix (Fin (Nat.factorial n)) (Fin (Nat.factorial n)) R_q
  /-- Optimal primal value `⟨T, Φ*⟩`. -/
  primalOpt : R_q
  /-- Normalisation target. -/
  nTarget : R_q
  /-- **Strict positive-definiteness** on the block algebra.

      Carried as a field, not referenced: `R_q` is `LaurentPolynomial ℤ`,
      which has no order at all, so there is no `≻ 0` to appeal to. That
      absence is what made the old `slaterStrict : Prop` look unavoidable,
      and carrying the cone is what makes it avoidable. -/
  PosDef : Matrix (Fin (Nat.factorial n)) (Fin (Nat.factorial n)) R_q → Prop
  /-- **The primal feasible set** — `⟨π_λ, Φ⟩ ≥ 0`, the 2×2 pair-PSD
      conditions and `tr(Φ) = n_target`, as one predicate. Carried for the
      same reason: this class holds an optimum and no constraint set. -/
  Feasible : Matrix (Fin (Nat.factorial n)) (Fin (Nat.factorial n)) R_q → Prop
  /-- Optimal dual shadow price `y₀*`. -/
  y0Star : R_q

/-- Cost-operator accessor. -/
def sdpCost (n : ℕ) [h : HasConfinementSDPData n] :
    Matrix (Fin (Nat.factorial n)) (Fin (Nat.factorial n)) R_q :=
  h.sdpCost

/-- Primal-optimum accessor. -/
def primalOpt (n : ℕ) [h : HasConfinementSDPData n] : R_q := h.primalOpt

/-- Normalisation target accessor. -/
def nTarget (n : ℕ) [h : HasConfinementSDPData n] : R_q := h.nTarget

/-- **Slater's condition**: a strictly feasible point exists.

    Was `h.slaterStrict`, a field typed with the *universe* `Prop` — so the
    instance supplied a proposition and `True` was a legal choice. It is now
    the condition itself, `∃ Φ ≻ 0 feasible`, built from the cone and the
    constraint set the class carries.

    **This narrows the freedom; it does not remove it, and saying otherwise
    would be the over-claim.** An instance can still choose
    `PosDef := fun _ => True` and `Feasible := fun _ => True`, and
    `slaterStrict_is_freely_dischargeable` below still holds — with a
    different proof. What changed is *where* the choice lives: the SHAPE of
    Slater's condition is now fixed (an existential over matrices conjoining
    two predicates) and only the cone is chosen, where before the whole
    proposition was. A model that supplies a real PSD cone gets a real
    hypothesis; before, no model could. -/
def slaterStrict (n : ℕ) [h : HasConfinementSDPData n] : Prop :=
  ∃ Φ : Matrix (Fin (Nat.factorial n)) (Fin (Nat.factorial n)) R_q,
    h.PosDef Φ ∧ h.Feasible Φ

/-- Optimal dual shadow price accessor. -/
def y0Star (n : ℕ) [h : HasConfinementSDPData n] : R_q := h.y0Star

/-! ## §2  The SDP primal–dual theorem -/

/-! ### Retired: the `R_q` strong-duality class (owner card, 2026-12-07)

The class `HasConfinementSDPStrongDuality`, its `Fact`-backed instance
`hasConfinementSDPStrongDuality_of_fact`, the theorem `ConfinementSDP` that
projected it, and the refutation `not_forall_hasConfinementSDPStrongDuality` were
moved to the Recycle Bin, at `fsh-guts/retired-decls/2026-12-07-owner-proposals/`
on the branch `cat/cat-harness/fsh-guts`.  The refutation showed that no theorem
can discharge the class: `primalOpt`, `nTarget` and `y0Star` are free fields of
`HasConfinementSDPData`, tied neither to `sdpCost` nor to `Feasible`, so Slater's
condition holds while the identity fails (trivial cone, `primalOpt = 1`,
`nTarget = 0`).  The refutation is retired alongside the class because its
statement names the class.  Owner, 2026-12-07, on the card "Which owner proposals
from the Lean residual PRs should I apply?": "Do all of these".

The real program that `prop:confinement-sdp` describes is proved strongly dual
over `ℝ` in `QOU.Mathlib.SDPStrongDuality.confinement_strong_duality`
(`QOU/Core/SDPStrongDuality.lean`), and the block sibling
`mass-habiro-plancherel/confinement-sdp.lean` instantiates it as `realConfinementSDP`. -/

/-- **The Slater hypothesis `slaterStrict` is still freely
    dischargeable — by a different route since 2026-09-07.**

    It used to be free because `slaterStrict` was a `Prop`-universe FIELD:
    the instance supplied a proposition and `True` was legal. It is now the
    real condition `∃ Φ, PosDef Φ ∧ Feasible Φ`, and the instance below
    discharges it by choosing a trivial CONE instead — `PosDef` and
    `Feasible` both `fun _ => True`, witnessed at `Φ = 0`.

    Keeping this theorem is the point. The encoding narrowed the freedom
    without eliminating it, and a theorem that still proves the hypothesis
    free is the honest record of exactly how much was bought: the shape of
    Slater's condition, not its content.

    Note the statement is `∃ inst, slaterStrict` and **not** `∃ _inst,
    True`: the latter says only that the class is inhabited, which is the
    weak discriminator this corpus already has an audit about
    (`2026-08-09-inhabitation-is-a-weak-discriminator`).  What is claimed
    here is stronger and is the point — an instance whose Slater condition
    *holds*, by `trivial`.

    Kept in the file deliberately, in the idiom of
    `TransferMatrixEigenphase`: a demonstration that a field asserts
    nothing is the honest record while the field cannot yet be encoded. -/
theorem slaterStrict_is_freely_dischargeable (n : ℕ) :
    ∃ inst : HasConfinementSDPData n, @slaterStrict n inst :=
  ⟨{ sdpCost := 0, primalOpt := 0, nTarget := 0, y0Star := 0,
     PosDef := fun _ => True, Feasible := fun _ => True },
   ⟨0, trivial, trivial⟩⟩

-- The deprecated universal axiom `ConfinementSDP_axiom` was removed earlier; its
-- typeclass-backed successor `ConfinementSDP` was retired on 2026-12-07 (see above).

/-! ## §3  Binding multiplicity and the scalar-LP projection -/

/-- Binding multiplicity data — class-supplied evaluation of `μ(n)`
    (cardinality of the active dual support at optimum). `μ = 1`
    recovers the scalar LP; `μ ≥ 2` is the multi-operator regime. -/
-- Ref: [leitner2026] braids-and-knots/electron-shell
class HasSDPBindingMultiplicity (n : ℕ) where
  /-- Active-dual-support cardinality `μ(n)`. -/
  mu : ℕ

/-- Binding multiplicity accessor. -/
def bindingMultiplicity (n : ℕ) [h : HasSDPBindingMultiplicity n] : ℕ := h.mu

/-- **Scalar-LP projection — class.** When `μ(n) = 1`, the SDP
    optimum coincides with the scalar `markovTraceNF`-based LP of
    `QOU.Interactions.ConfinementLP`. The full proof requires an
    explicit isomorphism between the diag-LP feasible polytope and
    the rank-1 diagonal slice of the SDP feasible spectrahedron. -/
-- Ref: [leitner2026] particle-interactions/confinement-sdp
-- Ref: [leitner2026] particle-interactions/confinement-lp
-- Ref: [boyd-vandenberghe-2004] §5.2.3 (Slater's condition) + §5.3
--      (strong duality for convex problems)
class ScalarLPProjection (n : ℕ) [HasSDPBindingMultiplicity n]
    [HasConfinementSDPData n]
    (_h : bindingMultiplicity n = 1) : Prop where
  /-- Primal optimum agrees with the scalar LP optimum. -/
  agrees : primalOpt n = nTarget n * y0Star n

/-- **`ScalarLPProjection` is not a theorem about the class data (bean `qou-ew5q`).**
    `primalOpt`, `nTarget` and `y0Star` are free fields of `HasConfinementSDPData`, tied
    neither to `sdpCost` nor to `Feasible`, so the identity `primalOpt = nTarget · y0Star`
    fails for data with `primalOpt = 1` and `nTarget = 0`, even at binding multiplicity `1`.
    This is the same freedom that refuted the retired strong-duality class. The real
    program is `realConfinementSDP` in `mass-habiro-plancherel/confinement-sdp.lean`. -/
theorem not_forall_scalarLPProjection (n : ℕ) :
    ¬ ∀ (hμ : HasSDPBindingMultiplicity n) (hd : HasConfinementSDPData n)
        (h : @bindingMultiplicity n hμ = 1), @ScalarLPProjection n hμ hd h := by
  intro hall
  have := (hall ⟨1⟩
    { sdpCost := 0, primalOpt := 1, nTarget := 0, y0Star := 0,
      PosDef := fun _ => True, Feasible := fun _ => True } rfl).agrees
  simp [primalOpt, nTarget, y0Star] at this

-- `scalarLPProjection_of_strongDuality`, which discharged `ScalarLPProjection` from the
-- retired class `HasConfinementSDPStrongDuality`, was retired with it (2026-12-07).

-- `sdp_lp_projection` restated the hypothesis `ScalarLPProjection.agrees` as a theorem and derived nothing;
-- retired to fsh-guts/retired-lean/vacuous-batch2/ on 2026-12-15 (owner card
-- "Fix all 30 in batches now"). The statement stays a hypothesis: use `ScalarLPProjection.agrees`.

end QOU.Interactions
