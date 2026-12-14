# Preregistration: a chart that is both a class function and obeys the cut law

Committed before the probe `class_cut_chart_probe.py` is written or run (2026-12-07). Owner request:
preregister a search for a chart that is a braid-class function (like the production centre chart
`E_Z`, N23 closed 2026-12-04) and obeys the cut law `chart_chain` (like the trace chart of
`CentreTraceChart.traceChart_chain`). Production numbers are not changed by this work.

## Setting

Same words, `q0` (`load_q_50dps`), fusion engine (`mtower_fusion_engine`, A = 1), letter lift
`s_g + d = alpha sigma_g + beta sigma_g^-1` (alpha = 1 + d/h, beta = -d/h) and framing `B_k` as
`computations/mtower_colour_fidelity.py` and `chart_as_trace/chart_as_trace_probe.py`. A word is an
element `W` of the braid group algebra; `tau_k(W) = J_k(W)` its colour-k trace. Every chart is
normalised as `Rhat_k(W) = [k+1]^n Q_k(W) / J_k(W)^2`, n the strand count.

All production letters have `d/h` in {0, -1, -1/2} (q-independent), so on the production words the
Kazhdan-Lusztig bar map fixes alpha, beta and the antilinear bar dagger `iota` of the unknowns
ledger (N23 research path) acts as the linear map `sigma -> sigma^-1` on the lifted word.

## Candidates (fixed now; no other chart is scored)

| id | Q_k(W) | dagger | source |
|---|---|---|---|
| Z | `Sum_J [J+1] t_J^2/d_J` | centre average `E_Z` | production |
| h | `J_k(W^+ W)`, `W^+` the reversed word (`sigma -> sigma`) | reversal | `QOU_MTOWER_CHART=herm` |
| sq | `J_k(W W)` | identity (not anti-multiplicative) | hint: `tr(x y)` with `y = x` |
| iota | `J_k(W^* W)`, `W^*` reversed with `sigma <-> sigma^-1` (`beta -> beta^-1` on braids) | group-algebra star = bar dagger on these words | ledger N23 path |
| omega | `J_k(W^w W)`, `W^w` reversed with `sigma -> -sigma^-1` (Hecke sign twist, `s -> h - s`) | Iwahori-Matsumoto twist of reversal | the unique scalar twist that respects `s - s^-1 = h` |
| tr2 | `J_k(W)^2` (charts built from `|tr a|^2` only) | none | hint |

`tr2` gives `Rhat = [k+1]^n` identically (normalised: 1); it is listed so the degenerate solution is
on record and is not computed.

Not candidates: conjugation-averaging over the braid image (infinite; the finite Hecke unit group is
not available at generic q); the Garside super summit set average (ruled backup, 2026-12-04 18:02Z,
P-cell words are not braids); Markov-weighted character sums `Sum_lambda w_lambda chi_lambda(a)
chi_lambda(s a)/d_lambda`, which on these words is exactly Z (the transpose leaves `chi` fixed).

## Criteria and pass bars

All in python-flint arb (360 bits); an identity "holds" when the arb ball of the difference contains 0.

- **(i) class invariance.** For each piece Y in {p, n, G, bond.p, bond.n, bond.G} and each conjugator
  y in {sigma_0, sigma_0^-1, sigma_1, sigma_0 sigma_1^-1}, k = 1..3: `Rhat(y W y^-1) - Rhat(W)`
  contains 0. Pass = every ball contains 0.
- **(ii) cut law.** Chains `x = Y1 . shift(bond.Y2, n1 - 1)` (the two-nucleon word, one shared
  strand) for (Y1, Y2) in {(p, n), (n, p), (G, G)}, k = 1..3:
  `[k+1] Rhat(x) - Rhat(Y1) Rhat(bond.Y2)` contains 0 (`chart_chain_normalised`, one interface).
  Pass = every ball contains 0.
- **(iii) idle strand.** `Rhat(spect.Y) - Rhat(Y)` contains 0 for Y in {p, n, G}, k = 1..6.
- **(iv) reported, not gated.** Dimensionless bindings B(2H, 3H, 3He, 4He; cells P and G) at K = 6,
  assembled exactly as the chart-as-trace probe does, for every candidate whose x = 1/Rhat lies in
  the slot-function domain on all pieces; otherwise the failing (piece, k) are listed.
- **Non-degeneracy (gated with (i)-(iii)).** N1: Rhat is not constant over the pieces. N2: Rhat > 0
  for every piece and k = 1..6 (so x = 1/Rhat exists). N3 (reported): Rhat >= 1 (x in (0, 1]).
- **(v) operator vs word (reported).** Whether Q depends only on the operator rho_k(W): at colour 1,
  n = 3, add to W = sigma_1 the element r = (sigma_0 - l1/B)(sigma_0 - l2/B) with rho_1(B sigma_0)
  eigenvalues l1, l2, so rho_1(phi_B r) = 0; report `Q(W + r) - Q(W)`.

A chart answers the owner's question iff it passes (i), (ii), (iii), N1 and N2.

## Predictions (fixed before the run)

- Z: (i) pass; (ii) fail; (iii) fail. (N23 closed; B1/B5.)
- h: (i) fail (58-84 % moves, chart-as-trace probe); (ii), (iii) pass; N1-N3 pass.
- sq: (i) pass (`tr(y a a y^-1) = tr(a a)`); (ii) fail (the identity is not anti-multiplicative, so
  the sandwich lemma `chain_paired_tr` does not apply); (iii) pass; no prediction for N2.
- iota: (i), (ii), (iii) pass (`iota(y) y = 1` for every braid; anti-multiplicative and window
  preserving); N2 no prediction; N3 fail (already known: ledger shadow, `Rhat(bond.G, k = 5) = 0.45`).
- omega: (i), (ii), (iii) pass; `Q_omega(W) = (-1)^m Q_iota(W)` for a word of m letters, so N2 fails
  on every odd-length piece (p and n have 11 letters).
- (v): `Q(W + r) != Q(W)` for iota and omega: both are functions of the word in the braid group
  algebra, not of the colour-1 operator.

## Lean (stated before the run)

A no-go is the expected outcome: no chart `tr(s(a) a)/tr(a)^2` with s an anti-multiplicative,
trace-compatible, involutive map on the operator algebra and a faithful (anisotropic) paired form is
invariant under conjugation by a Hecke generator acting non-scalarly on some block. The proof route:
invariance under `Ad_g` <=> `s(g) g` central; on a block where g is not scalar the quadratic relation
forces `s(g) g = -1` there; then `(g + q^-1) P` is isotropic. Class-invariant paired charts exist
(any s with `s(g) g` central, e.g. iota, omega), have the cut law, and on a single braid reduce to
`zeta^e tr(1)/tr(beta)^2`, a `|tr|^2` chart.

## Arithmetic

python-flint arb at 360 bits, mpmath at 90 digits via `set_compute_dps`; no floating point, no
fitting, no measured value.
