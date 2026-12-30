*Item 1.* Write $Q = P_{-\mu}$. From $J^2 = 1$ and $J P_\mu J = Q$ it follows that $P_\mu = J Q J$. Then, by cyclicity of the trace,
$$
\mathrm{tr}(P_\mu w) = \mathrm{tr}(Q\, J w J) = \mathrm{tr}(Q\, D w D^{-1}) = \mathrm{tr}(D^{-1} Q D\, w) = \mathrm{tr}(Q w),
$$
where the last step uses $DQ = QD$. The identity satisfies $J 1 J = D 1 D^{-1}$. If $J w J = D w D^{-1}$ and $J w' J = D w' D^{-1}$, then $J w w' J = (J w J)(J w' J) = D w w' D^{-1}$. If $w$ is invertible, inverting both sides of $J w J = D w D^{-1}$ gives the same relation for $w^{-1}$.

*Item 2.* Both identities are checked entry by entry on the four basis vectors $ee, ef, fe, ff$ of $V \otimes V$. In this basis $\check R$ has $q$ on $ee$ and $ff$, sends $ef \mapsto fe$, and sends $fe \mapsto ef + (q - q^{-1})\, fe$. The flip-and-swap exchanges $ee \leftrightarrow ff$ and fixes $ef$ and $fe$, so it commutes with $\check R$. Since $\check R^{-1} = \check R - (q - q^{-1})$ by the Hecke relation, conjugating $\check R^{-1}$ by the swap gives $\check R$ with $q$ and $q^{-1}$ exchanged.

*Item 3.* A word $v_1 \cdots v_n$ in the letters $e, f$ is a basis vector of $V^{\otimes n}$, and $J$ sends it to $\bar v_n \cdots \bar v_1$, where the bar exchanges $e$ and $f$. The strands $i, i+1$ become the strands $n-i, n-i+1$, in the opposite order, so item 2 on these two strands gives $J\sigma_iJ = \sigma_{n-i}$.

For the half twist write $D_k = \sigma_k\cdots\sigma_1$ and $\Delta_{k+1} = \Delta_k D_k$, $\Delta_1 = 1$, so that $\Delta = \Delta_n$. The claim is $\sigma_i\Delta_k = \Delta_k\sigma_{k-i}$ for $1 \le i < k$, by induction on $k$. For $i < k$ the letter $\sigma_i$ passes $\sigma_k, \dots, \sigma_{i+2}$, the braid relation turns $\sigma_i\sigma_{i+1}\sigma_i$ into $\sigma_{i+1}\sigma_i\sigma_{i+1}$, and the last letter passes the rest: $\sigma_iD_k = D_k\sigma_{i+1}$. Hence $\sigma_i\Delta_{k+1} = \Delta_k\sigma_{k-i}D_k = \Delta_{k+1}\sigma_{k+1-i}$ for $i < k$. For $i = k \ge 2$ use the other form $\Delta_{k+1} = (\sigma_1\cdots\sigma_k)\Delta_k$. By the same passing argument $\sigma_k(\sigma_1\cdots\sigma_k) = (\sigma_1\cdots\sigma_k)\sigma_{k-1}$, and $\sigma_{k-1}\Delta_k = \Delta_k\sigma_1$ by induction, so $\sigma_k\Delta_{k+1} = \Delta_{k+1}\sigma_1$. This is the conjugation action of the Garside element of $B_n$ \cite{kassel2008}.

So $J\Delta\sigma_i = J\sigma_{n-i}\Delta = \sigma_iJ\Delta$: the map $J\Delta$ commutes with the Hecke algebra. It is invertible because $J^2 = 1$ and every $\sigma_i$ is invertible. Each $\sigma_i$ maps a word to a combination of the word itself and the word with two neighbouring letters exchanged, so it commutes with $P_\mu$, and so does $\Delta$. The map $J$ exchanges the numbers of $e$ and $f$, so $JP_\mu J = P_{-\mu}$. Together $J\Delta P_\mu = P_{-\mu}J\Delta$, and with $\Phi = J\Delta$ cyclicity of the trace gives
$$
\mathrm{tr}(P_\mu w) = \mathrm{tr}(\Phi^{-1}P_{-\mu}\Phi w) = \mathrm{tr}(\Phi^{-1}P_{-\mu}w\Phi) = \mathrm{tr}(P_{-\mu}w).
$$

*Item 4.* On a word with $a$ letters $e$ and $b$ letters $f$ the operator $K^{\otimes n}$ is multiplication by $q^{a-b}$, and $a - b = 2\mu$ on the weight space of $\mu$. So $K^{\otimes n}P_\mu = q^{2\mu}P_\mu$.

*Item 5.* For $d$ letters let $J$ reverse the word and reverse the order of the letters. The Jimbo braiding depends only on whether two neighbouring letters are equal, in order or out of order, and reversing both the places and the order keeps this. So $J\sigma_iJ = \sigma_{n-i}$ again, and $J$ carries a word that contains the letter $a$ exactly $m_a$ times to a word with the numbers $(m_d, \dots, m_1)$. The rest of the proof of item 3 does not change.
