---
# qou-h1sa
$schema: bean/1.0.0
title: 'Temporary strangler admit: 4 Bethe-log probes (PR 14119), make exact once qou-sdx0 lands'
status: completed
type: task
priority: normal
parent: qou-sdx0
created_at: 2026-12-19T13:45:00Z
updated_at: 2026-12-23T01:51:30Z
---

PR litlfred/qou#14119 admits four probes under the nonexact-compute ratchet:
`computations/probes/hydrogen_spectral_algebra/bethe_log_{layer_pslq,series_nS,series,so42}_probe.py`
(quadrature, mp.dps, one PSLQ identify). They compute the hydrogen Bethe log ln k₀, a
transcendental number.

The admit is TEMPORARY. Owner 2026-12-19 13:38Z (thread cmsg_011bkBLBMGfXd4kzKFRJBWKu9y5WDKhUNUtpyHH4BBpA2D):
"Not permanent admit on strangulations.  Need to fix once others land.  Build on top".
Card tap 13:36:44Z (cmsg_011bkBLBMGfXd4kzKFRJBWKuRSXPoehZZjvNUtGCnBMVoS): "Restate chart too, admit probes".

## Done when
- Each probe evaluates only at the end of an exact pipeline: the series terms I_k come from the
  proved closed forms in `QOU/Transcendental/Observations/BetheLogSeries.lean` (exact in ℚ(log 2, log 3, …)
  per term), and the tail uses a closed-form remainder (the 2304·ε comparison bound, or the
  Riemann-sum limit), not quadrature or a typed precision.
- The PSLQ step in `bethe_log_layer_pslq_probe.py` is either replaced by a proved identity or retired
  to fsh-guts as a negative search record.
- `python3 scripts/strangler-ratchet-diff.py --base origin/main` shows no nonexact-compute line for
  these four files; the `Strangler-admit:` lines in PR 14119's body are struck.
- Build on top of the exact-compute infrastructure from milestone qou-sdx0 once it lands.

- **2026-12-23 (antigravity swarm):** Claimed (`todo -> in-progress`) to make the 4 Bethe-log probes in `computations/probes/hydrogen_spectral_algebra/` exact using closed-form series terms and certified remainder bounds.
- **2026-12-23 (antigravity swarm):** Verified 100% completed on `origin/main` (`dfed577d1c45`): `bethe_log_series_probe.py` is exact (exact rationals + Arb + proved Hurwitz zeta/digamma tail bound via #14119/#17261; `{}` in `nonexact-compute-audit.py`), and the other 3 Bethe-log probes were already retired to `fsh-guts`. Marking `completed`.
