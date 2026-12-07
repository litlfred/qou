# Q_β ε: can label B be derived as the decay channel? (No; the model's own n ↔ p flip gives other numbers)

Date 2026-12-03. Beans `qou-8t9i`, `qou-99qc` (stays open). Owner choice on the y₃ route card:
"Derive label B as the decay channel".
Lean: `QOU/Confinement/QBetaLabelBDecayChannel.lean` (sorry-free; lean-direct exit 0 with
`-DautoImplicit=false -s 65536`; `#print axioms` = propext, Classical.choice, Quot.sound).
Probe: `computations/qbeta/qbeta_y3_label_b_decay_channel_probe.py` (13/13; every Lean identity
re-derived in exact sympy arithmetic).

## 1. Preregistration (copied verbatim from `/mnt/project-files/y3-routes/label-b-preregistration.md`)

Obligations: O1 ε(Δ) is the J₄-eigenline round trip through a strand-4 vertex. O2 the value does
not depend on which strand-4 letter carries it. O3 the (3) ↔ (2,1) multiplicity flip is n ↔ p.
Expectations: E1 O2 holds on Hecke letters only, not on the weak vertex. E2 O3 cannot hold inside
H₄. E3 O1 goes into a conjecture class. No CODATA value in Lean. **All three held.**

## 2. Literature and corpus first

* The corpus already states that the J₄ label is three-strand isospin 3/2 vs 1/2, not T³
  (`FlavourDoubletFourStrands` scoping note; `GammaGammaFourStrandFlavour`, PR #7975: Hecke
  elements commute with U_q(sl₂) and cannot change T³). That is a Schur–Weyl argument, not a
  computation in a model that has an n ↔ p label.
* The model that has one is `NeutronFourStrand` (choice C-lep): four strands, the fourth the lepton,
  T³_total = 0 block, sectors N = n⊗ν and P = p⊗e, and σ₃ is the only letter that maps N ↔ P.
  This audit computes there. Standard background: Jimbo Ř on V⊗V, Hecke at generic q
  (Humphreys 1990 §7.4).

## 3. Results

| obligation | outcome | Lean |
|---|---|---|
| O2 vertex independence | **fails for the weak vertex.** σ₃, σ₃⁻¹ and the γγ vertex give cJ/2 (corpus). The weak vertex weakAt σ₃ = diag(q⁻¹, −q⁻¹, q⁻¹) gives 4(q⁴+1)/(q⁴+q²+1)², i.e. cJ/2 · (2/(q²+1))². | `weakAt_s3`, `roundTrip_B_weak`, `roundTrip_B_weak_ratio` |
| O3 J₄ flip = n ↔ p | **negative, proved in the lepton-strand model.** J₄ has a non-zero N → P block, so the N/P projector does not commute with J₄ (q² ≠ 1). | `J4_NP_block`, `PN_J4_not_comm` |
| the model's own n ↔ p round trip | (3) sector of the three quarks: (q²+1)/(q⁴+q²+1), the share of the symmetric neutron whose third quark is d. Same through σ₃⁻¹. Not cJ/2. | `eN_idem`, `eN_trace`, `B1_eN`, `B2_eN`, `npRoundTrip_sym`, `npRoundTrip_sym_inv`, `npRoundTrip_sym_ne_cJ` |
| O1 ε is a round trip | not forced. Class `LabelBDecayChannel`; conditional theorem `y3_of_labelB` gives y₃ = cJ/2. No instance. | `LabelBDecayChannel`, `y3_of_labelB` |

## 4. Numbers (comparison only; reading, not evidence)

Q_β = (h[2]/2)·y₃·E₀ against CODATA 0.78233341 MeV, proton pin.

| y₃ reading | value | order-zero E₀ | tower E₀ |
|---|---|---|---|
| y_D (ruled, Markov z_D) | 0.505404 | −43.16 % | −42.59 % |
| cJ/2 (label B, bare letter) | 0.892057 | +0.33 % | +1.32 % |
| label B through the weak vertex | 0.716216 | −19.45 % | −18.65 % |
| n ↔ p round trip, (3) sector | 0.595213 | −33.06 % | −32.39 % |
| n ↔ p round trip, (2,1) sector | 0.702393 | −21.00 % | −20.22 % |
| n ↔ p round trip, whole N | 2/3 | −25.02 % | −24.28 % |

Every reading the model forces (the n ↔ p flip it actually has, or label B through the weak
vertex the decay is supposed to use) misses by 19 % to 43 %. Only the bare-letter label-B value
lands near, and it is the one whose channel is not n ↔ p. Picking it for that reason would be
selection against the target.

## 5. Status

* **Derived (Lean):** O2 fails on the weak vertex; O3 is negative in C-lep; the n ↔ p round trips.
* **Conditional:** y₃ = cJ/2 under `LabelBDecayChannel` (identification not derived).
* **Not derived:** y₃. `qou-99qc` stays open. Nothing wired.

## 6. Follow-up: the 9-strand blind expectation (owner choice, same day)

Bean `qou-8t9i` asked for `φ_eff(x) = tr₉(x·C)/tr₉(C)` but had no coupler `C`. The corpus now has
one, the β-decay folding word `betaFinalFold` read out as `V₀³V₃²V₄` (PR #11081). It is fixed by
the corpus, not chosen. The literature step is the Ocneanu trace's multiplicativity on a split
pair of subalgebras (Jones 1987, from the Markov property; cited, not re-proved). The lepton part
`V₃²V₄` uses only `σ₃, σ₄, σ₅`, so it cancels and `φ(x) = τ(x·V³)/τ(V³)` on `H₃`.

Lean `QOU/Confinement/QBetaNineStrandBlindExpectation.lean` (sorry-free, lean-direct exit 0,
axioms propext / Classical.choice / Quot.sound):

* `V_eq`: the chiral vertex is `1` on the trivial and sign blocks.
* `tau_deltaS_mul_V3`: for every block-weighted trace, `τ(Δ_S·V³) = τ(Δ_S)`.
* `tau_V3`, `c21_eq`: `τ(V³) = y₃ + y₁₁₁ + y₂₁·c₂₁`, `c₂₁ = −(q⁴−q²+1)(q⁸−2q⁶−2q²+1)/q⁶`.
* `blind_y3`: the induced `y₃` satisfies `y_eff·τ(V³) = y₃ − y₁₁₁`.

Probe `computations/qbeta/qbeta_y3_nine_strand_blind_expectation_probe.py` (4/4): at the ruled
weights `τ_D(V³) = 0.998562`, so `y_eff = 0.506132` and `Q_β` is −43.08 % (order zero) / −42.51 %
(tower). The coupler moves `y₃` by +0.14 %. With the augmentation weights `y_eff = 1`
(+12.47 %). **Scope (a): the corpus β word, used as a coupler, does not supply the ×1.76.** To
reach 0.889 from `y_D` it would need `τ(V³) ≈ 0.568`; it is 0.9986.

## 7. Preregistered corpus couplers K1–K4 (2026-12-03, recommended card option)

List fixed before computing: `/mnt/project-files/y3-routes/coupler-preregistration.md`. Functional
`φ_C(x) = τ_D(x·C)/τ_D(C)`, `y₃_eff = φ_C(Δ_S)/(−h[2]/2)`. Probe
`computations/qbeta/qbeta_y3_corpus_coupler_probe.py` (4/4, exact sympy; mpmath comparison).

| coupler | `y₃_eff` | closed form | `Q_β` order-zero / tower |
|---|---|---|---|
| K1 photon `1 + φ₀σ₁ + φ₁σ₂ + φ₀₁·σ₁σ₂⁻¹` | depends on `φ₀+φ₁`, `φ₀₁` | `y_D` at `φ = 0` | free: not a prediction |
| K2 electron `σ₁σ₂σ₁` | 0.644141 | `(q⁶+q⁴+q²−1)/((q²+1)(q⁴+1))` | −27.55 % / −26.84 % |
| K3 nuc11_interleaved, p | 1.330911 | degree-20 rational | +49.69 % / +51.17 % |
| K3 nuc11_interleaved, n | 1.493172 | degree-16 rational | +67.94 % / +69.60 % |
| K4 `V = σ₁σ₂⁻¹` | 2.043706 | `(q⁴+1)/q²` | +129.86 % / +132.14 % |

Every fixed coupler misses by more than 25 %. K3 and K4 give `y₃_eff > 1`, which no positive
normalised trace allows (`QBetaChiralityMarkovGap`), so those functionals are not positive. K1 has
free photon amplitudes; a choice of `φ` that reaches 0.889 would be selection against the target and
is not made. Scope (a) negative for the fixed list. y₃ stays open (`qou-8t9i`, `qou-99qc`).

## 8. Functionals built from the ruled weak vertex W1–W5 (2026-12-03, reading)

Preregistered: `/mnt/project-files/y3-routes/weak-vertex-preregistration.md`. Weak vertex
`W_L = q⁻¹J`, `W_R = qJ`, `J = (σ + σ⁻¹)/[2]` (owner ruling 2026-11-15; `OneSidedWeakVertex.lean`).
Literature: Jones 1987 (Ocneanu trace); Webster–Williamson, *The geometry of Markov traces*
(arXiv:0911.4494, held). A density functional `x ↦ τ(x·C)/τ(C)` is not a Markov trace, and no
held source fixes a weak-vertex density. Probe `computations/qbeta/qbeta_y3_weak_vertex_functional_probe.py` (5/5).

| id | functional | `y₃_eff` | closed form | `Q_β` order-zero / tower |
|---|---|---|---|---|
| W1 / W2 | density `J(σ₁)` or `J(σ₂)` | 1.242009 | `(q⁸+2q⁶+4q⁴+2q²+1)/((q²+1)²(q⁴+1))` | +39.69 % / +41.07 % |
| W3 | density `J(σ₁)J(σ₂)` | 1.978614 | `1/y_D` exactly | +122.5 % |
| W4 | substitute `σᵢ → W_L(σᵢ)` | 0.348897 | `−(q⁶−q⁴−q²−3)/(q²+1)³` | −60.76 % / −60.37 % |
| W5 | substitute `σᵢ → W_R(σᵢ)` | 0.453984 | `(q⁶−q⁴+3q²+1)/(q²+1)³` | −48.94 % / −48.43 % |

Densities are scalar-invariant, so the L/R choice of the weak vertex does not matter for W1–W3;
it does for the substitutions W4/W5, which bracket the ruled `y_D` from below. No candidate is
within 25 %. Scope (a) negative for the fixed list; y₃ stays open (`qou-8t9i`, `qou-99qc`).
