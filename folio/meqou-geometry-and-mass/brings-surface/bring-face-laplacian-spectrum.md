*Let $\Delta_2$ be the face Laplacian of the regular map $\{5,4\}$ on Bring's surface: the $24 \times 24$ integer matrix indexed by the pentagons, with $5$ on the diagonal and $-1$ for each pair of pentagons that share an edge. Then $\Delta_2$ is symmetric, and*

$$
  \Delta_2\,(\Delta_2 - 4)(\Delta_2 - 6)(\Delta_2 - 10)(\Delta_2^2 - 10\,\Delta_2 + 20) = 0,
$$

*while each of the five products obtained by omitting one factor is non-zero. Moreover $\operatorname{tr}\Delta_2^k = 24, 120, 720, 4800, 34560$ for $k = 0, 1, 2, 3, 4$. If $m_0, m_4, m_6, m_{10}$ and $m$ are rational numbers satisfying the five equations*

$$
  m_0 + m_4 + m_6 + m_{10} + 2m = 24, \qquad 4^k m_4 + 6^k m_6 + 10^k m_{10} + p_k\, m = \operatorname{tr}\Delta_2^k \quad (k = 1, 2, 3, 4),
$$

*where $p_k = (5 + \sqrt5)^k + (5 - \sqrt5)^k$, so $p_1, \dots, p_4 = 10, 60, 400, 2800$, then $m_0 = 1$, $m_4 = m_6 = 5$, $m_{10} = 1$ and $m = 6$.*

$\Delta_2$ is the graph Laplacian of the dual map $\{4,5\}$. Since it is real symmetric, it is diagonalisable over $\mathbb{R}$, and its eigenvalues are the roots $0, 4, 6, 10, 5 \pm \sqrt 5$ of the displayed polynomial. The characteristic polynomial has rational coefficients, so the two conjugates $5 \pm \sqrt 5$ have the same multiplicity, and counting multiplicities against the traces gives exactly the five equations above. The spectrum is therefore $\{0^1, 4^5, 6^5, 10^1, (5 - \sqrt5)^6, (5 + \sqrt5)^6\}$. The simple eigenvalue $0$ says the dual graph is connected, and by the matrix-tree theorem [@biggs1993, Ch. 6] the product of the non-zero eigenvalues divided by $24$, namely $4^5\,6^5\,10\,(20)^6/24 = 2^{25}3^4 5^7$, recovers the spanning-tree count of [the dual graph](#prop:bring-spanning-tree-counts).
