---
name: pairing-strand-scale
description: 2026-12-05 pairing scale (qou-r6r0): level ~dim_q(27)=29.43 Reading; shape unexplained; PR 12123/12132, issue 12121
---
- Probes computations/probes/pairing_strand_scale/ (6 preregistered), audit docs/audits/2026-12-05-pairing-scale-from-strand-network.md (Addenda 1-4), branch claude/project-thread-va66a6. All scope-(a).
- y(1,1)=q²/(q²+1)² at z_D; eps=0.449 MeV; G_needed≈29.7·eps/A flat over 3 wide bands, c(A) in finer bins 18→34→22.
- dim_q(27)=[3]²[6]/[2]=29.43 matches level within 0.2-2.7% (Reading, convention-dependent; q² version misses). Averages over 8x8 outputs 24.2/18.0/23.9 miss window, so level rests on selecting 27. Racah: gap GΩ/2 independent of filling. A-shape unexplained.
- Asymmetry thread (PR 12127) "~30" is a unit coincidence (factor 4/w_like=5.08).
- Lean: QOU/Nuclear/PairClosure27.lean (class PairClosure27, no instance), lean-direct exit 0, sorry-free. No Conditional row wired; needs owner call.
- Env: pip install mpmath numpy scipy sympy; PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python.
- Relay from q-deformation audit thread (PR 12147, 20:31Z, unverified by me): corpus Conditional pair bonus P=-U1 ln mu_plus=1.2785 MeV (pauli_ladder_conditional.py) gives staggering 0.64 MeV = 42/56/75% of AME 1.51/1.15/0.85 at A17-56/57-150/151-300; A-independent; no q->1 limit. Not yet compared with my G·A=dim_q(27)·eps level or checked for corpus-grep miss.
- 2026-12-05 20:45Z thread "Identify structure behind pairing scale": PR 12149 (prereg 5, shellsmooth_probe.py): smooth real-k shell capacity cuts c(A) bin spread 61%->35%, level 26->33 (so 27-match within convention spread). Remaining: +25% bump at A 100-150, drop >220 unexplained. Untested: deformation, radius law, FCC 8 tet/32 tri, braiding-average.
