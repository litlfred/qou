# N51 / N54 adoption on the raw-Thomas spectrum: results (2026-12-22)

Scored against `PREREGISTRATION-2026-12-22-raw-thomas.md` (commit 54bf845a2c8), after the producer
change in `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`. Baseline: a rerun
of main's producer (2ac0bf91411) in the same container.

| | prediction | result | verdict |
|---|---|---|---|
| P1 | BCS residuals < 1e-90, six emitters | at most 1.2e-97 | pass |
| P2 | C − 2D > 0 | C − 2D = 0.022475 (units of ħω₀) | pass |
| P3 | ²¹⁰Po: 0.05 < s_bcs < 0.5, abs dex below 0.509 | s_bcs = 0.1545, dex +0.019 | pass |
| P4 | headline arm_4 medians unchanged | identical to the baseline rerun on every key except the two WKB summaries | pass (see note) |
| P5 | median abs dex between 1.0 and 1.348 | 0.842 | **fail** (below the lower bound) |

Derived gaps at ²¹⁰Po: protons 9(C − 2D)ħω₀ = 1.471 MeV (hole 1h11/2 at −3.897 MeV), neutrons
11(C − 2D)ħω₀ = 1.798 MeV (hole 3p1/2 at −2.559 MeV).

Six-emitter dex (arm_4, before → after): ²¹⁰Po +0.509 → +0.019, ²¹²Po +0.009 → −0.129,
²¹⁴Po +0.033 → −0.066, ²²²Rn −2.186 → −1.556, ²²⁶Ra −2.528 → −2.317, ²³⁸U −2.241 → −2.183.
Median abs dex 1.348 → 0.842, mean 1.251 → 1.045.

**Why P5 failed.** I predicted that ²²²Rn, ²²⁶Ra and ²³⁸U would not move. They do, because with
the closure's hole level in each set the neutron count passed to the BCS solver changes for every
parent, not only N = 126. ²²²Rn moves most (+0.63 dex). The prediction was wrong; the rule was not
tuned after the run.

**Note on P4.** Against the witness committed on main, five arm_4 keys (binding and rest-mass means,
the 150 ≤ A ≤ 209 Q_α median, the Pb N = 108–122 Q_α median) differ at 1e-13 to 1e-16 relative. A
rerun of main's own, unchanged producer shows the same differences, so they are already on main and
not caused by this change. A relative drift of 1e-13 suggests a binary64 step somewhere upstream;
it is reported, not fixed here.

Headline numbers (binding, rest mass, Q_β, Q_α medians) do not move. Only the α half-life check
reads these levels.
