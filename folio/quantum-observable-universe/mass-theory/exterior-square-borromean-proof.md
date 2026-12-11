$V_{\mathrm{nat}} = \mathbb{C}^{10}$ as $S_{10}$-module decomposes as
$V_{(10)} \oplus V_{(9,1)}$ (trivial $\oplus$ standard).  Hence

$$
\Lambda^2 V_{\mathrm{nat}} = \Lambda^2(V_{(10)} \oplus V_{(9,1)})
= V_{(10)} \otimes V_{(9,1)} \;\oplus\; \Lambda^2 V_{(9,1)}.
$$

Since $V_{(10)} \otimes V_{(9,1)} = V_{(9,1)}$ (trivial tensor anything = same),
this gives

$$
\Lambda^2 V_{\mathrm{nat}} = V_{(9,1)} \;\oplus\; \Lambda^2 V_{(9,1)}.
$$

For the second summand: $\Lambda^2$ of the standard rep of $S_n$
(of dimension $n - 1$) is the irreducible representation indexed
by the partition $(n - 2, 1, 1)$, of dimension $\binom{n - 1}{2}$.
This is the classical theorem that the exterior powers of the standard
representation are irreducible and are the hook representations
\cite{fulton-harris1991}, cited here and not re-proved. Irreducibility
comes from the character: the character of $\Lambda^k$ of the standard
representation has norm $1$ in the character inner product.
For $n = 10$: $\Lambda^2 V_{(9,1)} = V_{(8,1,1)}$ of dimension
$\binom{9}{2} = 36$.

Total dimension: $9 + 36 = 45 = \binom{10}{2}$.

**Corollary (Borromean interpretation).**
*The integer $45$ in the $\alpha_{EM}$ formula
([alpha-em-categorical-trace](#rem:alpha-em-categorical-trace))
counts unordered pairs of the $10$ strands in $V_{\mathrm{nat}}$.
This is the **dimension of the strand-pair coupling representation**
— precisely the algebraic shadow of the Borromean linking
([borromean-baryon-interpretation](#rem:borromean-baryon-interpretation))
where each pair of three strands forms a Borromean cycle.*

**Origin of $V_{\mathrm{nat}}^{10}$.**

The :refterm[atomic braid]{#atomic-braid} for a 4-nucleon system (e.g. $^4$He) lives on $3 \cdot 4 = 12$
strands; for a 3-nucleon system on $9$.  The "10" comes from the
**combined leptonic + baryonic strand structure**: 9 quark strands
(3 nucleons $\times$ 3 quarks) + 1 lepton strand $\to$ 10 total.
The pair-count $\binom{10}{2} = 45$ then enumerates all
strand-strand couplings, including **lepton-quark crossings** which
mediate the EM coupling. $\square$
