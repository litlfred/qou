By (C1), $\tau_{\text{arch}}$ restricts to a homomorphism of abelian
groups $\mathcal{P}(\mathbb{C}) \to \mathbb{R}$ on the pre-Bloch group (the free abelian group on the symbols $[z]$ modulo the five-term relations; the Bloch group $B(\mathbb{C})$ is a subgroup of it), and the function
$f(z) := \tau_{\text{arch}}([z])$ on $\mathbb{C} \setminus \{0,1\}$ is
continuous and has the symmetries $f(z^{-1})=-f(z)$ and $f(\bar z)=-f(z)$. For admissible $x, y$ the five-term
element
$$
  [x] - [y] + \left[\tfrac{y}{x}\right]
  - \left[\tfrac{1-x^{-1}}{1-y^{-1}}\right]
  + \left[\tfrac{1-x}{1-y}\right]
$$
is zero in $B(\mathbb{C})$ by definition of $\mathcal{P}(\mathbb{C})$, and
applying the homomorphism $\tau_{\text{arch}}$ shows that $f$ satisfies
the pentagon identity. Hypothesis (C2) therefore gives a real constant
$c$ with $f = c\,D$. The symbols $[z]$ generate $\mathcal{P}(\mathbb{C})$, so a
homomorphism $\mathcal{P}(\mathbb{C}) \to \mathbb{R}$ is determined by its values
on them; hence $\tau_{\text{arch}}$ coincides on $\mathcal{P}(\mathbb{C})$, and so on $B(\mathbb{C})$, with the
homomorphism induced by $c\,D$. Any two functionals satisfying (C1)
thus differ on $\mathcal{P}(\mathbb{C})$ by the ratio of their constants, which is
the claimed uniqueness up to a single real scalar.

The constant is fixed by the displayed limit requirement once
$\lim_{q \to 1}\tau_{\text{arch}}(\Phi_q(z)) = \tau_{\text{arch}}([z])$,
which is the content of the archimedean-limit hypothesis of the opening
banner: the requirement then reads $c\,D = D$, and since $D$ is not
identically zero, $c = 1$. $\square$

In Lean, (C2) is the instance `QOU.Archimedean.blochSuslinRigidity_blochD`, and the uniqueness step is `QOU.Archimedean.archimedean_functor_uniqueness_complex`. That theorem takes the three parts of (C1) as hypotheses and returns the constant $c$ with $f=c\,D$ on $\mathbb{C}\setminus\{0,1\}$.
