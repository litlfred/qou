**$\mathfrak{Q}_\beta$ categorical-derivation precision ladder.**
This derives the free-neutron $\beta$-decay Q-value $\mathfrak{Q}_\beta$ at the :refterm[aether]{#aether} $q_0$ via a four-rung categorical recursion. Residuals are quoted as $(\mathfrak{Q}_\beta^{\mathrm{cat}} - \mathfrak{Q}_\beta^{\mathrm{CODATA}}) / \mathfrak{Q}_\beta^{\mathrm{CODATA}}$, and the ladder approaches CODATA \cite{codata2022} from above, so every rung is positive. At the muon-pinned ($\mathrm{Cal}_q$) parameter $q_0$, the five-rung series reaches a $+0.0071$ ppm residual against CODATA; at the canonical :refterm[proton]{#categorical-proton} pin the same five rungs give $+0.0377$ ppm. Both residuals hold only at the convention-C parameter $z_C$ used in $\alpha$ below. At the canonical $z = q^3/(q^2+1)$ the third coefficient moves from about $-2.07$ to about $-974$, and no ladder at the canonical $z$ has been built.

$$
\boxed{
  \mathfrak{Q}_\beta^{\mathrm{cat}}
   \;=\;
   \mathfrak{Q}_\beta^A \cdot
   \cos\!\bigl(\alpha - \tfrac{b\,\hbar_q^2}{2}\bigr) \cdot
   \bigl(1 - b^2 \hbar_q^4\bigr) \cdot
   \bigl(1 - 2 \, b^3 \hbar_q^6\bigr) \cdot
   \bigl(1 - 2\,b^4 \cdot b^4 \hbar_q^8\bigr) \cdot
   \bigl(1 - (b^2 + \tfrac{1}{2})\, b^5 \hbar_q^{10}\bigr) \cdot \cdots
}
$$

where:

- $\mathfrak{Q}_\beta^A = m_e \cdot |q^2 - 2q - 1| (q+1) / (2 q^3)$
  is the single-wrap Form A baseline;
- $\alpha = (z_C-1)h/2$ is the single-wrap eigenphase on $V_{(2,1)}$, taken at the convention-C Markov parameter $z_C = v/(v^2+1)$, where $v^2 = q$, not at the canonical $z = q^3/(q^2+1)$;
- $b = \sqrt{q^4+q^2+1}/(q^2+1)$ is the Hoefsmit off-diagonal coupling
  on $V_{(2,1)}$ (per [the cosine ansatz on $V_{(2,1)}$](#rem:hoefsmit-V21-cos-ansatz), on the [Hoefsmit matrices](#prop:hoefsmit-V21-cos-symmetrization));
- $\hbar_q = (q-1)/q$ is the aether :refterm[quantum Planck constant]{#quantum-planck-constant}.

The per-rung categorical sources, the truncation-order and error
analysis, the canonical precision ladder, the implication for the
$n{-}p$ mass split, and the open questions — together with the
Habiro-ring supersession note — are collected in
[the precision-ladder derivation context](#rem:q-beta-categorical-precision-ladder-context).
