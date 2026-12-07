The idea is that a normal form is a faithful name: it is computed from the element and evaluates back to it. Two hadrons with the same name therefore have the same element of the Hecke algebra, and anything computed from that element agrees. The argument says nothing about braid isotopy in that direction; isotopy only enters in the converse remark below.

Let $\beta, \beta'$ be braid words for the two hadrons, with images $T_\beta, T_{\beta'} \in H_n(R, q)$.

**Step 1. The normal form evaluates back.** Gröbner–Shirshov reduction for the Hecke presentation terminates and is confluent, so every element $T$ of $H_n(R, q)$ has exactly one reduced word $\mathrm{NF}(T)$, its :refterm[Hecke normal form]{#hecke-normal-form}, and evaluating that word in the algebra gives $T$ back \cite{jones1987}.

**Step 2. Equal normal forms, equal elements.** If $\mathrm{NF}(T_\beta) = \mathrm{NF}(T_{\beta'})$, evaluate both sides: by Step 1 the left side evaluates to $T_\beta$ and the right side to $T_{\beta'}$, so $T_\beta = T_{\beta'}$. The two hadrons share crossing partition and localisation point $p$ by hypothesis, so they define the same Hecke class.

**Step 3. Invariants agree.** An invariant that factors through $H_n(R, q)$ is a function of $T_\beta$; equal arguments give equal values. In particular the Markov trace satisfies $\mathrm{tr}_M(T_\beta) = \mathrm{tr}_M(T_{\beta'})$. $\square$

**The converse direction.** Braid isotopy does not change the Hecke class, because the moves of braid isotopy hold as identities in $H_n(R, q)$: $\sigma_i \sigma_i^{-1} = 1$, and $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$. So isotopic braids have the same normal form. The statement does not claim the other way round.

In Lean, Steps 2 and 3 are `heckeClass_eq_of_nf_eq` in `QOU.HadronHeckeClass`, for any section of the evaluation map, so the cited normal-form theorem of Step 1 enters as that section. The converse moves are `evalWord_cancel` and `evalWord_braid`, proved from the Hecke relations for the word evaluation of `QOU.IwahoriHecke.MarkovTraceSymmetries`.
