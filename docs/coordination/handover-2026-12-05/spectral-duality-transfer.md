---
thread: Transfer spectral relations across duality
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM6bJqsNKozncQg745q4rqs4
state: working
updated: 2026-12-05T09:10Z
---
# Transfer spectral relations across duality

## Goal and state
This thread answers Carl's question: can a spectral relation on the Hecke side be moved to the dual U_q(sl₂) side, and can that close gaps? PR #11693 is merged. It proved JM power sums = Chebyshev C_k of the Casimir, Jimbo instances for n = 2 and n = 3, and Markov-compatible weights = c·[m+1]. Gap verdicts are in docs/audits/2026-12-05-spectral-relations-across-duality.md: Q_β, M1 and Δm are not closed, because these relations are spin-blind and p/n-blind. After Carl said "Go", PR #11729 proves the JM/Casimir relation (q²−1)J + 1 + q⁻² = q^{n−1}C on V^{⊗n} for every n, unconditionally. It also builds `TwoRowJimboData` on V^{⊗n} from the Casimir spectrum. Both are over a commutative ring, with no sorry. The one remaining input is `hnod`, the Casimir minimal polynomial on V^{⊗n}.

## Open PRs and branches
- qou#11729 Jimbo duality for every n — handed to the merge thread; ratchets clean
  reset; cd ~/space_cats/qou && git fetch && git switch claude/jimbo-every-n-2026-12-05 && git pull

## Next derivation step
Prove `hnod` in a follow-up PR stacked on #11729, in a new file `QOU/Nuclear/JimboEveryNMinPoly.lean`:
1. Add the relation (q−q⁻¹)(EF − FE) = K − K⁻¹ to `UqRep`, and prove that `tensorV` and `trivialRep` preserve it. Then prove that C commutes with E, F and K.
2. Prove the universal identity Q(C′, C⊗1) = 0 on M⊗V, where Q(Y, c) = Y² − [2]cY + c² + h².
3. Prove the weight lemma. On the component where C = cas(m), with m ≥ −1, every K-weight j satisfies |j| ≤ m. Descend from the top weight using h²FE = cas(m) − q^{j+1} − q^{−j−1}, and ascend from the bottom using EF. For m = −1 (cas = 2) this means the component is zero; this is what kills the spurious root.
4. Induct: K satisfies ∏_j (K − q^j) = 0 on V^{⊗n} (easy). The squarefree product over S_n ∪ {−1} kills C′, and the −1 component vanishes.

## Waiting on Carl (cards and taps)
- None open in this thread. Earlier picks were applied by the coordinator's standing rule, not by Carl's taps.

## Beans
- qou-brng (bean named in the file header) — related, still open

## Notes for the next session
- Memory note: spectral-duality-transfer.md. Lean environment: `source /tmp/leanenv.sh` (PATH = lean 4.24.0 toolchain; LEAN_PATH = lean/.lake/build/lib/lean plus packages). Compile with `lean QOU/Nuclear/JimboEveryN.lean`, about 25 s.
- Tower levels are nested `Matrix (Fin 2) (Fin 2)`. Mixed-type `show` fails instance search. Use helper defs on `Level` (stepL, addJ) and `exact e.trans (by …)`.
- Do not use `[Field _]`: the base-ring ratchet blocks it. The Lagrange basis is hand-built over CommRing (`eq_zero_of_eval_nodes`, `lagBasis`).
- No measured values in any proof, and nothing wired into production.
