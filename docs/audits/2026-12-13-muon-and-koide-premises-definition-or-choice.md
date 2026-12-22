# Muon relation and Koide balance: which premises are term definitions (2026-12-13)

Owner, 2026-12-13 (relayed): pursue the premises behind the mass rows until they are Derived, or
report each one that cannot be derived as a named choice. Owner, same day: distinguish a
**conditional** premise from an **identification** ("we have identified the photon as the four-term
element"), which is a term definition and not a Lean-provable assertion, and be careful.

This note covers the two lepton rows this thread owns: `m_mu` (premise `MuonLeptonRelation`) and
`m_tau_over_m_e` (G2 in the derived-versus-conditional audit, PR 14074: the Koide balance,
`UntwistedYukawaProjectorBridge`). The neutrino and heavy-quark scales are in
`2026-12-13-neutrino-seesaw-exponent-sensitivity.md` (PR 14081). There, k = 14 and c = 4 are
selections, not definitions.

## The test used

A premise is a **term definition** when it only names an object. No measured value can then
disagree with it, and no alternative choice of the same object changes a scored number. A premise
is a **conditional** (or a **named choice**) when it constrains an object the comparison then
scores, or when an admissible alternative gives a different number.

## Literature

- Volume conjecture for 4₁: Kashaev 1997; Murakami–Murakami 2001; proved for 4₁ by Andersen–Hansen
  2006. The Kashaev invariant grows like `exp(Vol/ħ)` with `ħ = 2πi/N`, so the volume enters at
  order `1/ħ`, not `1/ħ²`.
- Gibbs–Helmholtz relation `∂_T(F/T) = −U/T²`, with ħ in the role of temperature in the Euclidean
  path integral (textbook statistical mechanics).
- Koide 1983 (the relation); Foot 1994 (the 45° reading: the √m vector makes a 45° angle with
  (1,1,1)); Sumino 2009 (a family-gauge mechanism that keeps the relation at tree level). None of
  these derives the relation from a trace.

## Muon: `m_μ/m_e = Vol(4₁)/ħ_q²`

| Step | Status | Where |
|---|---|---|
| Lepton words μ = T(2,4) closure, e = σ₀σ₁σ₀ | **Term definition** (identification, owner rulings) | `qou-model-rulings` |
| Connector g = μe⁻¹ is conjugate to the cat map; its mapping torus is m004 with volume 2·Cl₂(π/3) = Vol(4₁) | Proved, sorry-free | `ConnectingBraidCatMap.lean`, `ConnectorVol41ChainReal.lean` |
| `−log(x; q⁻¹)_∞ = Li₂^J(x)/ħ_q`, so two tetrahedra give `Vol/ħ_q` as the singular term | Symbolic-exact, not in Lean | `2026-11-29-closing-the-muon-carrier-gap.md` Route 1 |
| The chart ħ_q = 1 − q⁻¹ is forced by κ ∈ ½ℤ | Derived (symbolic) | same audit, Route 2 |
| Readout: mass ratio = `−d/dħ` of the log-amplitude | **Named choice** | `HbarCarrier/Defs.lean`; new `HbarCarrier/GibbsHelmholtz.lean` |
| Value at the proton pin | +2.1 × 10⁻⁷ above CODATA (9.49σ on the ratio) | `ACCURACY.md` |

**New Lean result** (`QOU/Transcendental/MassTheory/HbarCarrier/GibbsHelmholtz.lean`, sorry-free,
axioms `propext`, `Classical.choice`, `Quot.sound`):

- `hbarReading_eq_neg_thermoEnergy_div`: the corpus readout `−L'(ħ)` equals `−U/ħ²`, where
  `U = ħ²L'(ħ)` is the Gibbs–Helmholtz energy. This holds for every differentiable `L` and every
  `ħ ≠ 0`.
- `thermoEnergy_normLog`: on the stripped amplitude `V/ħ + c`, the energy is `U = −V` at every ħ.
- `thermoEnergy_normLog_ne_carrier`: if the energy equals `V/ħ²` at two values of ħ with different
  squares, then `V = 0`.

**Reading.** The textbook readout of a log-amplitude gives the ħ-independent `−Vol(4₁)`, which
recovers the classical action as the ground energy (a classical-formula recovery). The relation
needs a different readout, `U/ħ²`. That readout was taken because it reproduces the CAL-2 relation,
and the CAL-2 relation was inherited from the old muon = 4₁ assignment (ruling 2026-11-28).
Calling the readout a term definition would therefore hide a selection against the target. It is
**a named choice, not a definition**. Preregistration P1–P3 held; P3 (keeping the prefactor) follows
from the same identity and was not separately formalised.

**Not derived:** why a mass ratio is a readout of the connector amplitude at all. Default if nothing
is chosen: the row stays Conditional, labelled a calibration (ruling 2026-11-28).

## Koide (G2): `m_τ/m_e` through `Q = 2/3`

`UntwistedYukawaProjectorBridge.untwisted_projector_balance` bundles two different statements.

1. **(K-a) The generation weight is a trace on the whole open-strand algebra `End(V₁^⊗3)`.** This
   names the functional the paper calls the generation weight. By
   `OpenStrandTraceUniqueness.tracial_eq_smul_trace` such a functional is unique up to scale, and
   `tracial_weight_balance` shows that it gives Π_sym and Π_mixed equal weight at every q. On its
   own it constrains no mass, and no admissible alternative under the same name changes a number:
   the twisted Markov functional is not a trace there (`pivotalK_tracial_forces`). **Candidate term
   definition.**
2. **(K-b) The charged-lepton root-mass vector u splits its norm between the singlet and doublet
   sectors in the ratio of those weights** (equipartition, Foot's 45°). This constrains u and is
   exactly what makes `Q(u) = 2/3` (`koide_fibre_generation_weight`, hypothesis `hbal`). It carries
   all the empirical content of the row. **Conditional premise, not a definition.** Making it a
   definition would turn m_τ/m_e into an output fixed by naming.

Rank two is already derived from unitarity (Bichon–De Rijdt–Vaes, ruling 2026-12-01 14:12Z), so (K-b)
is the only premise left on the row. Relabelling (K-a) as a definition does not change the row's
status. The row stays Conditional on (K-b) either way.

**Not derived:** a principle that puts u at equipartition. Candidates for later work, none tested
here: u as an extremum of a sector-weighted functional; Sumino's family-gauge cancellation read as a
trace condition.

## Summary for the owner

| Premise | Row | Kind |
|---|---|---|
| Lepton braid words (μ, e) | m_mu, m_tau_over_m_e | term definition |
| Readout `U/ħ²` | m_mu | named choice (the textbook readout gives −Vol) |
| (K-a) generation weight = trace on open-strand operators | m_tau_over_m_e | term definition (owner card 2026-12-13 14:02Z) |
| (K-b) equipartition of u | m_tau_over_m_e | conditional premise |
| k = 14, c = 4 seesaw exponents | neutrino scale | selections (PR 14081) |

## Addendum: K-b as maximum entropy on the sector centre (same day)

Preregistration: `docs/preregistrations/2026-12-13-koide-equipartition-central-entropy.md`.

- **P1 held (Lean, ring-first).** `QOU.MassTheory.Backing.KoideCentralBalance.koide_iff_equal_sector_weight`:
  `3‖u‖² = 2S²` iff the singlet and doublet sectors carry equal weight.
- **P2 held (Lean).** `QOU.Transcendental.MassTheory.KoideCentralEntropy.binEntropy_eq_log_two_iff_koide`:
  the singlet/doublet distribution of the generation state has maximal entropy `log 2` iff Q = 2/3.
  Both are sorry-free (axioms `propext`, `Classical.choice`, `Quot.sound`).
- **P3 held (comparison only).** `computations/probes/sm_closure/koide_central_entropy_quark_probe.py`:
  Q_up = 0.8488 and Q_down = 0.7313 (PDG 2024, mixed schemes); Q_up = 0.8876 and Q_down = 0.7481
  (running at M_Z, Huang–Zhou 2021); leptons give 0.6666645. A universal maximum-entropy principle
  would force 2/3 for the quarks too, and it fails in both sets.

**Reading.** K-b is exactly maximum entropy of the generation state on the Schur–Weyl centre. That
turns the premise into an extremum principle, but not into a derivation. It cannot hold for every
charged triple, so it would need a reason that singles out leptons (no colour, for instance), and none
is derived. K-b stays a conditional premise; the τ row stays Conditional.

## Addendum: the quark and neutrino blockers, sorted the same way

Read from beans qou-ha6c, qou-37y0, qou-qneo, qou-b1k4 and qou-qydm on 2026-12-13. Nothing new was
computed for these rows.

| Row | Blocker | Kind |
|---|---|---|
| m_d − m_u | the electromagnetic coupling k in δ_QCD = Δ_pn + E_EM; back-solving k from Δ_pn would be a fit | conditional premise (underived magnitude) |
| m_d − m_u | quark charges +2/3, −1/3 (bean qou-ha6c: "asserted, not derived") | term definition (identification), unless a charge functional on the quark words is defined |
| m_u + m_d | source is m_π², and m_π is CAL-3 | calibration, not a premise |
| m_s, m_c | the map from Hecke content to a hyperbolic braid at H₃(q) (gap 4-C) | missing construction, neither a choice nor a definition |
| m_b, m_t | no carrier; the k = 6, 8 rung bracket is guaranteed by `ScaleLadderCoverage` | no premise yet; any rung match is a selection |
| m_ν scale | Sweedler exponent k = 14 and seesaw constant c = 4 | selections (`2026-12-13-neutrino-seesaw-exponent-sensitivity.md`) |

On the hop count: the corpus Lean fixes k = 8 (4 hops) and k = 12 (6 hops). k = 14 would need a
structural count of 7 hops. Per the covering lemma, a numerical hit from a candidate integer
carries little evidence, so a count chosen after seeing that 14 works would be a selection. No
structural argument for 7 was found. k stays a named choice.
