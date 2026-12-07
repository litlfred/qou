# π± − π⁰ from the typed crossing operator (route (a) of the light-hadron budget)

**Date:** 2026-12-01 · **Branch:** `claude/pion-em-splitting-2026-12-01` · **Bean:** `qou-mkem`
**Pre-registration:** [`computations/probes/pion_em_splitting/PREREGISTRATION.md`](../../computations/probes/pion_em_splitting/PREREGISTRATION.md)
(committed in `df5887779` before the probe ran. It is **partially blind**: the C-averaged closed form had been
worked out by hand and compared with the measured value during design, which the file discloses.)
**Probe:** [`pion_em_splitting_probe.py`](../../computations/probes/pion_em_splitting/pion_em_splitting_probe.py) → `.out.json`
(sympy exact over Q(q), mpmath 80 dps, proton q₀). Nothing is adopted and no paper text changes.

## 1. Why this route

The m_K/m_π EM addend (α/π)(1 + log(1+ℏ_q)) is chosen, not derived (`qou-mkem`). It is 4 % of the measured
π± EM split, and a Dashen-type equal shift on a neutral baseline lowers the ratio (already proved:
`dashen_equal_em_lowers_ratio_real`, 2026-11-24 audit). So the only new step the route offers is a model
value for π± − π⁰, which is an independent observable. No π⁰ object existed. This probe builds the only
one the corpus permits without a new definition.

## 2. Construction (every rule from an existing corpus object)

- `def:typed-crossing-operator`: u–u ↦ σ, d–d ↦ σ⁻¹, mixed ↦ ½(σ + σ⁻¹).
- An antiquark has the opposite orientation, so ud̄ ↦ σ, dū ↦ σ⁻¹, and uū = dd̄ ↦ mixed.
- A meson is the two-crossing word on B₂, as the corpus charged pion σ₀² is. π⁰ = (uū − dd̄)/√2.
- m² ∝ |tr_M|, the convention-D Markov trace (tr σ = z_D = q³/(q²+1)), the gg-hadron-table functional.

## 3. Results (exact)

| word | tr_M | at q₀ |
|---|---|---:|
| π⁺ = σ² | (q⁴+1)/(q²+1) | 1.1280887441 (equals the gg-table pion row) |
| π⁻ = σ⁻² | (q⁴+1)/(q²(q²+1)) | 0.9156174644 |
| π⁰ = (σ − h/2)² = 1 + h²/4 | (q²+1)²/(4q²), a scalar, the same in every trace | 1.0109265521 |
| C-average ½(π⁺+π⁻) | (q⁴+1)/(2q²) = 1 + h²/2 | 1.0218531043 |

**G1 (C symmetry) fails.** tr_M(π⁺) − tr_M(π⁻) = (q²−1)(q⁴+1)/(q²(q²+1)) = 0.2125 at q₀. The convention-D Markov
trace is chiral (σ vs σ⁻¹), so "m² ∝ tr_M" gives π⁺ and π⁻ different masses. That is a defect of the functional
on charged mesons. The scored pin σ₀² is the π⁺ value. The kaon core [3][4] is a quantum dimension (bar-symmetric)
and does not inherit this.

**Primary arm (pre-registered secondary after G1: C-average, m² ∝ tr):**
r = 1 − m²(π⁰)/m²(π±) = (h²/4)/(1 + h²/2) = **0.0106929**, against r_exp = 0.0647415 (PDG). That is **16.5 %**,
with the right sign (π± heavier). At the π± pin it gives m_π⁰ = 138.822 MeV (+2.85 %), a mass split of
0.748 MeV against 4.594 MeV, and Δm² = 208.3 MeV² against 1261.2 MeV². It is parameter-free and O(h²):
r = e² − e³ + … at q = 1 + e.

**Labelled arms, none chosen:**

| arm | r / r_exp | sign |
|---|---:|---|
| m² ∝ tr, π⁺ only | 1.604 | right |
| m² ∝ tr, π⁻ only | −1.608 | wrong |
| m ∝ tr, C-average | 0.329 | right |
| m ∝ tr, π⁺ only | 3.042 | right |
| m ∝ tr, π⁻ only | −3.383 | wrong |

The π⁺-only arms bracket the measurement only because G1 fails. Picking one would be selection against the target.

## 4. What it means

1. **This is not the EM split.** The typed crossing encodes orientation ("flavour") and contains no photon and no α.
   What it gives is an O(h²) isospin-type split, right in sign and 1/6 of the size. The missing 5/6 is the part a
   photon coupling to a charged (linking-number ≠ 0) word must supply. The model has no such coupling on B₂: the
   ruled photon γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹ lives on B₃, and the corpus never attaches it to a meson.
2. **It does not touch m_K/m_π.** Strange has no orientation type in `def:typed-crossing-operator`, so no K⁰ / K±
   words exist. The EM addend stays **Selected**.
3. **New defect, independent of the kaon:** the meson mass functional m² ∝ tr_M is not C-symmetric. Any charged-meson
   row built on tr_M (the gg-hadron table's `meson_pion_charged`) silently means π⁺.

## 5. What it would take (decisions for the owner)

- **A C-symmetric meson functional.** For example the bar-symmetric part of tr_M, which is what the C-average is here,
  or a quantum-dimension reading like the kaon core's. That is a definition, so it needs a card.
- **A photon–meson vertex on B₂ (or the meson lifted to B₃)** to produce the α-proportional part. Without it the EM
  addend cannot be derived. With it, r would become a genuine test with the 16.5 % above as its strong-isospin baseline.
- **A strange orientation type** before any kaon EM statement.

Not done: Lean formalisation of the four closed forms. They are one-line identities in H₂: σ² = 1 + hσ and
(σ − h/2)² = 1 + h²/4.

---

## 6. Addendum (same day): formalise-first, and a correction to §3's sign claim

Under the owner rule of 2026-12-01 (*"formalize first.... only reduce fittings from here on out.. do not add"*,
owner-rulings #10604), the three "cards" of §5 were checked against the existing definitions before anything was proposed.

**6.1 Correction: the sign rests on an added rule.** `def:typed-crossing-operator` is stated for the three quark strands of
the Borromean baryon in B₃, typed by **flavour** (u–u, d–d, mixed). It says nothing about antiquarks or about B₂. Rule R2 of
the pre-registration (an antiquark carries the opposite orientation) comes from the motivation block and from the production
reduction (`quark-antiquark-production-reduction.md`: "the mirror operator L₋ creates an antiquark", "the quark type is
determined by the crossing orientation"). It is textually supported, but **no definition states it**. The two readings give
opposite signs:

| reading | π⁺ word | π⁰ (mean of uū, dd̄) | r = 1 − m²(π⁰)/m²(π±) | r / r_exp |
|---|---|---|---:|---:|
| orientation (R2, as pre-registered) | σ² (C-avg with σ⁻²: 1 + h²/2) | mixed² = 1 + h²/4 | **+0.0106929** | +0.165 |
| literal flavour (def as written, antiquark ignored) | ud̄ mixed: (σ − h/2)² = 1 + h²/4 | ½(σ² + σ⁻²) = 1 + h²/2 | **−0.0108085** | −0.167 |

So "right sign" in §3 holds **only under R2**. The magnitude (about 1/6 of the measured split) is the same in both readings;
the sign is set by the antiquark rule. R2 is reported here as a choice, not adopted.

**6.2 C-average: forced, given two stated properties.** Lean `QOU/EightfoldWay/PionTypedCrossingReduction.lean`:
- closed forms of tr π⁺, tr π⁻, tr π⁰;
- `zD_inv`: z_D(q⁻¹) = z_D(q) − h, hence `tr_piMinus_eq_bar_piPlus`: on these words, mirror (C) acts on the trace as the bar
  involution;
- `tr_piPlus_sub_piMinus`: the G1 gap (q² − 1)(q⁴ + 1)/(q²(q² + 1));
- `reynolds_unique`: any linear reduction that is C-blind and leaves C-symmetric inputs unchanged is the C-average.

The C-average is therefore not a free choice *once those two properties are required*. Requiring them (masses C-symmetric;
a reduction that doesn't alter an already C-symmetric mass) is the premise, and it is reported as such.

**6.3 Strange type: already defined, and it decides nothing.** The knot–particle dictionary (Table 4,
`knot-particle-dictionary-table4-data.md`) already assigns s ↦ σ⁻¹ (negative orientation, as d; T(2,5) mirror); so does the
strangelet block. So no new choice is needed. With it, under R2, K⁺ = us̄ is the **same word** as π⁺, and K⁰ = ds̄ is the same
word as π⁰. Consequences:
- the typed crossing cannot distinguish K from π (ratio 1, consistent with the proved q = 1 collapse
  `clasp_reading_pion_eq_kaon`), so it gives nothing for m_K/m_π;
- it predicts r_K = 1 − m²(K⁰)/m²(K±) = +0.0107 (K± heavier), while the measured value is **−0.0160** (K⁰ heavier):
  **wrong sign for kaons**. In the literal-flavour reading s is outside {u, d}, so it is undefined.

The construction therefore gives the same isospin-type sign to π and K, and the data has opposite signs (EM-dominated for π,
quark-mass-dominated for K). That is a falsification of "typed crossing alone" as the source of either split.

**6.4 Photon–meson vertex: not derivable from existing definitions.** The production reduction builds mesons from γγ but
defines no mass functional with a photon insertion on a charged word. Any vertex would be a new choice. Reported; not proposed.

**Net under the rule:** nothing here can be adopted. The derivable facts are now in Lean (6.2). The two open premises (R2,
and C-symmetry of the mass functional) are reported as choices for the owner. m_K/m_π stays **Selected**.
