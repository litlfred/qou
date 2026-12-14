$V_{\mathrm{nat}} = \mathbb{C}^{10}$ as $S_{10}$-module decomposes as
$V_{(10)} \oplus V_{(9,1)}$ (trivial $\oplus$ standard).  Hence

$$
\Lambda^2 V_{\mathrm{nat}} = \Lambda^2(V_{(10)} \oplus V_{(9,1)})
= V_{(10)} \otimes V_{(9,1)} \;\oplus\; \Lambda^2 V_{(9,1)}.
$$

Here $\Lambda^2 V_{(10)} = 0$ because $V_{(10)}$ is one-dimensional, so
$\Lambda^2(A \oplus B) = \Lambda^2 A \oplus (A \otimes B) \oplus \Lambda^2 B$
leaves only the two summands shown. Since $V_{(10)} \otimes V_{(9,1)} = V_{(9,1)}$
(tensoring with the trivial representation changes nothing), this gives

$$
\Lambda^2 V_{\mathrm{nat}} = V_{(9,1)} \;\oplus\; \Lambda^2 V_{(9,1)}.
$$

For the second summand: $\Lambda^2$ of the standard rep of $S_n$
(of dimension $n - 1$) is irreducible \cite[Prop. 3.12]{fulton-harris1991},
and it is the hook representation indexed by $(n - 2, 1, 1)$
\cite[Ex. 4.6]{fulton-harris1991}, of dimension $\binom{n - 1}{2}$.
For $n = 10$: $\Lambda^2 V_{(9,1)} = V_{(8,1,1)}$ of dimension
$\binom{9}{2} = 36$.

Total dimension: $9 + 36 = 45 = \binom{10}{2}$. $\square$

**Remarks (not part of the proof).**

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
mediate the EM coupling.
