# Neutrino and heavy-quark scales: what the threshold ladder can and cannot show (S7, S8)

Beans `qou-qydm` (neutrino masses), `qou-b1k4` (m_b, m_t). Two preregistered probes, both committed
before their first run:

- `docs/preregistrations/2026-12-13-neutrino-seesaw-exponent-sensitivity.md`, probe
  `computations/probes/sm_closure/neutrino_seesaw_exponent_sensitivity_probe.py`.
- `docs/preregistrations/2026-12-13-scale-ladder-coverage.md`, probe
  `computations/probes/sm_closure/scale_ladder_coverage_probe.py`, Lean
  `QOU/StandardModel/ScaleLadderCoverage.lean`.

Scope-(a) diagnostics plus one scope-(b) covering lemma about ladders, which is pure mathematics.
Nothing is wired, no status changes, no exponent is chosen. Measured values appear only as comparison
columns, read from the committed witnesses' own recorded comparison fields.

## Literature

The ladder question is the look-elsewhere effect (trials factor): the chance that the best of N
candidates lands within a window grows with N, so the best match must be judged against the number of
candidates (Gross and Vitells, Eur. Phys. J. C 70 (2010) 525). The seesaw formula is Type-I
(Minkowski 1977; Mohapatra and Senjanovic 1980, cited in the block). Nothing here is new physics; the
new content is the covering lemma in this corpus's ring-first form and the measurement of the menus.

## Result 1 (Lean, sorry-free): a ladder always lands somewhere near

`ScaleLadderCoverage.ladder_covers`: if consecutive rungs of a nonnegative ladder differ by at most a
factor `W²`, every target between the first and the last rung lies within a factor `W` of some rung.
`geometric_ladder_covers` is the case `f k = a r^k`, `1 ≤ W² r`. Stated over an ordered commutative ring
without division ("within a factor `W`" is `x ≤ W t ∧ t ≤ W x`). `lean -DautoImplicit=false` exit 0;
`#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`.

At the proton `q0` the Sweedler step `1/(q0² − 1)` is 4.309, so the single-step ladder
`M_Z (q0² − 1)^(−k)` covers every target in its span to within a factor 2.08, and the even-step
ladder to within a factor 4.31 (P2 held). So "some `k` lands within a factor 2" is guaranteed for
every neutrino or heavy-quark scale, and is no evidence for any `k`.

## Result 2: where `k = 14` comes from

- It is one of four `M_R` candidates in `weinberg_two_stage_chiral_threshold_probe.py` (first commit
  bb585ff3c4, 2026-12-09 06:09Z), labelled "NeutrinoUnknotSweedlerMassLift 7-hop k = 14 exponent".
  That Lean file contains only `k = 8` and `k = 12`. So the label points at a file that does not hold
  the exponent; the nearest earlier source is the `sm8w` neutrino probe, whose Family A swept
  `k ∈ {8, 10, 12, 14, 16}` on a different formula (`m_e (q0² − 1)^k`). The reason for 14 is not recorded.
- The two-stage probe evaluates 96 cells (4 `M_R` × 5 `M_U` × scalar content × `N_H`). The quoted cell
  `(k = 14, Λ_EWB, triplet, N_H = 2)` is the best of the 96 against `sin² θ_W(M_Z)`: 336 ppm. Of the 96,
  1 is within 0.1 %, 11 within 0.5 %, 16 within 1 %. A flat density over the occupied range predicts a
  best-of-96 distance of 545 ppm. The observed best is ordinary for a best-of-96 search (P3 held).
  So `k = 14` is selected against `sin² θ_W`, not derived.
- The seesaw (first commit 092a8a177b, 07:56Z the same day) then "locks" `M_R` to that cell and calls it
  zero tuning to neutrino data, which is true only of the seesaw step.
- Independently confirmed by the weak-mixing thread (PR 14065, bean `qou-mr0u`); PR 13905 shows the
  `(M_R, M_U)` pair is unstable when the scales are solved freely.

## Result 3: given `k = 14`, the neutrino scale is one comparison per arm

| Arm | `m_D3` | step | `√Δm²31` dev. | `Δm²21/Δm²31` dev. |
|---|---|---|---|---|
| S1 (quoted) | `√q0 · m_τ(q0)` | `4 h0²` | +0.80 % | +2.55 % |
| S2 | `m_τ(q0)` | `4 h0²` | −9.18 % | +2.55 % |
| S3 | `√q0 · m_τ(q0)` | `3 m_μ/m_τ` | +0.80 % | +6.76 % |
| S4 (control, `k = 12`) | `m_τ(q0)` | `4 h0²` | +1587 % | +2.55 % |
| S5 (`Λ_EWB/[3]`) | `g_U`-locked | `4 h0²` | +51.6 % | +2.55 % |

Across even `k` only `k = 14` lands within a factor 3, and among `c h0²` with `c = 1..8` only `c = 4`
lands within 5 % (predecessor probe, P1 and P2 held). These do NOT make the neutrino number a
prediction by themselves, for three reasons: the exponent was chosen against `sin² θ_W` from an
unexplained menu; the quoted arm is the better of two Dirac locks (`√q0` framing or bare); and `c = 4`
is one of several hierarchy steps.

What would make it informative: if `k = 14` is in fact independent of neutrino data, a single fixed rung
landing within 0.8 % of the target has a chance of about 0.55 % per arm under a log-flat prior across
one rung spacing (`2 ln 1.00803 / ln 18.57`), about 1.1 % for two arms. That is small enough to be
worth a structural attempt at "7 hops", but it rests on an independence that the provenance cannot
confirm. This is a judgement, not a finding.

## Heavy quarks (S8)

The heavy-quark comparison brackets `m_b, m_c, m_s` between the `k = 6` and `k = 8` Sweedler thresholds,
and the top pole mass at `k = 14`. By Result 1, a bracket between two rungs of a ladder whose output
moves monotonically across the target is automatic. So the bracket is not evidence; only the single
`k = 14` top value is a comparison, and it inherits the provenance of `k = 14` above. Bean `qou-b1k4`'s
"no carrier for t" stands in the sense that matters: no braid carrier assigns the top a mass.

## Status of beans after this

- `qou-qydm`: the carrier repair exists (framed `σ₁` / `σ₁⁻¹`, `QWalkNeutrinoStabilisation`), and a
  conditional seesaw exists. Neither the exponent nor the step is derived. Stays open.
- `qou-b1k4`: stays open; the top comparison is conditional on the same `k = 14`.

## Not done

Deriving `k = 14` (or any `k`) and the step `4 h0²` from the braid structure. That is the next attempt.
The predecessor probe was rewritten to read `M_Z(q0)`, `m_τ(q0)` and the comparison values from the
seesaw witness, and to stamp `q0`, after the precision gate flagged hardcoded values (deviation from its
preregistration: it named the measured `m_τ`; the paper's arm uses `m_τ(q0)`; they differ by 0.002 %).
