# Step (1) of `conj:braid-boost-inertial-equivalence`: braid-attached Hecke Dirac data

Bean `qou-2k68`. Owner card 2026-11-30: test all three corpus routes, plus the choice-free Lean facts.
Producer: `hecke_dirac_datum_probe.py`. Witness: `hecke-dirac-datum.witness.json` (exact sympy over
`Q(q, c, w)`; point values at the proton-pinned `q₀`, 80 dps). Lean:
`QOU/Core/HeckeDiracCovarianceObstructions.lean` (sorry-free, standard axioms).

The question: is there a Dirac datum attached to each braid class whose traced square
`A Ω_R² + B Ω_R Ω_H + C Ω_H²` satisfies `B = 0` and `A = −c_q² C`, `c_q = 1/(q − 1)`, for every `q > 1`?

## Choice-free facts (Lean)

| | statement | theorem |
|---|---|---|
| F1 | `c_q = q⁻¹/ℏ_q` is the ratio of the Dirac weights, so `𝒟` is null. Covariance forces `τ(𝒟²) = 0` and makes the clock form `k q⁻² (ω² − 1)` | `tracedSq_dirac_weights_eq_zero`, `tracedSq_clock_eq` |
| F2 | `C = 0` (e.g. `∇ = 0`) plus covariance forces `A = 0` | `reeb_eq_zero_of_horizontal_eq_zero`, `not_covariant_of_nabla_eq_zero` |
| F3 | all `q`-dependence in one coupling `s` entering as `s²` ⇒ covariant at no more than one `q` unless `A₀ = C₀ = 0` | `homogeneous_covariant_two_speeds_trivial` |
| F5 | any Leibniz map kills `1`, so under the evaluation trace `τ f = φ(f 1)` (the holonomy-mass trace) every horizontal part has `C = 0`; with the Stokes square `ι² = L_{ρ(β)}` covariance forces `tr_M(β) = 0`. Moreover `k = −C = 0`: under the evaluation trace every covariant form vanishes identically, for every Reeb part | `covariant_eval_leibniz_degenerate`, `leibniz_map_one`, `reeb_eval_eq_zero_of_leibniz`, `stokes_eval_trace_eq_zero_of_covariant` |
| F4 | einbein elimination gives `−(m t) r`, `k = t²`: only `m √k` is fixed | `einbein_value_of_scaled_cone`, `einbein_value_rescale` |

## Routes (pre-registered predictions in the producer docstring)

| route | datum | verdict | prediction |
|---|---|---|---|
| 2 | `ι² = L_{Δ_ξ}` (JM Reeb Laplacian, central), `∇ = ad_{ρ(β)}` | **not covariant for any tested β, either trace.** `ev`: `C ≡ 0`, `A = Σ y d μ ≠ 0`. `reg`: `A` does not depend on β, `C(1) = 0` | R2a–c hold |
| 3 | `ι² = L_{ρ(β)}` (Stokes), horizontal not given in corpus | covariance requires `C = −(q−1)² A`; the only corpus candidate `ad_{ρ(β)}` does not match (all 9 braids, both traces) | R3b holds. **R3a FALSIFIED** for the `reg` trace: `A_reg(β)` itself vanishes at `q = 1` for β ≠ 1 (classical regular trace of a non-identity permutation is 0), so `C_req` vanishes to order ≥ 3 there, not 2. Holds for `ev` |
| 1 | Bridge A: KZ form, Reeb = Euler field, horizontal = fibres of `t = z₁ − z₂`, convention-D block weights | **excluded at the trivial braid.** `n = 2`: horizontal space is 0-dim, F2. `n = 3`: `B = 2b²K(1/w − 1/(1−w))`, `K = A(½)/3b² > 0` for real `c` (its zeros in `c` need `√(−2q⁴−2)`), so `B = 0` forces `w = ½`; there `A, C ≥ 0` (`C = 24b²q²/(q²+1)²`), so `A = −c_q²C` fails | R1a–c hold |

The corpus shift is `c = ½` (`def:kz-connection-sl2`, residues `s_ij − ½`); the exclusion holds for every
real `c`. A complex `c` could solve the `w = ½` equation only as a `q`-dependent `c(q)`, which would be
selecting the operator to fit and is not done.

## Route 3 after F5

F5 is not specific to route 3: under the evaluation trace with any Leibniz `∇`, the only covariant
traced square is `0` (`k = 0`). So step (1) can only hold under a trace that does not factor through
evaluation at `1`, such as the regular (Casimir) trace that the Stokes bridge itself uses.


Under the evaluation (Markov) trace, route 3 is excluded for **every** Leibniz horizontal part and every
braid with `tr_M(β) ≠ 0` (scope b; invariant: `∇(1) = 0`). Under the regular (Casimir) trace F5 does not
apply. For generic `q`, `H_n(q)` is semisimple, so every derivation is inner (`∇ = ad_X`; Hochschild
`H¹` of a separable algebra vanishes). Covariance then asks for an element `X(β, q)` with
`Tr(ad_X²) = −(q−1)² tr_reg(β)` and `B = 0`. Solving for `X` would select the operator to fit, so it is
not done. The one braid-attached choice in the corpus, `X = ρ(β)`, fails (table above).

## Scope

All three are scope (a) for the datum as defined: each excludes that construction as written, not
every braid-attached datum. The invariants used are F2 (vanishing horizontal part), F3 (single
coupling) and positivity of convention-D weights on squares of real symmetric residues
(`ReebWorldlineSignature`). Step (1) stays OPEN. Step (2) is deferred by the owner (F4: its
statement needs a normalisation of the einbein mass first).
