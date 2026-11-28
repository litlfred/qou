**Sketch.**

The $T_{3,5}$ weak vertex acts as a **mediator** between the parent tau carrier $\mathfrak{K}_\tau$ (Whitehead closure $\sigma_0^2\sigma_1^{-1}\sigma_0\sigma_1^{-1} \to 5^2_1$ in the primary three-strand ladder, or $T_{2,7}$ in the preserved two-strand torus-knot backup model) and the daughter lepton $\mathfrak{K}_\ell$ ($2^2_1 / 4^2_1$, or two-strand $T_{2,n_\ell}$). In the Iwahori--Hecke algebra $H_3(q)$, one may form the naive algebra product $\mathfrak{K}_\ell \cdot T_{3,5} \cdot \mathfrak{K}_\tau$ and reduce to normal form. However, the physical amplitude is **not** this composed-braid trace.

The key observation is that the weak vertex **creates** the daughter lepton (preserving the topological quantum number), rather than composing with it on the same strands. The $T_{3,5}$ braid mediates the crossing change, while the daughter lepton $\mathfrak{K}_\ell$ and the two neutrinos ($\nu = \mathbf{1}$) are produced as separate link components. Whether $\mathfrak{K}_\ell$ and $\mathfrak{K}_\tau$ are represented on the primary three-strand link ladder or on the two-strand $T_{2,n_\ell}$ backup ladder, the transition amplitude **factorises**:

$$
  \mathcal{M}(\tau \to \ell\bar\nu\nu_\tau)
  = 
  \mathrm{tr}_{\mathrm{Markov}}(T_{3,5})
   \times 
  (\text{kinematic factors depending on } m_\ell).
$$

Because $\mathrm{tr}_{\mathrm{Markov}}(T_{3,5})$ is independent of which daughter lepton is created, the matrix element $|\mathcal{M}|^2$ cancels in the ratio. This leaves only the phase-space factor $f(m_\ell^2 / m_\tau^2)$.

**Contrast with the product model.**
If one instead defines the amplitude as $\mathrm{tr}_3(T_{2,n_\ell} \cdot T_{3,5} \cdot T_{2,7})$, the non-commutativity of $H_3(q)$ introduces a daughter-dependent correction that breaks universality: $|\mathcal{M}_e|^2 / |\mathcal{M}_\mu|^2 \approx 0.69 \neq 1$. The product model treats the daughter as **composed** with the vertex rather than **created** by it. This violates the topological separation of link components demanded by the Skein decomposition ([lepton number](#def:lepton-number-categorical)). $\square$
