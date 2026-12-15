**Proposition.** *Let $q \neq 0$ be real, write $[3]_q = q^2 + 1 + q^{-2}$, $[2]_{q^2} = q^2 + q^{-2}$ and $h = q - q^{-1}$, and take the regular hyperbolic tetrahedron and octahedron of edge $\ell = 2 \ln |q|$, so that $\cosh \ell = [2]_{q^2}/2$. Taking as inputs the classical vertex-figure formulas for the face angle and the dihedral angle of a regular hyperbolic polyhedron \cite{ratcliffe}, recalled below, their dihedral angles satisfy*

$$
  \cos \theta_T = \frac{[2]_{q^2}}{2\,[3]_q},
  \qquad
  \cos \theta_O = -\frac{1}{[3]_q}.
$$

*Let $\delta = 2\pi - 2\theta_T - 2\theta_O$ be the deficit around one edge of the tetrahedral–octahedral honeycomb built from these cells. With $x = [3]_q$ and $D(x) = 2x^2 - x + 1 + (x+1)\sqrt{(x-1)(3x-1)}$,*

$$
  1 - \cos\frac{\delta}{2} \;=\; \frac{(x-3)^2}{2\,D(x)} \;=\; \frac{h^4}{2\,D([3]_q)},
  \qquad D(3) = 32 .
$$

*In particular $\delta > 0$ unless $q = \pm 1$.* Since $D$ is continuous with $D(3) = 32$, the identity gives $\delta^2/8 \approx h^4/64$, that is $\delta = h^2/(2\sqrt{2}) + O(h^4)$; this expansion is read off the identity and is not a separate claim of the proposition.

The cosines are read off the vertex figure. The face angle $\alpha$ of an equilateral hyperbolic triangle of side $\ell$ has $\cos\alpha = \cosh\ell/(\cosh\ell + 1)$ (hyperbolic law of cosines), and the vertex figure of a regular polyhedron with $n$ faces at a vertex is a regular spherical $n$-gon of side $\alpha$ and angle $\theta$, with $\cos(\alpha/2)\sin(\theta/2) = \cos(\pi/n)$ \cite{ratcliffe}. The tetrahedron is $n = 3$ and the octahedron $n = 4$. These two vertex-figure formulas are cited inputs: the proposition computes from them and does not prove them.

The identity rests on $[3]_q - 3 = h^2$ and the polynomial identity

$$
  (2x^2 - x + 1)^2 - (x+1)^2 (x-1)(3x-1) \;=\; x^2 (x-3)^2 .
$$

Since $h^2 = \ell^2 + O(\ell^4)$, the leading term $\delta \approx h^2/(2\sqrt{2})$ is the coefficient $1/(2\sqrt{2})$ observed numerically for $\delta/\ell^2$ at $q \to 1$. The edge length $\ell = 2 \ln q$ for a spin-$\tfrac12$ edge is a reading of the hyperbolic case of the $U_q(\mathfrak{sl}_2)$ $6j$ asymptotics \cite[Thm. 9.0.6]{taylor-woodward2005} (prior art for the same real-$q$ hyperbolic reading: the $6j$ growth rate as twice a truncated-tetrahedron volume \cite[Thm. 1.2]{costantino2007}, and the $q$-deformed loop-gravity phase spaces whose closure constraints cut out hyperbolic triangles \cite[Eq. (106)]{bonzom-dupuis-girelli-livine2014} and tetrahedra \cite{charles-livine2015}, §§III–IV); the proposition is a statement about the cells of that edge length and does not derive the reading.
