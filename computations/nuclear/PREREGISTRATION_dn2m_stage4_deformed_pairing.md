# Preregistration: dn2m stage 4, Lipkin–Nogami pairing on the deformed oscillator levels (`qou-dn2m`)

- **Date (UTC):** 2026-12-11, written and committed before any run.
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (draft PR #13543).
- **Why:** The stage 3′ diagnosis (thread reply, 19:59Z Dec 11) found the shell energies too large: −16.3 MeV at ²⁰⁸Pb and +15.4 MeV at Z = 70, N = 100. The Strutinsky step of `deformed_oscillator_dn2.shell_corrections` fills the levels sharply. Production arm_4 has Lipkin–Nogami (LN) pairing, but only inside its spherical table.
- **Request:** the coordinator relayed "item 1": pairing on the deformed spectrum, with the corpus pairing strength, inside c1b. Carl's decision card cmsg_01CLiYvjTLE97k3bqmy2GDQM4FnS23QJBT1wqURBMzgEZY is still open.
- **Nothing is adopted.** Promotion needs the owner's own tap.

## 0. What is held fixed (stage 3′)

The following are byte-for-byte the stage 3′ producer's (`dn2m_stage3prime_full_range_certified_probe.py`):
- the scope `S_full` (1,190 nuclides, 1,051 emitters);
- the grid (174 points), κ = 1, `P_2(ρ²Y40)`, `N_max = 26`;
- the Strutinsky shell correction `δe` (order 6, width 1.2 ħω₀);
- the drop stiffnesses c₂ and c₄;
- arm_4 and its parts;
- the scoring.

## 1. The pairing correction δP (all rules copied from production arm_4's spherical LN table)

For each nuclide `(Z, N)` in `S_full`, each grid point `g` and each species with particle number `M`:

1. **Levels:** the Kramers-doublet energies `e_k(g)` in ħω₀ units, from the same diagonalisation that gives `δe`.
2. **Mean gap:** `Δ̄ = 3·w_tet/√A` (production's `pu`), divided by `ħω₀(A) = hw_bm_pref·A^(−1/3)` into ħω₀ units.
3. **Window:** production's ±10 doublets around the sharp Fermi gap, `jf = M/2` for even M.
4. **Smoothed density:** Gaussian, width 1 ħω₀, order 0 (production's `g_tilde`). It is summed over all doublets at the sharp midpoint `ef_mid`, with `d̃ = 1/g̃`.
5. **Strength:** `G = 1 / Σ_{m=1..10} 1/√(((m−½)d̃)² + Δ̄²)` (production's `g_pair_ref`).
6. **LN on the discrete window:** production's iteration (10 outer Picard steps, 24 bisections at step 0, 4 Newton steps on λ₁, the λ₂ clamp to [0, G/4], half-step damping). It gives `E_LN = Σ2e_k v_k² − Δ²/G − λ₂·4Σu_k²v_k²`. The correlation energy is `E_corr = E_sharp,win − E_LN ≥ 0`.
7. **Smooth reference:** the same LN on production's uniform ladder `(i − jf + ½)·d̃`, with the same window and G. It gives `Ẽ_corr`.
8. **Pairing shell correction:** `δP = −(E_corr − Ẽ_corr)`, in ħω₀ units. This is the standard Strutinsky pairing correction (Brack et al., Rev. Mod. Phys. 44 (1972) 320; Möller–Nix), with production's own G and reference ladder.
9. **Odd M:** `δP(M) = ½[δP(M−1) + δP(M+1)]` at the same nuclide's Δ̄. This is production's odd-M rule in `get_ln_sph`.
10. **Arithmetic:** binary64. This is the same declared deviation as `δe`. Production's step counts are a fixed rule and are kept: 10 damped outer steps on the discrete window, 8 on the ladder. The final gap residual `|G·Σu_kv_k − Δ|/Δ̄` is reported (max and median); it is not iterated further. Values enter the 95-dps pipeline as exact decimal strings. *(Amendment A0, before any run: the earlier draft of this item asked for convergence to 1e-12, which conflicts with copying production's fixed iteration. Production's rule wins.)*

## 2. Arms

- **c1bP (primary).** c1b with `δe → δe + δP` for both species at every grid point. Both the minimiser and the binding use it:
  - `E(g) = E_LD(g) + ħω₀·Σ_species[δe(g) + δP(g)]`;
  - `B = b_core − ħω₀·Σ[δe + δP](g*) − E_LD(g*)`.
  - `b_core` keeps production's odd-even `pair_four_parity` term. That term is the macroscopic average pairing, and δP is its microscopic correction.
- **c1aP (diagnostic).** c1a with the deformation energy re-minimised using `δe + δP` differences from the spherical point.
- c1b and c1a are re-reported unchanged as references. arm_4 is the production reference.

## 3. Unit check (must pass, or the run is void)

**u_P:** the binary64 LN routine is given production's own inputs: the spherical level list `lvls_sph_98`, `ef_mid`, `Δ̄_ref` and `ħω_ref` at A = 150. For every even M = 4..190 it must reproduce production's 95-dps `e_corr_ratio` and `deff_unif`, to relative 1e-6 (absolute 1e-9 where production's value is 0). This checks that the code is production's rule. Separately reported, not gating: the difference in `g̃` between production's truncated 98-doublet list and the oscillator's N_max = 26 list at g = 0.

## 4. Predictions (stated before the run; physics, not scores)

- **P1:** δP has the opposite sign to δe at closed shells. At ²⁰⁸Pb, `ħω₀(δe + δP)` is closer to zero than −16.3 MeV.
- **P2:** the median |E_def| in A 150–180 for c1bP is below c1b's (computed from the stage 3′ per-nuclide minima in the same way).

## 5. Refutations of c1bP (any one fires: refuted)

- **(i)** The c1bP `Q_α` 1,051 median is above arm_4's 18.44 %.
- **(ii)** The c1bP binding 2,548 median is above arm_4's 0.556 %.
- **(iii)** More than half the deformed nuclides sit on a grid boundary.
- **(iv)** u_P fails, or an LN solve returns a non-finite value. That voids the run rather than refuting it.

Medians are reported for every band of stage 3′. The comparison with c1b (Q_α 21.46 %, binding 0.524 %) is reported, not used to select. No parameter is tuned. If c1bP is refuted, nothing changes; if it survives, it goes to the owner on a card.
