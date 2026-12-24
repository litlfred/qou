# qou-tower

Normal forms of long words in the q-tower algebras, computed as sparse
matrix–vector steps. Part of the compute libraries for the GPU engine (issue
#11112; design note §10.5–10.6 in PR #11101). Bean: `qou-9c5t`, epic `qou-2swo`.

For a **known** finite Gröbner–Shirshov basis (Hecke, Temperley–Lieb, the
coloured tower) the normal form of `v · g` is linear in `v`: a fixed sparse
matrix `M_g` with a few nonzeros per column. A word's normal form is
`M_{g_k} ⋯ M_{g_1} v`. That is exactly the shape a GPU wants, done modulo
31-bit primes and lifted with `qou-modular`.

| Item | Holds | State |
|---|---|---|
| `SparseVec<R>` | coefficient vector over basis indices, `R: gs_basis::RingScalar` | working |
| `GeneratorAction<R>` | `column(g, j)`: image of basis element `j` under generator `g` | trait |
| `apply`, `sweep` | one step, a whole word | working |
| `sweep_mod_p` | the same over `Z/p` from rational coefficients, dense `u32` output (the GPU buffer layout) | working |
| `HeckeRank2` | `H_2(q)` with basis `{1, σ}` and `σ² = hσ + 1`; the worked example | working |
| `CatalanRank` | rank and unrank of the TL_n diagrams, Catalan many | working |
| `TemperleyLiebAction<R>` | `TL_n` acting on its diagram basis, over any `RingScalar`; `loop_closure_trace` | working |

Later (bean `qou-9c5t`): the Bratteli path basis of the
coloured tower with the Kauffman–Lins rational gauge in `s = q^{1/4}` so all
entries are in `Z[s, s^{-1}]`; the first experiment of design note §10.5
(mod-p sweep vs the exact `fmpq` gate at `q = 3/2` on PR #10969 witness rows),
pre-registered before it runs. F4 / Macaulay matrices only for quotients whose
basis is not known.
