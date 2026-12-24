---
name: electron-mass-origin
description: 2026-12-04 electron mass origin research: issue 11297, PR 11298; reverse-argument target tau_e W_e = 1/(2q^2)
metadata:
  type: project
---
Thread "Research where electron mass comes from" (2026-12-04). Issue #11297, PR #11298 MERGED 2026-12-04 15:17Z (branch claude/project-thread-obrcnn), audit docs/audits/2026-12-04-electron-mass-origin.md, probe computations/probes/electron_mass_origin_probe.py; copies in /mnt/project-files/electron-mass-origin/.
- m_e is CAL-1 everywhere; no electron-Higgs vertex or y_e in corpus; R∞ rows are dependent (−2× α error); CODATA computes m_e(kg) from R∞ and α, so R∞ row tests only α.
- P1 y_e on corpus v = 2.935028e-6 (+29.37 ppb, Reading, dependent). P2 hierarchy m_e/M_Pl unreachable (≥23 orders); P3 needs 51.53 e-folds. P5 calibrating on R∞: −0.730/−0.044 ppb (same α test).
- Owner asked to "run the argument the other way": reversal is a calibration swap, not a derivation. It locates mass as inverse localisation stiffness τ in prop:rydberg-scale-balance; target with no data: τ_e·W_e = 1/(2q²) (ħ_q c_q = 1/q). Proposed as qou-2k68 route 3; not started.
- Owner "Try W_e approach" done (commit c29fd26fa): Lean QOU/Observations/ElectronInertiaBalance.lean sorry-free. Coefficient renamed L (τ_e = electron trace in E₀ thread). Proved L·W=1/(2q²); U-1 and T5 (h z_D²) exclude L regular at q=1; U-2 forces L=(q²+1)²/(2q⁵(q⁴+1)), L(1)=1, not a single z_D Markov trace. W_e choice stays owner (PR 11276).
- "try" round (55636c8f1, audit §5b): exact scan 0/18 single traces tr_D(e^k) give L; chi_(2,1)(e)=0 so tr_D(e)=q³y_(3); U-2 L=1/(2q⁵y_(3)) is a restatement. Closing needs a kinetic/stiffness functional (qou-2k68). Merge thread told PR complete.
- Lean in this sandbox: elan 403s; GitHub release tarball works (zstandard via pip), cache branch cat/folio-assistant-sci/lake-cache/qou-v4-24-0 restore + scripts/lean-direct-env.sh.
- Magnon try (f36ab3448, §5c): TL one-magnon curvature L=1, q-independent; fails all W. Scope (a).
- m_τ/m_e flag RESOLVED: Derived per 2026-12-01 Q1-B rulings (owner-rulings row 557), postdating the tau audit.
- Koide: arxiv.org refused by sandbox network (Bash curl 000); added refs koide2005challenge, koide2018flasy, sumino2009family via WebFetch reading (3ac494540). All leave absolute scale free.
See [[e0-scale-u1]], [[c9-lambda-scale]].
- 2026-12-05 later thread "Close mass accuracy gaps" (PR 12043, issue 12042): status audit docs/audits/2026-12-05-mass-accuracy-gap-status.md; probes electron_thermal_state, electron_thermal_hn, electron_ground_state (preregistered): thermal H3/H4, content on all strands, ground state all fail ratio-tracks-target-across-q. State-based routes to qou-2k68 closed negative (scope a). m_s/m̂ left open by user.
