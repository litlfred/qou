# Schur–Weyl duality as one general statement: proposal (2027-01-01)

Bean `qou-ptel`. **Proposal only: no page, label or Lean file is changed.** Every text below needs the
owner's card before it is applied.

**Question.** The owner asked whether Schur–Weyl duality, pulled back to the quantum observable universe,
can simplify exposition and proofs, and then asked for the pullback to a commutative ring or to the
vacuum ring.

**Answer.** Yes, and no new page is needed. `prop:quantum-schur-weyl-duality` is already the general
statement, but it is written for $\mathbb{C}$ only, without the trace. Its Lean is already more general
than its text. Two findings matter most:

- The weights of the Markov trace on the blocks are proved or re-derived on six pages.
  `thm:jones-markov-trace` has the weakest hypotheses of the six, so the other five can cite it.
  This needs nothing new, and no page loses generality.
- One short clause is missing, the trace of a diagonal operator on a channel. It follows at once
  from step 7 of the proof of `prop:weyl-module-dimension`, and it also shortens the Jones–Markov proof.

Word counts are `wc -w` at `12e700358ac`. A count marked "about" is an estimate, because that
replacement text is not written yet.

## 1. The general statement

### 1.1 What to put in `prop:quantum-schur-weyl-duality`

Title: *Schur–Weyl for a fundamental strand of degree $k$*. Before: 107 words, over $\mathbb{C}$, $q$ not a
root of unity, the decomposition and the two commutants only. After:

> *Let $R$ be a commutative ring, $q \in R$ a unit, $k \geq 1$, and let $Y = R^k$ be the fundamental strand of degree $k$. The Hecke algebra $H_n(R, q)$ acts on $Y^{\otimes n}$, $\sigma_i$ acting by Jimbo's $\check R$ on the strands $i$ and $i+1$. For a partition $\mu \vdash n$ let $S_\mu$ be the free $R$-module on the standard tableaux of shape $\mu$, and $\chi_\mu$ its character. Write $s_j = 1 + q^2 + \cdots + q^{2(j-1)}$.*
>
> 1. ***Every ring.*** *Every map $Y^{\otimes n} \to Y^{\otimes n}$ that commutes with the coaction of $\mathcal{O}_q(\mathrm{SL}_k)$ is a linear combination of products of crossings, and every such combination commutes with it. No $q$-integer has to be invertible.*
> 2. ***Channels.*** *Let $s_2, \dots, s_n$ be units. Then*
> $$
>   Y^{\otimes n} \cong \bigoplus_{\mu \vdash n,\ \ell(\mu) \leq k} M_\mu \otimes S_\mu ,
> $$
> *where the crossings act on $S_\mu$ and every operator that commutes with them acts on the channels $M_\mu$. The module $M_\mu$ is free, and its rank is the number of semistandard tableaux of shape $\mu$ with letters $1, \dots, k$.*
> 3. ***The trace.*** *Under the hypothesis of item 2, for every diagonal $t = \mathrm{diag}(t_1, \dots, t_k)$ over $R$ and every $x \in H_n(R, q)$,*
> $$
>   \mathrm{Tr}\bigl(t^{\otimes n} x\bigr) = \sum_{\mu} s_\mu(t_1, \dots, t_k)\, \chi_\mu(x) .
> $$
> *For $K = \mathrm{diag}(q^{k-1}, q^{k-3}, \dots, q^{1-k})$ the coefficients are the quantum dimensions of the channels,*
> $$
>   \mathrm{Tr}\bigl(K^{\otimes n} x\bigr) = \sum_\mu D_\mu\, \chi_\mu(x), \qquad
>   D_\mu = s_\mu(q^{k-1}, \dots, q^{1-k}) = \prod_{\square \in \mu} \frac{[k + c(\square)]_q}{[h(\square)]_q} .
> $$
> 4. ***The quantum group.*** *If every $1 - q^m$, $m \neq 0$, is a unit, the images of $\mathcal{U}_q(\mathfrak{gl}_k)$ and of $H_n(R, q)$ in $\mathrm{End}(Y^{\otimes n})$ are each other's commutants.*
> 5. ***Full columns.*** *Let $R$ be a field and $q$ not a root of unity. Then the $M_\mu$ are simple and pairwise non-isomorphic over $\mathcal{U}_q(\mathfrak{gl}_k)$, and $M_{\mu + (1^k)} \cong M_\mu \otimes \Lambda^k Y$. Over $\mathcal{O}_q(\mathrm{SL}_k)$ the line $\Lambda^k Y$ is the vacuum, so a full column can be removed, $M_{\mu + (1^k)} \cong M_\mu$. Moving one strand past $\Lambda^k Y$ multiplies by $q$; for the crossings $r \sigma_i$ with $r^k q = 1$ the vacuum passes freely.*

**How it is pulled back.** Items 2 and 3 use only the Hecke relation of the crossing. The projections
onto the channels are polynomials in the crossings, so they exist on $X^{\otimes n}$ for any strand $X$ of a
universe over $R$ whose crossing satisfies that relation, as soon as idempotents split. The bound
"at most $k$ rows" is then the statement $\Lambda^{k+1} X = 0$.

### 1.2 The layers, and what is proved

| Layer | Hypothesis | Statement | Status |
|---|---|---|---|
| 1 | every commutative ring, $q$ a unit | maps of $Y^{\otimes n}$ = combinations of crossings (item 1) | **Lean for every $k$ and $n$, in draft pull request #22562, not merged:** `OqMat.isHom_iff_mem_crossings`. On main: $k = 2$ and every $n$, `prop:temperley-lieb-comodule-maps`. **Not proved:** that the combinations of crossings form a free module compatible with a change of ring, and that the kernel of the Hecke algebra is the ideal of the antisymmetriser on $k+1$ strands. |
| 2 | $s_2, \dots, s_n$ units | channels, at most $k$ rows, free of known rank (item 2) | **Lean:** `SchurWeylSeparatedRing` (`block_eq_range`, `block_eq_bot`), `WeylModuleSeparatedRing.weyl_module_free`, `finrank_weyl_module` |
| 2 | the same | trace formula for every diagonal operator (item 3) | **Lean for $k = 2$ and $K$, if $[2]_q$ is a unit too:** `MarkovBlockWeights.markov_trace_blocks`. Over a field with $q$ not a root of unity, for $K$: in `quantum_schur_weyl_duality`. **General case: follows easily** (section 1.3), not in Lean. |
| 2 | every $1 - q^m$ a unit | the two images are each other's commutants (item 4) | **Lean:** `DualityRing.uImage_eq_centralizer`, `range_eq_centralizer` |
| 2 | field, $q$ not a root of unity | simple, pairwise non-isomorphic channels | **Lean:** `quantum_schur_weyl_duality` |
| 2 | the same | removing full columns (item 5) | **Follows easily** (section 1.4); I found no Lean for it. |
| 3 | the loop value $\delta$ only, no $q$ | degree two: maps are planar diagrams; the crossing follows from $\delta$ | **Lean:** `thm:maps-between-strands-basis`, `thm:crossing-from-loop-value`, with their conditions on $\delta$. **Not proved for degree 3 and up.** |

Item 1 can go on the page for $k \geq 3$ only after #22562 is merged. I read its Lean statement at `ee5cbf9283` but did
not compile it. Without invertible $q$-integers nothing is claimed about a direct sum over channels.

### 1.3 The trace clause, as text for `prop:weyl-module-dimension`

New item (iii) of the statement:

> *(iii) Under the hypotheses of (ii), let $t = \mathrm{diag}(t_1, \dots, t_N)$ with $t_i \in R$. Then $t^{\otimes n}$ maps $E^\lambda_{bb} V^{\otimes n}$ to itself, and its trace there is the Schur polynomial $s_\lambda(t_1, \dots, t_N)$. So $\mathrm{Tr}(t^{\otimes n} x) = \sum_{\lambda} s_\lambda(t_1, \dots, t_N)\, \chi_\lambda(x)$ for every $x \in H_n(q)$, with $\chi_\lambda$ the character of $S^\lambda$.*

New last step of the proof (the $\square$ of step 7 moves here):

> *Step 8: the trace of a diagonal operator.* The operator $t^{\otimes n}$ multiplies the value of a tensor at the word $w$ by $t_{w_1} \cdots t_{w_n}$. The crossings only exchange letters, so $t^{\otimes n}$ commutes with $H_n(q)$, maps $M_\lambda$ to itself, and satisfies $(t^{\otimes n} x)_T = t^{\otimes n} x_T$. In the coordinates $x_T(w)$ of step 7 it is therefore diagonal, with entry $t_{w_1} \cdots t_{w_n}$ at the pair $(w, T)$. The pairs are the fillings of step 3, so the trace is $s_\lambda(t_1, \dots, t_N)$ as defined in step 4. An element $x$ of $H_n(q)$ acts on $V^{\otimes n} \cong \bigoplus_\lambda M_\lambda \otimes S^\lambda$ through the second factors, which gives the formula for $\mathrm{Tr}(t^{\otimes n} x)$. $\square$

I checked the formula exactly over $\mathbb{Q}$ at $q = 3/2$, for $(n, k) = (3,2), (3,3), (4,2), (4,3)$, one
choice of distinct $t_i$, and five braid words for $n = 3$ and eight for $n = 4$. That is a check, not a proof.

**Normalisation.** $s_\mu(1, q^2, \dots, q^{2(k-1)}) = q^{(k-1)|\mu|} D_\mu$. The Lean of the duality uses the
left side; the pages mostly use $D_\mu$. $D_\mu$ is not divided by $[k]_q^n$. The normalised Markov trace
is $\sum_\mu D_\mu \chi_\mu(x) / [k]_q^n$.

**The central average** (asked for by the binding-cost session). Let $f^\mu$, the rank of $S_\mu$, be a unit
of $R$ for every $\mu$ that occurs. The central element of $H_n(R, q)$ that acts on $S_\mu$ as $\chi_\mu(x)/f^\mu$
has the same trace as $x$ against every $t^{\otimes n}$, by item 3.

### 1.4 Why a full column can be removed

Let $R$ be a field and $q$ not a root of unity. $\Lambda^k Y$ is a line on which $E_i$ and $F_i$ act as zero.
So $M_\mu \otimes \Lambda^k Y$ is simple. It is a summand of $Y^{\otimes (n+k)}$, hence some $M_\nu$. Its
character is $s_\mu \cdot x_1 \cdots x_k = s_{\mu + (1^k)}$, and different $\nu$ have different characters, so
$\nu = \mu + (1^k)$. Over $\mathcal{O}_q(\mathrm{SL}_k)$ the quantum determinant is $1$, so the line is the
vacuum. Passing one strand over the line multiplies by $q$; I computed this exactly for $k = 2, 3, 4$ at
$q = 3/2$.

## 2. Pages that become corollaries or get shorter

"S" is the statement, "P" the proof.

| Page | What it proves now | Hypotheses, compared with the source | Replaced by | Words before → after | What must stay |
|---|---|---|---|---|---|
| `two-row-schur-weyl-markov-decomposition` | block weights and their hook form | narrower (every $1 - q^m$ a unit) | `thm:jones-markov-trace`, blocks | P 1405 → 405 | statement; hook form; $A=1$ check; Lean name |
| `descartes-knot-eigenbasis` | the real case of the next page | narrower ($q > 0$ real, $q \neq 1$) | the next page | S 245, P 1215 → P about 150 | statement; transition maps |
| `jones-markov-trace` | trace, radical, Jones polynomial | this is the source | clause (iii) for the weights paragraph | that paragraph 753 → 203 (P 2590 → about 2040) | everything else |
| `wenzl-level-two-markov-weight-formula` | the same weights in $Q = q^2$ | narrower | `two-row…` for steps 3 and 4 | P 760 → about 350 | recipe; worked example; level $r=2$ |
| `descartes-knot-eigenbasis-general-q` | decomposition and trace, $k=2$ | needs $q^{2k}-1$ up to $n+1$; the same after | duality items 2 and 3, Jones–Markov | P 743 → about 350 | item 2 (equal images), item 4 (detection) |
| `three-fold-quantum-schur-weyl-channels` | $n = 3$ for every $N$ | the same | duality and dimension formula | S 490 → 324, P 371 → 188 | table; $N=2$ row cap; pinning of $N=3$; scope |
| `knot-eigenbasis-spanning` | blocks span the limit | the same | `knot-eigenbasis-complete` for "at most two parts" | P 552 → about 250 | item 1; span argument |
| `he4-two-row-dominance` | seven of 77 blocks survive | the same | Jones–Markov, blocks, $n=12$ | P 365 → about 90 | table of values; $^4$He text |
| `knot-eigenbasis-complete` | the $k=2$ duality with a basis $F^k v$ | the same | dimension formula (ii); item 5; `temperley-lieb-comodule-maps` | P 1469 → 1269 | spaces $V_\lambda$; basis; all endomorphisms |
| `categorical-mass-markov` | radical, and no counit | the same or narrower | Jones–Markov, radical | P 763 → about 500 | pairing and counit arguments |
| `feynman-eigenbasis-decomposition` | action on the tower, three parts | part 2 the same | `knot-eigenbasis-complete` items 3–5 | P 908 → about 740 | parts 1 and 3 |

The five written replacements save 2,099 words. The other seven are estimated at about 2,900 words more.
Strengthening the two source pages adds about 420 words.

**Stay as they are.**

- `three-strand-vertex-character-markov` item 2 has no condition on $q$, so the general clause would lose
  generality.
- `sm-colour-schur-weyl-commutant` holds over rings where $q$-integers are not units (layer 1). Its
  operators commute with the action of $\mathcal{U}_q(\mathfrak{sl}_3)$, while item 1 is about the coaction
  of $\mathcal{O}_q(\mathrm{SL}_3)$. It becomes a corollary only after #22562 is merged and the two conditions are
  compared over a ring, which is not done. Open pull request #22323 edits it and `sm-colour-homfly-level-three`.
- `temperley-lieb-comodule-maps` and `strand-pair-submodules` need weaker hypotheses than the channels.
- `meson-octet-decomposition` treats $V \otimes V^*$, where the two strands are not equal.
- `hecke-radical-is-tl-kernel`, `convention-d-kills-antisymmetriser`, `wenzl-bridge-jimbo-model`,
  `markov-trace-ring-level`, `full-twist-two-row-isospin`, `uqsu4-casimir-from-full-twist`,
  `cauchy-decomposition`, `content-scaling-correspondence`, `baryon-octet-decomposition`,
  `knot-eigenbasis-detection` and `chiral-qou-temperley-lieb-fullness`: little or nothing to gain.

## 3. Order of work

1. **Cite Jones–Markov for the weights**: `two-row…`, `he4-two-row-dominance`, `wenzl-level-two…`,
   `categorical-mass-markov`. About 1,900 words. Needs no change to a source page and no Lean.
2. **The source pages**: clause (iii) in `weyl-module-dimension`, with Lean, and the strengthened duality.
   Items 3 (general $k$) and 5 need Lean first, or a narrower statement until they have it.
3. **Uses of step 2**: the Jones–Markov weights paragraph, `descartes-knot-eigenbasis-general-q`, then
   `descartes-knot-eigenbasis`. About 2,000 words.
4. **Degree two and three strands**: `knot-eigenbasis-complete`, `knot-eigenbasis-spanning`,
   `feynman-eigenbasis-decomposition`, `three-fold…`. About 1,000 words. Needs no change to a source page.
5. **Layer 1 for $k \geq 3$**: item 1 of the duality page, after #22562 is merged.

**No circle.** Duality → dimension formula → Jones–Markov → the rest. Neither source page cites the
Jones–Markov theorem. Every new link points to an earlier volume or the same one. That is why the
two-row page below cites the construction of the trace in `thm:jones-markov-trace`, and not
`prop:wenzl-bridge-jimbo-model`, which is in a later volume.

**Labels.** All labels and Lean names stay. Replaced text goes to the Recycle Bin.

## 4. Where the general statement gives a better reason

1. **At most $k$ rows.** Two pages check by tableaux, or by a factor $[0]_q$, that three rows vanish. The
   reason is $\Lambda^{k+1} Y = 0$: there are not enough letters for a longer column.
2. **Why Schur polynomials.** A weight of the Markov trace is the quantum dimension of a channel. So the
   radical of the trace consists of the channels that are absent from $Y^{\otimes n}$. This holds for every
   $k$, wherever the $D_\mu$ of the other channels are units.
3. **The real case needs no positivity.** `descartes-knot-eigenbasis` uses a real $q > 0$. Only
   invertible $q$-integers matter.
4. **The eight-dimensional channel is the adjoint.** For $k = 3$, $\Lambda^2 Y$ is the dual strand $Y^*$,
   because $Y \otimes \Lambda^2 Y \to \Lambda^3 Y$ ends in the vacuum. And
   $Y \otimes \Lambda^2 Y = M_{(2,1)} \oplus M_{(1^3)}$, so $M_{(2,1)}$ is the non-trivial part of $Y \otimes Y^*$.
5. **The exclusion channel is the vacuum.** For $k = 3$, $M_{(1^3)} = \Lambda^3 Y$ is a full column.
   Its dimension is $1$ because it is the vacuum, and it is absent for $k = 2$ because $\Lambda^3 Y = 0$.

Items 4 and 5 rest on section 1.4 and hold over a field with $q$ not a root of unity.

## 5. Literature

- The duality: Jimbo \cite{jimbo1986}. Weights of the trace: Wenzl \cite{wenzl1988}, Orellana
  \cite{orellana1998}, Ram \cite{ram1991}.
- Layer 1: Du, Parshall and Scott \cite{du-parshall-scott1998}. Search results say that their Theorem
  6.2 gives surjectivity of $H_n(R, q) \to \mathrm{End}$ over any commutative ring with $q$ a unit, as
  cited in arXiv:2210.09344. arXiv:0810.1227 treats mixed tensor space over a ring. **I read only the search
  summaries, not the papers**, so this needs a check of the source before a page cites it.

## 6. Three sample rewrites

### 6.1 `two-row-schur-weyl-markov-decomposition` (was `schur-weyl-mass-decomposition`)

The statement does not change. The proof goes from 1405 to 405 words. Steps 1 to 4 repeat the
proof of `thm:jones-markov-trace`; the second derivation repeats its existence part.

**Before (proof).**

> The proof writes down a weighted sum of characters and checks that it is the Markov trace. The last part explains the weights by a normalised quantum trace on $V^{\otimes n}$, with $V$ two-dimensional, which quantum Schur–Weyl duality splits into pieces $V(\lambda) \otimes S^\lambda$.
>
> The Markov trace is determined by its defining properties, so it is enough to write down one weighted sum of characters that has them. The weights $s_\lambda(q, q^{-1})/[2]_q^n$ work because each of the two properties to check, stability under adding a strand and the Markov property, turns into an identity between consecutive $q$-integers. Throughout, $z = q^3/(q^2+1) = q^2/[2]_q$, and $\chi^\lambda$ is computed in [Hoefsmit's seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), whose basis is the set of standard tableaux of shape $\lambda$.
>
> **Step 1: the Schur polynomials.** A semistandard tableau with letters $1, 2$ has strictly increasing columns, so it has at most two rows; hence $s_\lambda(x, y) = 0$ when $\lambda$ has three or more. If $\lambda = (a, b)$, the first $b$ columns are forced and contribute $(xy)^b$, and the remaining $a - b$ cells of the first row hold a weakly increasing word in two letters. So
>
> $$
> s_{(a,b)}(x, y) = (xy)^b \sum_{i=0}^{a-b} x^{a-b-i} y^i,
> \qquad
> s_{(a,b)}(q, q^{-1}) = [a - b + 1]_q .
> $$
>
> Put $w_\lambda = s_\lambda(q, q^{-1})/[2]_q^n$ for $\lambda \vdash n$, and $\tau_n(x) = \sum_{\lambda \vdash n} w_\lambda\, \chi^\lambda(x)$ for $x \in H_n(q)$. Each $\tau_n$ is a trace function, because characters are.
>
> **Step 2: adding a strand.** Restricted to $H_n(q)$, the representation of shape $\lambda \vdash n+1$ is the direct sum of the representations of the shapes obtained by removing one cell. So $\tau_{n+1}(x) = \tau_n(x)$ for $x \in H_n(q)$ follows once $\sum_{\lambda} w_\lambda = w_\nu$, where $\lambda$ runs over the shapes obtained from $\nu \vdash n$ by adding one cell. A shape $\nu$ with three or more rows gives $0 = 0$. For $\nu = (a, b)$ put $d = a - b$. Adding a cell to row 1 or to row 2 changes $d$ to $d+1$ or $d-1$, a cell in row 3 gives weight $0$, and
>
> $$
> [d+2]_q + [d]_q = [2]_q\,[d+1]_q
> $$
>
> is the claim. When $d = 0$ no cell can be added to row 2, and the corresponding term is $[0]_q = 0$. Since $\tau_1(1) = w_{(1)} = 1$, also $\tau_n(1) = 1$ for every $n$.
>
> **Step 3: the Markov property.** Let $x \in H_n(q)$ and let $\sigma_n$ be the last generator of $H_{n+1}(q)$. In the seminormal basis, $x$ does not move the cell containing $n+1$, while the off-diagonal entries of $\sigma_n$ exchange $n$ and $n+1$ and do move it. So only the diagonal entries of $\sigma_n$ enter the trace of $x\sigma_n$. The entry at a tableau is
>
> $$
> a(\delta) = \frac{q - q^{-1}}{1 - q^{-2\delta}} = \frac{q^{\delta}}{[\delta]_q},
> $$
>
> where $\delta$ is the content of the cell of $n+1$ minus the content of the cell of $n$. Collect the terms according to the shape $\nu \vdash n$ occupied by $1, \dots, n$ and the corner $t$ of $\nu$ holding $n$. Then $\tau_{n+1}(x\sigma_n) = z\,\tau_n(x)$ follows from the identity
>
> $$
> \sum_{s} w_{\nu \cup s}\; a\bigl(c(s) - c(t)\bigr) = z\, w_\nu
> \qquad \text{for each corner } t \text{ of } \nu,
> $$
>
> with $s$ running over the cells that can be added to $\nu$. Again only $\nu = (a, b)$ matters. The cells that can be added have contents $a$ and $b - 1$. After multiplication by $[2]_q^{n+1}$, the right side is $q^2[d+1]_q$ in both cases.
>
> - *Corner at the end of row 1* (content $a - 1$, so $d \geq 1$). The distances are $1$ and $-d$, with $a(1) = q$ and $a(-d) = -q^{-d}/[d]_q$. The left side is $q[d+2]_q - q^{-d}$, which equals $q^2[d+1]_q$ because $[d+2]_q = q[d+1]_q + q^{-(d+1)}$.
> - *Corner at the end of row 2* (content $b - 2$). The distances are $d + 2$ and $1$. The left side is $q^{d+2} + q[d]_q$, which equals $q^2[d+1]_q$ because $[d+1]_q = q^{d} + q^{-1}[d]_q$. When $d = 0$ the second term is absent, and it is also $0$.
>
> **Step 4: uniqueness.** By Steps 2 and 3 the family $\tau_n$ is a normalised trace, compatible with the inclusions, with Markov parameter $z$. By the uniqueness part of [the Jones–Markov trace theorem](#meqou-foundations:thm:jones-markov-trace), $\tau_n = \mathrm{tr}_M$, that is, for every $x \in H_n(q)$,
>
> $$
> \mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x).
> $$
>
> This establishes the character decomposition for every $n \ge 1$ and every $x \in H_n(R, q)$.
>
> **Step 5: the hook form.** For $\lambda = (a, b)$ the contents are $0, \dots, a-1$ in row 1 and $-1, \dots, b-2$ in row 2, so $\prod_{x \in \lambda} [2 + c(x)]_q = [a+1]_q!\,[b]_q!$. The hook lengths in row 2 are $b, \dots, 1$. In row 1 they are $a+1, \dots, a-b+2$ over the first $b$ columns, then $a-b, \dots, 1$: every number from $1$ to $a+1$ except $a - b + 1$. So $H_q(\lambda) = [a+1]_q!\,[b]_q!/[a-b+1]_q$, and the quotient is $[a-b+1]_q = s_\lambda(q, q^{-1})$. If $\lambda$ has a third row, its first cell has content $-2$, the factor $[0]_q$ appears, and both sides are $0$. This is the case of two variables of the hook-content formula \cite{macdonald1995}.
>
> **Check at $A = 1$.** The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$. From $[2]_q^3 = [4]_q + 2[2]_q$ it follows that $\mathrm{tr}_M(1) = ([4]_q + 2[2]_q)/[2]_q^3 = 1$. Also $\mathrm{tr}_M(\sigma_1) = (q[4]_q + [2]_q(q - q^{-1}))/[2]_q^3 = (q^2+1)^2/[2]_q^3 = z$. So all three Wedderburn blocks of $H_3(q)$ are present, but the alternating block $(1,1,1)$ carries zero weight in $\mathrm{tr}_M$. ∎
>
> **A second derivation, by quantum Schur–Weyl duality.** The weights also have a conceptual source, which explains why a Schur polynomial in the two variables $q, q^{-1}$ appears. This derivation relies on [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), Jimbo's theorem \cite{jimbo1986}.
>
> Let $V = K e_1 \oplus K e_2$ with $K = \mathbb{Q}(q)$, and let $\check R$ act on $V \otimes V$ by
>
> $$
> \check R(e_a \otimes e_a) = q\, e_a \otimes e_a,\qquad
> \check R(e_1 \otimes e_2) = e_2 \otimes e_1,\qquad
> \check R(e_2 \otimes e_1) = e_1 \otimes e_2 + h\, e_2 \otimes e_1,
> $$
>
> with $h = q - q^{-1}$. On the block spanned by $e_1 \otimes e_2$ and $e_2 \otimes e_1$, $\check R$ has trace $h$ and determinant $-1$. So $\check R$ has eigenvalue $q$ on a three-dimensional space and $-q^{-1}$ on a line, and it satisfies $\check R^2 = h\check R + 1$. It also satisfies the braid relation ([the action on the tensor tower](#meqou-foundations:lem:feynman-eigenbasis-decomposition), item 1). Letting $\sigma_i$ act as $\check R$ on factors $i, i+1$ therefore gives a representation $\rho_n$ of $H_n(q)$ on $V^{\otimes n}$. Put $D = \mathrm{diag}(q, q^{-1})$, so that $\mathrm{Tr}\,D = [2]_q$, and define
>
> $$
> \theta_n(x) = [2]_q^{-n}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\bigr).
> $$
>
> This functional has the three properties that define the [Jones–Markov trace](#meqou-foundations:thm:jones-markov-trace):
>
> - *Normalisation.* $\theta_n(1) = (\mathrm{Tr}\,D)^n/[2]_q^n = 1$. Also $\theta_{n+1}(x) = \theta_n(x)$ for $x \in H_n$, because the last factor contributes $\mathrm{Tr}\,D/[2]_q = 1$.
> - *Trace property.* $\check R$ preserves the weight spaces $K e_1\otimes e_1$, $K e_2 \otimes e_2$ and $\mathrm{span}\{e_1\otimes e_2, e_2\otimes e_1\}$, and $D \otimes D$ is scalar on each of them. So $D^{\otimes n}$ commutes with $\rho_n(H_n)$, and cyclicity of $\mathrm{Tr}$ gives $\theta_n(xy) = \theta_n(yx)$.
> - *Markov property.* The partial trace $P = (\mathrm{id} \otimes \mathrm{Tr}\,D\,\cdot)(\check R)$ is computed directly from the formulas above: $P e_1 = q \cdot q\, e_1$ and $P e_2 = (q h + q^{-1} q)\, e_2 = q^2 e_2$. So $P = q^2\,\mathrm{id}$, and
>
> $$
> \theta_{n+1}(x\sigma_n) = [2]_q^{-(n+1)}\,\mathrm{Tr}\bigl(D^{\otimes n}\rho_n(x)\, q^2\bigr) = \frac{q^2}{[2]_q}\,\theta_n(x) = \frac{q^3}{q^2+1}\,\theta_n(x) = z\,\theta_n(x).
> $$
>
> By the uniqueness part of that theorem, $\theta_n = \mathrm{tr}_M$. As a check, the model reproduces $\mathrm{tr}_M(\sigma_i\sigma_j) = z^2$.
>
> By [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality), as a $U_q(\mathfrak{gl}_2) \otimes H_n(q)$-module,
>
> $$
> V^{\otimes n} \;\cong\; \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le 2} V(\lambda) \otimes S^\lambda .
> $$
>
> Here $D^{\otimes n}$ is the action of a group-like element of $U_q(\mathfrak{gl}_2)$, which acts on a vector of weight $(a, b)$ by $q^{a-b}$. Taking the trace of $D^{\otimes n}\rho_n(x)$ summand by summand gives $\mathrm{Tr}_{V(\lambda)}(D)\cdot\chi^\lambda(x)$, and $\mathrm{Tr}_{V(\lambda)}(D)$ is the character of $V(\lambda)$ at $\mathrm{diag}(q, q^{-1})$, which is $s_\lambda(q, q^{-1})$. The labels match the chapter: $\sigma_i$ acts by $q$ on $V(2) = \mathrm{Sym}^2_q V$, so $S^{(n)}$ is the symmetric block on which $\sigma_i \mapsto q$. Hence, for every $x \in H_n(q)$,
>
> $$
> \mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x),
> $$
>
> where partitions with three or more rows contribute nothing, because a Schur polynomial in two variables vanishes on them.

**After (proof).**

> The weights of the Markov trace on the blocks of $H_n(R, q)$ are known, so what remains is to write the Schur polynomial as a product over contents and hooks.
>
> **The decomposition.** Since every $1 - q^m$ with $m \neq 0$ is a unit, so are $[2]_q$ and the sums $1 + q^2 + \cdots + q^{2(k-1)}$ for $k \geq 2$. By [the Jones–Markov trace theorem](#meqou-foundations:thm:jones-markov-trace), on its blocks, for every $n$ and every $x \in H_n(R, q)$,
>
> $$
> \mathrm{tr}_M(x) = \sum_{\lambda \vdash n} \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}\,\chi^\lambda(x),
> $$
>
> where $s_\lambda(q, q^{-1}) = [a - b + 1]_q$ for $\lambda = (a, b)$ and $s_\lambda(q, q^{-1}) = 0$ when $\lambda$ has three or more rows.
>
> **Why a Schur polynomial in two variables.** Let $R$ be a field and $V$ two-dimensional. The same theorem builds $\mathrm{tr}_M(x)$ as the trace of $D^{\otimes n} x$ on $V^{\otimes n}$ divided by $[2]_q^{\,n}$, with $D = \mathrm{diag}(q, q^{-1})$. By [quantum Schur–Weyl duality](#meqou-foundations:prop:quantum-schur-weyl-duality) \cite{jimbo1986}, $V^{\otimes n} \cong \bigoplus_\lambda V(\lambda) \otimes S^\lambda$ over the partitions with at most two rows; $D^{\otimes n}$ acts on $V(\lambda)$ and $x$ on $S^\lambda$. So the weight of $\lambda$ is the trace of $D^{\otimes n}$ on $V(\lambda)$, the quantum dimension of that summand, which is the character $s_\lambda(q, q^{-1})$. A partition with three rows has weight zero because its module does not occur in $V^{\otimes n}$.
>
> **The hook form.** For $\lambda = (a, b)$ the contents are $0, \dots, a-1$ in row 1 and $-1, \dots, b-2$ in row 2, so $\prod_{x \in \lambda} [2 + c(x)]_q = [a+1]_q!\,[b]_q!$. The hook lengths in row 2 are $b, \dots, 1$. In row 1 they are $a+1, \dots, a-b+2$ over the first $b$ columns, then $a-b, \dots, 1$: every number from $1$ to $a+1$ except $a - b + 1$. So $H_q(\lambda) = [a+1]_q!\,[b]_q!/[a-b+1]_q$, and the quotient is $[a-b+1]_q = s_\lambda(q, q^{-1})$. If $\lambda$ has a third row, its first cell has content $-2$, the factor $[0]_q$ appears, and both sides are $0$. This is the case of two variables of the hook-content formula \cite{macdonald1995}.
>
> **Check at $A = 1$.** The weights are $w_{(3)} = [4]_q/[2]_q^3$, $w_{(2,1)} = [2]_q/[2]_q^3$ and $w_{(1,1,1)} = 0$. From $[2]_q^3 = [4]_q + 2[2]_q$ it follows that $\mathrm{tr}_M(1) = ([4]_q + 2[2]_q)/[2]_q^3 = 1$. Also $\mathrm{tr}_M(\sigma_1) = (q[4]_q + [2]_q(q - q^{-1}))/[2]_q^3 = (q^2+1)^2/[2]_q^3 = q^3/(q^2+1)$. So all three Wedderburn blocks of $H_3(q)$ are present, but the alternating block $(1,1,1)$ carries zero weight in $\mathrm{tr}_M$. ∎

### 6.2 `three-fold-quantum-schur-weyl-channels` (was `schur-weyl-eightfold`)

The italic statement does not change; the text after it is shortened, and the table gains the general
formula and the case $N = 2$. Statement page 490 → 324 words, proof 371 → 188 words.

**Before (statement page).**

> *Let $V$ be the $N$-dimensional vector representation of $\mathcal{U}_q(\mathfrak{gl}_N)$, with $q \in \mathbb{C}^{\times}$ not a root of unity. In the decomposition of $V^{\otimes 3}$ by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality) with $H_3(q)$, the modules labelled by $(3)$, $(2,1)$, and $(1^3)$ (the symmetric channel, mixed channel, and exclusion channel) have dimensions $\binom{N+2}{3}$, $2\binom{N+1}{3}$, and $\binom{N}{3}$ and occur with multiplicities $1$, $2$, and $1$, so that*
>
> $$
>   N^3 \;=\; \binom{N+2}{3} + 2 \cdot 2\binom{N+1}{3} + \binom{N}{3}.
> $$
>
> *The exclusion-channel module $V_{(1^3)}$ is zero if and only if $N < 3$. For $N = 3$ the three modules have dimensions $10$, $8$, and $1$, with $10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$; moreover $N = 3$ is the unique $N$ for which $\dim V_{(3)} = 10$, and the unique $N$ for which $\dim V_{(1^3)} = 1$.*
>
> By [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality), $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_n(q)$ are mutual centralisers on $V^{\otimes n}$, which splits over the partitions of $n$ with at most $N$ rows. At $n = 3$ and $N = 3$:
>
> | $\lambda \vdash 3$ | $\dim V_\lambda^{\mathfrak{gl}_3}$ | $\dim S^\lambda_{H_3}$ | Channel |
> |---|---|---|---|
> | $(3)$ | $10$ | $1$ | symmetric channel |
> | $(2,1)$ | $8$ | $2$ | mixed channel |
> | $(1^3)$ | $1$ | $1$ | exclusion channel |
>
> The dimensions $(1, 2, 1)$ of the irreducible $H_3(q)$-modules $S^\lambda$ are the *multiplicities* of the $\mathcal{U}_q(\mathfrak{gl}_N)$ irreps, not the dimensions of those irreps.
>
> **The $N = 2$ row-cap obstruction.** When $\dim V = 2$, the decomposition is $V^{\otimes 3} \cong V_{(3)} \otimes S^{(3)} \oplus V_{(2,1)} \otimes S^{(2,1)}$ with $4 \cdot 1 + 2 \cdot 2 = 8 = 2^3$, and the exclusion channel $(1^3)$ is absent because three rows exceed $N = 2$. No $q$ that is not a root of unity restores it: the row cap is $\ell(\lambda) \le \dim V$, and the dimensions do not depend on $q$. For $\dim V = 2$ and the same $q$, the quantum trace of the action divided by $[2]_q^{\,n}$ is the Markov trace with $z = q^3/(q^2 + 1)$, the kernel of the action is exactly the trace radical (the blocks with three or more rows), and the image has dimension the Catalan number ([Jones--Markov trace](#thm:jones-markov-trace)).
>
> **Scope.** The channel arithmetic closes for every $N$ via Worpitzky's identity $N^3 = \binom{N+2}{3} + 4\binom{N+1}{3} + \binom{N}{3}$, with $8 = 4 + 4 + 0$ at $N = 2$ and $27 = 10 + 16 + 1$ at $N = 3$, so the $N = 2$ deficit sits precisely in the vanishing exclusion channel. The two pinning implications ($\dim V_{(3)} = 10 \Rightarrow N = 3$ and $\dim V_{(1^3)} = 1 \Rightarrow N = 3$) run from a given channel dimension to $N = 3$; supplying a construction whose fundamental fibre space has $N = 3$ (for example via a multi-fibre groupoid or an octonionic $G_2$-stabiliser complex triple \cite{gunaydin-gursey1973}) is an external input, not proved by this proposition.

**After (statement page).**

> *Let $V$ be the $N$-dimensional vector representation of $\mathcal{U}_q(\mathfrak{gl}_N)$, with $q \in \mathbb{C}^{\times}$ not a root of unity. In the decomposition of $V^{\otimes 3}$ by [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality) with $H_3(q)$, the modules labelled by $(3)$, $(2,1)$, and $(1^3)$ (the symmetric channel, mixed channel, and exclusion channel) have dimensions $\binom{N+2}{3}$, $2\binom{N+1}{3}$, and $\binom{N}{3}$ and occur with multiplicities $1$, $2$, and $1$, so that*
>
> $$
>   N^3 \;=\; \binom{N+2}{3} + 2 \cdot 2\binom{N+1}{3} + \binom{N}{3}.
> $$
>
> *The exclusion-channel module $V_{(1^3)}$ is zero if and only if $N < 3$. For $N = 3$ the three modules have dimensions $10$, $8$, and $1$, with $10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$; moreover $N = 3$ is the unique $N$ for which $\dim V_{(3)} = 10$, and the unique $N$ for which $\dim V_{(1^3)} = 1$.*
>
> | $\lambda \vdash 3$ | Channel | $\dim V_\lambda$ | $\dim V_\lambda$ at $N = 3$ | at $N = 2$ | multiplicity $\dim S^\lambda$ |
> |---|---|---|---|---|---|
> | $(3)$ | symmetric | $\binom{N+2}{3}$ | $10$ | $4$ | $1$ |
> | $(2,1)$ | mixed | $2\binom{N+1}{3}$ | $8$ | $2$ | $2$ |
> | $(1^3)$ | exclusion | $\binom{N}{3}$ | $1$ | $0$ | $1$ |
>
> **At $N = 2$ the exclusion channel is missing.** It is the third exterior power of $V$, which is zero when $V$ has two letters. No $q$ that is not a root of unity restores it, since the dimensions do not depend on $q$. The count still closes: $4 \cdot 1 + 2 \cdot 2 = 8 = 2^3$. It is also the block that [the Jones--Markov trace](#thm:jones-markov-trace) does not see.
>
> **Scope.** The last two implications run from a given channel dimension to $N = 3$. Supplying a construction whose fundamental fibre space has $N = 3$ (for example via a multi-fibre groupoid or an octonionic $G_2$-stabiliser complex triple \cite{gunaydin-gursey1973}) is an external input, not proved by this proposition.

**Before (proof).**

> The mechanism is a dictionary between two algebras acting on the same space. Schur--Weyl duality says that $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_3(q)$ cut $V^{\otimes 3}$ into the same blocks, one for each partition of $3$ with at most $N$ rows; in each block $\mathcal{U}_q(\mathfrak{gl}_N)$ sees an irreducible $V_\lambda$ and the braid algebra sees an irreducible $S^\lambda$. Their sizes are determined by $N$ alone, and the row cap $\ell(\lambda) \le N$ is what removes the exclusion channel when $N = 2$. Nothing in the proof supplies the value $N = 3$.
>
> By [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality), for $q$ not a root of unity the actions of $\mathcal{U}_q(\mathfrak{gl}_N)$ and $H_n(q)$ on $V^{\otimes n}$ are mutual centralisers, and
> $$
>   V^{\otimes n} \cong \bigoplus_{\lambda \vdash n,\ \ell(\lambda) \le N}
>   V_\lambda \otimes S^\lambda .
> $$
> For $n = 3$ the partitions are $(3)$, $(2,1)$, $(1^3)$, and $\dim S^\lambda$ is the number of standard Young tableaux of shape $\lambda$: $1, 2, 1$.
>
> By the [dimension formula](#prop:weyl-module-dimension), $\dim V_\lambda = \prod_{\square \in \lambda} (N + c(\square))/h(\square)$, where $c$ is the content and $h$ the hook length. The shape $(3)$ has contents $0, 1, 2$ and hook lengths $3, 2, 1$; the shape $(2,1)$ has contents $0, 1, -1$ and hook lengths $3, 1, 1$; the shape $(1^3)$ has contents $0, -1, -2$ and hook lengths $3, 2, 1$. So
> $$
>   \dim V_{(3)} = \binom{N+2}{3}, \qquad
>   \dim V_{(2,1)} = \frac{(N-1)N(N+1)}{3} = 2\binom{N+1}{3}, \qquad
>   \dim V_{(1^3)} = \binom{N}{3}.
> $$
> At $N = 3$ these are $10, 8, 1$, and $10 \cdot 1 + 8 \cdot 2 + 1 \cdot 1 = 27 = 3^3$, as required. The same count closes for every $N$: this is Worpitzky's identity $N^3 = \binom{N+2}{3} + 4\binom{N+1}{3} + \binom{N}{3}$, which also follows by induction on $N$ from Pascal's rule, using $N^2 = \binom{N+1}{2} + \binom{N}{2}$. At $N = 2$ they are $4, 2, 0$, and $4 \cdot 1 + 2 \cdot 2 + 0 = 8 = 2^3$: the exclusion channel is the one that vanishes, since $\binom{N}{3} = 0$ exactly when $N < 3$. Conversely $\binom{N+2}{3} = 10$ has the unique positive solution $N = 3$, and so does $\binom{N}{3} = 1$. Both hold because $\binom{N+2}{3}$ and $\binom{N}{3}$ increase strictly with $N$ once they are positive. $\square$

**After (proof).**

> This is the case $n = 3$ of [quantum Schur--Weyl duality](#prop:quantum-schur-weyl-duality), with the dimensions read off [the dimension formula](#prop:weyl-module-dimension). Nothing in the proof supplies the value $N = 3$.
>
> The multiplicity of $V_\lambda$ is $\dim S^\lambda$, the number of standard Young tableaux of shape $\lambda$: $1, 2, 1$ for $(3)$, $(2,1)$, $(1^3)$. The dimension is $\dim V_\lambda = \prod_{\square \in \lambda} (N + c(\square))/h(\square)$, where $c$ is the content and $h$ the hook length. The contents are $0, 1, 2$; $0, 1, -1$; $0, -1, -2$. The hook lengths are $3, 2, 1$; $3, 1, 1$; $3, 2, 1$. So
> $$
>   \dim V_{(3)} = \binom{N+2}{3}, \qquad
>   \dim V_{(2,1)} = \frac{(N-1)N(N+1)}{3} = 2\binom{N+1}{3}, \qquad
>   \dim V_{(1^3)} = \binom{N}{3}.
> $$
> Counting dimensions in the decomposition gives the displayed identity for $N^3$, which is Worpitzky's identity. Since $\binom{N}{3} = 0$ exactly when $N < 3$, the exclusion channel vanishes exactly then. At $N = 3$ the dimensions are $10, 8, 1$. Conversely $\binom{N+2}{3} = 10$ has the unique positive solution $N = 3$, and so does $\binom{N}{3} = 1$, because both binomials increase strictly with $N$ once they are positive. $\square$

### 6.3 `knot-eigenbasis-complete`

The statement does not change. Three paragraphs of the proof change; the others stay word for word.
The proof goes from 1469 to 1269 words. The gain is small, because this page proves more than the
duality: an explicit basis over a ring.

**Before (three paragraphs of the proof).**

> *Which $\lambda$ occur.* Let $\lambda$ have more than two rows. For a tableau $s$ of shape $\lambda$ let $x_s = E_{s t_\lambda} x$; the claim is $x_s = 0$. The $\sigma_i$ permute the letters of a word up to a multiple of the word itself, so it is enough that the coefficients of all $x_s$ vanish at the words $w = + \cdots + - \cdots -$. If, within each of the two runs of equal letters, every number stood in a later column of $s$ than the number before it, then no column would contain two numbers of one run, and $s$ would have at most two rows. So there is an $i$ with $w_i = w_{i+1}$ such that $i + 1$ is not in a later column of $s$ than $i$. At $w$ the generator $\sigma_i$ multiplies the coefficient by $q$. In the seminormal form it takes $x_s$ to $a_\rho x_s$ plus a multiple of $x_{s'}$, where $\rho \neq 0, 1$ is the axial distance and $s'$ is $s$ with $i$ and $i+1$ exchanged. In $s'$ the larger number has moved to a later column, so by induction $x_{s'}$ already vanishes at $w$. Since $q - a_\rho = q\,(q^{2(\rho - 1)} - 1)/(q^{2\rho} - 1)$ is a unit, $x_s$ vanishes at $w$ too.
>
> *The commutant.* Let $Y$ commute with $U$, and let $v$ be the vector above for $\lambda$. Since $p_\lambda$ commutes with $Y$ and with the $E_{st}$, the vector $Y E_{s t_\lambda} v = p_\lambda Y E_{s t_\lambda} v$ is a combination $\sum_t c_{ts} E_{t t_\lambda} v$: applying $p_\lambda$ to $\sum_{\mu, t} E_{t t_\mu} E_{t_\mu t} z$ leaves only multiples of the $E_{t t_\lambda} v$. The element $h = \sum c_{ts} E_{ts}$ of $H_n(R, q)$, summed over all $\lambda$, agrees with $Y$ on the vectors $E_{s t_\lambda} v$. Both commute with $F$, so they agree on the vectors $E_{s t_\lambda} F^k v$, and these span $V^{\otimes n}$. So the image of $H_n(R, q)$ is all of $\mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$.
>
> *The Temperley–Lieb quotient.* The operators $q - \sigma_i$ satisfy $e_i^2 = (q + q^{-1}) e_i$, $e_i e_{i \pm 1} e_i = e_i$ and $e_i e_j = e_j e_i$ for $|i - j| \geq 2$. So $\mathrm{TL}_n(q)$ acts on $V^{\otimes n}$, with the same image as $H_n(R, q)$. The action is faithful for every unit $q$ of every commutative ring. Indeed $\mathrm{TL}_n(q)$ has a basis of planar diagrams, $e_i$ acts as minus the operator of the $i$-th cup–cap diagram at the parameter $q^{-1}$, and the operators of different diagrams are linearly independent: to each diagram belongs a pair of words, and the coefficients of the diagram operators at these pairs form a triangular array with units on the diagonal. Hence $\mathrm{TL}_n(q) \cong \mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$, and the inverse of this isomorphism turns the action of $H_n(R, q)$ into the quotient map $\sigma_i \mapsto q - e_i$.

**After.**

> *Which $\lambda$ occur.* By [the dimension formula](#prop:weyl-module-dimension) (ii) with two letters, $E_{t_\lambda t_\lambda} V^{\otimes n}$ is free, and its rank is the number of semistandard tableaux of shape $\lambda$ with entries in $\{1, 2\}$. A column of such a tableau has at most two boxes. So the module is zero when $\lambda$ has more than two rows.
>
> *The commutant.* Let $Y$ commute with $U$. By item 5, $U$ contains for each $\lambda$ and each endomorphism $f$ of $V_\lambda$ the operator that is $f \otimes 1$ on $V_\lambda \otimes S_\lambda$ and zero on the other summands. Taking $f = 1$ shows that $Y$ preserves each summand. On $V_\lambda \otimes S_\lambda$ it commutes with all $f \otimes 1$, and $V_\lambda$ is free of positive rank, so $Y = 1 \otimes g_\lambda$ with $g_\lambda \in \mathrm{End}_R(S_\lambda)$. By the splitting some element of $H_n(R, q)$ acts as $g_\lambda$ on every $S_\lambda$. So the image of $H_n(R, q)$ is all of $\mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$.
>
> *The Temperley–Lieb quotient.* The operators $q - \sigma_i$ satisfy $e_i^2 = (q + q^{-1}) e_i$, $e_i e_{i \pm 1} e_i = e_i$ and $e_i e_j = e_j e_i$ for $|i - j| \geq 2$. So $\mathrm{TL}_n(q)$ acts on $V^{\otimes n}$, with the same image as $H_n(R, q)$. It has a basis of planar diagrams, and $e_i$ acts as minus the operator of the $i$-th cup–cap diagram at the parameter $q^{-1}$. The operators of different diagrams are [linearly independent over every commutative ring](#prop:temperley-lieb-comodule-maps), for every unit $q$, so the action is faithful. Hence $\mathrm{TL}_n(q) \cong \mathrm{End}_{\mathrm{SU}_q(2)}(V^{\otimes n})$, and the inverse of this isomorphism turns the action of $H_n(R, q)$ into the quotient map $\sigma_i \mapsto q - e_i$.

### 6.4 The weights paragraph of `jones-markov-trace` (needs clause (iii))

**Before (753 words).**

> *The weights.* First let $R$ be a field and $q$ not a root of unity. Then $H_n(R, q) \cong \prod_{\lambda \vdash n} \mathrm{End}(S_\lambda)$, and $S_\lambda$ has the [seminormal basis](#prop:hoefsmit-seminormal-form) of standard tableaux of shape $\lambda$. Let $\chi_\lambda$ be its character, and put
>
> $$
> y_\lambda = \frac{s_\lambda(q, q^{-1})}{[2]_q^{\,n}}, \qquad \tau'_n(x) = \sum_{\lambda \vdash n} y_\lambda\, \chi_\lambda(x),
> $$
>
> where $s_\lambda(q, q^{-1})$ sums the products of the letters over the semistandard fillings of $\lambda$ with the two letters $q, q^{-1}$. A column of length three has no strictly increasing filling with two letters, so $y_\lambda = 0$ when $\ell(\lambda) \ge 3$. When $\ell(\lambda) \le 2$ the columns of length two are forced, each contributing $q \cdot q^{-1} = 1$, and the free part of the first row gives
>
> $$
> y_\lambda = \frac{[\lambda_1 - \lambda_2 + 1]_q}{[2]_q^{\,n}} .
> $$
>
> The $\tau'_n$ have the three properties. They are traces because characters are. For the other two, restrict from $H_{n+1}$ to $H_n$: a tableau with $n+1$ cells is a tableau with $n$ cells and one added cell. Compatibility with $H_n \subset H_{n+1}$, and with it the normalisation, says that the weights of the diagrams obtained from $\lambda$ by adding a cell sum to $y_\lambda$. With $d = \lambda_1 - \lambda_2$ this is $[d+2]_q + [d]_q = [2]_q [d+1]_q$, the third row contributing $0$. For the Markov property only the diagonal entries of $\sigma_n$ in the seminormal basis matter, because its other entries move the cell containing $n+1$ and the elements of $H_n$ do not. A diagonal entry is $q^{\delta}/[\delta]_q$, with $\delta$ the content of the cell of $n+1$ minus that of the cell of $n$. If $n$ sits at the end of row 1, then $d \ge 1$, and the cell of $n+1$ is at $\delta = 1$ in row 1 or at $\delta = -d$ in row 2. The entry is $q$ or $-q^{-d}/[d]_q$, and
>
> $$
> q\,[d+2]_q - \frac{q^{-d}}{[d]_q}\,[d]_q = q\,[d+2]_q - q^{-d} = q^2\, [d+1]_q ,
> $$
>
> which is $\tau'_{n+1}(x\sigma_n) = z\,\tau'_n(x)$ once divided by $[2]_q^{\,n+1}$. If $n$ sits at the end of row 2, the two values are $\delta = d + 2$ and $\delta = 1$, and the identity is
>
> $$
> \frac{q^{d+2}}{[d+2]_q}\,[d+2]_q + q\,[d]_q = q^{d+2} + q\,[d]_q = q^2\,[d+1]_q .
> $$
>
> If $\lambda$ has a third row, every weight involved is $0$. By uniqueness $\tau'_n = \mathrm{tr}_M$, so $\mathrm{tr}_M$ is $y_\lambda \chi_\lambda$ on the block of $S_\lambda$.
>
> Now let $R$ be any commutative ring in which $q$, $[2]_q$ and $s_2, \dots, s_n$ are units. The seminormal basis can be scaled so that the operators involve only divisions by $[\delta]_q$ with $1 \leq |\delta| \leq n - 1$, so that they are defined over $R$. Scaling does not change the characters: a trace function on the algebra is determined by its values on the projections to the basis vectors, and these are polynomials in the elements $\tilde L_1 = 0$, $\tilde L_{k+1} = \sigma_k + \sigma_k \tilde L_k \sigma_k$, which act by the same scalars in every scaling. The operators split $H_n(R, q)$, by [the splitting for invertible quantum integers](#prop:hecke-separable-quantum-integers), and they are compatible with ring maps. The formula to prove is
>
> $$
>   [2]_q^{\,n}\, \mathrm{tr}_M(x) \;=\; \sum_{\lambda \vdash n} s_\lambda(q, q^{-1})\, \chi_\lambda(x),
>   \qquad x \in H_n(R, q),
> $$
>
> and both sides are linear in $x$ and compatible with ring maps as well. Let $U$ be the ring $\mathbb{Z}[t, t^{-1}]$ with $[2]_t$ and the sums $1 + t^2 + \cdots + t^{2(k-1)}$, $2 \leq k \leq n$, inverted. Over the field of fractions of $U$ the formula has just been proved, so it holds over $U$. The map $t \mapsto q$ takes $U$ to $R$ and the standard basis of the Hecke algebra over $U$ to the standard basis over $R$. So the formula holds over $R$.
>
> The numerator $[\lambda_1 - \lambda_2 + 1]_q$ of a two-row weight is $s_k$ times a power of $q$, with $k = \lambda_1 - \lambda_2 + 1 \leq n + 1$, and $k = n + 1$ only for $\lambda = (n)$. So for $\lambda \neq (n)$ the weight is a unit, and for $\lambda = (n)$ it is a unit, or not a zero divisor, exactly when $s_{n+1}$ is.
>
> Over a field with $q$ not a root of unity, the two formulas for the trace are two sides of [quantum Schur–Weyl duality](#prop:quantum-schur-weyl-duality) \cite{jimbo1986}: $V^{\otimes n} \cong \bigoplus_{\ell(\lambda) \le 2} L_\lambda \otimes S_\lambda$, with $L_\lambda$ the simple $\mathcal{U}_q$-module of dimension $\lambda_1 - \lambda_2 + 1$, and $\mathrm{Tr}_{L_\lambda}(K) = [\lambda_1 - \lambda_2 + 1]_q$. The proof does not need the duality.

**After (203 words).**

> *The weights.* Let $s_2, \dots, s_n$ be units. Then $H_n(R, q)$ is the product of the blocks $\mathrm{End}_R(S_\lambda)$, by [the splitting for invertible quantum integers](#prop:hecke-separable-quantum-integers). By the existence part, $\mathrm{tr}_M(x)$ is the trace of $K^{\otimes n} x$ on $V^{\otimes n}$ divided by $[2]_q^{\,n}$, with $K = \mathrm{diag}(q, q^{-1})$. By [the character formula](#prop:weyl-module-dimension) (iii) for $N = 2$, that trace is $\sum_\lambda s_\lambda(q, q^{-1})\, \chi_\lambda(x)$. (The crossing there is this one with the two colours exchanged, and $s_\lambda$ is symmetric.) So the weight of $\lambda$ is $s_\lambda(q, q^{-1})/[2]_q^{\,n}$. A column of length three has no strictly increasing filling with two letters, so the weight is $0$ when $\ell(\lambda) \geq 3$. When $\ell(\lambda) \leq 2$ each column of length two contributes $q \cdot q^{-1} = 1$, and the free part of the first row gives $[\lambda_1 - \lambda_2 + 1]_q$.
>
> The numerator $[\lambda_1 - \lambda_2 + 1]_q$ is $s_k$ times a power of $q$, with $k = \lambda_1 - \lambda_2 + 1 \leq n + 1$, and $k = n + 1$ only for $\lambda = (n)$. So for $\lambda \neq (n)$ the weight is a unit, and for $\lambda = (n)$ it is a unit, or not a zero divisor, exactly when $s_{n+1}$ is.
