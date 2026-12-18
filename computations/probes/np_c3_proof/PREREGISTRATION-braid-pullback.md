# Preregistration: pull premise N back to the braid (2026-12-14)

Owner 19:34Z, *"pull back to braid?"*, after the tetrahedron Stokes test (`PREREGISTRATION-tetra-stokes.md`, negative)
moved N to "a nucleon's boundary label selects its weight sector". Here the label is pulled back to the nucleon's own
braid instead of a tetrahedron. Committed and pushed before any number. Nothing wired; no measured value enters.

## Literature and corpus first

* `β_Bor = V³ = (σ₀σ₁⁻¹)³`; its permutation is the identity, so its closure (the Borromean rings) has one component
  per strand. Braid index of the Borromean rings is 3 (Morton 1986; Franks–Williams 1987).
* Minimal 3-braid representatives: Birman–Menasco, *Studying links via closed braids III* (1993) classify closed
  3-braids up to conjugacy; the alternatives here are the flip `σ₀ ↔ σ₁` (conjugation by Δ), the reversed word, and
  the mirror `(σ₀⁻¹σ₁)³`.
* Corpus: `def:sector-labelled-mass` and its six-positions remark (`NucleonPositionSplit`: the position-resolved
  diagonal entries are not traces); K2 reads the electron's count on its minimal representative (braid index 2).

## Tests (fixed list) and predictions

Sector mass per state `𝔪̂_s(β) = Tr_s(K^{⊗3}β)/3`, `ε(β) = 𝔪̂_udd(β) − 𝔪̂_uud(β)`.

| id | test | prediction |
|---|---|---|
| B1 | **Per-component label** (one strand coloured `d` = which Borromean component is the odd quark): the position-resolved diagonal entries of `K^{⊗3}V³`, before and after conjugating `V³` by the pure braid `σ₀²` | they change: the R-matrix moves weight between strands, so a weight is not carried by a component; only the sector (total weight) is conserved. The per-component pull-back is not defined |
| B2 | **Sector label under conjugation in `B₃`**: `ε(gV³g⁻¹)` for `g ∈ {σ₀, σ₁, σ₀σ₁, Δ}` | equal to `ε(V³)` exactly (a trace on a `K`-invariant subspace) |
| B3 | **Markov stabilisation**: the 4-strand sector traces of `ι(V³)σ₂^{±1}`, `ι` adding a strand, against the 3-strand sector traces | each 4-strand sector trace mixes two 3-strand sectors (`k` and `k − 1` d-strands) because the new strand's weight is summed: the sector label is not a link (class) invariant; it lives on a strand count |
| B4 | **Minimal representatives**: `|ε|` on the flip `(σ₁σ₀⁻¹)³`, the reversed word `(σ₁⁻¹σ₀)³`, and the mirror `(σ₀⁻¹σ₁)³` | `|ε|` is the same on all four 3-braid representatives (up to sign), so the sector difference is well defined on minimal representatives |

## Expected outcome and what it would mean

Expected: B1 and B3 negative, B2 and B4 positive. Then N pulls back to the braid **exactly as E does**: not as a
link invariant, but as a quantity read on the minimal braid representative (braid index 3 for the nucleon, 2 for the
electron's Hopf link). C3 would then rest on one shared premise, "masses are read on minimal representatives", plus
the tower. That is a reading for the owner, not a proof. If B4 fails, the minimal-representative reading does not
fix the sector difference and N stays as stated.
