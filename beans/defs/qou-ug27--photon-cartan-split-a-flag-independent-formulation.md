---
# qou-ug27
$schema: bean/1.0.0
title: 'Photon Cartan split: a flag-independent formulation (the k+p split depends on the GT flag)'
status: completed
type: task
created_at: 2026-11-30T23:13:05Z
updated_at: 2026-12-22T11:00:00Z
parent: qou-mfx2
---

Owner directive 2026-11-30: 'acknowledge inconsistencies or open questions where appropriate in the text. And make sure they are also work items.' Front F9 open-flags sweep. Block: prop:photon-cartan-split (PR #10535). The split is the eigenspace decomposition of Ad diag(1,-1), the Gelfand-Tsetlin flag; only traces, determinants and the pair invariant of (sigma_0, V) are flag-independent (offdiag_product_traces). Task: state the split invariantly (e.g. via the H_2 subalgebra and its commutant) or show which content is flag-free.

## 2026-12-15 — reconciled and narrowed (milestone drain round 2, theme T3 option A, manager call; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Settled on main: The flag dependence is recorded in the block's authorNote (4612258df9).
Still open: A flag-independent formulation of the photon Cartan split.

## 2026-12-22 — claimed (drain round 4, photon polarization cluster; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

- 2026-12-22: flag-free formulation proved in Lean, `QOU/MassTheory/PhotonCartanSplitPeirce.lean` (PR #17172, sorry-free). 𝔨 = centraliser of σ₀, 𝔭 = {X | σ₀X + Xσ₀ = hX}, the Peirce decomposition for e = [2]⁻¹(σ₀ + q⁻¹); the GT involution diag(1,−1) is J = [2]⁻¹(2σ₀ − h) ∈ H₂. Remaining: putting the statement into prop:photon-cartan-split, which needs an owner card.

- 2026-12-22: the owner tapped 'Restate it in the block'. PR #17235 restates item 3 with no basis. Lean is `PhotonCartanSplit.photon_cartan_split_flag_free`. Ready, with a merge card posted. Complete this bean when it merges.

- 2026-12-22: completed. PR #17235 merged at 13:08Z. prop:photon-cartan-split item 3 is now basis-free (the Peirce decomposition of σ₀), and its Lean is PhotonCartanSplit.photon_cartan_split_flag_free.
