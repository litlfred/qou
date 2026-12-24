*Item 1.* Write $Q = P_{-\mu}$. From $J^2 = 1$ and $J P_\mu J = Q$ it follows that $P_\mu = J Q J$. Then, by cyclicity of the trace,
$$
\mathrm{tr}(P_\mu w) = \mathrm{tr}(Q\, J w J) = \mathrm{tr}(Q\, D w D^{-1}) = \mathrm{tr}(D^{-1} Q D\, w) = \mathrm{tr}(Q w),
$$
where the last step uses $DQ = QD$. The identity satisfies $J 1 J = D 1 D^{-1}$. If $J w J = D w D^{-1}$ and $J w' J = D w' D^{-1}$, then $J w w' J = (J w J)(J w' J) = D w w' D^{-1}$. If $w$ is invertible, inverting both sides of $J w J = D w D^{-1}$ gives the same relation for $w^{-1}$.

*Item 2.* Both identities are checked entry by entry on the four basis vectors $ee, ef, fe, ff$ of $V \otimes V$. In this basis $\check R$ has $q$ on $ee$ and $ff$, sends $ef \mapsto fe$, and sends $fe \mapsto ef + (q - q^{-1})\, fe$. The flip-and-swap exchanges $ee \leftrightarrow ff$ and fixes $ef$ and $fe$, so it commutes with $\check R$. Since $\check R^{-1} = \check R - (q - q^{-1})$ by the Hecke relation, conjugating $\check R^{-1}$ by the swap gives $\check R$ with $q$ and $q^{-1}$ exchanged.

*Item 3.* On three strands, $J$ reverses the strands and flips each isospin. Item 2 gives $J \sigma_1 J = \sigma_2$ and $J \sigma_2 J = \sigma_1$. The braid relation $\sigma_1\sigma_2\sigma_1 = \sigma_2\sigma_1\sigma_2$, checked entry by entry, gives $\Delta \sigma_1 = \sigma_2 \Delta$ and $\Delta \sigma_2 = \sigma_1 \Delta$. Hence each generator $\sigma_i^{\pm 1}$ satisfies $J \sigma_i^{\pm1} J = \Delta \sigma_i^{\pm1} \Delta^{-1}$. By the closure part of item 1, so does every word. The reversal $J$ negates the total weight, so $J P_\mu J = P_{-\mu}$. Each $\sigma_i$ preserves weight, so $\Delta$ commutes with every $P_\mu$. Item 1 then gives the trace identity.
