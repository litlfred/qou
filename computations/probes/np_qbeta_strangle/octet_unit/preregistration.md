# Preregistration: does the n − p flavour cell work as a strong unit on the baryon octet?

Written 2026-12-04, before `octet_unit_probe.py` was run. Model side only above the comparison
boundary; measured and lattice values are comparison columns.

## Question

The n − p strong part has a model unit, the flavour cell `C = 2E₀ ln q₀` per flipped strand
(`E₀ = m_e/(q₀(q₀−1)) · 1/(1−ℏ_q²)`, tower `E₀ = 4.22748 MeV`, so `C = 0.882197 MeV`), with a
×2 two-body Reading (`QOU/Nuclear/TwoBodyIsovectorCount.lean` proves only the count
`Σ_{a<b}(t_a+t_b) = (n−1)Σ_a t_a`; that the strong part *is* two-body is a Reading).
Test it on `Σ⁻ − Σ⁺` and `Ξ⁻ − Ξ⁰`, which never use `m_n − m_p`.

## What the corpus derives and what it chooses (read before predicting)

- **Derived (Lean, sorry-free):** `StrangeStrandOctet.jimbo_submatrix_orderEmbedding` — the sl₃
  Jimbo braiding restricted to any two flavours is the sl₂ braiding. Two-strand statement only.
- **Derived (exact sympy, not Lean):** on `(C³)^⊗3` the octet weight spaces carry the sl₂ nucleon
  matrices; plain traces of every braid word are equal on both members of each isospin pair.
  So a plain trace gives zero splitting; any splitting comes from an inserted weight.
- **Chosen (Selected):** which Cartan weight is inserted. The probe `octet_isospin_probe.py`
  offers two, `q^{H₁} = diag(q, q⁻¹, 1)` (s isospin-blind) and `q^{2ρ} = diag(q², 1, q⁻²)`, and the
  ratio depends on the choice. `Σ : N : Ξ = [2]_q : 1 : 1` is the `q^{H₁}` choice. Nothing in the
  corpus derives `q^{H₁}` over `q^{2ρ}` for this functional.
- **Not established:** that the flavour cell `C` and the Cartan difference `K_lo − K_hi` are the same
  object. `C` is logarithmic (`2 ln q` per flip, `E₀` scale); the Cartan difference is linear
  (`q^{-1} − q = −h` for N). They agree at first order in `ln q`.

## Readings and predictions (magnitudes; all model-side, no measured input)

Flipped strands: N (uud→udd) 1, Σ (uus→dds) 2, Ξ (uss→dss) 1.

| reading | label | Σ/N | Ξ/N | N, Σ, Ξ (×1 cell), MeV | (×2), MeV |
|---|---|---|---|---|---|
| A. cell per flipped strand = `ln(K_lo/K_hi)` under `q^{H₁}` | Reading | 2 | 1 | 0.882, 1.764, 0.882 | 1.764, 3.529, 1.764 |
| B. linear isospin-Cartan difference `K_lo − K_hi`, `q^{H₁}`, normalised so N = cell | Selected | `[2]_q` = 2.01090 | 1 | 0.882, 1.774, 0.882 | 1.764, 3.548, 1.764 |
| C. full sl₃ weight `q^{2ρ}` | Selected | `(q²+1)/q⁴` ≈ 1.470 | `q⁻⁶` ≈ 0.535 | 0.882, 1.297, 0.472 | 1.764, 2.594, 0.944 |
| D. charge-weighted Jucys–Murphy sum, `tr M_Q` | Selected | computed in probe | computed | — | — |

The ×2 two-body count multiplies every pair by `n − 1 = 2` (all octet baryons have 3 strands),
so it **cannot change any ratio**. The ratios test the readings A–D; the absolute values test the
cell and the ×1/×2 count. Sign: the corpus records that the Cartan term makes the `I₃`-low member
lighter in all three pairs (the n − p direction problem); magnitudes are compared here, and the
sign is reported separately.

## Comparison targets (scheme stated for each)

Primary comparison is at the level of masses `M` (the model gives MeV directly). Secondary: `M²`
differences, converting each comparison value with `ΔM² = 2M̄ ΔM` (isospin-averaged PDG `M̄`).

| quantity | value, MeV | scheme / source |
|---|---|---|
| Σ⁻−Σ⁺ strong | 8.08 | BMW 2015, Σ scheme: EM(Σ⁻−Σ⁺) ≡ 0, so strong = measured total |
| Σ⁻−Σ⁺ strong | 8.10 | QCDSF 2012, SU(3) expansion |
| Σ⁻−Σ⁺ strong | 9.07(47) | QCDSF 2016, Dashen |
| Σ⁻−Σ⁺ total | 8.079(76) | experiment |
| Ξ⁻−Ξ⁰ strong | 4.98 | QCDSF 2012 |
| Ξ⁻−Ξ⁰ strong | 5.58(31) | QCDSF 2016, Dashen |
| Ξ⁻−Ξ⁰ total | 6.85(21) | experiment |
| n−p strong | 3.13 / 3.51(31) / 2.52(29) | QCDSF 2012 / QCDSF 2016 / BMW 2015 |

Lattice strong ratios (scale-free): Σ/N 2.59 (QCDSF 2012), 2.58 (QCDSF 2016), 3.21 (BMW);
Ξ/N 1.59 (both QCDSF). These are within one scheme each — a ratio is formed only within a scheme.

## What counts as consistent (fixed now)

- **Ratios (cleanest test; independent of E₀ and of ×1/×2):** a reading is *consistent* with a
  scheme if its Σ/N and Ξ/N are both within 2σ of that scheme's ratio, σ propagated from the
  quoted errors as uncorrelated (QCDSF 2016 only has errors; for QCDSF 2012 and BMW no ratio σ is
  available, so they are reported as fractional deviation only). *Inconsistent* if outside 3σ of
  QCDSF 2016 **and** more than 20 % from every other scheme.
- **Absolute Σ (tests cell and count):** consistent if within 2σ of QCDSF 2016 9.07(47), or within
  5 % of the BMW/QCDSF-2012 value 8.08–8.10 (these carry no usable σ here). Same rule for Ξ against
  5.58(31) and 4.98.
- **Totals:** reported only. A strong-only model value is not comparable with a total unless the
  scheme sets EM to zero, which only BMW's Σ scheme does (Σ⁻−Σ⁺).
- Whatever the outcome, the verdict is scope (a): this cell with this count and this weight,
  alone. A (b) exclusion would need a proved invariant; the only candidate is that ×1/×2 cannot move
  a ratio (a counting identity), which constrains the count, not the cell.
