---
name: e0-scale-u1
description: 2026-12-04 E0 = m_e/(q(q-1)) not derivable; needs one choice U-1 (electron weight q(q-1)); PR 11269 merged; labelling card pending
metadata:
  type: project
  modified: 2026-12-04T09:55:49.040Z
---
Thread "Derive the E0 energy scale" (2026-12-04). Issue #11264, PR #11269 MERGED 2026-12-04 09:55Z (branch claude/project-thread-6xx2xe). Files: docs/audits/2026-12-04-e0-scale-{preregistration,derivation}.md, computations/qbeta/e0_scale_readings_probe.py, Lean QOU/Transcendental/Observations/E0PlanckReading.lean (sorry-free). Copies in /mnt/project-files/e0-scale/.
- Result: E0 needs exactly one choice U-1, e_E = q(q-1) (builds on red-team E0ScaleChart, PR 11213).
- q-Planck reading not dimensionally consistent; only energy linear in m_e from c,hbar,G is m_e c_q^2 (42.25 MeV).
- Corpus has two Planck times: q/(q-1)=10.09 (E0) vs sqrt(q)(q-1)=0.116 (gravitational triple).
- Reading: E0/m_e = sum_{k>=2} q^-k, unique convergent single channel (q^-1 of sigma^-1, rewritable powers).
- Owner card pending: A name U-1 as Reading (recommended) / B 4th calibration / C leave. Content edits need a separate PR after the answer. Bean qou-b7w0 in-progress.
See [[markov-integrability-lens]], [[c9-lambda-scale]], [[heat-gap-sweep]].
