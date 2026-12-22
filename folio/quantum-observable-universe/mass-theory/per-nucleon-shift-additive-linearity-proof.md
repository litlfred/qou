The point is that the trace of the atom word is a *product*, not a sum, so its order at a point is a sum of orders and nothing can cancel.

**The trace is a product.** On any Markov trace on a braided tower, a word whose blocks sit in consecutive strand windows has trace equal to the product of the block traces, each block read on strands $0, 1, 2$; this is the disjoint-block law of the Ocneanu trace, proved from the three Hecke relations. A bond letter $\sigma_{3k+2} + d_k$ between two windows contributes the scalar $z + d_k$, by the Markov property. Together these give

$$
  \mathrm{tr}_M W \;=\; \prod_{\text{bonds}} (z + d_k)\cdot P_p^{\,Z}\, P_n^{\,N}
$$

(Lean `AtomTraceFactorisation.tr_atomWord`).

**Orders add.** An additive valuation satisfies $v(xy) = v(x) + v(y)$, so $v(\mathrm{tr}_M W) = \sum_k v(z + d_k) + Z\,v(P_p) + N\,v(P_n)$ (Lean `v_tr_atomWord`). In the ordering with all protons first there are $Z - 1$ proton–proton bonds, one proton–neutron bond and $N - 1$ neutron–neutron bonds; collecting terms gives the displayed affine formula (Lean `v_tr_atomWord_canonical`), and adding one nucleon changes the order by $v(P_p) + v(z)$ or $v(P_n) + v(z - h)$ independently of the rest (Lean `v_tr_atomWord_canonical_succ_left`, `_succ_right`). This is why no argument about a leading term is needed: there is no sum whose leading parts could cancel.

**The five orders at $z = q^3/(q^2+1)$.** Take $v = \mathrm{ord}_{q=0}$ on $\mathbb{Q}(q)$. Each factor is a power of $q$ times a quotient of polynomials with non-zero constant terms, and the power is its order:

- $P_p = (q^4+1)(q^{18} - \dots + 3q^2 - 1)\,/\,4q^9(q^2+1)^2$ and $P_n = (q^4+1)(q^{14} - \dots + 3q^2 - 1)\,/\,4q^9$ (Lean `protonPoly_conventionD`, `neutronPoly_conventionD`): order $-9$ each;
- $z = q^3/(q^2+1)$: order $3$;
- $z - h = 1/\bigl(q(q^2+1)\bigr)$ (Lean `bond_nn_conventionD`): order $-1$;
- $z + d_{pn} = (q^{10} - 2q^9 + \dots - 2q + 1)/\bigl(12 q^5 (q^2+1)\bigr)$ (Lean `bond_pn_conventionD`): order $-5$.

So $\mathrm{ord}_{q=0}\,\mathrm{tr}_M W = Z(-9 + 3) + N(-9 - 1) + (-5 - 3 + 1) = -(6Z + 10N + 7)$. Since $q = u^2$, the order in $u$ is twice that, and the pole order at $u = 0$ is $12Z + 20N + 14$. $\blacksquare$
