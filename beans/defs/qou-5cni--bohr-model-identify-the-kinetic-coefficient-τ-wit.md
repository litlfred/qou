---
# qou-5cni
$schema: bean/1.0.0
title: 'Bohr model: identify the kinetic coefficient τ with the quantum-pressure coefficient (2mτ = ħ²)'
status: completed
type: task
created_at: 2026-12-15T13:37:08Z
updated_at: 2026-12-31T16:25:00Z
parent: qou-ktne
targets:
    - 'conj:bohr-model-closure'
    - 'cor:bohr-kinetic-scale-from-dirac'
---

Gap (ii) of conj:bohr-model-closure. Show that the degree −2 coefficient τ of the Bohr scale balance is ħ ν_q with ν_q = ħ/(2m) the quantum-pressure coefficient (qou-0nqs), i.e. 2mτ = ħ², the field kinetic of BohrScaleHypotheses (QOU.Observations.BohrModel). No fitting.

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-21 — derived from the Dirac operator (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
Draft PR #16848 (issue #16847; stacked on #14740 and #14797): `QOU.Observations.BohrKineticScale.kinetic_scale_of_dirac` gives 2mτ = ħ² from the leading Pauli term uT² with u(2mc²) = 1 (cor:bohr-kinetic-scale-from-dirac). The kinetic field of BohrScaleHypotheses is no longer an input. Left: the Dirac mass of the bound particle is m_e. Owner card 2026-12-21 "Revive 14740, then derive τ".

## 2026-12-31 — Verified Closed

Merged PR `#16848` (2026-12-21, "Bohr kinetic scale 2mτ = ħ² from the Dirac operator") proved `QOU.Observations.BohrKineticScale.kinetic_scale_of_dirac` (`cor:bohr-kinetic-scale-from-dirac`), and `folio/meqou-empirics/predicted-spectra/bohr-model-closure.md` on `origin/main` (`3e204429f3da`) explicitly records: "Item (3) holds ... 2mτ = ħ² ... so m = m_e. The conjectural part is (1), (2) and (4)."
