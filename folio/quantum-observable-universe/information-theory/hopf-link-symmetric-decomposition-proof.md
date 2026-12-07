**Proof.** The generator $\sigma_1$ of $H_2(q)$ has two eigenvalues, $q$ and
$-q^{-1}$, with eigenprojectors $e_+$ and $e_-$. Any polynomial in $\sigma_1$ acts
on each eigenspace by the same polynomial of the eigenvalue, so $\sigma_1^2$
acts by $q^2$ on one and by $q^{-2}$ on the other. The proof makes this precise
with the two projectors.

Put $e_+ = (\sigma_1 + q^{-1})/[2]_q$ and $e_- = (q - \sigma_1)/[2]_q$. Then
$e_+ + e_- = 1$, and the Hecke relation $\sigma_1^2 = (q - q^{-1})\sigma_1 + 1$,
rewritten as $(\sigma_1 - q)(\sigma_1 + q^{-1}) = 0$, gives $\sigma_1 e_+ = q\,e_+$
and $\sigma_1 e_- = -q^{-1}e_-$. Hence
$\sigma_1^2 = \sigma_1^2(e_+ + e_-) = q^2 e_+ + q^{-2}e_-$. Multiplying by $[2]_q$
gives the cleared form $[2]_q\sigma_1^2 = q^2(\sigma_1 + q^{-1}) + q^{-2}(q - \sigma_1)$.
As a check, the right-hand side is
$(q^2 - q^{-2})\sigma_1 + q + q^{-1} = [2]_q\bigl((q - q^{-1})\sigma_1 + 1\bigr)$,
which is $[2]_q\sigma_1^2$ by the Hecke relation. The identity needs only that
$q$ is a unit, for the cleared form, and that $[2]_q$ is a unit, for the
projector form; it is checked in Lean as
`QOU.HopfSymmetric.hopf_symmetric_decomposition`. $\square$
