# mass-theory authorNotes retired 2026-12-07 (construction history)

Removed from block authorNotes under the owner ruling of 2026-12-07 15:40Z
(no construction history in the paper). Kept here because the text holds
mathematical or formalisation content.

## prf:frobenius-codim-universal (frobenius-codim-universal-proof.ts)

Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): `conj:six-term-mass-formula-complete`

## Explicit Lean closures by partition count $n$

admits an explicit closed form via $\mathrm{Fin}\,p(n)$ enumeration
once a Lean definition of $\dim_q(\lambda)$ for each partition is
available.

| $n$ | $p(n)$ | conj. pairs | self-conj. | Lean theorem | nucleus covered |
|----:|-------:|------------:|-----------:|-------------|-------------------|
| $3$ | $3$ | $1$ | $1$ ((2,1)) | inline at $\sigma_w$-trace | $\mathfrak{p}, \mathfrak{n}$ (single-vortex) |
| $6$ | $11$ | $5$ | $1$ ((3,2,1)) | `hecke_n6_frobenius_codim` | ${}^{4}$He (H_{12} block; ) |
| $7$ | $15$ | $7$ | $1$ ((4,2,1)) | `hecke_n7_frobenius_codim` | A $\ge$ 5 nuclei |
| $8$ | $22$ | $10$ | $2$ ((4,2,1,1), (3,3,2)) | `hecke_n8_frobenius_codim` | ${}^4$He / ${}^{16}$O / ${}^{20}$Ne |

Each closure follows the same proof scheme: (i) a `Fin.sum_univ_*`
decomposition lemma extending Mathlib's `Fin.sum_univ_eight` to
$p(n)$ summands via a sequence of `Fin.sum_univ_castSucc` peels;
(ii) per-partition `@[simp]` lemmas unfolding $\dim_q(\lambda)$ to
its product-of-$q$-integers form; (iii) the trace identity itself,
discharged by `simp + ring` after the conjugate-pair grouping.

These are
encoded as $(q + q^{-1})^{-1}$ in the explicit `dim_q` expressions;
the `ring` discharge handles them via real-arithmetic field
identities.


The complete index map and the conjugate-symmetric `Fin 22`
ordering are documented in
[`frobenius-codim-universal.lean`](frobenius-codim-universal.lean).

The generator that produces the per-partition $\dim_q$ table and
the Lean source is
the canonical formalism;
the JSON output and per-partition factor signatures are committed
under `phase5-n8-dim-q-table.json`.

## rem:zeta8-level2-verlinde-reading (zeta8-level2-verlinde-reading.ts)

Text moved from the statement block's former closing section: an earlier reading ruled the level-2 SU(2) hypothesis (a) out as FALSE in naive form; the hypothesis holds provided the framing is the Wenzl annihilator forcing Delta a_m interference rather than level-2 truncation acting directly on (D - n), which is not how the truncation interacts with Habiro elements.
