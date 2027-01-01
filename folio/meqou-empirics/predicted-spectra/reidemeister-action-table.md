Every braid move acts on the three sectors of the :refterm[categorical action]{#meqou-foundations:categorical-action} $\mathfrak{S}_q = \mathfrak{S}_q^{\mathrm{grav}} + \mathfrak{S}_q^{\mathrm{gauge}} + \mathfrak{S}_q^{\mathrm{matter}}$ ([canonical action](#meqou-foundations:prop:qou-canonical-action)). For a :refterm[nucleus]{#meqou-standard-model:stable-nucleus} $\mathcal{N}(Z, N)$ evaluated at the braid representative $\beta \in B_A$,

$$
  \mathfrak{S}_q[\beta]
  = 
  \underbrace{E_0}_{\text{gravity}}
  + 
  \underbrace{\sum_{\text{crossings}} \mathcal{S}_{ij}(q)}_{\text{gauge}}
  + 
  \underbrace{\mathfrak{S}_q^{\mathrm{matter}}}_{\text{matter (Pauli + pairing)}}.
$$

The gauge sector decomposes via the Iwahori–Hecke algebra: each crossing $\sigma_i$ contributes weight $q$ (positive), $q^{-1}$ (negative), or $(q + q^{-1})/2$ (mixed). The table records how each Reidemeister, Markov and Skein move, and the Hecke relation, is booked in the three sectors, the hyperbolic volume and the Markov trace. The sector columns are bookkeeping of the action model; the volume and trace columns are facts about links and the Ocneanu trace, explained after the table.

```tex
\begin{adjustbox}{max width=\linewidth}
\renewcommand{\arraystretch}{1.4}
\begin{tabular}{l|c|c|c|c|c|c}
\toprule
\textbf{Move} & \textbf{Algebra} &
  $\mathfrak{S}^{\mathrm{grav}}$ &
  $\mathfrak{S}^{\mathrm{gauge}}$ &
  $\mathfrak{S}^{\mathrm{matter}}$ &
  \textbf{Vol} & \textbf{tr} \\
\midrule
R1 (self-twist) &
  closure of $\beta \mapsto \beta \sigma_n^{\pm 1}$ &
  $0$ &
  $+q \text{ or } +q^{-1}$ &
  $0$ &
  preserved &
  $\times z_{\pm}$ \\
\midrule
Hecke relation &
  $\sigma_i^2 = (q{-}q^{-1})\sigma_i + 1$ &
  $0$ &
  \textbf{splits:} $(q{-}q^{-1})\sigma + 1$ &
  $0$ &
  n/a &
  preserved \\
\midrule
R2 (classical) &
  $\sigma_i \sigma_i^{-1} = 1$ &
  $0$ &
  $0$ (cancels) &
  $0$ &
  preserved &
  preserved \\
\midrule
R3 (Yang--Baxter) &
  $\sigma_i\sigma_{i+1}\sigma_i$
  $= \sigma_{i+1}\sigma_i\sigma_{i+1}$ &
  $0$ &
  $0$ &
  $0$ &
  preserved &
  preserved \\
\midrule
Far comm. &
  $\sigma_i\sigma_j = \sigma_j\sigma_i$ &
  $0$ &
  $0$ &
  $0$ &
  preserved &
  preserved \\
\midrule
Markov I &
  $\beta \mapsto \gamma\beta\gamma^{-1}$ &
  $0$ &
  $0$ &
  $0$ &
  preserved &
  preserved \\
\midrule
Markov II &
  $\beta \mapsto \beta \sigma_n^{\pm 1}$ &
  $0$ &
  $+q^{\pm 1}$ &
  $0$ &
  preserved &
  $\times z_{\pm}$ \\
\midrule
Skein ($\mathfrak{d} \to \mathfrak{u}$) &
  $q[L_+] - q^{-1}[L_-]$
  $= (\check{q}{-}\check{q}^{-1})[L_0]$ &
  $0$ &
  \textbf{emits} $L_0$ &
  $\Delta\mathfrak{S}_q^{\mathrm{matter}}$ &
  \textbf{changes} &
  \textbf{changes} \\
\bottomrule
\end{tabular}
\end{adjustbox}
```

**Why the volume and trace columns hold.** Reidemeister moves R1, R2 and R3, and the Markov moves, do not change the link type of the closure, so they preserve the hyperbolic volume of the complement. The Hecke relation is different in kind: it is an identity in $H_A(q)$ that rewrites $\sigma_i^2$ as a linear combination of other words, so it has no volume of its own. It leaves the Markov trace unchanged because both sides are the same algebra element; it only redistributes the trace among normal-form words. The Ocneanu trace is invariant under conjugation (Markov I) and satisfies $\mathrm{tr}(x\,\sigma_n) = z\,\mathrm{tr}(x)$ for $x \in H_n(q)$. Since $\sigma_n^{-1} = \sigma_n - (q - q^{-1})$, it also satisfies $\mathrm{tr}(x\,\sigma_n^{-1}) = \bigl(z - (q - q^{-1})\bigr)\mathrm{tr}(x)$. A crossing change inside a word $x\,\sigma_i\,y$ changes the trace by $\mathrm{tr}(x\,\sigma_i\,y) - \mathrm{tr}(x\,\sigma_i^{-1}\,y) = (q - q^{-1})\,\mathrm{tr}(xy)$. For each value of $z$ there is exactly one such trace on the tower of algebras $H_n(q)$. Writing $z_+ = z$ and $z_- = z - (q - q^{-1})$ gives the Markov II entry, and R1 on a closed braid is the same stabilisation. The Skein row uses the normalisation of [the crossing-energy sign convention](#meqou-standard-model:rem:crossing-energy-crossing-sum), $q\,L_+ - q^{-1}L_- = (\check{q} - \check{q}^{-1})L_0$ (with $\check{q}^2 = q$), which differs from the Hecke normalisation $\sigma_i - \sigma_i^{-1} = (q - q^{-1})$ used in the other rows.
