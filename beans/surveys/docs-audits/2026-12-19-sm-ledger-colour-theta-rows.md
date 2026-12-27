# SM-36 ledger: colour and theta rows (4, 11-13, and the θ̄ part of 36), 2026-12-19

Addendum to [`2026-12-19-sm-ledger-refresh.md`](2026-12-19-sm-ledger-refresh.md) (on PR 15714, not yet on main) and
[`2026-12-13-sm-term-ledger.md`](2026-12-13-sm-term-ledger.md) (issue #14066). This is an audit only. It reads `origin/main` at
`c8987eabc` and the open PRs named below, and it re-proves nothing. It is kept as a separate file so that PR 15714's
head does not move. Owner of these rows: the thread "Finish colour SU(3) and strong CP".

## Literature

No new claims. The strong-CP prior art (Nelson–Barr, Vafa–Witten, Ellis–Gaillard, spontaneous-CP and modular-flavour
papers) is ingested by PR 15458 (20 entries, light ingest). PR 15808 reads that literature as follows. When CP is a
symmetry of the geometry, CP violation is spontaneous and its sign is a choice of vacuum (Dine–Leigh–MacIntire 1992;
Choi–Kaplan–Nelson 1993; Novichkov–Penedo–Petcov–Titov 2019).

## Correction to the refresh, row 4

The refresh lists row 4 as "none merged". That is incomplete. Main already carries three theta-row Lean files:

| File (on main) | What it proves | Tier |
|---|---|---|
| `ThetaQcdFramingCp.lean` | A framing phase that is a pure phase and bar-symmetric is `±1`, so `θ ∈ {0, π}` | proved step; the bar-symmetry premise is a named direction |
| `StrongCPNearestNeighborSU3.lean` | With nearest-neighbour skew-Cayley mixing (`z₁₃ = 0`) and positive mass eigenvalues, `det(M_u M_d)` is real and positive (`θ̄_tree = 0`, `θ = π` excluded). On an integer witness this coexists with a nonzero Jarlskog plaquette | algebra proved; `StrongCPNearestNeighborSU3Class` is Conditional (no instance) |
| `Row36DichotomyThetaBarLoopAndN47Range.lean` | Hermitian trace vanishing up to degree 5 for the multi-loop `θ̄` shift; the degree-6 term factors through the Ellis–Gaillard–Jarlskog commutator cubic | proved over `[CommRing R]` |

## Per-row status

| Row | On main | Open PRs (not merged) | Still open |
|---|---|---|---|
| 4 (θ term) | the three files above | 14103: on the abelian lattice the Pontryagin density is the coboundary of the Chern–Simons cochain and is gauge invariant (`Sm36ThetaCup`). 15655: on the conjugate-sector reading of `def:sector-labelled-mass`, `S_w = q^{2w} S_{−w}` on every three-strand braid, so `det M_u · det M_d ≥ 0` (`arg det = 0`) with no line factor. On the single-strand weight-state reading the sign fails at `q = 2` (`strand_one_sign_flip`). 15458: literature | the non-abelian density (invariant form, non-abelian Bianchi); which mass reading `def:sector-labelled-mass` intends; `θ_YM = 0` itself. The every-strand-count version of 15655 is parked on branch `claude/conjugate-sector-alln-2026-12-19` (Field-based, 2 strangler crossings; owner card open) |
| 11-13 (colour current and vertex, α_s) | 14109, 15220 (vertex words); α_s Selected with two colour readings and cited inputs (15487, 15565) | 15670: Wilson-loop area law, gluon screening by triality, strong-coupling term | the SU(3) action on the colour fibre; the α_s value (Selected, not derived) |
| 36 (θ̄ loop part only) | loop trace vanishing to degree 5, as above | none | the degree-6 commutator-cubic term is not shown to vanish; it is proportional to `J` |

## Cross-check with the CKM result (PR 15808, open)

PR 15808 shows that the A₅ Clebsch `W → End W` is unique up to scale, so on Bring's own Clebsches the up and down
hops are proportional (`c^u = λ y^d`, `y₁₂ = y₂₃`). The Jarlskog plaquette carries the factor `y₁₂² − y₂₃²`, so
`J_CKM = 0` for every `r` and `φ` (`plaquette_zero_on_bring_clebsches`). For the rows above:

- **Row 36, θ̄ loop.** The only term not shown to vanish (degree 6) is proportional to `J`. On Bring's Clebsches
  `J = 0`, so on those Clebsches the multi-loop `θ̄` shift vanishes there.
  This is a consequence of `J = 0`, not a separate result.
- **Row 4, coexistence.** `StrongCPNearestNeighborSU3` shows `θ̄_tree = 0` together with `J ≠ 0` on an integer
  witness with generic hops. Bring's Clebsches are not generic: there `J = 0`, so the "θ̄ = 0 and CKM CP violation
  both hold" picture is **not realised on the corpus's own Clebsch data**. `θ̄_tree = 0` is
  unaffected (it needs only positive masses and nearest-neighbour mixing, or the conjugate-sector reading of 15655).
- **Where this bites.** A vanishing `J` is a problem for the CKM row (rows 24-27, comparison with the measured
  Jarlskog invariant), not for the θ rows. It is recorded here so that no θ-row text cites "θ̄ = 0 with `J ≠ 0`" as
  realised on Bring.
- **The vanishing is exact, and the two obvious escapes are closed** (CKM thread, answer on PR 15808).
  `plaquette_at_proportional_clebsches` is a polynomial identity, `J = −16 λ φ⁶ r y₁₂² y₂₃² (y₁₂² − y₂₃²)·D_d·D_u·F`,
  with no truncation, so higher order in `φ` does not restore `J`. The full `S₅` gives no coupling at all:
  `s5_W_not_in_W_tensor_W` shows `W = [2,1,1,1]` does not occur in `W ⊗ W`, so the cubic exists only sign-twisted
  (`A₅`-equivariant, odd under odd permutations). The one route still open is up and down spurions in different
  `A₅` representations (for example 4 and 5), which gives `J ≠ 0`; the CKM thread is testing it.

## Row 11-13, the α_s value

**It reproduces on current main, unchanged.** `computations/standard_model/strong_coupling_upward_rg_probe.py`,
re-run on main `c8987eabc` (7/7 assertions), rewrites its witness with no change to any number: the diff is only
`durationMs` and the environment block. So nothing merged since 2026-12-16 moves the row. PR 15714 touches only the
ledger, `QOU.lean` and `Sm36KronContacts.lean`, none of which the producer reads. The values stay
`Λ^(3) = (q₀²+2) m_p / [3]²_{q₀} = 327.342 MeV` (lattice `332 ± 17`, `−0.27σ`) and `α_s(M_Z(q₀)) = 0.11730` (two loops)
and `0.11859` (four loops).

**Status: Selected, and it should stay Selected.** The block
[`sm-params-strong-coupling`](../../folio/quantum-observable-universe/appendix-standard-model/sm-params-strong-coupling.md)
names four reasons, and each one is a real input, not wording:

1. The reading of `μ_cell = m_p / [3]_{q₀}`, and of the reflection factor `(1 − q₀⁻²)/[3]_{q₀}`, as the continuum
   three-flavour MS-bar scale. The `1/[3]_q` weight of the reflection factor is not derived anywhere in the corpus.
2. Of the two anchors, the dressed one is shown. They differ by 6.2 %, which the upward running shrinks to about
   1.3 % at `M_Z`.
3. The value shown is the midpoint of the two-loop and four-loop results.
4. Measured charm and bottom masses enter as thresholds (a `4×10⁻⁵` effect on `α_s(M_Z)`).

A scheme change moves `Λ` by a factor 1.5 to 2.2, much more than the 1.062 ratio between the anchors, so any claim
of the form `Λ / m_p ∈ ℚ(q₀)` has to name its scheme first. That is why reason 1 is the one that matters.

**What would move the row.** Only reason 1, by a derivation of the `1/[3]_q` weight together with a scheme in which
`μ_cell` is the scale. That needs the SU(3) action on the colour fibre (bean `qou-ni4b`), which is the same missing
piece as the colour-current row. The live tracker is bean `qou-fejz` (todo). Bean `qou-5iaz`, which carried the
"derive α_s like α_EM" goal, is marked completed (PR 15302) although the derivation is still open. It is flagged here
rather than reopened, because it was closed under an owner option.

## Not checked

The Lean of PRs 14103 and 15655 was checked by lean-direct (exit 0, standard axioms) in this thread. 15670 and 15808
were not re-proved here. The tier of each main file is read from its docstring.
