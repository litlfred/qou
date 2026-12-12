Strings run from bottom to top and the tensor product runs from left to right. A cap is the evaluation $\mathrm{ev}\colon V\otimes V^{*}\to \mathbf 1$ and a cup is the coevaluation $\mathrm{coev}\colon \mathbf 1\to V^{*}\otimes V$.

**Rigidity.** The only axiom of duality is the snake (zigzag) equation: bending a string up, over and down gives the identity.

```tex
\begin{tikzpicture}[scale=0.9, line width=1.2pt, line cap=round]
  \draw (0,0) -- (0,1) arc[start angle=180,end angle=0,radius=.5] -- (1,.5)
        arc[start angle=180,end angle=360,radius=.5] -- (2,2);
  \node at (3,1) {$=$};
  \draw (4,0) -- (4,2);
\end{tikzpicture}
```

**Braiding and the Hecke relation.** The two crossings are $\sigma$ and $\sigma^{-1}$. The skein form of the Hecke relation is $\sigma-\sigma^{-1}=h\cdot\mathrm{id}$, with $h=q-q^{-1}$.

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

**The loop value.** With $e=\text{cup}\circ\text{cap}$ and $\sigma=q\cdot\mathrm{id}-e$, the Hecke relation is equivalent to the loop relation $e^{2}=[2]\,e$, where $[2]=q+q^{-1}$ is the value of a closed loop, the categorical dimension of $V$. This is Lean `QOU.PreTranscription.hecke_cupcap_sq`.

**Kink.** A positive kink on a closed strand is the twist $\theta=q^{N}$ for $\sigma$ normalised with eigenvalues $q,-q^{-1}$ on $V^{\otimes 2}=\mathrm{Sym}^2\oplus\mathrm{Alt}^2$, and the loop value is $[N]$. So the Markov stabilisation factor is $z_N=\theta/[N]=q^{N}/[N]$ and $z_N-h=q^{-N}/[N]$. Lean: `kink_identity`, `opposite_kink` (conditional on the $\mathrm{Sym}^2\oplus\mathrm{Alt}^2$ decomposition).

**Naturality of the braiding.**

```tex
\begin{tikzcd}
X\otimes Y \arrow[r,"c_{X{,}Y}"] \arrow[d,"f\otimes g"'] & Y\otimes X \arrow[d,"g\otimes f"] \\
X'\otimes Y' \arrow[r,"c_{X'{,}Y'}"'] & Y'\otimes X'
\end{tikzcd}
```

**The Frobenius law** for the Frobenius--Hopf object $A$: $\Delta\circ m=(m\otimes 1)\circ(1\otimes\Delta)$.

```tex
\begin{tikzcd}
A\otimes A \arrow[r,"1\otimes\Delta"] \arrow[d,"m"'] & A\otimes A\otimes A \arrow[d,"m\otimes 1"] \\
A \arrow[r,"\Delta"'] & A\otimes A
\end{tikzcd}
```

**The fibre functor.** $\tau$ is strong monoidal, so the square below commutes for the structure maps $\mu$, but $\tau$ is not braided: $\tau(c)$ and the swap of $\tau X\otimes\tau Y$ need not agree.

```tex
\begin{tikzcd}
\tau(X\otimes Y) \arrow[r,"\mu"] \arrow[d,"\tau(c_{X{,}Y})"'] & \tau X\otimes \tau Y \arrow[d,"\mathrm{swap}"] \\
\tau(Y\otimes X) \arrow[r,"\mu"'] & \tau Y\otimes\tau X
\end{tikzcd}
```

**Schur--Weyl as Hom-duals.** Rigidity bends $\mathrm{End}(V^{\otimes n})$ to $\mathrm{Hom}(\mathbf 1,V^{\otimes 2n})$, which is spanned by cup and cap diagrams. For a rank-two generator these generate the Temperley--Lieb algebra $\mathrm{TL}_n([2])$, and the Jones--Wenzl projectors $P_k$ cut out the simple objects. The Pieri step $\tau(P_{k+1})=\tau(P_k)-\tau(P_k')$ and the rank recurrence $r_{k+2}+r_k=n\,r_{k+1}$ are Lean `trace_pieri` and `fusionRank_two` (conditional on the Wenzl partial-trace identity).
