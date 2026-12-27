# Which q-correction does the quartet's half-bond carry? Criterion first (bean qou-h1e0)

Date 2026-12-27. Coordinator's brief (06:49Z), after Carl's "Keep draining". This section is committed BEFORE any
comparison of the two candidates; the comparison below it was written afterwards.

## The two candidates (both ½ at q = 1)
- (A) `QuartetLoopHalf`: increment Δ = 2/[2] − 2/[2]² of the closed cup–cap loop, with (q² + 1)²(1 − 2Δ) = (q − 1)⁴;
  shares are normalised Markov traces over all of V ⊗ V.
- (B) `QuartetBondSumHalf`: the six bonds on the four-strand vacuum module have values 3d ± (q − q⁻¹)², share
  ½ ± (q − q⁻¹)²/(6d).

## Criterion (fixed now)
K1. **Closed-braid invariance.** The cell energy of a closed quartet is a value in End(𝟙) (`QuartetSingletClosure`:
only k = 4 reaches End(𝟙)). So the share must be a linear functional of the bond sum on the vacuum module that is
unchanged when the strands are braided (conjugation by σᵢ), normalised so that every pair at a full bond gives 1.
K2. **Crossing independence.** The bond sum must not depend on the choice of crossings used to carry a bond past a
strand (over vs under vs mixed).
K3. **Bar symmetry.** q ↔ q⁻¹ must leave the share unchanged.
A candidate is selected only if it meets K1–K3. If none or several do, that is the result.

## Comparison (written after the criterion was committed in 17db60c59b)
Disclosure: two numbers below (that the bond sum does not commute with σᵢ, and that its trace is 6d) were seen in a
sympy check a few minutes before the criterion was written down. The criterion was not changed after the Lean.

Lean `QOU/Nuclear/QuartetCellShareInvariant.lean` (no sorry, pairs over a commutative ring, strangler-clean):
- `not_braid_invariant`: braiding by σ₁ moves an entry of the bond sum by −q(q − q⁻¹)². So (B)'s two values
  3d ± (q − q⁻¹)² depend on how the strands are braided: (B)'s q-correction **fails K1**.
- `tau_bondSum`, `tau_conj_e1`, `tau_conj_e2`, `share_half`: the trace on the vacuum module is 6d before and after
  braiding, and twice it is the trace of six full bonds. The braid-invariant share is **exactly ½ at every q**.
  It meets K1, K2 (the trace is the same for over and under; a mixed crossing changes the sum but not at q = 1, and the
  sympy check gives the same trace 6d for it) and K3 (no q at all).
- (A)'s Δ is a normalised Markov trace over all of V ⊗ V, not a functional on the four-strand vacuum module, so K1
  does not apply to it as stated; on the vacuum module, where the closed quartet lives, the invariant value is ½.

## Result
On main's own statement that the closed quartet lives in End(𝟙), the half-bond share carries **no q-correction**:
it is ½ exactly. (B)'s ±(q − q⁻¹)² is not an invariant; (A)'s (q − 1)⁴ correction belongs to the open two-strand
trace, not to the closed cell. If the cell term is ever re-scored, the share to use is ½ with no q-dependence, which is
what production's Conditional rows QL-H / QL-L2 already use at q₀ only through Δ: switching them to exactly ½ is a
compute change and needs Carl's tap. Nothing is wired here.
