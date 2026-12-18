**Proof.** The normalising factor $a^{-m} b^{-e}$ counts strands with $a$ and crossings with $b$. Each Markov move changes the trace by a known factor and changes $m$ and $e$ by known steps, and the two relations $ab = z$ and $b^{-1}a = z_-$ are exactly what makes the two changes cancel.

*Conjugation.* The trace is cyclic, $\mathrm{tr}_M(XY) = \mathrm{tr}_M(YX)$, so $\mathrm{tr}_M(uXu^{-1}) = \mathrm{tr}_M(Xu^{-1}u) = \mathrm{tr}_M(X)$. Conjugation by any unit $u$, in particular by the image of a braid on the same strands, changes neither $m$ nor $e$, so the factor is unchanged.

*Positive stabilisation.* For $X \in H_m$ the Markov rule gives $\mathrm{tr}_M(X\sigma_m) = z\,\mathrm{tr}_M(X)$. The new element sits on one more strand with one more positive crossing, so the factor becomes $a^{-(m+1)}b^{-(e+1)} = a^{-m}b^{-e}\,(ab)^{-1} = a^{-m}b^{-e}\,z^{-1}$, which cancels the $z$.

*Negative stabilisation.* The quadratic relation gives $\sigma_m^{-1} = \sigma_m - h$, so $\mathrm{tr}_M(X\sigma_m^{-1}) = z\,\mathrm{tr}_M(X) - h\,\mathrm{tr}_M(X) = z_-\,\mathrm{tr}_M(X)$. Now the crossing is negative, and the factor becomes $a^{-(m+1)}b^{-(e-1)} = a^{-m}b^{-e}\,(b^{-1}a)^{-1} = a^{-m}b^{-e}\,z_-^{-1}$, which cancels the $z_-$.

*Isotopy invariance.* Markov's theorem \cite{markov1936} (with a detailed proof in \cite[Thm. 2.3]{birman1974}) says that two braids have isotopic closures exactly when a finite sequence of conjugations, stabilisations and their inverses joins them. Each move keeps $\widehat{\mathrm{tr}}$, so isotopic closures give equal values. $\square$
