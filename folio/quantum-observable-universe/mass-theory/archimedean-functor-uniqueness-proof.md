By (C1), $\tau_{\text{arch}}$ restricts to a homomorphism of abelian
groups $B(\mathbb{C}) \to \mathbb{R}$, and the function
$f(z) := \tau_{\text{arch}}([z])$ on $\mathbb{C} \setminus \{0,1\}$ is
continuous and antisymmetric. For admissible $x, y$ the five-term
element
$$
  [x] - [y] + \left[\tfrac{y}{x}\right]
  - \left[\tfrac{1-y^{-1}}{1-x^{-1}}\right]
  + \left[\tfrac{1-y}{1-x}\right]
$$
is zero in $B(\mathbb{C})$ by definition of the Bloch group, and
applying the homomorphism $\tau_{\text{arch}}$ shows that $f$ satisfies
the pentagon identity. Hypothesis (C2) therefore gives a real constant
$c$ with $f = c\,D$. This is the step the Lean checks
(`archimedean_functor_uniqueness_blochD`), and there (C2) is not an
assumption: Bloch-Suslin rigidity for the full-plane Bloch-Wigner function
is a proved instance (`blochSuslinRigidity_blochD`). The domain matters.
Conjugation symmetry $D(\bar z) = -D(z)$ forces every solution to vanish on
the real line, so the uniqueness has content only off it, which is why the
argument runs over $\mathbb{C} \setminus \{0,1\}$. The symbols $[z]$ generate $B(\mathbb{C})$, so a
homomorphism $B(\mathbb{C}) \to \mathbb{R}$ is determined by its values
on them; hence $\tau_{\text{arch}}$ coincides on $B(\mathbb{C})$ with the
homomorphism induced by $c\,D$. Any two functionals satisfying (C1)
thus differ on $B(\mathbb{C})$ by the ratio of their constants, which is
the claimed uniqueness up to a single real scalar.

The constant is fixed by the displayed limit requirement once
$\lim_{q \to 1}\tau_{\text{arch}}(\Phi_q(z)) = \tau_{\text{arch}}([z])$,
which is the content of the archimedean-limit hypothesis of the opening
banner: the requirement then reads $c\,D = D$, and since $D$ is not
identically zero, $c = 1$. Agreement at one point where $D \neq 0$ is
enough; the Lean takes $z = i$, where $D(i) > 0$, and concludes
$\tau_{\text{arch}} = D$ on all of $\mathbb{C} \setminus \{0,1\}$
(`archimedean_functor_eq_blochD`). What stays open is the archimedean-limit
hypothesis itself, which is what supplies that agreement. $\square$
