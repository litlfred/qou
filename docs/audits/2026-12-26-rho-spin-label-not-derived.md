# A spin label separating the ρ from the pion: not derived (2026-12-26)

Follows `2026-12-26-rho-mass-not-derived.md` (PR #19899), which left one lead open: the ρ and the pion have
the same quarks and the same word, so a derived spin label is needed to tell them apart in the mass tower.

- Preregistration: [`PREREGISTRATION.md`](../../computations/probes/rho_spin_label_2026_12_26/PREREGISTRATION.md), committed before the probe.
- Probe: [`spin_label_probe.py`](../../computations/probes/rho_spin_label_2026_12_26/spin_label_probe.py), exact algebra over ℚ(q, p). It reads no measured value.
- Nothing is wired, no paper block changes, and no candidate was compared with a measured mass.

## Verdict

**No candidate already on main is a derived spin label for the ρ.** The two that could separate the ρ from
the pion need an input main does not have: a second rank-two factor on every strand and its crossing
parameter, or a number of kinks. Separately, no label can be one fixed factor between the pion and ρ masses
if the pion mass follows the quark mass.

## Results

A candidate had to separate ρ⁺ from π⁺ (D1), be forced by data on main (D2) and enter the mass without a new
premise (D3).

| | Candidate | Outcome | Fails |
|---|---|---|---|
| L1 | channel V₁ or V₀ of the weak pair V ⊗ V | u d̄ has T₃ = 1, so it lies wholly in V₁ for both mesons; the V₀ projector kills it | D1 |
| L2 | ribbon twist of that channel | same channel, same twist | D1 |
| L3 | chirality of the word | σ₀⁻² is already the antiparticle | D2 |
| L4 | spin involution on the two-strand Hecke algebra | the only other candidate map, σ₀ ↦ h − σ₀, changes the Markov trace by −(q⁴+1)/(q(q²+1)), so only the identity is allowed and A₋ = 0 | D1 |
| L5 | an extra kink | a factor for every integer k, with nothing to fix k | D2 |
| L6a, b | a second factor S per strand, crossing by the flip or the identity | the word is pure, so its spin factor is 1 on spin 1 and on spin 0 | D1 |
| L6c | the same with a Hecke crossing at its own parameter p | separates: p² on spin 1 and p⁻² on spin 0 | D2, D3 |

The results on L6 are per state, the reading `def:sector-labelled-mass` gives to a particle. The unnormalised
trace also counts states, which multiplies the ratio by 3 (by [3] at parameter p). So L6 leaves two things
open: p, and which normalisation the mass reads. Setting p = q would identify the spin SU(2) with the weak
SU(2), and `2026-09-04-pauli-lock-rests-on-an-unexamined-su2-identification.md` records that main cannot
decide that.

**D4, a limit from external physics.** Suppose m_ρ² = Λ m_π² with one Λ for all quark masses. With
m_π² = B m (leading-order Gell-Mann–Oakes–Renner) and m_ρ² = 2 G f (KSRF, with G and f fixed), two different
quark masses give Λ B (m₁ − m₂) = 0. So Λ B = 0, and the ρ would be massless. A spin label can therefore only
enter as an added term or as a factor that depends on the quark mass, and either needs a scale. In the notation
of the earlier audit, that scale is again the missing number g_ρ.

All six expectations E1–E6 held. The factor 3 from counting states in L6a and L6b was not in the
preregistration.

## A label on main to check

`thm:cottingham-charge-sq-and-jucys-murphy-hyperfine`, item 4, calls q² − q⁻² the "vector-minus-pseudoscalar"
gap. It is the gap between the two channels of V ⊗ V. On main V is the weak doublet, so for light quarks those
channels are isospin 1 and isospin 0, and the ρ and the pion both have isospin 1. The algebra in the theorem is
correct; the spin reading needs a separate spin factor. Its mass premise has no instance, so no number depends
on it. Rewording it changes paper text and needs the owner's decision. (The preregistration cites this block
with the prefix `prop:`; its label is `thm:`.)

## What would settle it

A derivation of a rank-two spin factor on a quark strand, together with its crossing. Main has the spinor
module of the Podleś sphere (`2026-12-07-spinor-module-categorical-dirac.md`), but no crossing on it for quark
strands. Fixing p, k or the normalisation by comparing with the measured ρ mass would be a fit.

## Literature

- A. De Rújula, H. Georgi, S. L. Glashow, Phys. Rev. D 12 (1975) 147: the vector–pseudoscalar splitting comes
  from a colour-magnetic σ·σ contact term, whose coefficient includes the wave function at the origin. Cited
  through main; not re-read here.
- A. P. Szczepaniak, E. S. Swanson, [hep-ph/0006306](https://arxiv.org/abs/hep-ph/0006306): in their model about
  80% of the π–ρ splitting in the chiral limit comes from the hyperfine term, and the share depends on the
  confining interaction. Read through an automated summary of the paper.
- M. Klein-Kreisler, M. Ruiz-Altaba, [hep-ph/9612303](https://arxiv.org/abs/hep-ph/9612303): a quark model with
  q-deformed isospin. Spin is not deformed and the ρ is not treated. Read the same way.

The search was short: three web searches and these two papers.
