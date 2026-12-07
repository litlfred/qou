# RESULT: colour W as a Kuperberg A₂ spider in the aether category

Preregistration: `PREREGISTRATION.md` (commit a27c2a012, pushed before the probe was written).
Probe: `a2_spider_probe.py`, output `probe.out.json`. Exact over ℚ(q, t) with sympy; no floating point.
Lean: `QOU/StandardModel/ColourKazhdanWenzlTwist.lean` (lean-direct exit 0; `#print axioms` shows only propext, Classical.choice, Quot.sound).

Every preregistered prediction held. No prediction failed.

## Candidates

| Candidate | (M) monoidal web relations | (P) pivotal, loop = [3] | (F) full | Verdict |
|---|---|---|---|---|
| C1 spin-1, X = Y = Sym²_t V | All six Hom spaces are one-dimensional; 42 polynomial equations; the Gröbner eliminant is (t−1)²(t+1)², (q−1)²(q+1)². **Only t, q = ±1.** | n/a | No: Hom(𝟙, X⊗X) = 1, A₂ has 0 | **Fails for generic q** (classical SO(3) ⊂ SL(3) only). Negative. |
| C2 Levi, X = Y = V ⊕ 𝟙 in Rep U_q(sl₂) | All of R1 (assoc., coassoc.), R2 (three digons), R3 (both squares, (2,2) commutation) hold identically with t = q; both zigzags are exactly 1 | No: D's loop is 1 ± [2]_q, convention D gives [2]_q, neither is [3]_q | No: Hom(𝟙, X^⊗3) = 4, Hom(𝟙, X⊗X) = 2 | **Monoidal, faithful, not pivotal, not full** |
| C3 graded Levi, X = V ⊕ det⁻¹ in Rep U_q(gl₂) | Same maps, same identities, charge-preserving | Only for the pivotal structure twisted by q^{U(1) charge}: ratio to the sl₂ pivotal is q on V and q⁻² on det⁻¹, i.e. the web pivotal is diag(q², 1, q⁻²), the rank-3 twist (z₃ family), not convention D's rank-2 twist | No: Hom(𝟙, X^⊗3) = 3 (A₂: 1); Hom(𝟙, X⊗X) = 0 agrees | **Monoidal, faithful, pivotal only under the z₃ twist, not full** |

Faithfulness of C2/C3 is not a computation: restriction along the Hopf subalgebra
U_q(sl₂) ⊂ U_q(sl₃) (resp. the Levi U_q(gl₂)) is the identity on linear maps, and Kuperberg's
spider maps faithfully into Rep U_q(sl₃) for generic q.

## Kazhdan–Wenzl twist

- `kwExp_cocycle`, `kwExp_not_coboundary`: ω(a,b,c) = ζ^{a⌊(b̄+c̄)/3⌋} is a 3-cocycle on ℤ/3 and not a coboundary (telescoping detector Σₖ ω(1,k,1) = ζ). Probe agrees (`detector_exponent_mod3 = 1`).
- `kwExp_pullback_coboundary`: pulled back to ℤ it is the coboundary of β(a,b) = ā⌊b/3⌋ (proved for all integers in Lean; probe checks [−9, 9]³).
- Reading: in C3 the colour object is homogeneous for the ℤ-valued U(1) charge (charges 1 and −2, both ≡ 1 mod 3), so each twisted Sp(A₂)^{ω^k} also maps monoidally into Rep U_q(gl₂), with tensor structure β^k on graded pieces. The aether does not see k. `ColourKazhdanWenzlTwist k` is stated as a Conditional class with no instance.

## What this settles and what it does not

- Settled (exact, scope (a) for the three named candidates): no spin-1 A₂ spider for generic q; a Levi A₂ web subcategory exists monoidally and faithfully in the aether's linear category.
- Not settled: whether the aether's own trace is the rank-3 (z₃) pivotal. Under convention D (rank-2 twist), the Levi web subcategory is not pivotal, its circle evaluates to [2]_q or 1 ± [2]_q instead of [3]_q, and colour singlets are not unique (Hom(𝟙, X^⊗3) = 3 or 4).
- So the A₂ datum is available, but choosing it is the same choice as N34 plus a pivotal (trace) choice. The construction does not discharge N34; it restates it as "W = V ⊕ det⁻¹ with the z₃ pivotal", which conflicts with convention D. Recorded as a reading, nothing wired.

## Addendum 2026-12-07 (follow-up probe)

The "conflicts with convention D" reading above is corrected by `../colour_w_a2_followups/RESULT.md` T1: on the V-tower the z₃ pivotal and convention D give the same normalised trace and Markov parameter. The obstruction is the braiding (T2), not the trace.
