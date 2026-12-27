# The pion decay constant: what is derived, and what is missing

Date: 2026-12-26. Thread "Derive the pion decay constant", from the owner's instruction "I have siblings take on any follow-up work". Audit only: no row, label, witness, Lean file or paper block changes here.

Nothing was fitted and no candidate was compared with the measured value to choose it. The test applied to each candidate is whether every input is proved in the paper.

## Result

**The pion decay constant `f_π` is not derived in the paper, and the chiral relations it uses cannot derive it.** Hold every hadron mass, the axial coupling `g_A`, the electroweak factors and the light-quark mass sum fixed. The relations then have exactly one solution for each invertible value of `f_π`. One number is missing, and it is `f_π/m_p` or, equivalently, the pion–nucleon coupling `g_πNN`.

This complements [the ρ mass result](2026-12-26-rho-mass-not-derived.md). That result fixes `f_π` and shows that the ρ mass is free. Here the ρ mass is fixed too, and `f_π` is still free.

## Why the relations leave it free

Each relation joins `f_π` to one further quantity that the paper does not derive separately.

| relation | what it fixes once `f_π` is known | derived separately? |
|---|---|---|
| Goldberger–Treiman, `f g = g_A m_N` | `g_πNN` | no |
| Gell-Mann–Oakes–Renner, `(m_u + m_d) Σ = f² m_π²` | the condensate `Σ` | no; `m_u` and `m_d` are open inputs as well |
| Witten–Veneziano, `6 χ = f² M₀²` | the susceptibility `χ_YM` | no, [open premise](2026-12-26-lattice-topological-susceptibility.md) |
| leptonic width of the pion | `Γ(π → μν)` | no, an output |
| two-photon width of the neutral pion | `Γ(π⁰ → γγ)` | no, an output |
| Weinberg–Tomozawa | the scattering length | no, an output |
| Weinberg sum rules, vector dominance, KSRF | `F_V`, `F_A`, `g_ρ` | no |

Multiply `f` by an invertible `t`. Then `Σ`, `χ`, `F_V²`, `F_A²` and the leptonic width go up by `t²`; `g_πNN` goes down by `t`; the scattering length, the two-photon width and `g_ρ²` go down by `t²`. Every relation still holds and no mass moves.

Lean, on the branch of the companion PR if the owner asks for it (`QOU/StandardModel/PionDecayConstantUndetermined.lean`, no `sorry`, axioms `propext, Classical.choice, Quot.sound`):

- `existsUnique_solution`: over a commutative ring in which 2, 3, `π` and the background denominators are invertible, each invertible `f` has exactly one solution.
- `not_function_of_background`: over an ordered commutative ring, no function of the background returns `f` on all solutions with `f > 0`.
- `reading_iff_coupling`: with `m_N` and `g_πNN` invertible, `f = c m_N` holds exactly when `c g_πNN = g_A`.

The scope is the leading-order relations. Loop corrections add `m_π²/(4π f_π)²` terms, and with them new low-energy constants that are also not derived in the paper.

## The formulas used on main

By `reading_iff_coupling`, each formula below states a value of `g_πNN`. None has a derivation. "Value" is at the proton pin and is listed only to show that they disagree.

| formula | value (MeV) | what it assumes | used in |
|---|---:|---|---|
| `f = ħ_q m_p`, `ħ_q = 1 − q⁻¹` | 92.97 | `g_πNN = g_A / ħ_q` | most probes; found as the best of 10 rows on 2026-12-13 |
| `f = m_p / [9]_q` | 90.54 | `g_πNN = [9]_q g_A` | deuteron–triton, Otsuka monopole, triton axial, Fujita–Miyazawa probes |
| `4π f = g_A m_p`, `g_A = (5/3)[3]/[2]²` | 93.67 | `g_πNN = 4π` | pion scale map, Cottingham probes |
| the same, `g_A = 1.26562` from the cavity | 94.50 | `g_πNN = 4π` | Cloudy Bag probes |

- **They exclude one another.** The first two agree only where `(q − 1)(1 + q² + … + q¹⁶) = q⁹`, and the pin does not satisfy this. The last two differ because main has two values of `g_A`.
- **The "Goldberger–Treiman" label is misleading.** The Goldberger–Treiman relation contains `g_πNN`. The formula `4π f = g_A m_p` is that relation together with the extra assumption `g_πNN = 4π`. The pion scale map block already says so; the probes do not.
- **Two scripts read a measured value:** `n47_two_yukawa_fcc_equilibrium_attack_probe.py` (92.21, labelled as an external benchmark) and `meson_em_residual_alpha_em.py` (92.07).

[The CAL force-scale audit](2026-12-13-cal-to-force-scale-map.md) §5 and §9 already record `ħ_q m_p` as a near-match and not a derivation.

## Other routes checked

| route | status |
|---|---|
| Pion mass (CAL-3) | cannot give `f_π`: it enters only through `f² m_π²`, beside the underived condensate |
| Mass tower | constrains [ratios of meson masses](../../folio/quantum-observable-universe/knots-particles-confinement/meson-scale-independence.md); it has no decay constant |
| Pagels–Stokar with the tower gap equation | blocked: the pivots are not fixed by the paper (bean `qou-377n`) |
| Dimensional transmutation | needs `Λ/f_π`, a nonperturbative number not on main (bean `qou-jpyb`) |
| SU(3) lattice weight | main has the pure-glue weight only; `f_π` needs a quark action |

## What this means for the size of ε

The size of ε needs `u = 6 χ_YM / (f_π² (2 + x²) δ)`. Only the ratio `χ_YM / f_π²` enters, and that ratio does not change under the rescaling above: it is `M₀²/6`. So **deriving `f_π` alone would not give `u`, and `u` does not need `f_π` separately**. It needs the one ratio, or the singlet mass shift `M₀²` directly.

## Literature

- Ecker, *Effective field theories*, [hep-ph/0507056](https://arxiv.org/abs/hep-ph/0507056), §5.1: the leading-order chiral Lagrangian has "two free parameters F, B", the first tied to the pion decay constant and the second to the condensate.
- Gasser and Leutwyler, Nucl. Phys. B 250 (1985) 465, the SU(3) expansion (`gasser-leutwyler-1985`).
- Gell-Mann, Oakes and Renner, Phys. Rev. 175 (1968) 2195 (`gellmannoakesrenner1968`).
- Bruno et al., Phys. Rev. Lett. 119 (2017) 102001: lattice QCD takes the pion and kaon decay constants as measured inputs to set its scale (`bruno2017-qcd-lambda3`).

## What would close it

One of these, derived and not chosen by its value:

1. The pion–nucleon coupling, as a trace of the pion word between nucleon words.
2. The condensate `Σ` together with `m_u + m_d`.
3. A gap equation whose pivots the paper fixes.

Until then, rows that use any formula in the table are conditional on it.
