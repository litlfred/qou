This remark collects diagrams of the knots and links that act as binding operators across the QOU framework. Each entry shows the standard diagram (TikZ), its braid word in $B_n$, and its entry point in the binding pipeline. For per-particle context, see the knot-particle dictionary.

**Trivial: the unknot**

The unknot $0_1 = T_{1,0}$ is a single unknotted circle, the trivial element of every braid group. It carries zero crossings. Hence it has zero $q$-deformed crossing energy, $\mathfrak{E}_\times(q) = \frac{1}{2}(q - q^{-1}) \cdot 0 = 0$, and its bare mass vanishes. It plays two disjoint roles:

1. **Neutrino $\nu$**: a single unknot in $H_1(q)$. Its mass arises entirely from Reeb-divisor coupling, not from the knot itself.
2. **Each quark inside the Borromean baryon**: the three strands of $\mathcal{B}_3$ are individually unknotted. Only their joint closure is non-trivial.

```tex
\begin{tikzpicture}[scale=1, line width=1.2pt]
  \draw[->, >=Latex] (0:0.9) arc (0:355:0.9);
  \node at (0, 0) {\small $0_1$};
  \node at (1.6, 0) {$\equiv$};
  \node at (3.0, 0) {$\beta = \mathbf{1} \in B_1$};
\end{tikzpicture}
```

**Hopf link (the "bowtie")**

The Hopf link $L2a1 = T(2, 2)$ is the simplest non-trivial link: two circles linked once. Its braid word $\sigma_0^2 \in B_2$ closes to two interlocked loops, giving a "bowtie" silhouette when drawn flat with a single crossing per loop. The word $\sigma_0^2$ is called the :defterm[Hopf word]{#hopf-word}.

```tex
\begin{tikzpicture}[scale=1, line width=1.2pt]
  % left ring
  \draw[->, >=Latex] (-0.6, 0) circle (0.6);
  % right ring (overlapping)
  \draw[white, line width=4pt]
    (0.6, 0) ++(165:0.6) arc (165:195:0.6);
  \draw[->, >=Latex] (0.6, 0) circle (0.6);
  \node at (0, -1.2) {\small $L2a1 = T(2,2)$};
  \node at (3.4, 0) {$\beta = \sigma_0^2 \in B_2$};
\end{tikzpicture}
```

The full torus-link family $T(2, 2k)$ starts with the Hopf word $T(2,2)$ and supplies the electroweak boson words ($T(2,4)$ the mass word of the $W$, $T(2,6)$ the $Z$, $T(2,8)$ the mass word of the Higgs boson), while in $B_3$ the odd three-braids $\sigma_0\sigma_1\sigma_0$, $\sigma_0^4\sigma_1^{-1}$, and $\sigma_0^6\sigma_1^{-1}$ close to the primary charged-lepton two-component link ladder: the positive Hopf link $2^2_1 = T(2,2)$ ($e^-$), the Solomon torus link $4^2_1 = T(2,4)$ ($\mu^-$), and the torus link $6^2_1 = T(2,6)$ ($\tau^-$, linking number $3$, $\mathrm{Vol} = 0$), each a Markov stabilisation of the boson word $\sigma_0^{2k} \in B_2$.

**Trefoil $3_1 = T(2,3)$ (two-strand backup ladder)**

The trefoil knot is the simplest non-trivial single-component knot and serves as the two-strand torus-knot model for the **electron** (alongside the primary three-strand word $\sigma_0\sigma_1\sigma_0 \in B_3 \to T(2,2)$) and the generation-partner label of $(\mathfrak{u}, \mathfrak{d})$. Its braid word $\sigma_0^3 \in B_2$ closes to a 3-cusp shape with three over/under crossings, with crossing energy $3 \cdot \mathfrak{E}_\times(q) = \frac{3}{2}(q - q^{-1})$.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt]
  % three-fold-symmetric trefoil schematic
  \foreach \a in {0, 120, 240} {
    \draw[rotate=\a]
      (0:1.0) .. controls (40:1.4) and (80:1.4) .. (120:1.0);
  }
  \node at (0, 0) {\small $3_1$};
  \node at (3.0, 0) {$\beta = \sigma_0^3 \in B_2$};
\end{tikzpicture}
```

In the two-strand comparison ladder, the torus-knot family $T(2, 2k+1)$ extends to $T(2,5)$ (backup $\mu^-$; quark-partner label of $\mathfrak{c},\mathfrak{s}$) and $T(2,7)$ (backup $\tau^-$; quark-partner label of $\mathfrak{t},\mathfrak{b}$).

**Figure-eight $4_1$: the mass mechanism**

The figure-eight $4_1$ is the smallest hyperbolic knot ($\mathrm{Vol}(4_1) \approx 2.0299$, entering the Yukawa period-coupling relation of the Higgs mass mechanism, $m_\mu/m_e = \mathrm{Vol}(4_1)/\hbar_{q_0}^2$, evaluated as a $+211.21\;\mathrm{ppb}$ forward prediction at the proton-pinned aether deformation parameter $q_0$ while the $\mathrm{Cal}_q$ muon-ratio pin remains on hold). Its braid word is $\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1} \in B_3$. The alternating positive/negative crossings give amphichirality $4_1 \cong 4_1^{\,\text{mirror}}$ (invariance under $q \mapsto q^{-1}$). This property selects $4_1$ as the **Higgs mass mechanism**.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt]
  \draw (-1.2, 0)
    .. controls (-1.5, 1.0) and (-0.4, 1.4) .. (0.0, 0.6)
    .. controls (0.4, -0.2) and (-0.4, -0.2) .. (0.0, -0.6)
    .. controls (0.4, -1.4) and (1.5, -1.0) .. (1.2, 0)
    .. controls (1.0, 1.0) and (-1.0, 1.0) .. (-1.2, 0);
  \node at (-1.8, 0) {\small $4_1$};
  \node at (3.5, 0)
    {$\beta = \sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}$};
\end{tikzpicture}
```

**Borromean rings $\mathcal{B}_3 = 6^3_2$**

The Borromean rings are three mutually linked circles such that removing any one frees the other two; no two are individually linked. The braid word is $(\sigma_0\sigma_1^{-1})^3 \in B_3$ (three strands, six crossings). The hyperbolic volume is $\mathrm{Vol}(\mathcal{B}_3) = 8G$ (twice the volume of a regular ideal octahedron, where $G$ is Catalan's constant). This provides the **three-quark confinement** identity for the proton, neutron, and $^4$He nucleus, and sets the binding-energy scale $\alpha = m_e \cdot 8G \approx 3.7445$ MeV.

```tex
\begin{tikzpicture}[scale=0.85, line width=1.2pt]
  % three circles arranged at 120° offsets
  \def\R{0.85}
  \def\d{0.55}
  \draw[red!70!black] (0, \d) circle (\R);
  \draw[green!50!black] ({-\d*0.866}, {-\d*0.5}) circle (\R);
  \draw[blue!70!black] ({\d*0.866}, {-\d*0.5}) circle (\R);
  \node at (0, -2.0) {\small $6^3_2 = \mathcal{B}_3$};
  \node at (4.7, 0)
    {$\beta = (\sigma_0\sigma_1^{-1})^3 \in B_3$};
\end{tikzpicture}
```

(The schematic above shows the three rings overlapping; the actual over/under crossing pattern alternates so that no two rings are individually linked. See KnotInfo entry $L6a4$, also known as the three-component Brunnian link.)

**Cross-reference table**

See [Table 1](#tbl:binding-knots-visual-inventory-table1-data).

**Higher-order links (in mass-table-ppb pipeline)**

The zero-parameter Kashaev law $B = \rho_F \cdot \mathrm{Vol}_{\mathrm{hyp}}(K)$ uses additional hyperbolic knots and links that have no diagram here:

See [Table 2](#tbl:binding-knots-visual-inventory-table2-data).

These are flagged `census-assigned` in the pipeline. This indicates the assignment was selected via census search to match AME \cite{ame2020} binding energies, rather than derived from first principles.
