Let $K$ be an archimedean field. A rank-two :refterm[quantum universe]{#quantum-universe} over $K$ is realised geometrically by a braided category $\mathbf{C}$ together with three pieces of classical data: a contact form $\varTheta$ on a CR manifold $M$, the classical gauge group $G = \mathrm{SU}(2)$, and a state bundle $\mathcal{S} \to M$ carrying the quantum degrees of freedom of the degree-two [fundamental strand](#def:fundamental-object).

Each component mirrors a piece of the categorical structure. The category $\mathbf{C}$ is the category of processes itself. The form $\varTheta$ realises the categorical contact $1$-form $\varTheta_A$ dual to the [categorical Reeb generator](#def:categorical-reeb) $\xi$: it splits each tangent space into the horizontal mixing distribution $H = \ker\varTheta$ and the Reeb direction $\xi$, along which the [time operator](#def:categorical-time) of $\mathbf{C}$ is read after transcription. The group $G = \mathrm{SU}(2)$ is the classical ($q = 1$) limit of the quantum group $\mathrm{SU}_q(2)$ whose representations form $\mathbf{C}$ at the [aether deformation parameter](#def:aether-parameter) $q$. The bundle $\mathcal{S}$ houses projective states: its fibre over each point of $M$ is $\mathbb{P}^1(\mathbb{C})$, the projectivisation of the two-dimensional [fundamental fibre](#prop:transcription-fibre-rank-two).

Concretely:

1. $M$ is a CR manifold of hypersurface type with non-degenerate Levi form of signature $(r,s)$.
2. $\varTheta$ is a pseudo-Hermitian structure on $M$, determining the Levi distribution $H = \ker\varTheta$, the Reeb vector field $\xi$, the Tanaka--Webster metric $g_\varTheta$ \cite{tanaka1974,tanaka1975,webster1978}, and the Levi form $L_\varTheta$.
3. $G = \mathrm{SU}(2)$.
4. $\mathcal{S} = P \times_G \mathbb{P}^1(\mathbb{C}) \to M$ is the associated projective state bundle of a principal $G$-bundle $P \to M$.

In this realisation, the :refterm[monoidal category]{#meqou-annexes:monoidal-category} is $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_{q(p)}(2))$, the Hopf--Haar object is $A = \mathcal{O}_q(\mathrm{SU}(2))$ with [Frobenius pairing](#def:frobenius-pairing) given by the Haar state, and the fibre functor $\tau$ is the forgetful functor to $K\text{-}\mathrm{Mod}$.
