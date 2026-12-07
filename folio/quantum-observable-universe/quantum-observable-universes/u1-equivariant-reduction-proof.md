**Sketch.**
Using the spherical parametrisation of the
[exceptional divisor](#def:exceptional-divisor), the
$\mathrm{U}(1)$ action is $\psi \mapsto \psi + \alpha$, leaving $\phi$
fixed.  Quotienting by $\psi$ identifies orbits with $\phi \in [0,\pi]$;
the two fixed points $\phi = 0, \pi$ (the poles) collapse the $\psi$
fibre to a point, while over $\phi \in (0, \pi)$ the fibre is
isomorphic to $S^1$ with phase coordinate $\psi$.
$\mathrm{U}(1)$-equivariant observables therefore descend to sections
of the associated phase-$S^1$ bundle over $(0, \pi)$, which in the
commutative limit is trivialisable to give a single global phase
coordinate $\varphi \in S^1$.

**Scope of the claim.**  The statement does *not* say the geometric
fibre $\mathcal{S}_p$ itself collapses --- it remains
$\mathbb{P}^1(\mathbb{C}) \cong S^2$.  What collapses is the
observable algebra: the $\mathrm{U}(1)$-invariant observables reduce to
functions on the orbit space $[0, \pi]$, and the equivariant observables
of non-zero weight reduce, over the interior $(0, \pi)$, to sections of
the free $\mathrm{U}(1)$-bundle whose fibre is the phase circle $S^1$
(these vanish at the two polar fixed points).  The physical
interpretation of this phase circle as the single $\mathrm{U}(1)$ phase
tube is taken up in the chapter on nuclear interactions and binding.

The Lean theorem `QOU.U1Reduction.u1EquivariantReduction` proves the
orbit-space statements on the model $S^2 = \{(w, z) \in \mathbb{C} \times \mathbb{R} : |w|^2 + z^2 = 1\}$
with the rotation $(w, z) \mapsto (uw, z)$, $|u| = 1$: the height
$z = \cos\phi$ is a complete orbit invariant, its image is $[-1, 1]$, the
fixed points are the poles $z = \pm 1$, and over the interior only $u = 1$
fixes a point. The identification $[-1, 1] \cong [0, \pi]$ is
$z = \cos\phi$. $\square$
