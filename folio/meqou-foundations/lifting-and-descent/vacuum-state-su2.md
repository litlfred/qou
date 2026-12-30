This example writes out the functional of the [vacuum state](#prop:vacuum-state) for $G = \mathrm{SU}(2)$ and shows why its uniqueness clause fixes the level $0$ part. The levels are $A_n = \mathcal{O}(T^n\,\mathrm{SU}(2))$ ([brane tower for SU(2)](#ex:recursive-brane-tower-su2)), and $\mathrm{End}$ means all linear endomorphisms, as in the [direct limit algebra for SU(2)](#ex:direct-limit-algebra-su2).

**The functional.** The unit $\eta_n$ of $A_n$ is the constant function $1$, and the counit $\varepsilon_n$ is evaluation at the identity element $o_n$ of the group $T^n\,\mathrm{SU}(2)$. So
$$
  \varphi_n(\alpha) = \varepsilon_n \circ \alpha \circ \eta_n = \bigl(\alpha(1)\bigr)(o_n) :
$$
apply $\alpha$ to the constant function $1$ and evaluate the result at the identity element. The ascent $\ell$ sends $1$ to $1$, and the restriction $r$ restricts functions to the zero section, which contains $o_{n+1}$. Hence $\varphi_n(r \circ \alpha \circ \ell) = \varphi_{n+1}(\alpha)$, which is compatibility with descent.

**Values at level $0$.**

- $\varphi(\mathrm{id}_{A_0}) = 1$.
- Multiplication by a function $f$ has value $f(e)$.
- A left-invariant derivation $L_X$ kills constants, so $\varphi(L_X) = 0$. On $U(\mathfrak{su}(2)) \subset \mathrm{End}(A_0)$ the functional is therefore the counit, which sends $1$ to $1$ and every element of $\mathfrak{su}(2)$ to $0$.

**Invariance.** Let $g \in \mathrm{SU}(2)$ act on $T^n\,\mathrm{SU}(2)$ by conjugation. This action fixes the constant function $1$ and the element $o_n$, so $\varphi(g \cdot \alpha) = \varphi(\alpha)$. Translations move $o_n$, and $\varphi$ is not invariant under them.

**A second functional.** The normalised Haar measure gives $h_0(\alpha) = \int_{\mathrm{SU}(2)} \alpha(1)\, dg$. Composing with the descent maps extends it to every level, $h_n = h_0 \circ \mathfrak{d}_1 \circ \cdots \circ \mathfrak{d}_n$. The result is linear, normalised, compatible with descent and invariant under conjugation, and it is not $\varphi$. For multiplication by the character $\chi_{1/2}$ of the two-dimensional representation,
$$
  \varphi(\chi_{1/2}) = \chi_{1/2}(e) = 2,
  \qquad
  h(\chi_{1/2}) = \int_{\mathrm{SU}(2)} \chi_{1/2}\, dg = 0 .
$$

**The choice at level $0$.** The proposition gives uniqueness among the descent-compatible functionals whose level $0$ part is $\alpha \mapsto \varepsilon_0 \circ \alpha \circ \eta_0$. Normalisation cannot replace that condition, as the two functionals show. Multiplication by $\chi_{1/2}$ commutes with conjugation, so they also differ on the endomorphisms that commute with the conjugation action. Restricting to the endomorphisms that commute with left and right translations does not help either. By Schur's lemma these act by an arbitrary scalar $\lambda_j$ on each Peter–Weyl summand $V_j \otimes V_j^*$, and $\alpha \mapsto \lambda_0$ and $\alpha \mapsto \lambda_{1/2}$ are two different normalised functionals on them. So for $\mathrm{SU}(2)$ the vacuum functional is singled out by its level $0$ part $\alpha \mapsto (\alpha(1))(e)$, and not by normalisation and descent compatibility alone.

**Other rings.** The functional $\varphi$, its values and its invariance are the same for the coordinate algebra of $\mathrm{SL}_2$ over every commutative ring $R$. The second functional needs a normalised invariant integral on this algebra. There is one exactly when every positive integer is a unit in $R$, and it is unique.
