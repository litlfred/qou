# Preregistration: C3, Otsuka tensor monopole on the heavy subshells `1h11/2(p)`–`1h9/2(n)` / `2f7/2(n)` (`qou-sgx8`)

- **Date (UTC):** 2026-12-10
- **Branch:** `claude/c3-otsuka-tensor-monopole-heavy-2026-12-10`
- **Bean:** `qou-sgx8`
- **Owner card (verbatim, 2026-12-10):** *"C3 + C5"*. C3 is taken after C1 and C2, as briefed: the same law as #13335 with no new constant, ablated on all `Q_α` and the 2,548 bindings.
- **Built on:** production arm_4, `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` → `lipkin-nogami-shared-core-qbeta-qalpha.witness.json`, arm `arm_4_combined_ln_shared_hf_pauli_y1` (binding 0.556 %, `Q_α` 18.436 %).
- **Producer (authored after this commit):** `computations/nuclear/c3_otsuka_tensor_monopole_heavy_probe.py` → `c3-otsuka-tensor-monopole-heavy.witness.json`.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. 95 / 85 dps, no float64. AME2020 enters only at the comparison.

## 0. Why this is not a re-run

| Earlier arm | What it did | Result |
|---|---|---|
| #13335 (qou-w5n3) `otsuka_monopole_tensor_pf_probe.py` | the tensor-monopole variance law on the sd/pf shells, `A = 17..56`, on the #13281 baseline | A = 17–56 mean binding 2.62 → 1.75 %; ⁵⁶Fe −3.48 % → +0.27 % |
| arm_4 (production) | no tensor monopole term at any `A` | — |

The law has never been evaluated on the heavy subshells or on top of arm_4.

## 1. The law (fixed here, taken unchanged from #13335)

`ΔB_tensor(Z, N) = (V₀ J₂ / (2A)) · (U_p − U_n)²`, added to the arm_4 binding of every bulk-phase nucleus. Here:

- `V₀ = (g_A⁽⁰⁾/(2 f_π^ħq))² m_π³/(12π)`, with `g_A⁽⁰⁾ = (5/3)[3]_{q₀}/[2]_{q₀}²` and `f_π^ħq = ħ_q(q₀) m_p(q₀)`, and `J₂ = 3 ln η − (3/2)(1 − η⁻²)` with `η = (√3/2) m_p(q₀)/m_π`. This is #13335's primary arm (`hbar_q_exp_T0`, `v0_ope_hbar_q`, `j2_radial_bare`), the arm it declared before its own run. The alternative `[9]_q` / Reeb scale is **not** evaluated, so no variant is chosen against data.
- `U_τ = Σ_doublets (2l·n_> − (2l+2)·n_<)/(2l)` is #13335's cleared spin-unsaturation order parameter, with `n_>` and `n_<` the occupations of the `j = l ± ½` partners, filled in **arm_4's own subshell order** (`CHAMBER_ORDERED_SUBSHELLS_30`).
- Only the tensor-variance piece of #13335 is used. Its open-subshell quadrupole and `T = 0` condensate pieces are not tensor-monopole terms and are excluded.

## 2. Arms (`selected = "none"`, all reported)

| Arm | `U_τ` summed over |
|---|---|
| `arm_4_production_reference` | none (recomputed; must equal the production witness to 10⁻⁶⁰) |
| `arm_c3a_named_heavy_doublets` | protons: the `1h` doublet `(N_osc = 5, l = 5)`; neutrons: the `1h` doublet `(5, 5)` and the `2f` doublet `(5, 3)`. These are the pairs the bean names. |
| `arm_c3b_all_doublets` | every `l ≥ 1` doublet of both species, which is exactly #13335's law |

`Q_α = B(Z−2,N−2) + B(⁴He) − B(Z,N) + ΔB_e^TFSD(Z)`, from the arm's binding map. `Q_β⁻` uses arm_4's direct isobaric operator, which does not read the binding map, so it is unchanged by construction and not re-scored.

## 3. Outputs

Per arm: binding 2,548 median and mean %; binding medians by `A` band (`< 56`, 56–149, 150–209, `≥ 210`); `Q_α` medians on 1,051, `A ≥ 150`, 150–179, 180–209 and `≥ 210`; signed `Q_α` medians per band; the rare-earth α island ¹⁴⁸Sm, ¹⁵²Gd, ¹⁵⁴Dy and ²¹⁰Po, ²¹²Po (predicted, AME, per cent); `ΔB_tensor` at ²⁰⁸Pb, ¹³²Sn and ¹⁵⁴Dy. Unit checks in arm_4's subshell order: `U = 0` at the spin-saturated closures 8, 20 and 40; `U = 8` at 28 (closed `1f7/2`); `U = 10` at 50 (closed `1g9/2`); `U = 12` at 82 (closed `1h11/2`, empty `1h9/2`).

## 4. Expected outcome and refutation (written before any run)

- **Expected.** The bean's estimate is that about 350 keV of subshell error on the rare-earth α island becomes about 16 % on `Q_α ≈ 2.2 MeV`. The 150–179 `Q_α` band should improve in c3a. The effect on the binding median should be small, because the term is a few MeV at most against `B ≈ 1–1.6 GeV`.
- **Refuted (reported, not tuned) if** the 150–179 `Q_α` median of c3a is not below arm_4's, or the binding 2,548 median rises by more than 0.05 points.
- Nothing is promoted. The production row stays arm_4 until the owner rules *"promote to production?"*.

## 5. Literature

Otsuka, Suzuki, Fujimoto, Grawe, Akaishi, Phys. Rev. Lett. 95 (2005) 232502 (tensor monopole); Otsuka et al., Phys. Rev. Lett. 104 (2010) 012501; Otsuka, Gade, Sorlin, Suzuki, Utsuno, Rev. Mod. Phys. 92 (2020) 015002 (shell evolution).
