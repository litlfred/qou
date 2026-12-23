The proposition makes three claims of different strength, and the argument treats them in turn: an algebraic splitting that holds for every commutative $A$, a Hopf structure that holds when $A$ is a commutative Hopf algebra, that is, the coordinate algebra of a group, and a negative statement about integrals that explains why no Frobenius form is asked for at the higher tower levels.

*The splitting.* The symmetric algebra $T(A) = \mathrm{Sym}_A(\Omega^1_{A/R})$ is graded, with $A$ in degree $0$ and $\Omega^1_{A/R}$ in degree $1$. The structure map $\ell\colon A \to T(A)$ is the inclusion of degree $0$, and the augmentation $r\colon T(A) \to A$ is the algebra map that sends every generator $\omega \in \Omega^1_{A/R}$ to $0$; it exists by the universal property of the symmetric algebra. Both are $R$-algebra maps, and $r \circ \ell = \mathrm{id}_A$ because $r$ is the identity in degree $0$. Dividing $T(A)$ by its part of degree $\ge 2$ leaves $A \oplus \Omega^1_{A/R}$ with $\Omega^1_{A/R}$ squaring to zero. The [jet object](#def:categorical-jet) has the same shape: by the [direct summand lemma](#lem:jet-prolongation-categorical-jet), $J^1(A) = (A \otimes A)/I^2$ is split over $A$ by $\ell(a) = [a \otimes 1]$ with kernel $I/I^2 = \Omega^1_{A/R}$, and $I/I^2$ squares to zero in $(A \otimes A)/I^2$. A split extension of $A$ by a square-zero ideal $M$ is the trivial extension $A \oplus M$, so the two descriptions agree and $J^1(A)$ is the degree-$\le 1$ truncation of $T(A)$.

*The Hopf structure for $A = \mathcal{O}(G)$.* The group law on $G$ differentiates to a group law on $TG$, and the task is to write this down on functions. Write $d\colon A \to \Omega^1_{A/R} \subset T(A)$ for the differential. The elements $\ell(a)$ and $da$ generate $T(A)$, and the universal properties of $\mathrm{Sym}$ and of $\Omega^1$ combine into one statement: to give an algebra map $F\colon T(A) \to C$ is to give an algebra map $f = F \circ \ell$ on $A$ and a linear map $\delta = F \circ d$ with $\delta(ab) = f(a)\,\delta(b) + f(b)\,\delta(a)$. So structure maps on $T(A)$ may be prescribed on generators, provided the second one obeys the Leibniz rule:
$$
  \Delta(\ell a) = (\ell \otimes \ell)(\Delta a), \quad
  \Delta(da) = (d \otimes \ell + \ell \otimes d)(\Delta a), \quad
  \varepsilon(da) = 0, \quad
  S(\ell a) = \ell(S a), \quad
  S(da) = d(S a).
$$
The formula for $\Delta(da)$ is the differential of the function $a(gh)$ of two variables, which moves $g$ and $h$ in turn; it obeys the Leibniz rule because $d \otimes \ell + \ell \otimes d$ is the derivation of $A \otimes A$ along $\ell \otimes \ell$. The antipode is an algebra map because $A$ is commutative.

The Hopf axioms for $T(A)$ need only be checked on generators. On $\ell(a)$ they are the axioms of $A$. On $da$ each one is the differential of the corresponding axiom. For coassociativity, both sides equal $(d \otimes \ell \otimes \ell + \ell \otimes d \otimes \ell + \ell \otimes \ell \otimes d)$ applied to the iterated coproduct of $a$. For the counit, the term carrying $\varepsilon \circ d$ vanishes and the other returns $da$. For the antipode, the Leibniz rule gives
$$
  \sum d(S a_{(1)})\,\ell(a_{(2)}) + \ell(S a_{(1)})\,d(a_{(2)})
  = d\Bigl(\sum S(a_{(1)})\,a_{(2)}\Bigr) = d(\varepsilon(a)\,1) = 0 .
$$
So $T(A)$ is a commutative Hopf algebra over any commutative ring $R$. The formulas say directly that $\ell$ respects the structure maps; $r$ does too, since $r \circ \ell = \mathrm{id}$ and $r$ kills every $da$, hence also $(d \otimes \ell + \ell \otimes d)(\Delta a)$. Thus $\ell$ and $r$ are Hopf maps. By the universal property, the points of $T(A)$ with values in $C$ are the points of $G$ with values in the dual numbers $C[\epsilon]$, so $T(A) = \mathcal{O}(TG)$ with $TG$ the tangent group of $G$. When $G$ is smooth, as every algebraic group over a field of characteristic zero is, $TG$ is the semidirect product $G \ltimes \mathrm{Lie}(G)$ under the adjoint action \cite{demazuregabriel1980}. The maps $\ell$ and $r$ are the pull-backs along the projection and the zero section.

*No integral in characteristic zero.* Here the point is that $TG$ contains the vector group $\mathrm{Lie}(G)$ as a normal subgroup, and vector groups carry no Haar integral in characteristic zero. Normality matters: $\mathrm{GL}_2$ contains a vector group that is not normal, and it has an integral. For the one-dimensional additive group the computation is short. Let $\lambda\colon k[X] \to k$ be a left integral, $(\mathrm{id} \otimes \lambda)\Delta(p) = \lambda(p)\,1$, for the coproduct $\Delta X = X \otimes 1 + 1 \otimes X$. Applied to $X^n$, with $\Delta(X^n) = \sum_i \binom{n}{i} X^i \otimes X^{n-i}$, the coefficient of $X^1$ on the left is $n\,\lambda(X^{n-1})$, while the right-hand side is a constant. Hence $n\,\lambda(X^{n-1}) = 0$ for every $n \ge 1$, and dividing by $n$, which is allowed in characteristic zero, gives $\lambda(X^m) = 0$ for all $m$, so $\lambda = 0$. Put differently, an integral kills every derivative $p'$, and in characteristic zero every polynomial is a derivative.

For $TG$ the same idea works with translation along a tangent vector in place of $d/dX$. Since $\dim \mathrm{Lie}(G) \ge \dim G \ge 1$, the tangent space $\mathrm{Lie}(G)$ of $G$ at the identity is nonzero. Choose $v \in \mathrm{Lie}(G)$ nonzero, that is, a nonzero linear map $v\colon A \to R$ with $v(ab) = \varepsilon(a)\,v(b) + \varepsilon(b)\,v(a)$, and $a \in A$ with $v(a) \ne 0$. Translating by $\epsilon v$ in the fibre changes a function $f \in T(A)$ to $f + \epsilon\,\partial f$, where $\partial$ is the derivation of $T(A)$ with
$$
  \partial(\ell b) = 0, \qquad \partial(db) = \ell\Bigl(\sum v(b_{(1)})\,b_{(2)}\Bigr).
$$
Three facts finish the argument.

(1) *A left integral $\lambda$ kills every $\partial f$.* The operator $\partial$ is $(\mu \otimes \mathrm{id})\Delta$ for the functional $\mu$ on $T(A)$ that takes the derivative at the identity in the fibre direction $v$, so $\mu(\ell b) = 0$ and $\mu(db) = v(b)$. Invariance of $\lambda$ gives $\lambda(\partial f) = \mu\bigl((\mathrm{id} \otimes \lambda)\Delta f\bigr) = \lambda(f)\,\mu(1) = 0$.

(2) *Some $\omega$ has constant derivative.* Take the invariant one-form $\omega = \sum d(a_{(1)})\,\ell(S a_{(2)})$. Then $\partial\omega = \sum v(a_{(1)})\,a_{(2)}\,S(a_{(3)}) = v(a)$, a nonzero constant $c$. It plays the part of the coordinate $X$.

(3) *Every element has an antiderivative up to a nonzero constant.* The derivation $\partial$ is locally nilpotent, because it kills $\ell(A)$, its square kills $d(A)$, and by the Leibniz rule the elements killed by some power of $\partial$ form a subalgebra. Integration by parts,
$$
  (k+1)\,c\,\omega^k f = \partial(\omega^{k+1} f) - \omega^{k+1}\,\partial f,
$$
trades $f$ for $\partial f$, so after finitely many steps a multiple $m\,c^j f$ with $m \ge 1$ is of the form $\partial g$.

Together, $m\,c^j\,\lambda(f) = \lambda(\partial g) = 0$. In characteristic zero $m\,c^j \neq 0$, so $\lambda(f) = 0$ for every $f$. Hence $\mathcal{O}(TG)$ has no nonzero integral, and a Frobenius form on $T(A)$, if one existed, could not be the Haar integral. This agrees with the known fact that in characteristic zero an affine group with a nonzero integral is linearly reductive, which $TG$ is not; integrals on Hopf algebras are treated in \cite{sweedler1969}. It is why the proposition asks only for the Hopf structure and the splitting at levels $n \ge 1$. The hypothesis on the dimension cannot be dropped: when $G$ is finite, $\mathrm{Lie}(G) = 0$, $TG = G$, and the obstruction does not arise. $\square$

*Interpretation.* Read through the fibre functor $\tau$, $T(A)$ plays the role of functions on the tangent bundle of the gauge group, and the first-order data of a connection live in its degree-one part $\Omega^1_{A/R}$. This reading is a guide to the higher tower levels and is not used in the proof.
