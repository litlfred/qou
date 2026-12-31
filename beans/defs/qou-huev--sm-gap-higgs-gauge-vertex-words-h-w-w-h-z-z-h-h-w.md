---
# qou-huev
$schema: bean/1.0.0
title: 'SM gap: Higgs-gauge vertex words H W W, H Z Z, H H W W, H H Z Z and the custodial relation rho = 1'
status: in-progress
type: task
priority: high
tags:
    - sm-closure
    - forces-table
created_at: 2026-12-13T12:23:43Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-4iop
blocking:
    - qou-bukc
---

## Gap
Covariant kinetic term of the Higgs (row 21); rho = 1 is stated as a W(A3) symmetry, not a vertex.

## Lean class / file
ElectroweakVevFixedPointDecomposition.lean, ElectroweakConditionalDischarge.lean

## What would discharge it
Build the covariant-derivative words and prove rho = 1 from them. Derived only with compiled, sorry-free Lean and no measured value in the proof; otherwise a named premise (N-table row) or an honest scope-(a) negative.

## Owner thread
[Build Yukawa and covariant-derivative vertex words](https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKu1b7RxmhGk2K32kMAbr1frf)

## Source
PR 14062 §1c, §3c. Epic qou-4iop, milestone qou-htfv.


## 2026-12-13 claimed (thread Build Yukawa and covariant-derivative vertex words)
Done when also: dim-6 classes H^4D^2 and psi^2H^2D (PR 14068 gaps) have a candidate realisation with exact h-order.
Candidate D word = Jucys-Murphy element of the tower step (owner idea: tower map where the braid passes through): J2 = s1 s0^2 s1 = 1 + h(s1 + s1 s0 s1) exactly (also J3 on H4), classical shadow of (J-1)/h is the classical JM element (KZ / Drinfeld-Kohno infinitesimal). rho = 1 NOT addressed yet.

PR #14082, issue #14080 (2026-12-13).

2026-12-13: owner card 'Y3 sandwich + JM element'. Conditional class YukawaCovariantReading (f6d178ed32). Conditional->Derived routes (2a83c10994): D forced by covariance + classical vanishing up to a central coefficient (centraliser cited, dim checked exactly); Yukawa = grading-odd part (Chamseddine-Connes 2007). Rows stay Conditional; Derived needs the covariance and grading premises from the corpus.

2026-12-13 (9b5658ca45): tower premises in Lean: Δ3²=Δ2²J2 + centrality (covariance derived), OV centraliser count H2⊂H3 (basis hypothesis), chirality split = unique crossing idempotents. Open: general k; Higgs word and vertex counts; identification stays an ansatz.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a derivation of the covariance and grading premises behind the Jucys-Murphy covariant derivative, and any proof of rho = 1 from the vertex words.

## 2026-12-25T14:20Z claimed (thread "Derive electroweak hypercharge and Higgs", S4)
Owner thread: https://claude.ai/code/project/chan_01CLiYvjTLE97k3bqmy2GDQM?thread=cmsg_01CLiYvjTLE97k3bqmy2GDQM2Ao55dNgJ4x7smDfKxoNAD . Working: rho = 1 from the covariant-derivative / Higgs-gauge vertex words (HWW, HZZ, HHWW, HHZZ) on main, using the custodial bidoublet closure of the 2026-12-24 ruling (sigma = -1). Branch claude/huev-rho-custodial-2026-12-25. Math PR only on an owner card.

## 2026-12-25T15:10Z result (S4 thread)
Conditional on the named premise `HiggsCovariantWordCustodialShadow`: the classical shadow of the Jucys–Murphy covariant derivative on X_H = End V acts as SU(2)_L on the left and g'B·T3R on the right, with the kinetic word the pivotal norm. Given it, all four vertex words (HWW, HZZ, HHWW, HHZZ) and rho = 1 in ring form (m_W² N² = m_Z² g², N = g² + g'²) are proved: Lean `HiggsGaugeVertexWordsCustodialRho.lean`, branch claude/huev-rho-custodial-2026-12-25 @8b77e7ef3ee (no PR yet; owner card pending). A Y = 0 triplet vev gives defect 4 g² v_T² N², so the custodial vacuum is what forces rho = 1. Note: #19212 `n12_custodial_rho_and_sirlin_shift_closure` assumes m_Z c_W = m_W, so its rho_0 = 1 holds by definition. Open: derive the premise; the q ≠ 1 Schur argument. Audit docs/audits/2026-12-25-huev-rho-custodial.md.

Claimed by Swarm-1 (2026-12-31 15:29Z)
