---
# qou-4iop
$schema: bean/1.0.0
title: 'EPIC: SM closure, every gap derived, instantiated or named'
status: todo
type: epic
priority: high
created_at: 2026-12-13T12:23:24Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-0uga
blocked_by:
    - qou-mr0u
    - qou-d69e
    - qou-x4qm
    - qou-pj82
    - qou-y0mq
    - qou-hlx7
    - qou-h0zz
    - qou-qydm
    - qou-ha6c
    - qou-37y0
    - qou-qneo
    - qou-b1k4
    - qou-mk34
    - qou-aemx
    - qou-8p1x
    - qou-8pl3
    - qou-ni4b
    - qou-8pl2
    - qou-sd9s
    - qou-ku91
    - qou-ny41
    - qou-5iaz
    - qou-7kxf
    - qou-tcpx
    - qou-y4ay
    - qou-juq8
    - qou-xtcl
    - qou-gen3
targets:
    - 'conj:muon-lepton-relation'
    - 'conj:sm-gauge-truncation'
---

Epic for milestone qou-htfv. One child bean per gap not already tracked; existing beans that already track a gap are linked below (this epic is blocked by them) instead of duplicated. Rule 13a: never complete a child whose subject is an open conjecture until the mathematics closes. No child is Derived without compiled sorry-free Lean; no measured value in a proof.

## Existing beans linked (not duplicated)

- qou-mr0u [todo] 'Derive the electroweak threshold M_R / M_U (sin^2 theta_W running scale) instead of listing candidates'
- qou-d69e [todo] 'sin^2 theta_W: electroweak network RG running from sin^2 theta_W(0) = 3/8 to M_Z (ACCURACY Table 3.7c row still Open)'
- qou-x4qm [todo] 'GAP: three-generation structure — why three copies of each fermion; prior to CKM/PMNS'
- qou-pj82 [in-progress] 'GAP: CKM sector (4) — categorical flavour basis unposed; no mixing-matrix object'
- qou-y0mq [todo] 'GAP: PMNS sector (4) — blocked on flavour basis + three-generation structure'
- qou-hlx7 [todo] 'GAP: source of the left-only weak coupling (V-A) — not a single Hecke letter'
- qou-h0zz [todo] 'V6: braid words per chiral fermion -- the actual blocker for T(t)'
- qou-qydm [todo] 'GAP: neutrino masses (3) — unknot carrier gives zero Vol; no mechanism for nonzero splittings'
- qou-ha6c [todo] 'GAP: m_u, m_d — only m_d − m_u is extractable (δ_QCD = Δ_pn + E_EM); E_EM is gating object 4-B (m_s/m_c, m_b/m_t split out 2026-09-03)'
- qou-37y0 [todo] 'GAP: m_d - m_u extraction claimed ''no new inputs'' — needs the underived EM coupling k, and does not cite the existing substrate split'
- qou-qneo [todo] 'GAP: m_s, m_c — (n,T₃) separates s/c; the mass needs the content→hyperbolic-braid map at H₃(q) (4-C)'
- qou-b1k4 [todo] 'GAP: m_b, m_t — no carrier for t; b = T(2,7)^σ has Vol=0; nothing derived at any order'
- qou-mk34 [todo] 'GAP: derive the pair (3,4) in m_K^2/m_pi^2 = [3]_q[4]_q from a definition of K and pi (currently scan-selected)'
- qou-aemx [todo] The alpha_em Lean file holds TWO rival conjectures and the block cites only one; the 470 ppb figure compares the .md to the UNCITED one (correc
- qou-8p1x [todo] Routes to a 3-dimensional fibre / colour SU(3) — assessed and roasted
- qou-8pl3 [todo] 'PLAUSIBLE-NOT-PROVED: routes to N = 3 for the flavour fundamental'
- qou-ni4b [todo] 'GAP: SU(3) colour action on the QOU three-strand Hecke state space — abstract module exists, framework-native action open'
- qou-8pl2 [todo] 'PLAUSIBLE-NOT-PROVED: Gell-Mann–Okubo from the crossing-energy splitting'
- qou-sd9s [todo] 'Settle conj:muon-lepton-relation: Lepton relation for the muon mass'
- qou-ku91 [in-progress] 'Tension: current q0 (hand-placed electron weight) vs derived mass-chart weight w_e'
- qou-ny41 [todo] 'Conjecture carrier: conj:sm-gauge-truncation (G_arch undefined; class satisfied by any G)'
- qou-5iaz [todo] 'GAP: alpha_s — no coupling extraction; blocked on SU(3) action (see qou-ni4b)'
- qou-7kxf [todo] 'Weak: vertex exponent 2 and W/Z contact range'
- qou-tcpx [todo] 'SM/Eightfold Worker Pkg 5 (Q-Gap-11): Strong-CP theta_QCD=0 via 3x3 Singlet Writhe Cancellation & Multiscale Yang-Mills Freeze-Out'
- qou-y4ay [todo] 'Stage-T2 discharge of the conditional premises under the sub-ppb rows: FormCPinned (alpha_EM Form C) and the Cottingham n-p split class'
- qou-juq8 [in-progress] 'EPIC: Generation bridge: instance of EquivariantGenerationBridge'
- qou-xtcl [in-progress] 'GAP: what excludes T(2,9)? The three-generation count reduces to this ONE lemma. Genus bound (PROVED) admits n in {3,5,7,9}; corpus assigns ge
- qou-gen3 [todo] 'SM/Eightfold Worker Pkg 1 (Q-Gap-7): N_gen=3 Bring Zero-Mode Count, S_3⊂S_5 CKM/PMNS Overlap Textures, & Satellite Tau Carrier'

Also related: qou-8lxd (eightfold epic), qou-bukc (Forces table complete milestone; the v-* children block it), qou-w5e5 (completed comparison for the two-stage threshold).

Out of scope here (owned by nucleon/beta threads): NucleonSplitScale, WeakAxialAndCabibboCayleyClass, binding A1-A4 classes (ledger §3b.2).

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from epic `qou-htfv` to nearest legal milestone ancestor `qou-0uga` (`epic` requires a `milestone` parent).

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`. Only `conj:sm-gauge-truncation`; the rest of this epic is free.
