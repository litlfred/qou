# Preregistration: dn2m stage 1, the full deformed oscillator with ΔN = 2 mixing: boundedness, convergence in `N_max`, and the Strutinsky plateau (`qou-dn2m`)

- **Date (UTC):** 2026-12-11
- **Branch:** `claude/dn2m-deformed-oscillator-2026-12-11` (from `main` at 82523a7fc5a).
- **Bean:** `qou-dn2m`, opened on the owner card (verbatim, 2026-12-11): *"Close; bean for ΔN=2 mixing (Recommended)"*. Parent `qou-10v9`; follows the refuted `qou-9t44` (C1 #13422, C1′ #13426).
- **What this stage is.** A model-only check. **No AME quantity is read.** It decides whether a convergent shell correction exists for the full deformed oscillator. Only if stage 1 passes is stage 2 (the scoring arm: C1's `E_def`, grid, scope and arms on the stage-1 spectrum, scored on 1,051 `Q_α`, 2,548 B and 1,009 `Q_β⁻` against arm_4) preregistered, in a separate file, before it runs.
- **Anti-fit:** `NO FITTING, EXCEPT CAL-1/2/3`. `fitted_parameters = 0`, `selected = "none"`. Every constant below is fixed in this file before the first run. Nothing is changed after seeing a result; a failed check is reported as the outcome.
- **Run discipline:** under `heavy.lock` at `nice -n 19`, checkpointed per (grid point, `N_max`) row.

## 0. Why C1 and C1′ did not converge, and what changes here

C1 used the single-j projection `h_def = −4 (N + 3/2)[β₂(cos γ Y₂₀ + (sin γ/√2)(Y₂₂ + Y₂₋₂)) + β₄ Y₄₀]`. Two facts, both fixed before any run of this stage:

1. **The factor 4 is four times the deformed-oscillator coupling.** The `(N + 3/2)` is the in-shell diagonal of `ρ² = r²/b²`. So C1's operator is the in-shell projection of `−κ ρ² Σ α Y` with `κ = 4`. (Checked against the library's Wigner–Eckart elements: C1's diagonal divided by `(N + 3/2)⟨Y₂₀⟩_{jK}` is ≈ −4 on every subshell.) The production arm_4 never applies this law: its `q_split_unit` is computed and never read (`lipkin_nogami_shared_core_qbeta_qalpha_probe.py`, lines 388–406; no other use). So `κ = 4` is not an arm_4 constant.
2. **With `κ = 4` the full operator is unbounded below on the C1 grid.** The potential is `½ρ² f(Ω)` with `f = 1 − 2κ[…]`. On the symmetry axis at `γ = 0`, `f = 1 − 2κ(β₂ Y₂₀(0) + β₄ Y₄₀(0)) = 1 − 8(0.6308 β₂ + 0.8463 β₄)`, which is negative for `β₂ > 0.198` at `β₄ = 0`. A potential that is negative-definite along a ray has no ground state. Any `N_max`-truncated diagonalisation then runs to −∞ as `N_max` grows, through exactly the ΔN = 2 couplings this bean asks for. The single-j projection hides this, but the C1′ non-convergence (≈ 0.45 MeV per shell) is its in-shell shadow.

**The derived coupling is `κ = 1`.** The equipotential surfaces of `½ρ² f(Ω)` are `r(Ω) = r₀ f(Ω)^{−1/2} = r₀(1 + Σ α_λμ Y_λμ + O(α²))` when `κ = 1`. That is the Bohr surface `R(Ω) = R₀(1 + Σ α Y)` whose `β₂, β₄` the drop term of `E_def` (`c₂ (5/4π) β₂² + c₄ (9/4π) β₄²`, Bohr–Wheeler) already uses. With `κ = 1` the same `β` means the same shape in the drop and in the shell part. This is the standard Nilsson/deformed-oscillator normalisation (`−(2/3) ε ρ² P₂` with `ε = (3/2)√(5/4π) β` to first order is `−β ρ² Y₂₀`), and it is derived, not fitted. **Primary arm: `κ = 1`.** `κ = 4` is carried only as the S1 diagnostic `kappa4_c1_reference` (§2), so the comparison with C1 is on record.

## 1. The Hamiltonian (fixed)

Units: `ħω₀` for energies and the oscillator length `b` for lengths. Basis: spherical oscillator states `|N l j m⟩`, `N = 0..N_max`, `l = N, N−2, …`, `j = l ± ½`. For a grid point `g = (β₂, γ, β₄)`:

```
H(g) = s(g) · H_osc(f_g)  −  2 C_K  l·s  −  D ( l² − N(N+3)/2 )

H_osc(f) = ½ p² + ½ ρ² f(Ω),   f_g(Ω) = 1 − 2κ [ β₂ (cos γ Y₂₀ + (sin γ/√2)(Y₂₂ + Y₂₋₂)) + β₄ Y₄₀ ],   κ = 1
```

- **Spin-orbit and `l²` strengths are arm_4's, unchanged:** `C_K = ρ_{q₁}(q₀)(q₀ − 1)/2 = 0.06710737577…` (proton pin), `D = 11/500`. At `g = 0`, `H` is diagonal with eigenvalues `N + 3/2 − D(l(l+1) − N(N+3)/2) − C_K·(l or −(l+1))`, which is arm_4's `½ twice_nilsson_centroid(1, C_K, 11/500, ·)` plus the constant `3/2`. A constant shift does not change `δe`.
- **The `⟨l²⟩_N` subtraction is kept.** `l²`, `l·s` and the `N` in `N(N+3)/2` are the spherical-basis operators: diagonal in `|N l j m⟩`. No `N`-dependence is put into `D`. (Bengtsson–Ragnarsson `μ_N` is prior art only, not an input.)
- **Volume conservation.** `s(g) = [ (1/4π) ∮ f_g^{−3/2} dΩ ]^{1/3}`. The equipotential volume of `½ρ² f` is proportional to `∮ f^{−3/2} dΩ`. Replacing `f` by `s² f` keeps it equal to the spherical volume, and `spec H_osc(s² f) = s · spec H_osc(f)`. Because `l²` and `l·s` are angular they commute with the dilation that relates the two, so the definition above is the volume-conserving one, up to the dilation of the `N(N+3)/2` constant, which is defined in the fixed `ω₀` basis as written. `s(g)` is computed by Gauss–Legendre (θ, 96 nodes) × trapezoid (φ, 192 nodes) quadrature, exact for this smooth integrand to far below the 1 keV tolerance.
- **Every coupling of `H_osc` is kept.** `ρ² Y_λμ` has radial elements `ΔN = 0, ±2`, `Δl = 0, ±2` and angular elements by Wigner–Eckart (Racah 3j and 6j, exact formulas), all `Δl`, `Δj` included. Nothing is projected. The only truncation is `N ≤ N_max` in the spherical shell number.
- **Blocks.** Parity `(−1)^N` and the Kramers class `m ∈ {½, −3/2, 5/2, …}` (the operators couple `Δm = 0, ±2` only). At axial points (`β₂ = 0`, `γ = 0°`, `γ = 60°`) the same blocks are used; no further reduction is assumed. Each eigenvalue of a Kramers-class block is one doublet.
- **Same spectrum for protons and neutrons,** as in arm_4 and C1.

### Precision (stage 1 only, declared)

Stage 1 is a model-only diagnostic whose tolerances are 1 keV ≈ 1.3 × 10⁻⁴ ħω₀(176). Matrix elements are built in exact or 50-digit arithmetic and rounded once to binary64. Eigenvalues come from LAPACK `dsyevd` (`numpy.linalg.eigvalsh`). The error is bounded a posteriori per block by `|Δλ| ≤ ‖H_exact − H_64‖_F + c·n·u·‖H‖_2` (Weyl plus the backward-stable bound, `u = 2⁻⁵³`, `c = 10`), reported in the witness. The run is invalid if any bound exceeds 10⁻⁸ ħω₀. The stage-2 scoring producer is held to the repo's precision rules (95 / 85 dps) and refines the eigenvalues it uses; that is part of stage 2's own preregistration.

## 2. S1: boundedness (fixed)

At each of the 174 C1 grid points, and also with `κ = 4` as the diagnostic `kappa4_c1_reference`:

- **(S1a) Potential.** `min_Ω f_g(Ω) > 0` on a 361 × 721 (θ, φ) mesh, with a margin of 10⁻³. If this fails, the potential is unbounded along some ray and the full spectrum has no lower bound. This is expected to fail for `κ = 4` and to pass for `κ = 1` (by hand: `f ≥ 1 − 2(0.35·0.6308 + 0.12·0.8463) = 0.356` at the worst prolate corner).
- **(S1b) Shell by shell.** At the eight corners `β₂ = 0.35`, `γ ∈ {0°, 20°, 40°, 60°}`, `β₄ ∈ {−0.08, 0.12}`: `e_min(N)`, the lowest eigenvalue of `H` restricted to shell `N` (its ΔN = 0 block), for `N = 0..N_cap`. Pass if `e_min(N) > e_min(N − 1)` for every `N ≤ N_cap`.
- **(S1c) Ground level of the full truncation.** At the same corners, `e₀(N_max)`, the lowest eigenvalue of the full `H` (ΔN = 2 included), for `N_max = 12..N_cap`. Pass if `|e₀(N_cap) − e₀(N_cap − 2)| · ħω₀(176) < 1 keV`.
- **What S1 cannot show, stated now.** With constant `D` the spherical spectrum is not bounded below as `N → ∞`: the lowest level of shell `N`, `N − D(N² − N)/2 − C_K N`, rises until `N ≈ 42.9` and returns to the Fermi region (≈ 6.5 ħω₀) only near `N ≈ 78`. So "bounded below" is checked up to the cap, which is set well below that turnover (§3).

## 3. S2: convergence in `N_max` (fixed)

`δe(M; g; N)` is the Strutinsky shell correction of `M` particles on the Kramers doublets of `H(g)` truncated at `N_max = N`, with C1's Strutinsky definition (Gaussian width `γ_s = 1 ħω₀`, curvature order 2, odd `M` singly occupies the last doublet, smoothed Fermi level solved to 10⁻¹² in the particle number). Particle numbers: C1's 53 (`M = 70..90, 96..127`). Grid: C1's 174 points.

```
Δ(N) = max over g, M of | δe(M; g; N) − δe(M; g; N − 1) | · ħω₀(176),     ħω₀(176) = 7.7134242078 MeV (C1's value).
```

- **Converged at `N*`:** the first `N ≥ 13` with `Δ(N) < 1 keV` **and** `Δ(N + 1) < 1 keV`. Two consecutive steps, because adding shell `N` changes only the blocks of parity `(−1)^N`.
- **Cap `N_cap = 32`.** Why: (i) the spherical per-shell minimum keeps rising up to `N ≈ 42.9` (the turnover of arm_4's `l²` law, computed from `C_K` and `D` above), so a cap of 32 is ten shells inside the range where added shells lie above the ones before; (ii) at 32 the largest block has about 3,300 states, which LAPACK handles in seconds, so the full scan fits one heavy-lock slot. Reaching the cap unconverged fires refutation (a). The cap is never raised after the fact.
- **Evaluation order (no effect on the verdict).** Grid points by decreasing `β₂`, then `|β₄|`, then `γ`; all `M` at each point. The scan of an `N` stops at its first difference ≥ 1 keV.

## 4. S3: the Strutinsky plateau (fixed)

At `N_max = N*` (or at `N_cap` if S2 failed, reported only), for every `(g, M)`, compute `δe` on `γ_s ∈ {0.80, 0.85, …, 1.60}` (17 widths) at curvature orders `2, 4, 6`. The order-`2m̄` smoothing function is `f(t) = π^{−1/2} e^{−t²} Σ_{m=0}^{m̄} a_{2m} H_{2m}(t)`, `a_{2m} = (−1)^m / (4^m m!)` (Brack et al. 1972), with closed-form occupations and energies through `∫ H_n e^{−t²} = −H_{n−1} e^{−t²}` and `t H_n = ½ H_{n+1} + n H_{n−1}`. At order 2 this reproduces C1's formulas exactly.

- **Plateau at `(g, M, order)`:** an interval of length ≥ 0.30 ħω₀ inside [0.80, 1.60] on which `(max − min) δe · ħω₀(176) ≤ 100 keV`.
- **Stage 2's Strutinsky (decided by this rule, not by results on data):**
  - C1's setting (`γ_s = 1.00`, order 2) is kept **if** for ≥ 95 % of the `(g, M)` pairs an order-2 plateau contains `γ_s = 1.00`;
  - otherwise order 6 at `γ_s = 1.20` (the oscillator value of Brack et al.) is used, **if** for ≥ 95 % of pairs an order-6 plateau contains `γ_s = 1.20`;
  - otherwise refutation (b) fires.

## 5. Outcome (written before any run)

- **Stage 1 passes** if S1a and S1b hold at every point and corner for `κ = 1`, S1c holds, S2 converges at some `N* ≤ 31`, and S3 picks a Strutinsky setting. Stage 2 is then preregistered.
- **Refutations (each reported as the outcome, nothing tuned):** (a) S2 reaches `N_cap` unconverged; (b) no plateau under §4; (c) S1a or S1b fails for `κ = 1`; (d) S1c fails.
- **Expected (estimate only).** For `κ = 1`, S1 passes. The lowest level of an added shell at the worst corner sits near `0.75 (N + ½)` or above, so shells past `N ≈ 16` lie more than `4 γ_s` above the Fermi levels of `M ≤ 127` (`λ̃ ≈ 5–7`). Convergence is therefore expected near `N* ≈ 16–20`. The order-2 plateau may be poor, and order 6 at 1.2 is the likely setting. For the diagnostic `κ = 4`, S1a fails at the prolate corners and `e₀(N_max)` falls without bound.

## 6. Outputs (witness `computations/nuclear/dn2m-stage1-deformed-oscillator-convergence.witness.json`)

S1a minimum of `f` per point (both `κ`); S1b `e_min(N)` per corner; S1c `e₀(N_max)` per corner; `s(g)` per point; S2 `Δ(N)` per `N` with the first violating `(g, M)` and its size; S3 per order the fraction of pairs with a plateau through the candidate width, and the chosen setting; the precision bounds; the verdict. Unit checks: (u1) with `C_K = D = 0`, `β₄ = 0`, `γ = 0` and `s` set to 1, the truncated spectrum converges from above to the exact anisotropic oscillator `(n_z + ½)ω_z + (n_⊥ + 1)ω_⊥`, `ω_⊥ = (1 + c)^{1/2}`, `ω_z = (1 − 2c)^{1/2}`, `c = β₂√(5/4π)`; (u2) at `g = 0` the spectrum equals arm_4's centroids plus `3/2`; (u3) the spectrum at `(β₂, 60°, 0)` equals that at `(−β₂, 0°, 0)`; (u4) `H` is symmetric and Kramers-class blocks of opposite class have equal spectra.

## 7. Literature

Nilsson, Dan. Mat. Fys. Medd. 29 no. 16 (1955) (deformed oscillator, `l²` and `l·s`); Strutinsky, Nucl. Phys. A 95 (1967) 420, A 122 (1968) 1; Brack, Damgaard, Jensen, Pauli, Strutinsky, Wong, Rev. Mod. Phys. 44 (1972) 320 (curvature-correction orders, plateau condition, the need for a complete spectrum above λ̃); Bengtsson & Ragnarsson, Nucl. Phys. A 436 (1985) 14 (stretched coordinates, the `⟨l²⟩_N` subtraction, shell-dependent `μ_N` as prior art); Bohr & Mottelson vol. II (1975), §4-5 and App. 6A (equipotential/Bohr-shape correspondence, Bohr–Wheeler drop).

## 8. Amendment A1 (2026-12-11, written before any stage-1 output was read; report-only)

Prompted by the nuclear-constants audit thread: `D = 11/500` is a named choice, not derived. At `C = C_K(q₀)` the zero-FP magic chamber ∩ Mayer–Jensen cone allows `D ∈ (0.020137, 0.025560)`.

- **Sensitivity, report only.** S1b, S1c and the S2 value `Δ(N)` at `N*` (or at `N_cap`) are also reported at `D = 0.020137` and `D = 0.025560`, the two ends of that interval. The verdict of §5 is decided at `D = 11/500` only, as written above. Nothing is selected from the sensitivity runs.
- **Correction to §1.** `ρ²Y₂μ` and the `|Δl| ≤ 2` part of `ρ²Y₄₀` couple `ΔN = 0, ±2` only. The `|Δl| = 4` part of `ρ²Y₄₀` is not a ladder polynomial and couples every `ΔN` of equal parity. All of it is kept, inside `N ≤ N_max`, as §1 already requires ("nothing is projected").
- **Precision bound (§1).** `‖H‖₂` in the backward-stable term is the largest eigenvalue modulus of the block, not its Frobenius norm.
- **Smoke test.** The producer was run once at `N_cap = 16` to check that it executes. That run is not a stage-1 result and its numbers are not used.
