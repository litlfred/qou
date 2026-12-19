# Haar values wired to prop:quantum-peter-weyl (beans qou-gq26, qou-kdh5, qou-9obv)

Issue/PR context: follow-on to PRs 13901, 14022, 14023, 14151 (all merged), after main gained
PR 15574 (proof of prop:quantum-peter-weyl, `mechanics-of-the-aether/quantum-peter-weyl-proof.md`)
and PRs 15579/15604 (q-Askey spectrum). Scope: consistency of exact fixed-q values, scope (a).

## Literature
The statement is Woronowicz 1987 Thm 5.7 with the pivotal matrix F_j (cited in the block;
I did not re-read the paper, I rely on the block's citation). Klimyk-Schmuedgen ch. 11 for SU_q(2).

## Result
The block states (a): the weight is (F_j^{-1})_{mm}/[2j+1]_q, entries q^{±2n}. The recorded Haar values
fit that shape, and extend it past SU(2):
- SU(n) fundamental: w_j = q^{2(j-1)}/(1+q^2+...+q^{2(n-1)}) = q^{2j-n-1}/[n]_q. For n=2 this is the
  block's j=1/2 values q^{∓1}/[2]. So the pivotal entries of the fundamental of SU(n) are q^{2j-n-1}, trace [n]_q.
- SU(3) extremal corner of irrep (a,b): h(c S(c)) = q^{-2(a+b)}/dim_q(a,b); 2(a+b)=<lambda,2rho>, the
  extremal pivotal weight, so this is (F^{-1})_{extremal}/dim_q, the same shape as (a).
- Check: `computations/probes/qpw_haar/pw_wire.py`, preregistered, 6 SU(3) values and 9 fundamental weights, all pass
  (`pw_wire_out.txt`). Check 2 reuses the recorded solver values at q=2,3; nothing was recomputed.

## Reuse of the q-Askey spectrum
Not needed for these values. The Haar rows concern h on the coordinate algebra, the spectrum PRs concern
the coaction ladder and Casimir by degree on the quantum plane. I did not recompute either.

## Status of the bean rows
- Invariance and volume: unchanged (merged audits).
- Measurability (c1=c2=0): still open, not algebraic.
- Open: SU(n) version of (a) in Lean, a symbolic-q proof, remaining SU(4) mixed blocks.
  Long runs for (2,2) and (3,1) at SU(3), and the SU(4) adjoint block, are still running (resumed from
  checkpoints; N=12 rank 3978/6842, SU(4) rank 4764/9351 when last read). Their values will follow in a separate PR.
- Not run here: precision gates, KG check (no platform clone in this container). The merge steward should run them.
