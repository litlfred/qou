# Preregistration: the pair term of the binding tower, disconnected and connected parts

Written 2026-12-24, before the probe first runs. Exploration only: nothing here changes a production number.

## Question

The binding compute (`computations/binding_block_multiplicative.py`) sums the pair term
`T3 = z² Σ_{u<v} g(V_u V_v)` over all pairs of units of the atom word (A nucleon blocks, A − 1 bonds), with
`g = Li_2^q`. It grows like A², which is the largest error for heavy nuclei. The paper
(`ident:mass-endomorphism-tower`, `mtower-markov-moves` part 3) says that `z²` is the disconnected moment and that the
connected pair term enters with coefficient 1.

## Identity used (algebra, no model)

For any list `V_1, …, V_M` and any `g`,
`Σ_{u<v} g(V_u V_v) = (M − 1) Σ_u g(V_u) + Σ_{u<v} c_uv`, with `c_uv = g(V_u V_v) − g(V_u) − g(V_v)`.
The probe checks this identity numerically for every atom (it must hold to the working precision), and splits the
production T3 difference into the part `(M − 1) Σ g` and the part `Σ c`.

## Variants evaluated (all with the production inputs: block traces, bond letters, E₀ = Q_β)

- V0: production, `z²` times all pairs.
- V1: Ursell pairs `Σ_{u<v} (c_uv + g(1))` with coefficient 1, all pairs (the Möbius pair term of the set function
  `S ↦ g(Π_{u∈S} V_u)`).
- V2: as V1, pairs of neighbouring units along the word only.
- V3: production weight `z²`, neighbouring pairs only (the existing `t3_mode="adjacent_only"`).
- V4: no pair term (T1 + T2).
Each in the sign of the script (`+Li_2^q(+|V|)`) and in the paper's sign (`−Li_2^q(−|V|)`).

## Predictions, written before running

1. The identity holds for all 16 atoms to better than 1e-40.
2. In V0 the `(M − 1) Σ g` part is the source of the A² growth: it dominates T3 for A ≥ 12.
3. V1 still grows faster than A, because `c_uv` is not zero for units far apart on the word (the trace factorises,
   `g` is not linear).
4. V2 and V3 grow linearly in A.
5. No variant brings all 16 atoms within 10 % of AME 2020. The light nuclei (A ≤ 4) stay off by more than 30 % in every
   variant, because the pair term is not the main error there.

## What would count as a result

Only the identity (1) and the split (2) are claims. The variants V1–V4 are readings, none derived from the mass
identity; which (if any) replaces V0 is the owner's decision.
