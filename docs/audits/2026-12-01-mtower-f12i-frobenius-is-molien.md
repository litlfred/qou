# M_tower F12i: the Frobenius trace τ₀ IS the owner-ruled Molien colour measure, so premise C follows from the Molien ruling (scope caveat)

2026-12-01. Lead task (option 3 of the F12h card). Owner: *"keep research all angles"*.
Pre-registered in `computations/probes/mtower/f12i_preregistration.md`.
- Probe: `f12i_molien_plancherel_probe.py`, 13/13 PASS, exact sympy over ℚ(q).
- Lean: `f12i_molien_onerow.lean`, lean-direct exit 0, standard axioms only, no sorry.

## L1. Molien = τ₀ Plancherel, exactly

The owner ruled (2026-09-05, re-affirmed 2026-09-08; bean `qou-oots`) that the canonical Φ_k
colour weight is the **Molien** weight m_λ = f^λ q^{−κ_λ} qDim(λ)/[n]!, with balanced q-integers
and the corpus qDim = [n]!/∏[h].

The Hecke algebra's canonical symmetrising trace τ₀(T_w) = δ_{w,1} (its Frobenius form)
decomposes as τ₀ = Σ_λ (D_λ/P_{S_n}(q²)) χ_λ, with generic degrees
D_λ = q^{2n(λ)} ∏_{i≤n}(1 − q^{2i}) / ∏_hooks(1 − q^{2h}).

**Result:** m_λ = D_λ f^λ / P_{S_n}(q²) for every λ ⊢ n, n = 1…7 (59 partitions, exact). Both
sum to 1. The algebra behind it:
- qDim = q^{n(λ)+n(λ′)−n(n−1)/2} ∏(1−q^{2i})/∏(1−q^{2h});
- κ_λ = n(λ′) − n(λ);
- so q^{−κ}qDim/[n]! = D_λ/P_{S_n}(q²).

It is also confirmed directly in the T_w basis: τ₀ of the trivial and sign idempotents of H₃ and
H₄, and the (2,1) block of H₃, equal the Molien weights.

So **the owner's ruled colour measure is the Plancherel measure of the Frobenius trace τ₀.**

## Consequence for premise C (F12g/F12h)

Premise C asks that the j-cable (one-row, symmetric) weight be 1/P_{S_j}(q²). That is exactly the
Molien weight of the one-row partition: m_{(j)} = q^{−j(j−1)/2}/[j]! = 1/P_{S_j}(q²), proved for
all j ≤ 7 in the probe and in Lean for j = 3 (`molien_onerow_three`). Hence:

> **Premise C = the owner-ruled Molien colour measure, restricted to the one-row sector.**

The slot (a-0) is therefore DERIVED from the Molien ruling, **provided that ruling's scope covers
the slot**. Its recorded scope is Φ_k ("do not widen", AGENTS.md / qou-oots), so applying it to
the slot is a scope extension, and that goes to the owner.

## L2 and L3

- **L2 (z → 0).** τ₀ is the Markov family at z = 0 (F12h). This adds nothing beyond F12h.
- **L3 (Doob walk).** The walk induces the z_D Markov weights τ(P_j) on the one-row path
  (F12c), not τ₀. **REFUTED** as the source.

## What this resolves, and what it does not

- The Markov trace at z_D (mass and binding) and the Molien / τ₀ measure (colour) are the two
  traces the corpus already uses. The colour measure has been Molien since 2026-09-05. So
  "two traces" is **not a new commitment**. It is the existing split between the mass trace and
  the ruled colour measure.
- Not formalised: the general-n identity, which is standard generic-degree theory
  (Geck–Pfeiffer); it is checked exactly for n ≤ 7.
