*Repeat the construction of [the Murphy-operator proposition](#prop:murphy-octet-q-deformed-gmo) for three further flavour orders: $u < s < d$, $d < s < u$, and $s < u < d$. In the first two, $u$ and $d$ are not adjacent, and the isospin operators are the two root vectors of item 7. They are given by tables on the weight blocks that commute with the braiding (`isoEUSD_intertwines_s1`, `isoFUSD_intertwines_s1`, and their analogues for $\sigma_2$ and for $d < s < u$). In each order the octet projector comes from the Hecke sums (`octetProj6USD_hecke` and its analogues). Take $w_u = w_d = a$, $w_s = a + \delta$, and write $\mathrm{GMO} = 2(\tilde m_N + \tilde m_\Xi) - 3\tilde m_\Lambda - \tilde m_{\Sigma^+}$. Over every commutative ring:*

1. *In the orders $u < s < d$ and $d < s < u$, $\tilde m_{\Sigma^0} - \tilde m_\Lambda = -q^4\delta(q^2-1)(q^4+1)(q^4+4q^2+1)$ for the forward operator, and the negative of this for the reversed one (`sigma0_minus_lambdaUSD`, `sigma0_minus_lambdaRevUSD`, `sigma0_minus_lambdaDSU`, `sigma0_minus_lambdaRevDSU`). In the order $s < u < d$ it is $-q^4\delta(q^2-1)(q^2+1)^2(q^4+q^2+1)$ forward and $3q^6\delta(q^2-1)(q^2+1)^2$ reversed (`sigma0_minus_lambdaSUD`, `sigma0_minus_lambdaRevSUD`).*
2. *The octet combination is*
   - *$-q^8\delta(q^2-1)^2(q^2+4)$ forward and $q^6\delta(q^2-1)^2(2q^4+4q^2-1)$ reversed in the order $u < s < d$ (`gmoUSD`, `gmoRevUSD`);*
   - *$-q^4\delta(q^2-1)^2(q^4-4q^2-2)$ forward and $-q^4\delta(q^2-1)^2(4q^2+1)$ reversed in the order $d < s < u$ (`gmoDSU`, `gmoRevDSU`);*
   - *$-q^4\delta(q^2-1)^2(q^2+1)(3q^4+q^2+1)$ forward and $q^4\delta(q^2-1)^2(q^2+1)(3q^2+2)$ reversed in the order $s < u < d$ (`gmoSUD`, `gmoRevSUD`).*

*Over a strictly ordered commutative ring with $1 < q$ and $0 < \delta$:*

3. *In all three orders the forward operator gives $\tilde m_{\Sigma^0} < \tilde m_\Lambda$ and the reversed operator gives $\tilde m_\Lambda < \tilde m_{\Sigma^0}$ (`lambda_order_of_orientation`, `gmo_lock_fails_SUD`).*
4. *In the orders $u < s < d$ and $s < u < d$ the equivalence "$0 < \mathrm{GMO}$ if and only if $\tilde m_{\Sigma^0} < \tilde m_\Lambda$" fails in both orientations: forward gives $\mathrm{GMO} < 0$ with $\Lambda$ above $\Sigma^0$, and reversed gives $\mathrm{GMO} > 0$ with $\Sigma^0$ above $\Lambda$ (`gmo_lock_fails_USD`, `gmo_lock_fails_SUD`).*
5. *In the order $d < s < u$ with the reversed operator, $\mathrm{GMO} < 0$ and $\Sigma^0$ lies above $\Lambda$ (`gmo_lock_DSU_rev`).*

*The isospin tables come from the quantum group $U_q(\mathfrak{sl}_3)$. Over a commutative ring with a unit $q$, number the three flavours $0 < 1 < 2$ in their order. For $i = 1, 2$, let $E_i$ take the letter $i$ to $i - 1$, let $F_i$ take $i - 1$ to $i$, and let $K_i$ multiply $i - 1$ by $q$ and $i$ by $q^{-1}$. Let them act on words of three letters through the coproduct $\Delta(E_i) = E_i \otimes K_i + 1 \otimes E_i$, $\Delta(F_i) = F_i \otimes 1 + K_i^{-1} \otimes F_i$, $\Delta(K_i) = K_i \otimes K_i$. Then:*

6. *These operators satisfy the relations of $U_q(\mathfrak{sl}_3)$. The root vectors*
$$
  E_\theta = E_1E_2 - q^{-1}E_2E_1, \qquad F_\theta = F_2F_1 - q\,F_1F_2
$$
*satisfy, with $K_\theta = K_1K_2$, the relations $(q - q^{-1})(E_\theta F_\theta - F_\theta E_\theta) = K_\theta - K_\theta^{-1}$, $K_\theta E_\theta = q^2 E_\theta K_\theta$ and $K_\theta F_\theta = q^{-2} F_\theta K_\theta$, so together with $K_\theta$ they act as the quantum group of the root that joins the letters $0$ and $2$ (`raise_lower`, `serre_raise`, `rootRaise_rootLower` and the other theorems of the module).*
7. *The table that turns one $d$ into $u$, from the words of content $uds$ to those of content $uus$, and the table that turns one $u$ into $d$, back again, are the restrictions of the following operators:*

| flavour order | $d \to u$ | $u \to d$ | Lean |
|---|---|---|---|
| $u < d < s$ | $E_1$ | $q\,F_1$ | `isoE_eq`, `isoF_eq` |
| $u < s < d$ | $q\,E_\theta$ | $q^2 F_\theta$ | `isoEUSD_eq`, `isoFUSD_eq` |
| $d < s < u$ | $q\,F_\theta$ | $q^2 E_\theta$ | `isoEDSU_eq`, `isoFDSU_eq` |
| $s < u < d$ | $q\,E_2$ | $q^2 F_2$ | `isoESUD_eq`, `isoFSUD_eq` |

So, by items 1 to 5, the statement that survives every flavour order tested is that the orientation alone fixes the order of $\Lambda$ and $\Sigma^0$. The lock between that order and the sign of the octet defect, proved for $u < d < s$ in [the Murphy-operator proposition](#prop:murphy-octet-q-deformed-gmo), depends on the flavour order.

> **Scope.** All premises of [the Murphy-operator proposition](#prop:murphy-octet-q-deformed-gmo) carry over: the orientation $\chi$ and the sign of $\delta$ are premises, the weights are isospin-symmetric, and the Murphy operator and the trace readout are definitions. For a root that is not simple the root vectors depend on a choice: Lusztig's braid group action \cite{lusztig1993} gives one pair for each of the two reduced words of the longest permutation. The other pair is, up to unit factors, the one with $q$ and $q^{-1}$ exchanged in the formulas for $E_\theta$ and $F_\theta$. The tables are for the choice in item 6. No sign is proved for the forward combination in the order $d < s < u$, whose factor $q^4 - 4q^2 - 2$ changes sign. No measured mass enters.
