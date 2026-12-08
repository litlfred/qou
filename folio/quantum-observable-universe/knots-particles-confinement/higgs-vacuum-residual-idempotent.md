Let $\mathbf{C}$ be a $K$-linear category over a field $K$, let $U, X$ be objects, and let

$$
  \varrho \colon U \to X, \qquad \varrho^{*} \colon X \to U, \qquad
  \varrho^{*} \circ \varrho \;=\; t \cdot \mathrm{id}_U, \quad t \in K^{\times}
$$

be a point / copoint pair with invertible pairing. Define

$$
  e \;:=\; t^{-1}\, \varrho \circ \varrho^{*} \colon X \to X,
  \qquad
  r \;:=\; \mathrm{id}_X - e .
$$

**(a) Vacuum idempotent and residual.**

1. $e \circ e = e$, $\;e \circ \varrho = \varrho$, $\;\varrho^{*} \circ e = \varrho^{*}$.
2. $r \circ r = r$, $\;e \circ r = r \circ e = 0$, $\;e + r = \mathrm{id}_X$.
3. $r \circ \varrho = 0$ and $\varrho^{*} \circ r = 0$: the residual annihilates the vacuum.

**(b) Symmetric / antisymmetric split of the two-vacuum residual.** Let $\sigma \colon Y \to Y$ satisfy $\sigma \circ \sigma = \mathrm{id}_Y$ and let $c \in K$ with $c + c = 1$ (so $\operatorname{char} K \neq 2$ and $c = \tfrac12$). Put $P_{+} = c\,(\mathrm{id}_Y + \sigma)$ and $P_{-} = c\,(\mathrm{id}_Y - \sigma)$. Then $P_\pm$ are idempotent, $P_{+} + P_{-} = \mathrm{id}_Y$, $P_{-} \circ P_{+} = 0$, $\sigma \circ P_{+} = P_{+}$, $\sigma \circ P_{-} = -P_{-}$, and $P_\pm$ commute with every endomorphism that commutes with $\sigma$.

Now let $\mathbf{C}$ be symmetric monoidal and monoidal-preadditive, $Y = X \otimes X$, $\sigma = \beta_{X,X}$, and let $R := \mathrm{id}_{X \otimes X} - e \otimes e$ be the residual of the two-vacuum idempotent. Then:

4. $e \otimes e$ and $R$ are idempotent, and both commute with $P_{\pm}$ (naturality of $\beta$).
5. $R = P_{+} \circ R + P_{-} \circ R$, where $P_{\pm} \circ R$ are idempotents and $(P_{-} \circ R) \circ (P_{+} \circ R) = 0$.
6. $R = r \otimes e + e \otimes r + r \otimes r$.
7. $P_{+} \circ (r \otimes r)$ is an idempotent: the symmetric square of the residual.

**(c) Traces.** Let $\mathrm{tr}$ assign to each endomorphism a scalar in $K$, additively, $K$-homogeneously and cyclically: $\mathrm{tr}(g \circ f) = \mathrm{tr}(f \circ g)$ for $f \colon Y \to Z$, $g \colon Z \to Y$. Then

8. $\mathrm{tr}(e) = \mathrm{tr}(\mathrm{id}_U)$ and $\mathrm{tr}(r) = \mathrm{tr}(\mathrm{id}_X) - \mathrm{tr}(\mathrm{id}_U)$. In particular, for $U = \mathbf{1}$ and $\mathrm{tr}(\mathrm{id}_{\mathbf{1}}) = 1$, $\mathrm{tr}(e) = 1$, whatever $X$ is.

Items 1–7 use no rigidity, trace or pivotal structure. Item 8 takes the trace as a hypothesis with the three stated properties; it does not construct the pivotal trace of a particular category. In a :refterm[rigid category]{#rigid-category} $\varrho^{*}$ would come from $\varrho$ through a self-duality of $X$; the statements above need only the scalar identity $\varrho^{*} \circ \varrho = t \cdot \mathrm{id}_U$.

*Proof.* Two identities carry everything: the scalar pairing $\varrho^{*} \circ \varrho = t \cdot \mathrm{id}_U$ and the involution $\sigma \circ \sigma = \mathrm{id}_Y$. The factor $t^{-1}$ in $e$ is chosen so that the loop $\varrho^{*}\varrho$ that appears whenever $\varrho\varrho^{*}$ meets itself contributes exactly $t$ and cancels; the factor $c$ in $P_{\pm}$ plays the same role for $\sigma$. Every item is one of these two cancellations, or bilinearity, or the fact that two commuting idempotents compose to an idempotent.

*(a)* The loop gives $e \circ e = t^{-2}\,\varrho\,(\varrho^{*}\varrho)\,\varrho^{*} = t^{-1}\varrho\varrho^{*} = e$, and in the same way $e \circ \varrho = t^{-1}\varrho\,(\varrho^{*}\varrho) = \varrho$ and $\varrho^{*} \circ e = \varrho^{*}$: item 1. Since $e$ is idempotent, so is $r = \mathrm{id}_X - e$, because $r \circ r = \mathrm{id}_X - 2e + e \circ e = r$; and $e \circ r = e - e \circ e = 0 = r \circ e$, while $e + r = \mathrm{id}_X$ by definition: item 2. Item 3 is item 1 rewritten: $r \circ \varrho = \varrho - e \circ \varrho = 0$ and $\varrho^{*} \circ r = \varrho^{*} - \varrho^{*} \circ e = 0$.

*(b)* From $\sigma \circ \sigma = \mathrm{id}_Y$, $(\mathrm{id}_Y \pm \sigma)^2 = 2(\mathrm{id}_Y \pm \sigma)$ and $(\mathrm{id}_Y - \sigma)(\mathrm{id}_Y + \sigma) = 0$. Hence $P_{\pm}^2 = c(c + c)(\mathrm{id}_Y \pm \sigma) = P_{\pm}$, $P_{-} \circ P_{+} = 0$ and $P_{+} + P_{-} = (c + c)\,\mathrm{id}_Y = \mathrm{id}_Y$; also $\sigma \circ P_{\pm} = c(\sigma \pm \mathrm{id}_Y) = \pm P_{\pm}$. An endomorphism that commutes with $\sigma$ commutes with $\mathrm{id}_Y \pm \sigma$, hence with $P_{\pm}$.

*Items 4–7.* The symmetry is an involution, $\beta_{X,X} \circ \beta_{X,X} = \mathrm{id}_{X \otimes X}$, and by naturality $\beta_{X,X} \circ (f \otimes f) = (f \otimes f) \circ \beta_{X,X}$ for every $f \colon X \to X$; so (b) applies to $\sigma = \beta_{X,X}$, and every $f \otimes f$ commutes with $P_{\pm}$. Item 4: $(e \otimes e) \circ (e \otimes e) = (e \circ e) \otimes (e \circ e) = e \otimes e$, and $R = \mathrm{id} - e \otimes e$ is then idempotent as $r$ was in (a); both commute with $\beta_{X,X}$, hence with $P_{\pm}$. Item 5: $R = (P_{+} + P_{-}) \circ R = P_{+} \circ R + P_{-} \circ R$; each $P_{\pm} \circ R$ is a composite of two commuting idempotents, hence idempotent, and $(P_{-} \circ R) \circ (P_{+} \circ R) = P_{-} \circ P_{+} \circ R \circ R = 0$ after moving $R$ past $P_{+}$. Item 6: expand $\mathrm{id}_{X \otimes X} = (e + r) \otimes (e + r)$ by bilinearity of $\otimes$ and subtract $e \otimes e$. Item 7: $r \otimes r$ is idempotent by item 2 and commutes with $P_{+}$ by naturality, so $P_{+} \circ (r \otimes r)$ is again a composite of commuting idempotents.

*(c)* Cyclicity lets the trace move $\varrho$ past $\varrho^{*}$: $\mathrm{tr}(e) = t^{-1}\,\mathrm{tr}(\varrho \circ \varrho^{*}) = t^{-1}\,\mathrm{tr}(\varrho^{*} \circ \varrho) = t^{-1}\,\mathrm{tr}(t\,\mathrm{id}_U) = \mathrm{tr}(\mathrm{id}_U)$, and additivity gives $\mathrm{tr}(r) = \mathrm{tr}(\mathrm{id}_X) - \mathrm{tr}(e)$. For $U = \mathbf{1}$ with $\mathrm{tr}(\mathrm{id}_{\mathbf{1}}) = 1$ this is $\mathrm{tr}(e) = 1$: item 8.

All eight items, in Mathlib's diagrammatic order ($f \circ g$ is `g ≫ f`), are checked together in Lean as `QOU.QuantumObservableUniverses.PointCopoint.higgs_vacuum_residual_idempotent`. $\square$
