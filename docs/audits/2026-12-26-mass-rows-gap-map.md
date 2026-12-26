# Mass rows on the scorecard: where the remaining gap lives (2026-12-26)

Thread "Close the mass accuracy gap". Scope (a), diagnostic. Nothing is wired, no scored row moves, no content block changes, no Lean is added.
Numbers below are read from `ACCURACY.md` §3.1a–3.1c on `main` and from one scratch evaluation at the proton pin `q₀ = 1.1099785827513808076` (50 dps, `qou_substrate`); measured values are comparison targets only.

## 1. The map

| Row | Scored | Gap | Where it comes from | Owner |
|---|---|---|---|---|
| `m_e`, `m_p`, `m_π` | calibration | — | inputs | — |
| `m_μ/m_e` | Conditional | +211 ppb (9.70σ on the mass) | the proton identity's `12` is a fit (exact-fit value `11.99955…`) | outside swarm, bean `qou-6gf9` |
| `m_τ/m_e` | | +0.92σ | measurement-limited | — |
| `m_n` | Conditional | −18.35 ppm | **all of it is the free-neutron split** `m_n − m_p` | this thread |
| `Δm_np`, free `Q_β` | Conditional (C1–C3) | −1.33 % / −2.20 % | single-scale R2 cell `|ε|·Λ` | this thread (agreed with the β-decay thread) |
| nuclear rest masses (§3.1b) | | tracks binding | binding error | binding thread |

So the only mass-row gap not already owned elsewhere is the free-neutron split, and `m_n` inherits it exactly (`m_p` is a round trip).

## 2. Size of the free-neutron gap

Scored cell `m_n − m_p = 1.27608943584 MeV = 2.49724472842 m_e`; CODATA 2022 `2.53098858276 m_e`. A multiplicative correction to the cell would have to be `F = 1.01351243391` (on `Q_β`: `1.02253730048`).

A scan of natural factors at `q₀` found none within 100 ppm of `F`: `[2]²/4` (−2551 ppm), `1/(1−ħ²)` (−3550), `[3]/3 = 1 + h²/3` (+1042), `q^{1/8}` (−379), and others further off. This is recorded as a negative only: a factor picked from such a scan would be selection against the target, and none is proposed.

## 3. What is already proved about this gap

- `2026-12-23-np-trace-reading-bound.md`: no trace reading of `V³` can do better than −1.14 % (`trace_cell_bound`).
- `2026-12-23-np-second-order-classification.md`: the cell is `2 + 4u + (5 + 2m)u²` mod `u³`; every integer `m` is consistent with the listed premises. Closing the single-scale cell needs a new principle that fixes a bar-even second-order term.
- `2026-12-23-neutron-beta-corrections.md`: charge insertion and one-sided weight are refuted under C3.

So within the single-scale cell, the remaining work is a derivation of `m`, not more trials.

## 4. Literature check on the two-sector route (Pathway A1)

`2026-12-24-np-two-sector-pathway-a.md` reaches `+35.4 eV` by splitting `Δm_np` into a strong part `(q₀²−1)⁴ m_p` (+2.72 MeV) and a Cottingham electromagnetic part with the Walker–Loud subtraction (−1.416 MeV). The electromagnetic leg is the one the literature does not settle:

| Source | EM part of `m_p − m_n` |
|---|---|
| Walker-Loud, Carlson, Miller, arXiv:1210.7777 (subtracted Cottingham, isovector magnetic polarizability) | `1.30 ± 0.03 ± 0.47` MeV |
| Gasser, Leutwyler, Rusetsky, arXiv:2003.13612 (spin-2 terms avoided, Reggeon sum rule) | `0.58 ± 0.16` MeV |
| Borsanyi et al. (BMW), arXiv:1406.4088 (lattice QCD + QED) | `1.00 ± 0.16` MeV, as quoted in `cottingham-np-split-comparison.md`; not in the abstract, not reopened here |
| Pathway A1 | `1.416` MeV |

A1's EM leg is within `0.3σ` of Walker-Loud–Carlson–Miller, `2.6σ` above the lattice value, and `5.2σ` above Gasser–Leutwyler–Rusetsky, the more recent dispersive analysis. Its total agrees with CODATA to 35 eV, so if the GLR value is right the strong leg must be too large by about the same amount. The A1 audit eliminates the competing arms by consistency theorems, but the choice of subtraction scheme itself is an external input from one of two disagreeing literature values. Read A1's 35 eV as conditional on that choice as well as on `ident:type-b-higgs-pole-split` and `conj:cottingham-np-split`; this note does not change its status.

Abstracts opened 2026-12-26 at export.arxiv.org. The comparison block already cites GLR 2020 and the lattice value but does not state the σ distances; adding them is a content change and is put to the owner.

## 5. Open

1. A derivation of the second-order integer `m` in the single-scale cell (new principle needed).
2. For Pathway A1: which Cottingham subtraction the model itself selects. A derivation that lands on the GLR value would move the strong leg, not confirm the 35 eV.
