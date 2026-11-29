**Proof.** (Case $R$ an algebraically closed field.)

(1) A fibre functor $\tau'$ assigns to each object $X$ in
$\mathbf{C}$ an $R$-module $\tau'(X)$ and to each morphism
$f$ a linear map $\tau'(f)$, preserving the tensor product.
This is a concrete coordinate system for the abstract
category — an affine chart.

(2) By the Tannaka–Krein theorem
([$\mathrm{SU}(2)$ emergence](#thm:su2-emergence)), any monoidal natural
isomorphism $\eta \colon \tau' \xrightarrow{\sim} \tau''$
differs from any fixed one $\eta_0$ by a unique element $\eta_0^{-1}\eta \in \mathrm{Aut}^{\otimes}(\tau')$, and conjugation by an isomorphism $\tau \cong \tau'$ identifies $\mathrm{Aut}^{\otimes}(\tau')$ with $G = \mathrm{Aut}^{\otimes}(\tau)$. The set of all such isomorphisms is therefore a
principal homogeneous space for $G$ — a $G$-torsor. For $q^2 \neq 1$ the group of points of $\mathrm{Aut}^{\otimes}(\tau)$ is the :refterm[maximal torus]{#maximal-torus} $T$, so $G = T$ there and the transition functions take values in $T$, matching the $\mathrm{U}(1)$ [chart swap](#prop:reeb-u1-chart-swap); the full $\mathrm{SU}(2)$ appears only at the symmetric point $q = 1$.

(3) If $\eta_{01} \colon \tau' \to \tau''$ and
$\eta_{12} \colon \tau'' \to \tau'''$ are monoidal natural
isomorphisms, their composition $\eta_{12} \circ \eta_{01}$
is the unique monoidal natural isomorphism $\tau' \to \tau'''$
corresponding to the group product $g_{12} \cdot g_{01}$.
The cocycle identity $g_{02} = g_{12} \cdot g_{01}$ is
the associativity of composition in the functor category.

(4) Connectedness: over an algebraically closed field any two fibre functors are isomorphic
(Tannaka–Krein; Deligne's theorem on neutral Tannakian categories). Simple transitivity: the isomorphism is
unique up to $G$. $\square$
