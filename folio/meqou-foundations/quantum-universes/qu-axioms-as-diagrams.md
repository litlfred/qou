Strings run from bottom to top and the tensor product runs from left to right. A cap is the evaluation $\mathrm{ev}\colon V\otimes V^{*}\to \emptystrand$ and a cup is the coevaluation $\mathrm{coev}\colon \emptystrand\to V^{*}\otimes V$.

**The time axiom.** Two strands that turn together turn once each and go once around each other.

```tex
\begin{tikzcd}[column sep=5em]
X\otimes Y \arrow[r,"T_X\otimes T_Y"] \arrow[rr,bend right=25,"T_{X\otimes Y}"'] & X\otimes Y \arrow[r,"\beta_{Y{,}X}\circ\beta_{X{,}Y}"] & X\otimes Y
\end{tikzcd}
```

**The frame axiom** is the naturality square in the [definition](#def:quantum-universe), together with its universality.

**Exchange and time.** The cap on the left is a pairing $f(ab)$ of two elements of the :refterm[aether]{#meqou-annexes:aether}, for example $\int ab$. Exchanging the two strands costs one turn $T$, a direct consequence of universality of the frame. The cap on the right pairs a strand with its antiparticle; that a turn slides from one leg to the other is part of axiom W0 of bare observability in the following chapter.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \draw (1,.6) .. controls (1,1.1) and (0,1.1) .. (0,1.6);
  \draw[white, line width=5pt] (0,.6) .. controls (0,1.1) and (1,1.1) .. (1,1.6);
  \draw (0,.6) .. controls (0,1.1) and (1,1.1) .. (1,1.6);
  \draw (0,1.6) arc[start angle=180,end angle=0,radius=.5];
  \draw (0,-.2) -- (0,.6); \draw (1,-.2) -- (1,.6);
  \node[draw,fill=white,inner sep=2pt] at (1,.3) {$T$};
  \node at (1.8,.9) {$=$};
  \draw (2.6,-.2) -- (2.6,1.6) arc[start angle=180,end angle=0,radius=.5] -- (3.6,-.2);
  \begin{scope}[xshift=6cm]
  \draw (0,-.2) -- (0,1.6) arc[start angle=180,end angle=0,radius=.5] -- (1,-.2);
  \node[draw,fill=white,inner sep=2pt] at (0,.7) {$T$};
  \node at (1.8,.9) {$=$};
  \draw (2.6,-.2) -- (2.6,1.6) arc[start angle=180,end angle=0,radius=.5] -- (3.6,-.2);
  \node[draw,fill=white,inner sep=2pt] at (3.6,.7) {$T$};
  \end{scope}
\end{tikzpicture}
```

**Rigidity.** The only axiom of duality is the snake (zigzag) equation: bending a string up, over and down gives the identity.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \draw (0,0) -- (0,1) arc[start angle=180,end angle=0,radius=.5] -- (1,.5)
        arc[start angle=180,end angle=360,radius=.5] -- (2,2);
  \node at (3,1) {$=$};
  \draw (4,0) -- (4,2);
\end{tikzpicture}
```

**Braiding and the quadratic skein relation.** The two crossings are $\sigma$ and $\sigma^{-1}$. For a quadratic crossing with invertible symmetric eigenvalue $\lambda$ and antisymmetric eigenvalue $-\lambda^{-1}$, the skein relation is $\sigma-\sigma^{-1}=h\cdot\mathrm{id}$, with $h=\lambda-\lambda^{-1}$.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  % sigma
  \draw (1,0) .. controls (1,.5) and (0,.5) .. (0,1);
  \draw[white, line width=5pt] (0,0) .. controls (0,.5) and (1,.5) .. (1,1);
  \draw (0,0) .. controls (0,.5) and (1,.5) .. (1,1);
  \node at (1.6,.5) {$-$};
  % sigma inverse
  \draw (3.2,0) .. controls (3.2,.5) and (2.2,.5) .. (2.2,1);
  \draw[white, line width=5pt] (2.2,0) .. controls (2.2,.5) and (3.2,.5) .. (3.2,1);
  \draw (2.2,0) .. controls (2.2,.5) and (3.2,.5) .. (3.2,1);
  \draw[white, line width=5pt] (3.2,0) .. controls (3.2,.5) and (2.2,.5) .. (2.2,1);
  \draw (3.2,0) .. controls (3.2,.5) and (2.2,.5) .. (2.2,1);
  \node at (4.1,.5) {$=\;h$};
  \draw (5.2,0) -- (5.2,1);
  \draw (6.0,0) -- (6.0,1);
\end{tikzpicture}
```

**The loop value.** With $e=\text{cup}\circ\text{cap}$ and $\sigma=\lambda\cdot\mathrm{id}-e$, the quadratic skein relation is equivalent to the loop relation $e^{2}=\delta\,e$, where $\delta=\lambda+\lambda^{-1}$ is the value of a closed loop, the categorical dimension of $V$.

**Kink.** A positive kink on a closed strand is one turn of time, $T=\lambda^{N}$ for $\sigma$ normalised with eigenvalues $\lambda,-\lambda^{-1}$ on $V^{\otimes 2}=\mathrm{Sym}^2\oplus\mathrm{Alt}^2$, and the loop value is $[N]$. So the Markov stabilisation factor is $z_N=T/[N]=\lambda^{N}/[N]$ and $z_N-h=\lambda^{-N}/[N]$. Both kink identities are conditional on the decomposition $V^{\otimes 2}=\mathrm{Sym}^2\oplus\mathrm{Alt}^2$.

**Naturality of the braiding.**

```tex
\begin{tikzcd}
X\otimes Y \arrow[r,"c_{X{,}Y}"] \arrow[d,"f\otimes g"'] & Y\otimes X \arrow[d,"g\otimes f"] \\
X'\otimes Y' \arrow[r,"c_{X'{,}Y'}"'] & Y'\otimes X'
\end{tikzcd}
```

**The Frobenius law.** Where the pairing $\int ab$ is perfect on $A$, it turns the product $m$ into a second coproduct $\Delta_m$ satisfying the Frobenius relation $\Delta_m\circ m=(m\otimes 1)\circ(1\otimes\Delta_m)$. This is not the coproduct $\Delta$ of the :refterm[Hopf object]{#meqou-annexes:hopf-algebra}.

```tex
\begin{tikzcd}
A\otimes A \arrow[r,"1\otimes\Delta_m"] \arrow[d,"m"'] & A\otimes A\otimes A \arrow[d,"m\otimes 1"] \\
A \arrow[r,"\Delta_m"'] & A\otimes A
\end{tikzcd}
```

**The fibre functor.** $\tau$ is strong monoidal, so the square below commutes for the structure maps $\mu$, but $\tau$ is not braided: $\tau(c)$ and the swap of $\tau X\otimes\tau Y$ need not agree.

```tex
\begin{tikzcd}
\tau(X\otimes Y) \arrow[r,"\mu"] \arrow[d,"\tau(c_{X{,}Y})"'] & \tau X\otimes \tau Y \arrow[d,"\mathrm{swap}"] \\
\tau(Y\otimes X) \arrow[r,"\mu"'] & \tau Y\otimes\tau X
\end{tikzcd}
```

**Schur--Weyl as Hom-duals.** Rigidity bends $\mathrm{End}(V^{\otimes n})$ to $\mathrm{Hom}(\emptystrand,V^{\otimes 2n})$, which is spanned by cup and cap diagrams. For a rank-two generator these generate the Temperley--Lieb algebra $\mathrm{TL}_n([2])$, and the Jones--Wenzl projectors $P_k$ cut out the simple objects. The Pieri step $\tau(P_{k+1})=\tau(P_k)-\tau(P_k')$ and the rank recurrence $r_{k+2}+r_k=n\,r_{k+1}$ are conditional on the Wenzl partial-trace identity.

**The antipode.** The antipode $S$ of the Hopf structure satisfies $m\circ(S\otimes 1)\circ\Delta=\eta\circ\varepsilon$.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \draw (0,0) -- (0,.6);
  \draw (0,.6) .. controls (0,1) and (-.5,1) .. (-.5,1.4);
  \draw (0,.6) .. controls (0,1) and (.5,1) .. (.5,1.4);
  \node[draw,fill=white,minimum width=.5cm,minimum height=.4cm,inner sep=1pt] at (-.5,1.7) {$S$};
  \draw (-.5,1.95) .. controls (-.5,2.3) and (0,2.3) .. (0,2.7);
  \draw (.5,1.4) -- (.5,2.0) .. controls (.5,2.3) and (0,2.3) .. (0,2.7);
  \draw (0,2.7) -- (0,3.2);
  \node at (1.6,1.6) {$=$};
  \draw (2.6,0) -- (2.6,.5); \fill (2.6,.5) circle (2pt);
  \fill (2.6,2.7) circle (2pt); \draw (2.6,2.7) -- (2.6,3.2);
\end{tikzpicture}
```

**Markov stabilisation.** The closure $\hat\beta$ joins each top strand to the bottom strand around the right. Stabilisation adds a strand and one crossing: $\widehat{(\beta\otimes 1)\sigma_n}$ has the same closure as $\hat\beta$ up to a kink, so $\mathrm{tr}_M(\beta\sigma_n)=z\,\mathrm{tr}_M(\beta)$. The kink is one turn $T$ and the free strand is the loop value $[N]$, so $z_N=T/[N]$ (see above).

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \draw (0,0) .. controls (0,.8) and (1.6,.4) .. (1.6,1.2) .. controls (1.6,1.9) and (.9,1.9) .. (.9,1.3)
        .. controls (.9,.9) and (1.5,.8) .. (1.6,.6);
  \node at (2.4,.8) {$=\;T$};
  \draw (3.6,0) -- (3.6,1.6);
\end{tikzpicture}
```

**Jones--Wenzl recursion.** The projector $P_{k+1}$ is $P_k\otimes 1$ minus $\tfrac{[k]}{[k+1]}$ times $(P_k\otimes 1)\,e_k\,(P_k\otimes 1)$, where $e_k$ is the cup--cap on the last two strands, and $P_k\circ P_k=P_k$.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \node[draw,minimum width=1.4cm,minimum height=1cm] at (0,.6) {$P_{k+1}$};
  \node at (1.4,.6) {$=$};
  \node[draw,minimum width=1cm,minimum height=1cm] at (2.6,.6) {$P_k$}; \draw (3.4,0) -- (3.4,1.2);
  \node at (4.2,.6) {$-\;\tfrac{[k]}{[k+1]}$};
  \node[draw,minimum width=.9cm,minimum height=.5cm] at (6.1,1.6) {$P_k$};
  \draw (6.7,0) .. controls (6.7,.5) and (7.3,.5) .. (7.3,0);
  \draw (6.7,1.2) .. controls (6.7,.8) and (7.3,.8) .. (7.3,1.2);
  \draw (6.1,1.35) -- (6.1,.0);
  \node[draw,minimum width=.9cm,minimum height=.5cm] at (6.1,-.2) {$P_k$};
\end{tikzpicture}
```

The Pieri step and the rank recurrence are conditional, as stated above; the recurrence has the same form for every rank $n$.
