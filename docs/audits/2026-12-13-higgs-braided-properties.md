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

## Second doublet: Furey octonion justification and the mirror-odd neutral (owner 21:46Z)

**Literature first.**
- Held: Furey 1611.09182 (thesis), Furey EPJC 78 (2018) 375, Dubois-Violette–Todorov 1806.09450. They give one SM doublet inside the SU(5) `5`, and they do not derive a second doublet.
- Not held, found by search: Furey–Hughes, "Division algebraic symmetry breaking", arXiv:2210.10126 (PLB 2022). There the Higgs of the left-right symmetric stage comes from quaternionic triality tri(ℍ) as a left-right *bidoublet*, which "reduces to the familiar standard model Higgs" when su(2)_R breaks.
- Standard fact (e.g. the left-right symmetric model literature, and the 2HDM review Branco et al., Phys. Rept. 516 (2012) 1): a complex bidoublet `Φ ∈ V_L ⊗ V_R*` has 8 real components, i.e. two SM doublets. A single doublet is the quaternionic (real) 2×2 form `Φ = σ·1 + i π^a τ^a` with 4 real components. The extra 4 are `i·1` (CP-odd A), and the real `τ^a` directions (charged H± and a second CP-even H).
- Woronowicz (Commun. Math. Phys. 111 (1987) 613): the modular (Nakayama) automorphism of a compact quantum group satisfies `ν(x)* = ν⁻¹(x*)`, so it is not a *-automorphism for real q.

**Reading to test.** The octonionic route supplies the second doublet as "drop the reality condition on End(V)". In the braided language the reality condition is the mirror, and the substitute for `i` is the mirror-odd scalar `h = q − q⁻¹`: on the unit circle `q = e^{iθ}` it is literally `h = 2i sin θ`. So the candidate CP-odd neutral A is the direction `h·1`.

**Preregistered (before any Lean):**
- D1. `h·1` is ν-fixed (neutral, charge 0) and its counit value is `τ(h·1) = q² − q⁻²`. This value is odd under the mirror `q ↔ q⁻¹`, whereas `τ(1) = [2]` is even.
- D2. `(h·1)² = (d² − 4)·1`: the odd direction squares to a mirror-even multiple of the unit, the way `i² = −1` does. Equality with `−1` would need `d² = 3`, i.e. `q` a primitive 12th root of unity. That is not a property of the generic case.
- D3, negative expectation. ν does not preserve the paired condition `c = −λ·b̄` linking the two charged entries unless `q² = (q̄⁻¹)²`. That holds on the unit circle and fails for real `q` with `q⁴ ≠ 1`. If confirmed, ν alone does not force a second doublet; it is the known modular non-*-compatibility, not new structure.

**Results** (`QOU/StandardModel/SecondDoubletOddDirection.lean`, sorry-free, standard axioms):
- D1 confirmed: `odd_fixed`, `odd_counit` (τ(h·1) = q² − q⁻²), `odd_counit_mirror` (sign flips under q ↔ q⁻¹), `unit_counit_mirror` ([2] does not flip).
- D2 confirmed: `odd_sq`, (h·1)² = (d² − 4)·1.
- D3 confirmed (negative, as expected): `paired_preserved_iff`, `paired_not_preserved_real`, `paired_preserved_circle`. For real q the twist does not preserve the pairing of the charged entries; on the unit circle it does. This is Woronowicz's ν(x)* = ν⁻¹(x*), not a new constraint.

**Reading.**
- A mirror-odd neutral direction exists, is twist-fixed, and squares to a mirror-even multiple of the unit: the right slot for a CP-odd A.
- So a second doublet is *consistent* with the braided structure, and Furey–Hughes's bidoublet gives a reason for one: drop the reality condition.
- But nothing in End(V) *forces* it. The second doublet stays a premise (an identification with an owner card), not a derivation.
- Scope (a): this concerns this construction only; the octonionic triality route itself is not formalised here.

## Particle identifications where lacking: the B (hypercharge) slot and Z/γ mixing (preregistered)

Gap: in End(V) = V ⊗ V* the adjoint pieces carry W⁺, W³, W⁻ (charges +1, 0, −1), but no block identifies the hypercharge boson B. The categorical Weinberg block reads B on σ⁸, and it fails (cot θ = q⁻⁴). Classical fact: gl(2) = u(1) ⊕ su(2), and the electroweak group is U(2) = (SU(2) × U(1))/ℤ₂, with the u(1) the trace part. Literature: textbook U(2) electroweak; with one coupling for both factors the tree angle is sin²θ_W = 1/2.

**Candidate identification.** B ↔ the unit (trace) direction 1; W³ ↔ the counit-traceless neutral n = diag(q⁻¹, −q). The photon is the charge-0 element that fixes the vacuum component. Its idempotent is diag(1,0) or diag(0,1), depending on which component carries the vev.

**Preregistered:**
- M1. Under the Frobenius pairing ⟨x,y⟩ = τ(xy): ⟨1,n⟩ = 0, and ⟨1,1⟩ = ⟨n,n⟩ = [2].
- M2. [2]·diag(1,0) = q·1 + n and [2]·diag(0,1) = q⁻¹·1 − n.
- M3. The tree mixing angle read off M1–M2 is tan θ = 1/q or q, giving sin²θ = 1/(1+q²) or q²/(1+q²), swapped by the mirror. Expected: about 0.45 or 0.55 at q₀, against 0.231. Expected to fail as a low-energy value; at q = 1 it is the classical equal-coupling 1/2.

**Results** (`QOU/StandardModel/EWNeutralMixing.lean`, sorry-free):
- M1 confirmed: `pair_unit_neutral` (the two directions are orthogonal), plus `pair_unit_unit` and `pair_neutral_neutral` (both have norm [2]).
- M2 confirmed: `photon_upper`, `photon_lower`.
- M3, as expected, fails as a low-energy angle: sin²θ = 1/(1+q₀²) = 0.4480 or q₀²/(1+q₀²) = 0.5520, against 0.231.

**Reading.**
- The identification B = unit, W³ = n, γ = vacuum-fixing idempotent is consistent and natural; it is the q-form of U(2).
- With one pairing for both factors it gives the equal-coupling angle, deformed by q. The measured angle therefore needs a separate hypercharge normalisation, a second coupling.
- That normalisation is a named choice, not derived. The mirror swaps the two vev orientations, so which component carries the vev is a mirror choice.
- Scope (a), this construction only.

## Δρ push: can doublet splitting close the 170 ppm?

**Literature.** For a scalar doublet with split masses, the one-loop contribution is Δρ = (G_F / 8√2π²) F(m₁², m₂²), where F(x, y) = (x+y)/2 − xy/(x−y)·ln(x/y). This is the Veltman formula; the 2HDM form is due to Grimus, Lavoura, Ogreid and Osland (2008). The sign is fixed by convexity, F ≥ 0. Since m_W/m_Z = cos θ·√ρ, we have δ ln(m_Z/m_W) = −δρ/2.

**Preregistered test.**
- Sign: the model's ratio is 170.3 ppm *high*, so a closing source needs δρ > 0. Doublet splitting has the right sign.
- Size: the required δρ is 3.41e-4.

**Result (mpmath, 30 digits).**
- The required splitting function is F = 3260.7 GeV².
- That needs an H± versus A/H splitting of Δm = 70.09, 69.98 and 69.95 GeV at base masses 200, 400 and 800 GeV.
- The required splitting is close to independent of the overall mass scale.

**Reading (scope a).**
- A second doublet can absorb the gap with a splitting of about 70 GeV.
- Nothing in the model fixes that splitting. Choosing Δm to hit the measured ratio is a fit, so it is not used.
- The gap is also 1.02σ against PDG 2024, 0.7σ against ATLAS and 0.5σ against CMS. It is therefore not yet evidence of a missing term.
- The useful outcome is a target for a derived splitting. If the second doublet is adopted and its mass ratios ever come from traces, the test is whether they give Δm ≈ 70 GeV. That is a prediction, not a fit.

## Correction: what Furey–Hughes actually supply (read in full, 2026-12-13)

**What I claimed earlier.** In the second-doublet section above, in the thread, and in the owner card, I wrote that Furey–Hughes (arXiv 2210.10126) give two SM doublets: a left-right bidoublet from quaternionic triality, "dropping the reality condition".

**What the paper says.** It is now held in full in `library/furey-hughes-2022-plb-831-137186/` (CC BY 4.0).
- §3.2 recasts the SM Higgs as **one quaternion** h. Eq. (19) gives h in terms of φ⁰ and φ⁺, which is real dimension 4, so exactly one complex doublet.
- Under tri(H) = su(2)_L ⊕ su(2)_R ⊕ su(2)_spin, this h transforms as a (2,2,1) bidoublet.
- The su(2)_R is the **custodial** symmetry. It is restored when the isospin-pair Yukawas are set equal (f = b, g = d, §3.3). Breaking it gives the SM (2,1,1) doublet.
- The fermions are taken in ℂ⊗ℍ, but the Higgs stays in ℍ. The paper never complexifies h.

**So the earlier claim was wrong.** Furey–Hughes supply a custodial bidoublet made of **one** doublet, not a second doublet.

**What still holds.**
- The Lean result is unaffected. A = h·1 is a twist-fixed, mirror-odd direction (`SecondDoubletOddDirection.lean`).
- The owner's choice to adopt a second doublet as a Reading is unaffected as a choice. Only its cited reason changes.
- The nearest reason the paper suggests is ours, not theirs: put h in ℂ⊗ℍ, as the paper already does for the fermions. That gives 8 real components, which is two doublets. It is an analogy, not a result of the paper.

**What may be contaminated.** These statements of the claim need fixing:
- the second-doublet section above;
- the owner-rulings row of 2026-12-13 22:00Z (corrected in the same commit);
- the messages sent to the SM-36 and N-table threads (corrected by message);
- my thread replies.

**A side finding for the Δρ work.**
- In Furey–Hughes, custodial breaking is exactly unequal isospin Yukawas, f ≠ b. That is the source of the SM's Δρ_top.
- This fits the Δρ section above: the model's ([2]/2)² dressing is custodial-blind, so it cannot play the role of Δρ.
