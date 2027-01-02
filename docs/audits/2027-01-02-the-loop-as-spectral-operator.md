# A spectral operator: the loop round a body

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It continues `2027-01-02-what-the-photon-sees.md`.

Owner, 2027-01-02: "there is a spectral/dual operator at play somehwere herfe".

Reading under test (swarm manager): the operator is one strand V carried round a body and closed. Its levels are [l][l+1], its inverse has the terms 1/([l][l+1]), and the sum of all terms is 1/q for q > 1. So 1/(q [9][10]) is the whole sum times the term at level 9.

## 1. Rules, fixed before the checks

- **S1.** The operator is in the book or follows from its axioms, and its spectrum is [l][l+1] for every l.
- **S2.** It respects the owner's principle: it sees the label of a body and not its inside.
- **S3.** The sum of the inverse over all levels is 1/q, with a stated meaning of the infinite sum.
- **S4.** A process of the book gives *the sum times one level*. The sum, a share of the sum, or one level alone do not count. I also write down what the share would be, before comparing.
- **S5.** Something in the axioms picks the level 9.

*Derived* needs all five. If S1 to S3 hold and S4 or S5 fails: *selected*.

Known before this commit: the formulas in the reading above, and the identity [n+1]^2 - [n][n+2] = 1.

The rules were committed in d87c905fa5.

## 2. Answer

**The owner is right: there is such an operator, and it is already in the book.** On the quantum sphere the operator L = X_+ X_- has the levels

> L_n = q [n][n+1], n = 0, 1, 2, ...

So q [9][10] is **the level 9 of L**, in the scale in which X_+ and X_- have coefficient 1 on the generators.
**But the factor q is a choice of scale and order.** The Casimir that the book singles out, on the same functions, has the levels [n][n+1] without q (section 4). So the operator gives the pair [9][10] at level 9. It does not explain the q. (Corrected after the independent reading; a first version said that L explains q.)

**Verdict: selected.** S1, S2 and S3 hold. S5 fails: nothing picks the level 9. S4 fails.
Open are the number 9, the factor q, and the reason why the coupling is the inverse of one level.

I found no page or note that connects L with the fine structure constant (text search).

## 3. The operator in the book (S1 holds)

- **Where.** K[z] with z = b g are the functions on the quantum group that do not change under the torus from either side: on the sphere S^2 = SU(2)/T, the functions of the height only. L = X_+ X_- acts on them. Its eigenfunctions are the little q-Jacobi polynomials (**Lean** `Lp_jacobiPoly` in `CompactQuantumMetrics/OqSU2LittleQJacobiBasis.lean`, every commutative ring). Over a field with q^2 not a root of 1 the levels differ and there is exactly one function for each n. On the whole sphere level n has 2n + 1 functions with the same value. (Corrected after the independent reading.)
- **The level** is defined there as [n]_(q^-2) [n+1]_(q^2). This equals q [n][n+1]: stated in `thm:frobenius-euler-polyjets-q-perturbations`, and now in **Lean** for every n and every commutative ring, `MathlibExt.LoopSpectrum.sphere_level`.
- At q = 1 it is n(n+1), the Laplace operator of the ordinary sphere. A function of level n is a function of the direction of degree n. This is the "lens" of the earlier note, now with the factor q.

**The loop is the same operator without q.** One strand V carried round a body of spin l and closed has the value q^(2l+1) + q^(-2l-1). Minus its value on nothing this is (q - 1/q)^2 [l][l+1] (**Lean** `loop_sub`). The loop is symmetric under q -> 1/q, and L is not.

## 4. Where the factor q comes from, and what is a choice in it

X_+ and X_- do not commute. On the sphere X_- X_+ = q^-2 X_+ X_- (from **Lean** `comm_rel` in `q_ns_spin_chain.lean`, when 1 - q^-2 is no zero divisor, since the twist is trivial there). So:

| Order | Level n |
|---|---|
| X_+ X_- (the L of the book) | q [n][n+1] |
| X_- X_+ | q^-1 [n][n+1] |
| loop, symmetric | [n][n+1], up to (q - 1/q)^2 |
| the book's Casimir C_q, the only one of its type with value 0 on the vacuum (`prop:q-casimir-unique`; **Lean** `casimir_spectrum`) | [n][n+1] |
| Woronowicz's fields, X_- replaced by -q X_- (**Lean** `woronowiczChi2_field`), order of L | -q^2 [n][n+1] |
| the same fields, other order | -[n][n+1] |

So the same pair comes with q, 1/q, 1, -q^2 or -1. Only the order X_+ X_- with coefficient 1 on the generators gives q. The distinguished operator, C_q, gives no q.

## 5. The principle of the owner (S2 holds)

The loop sees the spin of a body and not its inside: it is one number on each simple body, whatever the strands in it. So nothing here counts quarks, and a level n is not a number of strands.

*Two labels.* For the loop and for L, n is a spin: 2n strands and 2n + 1 states, so 18 strands and 19 states for n = 9. In the cup and cap symbol 1/([n][n+1]), n is a number of strands: 9 and 8. These are different bodies with the same number.

## 6. The sum over all levels (S3 holds, S4 fails)

- 1/([1][2]) + ... + 1/([N][N+1]) = [N]/[N+1] (**Lean** `sum_inv`). It misses 1/q by q^-(N+1)/[N+1] (**Lean** `tail`). For real q > 1 this rest goes to 0, so the whole sum is 1/q. For q < 1 it is q.
- So the sum of the inverses is finite for q not 1, and it is 1 at q = 1.
- **Sum times level 9** is 1/(q [9][10]) for q > 1. I found no process in the book that multiplies the sum by one level. The natural quantity is the *share* of a level, which divides by the sum: q/([9][10]) for q > 1. That has the factor on the wrong side.
- With L in its scale one level is 1/L_9 = 1/(q [9][10]), but that q is the choice of section 4. With C_q the factor is missing.

## 7. What is open

1. **The level 9.** All n are levels. The earlier notes found no reason for 9: not the quarks, not the clock, not the free bodies. In this picture the question is: which function of the direction does a coupling measure, and why of degree 9?
2. **One level.** A propagator sums over all levels. Why only one counts is open. By the last note, a full average would remove n.
3. **Which sphere.** L acts on the sphere of the group of the weak strand. Why this is the electric coupling is open.
4. **The factor q**: why the order X_+ X_- in this scale, and not C_q.

*A possible test for 1:* degree 9 is the first function that changes sign under all nine mirrors of a tetrahedron with its mirror image (first note, section 5). That function is not a function of the height, so it is not in K[z] and needs the whole sphere, where the level has the same value. If the book gives a reason for that figure, section 3 would supply the pair, and the factor q would stay open. At present it gives none.

## 8. Limits

Lean: `MathlibExt/LoopSpectrum.lean`, commutative rings, no `sorry`. Script: `scripts/loop_spectrum_check.py`, exact. By hand: the value of the loop, the two limits, and X_- X_+ from the cited relation. Read, not rebuilt: the three files of the corpus named above.
Literature: little q-Jacobi polynomials on SU_q(2): Koornwinder; Podles for the quantum spheres. From memory and from the corpus.
