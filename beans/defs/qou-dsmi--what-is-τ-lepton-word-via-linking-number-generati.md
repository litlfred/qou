---
# qou-dsmi
$schema: bean/1.0.0
title: 'What is τ: lepton word via linking-number generation grading'
status: completed
type: task
priority: normal
created_at: 2026-11-29T14:13:24Z
updated_at: 2026-12-16T17:44:53Z
parent: qou-8lxd
---

Owner work item 2026-11-29: "what is τ". Ruling row on PR #10328 (commit d2c8dc71a7d): linking number = generation (G1) adopted; τ is a T(2,6)-type lk-3 closure, chosen between two classes by a pre-registered tie-break. Until it reports, the C0 ruling is superseded and no single word is ruled. Sibling of qou-pvu4 (that bean is the m_τ MASS gap; this one is the WORD).

Photon form (STRICT): 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹.

## Live candidates (both open)
- **K5**: w = 5 class, contains C2a = σ₀⁶σ₁⁻¹ (T(2,6), lk 3).
- **K7**: w = 7 class, rotations of σ₀⁵σ₁σ₀.
- Tie-break, pre-registered before any computation: /mnt/project-files/lepton-ratio-2026-11-29/tau-tiebreak/prereg-tiebreak.md. Order: T1 gauge match (fixed from e and μ only), then T2 next-order J. Writhe-nearest-3 is excluded because its outcome was already seen. If neither separates, τ stays two-way open.

## Deliverable: coupling table (owner 2026-11-29)
Columns: observed / QOU status / rep-theory / guessed, for e, μ, K5, K7. Rows: γ, Z, W±→ν_τ, Higgs Yukawa. For each vertex: first-order behaviour, and whether it derives from Lie-algebra or braid relations. Producer: Front D, output /mnt/project-files/lepton-ratio-2026-11-29/tau-sm/.

## Old candidates, kept, with why ruled out (owner: "keep old candidates too")
- **C0** = σ₀²σ₁⁻¹σ₀σ₁⁻¹ (Whitehead; w 1, lk 0), the earlier ruled τ: lk 0 is not generation 3 under G1; fails J; no connector volume. Superseded, not deleted.
- **C1** = Δ⁵: conflicts with μ; fails J.
- **C2b**: fails J; its w = 7 class survives only through rotations (that is K7).
- **C3a/b/c**: fail J.
- **G2** (G1 plus a writhe-3 requirement): empty set, inconsistent with J.
- **G3** (transposition flavour): proved impossible as an observable grading, scope (b). G4a/G4b: no third lepton.
Evidence: /mnt/project-files/lepton-ratio-2026-11-29/tau-derivation/report-7B.md and grade7b.out.

## Done when
The tie-break reports, a ruling row names K5, K7 or "two-way open", and the coupling table is filled. Stays open while the identification is a conjecture.


## 2026-11-29 T2 reported: no separation
Arm A (photon twice) is inadmissible: μ fails at its own J point. Arm B (one shared e/μ/x photon state) rejects all 7 K5 rotations and the K7 J-survivors: scope (a), at three q, exact over ℚ. S9 cannot separate, proved scope (b). S12 was not run. Report: /mnt/project-files/lepton-ratio-2026-11-29/tau-tiebreak/report-T2.md. Post-hoc diagnostic, not used: every B survivor of length ≤ 6 has writhe 3. τ stays two-way open unless T1 (Front D) passes exactly one class.


## 2026-11-29 T1 (Front D) reported: no separation, so τ is two-way open
T1 passes both K5 and K7 on G1 (charge class), G2 (prime non-split closure) and G3 (J). Under prereg-tiebreak, neither T1 nor T2 separates them, so τ stays two-way open between K5 and K7. Coupling table filled: /mnt/project-files/lepton-ratio-2026-11-29/tau-sm/report-D.md §3. Gauge numbers live off the word (module or slots), so they are generation-blind and cannot pick τ. Charge = writhe is excluded, scope (b): w = 2lk + s plus the MFW bound. Collision found: μ closes to T(2,4) = W carrier and τ to T(2,6) = Z carrier in electroweak-higgs-torus-link-triplet; the Higgs is assigned both 4₁ and T(2,8). No corpus statement found that the invariants number 8. Owner decision pending on options A/D/E.


## 2026-11-29 Report E: K5 and K7 are one Markov class
K5 and K7 are the same oriented link T(2,6) and the same Markov class (scope b). They differ only in the sign s of one stabilising letter. So under the ruled Markov-invariant mass (def:mass-identity), they are one particle, with mass (q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸. They can only differ if particles are words rather than links (E(i), which reopens the 2026-11-28 ruling). Rule J is not transitive. The EW triplet carriers coincide with the μ and τ links, and every consumer reads only k. Report: /mnt/project-files/lepton-ratio-2026-11-29/tau-options/report-E.md. Owner card pending.


## 2026-11-29 ruling (owner tapped 'Yes, rule it and apply edits')
τ = the T(2,6) Markov class, one particle: σ₀⁶σ₁⁻¹ and σ₀⁵σ₁σ₀ are stabilisations of σ₀⁶ ∈ B₂; mass M = (q²+1)(q⁴+1)(q⁸−q²+1)/q¹⁸. Applied on PR #10328 commit 29512c3b092: rem:lepton-word-gauge-ledger (A), scope note on antiparticle item 3 (D, scoped not deleted since Lean-proved), EW triplet scope note (E(ii)), Higgs field/boson wording. Still open: neutrino flavour (F); the identification remains a conjecture, so this bean stays open.


## 2026-12-15 — round 3 slice 01 triage (thread "Probe lattice stiffness and anisotropy")
Status unchanged. Math or content, not a chore. Physics/research group: card "Run preregistered probes on three production-relevant research gaps now?" posted in the thread (rec. A: dn2m, edt7, 48is probes; others get one-line scopes).


## 2026-12-15 — one-line scope (owner card "A. Probe 3 production gaps", thread "Probe lattice stiffness and anisotropy")
Scope: What is τ: lepton word via linking-number generation grading. Status todo; last recorded section before today: "2026-11-29 ruling (owner tapped 'Yes, rule it and apply edits')". Research or derivation, with no chore part; it stays open until a thread claims it.

- **Completed (2026-12-16T17:44:53Z)**: Merged in `litlfred/qou#15235` (`origin/main @ 9f251112c28`, owner Option 1 approval).
