# Author notes retired from mass-theory blocks (narrative-proofs mt-b, pass 3)

Substantive text formerly held in `authorNotes`; removed from the blocks because the notes recorded how the paper was built. Kept here in case the mathematics is wanted again.

## prf:vhat-pair-commutation-trace: pentagon validity and operator lift (not part of the proof, not proved)

Source: `folio/quantum-observable-universe/mass-theory/vhat-pair-commutation-trace-proof.ts`, authorNotes[0].

Moved out of the proof (beyond the lemma, not proved): ## Validity of the pentagon ascension

The pentagon identity
$\Phi_q(v)\,\Phi_q(u) = \Phi_q(u)\,\Phi_q(uv)\,\Phi_q(v)$
holds for operators $u, v$ satisfying $uv = q\,vu$ — for instance
the canonical pair on the **quantum plane**
$\mathbb{C}\langle u, v \rangle/(uv - q vu)$. For commuting
scalars, the pentagon identity collapses to
$\Phi_q(uv) = 1$, which is non-trivial only at very specific
$uv$ values and **does not hold generically**. So the pentagon
identity does *not* apply to scalar $\hat V$'s.

Hence the pentagon ascension argument as stated in
[Jet-brane reformulation of the mass tower](#rem:mass-endomorphism-jet-tower)
**describes the correct structure** (singletons + pairs at level $n$,
defects of order $\geq 3$ ascending to level $n+1$) but is **not
derived from the operator pentagon**. The actual derivation goes
through
Markov-trace factorization
([Exact factorization of the nuclear Markov trace](#thm:markov-trace-factorization)):

1. The traced product $\mathrm{tr}_M(\prod_i \hat V_i)$ factors
   as a sum over subset structures on $\{i_1, \dots, i_n\}$, with
   subset weights determined by the Markov parameter $z$.
2. Singletons contribute $\sum_i \Phi_q(|\hat V_i|)$.
3. Pairs contribute $z^2 \sum_{i < j} \Phi_q(|\hat V_i \hat V_j|)$.
4. Order-$\geq 3$ subsets do **not** contribute as new level-$n$
   terms; instead, they reorganise into singleton/pair structures
   at jet level $n+1$ via the brane-tower :refterm[descent]{#descent} (which carries
   an explicit $q$-grading separating levels).

Step 4 is the categorical content of "ascension". The operator
pentagon is a heuristic; the rigorous version uses the
brane-tower's $q$-graded jet ascension, not a non-commutative
operator identity on $\hat V$'s.

## Operator lift (where pentagon would apply)

For completeness: the $q$-deformed brane tower
([the recursive brane tower](../lifting-and-descent/recursive-brane-tower.md))
admits a non-commutative quantization in which the level-shift
operator $\hat\tau_n$ supplies the canonical pair $u, v$
satisfying $uv = q\,vu$. Specifically, if $\widehat U_i$ and
$\widehat V_j$ denote level-shift conjugates of $\hat V_i$ and
$\hat V_j$ at adjacent jet levels $n$ and $n+1$, the :refterm[descent]{#descent}
involution induces

$$
  \widehat U_i \widehat V_j
  \;=\;
  q\, \widehat V_j \widehat U_i.
$$

In this **operator lift** the pentagon does apply, and gives the
ascension between adjacent jet levels.  The traced volumes
$\hat V_i$ are the **scalar projections** of $\widehat U_i$ and
$\widehat V_j$ onto a single level (level $n$, say); in this
projection the q-grading collapses, the operators become scalars,
and the pentagon collapses to a tautology.

The apparent tension is therefore resolved as follows: the pentagon
identity is a feature of the **operator lift** (between adjacent
jet levels), not of the scalar $\hat V_i$'s within a single jet
level. $\square$

## prf:figure-eight-branching-rule: partition features read as Bethe-Weizsaecker terms (not derived)

Source: `folio/quantum-observable-universe/mass-theory/figure-eight-branching-rule-proof.ts`, authorNotes[1].

Moved out of the proof (not part of the argument): a reading of partition features as Bethe–Weizsäcker terms. (1) Content sum $c(\lambda) = \sum (j-i)$: positive A-dominated (volume/surface), negative Z/N-dominated (Coulomb/exchange), zero isospin-sensitive (Wigner/hook). (2) Self-conjugate partitions contribute isospin Casimir terms ($T(T+1)/A$, $T(T+1)(T+2)/A^2$). (3) Conjugate pairs $\{\lambda, \lambda'\}$ give charge-symmetric corrections (form factor, pn correlation). (4) Hook partitions $[k-r, 1^r]$: the $H_3 \hookrightarrow H_k$ branching multiplicity determines shell effects via the magic numbers. None of this is derived.

## conj:e-hartree-categorical-derivation: shift-exponent form of 1/alpha_EM (prose fragment)

Source: `folio/quantum-observable-universe/predicted-spectra/e-hartree-categorical-derivation.ts`, authorNotes[7].

Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): It admits the equivalent shift-exponent form $1/\alpha_{EM} = q \cdot [\alpha_{\mathrm{shift}}(T_{2,9})]_q \cdot [\alpha_{\mathrm{shift}}(T_{3,5})]_q$ ([multiplicative-chain form](#prop:alpha-em-shift-multiplicative-chain)). This exposes the same combinatorial primitive that controls the atomic-shift framework. The primitive is the pole order at $q = 0$ of a seminormal Hecke trace.
