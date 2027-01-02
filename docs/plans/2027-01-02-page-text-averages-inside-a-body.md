# Page text for the owner: averages inside a body of strands

Bean `qou-flv1`. Owner, 2027-01-02, on two statements about averages inside a confined body: "formalized and in paper?"

**Status.** Both statements are proved in Lean. Text 1 was approved on the owner's card of 2027-01-02 11:06Z ("Yes, add it (Recommended)", with the letter $T$ changed to $f$, since $T$ is the time) and is now the page `prop:averages-inside-a-body`. Text 2 was approved on the card of 11:16Z ("Yes, add it (Recommended)") and is now the page `rem:averages-of-a-nucleon`.

## What is new and what the book has

| Part | Book today | Lean |
|---|---|---|
| The projection on the antisymmetric part of `k` copies, by recursion | `prop:two-eigenvalue-strand`, item 1 | `MathlibExt/StrandAntisymmetriser.lean` |
| With trivial determinant it factors through the empty strand | the same page, item 2 | `volumePair` |
| The sum over all `k!` joinings is a number times this projection | **missing** | `SumOverJoinings.joinings_strand`, `joinings_volume` (new) |
| The square of the symmetriser, in the Hecke algebra | not on a page | `TrivialCentralIdempotent.x_mul_x` (reused) |
| Other shapes | `prop:young-symmetrisers-over-any-ring` | there |
| The average inside a body is forced when it has only scalar endomorphisms | **missing** | `ConfinedBodyAverage.inner_value_is_trace` |
| A state passes over and under alike | **missing**; `prop:strand-degree-properties`, item 4, has the case of a strand of degree 1 | `SumOverJoinings.state_over_eq_under` (new) |

Two words are avoided. *Confined* and *level* already have a meaning by energy in `def:confinement-level`. *Average over the strands* is `def:average-over-strands`, another average. No new definition is proposed.

## Text 1. A proposition in the foundations

**Place:** chapter "Dynamics of the vacuum", after the proof of `prop:two-eigenvalue-strand`.
**Before:** nothing. **After:**

> **Proposition (Averages inside a body).** *Let $\mathbf{C}$ be an $R$-linear braided monoidal category over a commutative ring $R$, with $R$-bilinear tensor product.*
>
> 1. *Inside. Let $P = P^2$ be a projection of an object $B$, let $T \colon B \to B$, and suppose $P T P = c\,P$ with $c \in R$. Then $\tau(PT) = c\,\tau(P)$ for every trace $\tau$ on $\mathrm{End}(B)$, that is, every $R$-linear $\tau \colon \mathrm{End}(B) \to R$ with $\tau(fg) = \tau(gf)$. So where $\tau(P)$ is a unit, $c$ is the trace average $\tau(PT)/\tau(P)$, the same for all such traces. If the multiples of $P$ are the only maps of the form $P T P$, every $T$ has such a $c$.*
> 2. *Over and under. Let $u \colon \emptystrand \to B$ and $v \colon B \to \emptystrand$ with $v u = \mathrm{id}$, and put $P = u v$. Then $P$ is a projection, and $P T P = u\,(v T u)\,v$ for every $T$. For every object $X$, the crossing of $B$ over $X$ and the crossing of $B$ under $X$ agree after $P$.*
> 3. *All joinings. Let $Y$ be a [Hecke strand](#def:hecke-strand) with $\beta_{Y,Y} = r\,g$, where $r$ and $q$ are units, let $k \ge 1$, and let $[1]_q, \dots, [k]_q$ be units. For a permutation $w$ of $k$ strands let $g_w$ be the product of the crossings $g_i$ along a shortest word for $w$. Then*
> $$
>   \sum_{w \in \mathfrak S_k} (-q)^{-\ell(w)}\, g_w \;=\; q^{-k(k-1)/2}\,[k]_q!\; p_k ,
> $$
> *where $p_k$ is the [projection on the antisymmetric part](#prop:two-eigenvalue-strand). If $Y$ has degree $k$ and trivial determinant, then $p_k = \omega^*\omega$, and item 2 holds for it.*
> 4. *Only one shape. If $e \colon Y^{\otimes k} \to Y^{\otimes k}$ satisfies $g_i\, e = q\,e$ for one crossing $g_i$, then the sum in item 3 composed with $e$ is zero.*

> **Proof.** *Item 1.* A trace does not change when a factor moves from the end to the front, so $\tau(PTP) = \tau(PPT) = \tau(PT)$. The left side is $c\,\tau(P)$. Nothing was chosen: the body itself fixes the average.
>
> *Item 2.* The formula for $PTP$ is the associativity of composition. The crossing is natural, so a state $u$ can be pulled through it. What is left is the crossing of the empty strand with $X$, which is the identity in both directions. Hence $u$ passes over and under $X$ alike, and so does $P = uv$.
>
> *Item 3.* Write $S$ for the sum and $t_i = -q^{-1} g_i$. The quadratic relation of $g_i$ becomes $(t_i - q^{-2})(t_i + 1) = 0$. So the $t_i$ generate a Hecke algebra with parameter $q^{-2}$, and $S$ is the sum of all its standard basis elements. Multiplying by $t_i$ pairs the permutations $w$ and $s_i w$, and the quadratic relation shows that the sum is only multiplied by $q^{-2}$. So $g_i S = S g_i = -q^{-1} S$: a crossing more or less makes no difference except for its number. Therefore $S p_k = S$, because $p_k$ fixes every antisymmetric map. On the other side each $g_i$ acts on $p_k$ by $-q^{-1}$, so the term of $w$ acts by $q^{-2\ell(w)}$ and $S p_k = \big(\sum_w q^{-2\ell(w)}\big)\,p_k$. This number is $\prod_{j=1}^{k} (1 + q^{-2} + \dots + q^{-2(j-1)}) = q^{-k(k-1)/2}\,[k]_q!$. The last statement is item 2 of the [proposition on the antisymmetriser](#prop:two-eigenvalue-strand).
>
> *Item 4.* Compute $S g_i e$ in two ways. It is $-q^{-1} S e$ by item 3, and $q\,S e$ by assumption. So $(q + q^{-1})\,S e = 0$, and $[2]_q$ is a unit. $\square$

> **In words.** Adding up all ways to join the strands, each with its weight, is, up to a number, the projection on the part in which every crossing is the number $-q^{-1}$. For a strand of degree $k$ with trivial determinant this part is a copy of the empty strand, and then it no longer matters whether it passes over or under.
>
> The sum in item 3 is the quantum antisymmetriser of Jimbo \cite{jimbo1986} and Woronowicz \cite{woronowicz1989}.

**Conditions to keep in view.** Item 4 is for $k \ge 2$, where $[2]_q$ is among the units. With weights $q^{\ell(w)}$ in item 3 one gets the symmetric part, with $q^{-1}$ in place of $q$ (Lean: `Letters.swap`).

**Lean.** Item 1: `inner_value_is_trace`. Item 2: `volume_compress`, `neutral_projection_over_eq_under`. Item 3: `joinings_strand`, `joinings_volume`. Item 4: `joinings_mul_other`. The Lean form of items 3 and 4 uses the two eigenvalues $a = rq$ and $-b = -rq^{-1}$ and the parameter $b a^{-1} = q^{-2}$; it also covers parameters that are not of the form $q^{-2}$. The factor is written there as the product above. All over a commutative ring, without `sorry`.

## Text 2. A remark in the Standard Model volume

**Place:** chapter "Knots, particles and confinement", after the remark that the colour factor does not see the nucleon (`colour-factor-nucleon-blind-remark`).
**Before:** nothing. **After:**

> **Remark (Which averages are automatic for a nucleon).** Assume that colour and flavour label are separate strands, and that the flavour strand $F$ is a [Hecke strand](#def:hecke-strand) of degree two with trivial determinant, with braiding $\beta = r\,g$ and parameter $q$. Spin, place and charge are left out. Then item 2 of the [proposition on averages inside a body](#prop:averages-inside-a-body) applies to the colour of a nucleon and not to its flavour label.
>
> *Colour.* Colour is a strand of degree three with trivial determinant, and the three quarks are in its antisymmetric part. That part is a copy of the empty strand. So for colour the nucleon passes over and under everything alike. If the endomorphisms of the empty strand are numbers, every process inside the nucleon is a number for colour.
>
> *Flavour label.* The label of a nucleon is a copy of $F$, with the two states proton and neutron. It is not a copy of the empty strand. Two such labels pass over each other by $r\,g$ and under each other by $r^{-1} g^{-1}$. These agree only if $r^2 g^2 = 1$. Since $g$ takes both values $q$ and $-q^{-1}$ on two labels, this means $r^2 q^2 = r^2 q^{-2} = 1$, which is possible only if $q^4 = 1$. Otherwise the two differ, and their mean is neither of them. Three flavour strands also contain $F$ twice, so an average over the inside needs a choice between these two copies.
>
> *Larger nuclei.* The argument for colour applies again to a nucleus whose label is a copy of the empty strand. With spin left out the first example is a proton and a neutron in the antisymmetric state of the label. With spin kept the deuteron is not an example, because its spin is one. Two protons and two neutrons in the state of total isospin and spin zero are, with place left out.

**Where the assumptions come from.** The flavour strand is the one of the decision of 2027-01-01. The remark states no number and does not decide the letter between a proton and a neutron. It is an argument from the proposition and is not itself in Lean.

## For the owner

Nothing here depends on the answer to the proton-neutron question. The first text is general; the second says only where the first applies.
