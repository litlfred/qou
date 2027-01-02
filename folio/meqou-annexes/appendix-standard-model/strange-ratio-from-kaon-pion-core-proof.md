Each item is a linear combination of the hypotheses, with coefficients in $R$, so the proof uses only the ring operations. Nothing is divided, and the factor $2$ in $2m_s$ is never inverted.

*Item 1.* The kaon masses add to $M^2_{K^0} + M^2_{K^+} = B(m_d + m_s) + B(m_u + m_s) = B(m_u + m_d) + 2Bm_s$, because each kaon carries one light quark and one strange quark. The core hypothesis says the same sum is $2r\,M^2_{\pi^0} = 2rB(m_u + m_d)$. Subtracting the two expressions gives $2Bm_s - (2r - 1)B(m_u + m_d) = 0$. Explicitly, the target equals the core relation, plus $2r$ times the pion relation, minus each kaon relation. If $B$ is not a zero divisor, $B x = B y$ implies $x = y$, so $B$ cancels and $2m_s = (2r - 1)(m_u + m_d)$. The "$-1$" counts the light quark already present in each kaon, and the "$2$" comes from averaging the two kaons against one pion.

*Item 2.* The charged kaon carries $m_u$, not the average of $m_u$ and $m_d$: $M^2_{K^+} = B(m_u + m_s)$. Doubling the charged core relation gives $2B(m_u + m_s) = 2rB(m_u + m_d)$. Compared with item 1, $2m_u$ stands where $m_u + m_d$ stood, and the difference is $m_d - m_u$. This is the extra term.

*Item 3.* Subtract $B$ times the postulate $2m_s = 3[3]_q^2(m_u + m_d)$ from the relation of item 1. The $m_s$ terms cancel and $B(m_u + m_d)\bigl(3[3]_q^2 - (2r - 1)\bigr) = 0$ is left. At $q = 1$, $[3]_1 = 3$ and $[4]_1 = 4$, so the factor is $3 \cdot 9 - (2 \cdot 12 - 1) = 4$.

The relation is the cleared form of the field statement $(1 + m_s/\hat m)/2 = r \iff m_s/\hat m = 2r - 1$: clearing the $\tfrac12$ multiplies by $2$, and clearing $\hat m$ multiplies by $B(m_u + m_d)$, which is why the conclusion carries the factor $B$ until regularity removes it.
