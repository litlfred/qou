Let $V$ be a strand of [degree](#meqou-foundations:def:strand-degree) $d \ge 2$ with trivial determinant in a braided category $\mathbf{C}$, let $L$ be a line, and let $V_y = V \otimes L^{\otimes y}$ with an integer $y \neq 0$. A **category after the choice of the vacuum** is a balanced braided category $\mathbf{C}'$ with duals, together with an additive functor $F \colon \mathbf{C} \to \mathbf{C}'$ that keeps tensor products, such that:

1. one letter of $V_y$ becomes the vacuum: $F(V_y) \cong \emptystrand \oplus V'$ for an object $V'$;
2. the line $\ell = F(L)$ crosses itself by a unit $\lambda$ that is not a root of unity.

An object $X$ of $\mathbf{C}'$ has *charge $n$* if $\ell$ meets it by the phase $\lambda^{2n}$, so that $\ell$ has charge $1$. The **:defterm[unbroken line]{#unbroken-line}** is $E = \ell^{\otimes dy}$, and the *electric charge* of $X$ is $Q = n/(dy)$, so that $E$ has $Q = 1$. The **:defterm[field of light]{#field-of-light}** acts on $X$ by the [phase operator](#meqou-foundations:def:strand-force) of $E$. On an object of charge $Q$ this is the number $u^{2Q}$, where $u = \lambda^{(dy)^2}$ is the crossing of $E$ with itself; written without fractions it is $\lambda^{2dy\,n}$.

**What it says.** Light turns the phase of everything that has a charge, in step with the charge. An object of charge zero is not turned. The phases of light commute with one another, so light does not turn light. The line $E$ itself has charge $1$ and is turned. The functor $F$ keeps objects, tensor products and duals. It is not asked to keep crossings, turns or loop values. So these are **new data** of $\mathbf{C}'$, and $\lambda$ is not computed from $\mathbf{C}$. This is a definition. It does not say that $\mathbf{C}'$ exists for a given $\mathbf{C}$, and it gives no strength of a force, since a phase has no length in it.

**In the Standard Model.** Here $d = 2$ and $y = 3m$, and the charged colour strand is $W_x$ with $x = -2m$. The two letters of $V_y$ are to have the charges $0$ and $6m$, so $F(V_y) \cong \emptystrand \oplus E$, and the letters of $W_x$ have the charge $-2m$. In units of $E$ these are $Q = 0$, $1$ and $-\tfrac13$. *Choice (crossing after the vacuum):*
$$
  \lambda^{48 m^2} = q .
$$
So $u = \lambda^{36m^2} = q^{3/4}$, with the root $q^{1/4} = \lambda^{12m^2}$. The exponent $48m^2$ is the sum of the squared charges of the five letters, $(6m)^2 + 3\,(2m)^2$. Before the choice of the vacuum the same sum over the hypercharges is $2\,(3m)^2 + 3\,(2m)^2 = 30m^2$, and $\mu^{30m^2} = q$ is [what the axioms give](#prop:strength-of-the-line). That the rule holds again after the choice of the vacuum is not derived. The number $\tfrac34$ is the coefficient along electric charge found in [the reading of that proposition](#rem:strength-of-the-line-reading).

**Not the photon.** [The photon](#def:photon) is a class of elements on three strands. How it is related to the field of light is open.
