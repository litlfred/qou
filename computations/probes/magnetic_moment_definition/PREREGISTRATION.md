# Pre-registration: a magnetic-moment definition, and what it can test

Written 2026-12-03 before `magnetic_moment_definition_probe.py` was run.
Thread: "Define magnetic moments, find accuracy gaps". Companion to PR #10904 and
PR #10937 (bean `qou-jbnv`), which compute the q-CG proton state.

## Corpus state (searched before writing)

- `ACCURACY.md`: no magnetic-moment row (lepton g-2, mu_p, mu_n, mu_d, mu_p/mu_n).
- `folio/`: the only hits are prose. `precision-tests-intro.md` item 3 promises
  "the electron-muon anomalous magnetic moment ... at q_0" and no block delivers it.
  `lepton-discrepancies.md` is a qualitative remark. No Lean declaration defines a
  magnetic moment.
- `computations/`: `mu_p/mu_n = 3/2` appears only as a classical SU(6) input
  (`the_twist_is_absent_where_it_is_needed_probe.py`,
  `nuclear_jackson_mirror_and_a4_gs/PREREGISTRATION.md`). PR #10937 Test 3 computes
  `mu_p/mu_n = (1 + 3G)/(1 - 3G)` on the spin-up q-CG proton.

## The definition being tested

Constituent (one-body) magnetic moment on the nucleon spin-flavour state `v`
(spin `m_s = +1/2`, the standard convention `mu = <j, j| mu_z |j, j>`):

    M = sum_i e_i sigma_z^(i),   e_i = 1/6 + tau_3^(i)/2,
    mu(v) = <v, M v> / <v, v>   (units: the constituent magneton, left open).

With `S = <sum_i sigma_z^(i)> = 1` (exact: `Delta(H)` eigenvalue on spin-up) and
`G = <sum_i sigma_z^(i) tau_3^(i)>`, this gives
`mu_p = 1/6 + G/2`, `mu_n = 1/6 - G/2` (isospin flip of the same state), and the
ratio `r(G) = (1 + 3G)/(1 - 3G)`. The ratio is dimensionless, so no absolute mass
enters it.

The same `G` enters the axial coupling: main's row is
`g_A = G * [3]_q/[2]_q^2` at `G = 5/3`; #10904 uses the q-CG `G = 3 - 4/[3]_q`.

## Predictions (written now)

1. `G` required by the measured ratio, `G_mu = (1 + r)/(3 (r - 1))` with
   `r = mu_p/mu_n` (CODATA 2022), is about `1.783`.
2. `G` required by the measured `g_A`, `G_A = g_A / ([3]_q0/[2]_q0^2)`, is about `1.694`.
3. Therefore no single `G` closes both rows with this operator: the two
   requirements differ by about 5 %. A magnetic-moment definition of this
   constituent form cannot close the `g_A` gap; it *tests* the shared `G` and
   should fail at the few-percent level. I expect: classical `G = 5/3` gives
   `+2.75 %` on the ratio; q-CG `G(q0)` gives about `+2.26 %`.
4. The absolute `mu_p` needs a constituent magneton `m_p/m_q`. With `m_q = m_p/3`
   (classical) `mu_p = 3 mu_N` (about `+7 %`). No QOU value of `m_p/m_q` exists;
   this is recorded as open, not computed.
5. Lepton `a_e`: at leading order `delta a_e / a_e = delta alpha / alpha`. With the
   Form C alpha row (`-0.024 ppb` on `alpha^{-1}`, i.e. `+0.024 ppb` on alpha) the
   QED-series `a_e` moves by about `+0.024 ppb`, inside the `0.11 ppb` experimental
   error. This is not an independent test: CODATA's alpha is itself largely
   extracted from `a_e`. Recorded as a dependent check, not a row.

## Rules

- `mpmath`, 50 dps, proton-pinned `q0 = 1.1099785827513808`, symmetric `[n]_q`.
- Measured values enter only at the comparison. No `G`, operator or scale is chosen
  by residual. Every result is recorded whichever way it goes.
