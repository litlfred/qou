*Let $\Sigma_4$ be Bring's surface ([Bring's surface](#def:brings-surface)), of genus $4$ with $\mathrm{Aut}(\Sigma_4) \cong S_5$. For $k \geq 1$ let $F_k$ be the Seifert surface of the torus link $T(2,2k)$ given by Seifert's algorithm on $\sigma^{2k}$: genus $k-1$, two boundary curves. Suppose $F_k$ embeds in $\Sigma_4$ so that each boundary curve is null-homologous and not null-homotopic in $\Sigma_4$. Such an embedding exists if and only if*

$$
  k \in \{1,\, 2,\, 3\},
$$

*that is, for $T(2,2)$, $T(2,4)$ and $T(2,6)$. The same three values are exactly those for which $S_5$ has an element of order $2k$, the order of the Milnor monodromy $\operatorname{lcm}(2,2k) = 2k$ ([the $S_5$ tests](#prop:s5-equivariant-torus-knots)).*

*Hence, if a lepton generation is a link $T(2,2k)$ whose components stay null-homologous on the aether, as every knot is in $S^3$, there are exactly three generations.*

The bound uses only $g = 4$. The agreement with the orders of $S_5$ is numerical only: realising the Milnor monodromy of $T(2,2k)$ by an automorphism of Bring's surface fails for $k = 2$ and $k = 3$ (fixed-point count, Lean `EvenLadderMonodromyFixedPoints`), so the $S_5$ order test is not a second derivation.
