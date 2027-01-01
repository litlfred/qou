**Representation-theoretic structure of the rung coefficients**

**1. Kashiwara crystal graph (the main anchor)**

By quantum Schur--Weyl duality, the irreducible Specht module $S^\lambda$ of $H_n(q)$ has basis indexed by standard Young tableaux (SYT) of shape $\lambda \vdash n$, sitting inside the weight-$(1,\dots,1)$ subspace of the $U_q(\mathfrak{sl}_n)$ Kashiwara crystal $B(\lambda)$ (whose full vertex set consists of semistandard Young tableaux of shape $\lambda$, with edges given by the Kashiwara operators $\tilde f_i$). For $S^{(2,1)}$ of $H_3(q)$:

```
  T_1 = [[1,2],[3]]  --(\tilde{f}_1)-->  T_2 = [[1,3],[2]]
```

This single edge has weight $b_\lambda = b$. The $N=1$ eigenphase shift $-b\,\hbar_q^2/2$ equals this matrix element multiplied by $\hbar_q^2/2$. The same coupling enters the second-rung factor $(1 - b^2\hbar_q^4)$, which is taken as given here rather than derived.

**2. Jucys–Murphy elements (diagonal eigenphase envelope)**

In $H_n(q)$ at generic $q$, the multiplicative Jucys--Murphy elements $L_1 = 1$ and $L_k = \sigma_{k-1} L_{k-1} \sigma_{k-1}$ ($2 \leq k \leq n$) commute pairwise, and symmetric polynomials in $L_1, \dots, L_n$ generate the centre $Z(H_n(q))$. On the Hoefsmit seminormal basis $\{v_T\}$ indexed by standard Young tableaux $T$ of shape $\lambda \vdash n$, each $L_k$ acts diagonally with eigenvalue $q^{2 c_T(k)}$, where $c_T(k) = \mathrm{col}(k) - \mathrm{row}(k)$ is the content of the box holding $k$ in $T$ ([explicit central primitive idempotents](#meqou-geometry-and-mass:thm:explicit-central-idempotent-cross-checks)). For $S^{(2,1)}$ on $H_3(q)$, the box holding $3$ has content $c_{T_1}(3) = -1$ in $T_1 = [[1,2],[3]]$ and $c_{T_2}(3) = +1$ in $T_2 = [[1,3],[2]]$, so $L_3$ acts with diagonal eigenvalues $q^{-2}$ and $q^{2}$; equivalently, the symmetrised operator $L_3^{1/2} - L_3^{-1/2}$ has eigenvalues $\pm h$ ($h = q - q^{-1}$), with trace $0$ and squared trace $2h^2$. Because the Jucys--Murphy elements are diagonal in the seminormal basis, they describe the diagonal eigenphase envelope rather than generating the off-diagonal coupling $b$ carried by $\sigma_1$; the Jucys--Murphy data is therefore complementary to the Kashiwara coupling rather than an independent route to the $N=1$ term.

**3. Macdonald $(q,t)$-degeneration at $t = q^2$**

The degeneration $t = q^2$ carries the Macdonald pairing onto the coordinate in which the relevant $H_3$ scalar invariants are rational. Its role among the four anchors is placement rather than evaluation: it locates the higher rung coefficients $c_k$, $k \ge 3$, in the $(q, q^2)$ inner product, but determines none of them. No closed form for a rung beyond $c_2$ follows from the degeneration alone. The higher rungs remain open and calibration-anchored.

**4. Habiro residue at roots of unity**

At $q = \zeta_N$, a primitive $N$-th root of unity, the Habiro ring evaluation yields a finite residue sum. Near $q = 1$, the coefficients of a Habiro element match its Ohtsuki invariants. Thus, $c_k^{(\lambda)}$ is the $k$-th Ohtsuki invariant of $F$, placing the rung coefficients in the Habiro ring. The recursion's kernel $R(q,\xi)$ would be determined once $F$ is exhibited as a quantum-modular form on the brane-tower (contraction) limit (the open $s5$--$so_3$ fibre action). At leading order, this reproduces the $N=1$ coupling $b$ conditional on the residue-sum equivalence, whose analytic identification of the residues with the cyclotomic tail remains open. Because a Hahn--Exton $q$-Bessel function cannot match $(c_1, c_2) = (0, -1)$ ([ladder recursion conjecture](#conj:q-beta-c-k-recursion-from-habiro-q-difference)), that ansatz does not give real-$x$ archimedean closure of $c_3$. The identification remains fibre-level, and the rungs stay calibration-anchored pending that fibre action.

**Synthesis**

The Kashiwara coupling fixes the $N=1$ envelope $b$ and enters the second-rung factor, whose ladder reading is $c_2 = -1$. Habiro provides the Ohtsuki-invariant reading and the algebraic setting of the recursion. Jucys--Murphy supplies the complementary diagonal eigenphase envelope. Macdonald places the higher rungs in the $(q, q^2)$ inner product. The rungs are conjectured to obey a single recursion whose kernel is open.

```
                  Kashiwara crystal (coupling b → N=1, c_2)
                              │
                              ▼
  JM eigenphase  ─────►  τ_M ladder in u = bℏ_q²  ◄───── Macdonald (q,q²)
   envelope                   ▲                          (higher rungs, open)
                              │
                  Habiro residue (c_k = Ohtsuki invariants; conjectured recursion)
```
