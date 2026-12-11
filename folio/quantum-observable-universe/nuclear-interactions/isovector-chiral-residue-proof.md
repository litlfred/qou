The proposition is conditional: its hypothesis is the identification of the bar-odd binding component with the chiral residue, and the value of the chiral weight $\kappa$ is an open input tied to the identification `BWVacuumRowIsHecke`. Granting the hypothesis, the conclusion is a two-line computation, and the point of the proof is to see why the answer cannot depend on $A$.

**The hypothesis in formulas.** The identification states that the isovector part of the binding residual is the chiral weight times the isovector part of the writhe. By [the mirror-pair cancellation](#prop:mirror-baseline-cancellation) the writhe is $w = 4Z = 2A + 2(Z - N)$, whose part odd under $Z \leftrightarrow N$ is $2(Z - N)$. So the hypothesis reads

$$
  b(Z, N) = \kappa \cdot 2(Z - N)
$$

for every $(Z, N)$, with a single $\kappa$ that does not depend on $(Z, N)$.

**The mirror difference.** Applying the hypothesis at $(Z, N)$ and at $(N, Z)$,

$$
  b(Z, N) - b(N, Z) = 2\kappa(Z - N) - 2\kappa(N - Z) = 4\kappa\,(Z - N).
$$

**Why $A$ drops out.** The right-hand side depends on $(Z, N)$ only through $Z - N$, because the writhe's dependence on $A$ sits in its bar-even part $2A$, which the hypothesis does not couple to the binding, and which in any case cancels between mirror partners. Two mirror pairs with the same $Z - N$ therefore have the same mirror difference, whatever their mass numbers. The slope per unit of $Z - N$ is $4\kappa$, and it involves no parameter besides $\kappa$. Once $\kappa$ is fixed by the [chiral residue](#conj:chirality-residue-mass-term), the slope follows with nothing left to adjust.
