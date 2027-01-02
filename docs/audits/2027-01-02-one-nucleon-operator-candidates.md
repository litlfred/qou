# Does the paper already have an operator for one nucleon?

Thread "Derive the 12 in the proton mass formula", 2027-01-02, on the gap found in thread "Derive the selected choices"
(PR #22930, branch `claude/closed-shell-premise-2027-01-02`): the production levels (named choice N43) are assumed,
because the postulates give energies of placed sets of nucleons, not levels of one nucleon. Split agreed with that
thread: this note looks for an operator; it changes no row, page or label. No measured level chose anything. The
magic numbers 2, 8, 20, 28, 50, 82, 126 are the property tested, as in `TotalSpinShellNoGo`.

Lean: `QOU/Nuclear/OneNucleonOperatorCandidates.lean`, no `sorry`, standard axioms. Exact scripts:
`computations/probes/one_nucleon_operator_candidates/` (the order polygon and the integer certificate). The
floating-point scans of the q-oscillator are exploratory and kept outside the repository, in the project files folder
`one-nucleon-operator-2027-01-02/` (`q_oscillator_scan.py`, `q_oscillator_qls_scan.py`, `conf.py`); every number
marked "script" below comes from them, and the Lean carries every other claim.

## Literature

- Raychev, Roussev, Lo Iudice, Terziev, arXiv:nucl-th/9709034 (J. Phys. G 24 (1998), `raychev1998`, already cited in
  `q-deformed-nuclear-models-comparison`): the `u_q(3) ⊃ so_q(3)` oscillator
  `H = ħω₀ ([N]_q q^(N+1) − q(q − q⁻¹)/[2] · C₂(so_q(3)))`, with a separate spin-orbit term `κ [2] L(q)·S(1/q)`.
  Read in full text. To first order in `τ = ln q` it is `N − τ(ℓ(ℓ+1) − N(N+1))`. The authors match the modified
  oscillator with `τ = 0.021948`, a fitted value, and `κ` is a second constant. So the literature operator needs two
  numbers beyond `ħω₀`.
- Already in the paper and settled: a term in the total spin alone fails (`TotalSpinShellNoGo`); equal shell spacing
  fails whatever the `ℓ` and `j` terms (`no_equal_spacing_ladder`); the twist on `J` alone (`C = 2D`) fails
  (`prop:spin-orbit-ladder-ribbon-exclusion`); no braiding eigenvalue, twist or closed trace is the production
  spin-orbit strength (`SmallestMissingPremises`); the FCC hop gives almost no spacing
  (`2026-12-28-ladder-spacing-derivation-criterion.md`).

## Candidates from the paper's structures

| Operator | Eigenvalue on `(N, ℓ, j)` | Multiplicity | Closures |
|---|---|---|---|
| Grading of the quantum plane / jet level, with spin 1/2 | `N` (or `q^N`) | `(N+1)(N+2)` per shell | 2, 8, 20, 40, 70 (the plain oscillator) |
| Product of gradings, twists on `L`, `S`, `J` and the double braiding of `L` and `S` | `q^x`, `x = kN + a ℓ(ℓ+1) + b·2ℓ·s` | `2j + 1` per level | the nuclear seven only if `k ≥ 11` (below) |
| q-oscillator with the paper's q-angular momentum `[ℓ]_q[ℓ+1]_q`, plus a classical spin-orbit term `κ` | `[N]_q q^(N+1) − q(q − q⁻¹)/[2]·[ℓ]_q[ℓ+1]_q − κ ℓ·s` | `2j + 1` | no closure at 126 for `1.055 ≤ q ≤ 1.414`, any `κ` (below) |

**Products of twists and gradings** (`step_ge_eleven`, `closes_eleven`, `closes_comp_strictMono`). Each of these
operators acts on a level by a power of `q`, so their product acts by `q^x`. For real `q > 1` the order of the
eigenvalues is the order of the exponents, whatever `q` is. The exponents put the levels in the order of the seven
closures only if the shell step is `k ≥ 11`, counted in units where every operator acts by an integer power of
`q`; `k = 11` with one inverse double braiding and no orbital twist is the smallest solution. This bounds `k` itself,
not the ratio `k/|b|` (`(81, −1, −9)` also works). The paper's gradings have step 1 (quantum-plane degree) or 2 (the
dilation `Λ = q^(2·grade)`). So a product of the paper's operators gives the ladder only with the eleventh or a
higher power of the grading, and that power is a choice. The count also depends on whether the twists are read in
`q` or in `q^(1/2)`, which is not fixed.

**The q-oscillator** (`osc_no_closure`). The closure at 126 needs `2p_(1/2)` of shell 5 below both `0i_(11/2)`
and `0j_(15/2)`. The first asks for a spin-orbit strength above one bound, the second for one below another. Eliminating
`κ` (a classical `ℓ·s` term) leaves the sign of one polynomial of degree 12 in `p = q²` (`obstruction`), negative for `1.113 ≤ p ≤ 2`
(an integer Bernstein certificate). Numerically the window closes at `q = 1.05479`. The paper's q-angular momentum is
defined at the aether parameter, `q₀ = 1.10998`; `q₀` and `q₀²` lie in the proved range, so at those values no
spin-orbit strength works. Raychev et al. use a q-deformed `L(q)·S(1/q)` term instead; the Lean does not treat
it. A script with their term (`q_oscillator_qls_scan.py`, project files) gives the same outcome numerically: no strength at `q₀` or
`q₀²`.

**Not chosen.** The script finds that at `q = q₀^(1/2) = 1.05356`, just below the edge, a narrow window
`0.166 < κ < 0.183` (script only; `κ` multiplies `ℓ·s`, units of `ħω₀`, ordering only) exists; with the q-deformed
term the script window is `0.074 < κ < 0.085`. Whether the oscillator's `q` is `q₀` or its square root is
the strand-versus-Habiro convention question (`q = v²`). Nothing here decides it, and the closures must not decide
it. Even there, `κ` is a second free number.

## What has to be assumed

1. **The energy unit `ħω`** (already free).
2. **For this operator to give the ladder, a shell step that is not a small power of the paper's gradings.** In
   the product form, the eleventh or a higher power of the grading; in the q-oscillator, an orbit-term deformation
   outside `[1.055, 1.414]` (proved), which excludes the paper's `q₀` and `q₀²`. The edge is near `1.0548`
   numerically; below `1.055` and above `1.414` nothing is proved.
3. **A spin-orbit strength**, independent of the orbit term, as in every literature model. The closures do not fix it
   (`SmallestMissingPremises.strength_window`, and the script windows above).

So the paper's structures give the shape of a one-nucleon operator (oscillator grading, `so_q(3)` Casimir, spin-orbit
from the double braiding) but not its two strengths. Whoever wires one in names those two numbers as choices.
