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
