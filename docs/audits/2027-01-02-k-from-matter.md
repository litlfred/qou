# Can a condition from matter fix the coefficient K of the light term?

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing that derives q
(owner ruling 2026-08-02). Owner, 2027-01-02: "work all options." This is option M.

K is the coefficient of the photon's own (curvature-squared) term. Earlier notes found that no page derives
it (the named choice N76 selects q[9][10] by assumption) — `d4-weight-from-the-two-three-move`, §7. **Scope of the answer below:** it covers the conditions named
in §2 (anomaly, index, level/θ) and the supertrace sums of §3, not every conceivable condition.

## 1. Rules, fixed before the derivation

- **K1. What kind of condition can fix K at all.** Anomaly and index conditions are equations among integers
  (charges, levels, numbers of states). Decide whether any condition of that kind can fix a continuous
  coefficient of a curvature-squared term. Prove as much as possible, for example by showing that K can be
  rescaled continuously without changing any quantity such a condition involves. Separate the topological
  terms (θ, a Chern–Simons level), which such conditions can fix.
- **K2. Supertraces.** For Λ(W ⊕ V) in general degrees d, e (N = d + e letters), with the line charges
  1/d on the letters of V and −1/e on those of W, compute the plain and the graded sums of Q² and Q⁴ over
  the states. Say what a condition "the graded sum vanishes" or "the graded sum equals the light part" would
  fix. Lean where it is algebra.
- **K3.** The premise "strength = constant/B" stays withdrawn. One comparison with a measured number is
  allowed, only after these rules are committed, and only if a number comes out.

## 2. K1: integer conditions cannot fix the curvature-squared coefficient

- **The quantities such conditions involve do not contain K.**
  - An anomaly condition is a polynomial in the charges, such as Σ Q = 0 or Σ Q³ = 0.
  - An index condition counts zero modes. The index of a Dirac operator coupled to a connection depends
    only on the topological class of the connection (Atiyah–Singer), not on the action.
  - A Chern–Simons level, or the period of θ, is fixed by requiring e^{iS} to be invariant under large gauge
    transformations. That involves the quantised integrals ∫c₁ or ∫F∧F.
  None of these contains the coefficient K of ∫F∧⋆F. So the rescaling K ↦ λK, λ > 0, leaves every one of them
  unchanged. **No condition of this kind can fix K.** It can fix the topological coefficients (θ mod 2π, a
  level in ℤ), because those multiply quantised integrals, and ∫F∧⋆F is not quantised.
- **Proof status.** This is a structural argument: each condition's list of ingredients is checked, by
  hand. It covers the conditions named above, not every conceivable condition. A condition that involved
  ∫F∧⋆F itself would have to quantise it, and nothing on the pages does.

## 3. K2: the plain and graded sums over Λ(W ⊕ V)

Script `scripts/k_from_matter_moments_check.py` (exact), samples (d, e) = (1,1), (1,2), (2,2), (2,3), (3,3),
(2,5), (3,4). Lean `QOU/BraidsAndKnots/GradedChargeMoments.lean` (lean-direct, exit 0, no `sorry`).

- **Graded sums vanish at low order, automatically.** **Lean**: A₀ = 0 for one letter or more, A₁ = 0 for
  two or more, A₂ = Σ_S(−1)^{|S|}Q_S² = 0 for three or more, for any charges in any commutative ring.
  Computed: the first non-zero graded moment is at k = N, with value (−1)^N·N!·Π c_i, in every sample. This
  is the expansion of Π_i(1 − e^{t c_i}), each factor being O(t). So the graded sum of Q⁴ also vanishes
  whenever N ≥ 5.
  - So a condition "the graded sum of Q² (or Q⁴) vanishes" **holds for every model with enough letters, and
    fixes nothing**.
  - A condition "the graded sum equals the light part" would need the light part's normalisation, which is
    K itself, so it is circular. For N ≥ 3 the first non-zero graded moment, (−1)^N N!Π c, is of order N
    in the charges, not of order 2, so it cannot pair with the light term F², which is quadratic in the charge.
    (For N = 2 it is of order 2: the table gives graded Q² = −2 at (1, 1).)
- **The plain sum is a definite number, but it is not K.** Σ_S Q_S² = 2^{N−2}(Σc² + (Σc)²) =
  2^{N−2}(1/d + 1/e), since Σc = 0 (Lean `ExteriorChargeTrace` in PR #22803; e.g. 20/3 at (2,3)). This is
  where matter enters the light term in ordinary field theory: vacuum polarisation induces
  K ∝ (Σ Q²)·ln(Λ/μ). The factor in front of each Q² depends on the spin of the state, and a charged W enters
  with the opposite sign, so the plain sum is the coefficient only if all states have the same spin. The logarithm of a ratio of two scales is a continuous number, the same free number
  again. So the plain sum fixes K only up to the one free ratio, and the premise "strength = constant/B"
  stays withdrawn.

## 4. Answer

Option M cannot fix K.
- Integer conditions (anomaly, index, level) fix only topological coefficients. K multiplies an
  unquantised integral, so it can be rescaled without changing any of them (§2).
- The graded (super)trace conditions hold automatically up to order N − 1 and fix nothing (§3, Lean).
- The plain sum 2^{N−2}(1/d + 1/e) enters K only together with a logarithm of a scale ratio, which is
  itself free.
No number comes out, so no comparison with a measured value is made (K3).
