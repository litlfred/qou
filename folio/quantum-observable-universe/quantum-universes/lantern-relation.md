Let $\mathbf{C}$ be a braided monoidal category with a [time operator](#def:quantum-universe) $T$. Associators are left out.

1. **Three strands.** For all objects $X, Y, Z$,

$$
  T_{X \otimes Y \otimes Z} \circ (T_X \otimes T_Y \otimes T_Z)
  \;=\; (T_{X \otimes Y} \otimes \mathrm{id}_Z) \circ T'_{XZ} \circ (\mathrm{id}_X \otimes T_{Y \otimes Z}),
$$

  where $T'_{XZ}$ is one turn of the pair $X, Z$. These two are not neighbours, so $Z$ is carried past $Y$, the pair turns, and $Z$ is carried back:

$$
  T'_{XZ} \;=\; (\mathrm{id}_X \otimes \beta_{Z,Y}) \circ (T_{X \otimes Z} \otimes \mathrm{id}_Y) \circ (\mathrm{id}_X \otimes \beta_{Z,Y})^{-1}.
$$

2. **The other side.** If $Z$ is carried past $Y$ on the other side, the last two factors change places:

$$
  T_{X \otimes Y \otimes Z} \circ (T_X \otimes T_Y \otimes T_Z)
  \;=\; (T_{X \otimes Y} \otimes \mathrm{id}_Z) \circ (\mathrm{id}_X \otimes T_{Y \otimes Z}) \circ T''_{XZ},
$$

$$
  T''_{XZ} \;=\; (\mathrm{id}_X \otimes \beta_{Y,Z})^{-1} \circ (T_{X \otimes Z} \otimes \mathrm{id}_Y) \circ (\mathrm{id}_X \otimes \beta_{Y,Z}).
$$

3. **Any number of strands.** Let $n \ge 2$ and let $X_1, \ldots, X_n$ be objects. For $i < j$ let $T_{ij}$ be one turn of the pair $X_i, X_j$, where $X_j$ is carried past $X_{j-1}, \ldots, X_{i+1}$ as in item 1 and then carried back. Then

$$
  T_{X_1 \otimes \cdots \otimes X_n} \circ (T_{X_1} \otimes \cdots \otimes T_{X_n})^{n-2}
  \;=\; T_{12} \circ (T_{13} \circ T_{23}) \circ (T_{14} \circ T_{24} \circ T_{34}) \circ \cdots \circ (T_{1n} \circ \cdots \circ T_{n-1,n}).
$$

  Since $T$ is invertible, the time of any number of strands is made of the times of single strands and of pairs.

```tex
\begin{tikzpicture}[scale=1.05, line width=1.1pt, line cap=round]
  \foreach \s/\name in {0/{$T_{X\otimes Y},\;T_{Y\otimes Z}$},4.4/{$T'_{XZ}$ and $T''_{XZ}$}} {
    \begin{scope}[xshift=\s cm]
      \draw (0,0) ellipse (1.9 and 1.25);
      \foreach \x/\l in {-1/X,0/Y,1/Z} {
        \fill[gray!35] (\x,0) circle (.24); \draw (\x,0) circle (.24); \node at (\x,0) {$\l$};
      }
      \node at (0,-1.65) {\name};
    \end{scope}
  }
  \draw[blue, dashed] (-.5,0) ellipse (.95 and .5);
  \draw[red, dashed] (.5,0) ellipse (.95 and .62);
  \begin{scope}[xshift=4.4cm]
    \draw[blue, dashed] (-1.36,.05) .. controls (-1.36,.5) and (-.75,.5) .. (-.6,.05)
      .. controls (-.45,-.55) and (.45,-.55) .. (.6,.05)
      .. controls (.75,.5) and (1.36,.5) .. (1.36,.05)
      .. controls (1.36,-1.2) and (-1.36,-1.2) .. (-1.36,.05);
    \draw[red, dashed] (-1.5,-.05) .. controls (-1.5,-.6) and (-.7,-.6) .. (-.55,-.05)
      .. controls (-.4,.55) and (.4,.55) .. (.55,-.05)
      .. controls (.7,-.6) and (1.5,-.6) .. (1.5,-.05)
      .. controls (1.5,1.25) and (-1.5,1.25) .. (-1.5,-.05);
  \end{scope}
\end{tikzpicture}
```

In the [picture of Dehn twists](#rem:time-as-dehn-twist) the left side of item 1 twists along the edge of the disc and along the three holes, and the right side twists along three circles that each go around two holes. For the holes $X$ and $Z$ two such circles are drawn, one on each side of $Y$, and each belongs to its own order of the factors. This is the lantern relation of the theory of surfaces, found by Dehn and again by Johnson \cite{margalit2002}.
