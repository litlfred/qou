Each of the three non-zero QOU hyperbolic volumes is irrational:

$$
  \mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3) \notin \mathbb{Q},
  \qquad
  \mathrm{Vol}(5_2) \notin \mathbb{Q},
  \qquad
  \mathrm{Vol}(\mathcal{B}_3) \notin \mathbb{Q}.
$$

*Remark.* This conjecture remains open. No hyperbolic 3-manifold volume has ever been proven irrational. The figure-eight volume $2\,\mathrm{Cl}_2(\pi/3)$ evaluates the Clausen function at a rational multiple of $\pi$. Its irrationality reduces to the irrationality of $\mathrm{Cl}_2(\pi/3) = \sum_{k=1}^{\infty} \sin(k\pi/3)/k^2$. This represents a Dirichlet $L$-value at $s = 2$ for the character $\chi_{-3}$. This evaluation remains unknown.

Ap\'ery (1978) proved $\zeta(3) \notin \mathbb{Q}$, but $\zeta(3)$ is not a hyperbolic volume of this kind: the regular ideal tetrahedron has volume $\mathrm{Cl}_2(\pi/3) = 1.01494\ldots$ (half the figure-eight volume), while $4\zeta(3) = 4.808\ldots$. The Borromean volume is $\mathrm{Vol}(\mathcal{B}_3) = 8G$ with $G$ Catalan's constant, so its irrationality is the open irrationality of $G$. Knot complement volumes sum Bloch--Wigner dilogarithm values $D(z_i)$ at algebraic arguments. The arithmetic of these sums lies beyond current methods.

Irrationality forms the weakest link in the transcendence chain:

$$
  \text{irrationality}
  \;\Longleftarrow\;
  \mathbb{Q}\text{-linear independence (Borel--Zagier)}
  \;\Longleftarrow\;
  \text{algebraic independence.}
$$

Proving any of these statements for the QOU volumes demands a breakthrough in transcendental number theory.

**Lean statement.** With Catalan's constant defined as the series $G = \sum_{n\ge0}(-1)^n/(2n+1)^2$ and $\mathrm{Cl}_2(\pi/3) = \sum_{k\ge1}\sin(k\pi/3)/k^2$ (both series are proved summable), `QOU.Transcendental.Volumes.BorromeanVolumeIrrational` says that $8G$ is irrational and `FigureEightVolumeIrrational` says that $2\,\mathrm{Cl}_2(\pi/3)$ is irrational. The first is proved equivalent to the irrationality of $G$ (`borromeanVolumeIrrational_iff`). The identities $\mathrm{Vol}(\mathcal{B}_3) = 8G$ and $\mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3)$ are Thurston's and Milnor's computations, cited, not proved in Lean. The $5_2$ volume is defined as `volFiveTwoBloch` $= 3\sum D(z)$, the sum of the Bloch–Wigner dilogarithm over the roots $z$ of $z^3 - z^2 + 1$ with $\operatorname{Im} z > 0$; there is exactly one, $z \approx 0.87744 + 0.74486\,i$, and $3D(z) = 2.82812\ldots = \mathrm{Vol}(5_2)$ (three ideal tetrahedra of shape $z$). `FiveTwoVolumeIrrational` says this number is irrational, and `QOUVolumesIrrational` is the conjunction of the three statements. The one-root count and $\mathrm{Vol}(5_2) = 3D(z)$ are cited, not proved in Lean.
