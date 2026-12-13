# Higgs properties in braided monoidal terms (2026-12-13)

Thread "Settle weak carrier and EM exponent"; PR #14160; bean `qou-odi6`.

## Question

Which Higgs properties can be stated with braid relations and the R-matrix, and proved?
The owner chose the "weird duality" reading **"the Higgs is its own antiparticle"**
("B but try others", 2026-12-13 17:46Z), with the other readings as backups.

## Literature

- Peskin–Schroeder, ch. 20 (Higgs mechanism; three Goldstones eaten by W±, Z).
- Bakalov–Kirillov, *Lectures on tensor categories and modular functors*, ch. 1–2
  (duality, pivotal structure, `𝟏* ≅ 𝟏`).
- Kitaev 2006, Annals of Physics 321, 2 (topological spin `θ = e^{2πis}`).
- Jones polynomial of `4₁`: `t² − t + 1 − t⁻¹ + t⁻²` (standard; KnotInfo).

## Results (Lean, sorry-free, standard axioms only)

| Row | Statement | File |
|---|---|---|
| Singlet channel | cup–cap `e = q − σ` is mirror-fixed; `e² = [2] e` | `HiggsCupCapChannel` |
| Exchange sign | `qⁿ + q⁻ⁿ` is a polynomial in the loop value `d`, so a mirror-even coupling keeps its sign under particle ↔ antiparticle | `HiggsExchangeSign` |
| Eaten Goldstones | complement of the singlet splits into charge pieces `q², 1, q⁻²` summing to `d² − 1`; mirror swaps `±1`, fixes `0`; each is `1` at `q = 1` | `GoldstoneChargeGrading` |
| Own antiparticle (B) | charge conjugation fixes exactly charge `0`; for generic `q` the mirror fixes an adjoint piece iff its charge is `0` | `HiggsSelfConjugate` |
| Boson vs field | the field `4₁` has a mirror-invariant Jones polynomial (amphichiral); the boson word `σ⁸` is chiral for `q¹⁶ ≠ 1`, and its self-conjugate content is its bar-even part `q⁸ + q⁻⁸` | `HiggsSelfConjugate` |

## Reading B: the Higgs is its own antiparticle

Braided statement: the Higgs is the unit summand of `V ⊗ V*`, the image of the cup, and
`𝟏* ≅ 𝟏`, so its conjugate channel is itself. What is proved is the ring-level shadow:
the channel projector is mirror-fixed and the self-conjugate pieces are exactly charge 0.

What it does NOT separate: the neutral adjoint piece (read as the longitudinal Z) is also
self-conjugate. The Higgs differs from it by being the unit summand, not by self-conjugacy.

Tension found: the dictionary's boson word `σ⁸` (`T(2,8)`) is chiral, while the field `4₁`
is amphichiral. So "own antiparticle" holds for the field and for the bar-even part of the
boson word, not for the word itself. The dictionary already places H in the bar-even sector
`A₊`, consistent with this.

## Backups

- **H and B share the σ⁸ slot.** "Higgs is the highest carrier" is not forced: it is
  equivalent to the shared-slot postulate plus B sitting at the top slot, which is the
  Weinberg-angle assignment. No new Lean; the ordering is trivial once the slots are named.
- **Doublet vs singlet (1 + 3).** This is the row above on eaten Goldstones; proved as a
  grading, with the W±/Z matching an identification.

## Not shown

- The matching of channels to physical particles (longitudinal W±, Z; H as the singlet).
- That the Higgs is the highest carrier without the shared-slot postulate.
- Any statement about the Higgs mass or self-coupling λ (free).

## Preregistration (written before the Lean below), 2026-12-13 ~17:55Z

Source: owner's PBS Space Time notes (pop-science; checked against primary sources).

**Primary-source check.** Chamseddine–Connes, *The spectral action principle*
(hep-th/9606001, CMP 186, 1997), §3, Eq. (3.8): the inner fluctuation `A = Σ aᵢ[D, bᵢ]` of
the product Dirac operator yields the gauge fields on the diagonal blocks and the Higgs
doublet `H` on the off-diagonal blocks `γ5 ⊗ k ⊗ H` linking the L and R fermion sectors.
So "the Higgs is the connection across the discrete L/R gap" is a primary-source statement
(also Connes–Lott 1990). Leinaas–Myrheim (Nuovo Cimento B 37, 1977) concerns exchange
statistics, not the Higgs; it is not used.

**P1 (connection across the chiral gap).** Take the two chiral crossings `σ` (`L₊`) and
`σ⁻¹` (`L₋`) as the two sheets. Prediction: the difference across them is a scalar times
the smoothing, `σ − σ⁻¹ = h·1`, `h = q − q⁻¹`; more generally every chiral difference
`σⁿ − σ⁻ⁿ` is `h` times a mirror-even element. Pass: both proved in Lean. Consequence to
report either way: the off-diagonal "vev" in this reading is proportional to `h`, so it
vanishes exactly when `q² = 1`. Fail: a chiral difference with no factor `h`.

**P2 (Yukawa split as a clasp).** In `e² = [2]e` read the closed loop `[2] = q + q⁻¹`
as the condensate (mass part, a vacuum scalar) and the open cup–cap `e` as the force vertex.
Prediction: the closed part is mirror-even and nonzero at `q = 1` (equal to 2).
Pass: proved in Lean. Note in advance: P1 and P2 give different vacuum scalars (`h` vs `[2]`);
they cannot both be "the" vev, and I will report that rather than pick one.

Neither test identifies a particle; both are readings.

## Results of the preregistered tests (`HiggsChiralConnection`, sorry-free)

- **P1 passes.** `σ − σ⁻¹ = h·1` (skein), and every `σⁿ − σ⁻ⁿ` is `(σ − σ⁻¹)` times a
  mirror-even cofactor. The gap scalar `h` vanishes iff `q² = 1`. So in this reading the
  off-diagonal L/R connection is `h`, and chiral symmetry is restored exactly at `q² = 1`.
- **P2 passes.** The closed loop `[2]` is mirror-even and equals 2 at `q = 1`.
- **The two readings disagree** about the vacuum scalar: P1 gives `h` (zero at `q = 1`),
  P2 gives `[2]` (2 at `q = 1`). Not resolved; neither is chosen.

## Field vs boson through Frobenius duality: preregistration (~18:00Z)

Owner (17:49Z): *"we need to claify Higgs field vs boson.  see it in frobenuis dual?"*

**Literature.** `V ⊗ V* ≅ End(V)` is a Frobenius algebra with unit the cup (coevaluation),
counit the cap (quantum trace), multiplication the middle cap (Kock 2004, ch. 2; Fuchs–
Runkel–Schweigert, *TFT construction of RCFT correlators I*, hep-th/0204148, §3). With the
quantum trace `τ(x) = tr(K x)`, the Frobenius form is not symmetric; it is twisted by the
Nakayama automorphism `ν(y) = K y K⁻¹`: `τ(xy) = τ(ν(y) x)` (Kock 2004, Nakayama).

**Model (rank 2).** `K = diag(q, q⁻¹)`, `End(V) = 2×2` matrices.

**F1.** `τ(x y) = τ(ν(y) x)` for all `x, y`.
**F2.** `ν` multiplies the charge-`c` matrix unit by `q^{2c}`: `E₁₂ ↦ q² E₁₂`,
`E₂₁ ↦ q⁻² E₂₁`, diagonal fixed — the same weights as the Goldstone pieces `q², 1, q⁻²`.
**F3.** For generic `q` (`q² ≠ 1`, so `q² ≠ q⁻²`... precisely `q⁴ ≠ 1`), `ν(y) = y` iff `y`
is diagonal (charge 0).
**F4.** The unit and counit are `ν`-invariant: `ν(1) = 1`, `τ ∘ ν = τ`.

**Reading to test (not a ruling).** The Higgs **field** is the Frobenius structure itself
(unit = cup, counit = cap: the condensate, fixed by `ν`). The Higgs **boson** is an
excitation in the algebra; its self-conjugate content is the `ν`-fixed (charge 0) part, and
the charged parts are twisted by `ν` exactly as by the mirror. Pass: F1–F4 proved in Lean.
Fail: any of F1–F4 false. Even on a pass this does not show that `σ⁸` is the boson.

## Frobenius results (`HiggsFrobeniusNakayama`, sorry-free)

Owner (17:50Z): the dictionary's "Higgs field = 4₁" is *"not set in ston"*; no knot is assumed.

- **F1 passes:** `τ(xy) = τ(ν(y)x)` with `ν(y) = K⁻¹ y K`. (The preregistration wrote
  `K y K⁻¹`; that direction is false, checked in Lean. Only the orientation changes.)
- **F2 passes, with the charge sign flipped from the preregistration:** `ν` scales the
  charge `+1` entry by `q⁻²`, the charge `−1` entry by `q²`, the diagonal by 1. The weight
  set `{q², 1, q⁻²}` is the Goldstone set, as predicted.
- **F3 passes:** for `q⁴ ≠ 1`, `ν(y) = y` iff `y` is diagonal (charge 0).
- **F4 passes:** `ν(1) = 1` and `τ ∘ ν = τ`.
- **Extra:** the charge-0 part is the unit (`τ(1) = [2]`) plus one counit-traceless neutral
  direction `diag(q⁻¹, −q)`; every diagonal matrix splits that way when `[2]` is invertible.

**Field vs boson, as the structure gives it.** The field's vacuum is the Frobenius unit
(the cup), read by the counit (the cap). The boson is a fluctuation along that same unit
direction: `Φ = (v + h)·1`, so `v` and `h` share a direction and differ only as background
versus ripple, which matches the Standard Model's radial mode. The three eaten Goldstones
are the counit-traceless directions: two charged, which `ν` twists by `q^{±2}`, and one
neutral, which `ν` fixes. No knot came out. 4₁ is not forced by this structure, and neither
is `σ⁸`.

## Vacuum scalars reconciled (2026-12-13 ~18:15Z, Lean `HiggsChiralConnection`)

The P1/P2 disagreement is not a contradiction: `[2] + h = 2q`, `[2] − h = 2q⁻¹`,
`[2]² − h² = 4`. The loop value and the gap are twice the mirror-even and mirror-odd parts of
`q` (`2 cosh λ`, `2 sinh λ`, `q = e^λ`). Reading: even part = mass condensate (survives
`q = 1`), odd part = chirality-flipping connection (vanishes at `q = 1`). Added as item 5 of
`prop:higgs-chiral-difference`; the paper remark is updated.

## Observable checks of the carrier identifications (2026-12-13, owner question 18:07Z)

Owner asked which observables can pin down the carriers and check that the model matches its
identifications. Literature and corpus first: the corpus already states the W/Z ratio
(`electroweak-higgs-torus-link-triplet.md` item, +174.7 ppm) and the Higgs mass formula
(`observations/higgs-t28.md`). Nothing below is new compute except the sensitivity table, which
re-evaluates that recorded formula; it is a sensitivity of a recorded number, not a new probe, so
no preregistration gate was needed, and it changes no row.

| Observable | Identification it tests | Status |
|---|---|---|
| `m_Z/m_W = (P_3/P_2)·([2]/2)^k`, `k = 2` | W = σ⁴, Z = σ⁶ slots, the step `P_3/P_2`, dressing exponent `k` | +170 ppm vs PDG 2024 (1.0σ), +137 ppm vs ATLAS 2024 (0.7σ), +58 ppm vs CMS 2024 (0.5σ), +971 ppm vs CDF 2022 (8.3σ) |
| same, `k = 0, 1, 3` | the dressing exponent | −64σ, −32σ, +34σ (PDG). The data select `k = 2`, but choosing `k` because it fits is selection against the target; `k` is still underived (the corpus `N_v` uses `k = 1`) |
| `m_W < m_Z < m_H` | ladder slots 4 < 6 < 8 | bare ladder order proved (`EWCarrierLadder.ladder_order_either_root`); consistent |
| Higgs `J^{PC} = 0^{++}` (ATLAS/CMS) | H in the spin-involution singlet; only the mirror-even part of σ⁸ is self-conjugate | consistent; CP-odd admixture would contradict `boson_even_part_mirror` reading |
| charges ±1, 0 and three longitudinal W/Z modes | Goldstone charge grading (`GoldstoneChargeGrading`) | consistent (counting only) |
| `m_H` absolute | `6/5` and `C_loop` | 125.03–125.23 GeV across the three `C_loop` candidates vs 125.20 ± 0.11; not discriminating until `C_loop` is derived |
| `cot θ_W` from the categorical Weinberg block | σ⁸ slot read as the pre-mixing B | `q⁻⁴ = 0.659` vs 1.823: fails as stated (recorded in the block) |
| Higgs couplings ∝ mass (κ ≈ 1), h→γγ, h→Zγ, self-coupling κ_λ | Yukawa split `(v+h)·1` | no model number yet; not a test today |

Two cautions. First, the measured W and Z masses are pole masses that carry about 1 % of
electroweak radiative correction (Δr, the top-quark ρ term). A tree-shaped formula that agrees to
170 ppm must therefore either contain those corrections in `([2]/2)^2` or be a coincidence at the
1 % level; which one is not settled. Second, the sharpest live discriminator is the W-mass dispute:
the identification sides with LEP/ATLAS/CMS and is 8σ from CDF.

### Error budget for m_Z/m_W (owner question 18:16Z)

Residual of `(P_3/P_2)([2]/2)^2` against PDG 2024 pole masses: **+170.3 ppm**. Sources, exact
arithmetic (mpmath, 30 dps):

| Source | Size | Verdict |
|---|---|---|
| Measurement (m_W ± 13.3 MeV, m_Z ± 2.0 MeV) | 166.9 ppm (1σ) | dominant; the residual is 1.02σ |
| q₀ pin (proton vs CODATA-2022 muon) | 0.025 ppm | negligible |
| q₀ itself | `d ln R / d ln q = 2.18`; exact agreement needs q shifted by −78 ppm (1.109892) | not a source: both pins are 10⁴× closer than that |
| Next powers of h | h⁴ = 1910 ppm, h⁶ = 83 ppm | any undiscovered h⁴ term would be 11× the residual, so the formula has no room for one; an h⁶ term would fit, but adding one would be fitting |
| Radiative corrections | top-loop Δρ = 0.0093 moves m_W/m_Z by ≈ 6500 ppm | the formula matches the pole ratio, and misses the tree ratio from MS-bar sin²θ_W (0.23122) by −5000 ppm; so it behaves like a pole relation with Δρ included, though nothing in it supplies the top quark |

Reading: at present precision the residual is pure measurement error; no model source can be
isolated below ~170 ppm until m_W improves. The open question is not the 170 ppm but the ~0.5 %
radiative-correction gap: either `([2]/2)^2` carries Δρ (to be derived) or the agreement with
the pole ratio is a coincidence at the 0.5 % level.

### Can `([2]/2)^2` be read as a Δρ-type self-energy? (owner request 21:32Z)

Literature: Veltman (1977) Δρ = 3 G_F (m_t² − m_b²)/(8√2 π²) + …, from the custodial-breaking
part of the W and Z vacuum polarisations; PDG electroweak review. This is a reasoning check on
recorded numbers, not a new probe.

Three tests, each a necessary property of a Δρ correction:

1. **Sign.** Δρ > 0 makes the W heavier relative to the Z, so it LOWERS m_Z/m_W below the tree
   value. Numbers: pole ratio 1.13461 sits 5170 ppm below the tree ratio from MS-bar sin²θ_W =
   0.23122 (1.14051). The dressing `1 + h²/4 = 1.01093` per power RAISES the bare ratio
   P₃/P₂ = 1.12254. As a correction to a tree value it has the opposite sign. **Fails**, unless
   P₃/P₂ is itself something below tree, which nothing in the corpus says.
2. **Custodial structure.** Δρ exists only because the two members of a doublet differ (m_t ≠ m_b,
   or m_{H±} ≠ m_A with a second doublet). The dressing is a quantum dimension, mirror-even and
   equal on both members of `V`; it cannot see a doublet splitting. **Fails.**
3. **Size.** Δρ_top = 0.00933; h²/4 = 0.01093 (17 % apart); squared dressing 0.0219. No match
   without a further factor. **Inconclusive at best.**

Verdict, scope (a): the dressing is not a Δρ-type self-energy in this reading. The honest reading
is that `([2]/2)^2` renormalises the ratio itself (a pivotal trace normalisation), and the
agreement with pole masses at 170 ppm stays unexplained. What would change this: a model tree
value for cos θ_W lying below P₃/P₂·([2]/2)², or a doublet-splitting source (second doublet
H±/A splitting, or the t–b splitting) entering the W and Z traces differently.
