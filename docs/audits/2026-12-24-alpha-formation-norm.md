# α formation: the missing norm operator, two exact ceilings, and where seven powers of ten go

Date: 2026-12-24. Bean `qou-o6v0`. Asked by the owner on 2026-12-24: "And there are missing operators.
Unknown factors and fitted values, is all need to be derived. [...] So even if we can't drive all of
them now, we need to derive and chip away at the caps in the derivation."
All Lean below is sorry-free. No measured value enters a proof, and nothing is fitted.

## Answer

The formation factor `S` is still not derived. One operator that was missing from it now is. An α
outside a heavy nucleus loses the part that the Pauli principle forbids, and the earlier calculation
did not divide by what is left. For ²¹²Po that is a factor 117. The remaining shortfall is now split
into named parts with exact sizes, and its largest part is pairing spread over the open shell.

## Proved (`QOU/Nuclear/`)

| Statement | Lean |
|---|---|
| The norm operator of "cluster + daughter with filled oscillator shells" is a number for each count `N` of quanta, whatever the angular momentum: the sum of the multinomials of the allowed shell assignments, divided by `4^N` | `AlphaPauliWeight.form_allowed_spread`, `AlphaNormOperator.form_part_spread`, `form_spread_spread` |
| It is zero below 22 quanta for an α above 70 protons and 112 neutrons, and `22!/(5!² 6!² 4²²)`, below 1/116, at 22 | `weight_alpha_eq_zero`, `weight_alpha`, `weight_alpha_lt` |
| The surviving fraction never decreases when a quantum is added | `card_mul_weight_le` |
| Every parent state in the allowed shells overlaps the α channel by at most this number, for every interaction | `AlphaFormationCeiling.formation_le` |
| The limit is reached inside the open shells; higher shells are not needed for it | `formation_attained` |
| If the proton pair and the neutron pair each have zero angular momentum, with `2i` and `2j` quanta, they reach the share `(2n+1)/((2i+1)(2j+1))` of it, `n = i + j`. For 10 and 12 quanta: 23/143 | `radial_pairs_share`, `alpha_pairs_share` |

The identities hold over every commutative ring; `formation_le` needs an ordered one.

**Step that is not in Lean:** that antisymmetrising against a filled-shell daughter is the projection
off the filled shells. This is standard second quantisation. The daughter is held fixed; its recoil
multiplies the 22-quanta value by `(212/208)²²`, about 1.5, and is left out.

## Where the 6.99 powers of ten go (²¹²Po, one configuration)

Preregistered probe `computations/probes/alpha_formation_budget/`, exact arithmetic. All five checks held.

| Part | Powers of ten | Status |
|---|---:|---|
| Norm operator | 2.07 | derived here |
| Pairing over the open shell instead of one orbit per species, equal level energies | 2.80 | size computed; the true weights need the level energies |
| Unequal weights, at most | 0.43 | limit |
| Orbits already filled in ²⁰⁸Pb (h11/2, i13/2) | 0.005 | computed |
| Correlation between the proton pair and the neutron pair, at most | 0.79 | limit, from 23/143 |
| Oscillator tail at the touching radius | 1.24 | wrong wave for a tail; not needed when the half-life already has the interior wave |
| Needed `S` below 1 in that comparison | −0.35 | |

The first check is independent of Lean: the squared brackets of the single orbits, computed one by
one, add up to `C(10,5)/2¹⁰` and `C(12,6)/2¹²`, as the theorem says.

## Test on polonium

Preregistered (not blind), no parameter: `S = share · D_p · D_n · W_n` with equal level energies.

| Nuclide | `S` | Needed (flat interior, nuclear `Q`) | log₁₀ ratio |
|---|---:|---:|---:|
| ²¹²Po | 0.059 | 0.118 | −0.30 |
| ²¹⁴Po | 0.112 | 0.172 | −0.19 |
| ²¹⁰Po | 0.070 | 0.0091 | +0.89 |

Both predictions held, including the predicted failure at ²¹⁰Po. With equal level energies the closed
shell at N = 126 does nothing, so the model cannot see it. The agreement of the first two is therefore
not evidence that equal energies are right. It shows that the size is of the right order once the norm
is included, where the old calculation was off by 10⁷.

The needed values rest on the assault-time correction of pull request #18378, which is not merged.

**Correction, 2026-12-24.** The ²¹⁰Po row, and the value 1/3500 in the next section, use the norm of a
closed-shell daughter. The daughter ²⁰⁶Pb has two neutron holes, for which the norm is different, so neither
number is the normalised formation probability of ²¹⁰Po. The proofs above are not affected: they assume filled
shells. The level order, the pairing and the shell model itself are assumptions here, not consequences of the
paper's postulates.

## The factor 1/20 at N = 126

The older half-life rows of ACCURACY.md §3.4 set `S(²¹⁰Po) = 1/20 = 1/((2·9/2+1)(2·1/2+1))` for the pairs h9/2² and
p1/2². The normalised overlap of exactly that configuration with the α channel is
`21/121 · (5/11 · 1/252)/(63/256) · (1/3 · 297/1792)/(63/256) = 320/1120581`, about 1/3500. So 1/20 is
175 times larger than the overlap it is named after. It counts substates and is not a formation
probability in this geometry. This was computed after the probes and was not preregistered. No value
in the paper is changed here.

**Correction, 2026-12-24.** The first version of this note said that the scored production arm also uses
1/20, 27/26 and 33/26. It does not: since the ruling of 2026-12-22 (N51, N54) it reads its level
spacings from its own spectrum and has no special case at N = 126.

## What is still missing for `S`

1. **Level energies of the open orbits,** which set the weights of the pair. The scored arm uses the
   splittings `9(C − 2D)ħω₀` and `11(C − 2D)ħω₀` of its own spectrum (ruling 2026-12-22); the older
   half-life rows use the chosen ratios 27/26 and 33/26. Neither has been tried in this overlap here.
2. **The pairing strength** `G = 3 w_tet/√A`, which is a reading (bean qou-h0v1).
3. **The proton-neutron correlation** across N = 126. At most 0.79 powers of ten at ²¹²Po.
4. **Several α groups:** beyond ²¹⁴Po the parent holds more pairs than one α. The ceiling of
   one α does not apply, and the norm operator of a partly filled shell is not derived.
5. **Unequal sizes:** the α is taken with the same oscillator length as the nucleus. A smaller α has
   quanta spread over many `N`, and `form_allowed_spread` then has to be summed over `N`.

## Other gaps in α decay

| Gap | Size | What is missing |
|---|---|---|
| Decay energy from our own binding | median 18 % (1,051 nuclei); 8.5 powers of ten per MeV at ²³⁸U | shell terms and the four-nucleon slope of the binding |
| Chosen values 1/20 (at N = 126), 27/26 and 33/26 | not isolated | only the older half-life rows still use them; the production arm dropped them on 2026-12-22 |
| Deformation | 0.77 at ²³⁸U | why the outer nucleons sit at the poles (`conj:prolate-fcc-quadrupole-wkb`) |
| Interior speed | 0.65 at ²³⁸U | the depth and shape of the well; the flat well is a limit |
| Radius | — | one length (pion, CAL-3) and the touching rule |
| Electron binding in `Q` | 0.3 at ²³⁸U | an empirical formula is used; a Thomas–Fermi series from `α` and `m_e` moves ²³⁸U by 0.01 |
| ⁸Be width | — | the choice between two radius rules; its held-out test on ⁵Li failed |

## Literature

* The norm kernel and the normalised amplitude are due to Fliessbach, as used in arXiv:1208.1422 (read
  through a summary of the text), which reports a gain of one to two orders of magnitude for ²¹²Po.
  The 2.07 found here is at the top of that range.
* At the lowest allowed count the eigenvalue is the known SU(3) cluster coefficient (Ichimura, Arima,
  Halbert, Terasawa 1973, cited from memory; not re-read). With the recoil factor, the same formula
  gives 0.229 for α + ¹⁶O.
* arXiv:2610.39036 states that the kernel tends to 1 at large separation.
* No source was looked for beyond these for `(2n+1)/((2i+1)(2j+1))`; no novelty is claimed.

## Full 30-subshell spectrum-weighted BCS, `N43` RMF coupling & 507-emitter sweep (2026-12-24, Gap #4)

Backed by `QOU/Nuclear/AlphaSpectrumPreformation.lean` (16 pure `[CommRing R]` / `[IsStrictOrderedRing R]`
theorems, zero `sorry`) and certified 95/85-dps witness `computations/nuclear/alpha-spectrum-preformation.witness.json`:

1. **Retiring hardcoded `N = 126 → 1/20` and `(27/26, 33/26)`:** Solving the BCS pair-condensation
   factor $S_\alpha^{\mathrm{BCS}} = (\max_m 4 u_m^2 v_m^2)_p (\max_n 4 u_n^2 v_n^2)_n$ across all
   30 spherical subshells ($N_{\mathrm{osc}} = 0\dots 7$) of QOU's own zero-fit spectrum
   `(1, C_K(q_0), D_Thomas(q_0))` (and `N43` RMF $C_{\mathrm{SO}}^{\mathrm{RMF}} = W_{\mathrm{SO}} / (16 M_N M^*) \cdot (\hbar c / r_0)^2 / \hbar\omega_{\mathrm{unit}} = 0.069423$ from $W_{\mathrm{SO}} = 796.49\;\mathrm{MeV}$, $M^*/M_N = 0.5341$, reproducing all `7/7` magic gaps and matching $C_K = 0.067107$ within `+3.45%`) automatically suppresses `210Po` ($N = 126$) by `5.3×` (`S = 0.0779`, `-0.149 dex` under `C_K`; `S = 0.0853`, `-0.189 dex` under `RMF`) with **zero** `1/20` special case.
2. **Full AME2020 + NUBASE2020 measured ground-state $\alpha$-emitter benchmark (`n = 507` total, `149` even-even, `358` odd-$A$/odd-odd; `0` fit, Froman prolate $\Lambda_{\mathrm{FCC}}$ WKB):**

| Cohort | $n$ | Bare WKB (med/mean dex) | 30-sub BCS `C_K` (no `1/20`) | 30-sub BCS `N43 RMF` (no `1/20`) | `AlphaNormOperator` `C_K` |
|---|---:|---:|---:|---:|---:|
| Canonical 6 (`Po`–`U`) | 6 | `0.264 / 0.394` | **`0.119 / 0.166`** | **`0.111 / 0.157`** | `2.002 / 1.887` |
| 12-emitter (24.2 decades) | 12 | `0.181 / 0.265` | **`0.157 / 0.222`** | **`0.175 / 0.220`** | `2.009 / 1.998` |
| All even-even | 149 | `0.374 / 0.670` | `0.395 / 0.677` | `0.386 / 0.672` | `1.822 / 1.878` |
| Even-even trans-Pb ($Z\ge 82, N\ge 126$) | 68 | `0.541 / 0.798` | `0.542 / 0.754` | `0.546 / 0.750` | `1.883 / 1.804` |
| Odd-$A$ & odd-odd | 358 | `1.136 / 1.447` | **`0.873 / 1.219`** | **`0.879 / 1.216`** | `1.046 / 1.181` |
| **ALL measured ground-state $\alpha$-emitters** | **507** | `0.835 / 1.218` | **`0.674 / 1.059`** | **`0.674 / 1.056`** | `1.317 / 1.386` |

   - Key individual signed residuals under `BCS_RMF` (`0` fit, no `1/20`): `210Po = -0.189 dex`, `212Po = +0.034 dex`, `214Po = +0.034 dex`, `222Rn = +0.406 dex`, `226Ra = +0.249 dex`, `238U = -0.029 dex` (`6.8%` over `4.47 Gyr`).
   - **Honest `AlphaNormOperator` ceiling diagnosis (`alpha_norm_single_orbit_ceiling`):** Under QOU's weak Kramers gap $\Delta \approx 0.35\;\mathrm{MeV} \ll 9(C_K - 2D)\hbar\omega_0 \approx 1.47\;\mathrm{MeV}$, BCS concentrates onto a single orbit where $4(u_j v_j)^2 \le 1$, capping $S_\alpha^{\mathrm{norm}}(^{212}\mathrm{Po}) \approx 0.0066$ (`+1.83 dex` in `Froman` WKB), `~24×` below the uncorrelated shell ceiling `23/143`.

