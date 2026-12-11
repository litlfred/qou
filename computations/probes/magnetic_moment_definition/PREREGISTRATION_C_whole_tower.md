# Pre-registration C: magnetic and axial operators on the whole tower (n = 3, 4, 5)

Written 2026-12-03 before `tower_moment_probe.py` was written or run. Requested after the
lepton charge-channel result (PR #10977): a one-level centre split of `H_n(q)` moved between
n = 3 and n = 4. The question is whether the rank-one magnetic and axial operators of
`PREREGISTRATION_A_rank_projection.md` also move when the nucleon's three strands sit inside
n strands, and whether that changes the μ_p/μ_n and g_A misses or the 5.2 % shared-G gap.

## Construction (fixed now)

- Same Hopf structure, proton state `p` and operators as probe A. The nucleon occupies
  strands 1–3 of `V^{⊗n}`; strands 4…n are spectators.
- The q-adjoint action on `End(V^{⊗n})` uses the n-fold coproduct. The operators are
  `Y ⊗ 1` with `Y` the three-strand spin and isospin operators. Their rank-one parts are
  taken under the n-strand adjoint action.
- Check, exactly (rational `q^{1/2} = 21/20`), for every `Y` in a basis of `End(V^{⊗3})` and
  for `x ∈ {E, F, K^{±1/2}}`: `ad^{(n)}_x(Y ⊗ 1) = ad^{(3)}_x(Y) ⊗ 1`, at n = 4 and 5.

## Predictions

1. The identity above holds exactly. Reason: `End(V ⊗ W) ≅ End V ⊗ End W` as modules for the
   left adjoint action, and `ad_x(1) = ε(x)·1`. So the span of `Y ⊗ 1` is a submodule
   isomorphic to `End(V^{⊗3})`, the Casimir acts the same way, and the rank-one projection
   commutes with adding spectators.
2. Therefore `S'`, `G'`, μ_p/μ_n and g_A are **identical** at n = 3, 4, 5, for any normalised
   spectator state. The misses of probe A do not move.
3. The 5.2 % shared-G gap cannot be resolved by this or any other change of operator: by
   `both_close_iff` (Lean, merged in #10951) it is a statement about the targets and the
   axial factor `d`, and `d = [3]_q/[2]_q²` does not depend on n.

So I expect a negative: the "one-level" worry raised in PR #10977 applies to the Hecke centre,
not to the `U_q(sl₂)` rank projection. If prediction 1 fails, the probe reports the n = 4, 5
values instead. No measured value enters a conclusion; no second construction is tried.
