Let $\mathfrak{p}$ and $\mathfrak{n}$ be the categorical proton and neutron ([categorical proton](#def:categorical-proton), [categorical neutron](#def:categorical-neutron)). The **:defterm[nucleus]{#stable-nucleus}** with $Z$ protons and $N$ neutrons ($Z$ the **atomic number**) is the iterated Hopf link

$$
  \mathcal{N}(Z, N)
  = 
  \underbrace{\mathfrak{p} \oplus \cdots \oplus \mathfrak{p}}_{Z}
   \oplus 
  \underbrace{\mathfrak{n} \oplus \cdots \oplus \mathfrak{n}}_{N}.
$$

The nucleus $\mathcal{N}(Z, N)$ is **stable** if $(Z, N)$ is a critical point of the Skein binding Lagrangian $\mathcal{L}_{\mathrm{bind}}$ ([Skein binding Lagrangian](#def:skein-binding-lagrangian)) under beta variation (exchange of $\mathfrak{p} \leftrightarrow \mathfrak{n}$ at fixed $A = Z + N$):

$$
  \frac{\partial \mathcal{L}_{\mathrm{bind}}}{\partial Z}
  \bigg|_{A}
  = 0 .
$$

A **:refterm[stable atom]{#stable-atom}** appends $Z$ electrons $e^-$ ([electron](#def:electron-knot)):

$$
  \mathcal{A}(Z, N)
  = 
  \mathcal{N}(Z, N)  \oplus  Z \cdot e^-,
$$

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall and invokes real- and complex-analytic constructs, including real-valued physical observables, real-analytic bounds, transcendental constants, and numerical evaluation at the :refterm[aether deformation parameter]{#aether-parameter} $q_0$. Any generic categorical or $q$-deformation identities drawn upon remain valid over an abstract coefficient ring; only their archimedean realisation is specialised here.
