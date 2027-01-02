---
# qou-z4wf
$schema: bean/1.0.0
title: 'Strong-CP and colour-bridge classes: drop EDM input, U_q colour bridge'
status: todo
type: task
priority: normal
created_at: 2026-12-13T12:29:44Z
updated_at: 2027-01-02T10:15:00Z
parent: qou-4iop
targets:
    - 'conj:sm-colour-stabilizer-action'
    - 'rem:sm-colour-triplet-identification'
    - 'prop:sm-colour-schur-weyl-commutant'
    - 'prop:sm-colour-homfly-level-three'
    - 'prop:sm-colour-product-crossing-not-hecke'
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


## 2026-12-13 result: preregistered claims 1-5 PROVED (branch claude/project-thread-8fb8bj, commits e4c4036a9, 2a904885b)

In QOU/EightfoldWay/FureyIdealTowerTest.lean (kernel calculus in QOU/StandardModel/ColourBridge.lean), over any char-0 field K with i*i = -1:
1. tripK i D (matrix of D on the Furey level-1 basis f1,f2,f3) defines psi D = kerEnd (tripK i D) on K^3.
2. psi is Q-linear and bracket-preserving (psi_add, psi_smul, psi_bracket).
3. psi is injective (psi_injective; via eq_zero_of_tripK, which uses D Le = Le D and the Q-independence of 1, i).
4. psi D is traceless (psi_mem_slEnd; Leibniz on e2*e3 = e5 gives the trace identity); colourSpan i <= slEnd K.
5. The K-Lie span colourSpan i of range psi contains chevE 0, chevF 0, chevE 1, chevF 1: root projections of octDer 6 / octDer 11 under ad of the diagonal octDer 7 = diag(i,-i,0) / octDer 10 = diag(0,-i,i), with polynomial x(x^2+1)(x +- 2i)/24. Hence instance colourBridgeQ_octonion : ColourBridgeQ K (colourSpan i).
No sorry; axioms propext, Classical.choice, Quot.sound. Matrix-free.
Still NOT shown (named choice, not a theorem): that this K^3 is the tower's 3-strand colour space. Not proved either: colourSpan i = slEnd K (true; needs sl3 generated by the Chevalley vectors) and injectivity of the K-linear extension (dimension 8). These are follow-ups, not blockers for the class instance.


## 2026-12-13 follow-ups PROVED (commit 4bb6146f5, PR 14161)
- colourSpan_eq_slEnd: colourSpan i = slEnd K (via slEnd_le_of_chev, CommRing).
- psi_basis_linearIndependent: images of any Q-basis of su3 e1 are K-linearly independent (finrank_slEnd = 8, finrank_su3_e1 = 8), i.e. K (x) su3 e1 = sl3(K).
Remaining: only the identification of this K^3 with the tower's 3-strand colour space (a naming choice).


## 2026-12-13 20:15Z — option B (owner tap 20:06Z): matching before identification. PREREGISTERED before any Lean is run.
Claims to attempt (Lean, sorry-free):
- T1 (generic CommRing, ColourBridge.lean): an endomorphism of R^3 commuting with chevE j, chevF j (j = 0,1) is a scalar.
- T2 (FureyIdealTowerTest): any K-endomorphism of the triplet K^3 commuting with every psi i D is a scalar. So the coordinatisation tCoord of Furey's level-1 triplet, which carries the action onto the tower's Chevalley vectors, is unique up to a scalar.
- T3: the triplets for i and -i (complex structures +L_e and -L_e) are inequivalent: any A with A psi_i(D) = psi_{-i}(D) A for D = octDer 7, octDer 10 is 0.
Expected outcome: exactly one bit (3 vs 3bar, the sign of i) remains for the identification. If T3 fails, the bit vanishes and the identification is canonical up to scalar.
Literature: Furey 2016 arXiv:1611.09182 §6; Schur's lemma for sl3 standard rep (Humphreys, Intro to Lie algebras §6, §21); 3 vs 3bar weights distinct (Fulton–Harris §12-13).


2026-12-13: option B result. T1, T2 and T3 all proved as preregistered (eq_smul_one_of_commute_chev, eq_smul_one_of_commute_psi, intertwine_conj_eq_zero), PR #14194. The matching is unique up to a scalar, and 3 and 3bar are inequivalent. Remaining: one identification bit, the sign of i, to be chosen by the owner.


## 2026-12-13 20:32Z — owner tap B ('Prove what -i is, then choose'). PREREGISTERED before Lean.
Hand check: fock(-i)(k) = (-i/2) * fock(i)(k+3) for k = 1,2,3. If that holds:
- T4: fock (-i) (tIdx b) = (-i/2) • fock i (![4,5,6] b).
- T5: extD D (fock i (![4,5,6] b)) = sum_a tripK (-i) D a b • fock i (![4,5,6] a). So psi(-i) is exactly the su3 action on Furey's level-2 (up-quark, charge 2/3) triplet in the basis fock 4,5,6.
- Together with T3: Furey's level-1 (anti-down) and level-2 (up) triplets are inequivalent, i.e. 3bar vs 3.
Expected: both hold.


2026-12-13 20:45Z: T4 (fock_neg_tIdx) and T5 (extD_level2_expand) both proved as preregistered, commit 171bd4c91, PR #14194. The -i triplet IS Furey's level-2 up-quark triplet. The remaining naming choice is up-quark triplet (3) versus anti-down triplet (3bar); owner card next.


2026-12-13 20:50Z: owner chose A (up-quark triplet) at 20:38Z. Recorded: rem:sm-colour-triplet-identification, owner-rulings row, commit 28c601213, PR #14194. The naming bit is closed. Still open, so this bean stays open: the braid-compatible colour action on the full Hecke state space (conj:sm-colour-stabilizer-action).


## 2026-12-13 21:20Z — owner 'work it' (21:14Z): the braid-compatible colour action on the three-strand state space. PREREGISTERED before Lean.
Literature: Jimbo 1986 (Lett. Math. Phys. 11) — U_q(gl_N) acting on V^{⊗n} via the iterated coproduct commutes with the Hecke action of the R-matrices (quantum Schur–Weyl duality); Kassel, Quantum Groups §VIII, §XVII. Corpus: TensorEmbeddingGL already gives the Hecke H_3(q) action on V^{⊗3} (rc1N, rc2N; Hecke relation, Yang-Baxter, d = 3).
Claims (Lean, generic CommRing, sorry-free, only input q*qi = 1):
- T6: the iterated Jimbo coproducts Δ²E_i = E⊗1⊗1 + K⊗E⊗1 + K⊗K⊗E, Δ²F_i = F⊗K⁻¹⊗K⁻¹ + 1⊗F⊗K⁻¹ + 1⊗1⊗F, Δ²K_i = K⊗K⊗K on (K³)^{⊗3} commute with rc1N and rc2N (both strand crossings), for i = 0, 1.
- T7: at q = qi = 1 these are the primitive (Lie) coproducts, so the colour Lie algebra (the octonion su3 ⊗ K, = sl3 by colourSpan_eq_slEnd) acts on the three-strand space commuting with the strand permutations; that action is faithful.
Expected: T6, T7 hold. What this does NOT show: that the Lie algebra itself (rather than U_q) commutes with the crossing at generic q — known false (q_eq_one_of_e01_mem); whether this closes conj:sm-colour-stabilizer-action is an owner reading.


## 2026-12-13 results (PR 14214)
- T6 PROVED: Jimbo coproducts of E_i,F_i,K_i commute with both crossings on V^{⊗3}, all nonzero q (jimbo_three_strand_commutes); at q=1 su(3) via Furey acts injectively, bracket-preserving, commuting (colour_three_strand).
- T7 PROVED (general): braided monoidal, n strands, skew-primitive (sig_comm_skewPow[_braided]).
- Still OPEN: V^{⊗3} = three-strand Hecke state space (owner reading); commutant half (Jimbo Schur–Weyl). Bean stays open.


## 2026-12-13 22:04Z owner card: Keep open, cite Jimbo bridge
- Lean Part 5: class SchurWeylCommutant (no instance) + commutant_iff_mem_adjoin (derived iff). Block prop:sm-colour-schur-weyl-commutant (case c, Fulton–Harris L6 §6.1). Formalisation bean qou-apwi.
- Owner asked which state space: V=K^3 is U_q(gl3) vector rep; framework fibre is U_q(sl2) K^2; convention D kills the (1,1,1) = colour-singlet Λ^3 channel, so (K^3)^{⊗3} is not the observable (GNS, two-row) state space. Tension offered to owner as a possible question block.


## 2026-12-13 22:2xZ preregistration (pending owner card on aether category)
Card cmsg_011bkBLBMGfXd4kzKFRJBWKuU89pRqNsy7Yi5Bx1une5Es: options 3 full tower HOMFLY skein (rec), 1 sl2⊠gl3, 2 gl6, 4 sl2 only. If 3: claim T8 = Ocneanu weight at the a=q^N (N=3) Markov point vanishes on every shape with >=4 rows, generic ring, general n (analogue of ocneanuWeight_conventionD_eq_zero_of_three_rows), and is nonzero on (1,1,1) at n=3. Literature: Ocneanu/Wenzl Markov weights; Crampé–Poulain d'Andecy Thm 4.4. Library: arxiv-2001.11372v1, arxiv-hep-th-9310078v1 ingested (sections stage; INDEX.md regeneration left out because summarize-library rewrote unrelated files).


2026-12-13 T8 RESULT (preregistered above): HELD. lean/HeckeTemperleyLieb/OcneanuWeightLevelR.lean, sorry-free, generic field, axioms propext/choice/Quot.sound. ocneanuWeight q (q^(2N+1)/[N+1]_{q^2}) mu = wenzlWeight (N+1) (q^2) mu for every N, mu (q≠0, bracket≠0); row-cap iff under genericity; at N=3 (z3 = q^5/(1+q^2+q^4)) shapes with ≥4 rows vanish (no genericity) and (1,1,1) is nonzero (q^2 not a root of unity). Block prop:sm-colour-homfly-level-three (blind review pass). Local commit on local/homfly-level-r; follow-up PR after #14214 merges (steward asked us to freeze 14214). The level-N = U_q(gl_N) quotient reading stays cited (Wenzl 1988, Orellana, Crampé–Poulain d'Andecy Thm 4.4). conj:sm-colour-stabilizer-action stays OPEN. Next: backups 1, 2, 4 of card cmsg_011bkBLBMGfXd4kzKFRJBWKuU89pRqNsy7Yi5Bx1une5Es.


2026-12-13 T8 correction: the general level-N bridge (Ocneanu weight at z_N = Wenzl level-N weight) was ALREADY in the corpus as ocneanuWeight_wenzlZR (BraidKnotOctonion/OcneanuMarkovTraceEveryZ.lean), caught by blind review; my duplicate was dropped before any push. What is new: BraidKnotOctonion/OcneanuWeightColourPoint.lean, commutative ring with unit hypotheses: four-plus rows vanish at z_3 (only q and [3]_{q^2} units), (1,1,1) has a unit weight (plus q^2-1, q^4-1, q^6-1 units), and wenzlZR_succ. Strangler clean, result-completeness new 0, blind review pass.


2026-12-13 BACKUPS PREREGISTERED (card cmsg_011bkBLBMGfXd4kzKFRJBWKuU89pRqNsy7Yi5Bx1une5Es, per 2026-12-06 backups rule):
- Option 4 (keep sl2 only): nothing to run; the no-braid-compatible-colour-action result on the sl2 fibre already stands (PR 14214).
- Option 1 (product sl2 x gl3), T9: prediction: the product crossing R2 (x) R3 on C^2 (x) C^3 has eigenvalues q^2, -1, q^-2 (three distinct for generic q), so it satisfies a cubic and NOT the quadratic Hecke relation; the product does not sit in the one Hecke tower and the coupling is extra data. Test: Lean, generic ring, exhibit eigenvectors or the cubic minimal relation.
- Option 2 (gl6 on C^3 (x) C^2), T10: prediction: in the one-trace family this is the level-6 point z_6, which keeps shapes with <= 6 rows; at n = 3 it does NOT kill the colour singlet and does not separate colour from flavour without a new selection rule (scope-(a) note, from ocneanuWeight_wenzlZR + vanishing criterion).


2026-12-13 23:00Z T9 (backup, option 1 product sl2 x gl3): HELD as predicted. Lean HeckeTemperleyLieb/ProductCrossingCubic.lean (sorry-free, CommRing): prod_crossing_cubic, product_not_monic_quadratic, product_not_hecke. Joint-strand crossing R2 (x) R3 is cubic, eigenvalues q^2,-1,q^-2; not Hecke when q^4-1 is a unit. Scope (a): product category with extra coupling data, or a product of two traces on H_n (x) H_n, not excluded. Block prop:sm-colour-product-crossing-not-hecke; blind review fixed. Local branch local/homfly-level-r, goes in the follow-up PR.


2026-12-13 23:05Z T10 (backup, option 2 gl6 on colour x flavour): HELD, no new Lean needed. The gl6 point is level r=6, z6 = wenzlZR q 6. By ocneanuWeight_wenzlZR (ring bridge) and wenzlWeight_eq_zero_iff / wenzlWeight_ne_zero_of_le_rows (WenzlWeightLevelR.lean, field, generic q), the weight vanishes exactly on shapes with more than 6 rows. Every shape of n <= 6 has at most 6 rows, so at three strands the gl6 trace keeps all of (3), (2,1), (1,1,1): it separates nothing, and picking out colour or flavour would need a new selection rule (the coideal of D2 option 1). Scope (a): not a refutation of the gl6 route, a statement that the trace alone does not supply the split.
Backup 4 (keep sl2 only): already proved in PR 14214 (no braid-compatible colour action at the two-row point); nothing to run.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:47:02Z ("Complete the Standard Model and isotope results", round-5 lane F5)
**Missing before this can close:** a proof or refutation of conj:sm-colour-stabilizer-action; the citation of the level-N quotient reading (Wenzl 1988) is also not proved in Lean.

## 2027-01-02 (thread "Settle the particle and molecule conjectures", PR 22796)
`conj:sm-colour-stabilizer-action` becomes a proposition for the colour strand of axiom S0 at q = 1; other strand modules are in `rem:sm-colour-strand-module`. Still open here: the level-N quotient citation (Wenzl 1988) is not proved in Lean.
