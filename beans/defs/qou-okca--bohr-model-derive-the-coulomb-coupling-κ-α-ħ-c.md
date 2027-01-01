---
# qou-okca
$schema: bean/1.0.0
title: 'Bohr model: derive the Coulomb coupling κ = α ħ c of the Green function'
status: todo
type: task
created_at: 2026-12-15T13:37:08Z
updated_at: 2026-12-21T15:30:00Z
parent: qou-ktne
targets:
    - 'conj:bohr-model-closure'
---

Gap (iii) of conj:bohr-model-closure. Show that the degree −1 coefficient κ of the Bohr scale balance (the Green-function coupling of PressureGreenCoulomb) is α_EM ħ c with α_EM = 1/(q[9]_q[10]_q) (canonical form open, qou-aemx), the field coulomb of BohrScaleHypotheses. No fitting.

## 2026-12-21 — two routes tested, both fail (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
Preregistered, exact in q; files in project folder bohr-kappa-2026-12-21/. (1) Abelian Chern–Simons (braiding phase and Gauss kernel share one coupling): α_EM(e^{iθ}) → 1/90, CS coupling → 0; needs |q| = 1. (2) Kron effective coupling on the d-weighted fusion graph: R(V₀,V_N) = [N]/[N+1], no N gives α_EM. Reading only: q·α_EM = R(V₈,V₉) = 1/([9][10]), the resistance between the vertices of dimension [9] and [10]; not a derivation (vertex choice comes from α_EM's own crossing numbers). Owner cards 2026-12-21 "Mass is Cal_e; research κ", "Kron effective-coupling probe".

## 2026-12-21 — more routes and the q factor (https://claude.ai/code/session_01Qmmkt4sgoMU66tAbhNUM3z)
All preregistered, exact; project folder bohr-kappa-2026-12-21/. Photon exchange through vertex modes in H₃: no (q⁹−q⁻⁹)(q¹⁰−q⁻¹⁰) denominator. Formal-group reading: 1/α = q([2]+…+[18]) over the channels of V₈⊗V₉ (one-loop group law). Frame-coaction round trip over V₈⊗V₉: Hopf-link [90], not α. Jet: under δ = q+q⁻¹ the singlet round trip is q⁻²; owner card 15:15Z "One forward jet step": α's q⁻¹ is one forward horizontal jet step; charge-symmetric placement = both charges via d_q, field pairing ⟨dφ, d_qφ⟩. Open: why that one-sided pairing, and why V₈⊗V₉.

- 2026-12-21 (thread "Prove the Bohr radius via virial balance"): owner ruling "Record it, keep α". α_EM is a chiral element of the aether ring k_s = k[s]/(s²−δs+1), s = q^{1/2}: one step leaves the vacuum ring, the backscatter step returns; q[9][10] ∈ k, α's q⁻¹ = s⁻² is two same-direction steps. Recorded in em-coupling-projection on PR #16848 (b20a8ee6ab).

- 2026-12-21 18:3xZ: owner card "Record and test both". Lean proves the no-go: kappa = alpha hbar c cannot hold in the vacuum ring when hbar c, delta are non-zero-divisors (AetherQuadraticExtension.coulomb_vacuum_forces). Round trip kappa kappabar = N(alpha)(hbar c)^2 is in k, N(alpha) = ([9][10])^-2, alpha^2/N(alpha) = q^-2; tree-level q fitting 1/alpha gives factor 1.23 (exploratory). Open: which bar-invariant Coulomb datum the balance uses. PR #16848.

- 2026-12-21 18:4xZ: Coulomb gap is the Lean Prop AetherQuadraticExtension.CoulombScaleGap. CoulombReebReturn: Wick (bar) return = thermal step of the Reeb return at Reeb weight -1 (alpha_bar = q^2 alpha); Reeb round trip alpha^2 (hbar c)^2, no q^2. Open premise: the exchange element has Reeb weight -1. Next: route 2 (alpha q^-1 from the chiral aether element). Colour probe: selection rule only (RESULTS-colour). PR #16848.

## 2027-01-01T18:30Z — claimed and sorted (thread "5₂ Kashaev: algebraic route and horn split")
bohr-model-closure → remark (programme/reading); item (4) to Recycle Bin (the block shows it fails in the vacuum ring). Full list: /mnt/project-files/b9cj-prs-2027-01-01/three-groups-verdicts.md. Relabel PR waits on Carl's card.
