The [core Levi form](#prop:core-levi-form) reduces the Levi datum of the vorticity plane field $\ker\varTheta = \xi^\perp$ to one scalar, $\xi\cdot\mathrm{curl}\,\xi$, where $\xi = \omega/|\omega|$ is the vorticity direction on the three-dimensional flow domain. Its bearing on the Navier--Stokes problem is narrower than a single equivalence.

**What the scalar measures.** Where $\xi\cdot\mathrm{curl}\,\xi \neq 0$, neighbouring vortex lines twist about one another and $\ker\varTheta$ is a contact structure. Where $\xi\cdot\mathrm{curl}\,\xi = 0$ on an open set, the planes orthogonal to the vortex lines are integrable there: locally the vortex lines are the normals of a family of surfaces. The scalar is a property of the line field $[\xi]$, not of the cross-sectional shape of a vortex core. A straight anti-parallel pair has $\xi\cdot\mathrm{curl}\,\xi = 0$ for every core shape.

**Two readings that fail.** A tempting reading is the chain "Navier--Stokes blows up if and only if the Levi form is non-degenerate at collision, if and only if the core aspect ratio $\kappa(t)$ stays $O(1)$". Both equivalences fail; see [Levi degeneracy conjecture](#conj:levi-degeneracy). The first is branch (A) there. The smooth Beltrami solution $u = e^{-\nu t}(\sin z, \cos z, 0)$ on $\mathbb{T}^3$ refutes it: its Levi scalar is $1$ everywhere and its vorticity stays bounded. The second identifies the core aspect ratio with a Levi condition number, which does not exist in dimension $3$.

**What survives.** Two statements remain, of different status.

1. *Open.* Branch (B) of [Levi degeneracy conjecture](#conj:levi-degeneracy): if $\xi\cdot\mathrm{curl}\,\xi$ vanishes on the high-vorticity set, the solution does not blow up. No standard result supports it.
2. *Cited.* The contrapositive of the Beirão da Veiga--Berselli criterion \cite{beiraodaveiga2002}: blow-up forces the line field $[\xi]$ to lose $\tfrac{1}{2}$-Hölder control on the high-vorticity set. Neither the vanishing nor the non-vanishing of $\xi\cdot\mathrm{curl}\,\xi$ supplies that control, because the scalar is one component of $\nabla\xi$.

The contact-geometric question the chapter can still pose is therefore about twist of the vortex lines on the high-vorticity set, not about the shape of colliding cores.
