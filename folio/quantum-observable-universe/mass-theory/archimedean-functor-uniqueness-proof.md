By (C1), $\tau_{\text{arch}}$ restricts to a homomorphism of abelian
groups $B(\mathbb{C}) \to \mathbb{R}$, and the function
$f(z) := \tau_{\text{arch}}([z])$ on $\mathbb{C} \setminus \{0,1\}$ is
continuous and has the two Bloch-Wigner symmetries. For admissible $x, y$ the five-term
element
$$
  [x] - [y] + \left[\tfrac{y}{x}\right]
  - \left[\tfrac{1-x^{-1}}{1-y^{-1}}\right]
  + \left[\tfrac{1-x}{1-y}\right]
$$
is zero in $B(\mathbb{C})$ by definition of the Bloch group, and
applying the homomorphism $\tau_{\text{arch}}$ shows that $f$ satisfies
the five-term relation in Suslin's orientation. The rigidity theorem (C2) therefore gives a real constant
$c$ with $f = c\,D$. (C2) is not an extra assumption: Bloch-Suslin
rigidity is a theorem for the Bloch-Wigner function on the full plane. The domain matters.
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
which is hypothesis (L): the requirement then reads $c\,D = D$, and since $D$ is not
identically zero, $c = 1$. Agreement at one point where $D \neq 0$ is
enough; taking $z = i$, where $D(i) > 0$, gives
$\tau_{\text{arch}} = D$ on all of $\mathbb{C} \setminus \{0,1\}$. Hypothesis (L) is the open conjecture [on the archimedean limit](#conj:dilogarithm-archimedean-limit); the proposition holds conditionally on it. $\square$
