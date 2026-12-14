The idea is that a Markov trace on $H_3(q)$ is fixed by three numbers, the Wedderburn weights $y_{(3)}, y_{(2,1)}, y_{(1^3)}$, and the two normalisations $\mathrm{tr}_M(1) = 1$ and $\mathrm{tr}_M(\sigma) = z$ are two linear equations in them. Each isospin scalar is a combination of these two equations chosen so that one weight drops out. What is left is a sum of two weights, and those are the two branches of the Bratteli diagram.

Recall $\mu_+ = (z + q^{-1})/(q + q^{-1})$ and $\mu_- = (q - z)/(q + q^{-1})$.

**Step 1. The two normalisations.** The characters of the three irreducible modules take the values $\chi(1) = (1, 2, 1)$ (the dimensions) and $\chi(\sigma) = (q,\ q - q^{-1},\ -q^{-1})$ (the trace of a generator: $q$ on the symmetric line, $-q^{-1}$ on the antisymmetric line, and the sum of both eigenvalues on the two-dimensional module). Expanding $\mathrm{tr}_M = \sum_\lambda y_\lambda \chi^\lambda$ gives
$$
  y_{(3)} + 2y_{(2,1)} + y_{(1^3)} = 1,
  \qquad
  q\,y_{(3)} + (q - q^{-1})\,y_{(2,1)} - q^{-1}\,y_{(1^3)} = z .
$$

**Step 2. The triplet scalar.** Take minus the second equation minus $q^{-1}$ times the first. The coefficient of $y_{(1^3)}$ is $q^{-1} - q^{-1} = 0$, and the other two coefficients are both $-(q + q^{-1})$:
$$
  z + q^{-1} = (q + q^{-1})\bigl(y_{(3)} + y_{(2,1)}\bigr).
$$

**Step 3. The singlet scalar.** Take the second equation minus $q$ times the first. Now the coefficient of $y_{(3)}$ vanishes, and
$$
  q - z = (q + q^{-1})\bigl(y_{(2,1)} + y_{(1^3)}\bigr).
$$

**Step 4. Dividing.** Dividing Steps 2 and 3 by $q + q^{-1}$, which is nonzero by hypothesis, gives the two displayed identities. They hold for every $z$ and $q$, because nothing else was used.

**Step 5. Why the antisymmetric weight vanishes at convention D.** Two equations cannot fix three weights, so a third trace value is needed, and the useful one is $e^- = \sigma_0\sigma_1\sigma_0$: its character is $q^3$ on $(3)$, $-q^{-3}$ on $(1^3)$ and $0$ on $(2,1)$, so the hypothesis $\mathrm{tr}_M(e^-) = (q - q^{-1})z^2 + z$ is a third linear equation, $q^3 y_{(3)} - q^{-3} y_{(1^3)} = (q - q^{-1})z^2 + z$, that does not involve $y_{(2,1)}$ at all. Now solve the system for $y_{(1^3)}$. The second equation of Step 1 determines $y_{(2,1)}$ only if its coefficient $q - q^{-1}$ is nonzero, which is the hypothesis $q^2 - 1 \neq 0$ (at $q^2 = 1$ the algebra degenerates to the group algebra of $S_3$ and the $\sigma$ row stops separating the blocks). Eliminating $y_{(3)}$ and $y_{(2,1)}$ and clearing the powers of $q$ leaves the closed form
$$
  y_{(1^3)}\,(q^2 + 1)(q^4 + q^2 + 1) \;=\; q^2\,(z - q)\,\bigl(z(q^2 + 1) - q^3\bigr).
$$
Its right-hand side is a product with two roots in $z$: $z = q$, the trivial trace, and $z(q^2 + 1) = q^3$, convention D. At convention D the right-hand side is $0$, and since $(q^2+1)(q^4+q^2+1) \neq 0$ the weight $y_{(1^3)}$ is $0$. Putting this into Step 3 gives $\mu_- = y_{(2,1)}$. So convention D is not merely compatible with a vanishing antisymmetric weight: it is the one non-trivial Markov parameter that produces it. $\square$

Steps 2 and 3 are `mu_triplet_eq_branch` and `mu_singlet_eq_branch` in `QOU.QBeta.GramSignature`, each a single `linear_combination` with the coefficients used above. Step 5 is `antisym_weight_closed_form` (the elimination, done by one `linear_combination` after clearing denominators) and `antisym_weight_eq_zero_of_conventionD`. `branching_identity_isospin_weights_package` bundles the two identities and the convention-D clause in the form stated.
