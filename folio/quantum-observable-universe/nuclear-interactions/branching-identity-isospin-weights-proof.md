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

**Step 4. Dividing, and the radical.** Dividing Steps 2 and 3 by $q + q^{-1}$ (nonzero for $q$ an indeterminate or a positive real) gives the two displayed identities. They hold for every $z$ and $q$, because nothing else was used. At $z = q^3/(q^2+1)$ the antisymmetric weight is $y_{(1^3)} = 0$, so Step 3 reads $\mu_- = y_{(2,1)}$. $\square$

Steps 2 and 3 are `mu_triplet_eq_branch` and `mu_singlet_eq_branch` in `QOU.QBeta.GramSignature`, each a single `linear_combination` with the coefficients used above; Step 4 at the radical is `mu_singlet_eq_y21_of_radical` and its triplet companion `mu_triplet_eq_one_sub_y21_of_radical`.
