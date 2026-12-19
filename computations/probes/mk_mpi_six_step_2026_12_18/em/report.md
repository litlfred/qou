# What physical object could the m_K/m_π "EM addend" be?

**Date:** 2026-12-18 · **Repo:** /tmp/qou @57934ec33 (read only) · **Bean:** `qou-mkem`
**Term under study:** in `m_K²/m_π² = [3]_q[4]_q + (α/π)·F(q)`, the addend is `(α/π)·F(q)` with
`F(q) = 1 + log(1 + ℏ_q) = 1 + log((2q−1)/q)` (`mesonEmProperTimeFactor`,
`MesonKaonPionSchwingerBridge.lean:119`). On the m_K² scale it is `(α/π)·m_π²·F`, about 49.5 MeV².
**Method:** the comparisons below are structural: sign, order in α, which mesons are shifted, whether the
shift reaches the ratio as an additive constant, and the log's coefficient and argument. Numbers appear only for
orientation and were never used to pick anything. The q-side tests were preregistered in
[`PREREGISTRATION.md`](PREREGISTRATION.md) before any evaluation, and every outcome is reported.
Scripts: [`qside.py`](qside.py), [`sunset.py`](sunset.py).

## 0. What the corpus already says (grep, six paths)

- **Status: Selected.** 2026-11-20 audit §2 and §5: the scale `(α/π)m_π²` was picked from four candidates
  by closeness to the residual, and the factor was built from that residual one jet term at a time
  (`1+ℏ`, then `−ℏ²/2`, then named as a log). The 2026-12-04 ledger §3 and §7b say the same.
- `MesonKaonPionGMOREmBridgeClass` (`MesonKaonPionSchwingerBridge.lean:251`) is a §3b-cond carrier with
  zero instances. `dashen_equal_em_lowers_ratio_real` already proves that equal additive self-energies
  lower the ratio. `MesonEmEndpointNotQDim.lean` proves that `1+ℏ_q` is not a monomial times a ratio of
  quantum dimensions.
- `meson-em-sinh-closed-form.*` and `meson_em_residual_alpha_em.py` hold the retired truncation
  `(3q²−1)/(2q²)` and the four-candidate scale table (2026-05-28 audit, lines ~209–235).
- **`MesonEmScaleReading`: no hit** anywhere in the repo at this commit. It may exist on an unmerged branch.
- 2026-12-04 §7b already records DGMLY as "a lead with no match".

## 1. Physics objects compared with the model's term

Model term, structurally: **positive, O(α¹), an additive constant on the ratio** (so the kaon's mass² is shifted
relative to `R·m_π²` by `(α/π)·m_π²·F`). Its scale is **m_π²**, not m_K² or m_ρ². Its log argument is
**(2q−1)/q**, a pure substrate number and not a ratio of masses or scales. The log's coefficient is **1** and its
constant is **1**.

| # | object | source (fetched) | structure | match | why |
|---|---|---|---|---|---|
| 1 | Dashen's theorem (LO EM, O(e²p⁰)) | Urech [hep-ph/9405341](https://ar5iv.labs.arxiv.org/html/hep-ph/9405341) eq. 8: `M²_π± = M²_K± = 2e²C/F₀² + O(m_q)`; Bijnens–Prades [hep-ph/9610360](https://ar5iv.labs.arxiv.org/html/hep-ph/9610360) eq. 2.10 | equal additive shift δ on π± and K±, scale ≈ (3α/4π)·m_ρ²-type, no log | **no** | On the ratio it gives `(R m² + δ)/(m² + δ) < R`, which **lowers** R (proved in-repo, `dashen_equal_em_lowers_ratio_real`). Wrong sign, and the scale is hadronic (m_ρ², 4πF), not m_π². |
| 2 | DGMLY sum rule | Das–Guralnik–Mathur–Low–Young, PRL 18 (1967) 759 ([OSTI record](https://www.osti.gov/biblio/4442127)); formula as quoted in Moussallam [hep-ph/9701400](https://ar5iv.arxiv.org/html/hep-ph/9701400) eq. 1: `M²(π⁺)−M²(π⁰) = (3e²/16π²)·M_A²M_V²/(M_A²−M_V²)·log(M_A²/M_V²)` | (3α/4π) × resonance scale × log of a ratio of resonance masses; chiral limit; shifts π± (and K± equally, by Dashen) | **partial (shape only)** | It shares "α/π × log of a mass ratio". But the coefficient is 3/4, the prefactor is M_A²M_V²/(M_A²−M_V²) ~ m_ρ², there is no "1 +", and the argument is m_a1²/m_ρ² (= 2 under the Weinberg sum rules), not (2q−1)/q. It enters through Dashen (#1), so on the ratio it has the wrong sign. |
| 3 | Dashen violation ε (O(e²m_s)) | Bijnens [hep-ph/9302217](https://arxiv.org/html/hep-ph/9302217) eq. 12: `(m²_K⁺−m²_K⁰−m²_π⁺+m²_π⁰)_em = (1.3±0.4)·10⁻³ GeV²`, "logarithmically divergent" for large Λ; Bijnens–Prades (large violation); Moussallam sum rules over K₇…K₁₃; Donoghue–Pérez [hep-ph/9611331](https://ar5iv.arxiv.org/html/hep-ph/9611331): kaon EM difference 2.6±0.6 MeV vs Dashen 1.3 MeV | extra K± shift ≈ ε·(Δm²_π)_EM, positive, kaon-specific, O(e²·m_s) with LEC (K_i) coefficients plus chiral logs | **partial (sign and flavour only)** | It has the right sign and the right flavour: it raises m_K⁺² relative to π⁺, so it reaches the ratio as a positive additive term `ε·Δm²_π/m²_π⁺`. Its scale is (Δm²_π)_EM ~ (α/π)·m_ρ², and its coefficient is a combination of LECs, neither (α/π)·m_π² nor "1+log". For orientation only: ε·Δm²_π/m²_π ≈ 0.05, about 20× the model's 0.0025. |
| 4 | Lattice QCD+QED ε | BMW [1604.07112](https://ar5iv.labs.arxiv.org/html/1604.07112) eq. 6: ε = 0.73(2)(5)(17), Δ_QED M²_K = 2186(26)(68)(219) MeV²; RM123 [1704.06561](https://arxiv.org/abs/1704.06561) eq. 61 (in repo library): ε_γ(MS̄,2 GeV) = 0.801(110); MILC [1807.05556](https://arxiv.org/html/1807.05556v2): ε = 0.78(1)(+8−11) | numerical determinations of #3 | **no** (same as #3) | These measure #3; they are not a functional form. FLAG 2024 ([2411.04268](https://arxiv.org/pdf/2411.04268)) was fetched, but the ε section was not in the parts returned, so no FLAG number is quoted here. |
| 5 | **Photon-sunset (point-charge) chiral log, O(e²p²)** | MILC [1807.05556](https://arxiv.org/html/1807.05556v2) eq. 20: `Δ^log M² = −(e²q²/16π²)·χ·[3 ln(χ/Λ_χ²) − 4] + tadpoles`; re-derived here (`sunset.py`, Feynman gauge, dim reg, on shell): MS̄ `δM² = (α/4π)M²[3 ln(μ²/M²) + 7]` | **`δM²_X = (α/π)·M_X²·[c + (3/4)·ln(μ²/M_X²)]`**, with c = 7/4 (MS̄) or **c = 1** (Gasser–Leutwyler/ChPT subtraction, where the 3/ε̄ pole carries the extra "+1") | **partial: the closest shape found** | This is the only standard object with the literal form "(α/π)(1 + κ·log)". Four structural mismatches: (i) the constant 1 depends on the scheme, and the μ-dependence is absorbed into Urech's K_i; (ii) the log's coefficient is 3/4, not 1; (iii) the log argument is μ²/M_X², a scale ratio, not (2q−1)/q; (iv) the mass scale is the shifted meson's own M_X² (m_K² for K⁺), not m_π². Most decisive: it is flavour-universal in form, so on the ratio the constant **cancels**, and δR = −(3α/4π)·R·ln R + LEC terms, a **negative** term with coefficient R·ln R (orientation: ≈ −0.055). The model's surviving "+1" cannot come from this object alone. |
| 6 | Urech LEC terms (K_i), O(e²m_q) | Urech; Bijnens–Prades; Moussallam; Ecker review [hep-ph/0702263](https://arxiv.org/abs/hep-ph/0702263) (in repo library): "13 LECs K_i", sum-rule representations | e²·(m̂ or m_s)·(K_i combination); the K⁺ mass gets pieces ∝ e²M_π² and ∝ e²M_K² | **partial (scale only)** | This is the only standard place where a K⁺ shift ∝ (α)·m_π² (through m̂) exists, so the model's scale `(α/π)m_π²` is admissible as an O(e²p²) LEC-type term. Its coefficient is an unknown, scheme-dependent K_i combination. Nothing fixes it to 1+log(2−1/q). |
| 7 | Cottingham formula (elastic/Born + inelastic) | Cottingham, Ann. Phys. 25 (1963) 424 (via Donoghue–Pérez [hep-ph/9611331](https://ar5iv.arxiv.org/html/hep-ph/9611331), which applies it to π and K) | a dispersive integral over spacelike Compton amplitudes. Its elastic, point-like part reduces to #5 with a form-factor cutoff, and its inelastic part to #2/#3 | **no new form** | It is a container for #2, #3 and #5, not a separate functional form. Its logs have arguments Λ²/M² or resonance ratios. |
| 8 | Short-distance EW factor (Sirlin; Marciano–Sirlin) | Sirlin RMP 50 (1978) 573; Marciano–Sirlin PRL 71 (1993) 3629 ([doi](https://doi.org/10.1103/physrevlett.71.3629)); schematic `S_EW = 1 + (2α/π)(1−α_s/4π)ln(M_Z/M_ρ)` in [2108.03279](https://arxiv.org/pdf/2108.03279); Finkemeier [hep-ph/9505434](https://arxiv.org/pdf/hep-ph/9505434); Marciano [hep-ph/0402299](https://ar5iv.arxiv.org/html/hep-ph/0402299) eqs. 9–13 | multiplies a **decay rate or amplitude** (G_F V_ud, f_π), not a mass. The log argument is M_Z/m_ρ and the coefficient is 2α/π for the rate. It is universal, so it cancels in Γ(K_μ2)/Γ(π_μ2), which leaves `1 + (α/π)(C_K − C_π)` with C_π − C_K = 3.0 ± 1.5 | **no** | Wrong observable (a rate, not a mass²). The universal log cancels in the K/π ratio. The leftover (α/π)·ΔC is O(1)×α/π, but it is a decay-constant ratio and has no log of a q-number. |
| 9 | Schwinger α/2π | Schwinger, Phys. Rev. 73 (1948) 416 ([ADS](https://ui.adsabs.harvard.edu/abs/1948PhRv...73..416S/abstract)) | anomalous magnetic moment of a spin-½ point charge; coefficient 1/2; no log | **no** | Wrong spin, wrong observable, coefficient 1/2, no log. (The repo's "Bring–Schwinger" fixed point in the α derivation is a different use of the name.) |
| 10 | q-deformed hadron mass formulas (prior art) | Gavrilik [hep-ph/0103325](https://ar5iv.labs.arxiv.org/html/hep-ph/0103325), [hep-ph/9712411](https://arxiv.org/pdf/hep-ph/9712411): q-analog GMO sum rules with q = e^{iπ/7} (root of unity), "discrete choice instead of fitting"; Klein-Kreisler & Ruiz-Altaba [hep-ph/9612303](https://ar5iv.labs.arxiv.org/html/hep-ph/9612303): q-isospin pion EM splitting | q-numbers in SU(3)-breaking sum rules; an added Coulomb term `E = (4πα/9)/R` | **no** (no α·log(q-number) term) | Klein-Kreisler & Ruiz-Altaba find the π± − π⁰ splitting "impossible" to accommodate naturally with q. Neither paper has a term of the model's shape. Both are relevant **prior art** for "q-integers in meson mass ratios". |

**Literature search for "(α/π)(1 + log …)" as a mass term:** the only hit is #5, in the ChPT subtraction
convention. Rate and amplitude factors such as `(α/π)[ln(M_Z/m) + …]` (#8) and the classic fermion
self-energy `(3α/4π)m[ln(Λ²/m²) + ½]` (searched, not fetched or used) have a "constant + log" shape too. In each
case the coefficients (3/4, 2) and the arguments (scale ratios) differ, and the constant is scheme-dependent.

## 2. q-side findings (preregistered list A–J; all outcomes)

Jet of F in ε = q−1: `1 + ε − (3/2)ε² + (7/3)ε³ − (15/4)ε⁴ + …`.

| id | candidate | outcome |
|---|---|---|
| A | log of a quantum-dimension ratio | **No.** `x = (2q−1)/q` has a zero at q = 1/2, and the [n]_q vanish only at roots of unity. This reproduces repo §7b. |
| B | Li₁ | `log x = Li₁(y)` with `y = (q−1)/(2q−1)` holds exactly, because `(1−y)·x = 1`. It is a tautology: y is not a named corpus or standard object. **Not natural.** |
| C | q-logarithm `L_q(z)=Σzⁿ/[n]` | No exact identity. Unbalanced: `−L(−ℏ)` and `L(ℏ/(1+ℏ))` first differ at ε³, and `L(ℏ)` at ε². Balanced: `−L(−ℏ)` and `L(ℏ/(1+ℏ))` first differ at **ε⁴**, and `L(ℏ)` at ε². That is jet agreement through ε³ only, which the prereg rule does not count. |
| D | dilogarithm jets `Li₂(ℏ)/ℏ`, `(Li₂(ℏ)−Li₂(−ℏ))/2ℏ`, `−Li₂(−ℏ)/ℏ` | Each **differs from F already at ε¹**. (The prereg wrote "1 + (each)", which fails at ε⁰. The comparison was also run without the "1 +", which is the more generous test.) |
| E | Morier-Genoud–Ovsienko q-rationals `q^k[r]_q`, \|a\| ≤ 12, b ≤ 6, q or 1/q, k ∈ [−4,4] | **No hit.** |
| F | Jackson q-log on q^ℤ | `J(qⁿ) = n·ℏ_q` (left-point) or `n(q−1)`. So **ℏ_q is the Jackson log of q**. But `log(1+ℏ)` is the ordinary log of (1 + Jackson log q), a composite and not a Jackson value. **Not natural.** |
| G | Tsallis/Box–Cox `ln_k` | **ℏ_q = ln₂(q) exactly** (the deformed log with index 2). F is then `1 + log(1 + ln₂ q)`, again a composite of two different logs. **Not natural.** |
| H | Mahler measure | `log x = m((2q−1) + t) − m(q + t)` for q > 1, which is just Jensen's formula for linear polynomials. That counts as trivial under the prereg rule. **No non-trivial identity.** |
| I | proper-time interval `∫_{1/e}^{x} dt/t` | It holds exactly (repo theorem `meson_em_schwinger_proper_time_decomp`). Compared with #5, the standard regulated self-energies give a constant of 7/4 (MS̄) or 1 (ChPT), and a log coefficient of 3/4 with a scale-ratio argument. The "1 = one e-fold" reading matches the ChPT constant only by convention, and the endpoint 1+ℏ_q is not a standard cutoff. **Not natural.** |
| J | q-Pochhammer `q^k(a;p)_n`, small search | One hit: `q⁻¹·(2;q)₂ = (1−2)(1−2q)/q = x`. Here a = 2 just restates `2q−1`. **Trivial; not natural.** |

**q-side verdict:** none of the ten preregistered candidates gives F as a natural object. The positive results are
tautologies: B, H and J restate `log((2q−1)/q)`. The composites F and G show that `ℏ_q` itself is a deformed log of q
(Jackson, Tsallis-2). That makes `log(1+ℏ_q)` a "log of (1 + log q)", which no standard q-series has. The nearest
series objects (balanced q-log, C) agree only through ε³.

## 3. Verdict

1. **No standard physics object has the model term's form.** All three electromagnetic objects with the right order
   and a log fail on at least two structural counts. The leading Dashen/DGMLY shift has the wrong sign on the
   ratio and a hadronic scale. The photon-sunset chiral log (#5) cancels its constant in the ratio and leaves
   −(3α/4π)R ln R. The Dashen-violation and LEC terms (#3, #6) have the right sign and flavour, but their
   coefficients are LEC combinations and their scale is (α/π)m_ρ² or (α/π)m_K².
2. **The one structurally consistent identification is #6:** a kaon-specific O(e²p²) LEC-type term proportional to
   e²·m̂ (that is, ∝ (α/π)m_π²) with positive sign, in the Dashen-violating channel. It would need a
   **named premise**, for example *"EM-LEC premise: the Dashen-violating O(e² m̂) counterterm combination of Urech's
   K_i, evaluated in the substrate, equals (α/π)·(1 + log(1 + ℏ_q)) in units of m_π², with the m_s-proportional
   and photon-sunset pieces already absorbed in [3]_q[4]_q."* That premise has a cost. It requires the strong core
   [3]_q[4]_q to be read as a ratio that **already contains** the leading EM shifts (Dashen, the bulk of ε, and the
   sunset logs), because each of these is 20–300× larger than the addend (orientation only). That reading is not
   stated anywhere in the corpus, and the 2026-11-24 adjudication hints at it ("anchored at the charged-pion
   scale"). Without it the addend cannot be called "the EM correction".
3. **Recommendation:** keep the row **Selected**. Rename the addend in prose from "EM term" to *"α-scaled residual
   addend (no identified physical object)"*, or state premise (2) explicitly as a Conjecture. Record #5 as the
   closest-shape lead, with its four mismatches, so it is not later re-proposed as a derivation.

## 4. Prior art the project should add (library or bib; none of these are in `library/` now)

- J. Urech, *Virtual photons in chiral perturbation theory*, Nucl. Phys. B433 (1995) 234, [hep-ph/9405341](https://arxiv.org/abs/hep-ph/9405341).
- J. Bijnens, J. Prades, *Electromagnetic corrections for pions and kaons: masses and polarizabilities*, Nucl. Phys. B490 (1997) 239, [hep-ph/9610360](https://arxiv.org/abs/hep-ph/9610360).
- B. Moussallam, *A sum rule approach to the violation of Dashen's theorem*, Nucl. Phys. B504 (1997) 381, [hep-ph/9701400](https://arxiv.org/abs/hep-ph/9701400).
- J. Bijnens, *Violations of Dashen's theorem*, Phys. Lett. B306 (1993) 343, [hep-ph/9302217](https://arxiv.org/abs/hep-ph/9302217).
- J.F. Donoghue, A.F. Pérez, *The electromagnetic mass differences of pions and kaons*, Phys. Rev. D55 (1997) 7075, [hep-ph/9611331](https://arxiv.org/abs/hep-ph/9611331).
- Das, Guralnik, Mathur, Low, Young, PRL 18 (1967) 759 (cited in-repo, but not in the library).
- BMW (Fodor et al.), PRL 117 (2016) 082001, [1604.07112](https://arxiv.org/abs/1604.07112); MILC (Basak et al.), PRD 99 (2019) 034503, [1807.05556](https://arxiv.org/abs/1807.05556); FLAG 2024, [2411.04268](https://arxiv.org/abs/2411.04268) (RM123 1704.06561 is already in the library).
- Marciano, PRL 93 (2004) 231803, [hep-ph/0402299](https://arxiv.org/abs/hep-ph/0402299) (the K/π radiative factor; the universal Sirlin log cancels).
- q-hadron prior art: Gavrilik, [hep-ph/9712411](https://arxiv.org/abs/hep-ph/9712411) and [hep-ph/0103325](https://arxiv.org/abs/hep-ph/0103325); Klein-Kreisler & Ruiz-Altaba, [hep-ph/9612303](https://arxiv.org/abs/hep-ph/9612303). Gavrilik and Klein-Kreisler are named in the corpus (grep hits), so check that these specific papers are cited at the meson row.
- Morier-Genoud & Ovsienko q-rationals (test E) and the Jackson q-log (test F) are math background for the negative results. Cite them only if the negatives are formalized.

## 5. Limits of this report

- FLAG 2024's ε value was not extracted (the fetches did not reach that section). The full O(e²m_q) mass
  formulas from Urech's Appendix B were not reached either (ar5iv truncated, and direct arxiv.org downloads are blocked
  by the network policy). The sunset structure in #5 instead rests on MILC eq. 20 and on this report's own symbolic
  re-derivation (`sunset.py`: `M²(3/ε + 3ln(4πμ²/M²) − 3γ + 7)/(16π²)`, sign fixed by Feynman-gauge vertex counting).
- The c = 1 constant in the ChPT convention is inferred from MS̄ c = 7/4 minus the 3/ε̄ coefficient times the
  GL extra "+1", and it agrees with MILC's "−4". This is a convention, not physics.
