# Preregistration: two-row enumeration in `y_lambda_at` (2026-12-14)

Owner card tap (2026-12-14 17:13Z, thread "Derive the aether network and its shunt"), verbatim option: *"Two-row y_lambda_at"*. Follows #13242 (two-row trace kernels), after which `y_lambda_at` became the slowest step of `tr_m_atom_zn`: 6.5 s at n = 30 (¹⁰B), spent on 5604 partitions, of which 16 have a nonzero weight. Committed before any code change or run.

**Claim.** At convention D (N = 2), `y_lambda_su_n` computes s_λ(1, q) by hook-content. For a shape with ≥ 3 rows the cell (3, 1) has content −2, so the numerator carries [N + c]_q = [0]_q = 0 and s_λ is exactly 0. These shapes add nothing to the normalisation Z = Σ s_λ f^λ, and their weight is exactly 0. Enumerating only the shapes (n − k, k), 0 ≤ k ≤ ⌊n/2⌋, therefore gives the same y_λ on every ≤ 2-row shape and the same Z.

**Change.** An opt-in `max_rows: int | None = None` on `y_lambda_su_n.y_lambda_su_n`, `y_lambda_su_n_symbolic` and `wedderburn_jones_markov.y_lambda_at`. The default is unchanged, and the returned dict keeps all partitions. With `max_rows = r` only shapes with ≤ r rows are returned. The call raises unless N is an integer and r ≥ N, the only case where the dropped weights are exactly 0. `tr_m_atom_via_transfer.tr_m_atom_zn(max_rows=2)` passes it through. The default path of every other consumer is untouched.

**Test** (`equivalence.py`, at the production q₀ and at 50 digits):
- for n = 2…30, compare y_λ with and without the cap on every ≤ 2-row shape, and check that every dropped shape had y_λ = 0 exactly;
- the exact path (`exact=True`, q = 6/5) for n = 2…14;
- tr_M for ²H … ¹⁰B through `tr_m_atom_zn` with and without `max_rows=2`.

**Pass:** every difference is exactly 0, both numerically and in the exact path. **Fail:** any nonzero difference. Then the change is abandoned.

**Speed.** Record wall time before and after. No ACCURACY.md row may change. If any reported number moves, stop and report.
