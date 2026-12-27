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

## 6. Fixing the second-order integer `m` (owner card 2026-12-27, "Second-order integer m")

Question: is there a principle in the corpus that fixes the integer `m` in the cell `2 + 4u + (5 + 2m)u²` mod `u³`, `u = q − 1` (`NPSecondOrderClassification`)?

**Corpus search.** `qou-np2o` (completed 2026-12-12, PR #13224) already records the remainder as a second-order piece the cell does not contain and excludes `t/3`, the tower placement, shunts, the charge vertex and the associator. Since then: the classification (`m` free under the listed premises), the trace bound, and the integer-gap theorem (`NPSecondOrderObstructions.integer_m_forbidden_open_interval`). The four two-nucleon PRs merged 2026-12-26/27 (20322, 20238, 20247, 20220) are about two or more nucleons and do not enter the one-nucleon cell. No principle that fixes `m` was found.

**What a derived `m` could deliver, at `q₀`.** An added bar-even term with second-order coefficient `2m` has to be written with some carrier; its third order is free, and that alone moves the result by about 0.1–0.2 points:

| added term | `m = 1` | `m = 2` |
|---|---:|---:|
| `2m([2] − 2)` | −0.472 % | +0.389 % |
| `2m·u²` | −0.378 % | +0.578 % |
| `2m(1 − q⁻¹)²` | −0.558 % | +0.218 % |

Scored `m = 0`: −1.333 %. CODATA needs `m_eff ≈ 1.39` (on `u²`), `≈ 1.55` (on `[2] − 2`) or `≈ 1.72` (on `(1 − q⁻¹)²`), so it sits strictly between `m = 1` and `m = 2` whichever carrier is used. This is the integer-gap theorem in numbers: **fixing `m` alone cannot close the split**; it can reach about −0.4 % (`m = 1`) or overshoot (`m = 2`), and the rest needs the third order as well.

**`m = 1` and the first level weight.** At second order `m = 1` is the same as a first level weight `w₁ = 2` (`level_one_weight_forced`: `2w₁ = s − 3`, `s = 5 + 2m`), which is the −0.35 % reading of the 2026-12-13 audit. Premise H (owner, 2026-12-07) forces `w₁ = 1`. So `m = 1` would need either a new added term, which nothing in the corpus supplies, or a change to premise H, which is the owner's call. Neither is proposed here.

**Verdict.** Scope (a), negative: no corpus principle fixes `m`, and no integer `m` closes the split at second order. Choosing `m = 1` because it lands closest would be selection against the target.

**Caveat (2026-12-27, from PR #20388).** The integer-gap theorem assumes values at `q = 1` in `ℤ`, a limit the classification already names. `NPLoopValueRing.lean` (PR #20388) shows that the ring of the convention-D action has no augmentation to `ℤ`, so there `m` ranges over `ℤ[½]`. Then a dyadic `m` such as `3/2` on the `[2] − 2` carrier lands within about 0.06 %, inside the third-order band. That is resolution, not determination: neither the carrier nor the dyadic value is derived, and choosing `3/2` because it lands closest would be selection against the target. So the statement above, that no integer `m` closes the split, holds only when the values at `q = 1` are integers.

## 7. The model's own n–p magnetic polarizability, and what it does to Pathway A1 (2026-12-27)

Backup option from the owner's card of 2026-12-26, taken on the owner's 2026-12-27 ask to keep draining. Bean `qou-bn8e`. Preregistration, probe and result: `computations/probes/np_polarizability/` (preregistration committed before the probe ran). Scope (a); nothing wired.

**Literature.** Walker-Loud, Carlson, Miller (arXiv:1203.0254, 1210.7777): the Cottingham formula needs a subtracted dispersion integral, and the subtraction function is fixed at low `Q²` by the isovector magnetic polarizability; they use `β_M^{p−n} = −1.12 ± 0.40 × 10⁻⁴ fm³`, which carries most of their ±0.47 MeV. Gasser, Hoferichter, Leutwyler, Rusetsky (arXiv:2003.13612) avoid the spin-2 pieces and get a smaller shift.

**The model's value.**

- The Δ(1232) pole cancels exactly in `β^{n−p}`: in SU(6) the N→Δ M1 element is `(2√2/3)μ_p` for both nucleons.
- The diamagnetic term, `−(α/6)Σ e_i²⟨r_i²⟩/m_q`, does not cancel: `Σe²` is 1 for the proton and 2/3 for the neutron. With the model's inputs (`m_q = m_p/3`, every quark at the Reeb dipole radius `r_p² = 12q₀²/m_p²` that A1 already uses) it is `β^{n−p} = 2α q₀²/m_p³ = 1.6726 × 10⁻⁴ fm³`. Leading term only, no centre-of-mass correction.
- The corpus's own chiral value (HBχPT with the model's `g_A`, `f_π`, `m_Δ`) is `1.3215`. Comparison: WLCM `1.12 ± 0.40`, so these are 0.5σ and 1.4σ above it.

**What it does to A1.** A1 keeps only the once-subtracted dispersive elastic integral. The full shift adds `S = S_el + S_inel(β) + OPE` (`S_el = +0.6224` MeV for the SU(6) moments, `OPE = −0.0051` MeV), and `S_inel` depends on `β` and on the subtraction scale `Λ₀`:

| `β^{n−p}` | `Λ₀` | `S` (MeV) | `Δm_np` (MeV) | vs CODATA |
|---|---|---:|---:|---:|
| omitted (A1 as published) | — | 0 | 1.293368 | +0.003 % |
| HBχPT, 1.32 | `2m_ρ` | +0.045 | 1.33791 | +3.45 % |
| HBχPT, 1.32 | `m_Δ` | +0.237 | 1.52790 | +18.1 % |
| quark diamagnetic, 1.67 | `2m_ρ` | −0.107 | 1.18710 | −8.21 % |
| quark diamagnetic, 1.67 | `m_Δ` | +0.135 | 1.42757 | +10.4 % |

`S` vanishes only for `β^{n−p} = 1.425` (at `2m_ρ`) or `2.142` (at `m_Δ`). Neither model value is either of these.

**Verdict.** A1's 35 eV agreement rests on leaving the subtraction term out. Every way of putting it back with a value the model produces moves the split by 3 % to 18 %. So the term does not sharpen A1, and A1's agreement should not be read as a derivation. The model does give its own `β^{n−p}`, close to the literature, but the subtraction scale `Λ₀` is a second free choice that the model does not fix. Two things are open: a derivation of `Λ₀`, and whether the Cottingham subtraction belongs in the model at all, given that it has no virtual photons (ruling 2026-11-16).
