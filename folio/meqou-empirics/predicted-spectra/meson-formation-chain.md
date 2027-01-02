The :refterm[meson]{#meqou-standard-model:categorical-meson} arises through a three-step formation chain.

**Step 1: Pair production.**
A $1.6\%$ energy gap separates the :refterm[bare photon]{#meqou-standard-model:bare-photon} pair from the threshold $2\mathfrak{m}_e$. The color weights $\varphi_0, \varphi_1$ close this gap by supplying Hopf link terms. Two colored photons $\gamma_i = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\sigma_0\sigma_1^{-1}$ thus fuse into an electron--positron pair:

$$
  \gamma_1 \cdot \gamma_2
   \longrightarrow 
  e^- + e^+
  +  \text{$L_\pm$ content}(L_+ = \varphi_0\psi_1, L_- = \varphi_1\psi_0)
$$

**Step 2: Quark creation.**
To create a quark on the $e^-$ channel, $L_+ = \sigma_0\sigma_1$ from the colored :refterm[photon]{#meqou-standard-model:photon} normal form acts as a creation operator:

$$
  L_+ \cdot e^-
  = 
  (\sigma_0\sigma_1)(\sigma_0\sigma_1\sigma_0)
  \xrightarrow{\mathrm{NF}}
  \mathfrak{u} + \varphi_0\psi_1\cdot e^-
$$

Two independent pair productions create two quark--antiquark channels: $\mathfrak{u} + \bar{\mathfrak{u}}$ and $\mathfrak{d} + \bar{\mathfrak{d}}$.

**Step 3: Meson binding.**
To form the meson, a quark from one production binds with an antiquark from the other. The Hopf link $\mathcal{L}_H$ mediates this binding:

$$
  \mathfrak{u} + \bar{\mathfrak{d}}
  \xrightarrow{\mathcal{L}_H}
  \mathfrak{M}_+ = \sigma_0^2
$$

The bound pair is a [meson](#meqou-standard-model:def:categorical-meson), a quark and an antiquark in the colour singlet. Its mass word closes to the Hopf link: two linked components, one for the quark and one for the antiquark.

**Summary chain.**

$$
  \gamma\gamma
  \xrightarrow{\text{Breit--Wheeler}}
  e^- e^+
  \xrightarrow{L_+}
  q\bar{q}
  \xrightarrow{\mathcal{L}_H}
  \mathfrak{M}
$$

Each arrow is a morphism in the Iwahori--Hecke algebra. Breit--Wheeler multiplies by $\sigma_0^2$. Quark creation left-multiplies by $L_+ = \sigma_0\sigma_1$. The mass word of the meson is the Hopf class $\sigma_0^2$, and the Hecke relation gives its normal form:

$$
  \mathrm{NF}(\mathfrak{M}_+) = \mathbf{1} + h\,\sigma_0 \approx \mathbf{1} + 0.209\,\sigma_0
$$

Its convention-D Markov trace is $\mathrm{tr}_M(\mathfrak{M}_+) = 1 + h z_D = y_{(2)} q^2 + y_{(1,1)} q^{-2} \approx 1.128$ at $q_0$, with characters $\chi_{(2)} = q^2$ and $\chi_{(1,1)} = q^{-2}$.
