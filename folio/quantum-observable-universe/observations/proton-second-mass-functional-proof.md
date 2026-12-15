*Proof.* Every step is an inequality between polynomials in $q$, $q^{-1}$ and the parameter $v = \mathrm{Vol}(4_1)$, so it is proved over any strictly ordered commutative ring with $q^{-1}$ carried as a witness $q\,q^{-1} = 1$ and $v$ as a symbol; the value of $\mathrm{Vol}(4_1)$ enters only through the hypotheses $20(q-1) < v$ and $v \ge 2$.

*Item 1.* At $q = 1$ the Hecke parameter $h = q - q^{-1}$ vanishes, the trace of the Borromean braid is $1$, and $[3]_q! = 6$, so $F_{\mathrm{Bor}}(1) = 1 \cdot 3 \cdot 2 = 6$ and $2 v F_{\mathrm{Bor}}(1) = 12 v$. The term $-12\,\hbar_q^{2}$ vanishes at $q = 1$, so $\hbar_q^{2} P$ stays at $12 v$ there, which is not zero.

*Item 2.* The ruled tower bounds every rest mass by a simple pole: if each colour term of a word lies in $[-C, 0]$ with $C \le 1$, the colour weights from $k = 1$ sum to at most $[2]_q^{2} - 1$, so a rest mass $m$ read in the ruled unit satisfies $m\,q^{2}(q^{2}-1) \le m_e([2]_q^{2}-1)(q^{4}+1)$. Multiply by $\hbar_q^{2}$. The identity's cleared right side $2 v F_{\mathrm{Bor}} - 12\hbar_q^{2}$ starts at $12 v$, while the tower's cleared bound vanishes like $\hbar_q^{2}$ against $q^{2}(q^{2}-1)$, which vanishes only like $\hbar_q$. On $1 < q \le 21/20$ an explicit lower bound for $F_{\mathrm{Bor}}$ and the hypothesis $20(q-1) < v$ make the identity's side strictly larger, so no word can satisfy it.

*Item 3.* A product of two tower rest masses, divided by $m_e$, is bounded by the square of the single bound, which allows a pole of order two. The comparison is then between $12 v$ and the square of the tower constant near $q = 1$, and $v \ge 2$ makes the identity's side strictly larger on the same interval.

*Item 4.* On $1 < q \le 23/20$ we have $[2]_q \ge 2$, so $[2]_q^{2} - 1 \ge 3$ and $q^{4} + 1 \ge 2$, giving a right side of at least $6$; and $400 q^{2} \le 529$ gives $q^{2}(q^{2}-1) \le 529 \cdot 129/160000$, so the left side $12\,q^{2}(q^{2}-1)$ is at most $12 \cdot 68241/160000 < 6$.

Items 3 and 4 together are the Lean statement `identity_split`; item 2 is `ProtonTowerPoleOrder.identity_ne_tower_mass`, and item 3 in mass form is `identity_ne_paired_tower_mass`. $\square$
