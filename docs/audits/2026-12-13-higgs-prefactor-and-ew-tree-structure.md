# Higgs prefactor 1/6 and the electroweak tree: what is forced, what is a premise

Date 2026-12-13. Issue #14072. Preregistration:
`computations/standard_model/higgs_prefactor_ew_tree/PREREGISTRATION.md` (committed in
`4f46e49df` before the probe ran). Probe and output in the same directory. Lean:
`QOU/StandardModel/HiggsPrefactorDecomposition.lean` (sorry-free; verification line below).
Labels: Selected / Conditional / Derived. Negatives are scope (a) unless an invariant is cited.

## Literature and corpus first

- Chamseddine–Connes–Marcolli (`library/arxiv-hep-th-0610241v1`, §4.7 and §5, eq. 5.6, 5.10):
  the spectral action fixes the quartic at the unification scale, `λ̃(Λ) = (g²/3) b/a²`, and with
  top dominance `b/a² ≈ 1/3`. That gives `m_H/v = sqrt(2λ)` in terms of `g`; it has no linear
  `[3]_q/6` and no classical `1/2`. The `1/3` in `top_color_triplet_spectral_quartic_ratio` is
  this colour count, not the `3` of `[3]_q/3`.
- Corpus: named choice N18 (intro-named-choices) already rules that the electroweak trace is linear
  on the Grothendieck ring and so takes the arithmetic mean `[2]_q/2` of the doublet weights
  (owner card 2026-12-12). N12/N42 place the Higgs scalar in the doublet `V`.
- PR #14037 (bean qou-vewd) varied the sign, genus, dressing and Habiro term of the v_weak fixed
  point and left the tree structure untested. Part V below tests it.
- Outside literature beyond the held library was not opened (arxiv blocked here).

## Part H: the 1/6 in `6 m_H = [3]_q v`

**Split.** `[3]_q/6 = (1/2)·([3]_q/3)`, and `[3]_q/3` is the arithmetic mean of the pivotal
eigenvalues `q², 1, q⁻²` on the spin-one module `V₁` (proved, `six_mH_iff_half_mean`).

| factor | source | status |
|---|---|---|
| `3` (mean, not another power mean) | N18, same rule as `[2]_q/2` in v_weak | forced given the channel |
| channel `V₁` | none; N12/N42 put the scalar in `V` (spin 1/2) | **premise** |
| `2` (classical `m_H = v/2`, `λ = 1/8`) | none | **premise** |

The channel premise is not a relabelling: on `V` the same rule gives `4 m_H = [2]_q v`, and
`2[3]_q − 3[2]_q = (2[2]_q + 1)([2]_q − 2)`, `[2]_q − 2 = q⁻¹(q − 1)²`, so the two readings differ
for every `q ≠ 1` (`spinOne_ne_doublet_reading`, an invariant: scope (b) for "the doublet reading
gives the shipped relation").

The `2`: at `q = 1` the relation is `m_H = v/2`, `8λ = 1` (`classical_point_forces_lambda_eighth`).
Its Bogomol'nyi reading `m_H = m_W` with `2 m_W = g v` forces `g = 1`
(`bogomolnyi_reading_forces_unit_coupling`); comparison: `g ≈ 0.65`, so that reading is excluded
and nothing else in the corpus fixes the `2`.

**Comparison (tree level, measured values only here).** `m_H/v = 125.20/246.21965`.

| reading | value | residual | σ(m_H) |
|---|---|---|---|
| (1/2)[1]/1, singlet | 0.500000 | −1.67 % | −19.0 |
| (1/2)[2]/2, doublet V (corpus Higgs rep) | 0.502724 | −1.13 % | −12.9 |
| (1/2)[2]²/4, V⊗V* | 0.505463 | −0.60 % | −6.8 |
| **(1/2)[3]/3, adjoint V₁ (shipped)** | 0.507284 | **−0.237 %** | **−2.70** |
| (1/2)[4]/4 | 0.513710 | +1.03 % | +11.7 |
| (1/2)[5]/5 | 0.522044 | +2.67 % | +30.3 |

The shipped reading is the nearest member of the spin family, and is −2.7σ at tree level; the
scorecard row reaches +0.43σ only after a 1-loop arm with "no arm selected".

**Selection hazard (H3).** Grammar `c·X`, `c = a/b ≤ 12/1`, `X` a q-integer, mean or inverse up to
`n = 8` or a product of two: 16 772 distinct values, 490 in (0.45, 0.55). Seven are at least as
close as the shipped one, and four are within 1σ of `m_H` (e.g. `(5/11)[8]_q/8`). The shipped form
has the simplest coefficient, but simplicity is a judgement, not a derivation.
Preregistered prediction (more than 10 as close) was **wrong**: 7. The shipped form is more
selective than predicted, about 1.4 % of nearby values.

**Verdict, Part H.** Not derived. The `3` follows from N18 once the channel is `V₁`; the channel
and the classical `2` are two premises, carried by `HiggsPrefactorPremises` (no instance), which
gives exactly the `six_mHPl_eq` field of `HiggsPlancherelAndCriticalityClass`. Proposed N-table
row (needs owner consent): *Higgs prefactor: the Higgs mass reads the N18 mean on the adjoint `V₁`
(not on the doublet), times the classical `m_H = v/2`.*

## Part V: the tree `N_v^tree = q·([2]_q/2)·[4]_q[6]_q[8]_q`

| piece | source | status |
|---|---|---|
| `p = π` | Gauss–Bonnet on the (2,4,5) tiling (`habiroNormP_tiling_derived`, `ewBringZeroModeP_eq_inverse`) | forced |
| `{4, 6, 8}` | N12 two-component reduction + genus window (proved given N12) | forced given N12 |
| which genus is W/Z/H | N12 residual | **does not enter**: the tree is symmetric in the triple |
| `[2]_q/2` | N18 | forced given N18 |
| leading `q^1` | none found (listed unproved in the 2026-11-28 discharge ledger §3.1 item 6) | **premise, Selected** |

**V1, leading power** (all else shipped): only `k = 1` lands; `k = 0` and `k = 2` miss by
−9.9 % and +11.0 %, half-integers by ±5 %. `k = 1`: `N_v = 262.418168819231`, −0.10σ.
**V2, carrier triples**: 60 variants (even triples in 2..12, `k ∈ {0,1,2}`); exactly one within
1σ, 1e-4 and 1e-3: the shipped one. Prediction (only `k = 1`, only the shipped triple) confirmed.

Since `q₀^k` steps by about 10 % per unit of `k`, given the rest of the tree one integer `k` always
lands within ±5 %; landing within 256 ppb is then the content, and it is not evidence for why
`k = 1`. The bar identity `N(q⁻¹)·q² = N(q)` (`twoEwTreeU_bar_and_classical`) restates `k = 1`, it
does not derive it.

**Verdict, Part V.** `p` and the carrier integers are forced given N12/N18; the leading `q` is a
selected integer. Proposed N-table row (needs owner consent): *bar-breaking factor `q¹` of the
electroweak tree.* `v_weak` stays Conditional; nothing wired.

## Backups (standing rule)
All spin readings, all representation readings, the whole grammar, every `k`, every triple: tables
above.
