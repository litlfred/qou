**Proof.** The scaling law says that the deviation of $\nabla_q$ from the Reeb-flow term $\Theta$ is the deviation of $\nabla$ from $\Theta$, divided by $q$; it is written with $q$ on the other side so that no inverse appears. Because $q$ is a unit, multiplication by $q$ on a hom-set is a bijection, with inverse multiplication by $q^{-1}$. So the law fixes $\nabla_q - \Theta$, hence $\nabla_q$, and solving it recovers the defining formula. Everything below takes place in the $R$-module $\mathrm{Hom}(A, A \otimes \Omega^1)$.

**The scaling law forces the formula.** Suppose $q\,(\nabla_q - \Theta) = \nabla - \Theta$. Multiplying by $q^{-1}$ and using $q^{-1}q = 1$ gives $\nabla_q - \Theta = q^{-1}(\nabla - \Theta)$. Adding $\Theta$ back and collecting the two multiples of $\Theta$,
$$
  \nabla_q \;=\; q^{-1}\nabla - q^{-1}\Theta + \Theta \;=\; q^{-1}\nabla + (1 - q^{-1})\,\Theta .
$$

**The formula satisfies the scaling law.** Conversely, if $\nabla_q = q^{-1}\nabla + (1 - q^{-1})\Theta$, then subtracting $\Theta$ leaves $\nabla_q - \Theta = q^{-1}(\nabla - \Theta)$, and multiplying by $q$ with $q q^{-1} = 1$ gives back $\nabla - \Theta$. So the scaling law and the formula are equivalent.

**Uniqueness.** If two morphisms both obey the scaling law for the same $(\nabla, \iota_\xi\nabla, \theta_\nabla, q)$, each equals $q^{-1}\nabla + (1 - q^{-1})\Theta$ by the first step, so they are equal. For two $q$-connections characterised by the scaling law on the same objects, with the same $\nabla$, $\iota_\xi\nabla$, $\theta_\nabla$, $q$ and $q^{-1}$, every data field then agrees, and the remaining fields, the relation $q\,q^{-1} = 1$ and the scaling law itself, are propositions, any two witnesses of which are equal. So the two $q$-connections coincide.

**Agreement with the definition.** A categorical $q$-connection specifies $\nabla_q$ by the formula $q^{-1}\nabla + (1 - q^{-1})(\iota_\xi\nabla \mathbin{;} \theta_\nabla)$. By the second step, that morphism obeys the scaling law. The defining formula is therefore not an extra choice: it is the unique solution of an equation stated without inverses. $\square$
