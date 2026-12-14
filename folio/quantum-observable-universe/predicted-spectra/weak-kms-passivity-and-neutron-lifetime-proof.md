The four parts hold in order.

1. **Division-free reflection-depleted axial identity.**
   Expanding $(q + q^{-1})^2 - 1 = q^2 + 2(q q^{-1}) + q^{-2} - 1$ and substituting $q q^{-1} = 1$ gives $q^2 + 1 + q^{-2} = [3]_q$, while $4([2]_q^2 - 1) - 3[2]_q^2 = [2]_q^2 - 4 = (q - q^{-1})^2 = h_A^2$. Multiplying the exact integer spin--flavour relation $3\langle p_\uparrow \mid \sum_i \sigma_z^{(i)}\tau_3^{(i)} \mid p_\uparrow \rangle = 5\langle p_\uparrow \mid p_\uparrow \rangle$ by $[2]_q^2 - 1 = [3]_q$ and dividing in $F$ by $3\langle p_\uparrow \mid p_\uparrow \rangle [2]_q^2 \neq 0$ yields $g_A^{(0)}(q) = \tfrac{5}{3}([3]_q/[2]_q^2) = g_A^{(0)}(q^{-1})$.

2. **Cleared-denominator Cayley Cabibbo unitarity.**
   Because $[2]_q^2 = h_A^2 + 4$, the denominator satisfies $[2]_q^2 + 4h_A^2 = 5h_A^2 + 4$. Adding the numerators $[2]_q^2$ and $4h_A^2$ over the common nonzero denominator $[2]_q^2 + 4h_A^2$ gives $V_{ud}(q)^2 + V_{u,s}(q)^2 = 1$, and factoring $[2]_q^2$ out of $[2]_q^2 + 4h_A^2 = [2]_q^2(1 + 4(h_A/[2]_q)^2)$ yields $V_{ud}(q)^2(1 + 4P_q^{\mathrm{coll}}) = 1$. Over a strict ordered field, $q > 0$ implies $q^{-1} > 0$, $[2]_q > 0$, and $5h_A^2 + 4 \ge 4 > 0$, so $0 < V_{ud}(q)^2 \le 1$.

3. **Ground-state KMS passivity and exact baryon stability.**
   For $p^{(0)} = (1, 0, \dots, 0)$, $\sum_j W_{ij} p_j^{(0)} = W_{i0}$ and $\sum_i p_i^{(0)} E_i = E_0$. Using the column-sum identity $\sum_i W_{i0} = 1$ rewrites the energy difference as $\sum_i W_{i0} E_i - (\sum_i W_{i0}) E_0 = \sum_i W_{i0}(E_i - E_0)$. Since $W_{i0} \ge 0$ and $E_i \ge E_0$ for every $i$, each summand is non-negative, establishing passivity. Simultaneously, $E_0 \le E_i$ excludes $E_i < E_0$ for all $i$, so $\{i : E_i < E_0\} = \varnothing$ and the empty sum gives $\Gamma_p = 0$.

4. **Conditional Fermi inverse-lifetime bridge.**
   Positivity of $p, q, \alpha_v, m_e, m_p, \hbar, f, r$, together with $V_{ud}(q)^2 > 0$ from Item 2 and $1 + 3g_A^{(0)}(q)^2 \ge 1 > 0$, makes both $4p^3 \hbar m_p^4 > 0$ and $\alpha_v^4 m_e^5 V_{ud}(q)^2 (1 + 3g_A^{(0)}(q)^2) f\,r > 0$. The rate equation $\Gamma_n (4p^3 \hbar m_p^4) = \alpha_v^4 m_e^5 V_{ud}(q)^2 (1 + 3g_A^{(0)}(q)^2) f\,r$ therefore forces $\Gamma_n > 0$, and multiplying by $\tau_n$ with $\tau_n \Gamma_n = 1$ forces $\tau_n > 0$ and eliminates $\Gamma_n$. $\square$

All four items are checked together in Lean as `QOU.PredictedSpectra.weak_kms_passivity_and_neutron_lifetime_full`.
