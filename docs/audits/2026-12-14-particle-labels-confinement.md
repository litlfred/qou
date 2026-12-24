# Particle labels from confinement (2026-12-14)

Owner question (thread "Plan the paper's illustrations", 17:2xZ): *"Where do the labels come from?
We need a categorical basis for them. Is it the Q order at which they appear and it's the same braid
but it's entangled/ confined?"* Owner card tap 19:35:15Z: *"Confinement first"*, then (19:35:21Z)
*"then A and C as backip"* (A = strand colours plus a coloured-trace probe; C = the q-order route).

The question: the electron (under the 2026-12-13 N26 ruling, the class of `σ₀²` in `B₂`), the pion
`π⁺` and the kaon `K⁺` (both `σ₀²` in `B₂`, Lean `kaon_pion_same_word`) share one braid class. What
categorical datum tells them apart, so that the catalogue's `labels` field (lepton, meson,
strangeness, ...) is derived rather than asserted?

Everything below is exact algebra in `H_3(q)` and `H_2(q)`. No measured value enters.

## 1. Literature first

- **Finkelstein's `SL_q(2)` knot model** (`finkelstein2007`, `finkelstein2008` in `references.bib`):
  leptons and quarks are the same four trefoils; what tells them apart is the representation label
  `(j, m, m')` carried by the knot, not the knot. This is option A's shape: same class, extra
  label.
- **Bilson-Thompson's helon model** (`bilson-thompson2005`, `bilsonthompson2007`,
  `bilson-thompson-hackett-kauffman2009`): fermions are three-strand braids, and charges are
  twists on the strands; leptons and quarks differ by the twist pattern, a datum on strands. Again
  option A.
- In the Standard Model itself the lepton/meson split is colour: a lepton is a colour singlet with
  no constituents; a meson is a colour-singlet bound state of a coloured quark and antiquark. In
  categorical terms that is a statement about *which object the state is a subobject of*, not
  about the state's braid. This is the confinement reading.

Neither model above derives the label from the braid alone. That is consistent with what is
found below.

## 2. Corpus: what is already defined

- `def:confined-particle` (`knots-particles-confinement/confined-particle.md`) already makes a
  particle a tuple `(name, ℓ, [K]_M, n₀)`: confinement level `ℓ` (quark 0, nucleon 1, atom 2,
  ...), the Markov class, and the **coarse strand count `n₀`**. Its confinement predicate has a
  q-dependent layer: every active block character of `H_{n₀}(q)` is `≥ 0`.
- `def:confinement-level` (`confinement-level` defterm): the filtration of `H_n(q)` by Wedderburn
  blocks sorted by energy; `ℓ(K, q)` is the first level whose ideal contains `T_w`.
- `def:iterated-confinement-layer` and `confinement-tower-chamber-gs.md`: the five-layer tower
  `L₀ → … → L₄` by functorial column promotion. Hadrons are promoted at `L₀ → L₁`; the electron
  enters as a column (count `N_e`) at `L₃`.
- `lepton-ladder-confinement-chirality.md`: on the `(2,1)` block, `χ(σ₀σ₁σ₀) = 0`; the confinement
  condition keeps one chirality of each heavier lepton.

## 3. Finding 1: the confinement level of a word cannot separate one class

The central idempotents `e_λ` commute with every `T_g`, so `e_λ T_{gwg⁻¹} = T_g (e_λ T_w) T_g⁻¹`
(in the semisimple range). Block support, and so the confinement level `ℓ(K, q)` of
`def:confinement-level`, is a function of the conjugacy class in `B_n`. The electron `σ₀² ∈ B₂`
and the pion `σ₀² ∈ B₂` have the same `ℓ` at every `q`; so do the pion and the kaon. **The
confinement level of the word alone gives no label.** (Not new mathematics; recorded so that no one
tries this route again.)

## 4. Finding 2: the three ways `σ₀²` sits in `B₃` fall in three confinement regimes

Probe P0, an exploratory recomputation of block characters the corpus already defines, not preregistered (`computations/probes/particle_labels_confinement/h3_stabilisation_characters.py`,
output `.out.json` beside it; exact sympy), on the `(2,1)` block of `def:confined-particle`:

| Word in `B₃` | relation to `σ₀² ∈ B₂` | `χ_(3)` | `χ_(2,1)` | regime for `q > 1` |
|---|---|---|---|---|
| `σ₀²` (third strand free) | split: class plus a spectator strand | `q²` | `(q⁴+1)/q²` | strictly interior (confined) |
| `σ₀²σ₁` ~ `σ₀σ₁σ₀` | positive stabilisation | `q³` | `0` | on the zero-character boundary at every `q` |
| `σ₀²σ₁⁻¹` | negative stabilisation | `q` | `−(q²−1)(q⁴+1)/q³` | negative: not confined |

All three close to the same link (the Hopf link plus, for the split word, an unknot component), so
the Markov class does not see the difference; the block characters of `H₃(q)` do. The ruled
electron word `σ₀σ₁σ₀` is conjugate to the positive stabilisation `σ₀²σ₁`, and it is the one that
sits on the boundary `χ_(2,1) = 0` that `def:confined-particle` uses to say the electron never
deconfines.

**Reading (a proposal, not a result).** The datum that separates electron from pion is *how the
class is embedded one strand up*: the electron is the class braided into the third strand by a
positive stabilisation (boundary, `n₀ = 3`); a meson is the class with its partner strand free
(`n₀ = 2`, its constituents at `L₀`). This is the owner's "same braid, but entangled/confined":
entangled with the extra strand, or not. It uses only data `def:confined-particle` already carries
(`n₀`, and the `L_k` layer at which the column enters).

**What it does not do.** It does not separate the pion from the kaon. Their words are equal in
every `B_n`; the only difference is the antiquark strand's generation (Lean `Quark` record). Under
confinement that difference is the constituent expansion `E_W` of the `L₁` column (`u + d̄` against
`u + s̄`), which is the strand data of option A, organised by the tower. So strangeness, charm and
beauty labels come from `E_W`, not from the braid.

## 5. Inconsistencies this exposes (owner decisions)

1. **N26 electron migration against Finding 2 (resolved 2026-12-18: the owner relaxed N26, the electron stays in `B₃`).** The 2026-12-13 ruling makes the electron the class
   of `σ₀²` in `B₂`. In `B₂` the electron and the pion are the same element of `H₂(q)`, and the
   boundary property (`χ_(2,1) = 0`, "never deconfines") is lost: it lives only at `n₀ = 3`. If
   confinement is the basis of the lepton label, the electron's `n₀` must stay 3 (the class of
   `σ₀²` *together with* its positive stabilisation datum). The Lean thread's pending card on the
   electron migration should be answered with this in view.
2. **`def:confined-particle`, last paragraph**: "Two particles are equal iff `GS(P₁) = GS(P₂)`"
   is false for the pion and the kaon (same `GS`), and false for the electron and the pion under the
   N26 ruling. It should compare the whole tuple `(ℓ, [K]_M, n₀, E_W)`.

## 6. Backups, preregistered (owner: "A and C as backup")

These run only if the confinement route is closed or does not reach a label.

- **P-A (strand colours).** Hypothesis: a Markov trace on `H_n(q)` with strand colours (strand
  weight, generation, quark flag from Lean `Quark` / `Lepton`) separates `e`, `π⁺`, `K⁺` while the
  uncoloured trace does not. Method: the coloured (multi-parameter) Ocneanu trace on the three
  words; exact rational functions. Pass: the three coloured traces are pairwise distinct as
  rational functions and the uncoloured ones are equal. Fail: any two coincide. No fitting.
- **P-C (q-order).** Hypothesis: the lowest power of `h = q − q⁻¹` in `w − T_{π(w)}` (the ruled
  "order in q") differs between the electron's `n₀ = 3` form and the meson's `n₀ = 2` form.
  Method: exact Hecke normal forms. Pass: the orders differ; fail: equal. This probe is cheap and
  may be run with P0's follow-up.

## 7. Next step offered

A Lean lemma for Finding 2 (the three `χ_(2,1)` values over any commutative ring, as for the
existing `lepton-ladder` proposition) and the `def:confined-particle` restatement are math changes;
they are offered to the owner on a card, not made.

## 8. Result of P-C (run 2026-12-14 19:45Z, owner card "Run the q-order probe first")

Script `computations/probes/particle_labels_confinement/q_order_probe.py`, output `.out.json`
beside it: exact Hecke algebra on the `T_x` basis, `T_i² = h T_i + 1`, integer polynomials in `h`.

| Word | order in q (lowest power of `h` in `w − T_{π(w)}`) |
|---|---|
| electron `σ₀σ₁σ₀ ∈ B₃` | none: `w = T_{s₀s₁s₀}` exactly, no `h` at all |
| electron `σ₀²σ₁ ∈ B₃` (conjugate of the above) | 1 |
| electron `σ₀² ∈ B₂` (N26) | 1 |
| pion, kaon `σ₀² ∈ B₂` | 1 |
| `σ₀²σ₁⁻¹ ∈ B₃` | 1 |

**Verdict: fail.** The order separates the electron from the pion only on the representative
`σ₀σ₁σ₀`; on its conjugate `σ₀²σ₁` (a cyclic rotation) it is 1, as for the pion. It depends on the
word chosen, so by the 2026-12-13 representative-dependence ruling it is not a physical label. It
never separates the pion from the kaon.

**Not preregistered, noted only.** The maximum of the order over the conjugacy class is a class
invariant, and it is "none" exactly when the class contains a positive permutation braid
(`σ₀σ₁σ₀ = Δ₃`). That separates the `B₃` electron from the `B₂` meson, but it is the same
`n₀ = 3` datum as Finding 2, seen differently. It would need its own preregistration before use.
