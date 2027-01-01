> *General Volume 0 foundation:* The model-independent statement holds in general as [#meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors](#meqou-foundations:prop:quadrupole-axisymmetric-jet-shape-factors); here we record its Standard Model nuclear-sector specialisation.

Let $b$ be a small deformation parameter and consider the axially symmetric drop whose radius in the direction with polar cosine $x = \cos\theta$ is
$$
r(x) = R_0\bigl(1 + c\,b^2 + b\,P(x)\bigr), \qquad P(x) = 3x^2 - 1 = 2P_2(x),
$$
so that $b = \alpha_2/2$ for the Bohr--Wheeler quadrupole amplitude $\alpha_2$ [@bohr-wheeler1939], and $c\,b^2$ is a monopole correction. Work to second order in $b$, that is, modulo $b^3$. Then:

1. (Volume.) The drop has the volume of the sphere of radius $R_0$ to second order if and only if $5c + 4 = 0$.
2. (Surface.) If $5c + 4 = 0$, the surface area is $S = S_0\bigl(1 + \tfrac{8}{5}b^2\bigr)$, that is, $B_s = 1 + \tfrac{2}{5}\alpha_2^2$, where $S_0 = 4\pi R_0^2$; the first-order change vanishes.
3. (Coulomb, given the classical layer decomposition.) Suppose that the Coulomb energy of the uniformly charged drop, viewed as a ball of radius $R_1 = R_0(1 + c\,b^2)$ carrying a surface layer of thickness $h = R_0\,b\,P$, is to second order the sum of the ball's self-energy, the ball--layer interaction and the self-energy of the $\ell = 2$ layer, with the potentials given by Newton's shell theorem and the multipole constant $4\pi R/(2\ell + 1)$ [@jackson1999]. If $5c + 4 = 0$, the Coulomb energy is $E_C = E_{C,0}\bigl(1 - \tfrac{4}{5}b^2\bigr)$, that is, $B_C = 1 - \tfrac{1}{5}\alpha_2^2$.
4. (Stiffness.) With $E_s$, $E_C$ the surface and Coulomb energies of the sphere, the deformation energy is $\Delta E = \tfrac{1}{5}(8E_s - 4E_C)\,b^2 = \bigl(\tfrac{2}{5}E_s - \tfrac{1}{5}E_C\bigr)\alpha_2^2$, so the sphere resists a small quadrupole distortion exactly when $E_C < 2E_s$ [@hasse-myers1988].

**Historical note.** Meitner and Frisch first explained fission by the deformation of a charged liquid drop, in February 1939 [@meitner-frisch1939]. Bohr and Wheeler gave the full theory later that year [@bohr-wheeler1939].
