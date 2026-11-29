**Proof sketch.** Two points are not established. Non-emptiness of the set of monoidal isomorphisms $\tau' \Rightarrow \tau''$ is quoted from Tannaka--Krein, which gives it over an algebraically closed field but not over a general ground ring $R$; and the group acting simply transitively is $\mathrm{Aut}^{\otimes}(\tau')$, whose identification with the gauge group $G$ is not shown (step (2) itself finds the torus $T$ for $q^2 \neq 1$, so the torsor is under $G$ only if $G$ is taken to be $\mathrm{Aut}^{\otimes}(\tau)$).

(1) A fibre functor $\tau'$ assigns to each object $X$ in
$\mathbf{C}$ an $R$-module $\tau'(X)$ and to each morphism
$f$ a linear map $\tau'(f)$, preserving the tensor product.
This is a concrete coordinate system for the abstract
category — an affine chart.

(2) By the Tannaka–Krein theorem
([$\mathrm{SU}(2)$ emergence](#thm:su2-emergence)), any monoidal natural
isomorphism $\eta \colon \tau' \xrightarrow{\sim} \tau''$
is determined by an element $g \in G = \mathrm{Aut}^{\otimes}(\tau)$
acting on the fibre. The set of all such isomorphisms is a
principal homogeneous space for $G$ — a $G$-torsor. For $q^2 \neq 1$ the group of points of $\mathrm{Aut}^{\otimes}(\tau)$ is the :refterm[maximal torus]{#maximal-torus} $T$, so the transition functions take values in $T$ and the atlas is a $T$-torsor, matching the $\mathrm{U}(1)$ [chart swap](#prop:reeb-u1-chart-swap). The full $G$ acts only at the symmetric point $q = 1$.

(3) If $\eta_{01} \colon \tau' \to \tau''$ and
$\eta_{12} \colon \tau'' \to \tau'''$ are monoidal natural
isomorphisms, their composition $\eta_{12} \circ \eta_{01}$
is the unique monoidal natural isomorphism $\tau' \to \tau'''$
corresponding to the group product $g_{12} \cdot g_{01}$.
The cocycle identity $g_{02} = g_{12} \cdot g_{01}$ is
the associativity of composition in the functor category.

(4) Connectedness: any two fibre functors are isomorphic
(Tannaka–Krein). Simple transitivity: the isomorphism is
unique up to $G$. $\square$
