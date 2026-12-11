The idea is to push $S_-$ to the right through the $k$ copies of $S_+$ until it reaches $\varphi$, where it gives $0$. Each time it passes one $S_+$, the first relation leaves behind a term $\Omega - \hat N$, and $\hat N$ just counts the particles present at that point. Adding up what is left behind gives the energy.

**Step 1. Counting particles.** The second relation says $\hat N S_+ = S_+ \hat N + 2 S_+$: moving $\hat N$ past one $S_+$ adds $2$. Starting from $\hat N\varphi = v\varphi$ and adding one pair at a time, induction on $k$ gives $\hat N S_+^k\varphi = (v+2k)\,S_+^k\varphi$.

**Step 2. Removing a pair.** We show $S_-\,S_+^{k+1}\varphi = (k+1)(\Omega - v - k)\,S_+^k\varphi$ by induction on $k$. Write $S_+^{k+1}\varphi = S_+ \cdot S_+^k\varphi$ and use the first relation, $S_- S_+ = S_+ S_- + (\Omega - \hat N)$:
$$
  S_-\,S_+^{k+1}\varphi = S_+\bigl(S_- S_+^k\varphi\bigr) + (\Omega - \hat N)\,S_+^k\varphi .
$$
For $k = 0$ the first term is $S_+ S_-\varphi = 0$, and Step 1 turns the second into $(\Omega - v)\varphi$. For $k \ge 1$, the induction hypothesis (the case $k-1$) gives $S_-S_+^k\varphi = k(\Omega - v - k + 1)\,S_+^{k-1}\varphi$, so the first term is $k(\Omega - v - k + 1)\,S_+^k\varphi$, and Step 1 turns the second term into $(\Omega - v - 2k)\,S_+^k\varphi$. The two coefficients add to $(k+1)(\Omega - v - k)$: the term left behind at each pass is $\Omega$ minus the particles present, and summing $\Omega - v - 2j$ over $j = 0, \dots, k$ gives exactly this product.

**Step 3. The energy.** For $k = 0$, $S_+S_-\varphi = 0$, which is $E_v(0) = 0$. For $k \ge 1$, Step 2 gives $S_+ S_- S_+^k\varphi = k(\Omega - v - k + 1)\,S_+^k\varphi$, and multiplying by $-G$ gives $E_v(k)$. $\square$

Nothing beyond the two commutation relations is used: no basis, no representation and no division, so the statement holds over any commutative ring. In Lean the three steps are `number_iterate`, `lower_iterate_succ` and `pairing_eigen` in `QOU.Nuclear.QuasiSpinSeniorityStaggering`; each induction step there is a single rewrite with the commutation relation followed by the `module` normaliser.
