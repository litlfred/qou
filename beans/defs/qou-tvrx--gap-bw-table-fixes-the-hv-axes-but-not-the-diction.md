---
# qou-tvrx
$schema: bean/1.0.0
title: 'GAP: BW table fixes the H/V axes but not the dictionary lambda in [phi1 : lambda phi0]'
status: completed
type: task
tags:
    - quark-state
created_at: 2026-11-15T08:17:22Z
updated_at: 2026-12-26T16:09:00Z
parent: qou-qs0e
blocking:
    - qou-qs2u
---

From qou-qs2u, PR #7825, ChiralityPolarizationHopf.lean. The sigma_0/sigma_1 chart centres map to -i/+i for every lambda. A real mixed photon is linear at lambda = 1 (polDict_one_linear) and circular at lambda = i (polDict_i_circular), so 'real phi = linear polarisation' is a choice, not forced. The degree-2 dressing phi01 L+ has no point of P^1, so any dictionary covers only the degree-1 part. Fixing lambda needs a structure (a real form / antilinear involution) the corpus does not supply. Do not choose it by which option reproduces SM labels.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8462, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.

## 2026-12-22 — claimed (drain round 4, photon polarization cluster; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)

- 2026-12-22 probe (preregistered, PR #17172, `computations/probes/photon_eigenline_polarization/`): the eigenlines of ρ(P) in the 2-dim block of H₃(q) are canonical, conjugation-equivariant polarization points of the photon. Δ(φ) = tr² − 4det is a B₃ class invariant over ℤ[q,q⁻¹]. On φ₀₁ = 0 it is positive definite (two real points, linear), and circular pairs need φ₀₁ ≠ 0. At real q the two points are not Hermitian-orthogonal (Squier's form is indefinite). H1–H4 pass, H5 fails (see RESULTS.md).

- What remains: whether the paper should name a photon's polarization points as the eigenlines of ρ(P) instead of the dictionary [φ₁ : λφ₀]. That is a math change and needs an owner card before it goes into a block.

## 2026-12-24 — resolved: no dictionary is needed

Owner card tap 01:29:09Z, "Prove it and add it". PR #18640, merged 2026-12-24, adds `prop:photon-polarization`: a photon's polarisation is the pair of eigenlines of its own action on the two-dimensional block, with no constant to fix (Lean `QOU/StandardModel/PhotonPolarization.lean`). The match with physical polarisation is stated as a model reading only. PR #18746 (one sentence on the literature page, card tap 07:08:36Z) merged 2026-12-24T16:43Z.

- 2026-12-26: PR #17172 merged on 2026-12-24. The probes photon_eigenline_polarization and photon_quadratic_presentation are now on main. Claim released; the remaining open items are as noted above.

- 2026-12-26: completed again. The one item listed as remaining (naming the polarization points as eigenlines, which needed an owner card) was approved and merged in PR #18640; see the 2026-12-24 entry.
