Let $R$ be a commutative ring and $q, q^{-1} \in R$. Put $[3]_q = q^2 + 1 + q^{-2}$, $[4]_q = q^3 + q + q^{-1} + q^{-3}$ and $r = [3]_q[4]_q$, the kaon--pion core of [the strange fusion-pair theorem](#meqou-standard-model:thm:strange-fusion-pair-selection-and-dashen-shift). Let $B, m_u, m_d, m_s \in R$, and write $M^2_{\pi^0}, M^2_{\pi^+}, M^2_{K^+}, M^2_{K^0} \in R$ for the squared meson masses with the electromagnetic shifts removed. Assume:

- *(GMOR at leading order.)* $M^2_{\pi^0} = M^2_{\pi^+} = B(m_u + m_d)$, $M^2_{K^+} = B(m_u + m_s)$ and $M^2_{K^0} = B(m_d + m_s)$ \cite{gellmannoakesrenner1968,weinberg1977-quark-masses}. This is external physics, not a result of the paper.
- *(The core is the QCD mass ratio.)* The bare core $m^2_{K,0}/m^2_{\pi,0} = r$ of [the strange fusion-pair theorem](#meqou-standard-model:thm:strange-fusion-pair-selection-and-dashen-shift), whose (3,4) pair is the Selected row :refterm[N40]{#meqou-foundations:named-choice-n40}, is the ratio of these electromagnetism-free masses. This identification is named here; no other block states it.

Then:

1. **Isospin-averaged kaon.** If $M^2_{K^0} + M^2_{K^+} = 2r\,M^2_{\pi^0}$, then
   $$
   B\bigl(2 m_s - (2[3]_q[4]_q - 1)(m_u + m_d)\bigr) = 0,
   $$
   and if $B$ is not a zero divisor,
   $$
   2 m_s = (2[3]_q[4]_q - 1)(m_u + m_d), \qquad \text{that is}\qquad m_s/\hat m = 2[3]_q[4]_q - 1,\quad \hat m = \tfrac12(m_u + m_d)\ \text{where $2$ is invertible}.
   $$
2. **Charged pair.** If instead $M^2_{K^+} = r\,M^2_{\pi^+}$, then $B\bigl(2 m_s - (2r - 1)(m_u + m_d) - (m_d - m_u)\bigr) = 0$. The clean form of item 1 needs either the isospin-averaged reading or $m_u = m_d$; otherwise there is a correction of first order in $m_d - m_u$.
3. **The retired postulate.** Under the hypotheses of item 1, the postulate $2m_s = 3[3]_q^2(m_u + m_d)$ gives $B(m_u + m_d)\bigl(3[3]_q^2 - 2[3]_q[4]_q + 1\bigr) = 0$. At $q = 1$ the last factor is $27 - 23 = 4$.

Item 1 is the strange half of the light-quark premise P7 of [the heavy-quark comparison](#rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison) and the ratio $S$ in item 4 of [the dimension-five Weinberg and chiral theorem](#thm:weinberg-dim5-rg-and-chiral-ckm-alpha). It replaces the postulate of item 3, which item 3 shows cannot hold together with the core and leading-order GMOR unless $B(m_u + m_d) = 0$, whenever the factor $3[3]_q^2 - 2[3]_q[4]_q + 1$ is not a zero divisor (at $q = 1$ it is $4$).

The ratio $m_s/\hat m$ read off meson masses depends on the chiral order and on the scheme. At next-to-leading order the Kaplan--Manohar reparametrisation leaves only the ellipse parameter $Q^2$ invariant \cite{kaplan-manohar1986,leutwyler1996-ratios}, and the leading-order meson ratio differs from the full ratio by an amount that is not small \cite{leutwyler2009-light-quark-masses}. Item 1 therefore fixes the leading-order meson-scheme ratio, not an $\overline{\mathrm{MS}}$ value.
