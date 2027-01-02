Consider a [QOU](#meqou-foundations:def:quantum-observable-universe) governed by :refterm[brane]{#meqou-annexes:brane} fluid velocity $v = \nabla_A S$ and vorticity $\omega = \mathrm{curl}_Av = \nabla_A \times v$. Define the **categorical helicity** of a vortex configuration $\{\varrho_1, \ldots, \varrho_n\}$ as

$$
  \mathcal{H}_q
  = 
  \sum_{i} \oint_{\varrho_i}
  v \cdot \omega\,ds
  + 
  2\sum_{i < j}
  \mathrm{lk}(\varrho_i, \varrho_j)
  \Gamma_i^{(q)}\Gamma_j^{(q)},
$$

where $\mathrm{lk}(\varrho_i, \varrho_j) \in \mathbb{Z}$ is the Gauss linking number of the two filaments and $\Gamma_i^{(q)} = [j_i]_q[j_i + 1]_q$ indicates the quantised circulation of filament $\varrho_i$ at intensity level $j_i$.

Then:

1. **Conservation.** As long as the filaments evolve by framed isotopy (no reconnection), the [quantum Euler equation](#rem:madelung-fluid) conserves $\mathcal{H}_q$: $d\mathcal{H}_q/dt = 0$ \cite{moreau1961,moffatt1969}.
2. **Decomposition.** The categorical helicity resolves into three distinct topological invariants:

   $$
     \mathcal{H}_q
     = 
     \underbrace{\sum_i \mathrm{Wr}(\varrho_i)
       (\Gamma_i^{(q)})^2}_{\text{writhe}}
     + 
     \underbrace{\sum_i \mathrm{Tw}(\varrho_i)
       (\Gamma_i^{(q)})^2}_{\text{twist}}
     + 
     \underbrace{2\sum_{i<j}
       \mathrm{lk}(\varrho_i,\varrho_j)
       \Gamma_i^{(q)}\Gamma_j^{(q)}}_{\text{linking}},
   $$

   where $\mathrm{Wr}(\varrho_i)$ and $\mathrm{Tw}(\varrho_i)$ are the classical writhe and twist of the framed filament, obeying the Călugăreanu--White--Fuller relation $\mathrm{Wr} + \mathrm{Tw} = \mathrm{Lk}$ \cite{calugareanu1961,white1969}, with $\mathrm{Lk}$ the integer self-linking of the framing. The parameter $q$ enters only through the circulations $\Gamma_i^{(q)}$. Reading the circulation of a filament at intensity level $j_i$ as $\Gamma_i^{(q)} = [j_i]_q[j_i + 1]_q$ is an identification, not a consequence of the fluid equations.

3. **Jones polynomial refinement.** Classical helicity does not separate knot types. For a single thin tube of flux $\Gamma$ it equals $\Gamma^2(\mathrm{Wr} + \mathrm{Tw}) = \Gamma^2\,\mathrm{Lk}$, the flux squared times the framing number \cite{moffatt-ricca-helicity}. The value therefore depends on the framing of the tube, not on its knot type: it vanishes exactly for a zero-framed tube, and the unknot and the trefoil both admit zero-framed and non-zero-framed tubes. The Jones polynomial $J_L(q) = \mathrm{tr}_M(\rho(\beta_L))$, computed via the [Markov trace](#meqou-foundations:thm:jones-markov-trace) on the Iwahori--Hecke algebra, acts as an **invariant of knot type**: it separates knot types that $\mathcal{H}_q$ does not, for instance the unknot and the trefoil.

   *Where the closure enters, and what is conserved.* $J_L$ is a value of the tangle's braid word
   $\beta$ only after the strands are closed: a cup below and a cap above each strand, the return
   arcs adding no crossing ([closure](#meqou-foundations:prop:closure-unseen-subword)). Closure is a trace, so it
   factors through the annular class of $\beta$ in
   $\mathrm{HH}_0 = H_n(q)/[H_n(q), H_n(q)]$, which keeps every sector character $\chi_\lambda$; the
   Markov trace then averages the sectors. Three statements follow directly from the stated input.

   - *Isotopy.* [A smooth ideal flow carries vortex lines with it](#prop:vortex-lines-move-with-the-fluid), so the closed
     vortex link at time $t$ is isotopic to the link at time $0$. By [Alexander's theorem](#meqou-foundations:prop:alexander-theorem) and
     [Markov's theorem](#meqou-foundations:prop:markov-theorem) the two braid words are joined by
     conjugations, stabilisations $x \mapsto x\,\sigma_n^{\pm 1}$ and their inverses. Along such a
     path the Markov trace changes only by the recorded stabilisation factors, so the normalised
     value $J_L$ is conserved.
   - *Fixed axis.* If the tangle stays a closed braid on the same strands around a fixed axis, the
     path uses conjugations only. Then the whole annular class is conserved, and with it every
     sector character, which is finer than $J_L$. Under stabilisation the strand number changes and
     only the Markov-normalised value survives.
   - *Reconnection.* A reconnection replaces one crossing $\sigma$ by $\sigma^{-1}$ and breaks
     isotopy. By the skein relation $\sigma - \sigma^{-1} = q - q^{-1}$, every closure invariant
     jumps by exactly $q - q^{-1}$ times its value on the word with that crossing smoothed.

   The two inputs to the isotopy statement are the [transport of vortex lines](#prop:vortex-lines-move-with-the-fluid), which is proved for the classical Euler
   equation of a barotropic fluid, and [Markov's theorem](#meqou-foundations:prop:markov-theorem). The classical counterpart of closing the strands is the asymptotic linking
   number, where long orbit segments are closed by short paths whose contribution vanishes in the
   limit \cite{komendarczyk2008}.

4. **:refterm[Classical limit]{#meqou-foundations:classical-limit-functor}.** As $q \to 1$, the circulations collapse ($[j]_q[j+1]_q \to j(j+1)$), the linking, writhe and twist are unchanged, and $\mathcal{H}_q$ simplifies to classical Moffatt helicity $H = \int v \cdot \omega\,dV$.
