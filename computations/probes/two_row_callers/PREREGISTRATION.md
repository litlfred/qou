# Preregistration: trace-only callers of `tr_m_atom_zn` opt into `max_rows=2` (2026-12-14)

Owner, 2026-12-14 19:34Z, thread "Derive the aether network and its shunt", verbatim: *"merge and continuea"*. This is the follow-up named in that thread after #14319: switching the trace-only callers to the two-row cap. Committed before any code change or run.

**Claim.** `tr_m_atom_zn(Z, N, …, max_rows=2)` returns the same `tr_M(atom)` and `tr_M(free)` as the default, at every q. At N = 2 every shape with ≥ 3 rows has y_λ = 0 exactly, by hook-content, whatever q is (#13242, #14319). Only the third return value, `chi_atom`, changes: it loses its ≥ 3-row keys.

**Change.** Every caller that discards `chi_atom` gets `max_rows=2`. Such a caller unpacks it as `_` / `_chi` / `_c`, or takes `[0]`, `[1]` or `[:2]`. Callers that read `chi_atom` keep the default. No default changes.

**Test** (`equivalence.py`): `tr_m_atom_zn` with and without `max_rows=2` for ²H, ³H, ³He, ⁴He, p, n, ²He-like (2, 0), ⁶Li and ⁷Li, at q₀, at q₀⁻¹, at 8/7 and at exp(1/10). These are the q values the switched callers use, all at 50 digits.

**Pass:** every difference is exactly 0. **Fail:** any nonzero difference. Then no caller is switched.
