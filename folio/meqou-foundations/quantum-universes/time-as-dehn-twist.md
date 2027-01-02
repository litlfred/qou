Give a strand some width, so that it is a ribbon and one can see it turn. Seen end on, the strands $X_1, \ldots, X_n$ are $n$ round holes in a disc. Take a circle in the disc that avoids the holes, cut along it, turn the inner side once around, and glue it back. This is a **:defterm[Dehn twist]{#dehn-twist}**. Outside a thin collar of the circle nothing has moved, but a line that crosses the circle now goes once around it on the way in.

```tex
\begin{tikzpicture}[scale=1.05, line width=1.1pt, line cap=round]
  \begin{scope}
    \draw (0,0) circle (1.4);
    \draw[dashed] (0,0) circle (.95);
    \fill[gray!35] (0,0) circle (.4); \draw (0,0) circle (.4);
    \draw[blue, line width=1.5pt] (.4,0) -- (1.4,0);
    \node at (0,0) {$X$};
    \node at (0,-1.8) {before};
  \end{scope}
  \draw[->] (1.8,0) -- node[above] {$T_X$} (2.8,0);
  \begin{scope}[xshift=4.6cm]
    \draw (0,0) circle (1.4);
    \fill[gray!35] (0,0) circle (.4); \draw (0,0) circle (.4);
    \draw[blue, line width=1.5pt, domain=0:360, samples=120, smooth, variable=\t]
      plot ({(.4+\t/360)*cos(\t)},{(.4+\t/360)*sin(\t)});
    \node at (0,0) {$X$};
    \node at (0,-1.8) {after one turn};
  \end{scope}
  \begin{scope}[xshift=9cm]
    \draw (0,0) circle (1.4);
    \fill[gray!35] (-.55,0) circle (.24); \draw (-.55,0) circle (.24);
    \fill[gray!35] (.55,0) circle (.24); \draw (.55,0) circle (.24);
    \draw[blue, dashed] (-.55,0) circle (.4);
    \draw[blue, dashed] (.55,0) circle (.4);
    \draw[red, dashed] (0,0) ellipse (1.2 and .68);
    \node at (-.55,0) {$X$}; \node at (.55,0) {$Y$};
    \node[blue] at (0,-.98) {\small $T_X,\,T_Y$};
    \node[red] at (0,.98) {\small $T_{X\otimes Y}$};
    \node at (0,-1.8) {the circles of the Time axiom};
  \end{scope}
\end{tikzpicture}
```

One turn $T_X$ is the Dehn twist along a circle around the strand $X$. One turn $T_{X \otimes Y}$ is the Dehn twist along a circle around the strands $X$ and $Y$ together. It turns each of the two strands once and carries them once around each other. That is the Time axiom of a [quantum universe](#def:quantum-universe),

$$
  T_{X \otimes Y} \;=\; M_{X,Y} \circ (T_X \otimes T_Y),
$$

so in this picture the axiom is a fact about circles in a disc. The [meeting time](#def:categorical-time) $M_{X,Y}$ is what is left of the big twist when the two small ones are taken away. The [clock](#def:categorical-time) counts Dehn twists along one circle, and twisting the other way is $T^{-1}$; which way is called positive is a convention.

The width matters. Around a mere point the twist could be undone by rotating the inside of the circle. Around a hole it cannot, when the edges of the hole and of the disc are held fixed, and it is one full turn of the ribbon.

The picture is a guide, and the Dehn twist is not a further axiom. Braids of ribbons act on tensor products in every category with a time operator \cite{joyal1993}, and what the picture suggests for three or more strands is proved from the braiding and the Time axiom in the [lantern relation](#thm:lantern-relation).
