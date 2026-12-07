# Working backwards from the deuteron: the triplet-only g is a near-coincidence the singlet refutes (issue 12096)

**Date:** 2026-12-05 · **Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/deuteron_backward_g/PREREGISTRATION.md) (committed alone first) · **Probe:** `deuteron_backward_g_probe.py` → `out.txt`, `deuteron-backward-g.result.json` (mpmath 60 dps, 5/5 checks). Follows the g = U-1 audit of PR 12087 and the bond-unit audit. Label: **calibration-swap, not a derivation**. Scope (a); nothing wired; no Lean. Measured values (2.224566 MeV, 2.3127 MeV, a_s) are targets, never corpus inputs.

## Literature first
The triplet minus singlet two-nucleon splitting is the pair matrix-element difference that sets the T=1 minus T=0 gap in two-hole nuclei (Talmi; Cohen-Kurath 1965; arXiv 0710.0310). The singlet is a virtual state at 0 to 0.074 MeV (zero-range 41.47/a_s², a_s = −23.7 fm). Isospin symmetry already ties the ¹⁴N 0⁺ T=1 level to that splitting, so the ¹⁴N check below is partly known physics; what it tests here is the corpus ratio w₀/w₁ and the contact element s₀ = 1.

## What was solved (corpus weights w₀ = 0.0034676, w₁ = 0.0079585, w₀/w₁ = 0.4357)
| reading | g (MeV) | g / E₀ | singlet | ¹⁴N gap (2.3127) |
|---|---|---|---|---|
| R1 spin label, no offset: B = g·w_L | **279.52** | 66.1 | bound by **0.969** MeV (unbound in nature) | **1.255, −45.7 %** |
| R2 spin label, one shared offset K, singlet at threshold | 495.3 to 511.8 | 117 to 121 | 0 to −0.074 (input) | 2.2246 to 2.2986 (−3.8 % to −0.6 %) |
| R3 flavour label, no offset: B = g·w_L | 641.5 | 153 | T=1 pair binds 5.11 MeV, more than the deuteron | wrong sign |

## Findings
1. **The deuteron fixes the label as spin (S), not isospin (R3 fails the sign).** w₁ > w₀ is the more bound channel, so the deuteron must be the w₁ channel; this is the open #11199 spin reading, now selected by one data point and no fit.
2. **The triplet-only value (R1) lands on a corpus unit and is then refuted.** g = B_d/w₁ = 279.52 MeV is within 0.14 % of ħc/a = 2m_πc² = 279.14 MeV, the bond-unit candidate. But R1 makes the singlet bound by 0.97 MeV and the ¹⁴N gap 46 % short. The coincidence sits on exactly the reading the cross-check kills. Look-elsewhere: 54 preregistered trials, a random target hits at 1 % with probability 0.105 and at 0.2 % with 0.021; the hit is one distinct value (m_π·2 and ħc/a coincide), so even before the refutation it would have been weak.
3. **R2 passes the ¹⁴N check, but only by adding K and by the data.** With K = g·w₀ − B_s = 1.72 to 1.85 MeV (not a corpus quantity), the ¹⁴N gap equals B_d − B_s, which is the deuteron splitting and agrees with 2.3127 to 3.8 %/0.6 %. That agreement is the isospin-symmetry fact, not evidence for the corpus. The corpus content that survives is that w₀/w₁ is compatible once an offset exists (the shape alone gives the wrong singlet), and s₀ = 1.
4. **The implied g has no corpus match.** R2 g matches none of the 54 trials within 1 %. Nearest numerology: g·h₀³ = 1.07 to 1.10 E₀, i.e. g ≈ E₀/h₀³ within 7 to 10 %, which is the already recorded "shortfall is h₀⁻³ up to O(1)" and is not a match.
5. **Radius and quadrupole.** Q_d = 0.2859 e·fm² needs a D-state and a tensor operator; the corpus pair weights have neither (pure S-wave contact gives Q = 0), so it is **not testable**. Zero-range κ = 0.2316 fm⁻¹ gives r_np = 3.05 fm against the corpus bond d = 3/2 λ̄ = 2.12 fm (1.44×; data r_np ≈ 3.9 fm). The deuteron is a loose pair much larger than the saturation bond, so a fixed bond length is not its size.

## Verdict
Working backwards gives two clean results and no derivation. (a) The label is spin, and w₀/w₁ cannot be the whole story: with a bare scale the singlet is predicted bound, so a common offset K of about 1.7 MeV (0.77 B_d) must exist, and the corpus has no object for it. (b) g is 66× (R1) or 117 to 121× (R2) E₀; R1 hits ħc/a only on the reading that fails. Default: nothing changes, the U-1 question stays open. Recommendation (judgement): do not adopt ħc/a; the useful next step is to ask what object supplies K (a zero-point cost common to both channels), since that decides whether g ≈ 500 MeV has any meaning. Trial count 54, fitted parameters R1: g; R2: g, K.
