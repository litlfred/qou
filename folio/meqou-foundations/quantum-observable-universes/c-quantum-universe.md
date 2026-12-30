Let $K$ be an archimedean field. A :refterm[quantum universe]{#quantum-universe} over $K$ is realised by a category $\mathbf{C}$ together with three pieces of classical data: $\varTheta$ is a contact form on a CR manifold $M$, $G = \mathrm{SU}(2)$ is the gauge group, and $\mathcal{S}$ is the state bundle carrying the quantum degrees of freedom. 

Each piece is the classical picture of part of the categorical data. The category $\mathbf{C}$ is the category of processes itself. The form $\varTheta$ is the realisation of the categorical contact form $\varTheta_A$, the $1$-form dual to the [Reeb generator](#def:categorical-reeb) $\xi$: it splits each tangent space into the directions in which states mix, $H = \ker\varTheta$, and one internal time direction, $\xi$, along which the [clock](#def:categorical-time) of $\mathbf{C}$ is seen after transcription. The group $G$ is the classical gauge group, the $q = 1$ form of the quantum group $\mathrm{SU}_q(2)$ whose representations make up $\mathbf{C}$. The bundle $\mathcal{S}$ is where states live: over each point of $M$ a copy of $\mathbb{P}^1(\mathbb{C})$, the space of states of the two-dimensional [fibre](#prop:transcription-fibre-rank-two).

Specifically:
1. $M$ is a CR manifold of hypersurface type with non-degenerate Levi form of signature $(r,s)$.
2. $\varTheta$ is a pseudo-Hermitian structure on $M$, determining the Levi distribution $H = \ker\varTheta$, the Reeb vector field $\xi$, the Tanaka–Webster metric $g_\varTheta$ of Noboru Tanaka \cite{tanaka1974,tanaka1975} and Sidney M. Webster \cite{webster1978}, and the Levi form $L_\varTheta$.
3. $G = \mathrm{SU}(2)$.
4. $\mathcal{S} = P \times_G \mathbb{P}^1(\mathbb{C}) \to M$ is the associated state bundle, where $P \to M$ is the principal $G$-bundle.

The :refterm[monoidal category]{#meqou-annexes:monoidal-category} is $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_{q(p)}(2))$, the Frobenius--Hopf object is $A = \mathcal{O}_q(\mathrm{SU}(2))$ with Frobenius form given by the Haar state, and the fibre functor $\tau$ is the forgetful functor to $K\text{-}\mathrm{Mod}$.
