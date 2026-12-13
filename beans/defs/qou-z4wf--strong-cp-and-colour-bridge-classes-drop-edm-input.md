---
# qou-z4wf
title: 'Strong-CP and colour-bridge classes: drop EDM input, U_q colour bridge'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T12:29:44Z
updated_at: 2026-12-13T16:59:23Z
parent: qou-4iop
---

Ledger PR 14055 §3b found two class defects. (1) StrongCPNearestNeighborSU3Class carried the measured neutron-EDM limit (thetaNeutronEdmBound) as a class field: replaced by Jarlskog suppression |dtheta_loop| <= loopFactor*|J_CP| with loopFactor abstract; derived |J_CP|<=1 (jarlskogPlaquette12Cleared_sq_le) and theta_eff^2 <= loopFactor^2. EDM comparison stays in strong_cp_su3_audit.py. (2) ColourBridge's primitive-coproduct crossing field forces q=1 (q_eq_one_of_e01_mem). New ColourBridgeQ (QOU/StandardModel/ColourBridgeQ.lean, Module.End, no Matrix): Jimbo coproduct commutes with rCheckN at every q (proved), U_q(sl3) vector relations (proved), class is the q-free faithful Lie action containing the Chevalley vectors, gl3 calibration. Retargeting conj:sm-colour-stabilizer-action is an owner decision (card in thread). Open: the instance for su3 e (complexification), and deriving loopFactor (Ellis-Gaillard loop integral) — stays Conditional. Thread: https://claude.ai/code/project/chan_011bkBLBMGfXd4kzKFRJBWKu?thread=cmsg_011bkBLBMGfXd4kzKFRJBWKuELju2fLMBeqZHNiJUR7G2a


## 2026-12-13 progress (PR 14115)
- Strong-CP: EDM limit removed; |J| <= D^8 derived from CKM unitarity; loop factor kappa abstract. Remaining premise: the Ellis-Gaillard estimate |dtheta| <= kappa |J| itself (a cited 3-loop QFT result, not derivable here) -> proposed as a citation input, owner card.
- ColourBridgeQ (namespace JimboColour, in ColourBridge.lean, kept T4 file to avoid a new post-transcription module): Jimbo coproduct commutes with R(q,qi); U_q(sl3) relations; instance colourBridgeQ_sl3 PROVED. Remaining: identification su3 e (x) Q(i) ~= sl3 (provable, not yet done) and the identification of colour with the octonion stabilizer (an identification, per owner 2026-12-13).
- G10 gamma_p_kms: BaryonNumberModSuperselection 3 is already discharged in PostLandingSmClassDischarges (baryonNumberModSuperselection_three_and_proton_stability) modulo: (a) BorromeanDiquarkQuadrupoleSplitClass (G1, m_p<m_n), (b) hthooft = allowed processes shift B by 3k ('t Hooft 1976, an identification of 'allowed' with SM processes plus a citation), (c) spectral bounds: excited B=1 states >= m_p and multi-baryon binding <= m_p. Not closable alone.


## 2026-12-13 preregistration — octonion colour algebra as a real form of sl₃ (thread "Fix strong-CP and colour-bridge classes")

Literature first: Dubois-Violette–Todorov 2018 §2 (𝕆 = ℂ ⊕ ℂ³, colour SU(3) = stabilizer of the splitting, acting on ℂ³); Günaydin–Gürsey 1973; Furey thesis §6.6 (levels 1, 2 of S_u are the 3, 3̄). Corpus: FureyIdealTowerTest already proves su3 e₁ preserves level 1 (span of Fock vectors 1–3, the +i eigenspace of L(e₁)) and that level 1 is irreducible.

Claim to be proved in Lean (sorry-free, ℚ-side derivations, generic [Field K] [CharZero K] with i*i = −1, no Matrix tokens):
1. T(D) := matrix of extD D on level 1 in the Fock basis f₁,f₂,f₃ defines ψ : su3 e₁ → End_K(K³) (via kerEnd);
2. ψ is additive and ℚ-homogeneous, and ψ[D,D'] = ψD·ψD' − ψD'·ψD (Lie hom);
3. ψ is injective (faithful: 1, i are ℚ-independent);
4. ψ D ∈ slEnd K (traceless: real part from D(e_j)_j = 0, imaginary part from Leibniz on e₂·e₃);
5. the K-Lie span of range ψ contains chevE i, chevF i (root projections with ad ψ(octDer 7), ad ψ(octDer 10)), so it is a ColourBridgeQ instance.
Python check (exact sympy, /tmp scratch): ψ of the 8-element su3 e₁ basis are Gell-Mann-type, traceless, rank 8 over ℚ and over ℂ, bracket-preserving. Expected outcome: all five hold. If 5 resists, 1–4 land and 5 stays a named open step on this bean.
What this does NOT show: that K³ here is the tower's 3-strand colour space (an identification, kept as a named choice).
