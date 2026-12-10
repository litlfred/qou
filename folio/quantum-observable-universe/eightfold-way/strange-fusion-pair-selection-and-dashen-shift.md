*Let $R$ be a strictly ordered commutative ring. Define the balanced Chebyshev $q$-integers $[n]_t \in R$ in the variable $t \in R$ recursively by $[0]_t := 0$, $[1]_t := 1$, and $[n + 2]_t := t\,[n + 1]_t - [n]_t$ for all $n \in \mathbb{N}$ \cite{jimbo1986}. For bare squared :refterm[meson]{#categorical-meson} masses $m_{K,0}^2, m_{\pi,0}^2 \in R$ on [the meson octet](#prop:meson-octet-decomposition) \cite{gellmann1962,okubo1962} and electromagnetic squared-mass shifts $\Delta_K, \Delta_\pi \in R$ \cite{dashen1969}, define the cleared squared-ratio shift*

$$
  \mathcal{S}_{\mathrm{EM}}(m_{K,0}^2, m_{\pi,0}^2, \Delta_K, \Delta_\pi)
  \;:=\;
  (m_{K,0}^2 + \Delta_K)\,m_{\pi,0}^2 \;-\; m_{K,0}^2\,(m_{\pi,0}^2 + \Delta_\pi).
$$

*Then:*

1. *(Balanced Chebyshev Clebsch--Gordan decomposition of $[3]_t[4]_t$.) For every $t \in R$,*

   $$
     [3]_t [4]_t \;=\; [2]_t + [4]_t + [6]_t,
     \qquad
     [3]_t [4]_t - [2]_t [3]_t \;=\; [6]_t.
   $$

2. *(Unique structural characterization of $(3, 4)$ in the two-row fusion ladder.) For all integers $a, b \in \mathbb{N}$, the pair $(a, b) = (3, 4)$ is the unique ordered pair satisfying $1 \le a < b$ whose Clebsch--Gordan range $[b - a + 1]_t \oplus \dots \oplus [a + b - 1]_t$ begins at the fundamental doublet ($b - a + 1 = 2$) and closes at the six-crossing pion ceiling ($a + b - 1 = 6$), and equivalently the unique pair matching the cleared generation half-sums $2a = 3 + 3$ and $2b = 3 + 5$.*

3. *(Unique coincidence locus of pion-anchored and predecessor fusion rules.) For every half-sum index $h \in \mathbb{N}$ with $h \ge 2$, the pion-anchored fusion pair $(3, h)$ coincides with the adjacent predecessor pair $(h - 1, h)$ if and only if $h = 4$.*

4. *(Cleared Dashen chiral decomposition and sign reversal.) For all $m_{K,0}^2, m_{\pi,0}^2, \Delta_K, \Delta_\pi \in R$,*

   $$
     \mathcal{S}_{\mathrm{EM}}(m_{K,0}^2, m_{\pi,0}^2, \Delta_K, \Delta_\pi)
     \;=\;
     m_{\pi,0}^2 (\Delta_K - \Delta_\pi) \;-\; (m_{K,0}^2 - m_{\pi,0}^2)\,\Delta_\pi.
   $$

   *Whenever $m_{\pi,0}^2 < m_{K,0}^2$ and $0 < \Delta$ in $R$, an equal chiral-limit electromagnetic shift $\Delta_K = \Delta_\pi = \Delta$ \cite{dashen1969} yields $\mathcal{S}_{\mathrm{EM}}(m_{K,0}^2, m_{\pi,0}^2, \Delta, \Delta) = -(m_{K,0}^2 - m_{\pi,0}^2)\Delta < 0$, whereas $0 < \mathcal{S}_{\mathrm{EM}}(m_{K,0}^2, m_{\pi,0}^2, \Delta_K, \Delta_\pi)$ holds if and only if $m_{K,0}^2 \Delta_\pi < m_{\pi,0}^2 \Delta_K$.*

5. *(Division-free order-$2$ jet equivalence of substrate radiative factors.) For every $h \in R$, the cleared cubic logarithmic jet $4 + 4h - 2h^2 + h^3$ (representing $4\bigl(1 + \ln(1 + h)\bigr)$ through order $h^3$) agrees through order $h^2$ with both the cleared square-root factor $\sqrt{1 + 2h}$ and the $[1/1]$ Padé factor $1 + h/(1 + h/2)$, separating only at quartic order in the cleared residuals:*

   $$
     4(2 + 2h - h^2 + h^3)^2 - 16(1 + 2h) \;=\; h^4(20 - 8h + 4h^2),
     \qquad
     (2 + h)(4 + 4h - 2h^2 + h^3) - 4(2 + 3h) \;=\; h^4.
   $$

**Proof.** Items 1, 4, and 5 are polynomial identities and strict inequalities over $R$, while items 2 and 3 are linear arithmetic equivalences over $\mathbb{N}$.

For item 1, unfolding the three-term Chebyshev recursion gives $[2]_t = t$, $[3]_t = t^2 - 1$, $[4]_t = t^3 - 2t$, $[5]_t = t^4 - 3t^2 + 1$, and $[6]_t = t^5 - 4t^3 + 3t$. Multiplying out gives $[3]_t[4]_t = (t^2 - 1)(t^3 - 2t) = t^5 - 3t^3 + 2t = t + (t^3 - 2t) + (t^5 - 4t^3 + 3t) = [2]_t + [4]_t + [6]_t$, and $[2]_t[3]_t = t(t^2 - 1) = t^3 - t = [2]_t + [4]_t$, whose difference is $[6]_t$.

For item 2, under $1 \le a < b$ one has $b - a \ge 1$ and $a + b \ge 3$, so natural-number subtraction is exact: $b - a + 1 = 2$ is equivalent to $b = a + 1$, and substituting $b = a + 1$ into $a + b - 1 = 6$ gives $2a = 6$, hence $a = 3$ and $b = 4$. Likewise $2a = 6$ and $2b = 8$ in $\mathbb{N}$ hold if and only if $(a, b) = (3, 4)$.

For item 3, for $h \ge 2$ the ordered-pair equality $(3, h) = (h - 1, h)$ reduces to $3 = h - 1$ with $h \ge 2$, which holds if and only if $h = 4$.

For item 4, expanding $(m_{K,0}^2 + \Delta_K)m_{\pi,0}^2 - m_{K,0}^2(m_{\pi,0}^2 + \Delta_\pi) = m_{\pi,0}^2 \Delta_K - m_{K,0}^2 \Delta_\pi$ and adding and subtracting $m_{\pi,0}^2 \Delta_\pi$ yields $m_{\pi,0}^2(\Delta_K - \Delta_\pi) - (m_{K,0}^2 - m_{\pi,0}^2)\Delta_\pi$. Setting $\Delta_K = \Delta_\pi = \Delta$ annihilates the first term; when $m_{\pi,0}^2 < m_{K,0}^2$ and $0 < \Delta$, both $m_{K,0}^2 - m_{\pi,0}^2$ and $\Delta$ are strictly positive in the strictly ordered ring $R$, so their negated product is strictly negative \cite{dashen1969}. The equivalence $0 < m_{\pi,0}^2 \Delta_K - m_{K,0}^2 \Delta_\pi \iff m_{K,0}^2 \Delta_\pi < m_{\pi,0}^2 \Delta_K$ is immediate from order-preserving addition of $m_{K,0}^2 \Delta_\pi$.

For item 5, expanding $4(2 + 2h - h^2 + h^3)^2 = 16 + 32h + 20h^4 - 8h^5 + 4h^6$ cancels $16(1 + 2h) = 16 + 32h$ through $h^3$, and expanding $(2 + h)(4 + 4h - 2h^2 + h^3) = 8 + 12h + h^4$ cancels $4(2 + 3h) = 8 + 12h$ through $h^3$. $\square$
