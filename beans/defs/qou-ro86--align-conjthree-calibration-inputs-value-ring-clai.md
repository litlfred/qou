---
# qou-ro86
$schema: bean/1.0.0
title: Align conj:three-calibration-inputs value-ring claim (Z[q_0^{+-1/2}] vs Q(q_0) and periods) in prose and ThreeCalibrationInputs.lean
status: in-progress
type: bug
priority: normal
tags:
    - qa-drain
    - stabilization
    - needs-owner-decision
created_at: 2026-12-30T03:58:36Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---

Live root-cause finding from Wave-7 `qsb4` adversarial-review triage on `origin/main` @ `0eccf6c1084` (`1` latest-wins `da-non-sequitur` fail on `folio/quantum-observable-universe/mass-theory/three-calibration-inputs-proof`, recorded `2026-12-23T17:25:38Z`).

## Evidence on `origin/main` @ `0eccf6c1084`
1. **Statement & Lean carrier assert Laurent polynomials in $q_0^{1/2}$:**
   - `folio/quantum-observable-universe/mass-theory/three-calibration-inputs.md:119-121` states that every predicted observable takes the form $m_e^{\alpha(\mathcal{O})} \cdot \hat{\mathcal{O}}(q_0)$ with $\hat{\mathcal{O}}(q_0) \in \mathbb{Z}[q_0^{1/2}, q_0^{-1/2}]$.
   - `folio/quantum-observable-universe/lean/MathlibContrib/LowDimTopology/ThreeCalibrationInputs.lean:48-68` (`ThreeCalibrationFactorisation.factorises`) encodes the dimensionless factor strictly via `halfLaurentEval sqrt_q0 k P` ($P \in \mathbb{Z}[t]$ shifted by $q_0^{-k/2}$, i.e. $\mathbb{Z}[q_0^{\pm 1/2}]$).
2. **Proof sketch & downstream observables exit $\mathbb{Z}[q_0^{\pm 1/2}]$:**
   - Lines `137-139` of the *same* block (`three-calibration-inputs.md`) and `three-calibration-inputs-proof.md` invoke $\mathfrak{E}_0 = m_e / (q_0(q_0 - 1)) \in m_e^1 \cdot \mathbb{Q}(q_0)$; $(q_0 - 1)^{-1}$, $[k]_{q_0}^{-1}$, and $(q_0^2 + 1)^{-1}$ do not lie in $\mathbb{Z}[q_0^{\pm 1/2}]$ for transcendental/generic $q_0$.
   - Likewise, the Archimedean volume/period observables cited across `mass-archimedean-realisation` and `appendix-standard-model` use $8G = 8\,\mathrm{Cl}_2(\pi/2)$, $\mathrm{Vol}(4_1)$, and $\pi$, which lie in a period extension over $\mathbb{Q}(q_0^{1/2})$ rather than $\mathbb{Z}[q_0^{\pm 1/2}]$.

## Scope & Sequencing (Owner-Gated, Post-`#21664`)
- **Requires owner value-ring choice** (and edits `folio/`, so queued behind PR `#21664`):
  - **Option A:** Widen the dimensionless value ring in `conj:three-calibration-inputs`, `prf:three-calibration-inputs-sketch`, and `ThreeCalibrationFactorisation` from $\mathbb{Z}[q_0^{\pm 1/2}]$ to $\mathbb{Q}(q_0^{1/2})$ for rational $q$-number/Hecke observables and explicitly state the closed transcendental period generators ($\pi, G, \mathrm{Vol}(4_1), \mathrm{Li}_s(q_0^{-m})$) for Archimedean sector evaluations, keeping zero extra fitted parameters beyond $(\mathrm{Cal}_e, \mathrm{Cal}_q, \mathrm{Cal}_\pi)$.
  - **Option B:** Scope `conj:three-calibration-inputs` strictly to cleared-denominator Hecke/Laurent polynomial invariants (where $(q_0 - 1)^r [k]_{q_0}^s \hat{\mathcal{O}}(q_0) \in \mathbb{Z}[q_0^{\pm 1/2}]$) and separate the rational/period readout into a companion statement.
- Cross-references: `qsb4`, `qou-tm3c`.

Claimed by Swarm-1 (2026-12-31 15:29Z)
