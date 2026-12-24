# Q_β ε, y₃: the four routes (owner: "try all options")

Date 2026-12-03. Follows `2026-12-03-y3-markov-positivity-gap.md` (PR #11134). Beans `qou-8t9i`,
`qou-99qc` (stays open). Preregistration written before any run, copied in §6.
Probe `computations/qbeta/qbeta_y3_four_routes_probe.py` prints every preregistered candidate.
Lean `QOU/Confinement/QBetaIsospinHalfBlind.lean` (sorry-free, lean-direct exit 0).
Nothing is wired; no row, witness or content block changes.

## Route 1: move the factor ×1.76 into the scale E₀ or the element Δ

On the ruled ε (`y_D = 0.50540`) the needed scale is **7.3641 MeV = 14.411 m_e**.

| scale | E (MeV) | Q_β | needed / E |
|---|---|---|---|
| S1 E₀ order-zero `m_e/(q(q−1))` | 4.18598 | −43.16 % | 1.759 |
| S2 E₀ tower | 4.22748 | −42.59 % | 1.742 |
| S3 Λ = Vol(𝓑₃)·m_e = 8G·m_e | 3.74446 | −49.15 % | 1.967 |
| S4 m_e | 0.51100 | −93.06 % | 14.41 |
| S5 m_e/ℏ_q² | 52.051 | +606.8 % | 0.1415 |
| S6 m_μ | 105.658 | +1334.8 % | 0.0697 |
| S7 mass channel 2m_μ[3]!/q³ | 945.76 | +12743 % | 0.00779 |
| S8 m_π (CAL-3) | 139.570 | +1795 % | 0.0528 |

E1 held: no corpus scale is within 1 %. The nearest are S1/S2 (×1.74–1.76) and S3 (×1.97). `2·S3`
would land at +1.7 %; under the preregistration a small-integer multiple is look-elsewhere, not a result,
and no corpus statement puts a factor 2 on Λ for this channel (the C9-Λ release `2Λ ln q₀` is a different
quantity, a Q-value, not a scale per unit trace).

**Δ side (E2 held, from records):** census choice is ruled out, so only γγ-selected elements count. The
reading-3-admissible ones overshoot by +458 % to +620 % (`qbeta-gamma-gamma-qbeta-prediction`); the derived
H₃ member (Borromean, k = 3) +440 % (`qbeta-gamma-gamma-admissible-family-h3`); the near one, `nuc11_interleaved`
(−16.7 %), fails the owner's reading-3 SDP on the (2,1) block (2026-09-13 ruling). No admissible element supplies
×1.76.

**Verdict route 1: negative.** The missing factor is not a corpus scale and not an admissible element.

## Route 2: label C (T³, isospin ½)

Isospin ½ is the (2,1) block of H₃. `QBetaIsospinHalfBlind.lean` proves: a block-weighted trace supported on
that block gives `τ(Δ_S) = 0` (`tau_deltaS_isospinHalf`), and the (2,1) weight never enters `τ(Δ_S)`
(`tau_deltaS_indep_y21`), from `chi21_deltaS`. So **label C with the current Δ_S gives Q_β = 0**: the
short-model Δ_S lives entirely in the isospin-3/2 (3) and the sign block. A label-C derivation needs a decay
element with non-zero (2,1) character; none is on record. E3 held. This is a structural negative for
"label C + Δ_S", not for label C.

## Route 3: label B, y₃ = cJ/2

`cJ/2 = 0.892057` lies in the gap `(y_D, 1)`; the H₃ Markov trace with that value has `z = 1.00145`,
`y₁₁₁ = −0.0139` (not positive). The four-strand round trip (`roundTrip_B`) is not a Markov trace on H₃, so
PR #11134 does not exclude it. Q_β = **+0.330 %** (order-zero E₀), **+1.324 %** (tower E₀). E4 held. Its
standing objection is unchanged: label B is the (3) ↔ (2,1) isospin-multiplicity flip, not n ↔ p, and the
value was found after seeing the target.

## Route 4: width reading with a Fermi factor (reading only)

F̄ = 1.03396 (non-relativistic, Z = 1, averaged over the neutron spectrum):

| candidate | bare | × F̄ | ÷ F̄ |
|---|---|---|---|
| cJ/2, order-zero E₀ | +0.33 % | +3.74 % | −2.96 % |
| cJ/2, tower E₀ | +1.32 % | +4.77 % | −2.00 % |
| augmentation, order-zero E₀ | +12.47 % | +16.29 % | +8.78 % |
| augmentation, tower E₀ | +13.58 % | +17.44 % | +9.85 % |

E5 held: a ±3.4 % move. It makes no candidate a derivation and it makes the best one worse in both directions.

## Summary

| route | outcome | kind |
|---|---|---|
| 1 scale / element | no corpus scale or admissible element supplies ×1.76 | negative (exhaustive over the preregistered list) |
| 2 label C | Δ_S invisible to isospin ½ → Q_β = 0 | proved negative for Δ_S; label C needs a new Δ |
| 3 label B | +0.33 % / +1.32 %, non-Markov, not n ↔ p | lead only, selection risk |
| 4 Fermi width | ±3.4 %, worsens the best candidate | reading only |

No route derives y₃. The one live lead remains label B, which is not n ↔ p. The most informative new fact is
route 2: the nucleon (isospin-½) sector does not see the current decay element at all.

## 6. Preregistration (verbatim)

# y₃ routes: preregistration (written 2026-12-03 22:45Z, before any computation below)

Owner: "try all options" on the route card. ε stays the ruled Markov trace (y_D) unless a route says otherwise.
Target (comparison only): CODATA Q_β = 0.78233341 MeV. Proton pin. Every candidate below is reported, hit or miss.

## Route 1 — energy scale E₀ and decay element Δ on the ruled ε
Q_β = (h[2]/2)·y_D·E. Needed E ≈ 7.36 MeV (≈ 14.4 m_e). Scales tested, all and only:
S1 E₀⁽⁰⁾ = m_e/(q(q−1)); S2 E₀^tower = S1/(1−ℏ_q²); S3 Λ = Vol(𝓑₃)·m_e = 8G·m_e; S4 m_e;
S5 m_e/ℏ_q²; S6 m_μ = m_e·Vol(4₁)/ℏ_q²; S7 mass-channel 2m_μ[3]!/q³; S8 m_π (CAL-3).
Expectation E1: no scale within 1 %; the closest is a factor ~2 away (S3, S1, S2). Products/multiples of
these by small integers are NOT candidates; if one lands, it is reported as look-elsewhere, not a result.
Δ side: no new element is generated (census selection is ruled out). Recorded γγ-element values are
re-read from their witnesses and expressed as the factor they supply. Expectation E2: none supplies ×1.76
on a positive trace without the element failing the reading-3 SDP (already on record for nuc11).

## Route 2 — label C (T³, isospin ½)
Isospin ½ is the (2,1) block of H₃. Expectation E3: since χ₍₂,₁₎(Δ_S) = 0 (`chi21_deltaS`), any functional
supported on the isospin-½ block gives ε(Δ_S) = 0, so label C with the current Δ_S gives Q_β = 0. Label C then
needs a different Δ with non-zero (2,1) character; record what the corpus offers.

## Route 3 — label B, y₃ = cJ/2
Expectation E4: cJ/2 lies in the gap (y_D, 1), so the H₃ trace realising it is non-Markov; the four-strand
round trip is not excluded by the new theorem. Report its Q_β at both E₀ (known: +0.33 %, +1.32 %).

## Route 4 — width reading with a Fermi factor
Reading only. Apply F̄ = 1.0340 (spectrum-averaged non-relativistic Fermi function, Z = 1) as F and as 1/F to
the two near candidates (route 3 and the augmentation). Expectation E5: it moves them by ±3.4 %; it can bring
one percent-level candidate closer or further, and must not be read as a derivation either way.

## 7. Probe output

```
Route 1. eps = Markov at z_D (y_D = 0.5054042265). Needed scale E = 7.364133271 MeV = 14.411249 m_e
  S1 E0 order-zero  m_e/(q(q-1))         E = 4.1859814      Q_beta = 0.44470041     -43.157 %  (needed/E = 1.75924)
  S2 E0 tower       S1/(1-hbar_q^2)      E = 4.2274834      Q_beta = 0.4491094      -42.594 %  (needed/E = 1.74197)
  S3 Lambda = Vol(B3) m_e = 8G m_e       E = 3.7444597      Q_beta = 0.39779507     -49.153 %  (needed/E = 1.96667)
  S4 m_e                                 E = 0.51099895     Q_beta = 0.0542863      -93.061 %  (needed/E = 14.4112)
  S5 m_e/hbar_q^2                        E = 52.051466      Q_beta = 5.5297208      606.82 %  (needed/E = 0.141478)
  S6 m_mu = m_e Vol(4_1)/hbar_q^2        E = 105.6584       Q_beta = 11.224687      1334.8 %  (needed/E = 0.0696976)
  S7 mass channel 2 m_mu [3]!/q^3        E = 945.76393      Q_beta = 100.47384      12743.0 %  (needed/E = 0.00778644)
  S8 m_pi (CAL-3)                        E = 139.57039      Q_beta = 14.82735       1795.3 %  (needed/E = 0.0527629)

Route 2. label C: a trace on the isospin-1/2 block (y3 = y111 = 0) gives tau(Delta_S) = 0, so Q_beta = 0 (-100 %). Lean: QBetaIsospinHalfBlind.tau_deltaS_isospinHalf.

Route 3. label B: y3 = cJ/2 = 0.8920569862 (in the gap (y_D, 1): True)
  the H3 Markov trace with that tau(J) has z = 1.001447449, y111 = -0.0138622 (non-positive)
  Q_beta (order-zero E0) = 0.7849125222  0.32967 %
  Q_beta (tower E0) = 0.7926945525  1.3244 %

Route 4 (reading only). F-bar = 1.0339625, applied as F and 1/F:
  cJ/2 order-zero          bare 0.32967 %   xF 3.7371 %   /F -2.9659 %
  cJ/2 tower               bare 1.3244 %   xF 4.7656 %   /F -2.0038 %
  augmentation order-zero  bare 12.47 %   xF 16.29 %   /F 8.7757 %
  augmentation tower       bare 13.585 %   xF 17.443 %   /F 9.8542 %
```
