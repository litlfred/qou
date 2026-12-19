# The n–p split in the ribbon category and over the quadratic extension (2026-12-14)

Owner 20:00Z, *"ok. continue"*, *"do probes... see what we can narrow down"*, *"some vertex's (like weak) not weighted
same.... b/c over quadratic extension of vacuum ring?"*, *"(except q=1)"*. Follows Part 2 of
`2026-12-14-np-pair-mean-impact.md`. Nothing wired; first- and second-order targets are a measured comparison only.

## 1. The split on the ribbon weighting (prereg `PREREGISTRATION-a1-split.md`, commit `ace3afdb3`)

Probe `probe_a1_split.py`, output `result_a1_split.json`. **All three predictions held.**

* **R1, R2:** read on the ribbon weighting, the n–p split is **identically 0**, both on the weight sector and on the
  nucleon isotypic block. In the categorical trace each state of weight `K` counts `K`, and `K` is a scalar on a sector,
  so it cancels.
* **R3:** the wired functional is exactly the defect between the classical count and the quantum dimension:
  `ε_s = Tr_s(KV³)/3 − Tr_s(KV³)/Σ_s K = (K_s − 1)t/3`, so `ε_n − ε_p = h t/3`.

So the n–p split exists only because the nucleon sector is counted classically (3), while the dressed mass (A1)
and the electron count (`[2]²`, K2) are counted with quantum dimensions. In ribbon terms, that mixed count is N.

## 2. Over the quadratic extension (prereg `PREREGISTRATION-quadratic-extension.md`, commit `f73aca75c`)

Frame (corpus, q-integers over the vacuum ring): `k ∋ δ = [2]`; `k' = k[x]/(x² − δx + 1)` holds `q`; Galois is
`q ↔ q⁻¹`; the different is `f'(q) = h`, which vanishes at the ramified point `q = 1`. Probe
`probe_quadratic_extension.py`, output `result_quadratic_extension.json`.

| id | reading | classical | `ℓ` | `ℓ²` | n–p at `q₀` (comparison) |
|---|---|---|---|---|---|
| G0 | wired `[2]q²(t/3)T` | 2 | 2 | 3/2 | −1.33 % |
| G2 | electron unit = Galois-odd part of its class mass, `−[4][3]h/2` | 2/3 | **0** | −11/6 | −74 % |
| G3 | Galois-symmetrised cell | 2 | **0** | 7/2 | −18 % |
| G4 | half weights `K = u^{±1}`, `u² = q`, in `ε` only | **1** | 2 | 11/8 | −51 % |
| G5 | half weights everywhere | 2 | **1** | 9/8 | −11 % |
| G6 | framing variable `a = q⁻¹` | 2 | **1** | 3/2 | −11 % |

G1 (exact): `ε/h = t/3 ∈ k`; `m_rw/h = [2]q⁻²`, not in `k`, the only non-invariant factor being the framing
monomial; `f'(q) = h`. G2 (exact): the Galois-odd part of the electron class mass is `−[4][3]h/2`.

**Predictions:** G0, G1, G2, G3, G5, G6 held. **G4 failed in part:** the classical value halved as predicted, but
the `ℓ` coefficient stayed 2, not 1. Halving the weights in `ε` alone multiplies the cell by `(u − u⁻¹)/h = 1/(u + u⁻¹)`,
which is even in `ℓ`.

## What is narrowed down

1. **The weak K-jump lives over `k' = k[q]` exactly.** Readings that stay in the vacuum ring `k` (G2, G3) lose the
   handedness, and readings over the `√q` extension (G5, G6) halve it. Only the wired cell has both the classical
   value 2 and first order 2.
2. **The different cancels.** Both the nucleon K-jump and the electron rewrite channel are multiples of the different
   `h` of `k'/k`. Their ratio is finite at the ramified point `q = 1` (the "except q = 1"), and that is what premise E
   selects. A unit not along the different (G2 uses the Galois-odd part, which carries `h` but also `[4][3]/2`) changes
   the classical value.
3. **The handedness is one framing monomial.** Inside the cell the only factors outside `k` are `q² = a⁻¹` (the HOMFLY
   framing variable at `a = q⁻²`) and the tower `T`. The vertex weighting the owner asked about is therefore this
   framing power: it is what distinguishes the weak (K-jump) channel from the vacuum-ring parts, and it is fixed at
   `a⁻¹ = q²` by the first order.
4. **Not narrowed: the second order.** No reading here reaches the data's `≈ 2.73 ℓ²`. Nothing is selected.

## 3. What is proved (owner 20:04Z, *"keep going on this. what can you prove"*)

`QOU/Nuclear/NPRibbonQuadraticExtension.lean`: lean-direct exit 0, no `sorry`, axioms ⊆ {propext, Classical.choice,
Quot.sound}. Ring-first (`q * qi = 1`), no fractions, no measured value.

| theorem | statement |
|---|---|
| `split_zero_iff` | with `v_s N_s = K_s t` (`t ≠ 0`, normalisers nonzero), the n–p split vanishes **iff** `K_n N_p = K_p N_n` |
| `ribbon_split_zero` | normalising by the quantum dimension `3K_s` gives zero split |
| `classical_split` | normalising by `3` gives `3(v_n − v_p) = (q − q⁻¹)t` |
| `defect_eq` | per-state value minus categorical value is `(K − 1)t/3` |
| `root_eq`, `different_eq`, `different_sq` | `q` is a root of `x² − δx + 1`; `f'(q) = q − q⁻¹`; `(q − q⁻¹)² = δ² − 4` |
| `electron_odd_part` | `[4]q⁻³ − [4]q³ = −[4](q² + 1 + q⁻²)(q − q⁻¹)` |
| `cell_framing` | `3X = [2]q²t`: the different cancels, leaving the framing monomial `q²` |

**Proved:** the n–p split exists exactly when the sector normalisers are not proportional to the pivot. In particular,
any reading that is fully categorical (ribbon) has no split. **Not proved, and not provable from these definitions:**
which normaliser is the physical one (N), the electron's channel (E), the minimal-representative reading, and the
second order. Those are choices about definitions.
