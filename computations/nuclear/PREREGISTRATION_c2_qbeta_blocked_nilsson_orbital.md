# Preregistration: C2, `Q_β⁻` blocking with the odd nucleon's Nilsson orbital chosen from the model's own level order (`qou-ik28`)

- **Date (UTC):** 2026-12-10
- **Branch:** `claude/c2-qbeta-blocked-nilsson-orbital-2026-12-10`
- **Bean:** `qou-ik28`
- **Owner card (verbatim, 2026-12-10):** *"C1 + C2 nuclear arms (Recommended)"*. The brief: choose the blocked Nilsson orbital from the model's own level ordering (**never the measured ground-state spin, enforced in code**) and log the chosen orbital per nuclide in the witness.
- **Built on:** production arm_4, `computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py` → `lipkin-nogami-shared-core-qbeta-qalpha.witness.json`, arm `arm_4_combined_ln_shared_hf_pauli_y1` (`Q_β⁻` 1,013 unified median 9.705 %, 1,009 canonical 9.631 %).
- **Producer (authored after this commit):** `computations/nuclear/c2_qbeta_blocked_nilsson_orbital_probe.py` → `c2-qbeta-blocked-nilsson-orbital.witness.json`.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. 95 / 85 dps, no float64. AME2020 enters only at the comparison.

## 0. Why this is not a re-run (earlier arms)

| Earlier arm | What it did | Result |
|---|---|---|
| `PREREGISTRATION_shared_alpha_octupole_and_gm_spin_qbeta.md` arm_7 (`gm_signed_lande_nordheim_spin_projected`, #13336) | signed Gallagher–Moszkowski coupling with the subshell-**averaged** spin `s̄_jj` | `Q_β⁻` 9.741 → 9.727 % |
| `nilsson-oddodd-qbeta-and-translead-qalpha.md` (w7a2) | Nilsson-damped shell table, GM odd-odd | no orbital selection |
| arm_4 (production) | odd-A pairing step `pair_four_parity(…) = 0`: the odd nucleon sits at exactly `Δ` above the even core whatever the level structure; GM uses `s̄_jj` | — |

No earlier arm chooses an orbital. In arm_4 every odd system pays exactly the gap, as if a level always sat at the Fermi energy. C2 makes the odd nucleon block the lowest quasiparticle of the model's own deformed spectrum.

## 1. The blocked orbital (fixed here)

For a nucleus `(Z, N)` in arm_4's bulk phase, `A = Z + N`, and each species `τ` with an odd count `M_τ`:

- **Spectrum.** Arm_4's own 98 Kramers doublets (`CHAMBER_ORDERED_SUBSHELLS_30`, its `unit_doublets_98` table), deformed by arm_4's own first-order law at the nucleus's own arm_4 shape:
  `e_k = ħω₀^BM(A) · (e₀,k + β₂^eff(Z, N) · q_split_k)`, with `β₂^eff` from arm_4's `beta2_beta4_eff(Z, N, use_ln = True)` and `q_split_k = (N_osc + 3/2)√(5/4π)(3(2r+1)² − 4Ω²)/(4Ω² − 1)`, `K = r + ½`.
- **Gap.** `Δ_τ = get_ln_sph(M_τ, A)["delta_ln"]`, arm_4's species Lipkin–Nogami gap.
- **Fermi level.** The BCS number equation of the even core, `Σ_k (1 − (e_k − λ)/√((e_k − λ)² + Δ_τ²)) = M_τ − 1`, solved with 40 dyadic steps on `[e_min − 30Δ, e_max + 30Δ]` and then 4 tangent steps. These are fixed counts with no root-finder call.
- **Choice.** `k* = argmin_k E_k`, with `E_k = √((e_k − λ)² + Δ_τ²)`. Ties within `10⁻⁶⁰` go to the lower `e_k`, then the lower table index. The function receives only `(M_τ, A, β₂^eff)`. **No measured spin, parity or level enters.** The AME2020 file carries no spin field. The producer also strips any key containing `spin`, `jpi` or `parity` (case-insensitive) from every loaded record and asserts that none was present. No NUBASE file is opened.
- **Blocking energy.** `δB_τ = −(E_{k*} − Δ_τ) ≤ 0`, the excess of the blocked quasiparticle over the gap that arm_4 already charges. `δB(Z, N) = Σ_{τ odd} δB_τ`.

## 2. Arms (`selected = "none"`, both reported)

| Arm | Change to arm_4's bulk isobaric operator `eval_q_beta_neutral` |
|---|---|
| `arm_4_production_reference` | none (recomputed; must equal the production witness to 10⁻⁶⁰) |
| `arm_c2a_blocked_lowest_quasiparticle` | `Q_β⁻ += δB(Z+1, N−1) − δB(Z, N)` |
| `arm_c2b_blocked_qp_plus_orbital_gm_spin` | c2a, plus the odd-odd GM shift uses the chosen orbital's spin projection `s_τ = ±2K*/(2l+1)` (`+` for `j = l + ½`, `−` for `j = l − ½`) in place of the subshell average `±s̄_jj`, in the same `gm_signed_nordheim_shift` formula |

The light simplicial transitions (non-bulk phase, two-mass subtraction) are unchanged in every arm. Binding and `Q_α` are not changed: C2 acts only in the `Q_β⁻` operator. They are not re-scored.

## 3. Outputs (witness)

- Per arm: `Q_β⁻` medians (%, keV) on 1,013 unified and 1,009 canonical; by class odd-A, ee→oo, oo→ee and near-magic; signed median `Q_pred − Q_AME` (keV) per class; exothermic count.
- Per nuclide with an odd species in the bulk `Q_β⁻` set: `Z, N, τ, M_τ, β₂^eff`, the chosen orbital `(N_osc, l, j, K)` with its label (for example `1i13/2 K=7/2`), `e_{k*} − λ`, `E_{k*}`, `Δ_τ`, `δB_τ`.
- Assertions: arm_4 reference reproduces production; no spin-type key was loaded; every `k*` is the argmin (rechecked independently).

## 4. Expected outcome and what refutes it (written before any run)

- **Expected.** `δB` is small (≲ 100 keV) for mid-shell deformed nuclei, where levels are dense near `λ`. It is large (up to a few hundred keV) for odd nucleons just above or below a closure, where `λ` falls in a gap. Odd-A `Q_β⁻` should improve in the classes where the parent's or daughter's odd nucleon crosses a closure. Estimate only: the odd-A class median falls by a fraction of a point and the headline by less. A cancellation between parent and daughter terms could make the effect small.
- **Refuted (reported as negative, not tuned) if** the odd-A class median of c2a does not fall below arm_4's, or the 1,009 canonical median rises.
- Either way, nothing is promoted. The production row stays arm_4 until the owner rules on *"promote to production?"*.

## 5. Literature

Nilsson, Dan. Mat. Fys. Medd. 29 no. 16 (1955); Bohr & Mottelson vol. II (1975), ch. 5 and 6 (one-quasiparticle states, blocking); Soloviev, *Theory of Complex Nuclei* (1976) (blocking in deformed nuclei); Gallagher & Moszkowski, Phys. Rev. 111 (1958) 1282 (odd-odd coupling rule); Bender, Rutz, Reinhard, Maruhn, Eur. Phys. J. A 8 (2000) 59 (odd–even staggering and blocking).
