# Red team D — γγ word construction and the confinement SDP

Auditor: red-team sub-agent D, 2026-12-04. Read-only: no repo file edited, nothing committed.
Photon throughout: γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹ (V = σ₀σ₁⁻¹).

**Method and limits.** "Sorry-free" below means a grep of the file found `sorry` only inside
docstrings or comments. **No Lean file was compiled** (no `lean`-direct run). Treat every
DERIVED row as "sorry-free by grep, compile unverified". Rulings are quoted from
`docs/coordination/owner-rulings.md`, with line numbers as of today. Literature check:
`library/INDEX.md` holds one Breit–Wheeler paper (`arxiv-2111.13842v1`, linear BW in polarized
γγ collisions). It is QED phenomenology, and no held source gives a braid- or Hecke-algebra
reading of pair production. The braid reading of Breit–Wheeler is the corpus's own.

## 1. Step table

| # | Step | Classification | Evidence | What would close it | Closable in a day? |
|---|---|---|---|---|---|
| 1 | Photon = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁V | **RULED-NOT-DERIVED** | rulings l.102 (2026-11-18, reaffirmed 11-20): "A ruling, not a working assumption". The constant term 1 is ruled separately (l.191, 2026-11-22: *"Keep the photon as one fixed"*). Lean: `def photon` in `QOU/StandardModel/Photon.lean`, a definition only | A derivation of the photon element from the substrate (for example from the vertex representation). No library source supplies one | No |
| 2 | Three strands (only σ₀, σ₁) | **ASSUMED**, plus RULED layout | The photon is defined with two generators, so H₃ is built in. "3 strands = 3 quarks" is a physical input. Artin-adjacent layout: forced under the Artin reading (2026-09-14 audit, R1, 27 Lean decls), and reading A is ruled (l.89, 2026-11-22). The band reading admits every layout, and the SDP has **never been run on the band candidate set** (same audit §7 item 1). `GammaGammaNeutralSelectionAllN` scope: "Three strands (`H₃`) only" | Run reading 3 over the band candidates. A reason for 3 strands that does not use quark count | Band SDP: maybe. Reason for 3: no |
| 3 | γγ word grammar (concatenation of photon terms / vertex products) | **ASSERTED** (by definition) | `GammaGammaWordSelection.GammaGammaWord` is an inductive over `vertex i = σᵢσᵢ₊₁⁻¹` **only**. `AllN.Block` = {σ₀, σ₁, V}. Two levels are mixed: as an **algebra** identity in H₃(q), V³ is a product of **two** photons (`(1+qhV)(1−q⁻¹hV)`, via the Hecke cubic). As a **word**, V³ is **three** vertex blocks, more than one γ(φ)γ(ψ) can contribute (at most V² per pair) | State which level "γγ-produced" means, and reconcile the photon count | Yes (definitional note) |
| 4 | Linking-neutrality filter | **RULED-NOT-DERIVED** | Whole-word: l.118 (2026-11-21). Term-by-term: l.80 (2026-11-25), which carries its own **anti-fit flag**: "the reading was chosen with the result already known", against the corpus precedent `QEDHigherOrderCovariance` §P (whole braid). Neutral ⇒ writhe 0 is **DERIVED** (`PhotonU1NeutralCut.writhe_eq_zero_of_neutral`, `table` by `decide`) | Derive neutrality from charge conservation per history (named in l.80, not done) | No |
| 5 | Neutral words = V^k | **DERIVED** for every length (H₃). The ≤10 / ≤12 bounds are **stale** | `GammaGammaNeutralSelectionAllN.writhe_zero_cands_eq`, `frobeniusSelected_linkingNeutral_eq_borromean` (owner 2026-11-22: "Can we do it for all n?"). Two stale documents still describe it as truncated: ruling row l.118 ("unchecked above 10 crossings") and the 12-04 preregistration §2/§6.1 (Python, ≤12). **Red flag:** the result is close to trivial. Every non-identity photon term except V has writhe +1, and the photon has no negative-writhe term, so writhe 0 forces "V only". The outcome is fixed by the photon definition plus the neutrality ruling, not discovered by them | Update row l.118 and the preregistration to cite AllN | Yes |
| 6 | Reading-3 SDP (Frobenius positivity) + cost = crossing count | **RULED-NOT-DERIVED** criterion; selection **DERIVED** | Reading 3 is ruled (qou-ales 2026-09-12, whole word 09-13). Cost = crossings is owner-sanctioned (l.92, 2026-11-22: "an owner-sanctioned input, not a derivation"). Lean: `GammaGammaSelectionAllK.frobeniusSelected_all_eq_borromean`, under the hypotheses `1 < q ≤ 23/20` (real), `HoefsmitRoot q b`, `0 < y std`. So the selection is **archimedean and window-specific**, not a fibre-level statement. `FrobeniusFeasible` tests only the sign of block traces | A fibre-level (generic q) version | Partial |
| 6b | Reading 3 bounds magnitude? | **No: magnitude-blind** (scope b for the stated class) | qou-99qc entry of 2026-11-14 (PR #7817, re-landed #9464): the family `tr_M(e₀e₂Σ₁^c) = q^{4+2c}/(q²+1)⁴` is admitted for every c, with no bound. Owner then ruled route A (2026-11-27): find a second criterion that bounds magnitude. **None is on record** | Route A criterion from decay-channel content | No |
| 7 | Photon weights qh, −q⁻¹h | **DERIVED, conditional on the target** | `PhotonNeutralSelection.neutral_selects_corpus` (sorry-free) takes as **hypothesis** `hfac : γ(φ)γ(ψ) = V³`, plus 4 of the 9 term-wise neutrality equations. So the weights are solved **from** the target V³; they are not predicted. Documents contradict each other: l.80 (11-25) says the weights are "derived" and withdraws "ruled"; l.118 (11-21) and the docstring of `PhotonWeightsForced.lean` still say "ruled, not derived" | Derive the photon weights without the target V³ | No |
| 8 | V³ = (1+qhV)(1−q⁻¹hV) | **DERIVED** (algebra identity) | `NeutronOwnIdentity.borromeanV3A_eq_switched_photon_product`, `BorromeanPhotonFactorisation` (grep clean) | — | — |
| 9 | Flavour p vs n | **CONDITIONAL** (C1, no instance) on top of **ASSUMED** flavour doublet | The flavour doublet is an ASSUMED input: (R²)^⊗3 with u, d per strand, and W_p = uud (T₃ = +½), W_n = udd. Flavour SU(3) is postulated (l.79, 2026-11-27). **Proved negatives:** the plain trace is identical on W_n and W_p for every photon pair (`DecayConjectures.photonPair_trace_n_eq_p`); the 12-04 symmetry rule is flavour-blind. The only separator is the Cartan K^{⊗3} weighting, which lives in class `DecayFunctionalIsWeightTrace` (C1) and has **no instance**. `FlavourWeightSplitPivotalSkewHowe` proves the closed form, not the identification | Prove C1: the weak vertex reduces to ε_n − ε_p (2026-11-15 audit: placement still open) | No |
| 10 | Both nucleon elements = V³ (C2) | **CONDITIONAL** (class, no instance) | `NucleonElementsAreGammaGammaBase`. Its own docstring names the open step: transport `frobeniusSelected_ten_unique` from the Hoefsmit H₃ representation to the weight-space matrices `borromeanV3A/B`. (Now `AllK` makes "remove k ≤ 10" moot) | Bridge lemma Hoefsmit rep ↔ weight-space reps | Plausibly (1–2 days) |
| 11 | Q_β = \|ε\|·E₀, E₀ tower-summed (C3) | **CONDITIONAL**; E₀ is a **posited constant** | `DecayEnergyScale`, no instance. E₀ = m_e/(q(q−1)) is posited; the tower series is canonical by ruling (2026-09-03) and its derivation is open (qou-y3bm). The docstring records that the mass channel's scale is 945.76 MeV per unit trace, not ≈4.2 MeV | Derive E₀ by energy conservation from the mass channel | No |
| 12 | Scored Q_β | **CONDITIONAL** on C1–C3. **No census letters on the current path** | `per_observable_100x_status.py` l.684–700: since 2026-11-20 (owner D1 = A) the scored element is **V³** with ε_flavour. Witness (computedAt 2026-11-27): Q_β = 0.32543 MeV, 5.840e+8 ppb (−58.4 %). m_n and Δ_pn inherit it. The row's `source_witness` field is **stale**: it still cites the c_k ladder and "c₂ = −1 PROVED" | Re-label the field | Yes |
| 13 | `nuc11_interleaved` (V³ + quark block + σ₀σ₀) | **CENSUS/SELECTION**; now **UNSCORED HISTORY** | 5 of its 11 letters are census letters. The quark "letters" are shifted elements σ − h/2, not braid letters (`qbeta_delta_candidate_census_probe.py`). It is **not γγ-produced** (odd length, writhe ±1/±3). The 12-04 preregistration §0 still calls it "the scored nucleon element" | Fix the doc premise | Yes |
| 14 | Electron σ₀σ₁σ₀ | **RULED-NOT-DERIVED**, with a **TRUNCATED** selection | Rulings l.108 (2026-11-21, *"take that as ruling for now"*, trefoil backup) and l.66 (2026-11-28, least-crossing ladder, "Working conjecture"). The ladder was enumerated with SnapPy on odd words of length ≤ 7. It is **not γγ** (`ElectronNotTwoPhoton`, but the Wedderburn bridge enters as hypotheses) and lies outside the neutrality rule (l.80 iv). Its statistics are open (l.111). It is not on the Q_β path: E₀ uses the scalar m_e | Derive the electron from γγ on the 6-strand lepton pair | No |
| 15 | β-decay word | **RULED** topology; **no derived word** | l.116 (2026-11-21): e⁻ + ν̄ + unknot on 6 strands. `qbeta_gg_process_word` and `qbeta_gg_lepton_pair` select and score nothing. `gg_decay/results.md`: no p/n assignment is singled out (scope a). The decay is carried by the C1 functional, not by a word | A selected decay process word | No |

## 2. The three most serious gaps, ranked

1. **Flavour (p vs n) is not derived anywhere.** Everything on the construction path is
   flavour-blind by proved theorems: the photon-pair trace (`photonPair_trace_n_eq_p`), the
   neutrality selection (V³ for both nucleons), and the 12-04 max-symmetry rule. The scored
   Q_β exists only through C1, the K^{⊗3} weight-space difference, a class with no instance.
   It sits on an assumed u/d doublet per strand, and it lands at −58 %. Every Q_β, m_n and Δ_pn
   row depends on this unproved identification.
2. **The selection is largely fixed by its inputs, not by the SDP.** Three facts combine here:
   - The photon's only writhe-0 term is V, so the neutrality ruling forces V^k trivially (step 5).
   - The weights are solved from the target V³ (step 7), and the neutrality reading carries its
     own anti-fit flag (l.80).
   - Reading 3 is sign-only and magnitude-blind. It is proved only on the real window
     1 < q ≤ 23/20, under the ruled cost "fewest crossings".

   The γγ → V³ chain is therefore three rulings and a definition, wrapped around one genuine
   Lean selection lemma. Step 3 adds an unresolved conflict: in the algebra, V³ is two photons;
   in the word grammar, it is three vertices.
3. **C2/C3 and the lepton side are open.** The Hoefsmit-representation → weight-space transport
   is not proved; it is the one day-scale item. E₀ is posited. Neither the electron word nor the
   β-decay word comes out of γγ: one is ruled from a SnapPy enumeration up to length 7, the other
   from a ruled topology with no selected word.

## 3. Claimed derived, but not (or stale)

- **Owner-rulings l.105 (2026-11-20): "Q_β is derived algebraically from γγ pair production,
  not chosen."** This is contradicted by `DecayConjectures.lean`, which states that none of
  C1–C3 is derived, and by the audit `2026-11-20-qbeta-epsilon-is-ruled-not-derived.md`.
- **Owner-rulings l.80: "the photon weights qh, −q⁻¹h are derived".** They are derived only
  given the target V³ as a hypothesis. Meanwhile l.118 and the docstring of
  `PhotonWeightsForced.lean` still say "ruled".
- **`AllK` / `AllN`: "β_Bor selected among ALL γγ words".** This holds relative to a grammar
  whose writhe-0 part is V^k by construction, on H₃ only, at real q ≤ 23/20.
- **12-04 preregistration:**
  - §0 calls `nuc11_interleaved` the scored element. The dashboard has scored V³ since
    2026-11-20.
  - Prediction 4, "Q_β = 0 on the scoring path", misdescribes that path. The scored functional
    gives ε_flavour(V³) ≠ 0 with the **same** word for p and n, through the K-weighting.
  - §2/§6.1 present the ≤12 bound as live. `AllN` removed the bound on 2026-11-22.
- **Q_β witness row:** the `source_witness` field reads "c₂ = −1 PROVED" via the c_k ladder.
  That ladder is not the scored path, and AGENTS.md labels c₂ "structural", not "proved".
