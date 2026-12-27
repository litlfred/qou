# The ρ meson mass: what is derived, what is missing, and which rows need it

Date: 2026-12-26. Thread "Derive the ρ meson mass", from the owner's request "Derive those values that were taken from observation". Audit only: no row, label, witness or production code changes here.

Preregistration: [`computations/probes/rho_mass_2026_12_26/PREREGISTRATION.md`](../../computations/probes/rho_mass_2026_12_26/PREREGISTRATION.md), committed before the tests below were run. Results: `t1_t2_t3.json` and `t4_rerun.json` in the same folder.

## Result

**The ρ mass is not derived in the paper, and the relations now used cannot derive it.** Exactly one number is missing: the coupling `g_ρ`, or equivalently the ratio `m_ρ/f_π`. The two Weinberg sum rules, the splitting `m_a1² = 2 m_ρ²`, vector dominance and KSRF hold for every value of `g_ρ` at a fixed `f_π`.

Main currently uses four different values of this one number, each in a different place:

| | what fixes the number | m_ρ (MeV) | g_ρ | premise proved in the paper? |
|---|---|---:|---:|---|
| K0 | PDG value | 775.26 | 5.8967 | measured |
| K1 | `m_a1 = 4π f_π` | 826.07 | 2π | no, assumed scale lock |
| K2 | `m_ρ = sqrt(2/3) m_p`, by strand count | 766.10 | 5.8270 | no, no derivation given |
| K3 | `g_ρ² = 8π` in the Sakurai rows, combined with KSRF | 659.11 | 5.0133 | no, assumed |
| K4 | large-N_c duality (literature, not on main) | 817.68 | 6.2194 | no, three outside premises |

All values use `f_π = ħ_q m_p`, which is itself one of several readings on main. By the preregistered rule none of K1–K4 counts as derived. Nothing here selects between them, and closeness to 775.26 is not an argument for any of them.

## Literature

- Golterman and Peris, *The 7/11 rule: an estimate of m_ρ/f_π*, [hep-ph/9908252](https://arxiv.org/abs/hep-ph/9908252). With one narrow resonance per channel, a sharp continuum onset `s₀` common to both channels, the factorised dimension-six condensate (ratio −7/11) and `F_V² = 2 f_π²`, they get `m_ρ² = (√6/5)(4π f_π)²` and `s₀ = (4π f_π)²` (their II.13–II.16).
- Peris, Perrottet and de Rafael, *Matching long and short distances in large-N_c QCD*, [hep-ph/9805442](https://arxiv.org/abs/hep-ph/9805442), §5.1. After the sum rules and form-factor constraints they state the remaining couplings "with f_π and M_V as independent variables" (their 5.29). This is the same one-parameter freedom.
- Weinberg, Phys. Rev. Lett. 18 (1967) 507; Kawarabayashi and Suzuki, Phys. Rev. Lett. 16 (1966) 255; Riazuddin and Fayyazuddin, Phys. Rev. 147 (1966) 1071.

## Why the relations leave one number free (T1)

Every relation involves only squares. Write `f, V, A, M, N, G` for `f_π², F_V², F_A², m_ρ², m_a1², g_ρ²`. For any `f` and any `G`,

`A = f, V = 2f, M = 2Gf, N = 4Gf`

satisfies all five relations. So `m_ρ²` moves in proportion to `g_ρ²` while `f_π` stays fixed, and no function of `f_π` can return it.

On main the gap is closed by the extra hypothesis `m_a1 = 4π f_π` (`chiral_nda_scale_lock_cleared`). Given the other relations that hypothesis says exactly `g_ρ = 2π`. It supplies the missing number and does not derive it.

## The scale lock and duality exclude each other (T2)

K4's premises give `25 m_ρ⁴ = 6 s₀²` with `s₀ = (4π f_π)²`. The scale lock K1 puts the a₁ exactly at the onset, `m_a1² = s₀`, so `4 m_ρ⁴ = s₀²`. Both hold only if `s₀ = 0`. At `g_ρ = 2π` the two dimension-six moments stand in the ratio −1/2, not −7/11. The two masses differ by only 1 %, but K1 cannot be quoted as a consequence of the duality sum rules.

## Why the mass tower does not help

- The ρ and the π have the same quark content and the same Hopf-link closure. A mass that depends only on the word and those labels gives them one value.
- The volume normalisation vanishes on the Hopf link, and [mass ratios do not fix a meson scale](../../folio/quantum-observable-universe/knots-particles-confinement/meson-scale-independence.md); the pion scale is the calibration CAL-3.
- What separates the ρ from the π is quark-spin alignment. The [vector nonet remark](../../folio/quantum-observable-universe/eightfold-way/vector-meson-nonet.md) and the [decuplet derivation](../../folio/quantum-observable-universe/eightfold-way/borromean-decuplet-derivation.md) both record that no spin factor is derived.

A derivation therefore needs one new ingredient: a spin label in the trace that fixes the spin-1 to spin-0 splitting of the quark pair, or a derivation of `g_ρ`.

## N47 mechanism B needs the number (T3)

Equilibrium spacing `d/λ̄_π` of the two-Yukawa FCC sum:

| | 1 shell | 4 shells | 200 shells (converged) |
|---|---:|---:|---:|
| K0 | 1.5764 | 1.4208 | 1.2705 |
| K1 | 1.4940 | 1.3444 | 1.1890 |
| K2 | 1.5925 | 1.4357 | 1.2864 |
| K3 | 1.8126 | 1.6422 | 1.5080 |
| K4 | 1.5069 | 1.3563 | 1.2017 |

**The registered expectation failed.** I expected every candidate to stay below 3/2 in the converged sum, and K3 gives 1.508. On the scanned range `1 ≤ g_ρ ≤ 40` the converged spacing equals 3/2 at one value, `g_ρ = 5.0383` (`m_ρ = 662.4` MeV with KSRF). Adopting K3 for this reason would be a fit, and K3 is not exactly 3/2 either. The conclusion is narrower: mechanism B neither supports nor refutes 3/2 until `g_ρ` is derived.

The published bracket [1.4208, 1.5764] around 3/2 uses the measured mass and truncated sums. With K1 or K3 the probe's own assertion that the bracket encloses 3/2 fails.

## Which probes need the ρ mass (T4)

Each probe that reads `g_rho_KSRF1` was rerun with each candidate. The rerun with K0 reproduces every committed output (run time excluded).

| probe | outputs that move | assertions that fail |
|---|---|---|
| `n43_n47_microscopic_sigma_omega_and_he5` | only the echoed input, `m_ω` and `g_ω` | none: `g_ρ` cancels in every result |
| `n47_n44_nuclear_eos_causality_and_skin` | 69 of 366 | none |
| `n47_chiral_boguta_bodmer_and_qmc_eos` | 64 of 349 | K3: incompressibility window, ω–ρ softening |
| `n44_singlet_ring_and_braid_cubic` | 18 of 276 | K1, K3, K4: the "canonical α = 2" check |
| `n47_brueckner_src_and_nuclear_eos` | 122 or 123 of 404 | K1–K4: core bracket within 2.2 %, spin–orbit match within 0.1 %; K3 also the seven-magic-number chamber |
| `n47_fcc_two_pion_and_touching_bag` | 10 of 122 | K1, K3: bracket encloses 3/2; K3 also the screening check |

- **One probe can drop the value now.** In the sigma–omega probe the vector coupling reduces to `2 C_V² f_π² = 9 M_N²`, so reading the ρ mass there is unnecessary.
- **The Brueckner probe passes only with the measured mass.** Two of its checks fail for all four substitutes, so its "zero-fit" description does not hold.
- The incompressibility from the hidden-local-symmetry model is 232 MeV at K0 and runs from 171 MeV (K3) to 257 MeV (K1).

`n47_two_yukawa_fcc_equilibrium_attack_probe.py` also reads 775.26 directly. It is labelled there as an external benchmark mass and was not rerun.

## What follows

1. Label the five probes that need the value as using a measured input, and correct F30's "Retired (0 hits)" (on the measured-input card of PR #19787).
2. Remove the unused input from the sigma–omega probe.
3. Label K1, K2 and K3 as assumptions where main calls them "zero-fit" or "derived", so that one number stops having four values.
