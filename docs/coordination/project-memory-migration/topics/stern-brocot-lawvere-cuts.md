---
name: stern-brocot-lawvere-cuts
description: Continued-fraction / Stern–Brocot Lawvere-cut Lean (issue #10849), verdict on the proposal, and the three-prime Rédei idea status (2026-12-02)
metadata:
  type: project
  modified: 2026-12-02T12:06:07.281Z
---
Issue litlfred/qou#10849; branch claude/project-thread-wzzmwt, commit a444c0089, file QOU/Core/SternBrocotCut.lean (sorry-free, std axioms). No PR yet (owner asked before math PR).

Verdict on owner-pasted discussion: words in L,R and braid relation R L⁻¹ R = L⁻¹ R L⁻¹ hold; inversion = L↔R swap holds. Wrong: proposed L_q=[[1,0],[q,q]] (correct MGO L_q=[[q,0],[q,1]]); RLR≠LRL; B₃ not *universal* central ext of PSL₂(ℤ); L_q = S⁻¹R_{q⁻¹}S false. Stern–Brocot birthdays break Conway genetic + (1/3+1/3 → 1/2). QOU "categorical Lagrangian" is an action functional, not a Lagrangian correspondence — the pun does not connect.

Link found: reduced Burau of B₃ at t=−q is (R_q, adj L_q), exact braid relation = H₃(q) (2,1) block; photon vertex σ₀σ₁⁻¹ ↦ RL=[[2,1],[1,1]], mapping torus = 4₁ complement (observation only).

Three primes: no SU_q(2) analogue for primes in literature (arithmetic CS/DW use finite groups). Two-prime baseline (CF → plumbing → linking form → Legendre, reciprocity) exact, classical. Three-prime Rédei-via-SU_q(2) is at most a conjecture; risk: q=i Jones already sees mod-2 linking; prime↔knot vs pair↔lens-space dictionary mismatch.

2026-12-02 16:45Z verdict on follow-up pastes: H3 6x6 primality "0 psp ≤1e5" FALSE (q=2, W=5/2 block tr7 det8 D=17: 5461=43·127, 8321=53·157 pass Fermat-2 + full Frobenius). 37/10~41/24 braid-conjugate FALSE (SL2 traces 40 vs 36). Volume sieve = b(N,q) torus iff q≡±1 mod N, i.e. detects φ(N)>2, not primes. H3 floor/centre/GT claims true but classical. Remark+conjecture merged as PR #10857 (2026-12-02 21:46Z).
