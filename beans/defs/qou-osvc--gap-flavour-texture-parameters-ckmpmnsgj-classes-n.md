---
# qou-osvc
$schema: bean/1.0.0
title: 'GAP: flavour texture parameters (CKM/PMNS/GJ classes) need named premises'
status: todo
type: task
priority: normal
created_at: 2026-12-13T12:35:57Z
updated_at: 2026-12-22T16:47:02Z
parent: qou-4iop
---

Thread 'Derive CKM and PMNS texture parameters'. Issue #14087, PR #14089. Results (exact probe, preregistered): H0(K) of Bring = V4 x sign of S5; 3-dim generation space needs a point stabiliser S4 (premise). In S4 on 3': four PMNS residual patterns (TBM, democratic, BM, one-zero), TBM not unique => G_e=Z3 premise; theta13=0 => (t1,t2) free. No hierarchical CKM from residual pairs (scope a). GJ factor 3 leading order only (m_mu/m_s = 3 - 8eps^2/3); y_d=3y_e redundant given texture det. Scorecard CKM row mixes arms per observable (owner call). Open: Lean consolidation of GJ class (drop redundant field, exact trace/det fields), N-table rows N-flavour-1..4, scorecard arm fix — all need owner OK. Stays open: underlying conjectures open.

2026-12-13 13:2xZ: owner card 'Also fix scorecard CKM arm' applied on PR #14089 (single unframed CKM arm, GJ determinant reciprocity, N55-N58 admitted). Strangler diff clean (13 ratchets), lean-direct exit 0, KG PASS. Identification vs choice + conditional->derived tables in docs/audits/2026-12-13-flavour-texture-derivation-results.md: v_ud_cayley and g_A are identifications (trivial instance); CKM, PMNS, heavy-quark rows cannot be Derived by proof, they rest on N55-N58 and other premises. Stays open: premises are named, not derived.


2026-12-13 17:50Z (PR 14089). Preregistered probes, all run:
- P2: Hecke T_w lift. theta13 depends on the Z3 lift (0 / 0.0026 / 0.0039).
- P2b: R-matrix / vertex-operator lift with the Jucys-Murphy spectral parameter. R_1 = 0 on (3,1) and every order-3 lift is nilpotent, so there is no table.
- P4: weak generation strand gives G_nu = Z2. The trimaximal angle is fixed only by the Gelfand-Tsetlin basis, and the readout still depends on the lift (6 values). The split-respecting Z3 gives theta13 = 0.
- Conclusion: the open datum is the charged-lepton residual Z3 generator. N57 stays.
- Also: P3 (M_R) and Q2 (quantum pressure) are not posable; Q1 m_s/mhat = 2[3][4]-1 = 24.02 is Selected via N40.
- T2/T4 Lean is over CommRing; the strangler check is clean.
Conjectures remain open, so this bean stays in-progress.

2026-12-13 18:00Z P5: (12)-equivariance forces G_e = <(124)> (fixes colour strand 3). The orientation of the generator is not forced: 0.00260 / 0.00394 at q0, both 6-8x below theta13. N57 = orientation premise, and q-deformation is not the main source of theta13. Stays in-progress.

2026-12-13 18:40Z P6: the photon sign rule gives mirror γγ words of equal length, so the orientation is not fixed; values 0.0023 / 0.446. P7: charged-lepton corrections give 0.00233 (GJ) / 0.00242 (hbar_q^2/2Vol41), about 9x short. All data-free sources give O(0.002-0.004); theta13 stays N57 (an angle premise). Stays in-progress.

2026-12-13 18:55Z P8 (owner q-hyperbolic question): the involutive lift t_i=(sigma_i - sinh l)/cosh l gives theta13 = 0 EXACTLY for all Z3 lifts, and the orientation ambiguity disappears. P2-P6 nonzero values were artefacts of the sigma normalisation. mu-tau stays exact; theta12 deforms (0.338/0.329). N57 = mu-tau breaking premise. Next formal step: Lean lemma that an involutive Klein lift forces the reactor entry to 0. Stays in-progress.

## 2026-12-13 17:5xZ — P9 + Lean coverage (commit 50025c71e)
- Lean (sorry-free, T2): QHyperbolicKleinReactorZero.lean (involution + reactor-zero lemma), FlavourMuTauStructural.lean (6 structural assertions of P2b–P9).
- P9: separate weak braid parameter (N30 arms) keeps μ–τ exact; scope-(a) negative. μ–τ breaking needs H1 (non-involutive ν generator), H2 (non-self-adjoint, e.g. CP-twisted) or H3 (charged-lepton lift moves the common vector).
- Not proved in Lean: the q₀ numbers (need interval arithmetic) and the P2b nilpotency / P9 H3 checks (need the √-entry seminormal matrices; archimedean).
- Open: N57 = μ–τ breaking premise. Bean stays in-progress.

## 2026-12-13 ~18:15Z — P10/P10b (commit f898dc69b)
- P10: twist X = t1/t3 is inconsistent with G_e; breaks μ–τ, δ = 0 (scope-a negative).
- P10b: CP = plain conjugation with plain t3 gives exact μ–τ reflection (θ23 = 45°, |sin δ| = 1) and a q0-deformed TM1 sum rule (±0.0049 shift by G_e lift kind). N57 narrows to one real angle; plain-generator choice (t3) and G_e lift kind stay named.
- Lean MuTauReflectionRows.lean (sorry-free, T2).
- Open: θ13 size; which G_e lift (strand 3 vs 4) in the Klein setting; θ23 = 45° vs upper octant ~2σ.

## 2026-12-13 ~18:35Z — P11 (commit c08d61b55)
- Corpus CP image = bar involution; q-hyperbolic lift is bar-invariant (t(1/q) = t(q)), so P10b's twist X = 1 is derived from it. The antilinear part (complex conjugation on mixing coefficients at real q0) is an identification.
- Lean: hecke_inverse, qHyperbolic_bar_invariant (sorry-free, T2).
- Remaining named: plain generator t3, charged-lepton lift kind, angle θ13.


## 2026-12-13 P12 (commit 86f1ff584)
- σ₃ is the only generator that moves the weak strand (Lean, by decide).
- The P5 equivariance premise with G_ν=⟨(34)⟩ forces G_e to fix strand 1 or 2, and that gives θ₁₃=0. With A′, this makes the premise incompatible with θ₁₃≠0, so the premise is dropped.
- Still open: the strand-3/4 lift choice (named), the size of θ₁₃ (untested, no mechanism), and the antilinear part of CP (identification). The bean stays in-progress.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a source of mu-tau breaking (named choice N57) and the size of theta_13.
