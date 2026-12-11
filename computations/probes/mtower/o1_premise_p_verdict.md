# O1 — premise P: derivable from def:mass-identity, or assumed? (F9, 2026-11-30)

Pre-registered with the M_tower lead before any compute. P = bar covariance (q ↦ q⁻¹, σ ↦ σ⁻¹) of the
tower functional M(W) = Σ_k w_k f(x_k(W)) of def:mass-tower-colour-fidelity.

## Verdict
P splits into three ingredients. Two are DERIVED from the Markov trace of def:mass-identity; the third is an
independent ASSUMPTION. Hence P(M) ⇔ P(f).

| ingredient | verdict | evidence |
|---|---|---|
| τ_D bar-covariant, τ(W̄) = bar τ(W) | DERIVED (convention D only) | corpus `zD_full_bar_covariant` (bar z_D = z_D − h, the σ⁻¹ Markov step; convention C fails it); induction over the normal form (`bar_markov_step`); exact on all 340 signed H₃ words of length ≤ 4 (probe) |
| x_k = 1/R̂_k bar-covariant, R̂_k(W̄)(q) = R̂_k(W)(q⁻¹) | DERIVED | k = 1: exact on all 340 words, for both dagger conventions (σ† = σ and σ† = σ⁻¹). General k: the TL generator e = q − σ is bar-invariant (`bar_tl_generator`), so the Jones–Wenzl projectors (unique idempotents with e_i P = 0) are bar-invariant (P₂: `bar_P2`), and [k+1], [2] are symmetric; the colour states inherit τ's covariance. The general-k step is a uniqueness argument in prose, not Lean |
| w_k = [k+1]/[2]^k bar-invariant | DERIVED (by construction) | symmetric q-integers |
| slot functional f bar-covariant (symmetric [n]_q, Verma weight λ = −ρ) | ASSUMED, not derivable from the def as it stands | def:mass-identity is linear in ϱ and explicitly log-free ("No norm, absolute value or logarithm is applied"), so it constrains no nonlinear f. The Verma family f_λ, coefficients q^{(n−1)(λ+1)}/(n[n]_q) (`verma_coeff`), satisfies every def-derived constraint for every λ; bar covariance alone selects λ = −1 (`bar_selects_rho`, F10c). So P on f is an extra premise until the tower functional itself is derived from the def (conj:mtower-verma-origin) |

Caveat: bar covariance of f is coefficientwise (formal in x). The convergent product form h Σ_m ln(1 + x q^{−(2m+1)})
exists only for q > 1; "f at q⁻¹" is the formal series, not the analytic product.

Consequence for the paper (proposal only; no paper change without a card): prop:mtower-radial-trace-log's premise P can
be sharpened to "P_f: the slot functional is bar covariant". The ratio and weight halves of P are theorems of the
Markov trace at convention D.

## Files
- probe `computations/probes/mtower/o1_premise_p_probe.py` (+ `.out.txt`), exact sympy.
- Lean `folio/quantum-observable-universe/lean/QOU/MassTheory/MTower/BarCovariance.lean`: `bar_tl_generator`, `bar_markov_step`
  (bookkeeping; the content is the corpus `zD_full_bar_covariant`), `bar_P2`. lean-direct exit 0; no sorry; axioms ⊆ {propext, Quot.sound}.
