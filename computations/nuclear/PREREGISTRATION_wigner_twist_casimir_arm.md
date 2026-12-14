# Preregistration DRAFT: `arm_wigner_twist`, the zero-fit SU(4) Casimir isovector arm on production `arm_4` (2026-12-10)

Bean `qou-8d6i`. Owner card 2026-12-10: *"D1 Wigner from full twist (Recommended)"*. Gap-scout §A D1.

**Status: DRAFT, BLOCKED on the coefficient.** No probe is written and nothing has been run. This
document is committed on its own, before any code. `selected = "none"`. The arm does not run until
the owner approves this preregistration **and** decides the coefficient question in §4. There is no
fitting: the coefficient is not to be chosen against AME2020 under any outcome.

## 1. Literature (read first)

- Wigner, Phys. Rev. 51 (1937) 106 (`wigner1937`): in the SU(4) limit the interaction energy of a
  supermultiplet `(P, P', P'')` is proportional to the SU(4) quadratic Casimir
  `C₂ = P(P+4) + P'(P'+2) + P''²`. For even-even ground states with `N ≠ Z`, `(P,P',P'') = (T,0,0)`.
  This gives the `T(T+4)` dependence, which is linear in `|N − Z|` near `N = Z` (the Wigner cusp).
- Franzini and Radicati, Phys. Lett. 6 (1963) 322: ground-state supermultiplets and the SU(4) mass
  formula across the light and medium nuclei.
- Van Isacker, Warner and Brenner, Phys. Rev. Lett. 74 (1995) 4607: the Wigner energy read from
  the SU(4) Casimir, `E ∝ ⟨C₂(SU(4))⟩`, tested on double binding-energy differences.
- (Not yet in `folio/references/`: Franzini–Radicati 1963 and Van Isacker–Warner–Brenner 1995. They
  will be added with the probe, after approval.)

## 2. The shape: derived, parameter-free

For a nuclide `(N, Z)`, `A = N + Z`, the spin–isospin occupancy of the ground supermultiplet is the
four-row Young shape (rows sorted in decreasing order)

    λ(N, Z) = sort↓(⌈N/2⌉, ⌊N/2⌋, ⌈Z/2⌉, ⌊Z/2⌋),

the occupancy `(n₁, n₂, n₃, n₄)` of `prop:jucys-murphy-four-row-wigner-cusp`. Its `gl₄` Casimir is
pinned by the full twist (`prop:uqsu4-casimir-from-full-twist`, draft PR #13400:
`QOU.Nuclear.UqSU4CasimirFromFullTwist.casimir_eq_casimirGL4`):

    C(λ) = ⟨λ, λ+2ρ⟩ = 4A + 2c(λ) = Σ_{r=1..4} n_r (n_r + 5 − 2r),

and the `su₄` Casimir is `C₂(λ) = C(λ) − A²/4`. At `λ = (k+δ, k+δ, k−δ, k−δ)` (`N − Z = 4δ`,
`T = 2δ`) this is `4δ(δ+2) = T(T+4)`, the value proved at `q = 1` in
`jmFourRowCellSumTwo_wigner_isospin_diff`. The `q`-form `q^{C(λ) − 4A}` is the full-twist eigenvalue.
This arm uses the classical value `C₂(λ)` only (exact rationals, 85 dps output).

The arm's isovector interaction term is

    E_W(N, Z) = κ_W · C₂(λ(N, Z)) / A          (added to the binding as −E_W)

with `κ_W` the one coefficient. The shape has no free parameter.

## 3. The base and what the arm replaces

Base: production `arm_4_strutinsky_2h_table_and_k4_quartet` of
`PREREGISTRATION_surface_symmetry_skin_and_alpha_quartet.md` (#13355). Its symmetry term is the
`w8a5` lumped `2 a_kin^FCC / (1 + κ A^{−1/3}) · D(D+2)/A`, `D = N − Z`, which splits as
`½[D² + D(D+4)]`: a kinetic `D²` half and a second half that the corpus labels "Wigner SU(4)
`|I|(|I|+4)`".

**Finding (verified here, not yet acted on).** `|I|(|I|+4)` with `I = N − Z = 2T` is `4T(T+2)`. The SU(4)
Casimir of `(T,0,0)` is `T(T+4) = I(I+8)/4`, so `4·C₂ = I² + 8|I|`. The production "Wigner" half has
half the SU(4) linear term relative to its quadratic term. The isobaric preregistration
(`PREREGISTRATION_isobaric_qbeta_wigner_tfs.md` §M5, "`C_SU(4)(I) = |I|(|I|+4)`") carries the same
label. This preregistration does not change production. It records the discrepancy for the owner.

`arm_wigner_twist` = `arm_4` with its second (Wigner-labelled) half removed, so the kinetic half
`a_kin^FCC D²/A` (screened as in `arm_4`; `a_kin = ε_F/3`, #13387) stays, plus `E_W` above. Everything
else in `arm_4` (Coulomb, Strutinsky 2h table difference, K₄ quartet, Lipkin–Nogami, Cottingham `Q_n`,
TFS) is unchanged. A negative-control arm `arm_wigner_twist_off` (`κ_W = 0`) is reported beside it.

## 4. The coefficient `κ_W`: no derivation exists in the corpus (BLOCKER)

The card asked that `κ_W` come from the existing like/unlike edge classes. Corpus grep result:

1. `docs/audits/2026-12-05-isospin-bond-classes.md` (Lean `QOU/Nuclear/IsospinBondClassAsymmetry.lean`,
   `bond_mix_expansion`): the like/unlike classes give a **quadratic** bond asymmetry
   `a_bond = w_e·e/2 + 3w_f·f/4 + 3w_t·τ/4 ≈ 4.1 MeV`, **only under the exchangeable-occupation
   Reading**, which is not the production placement (the audit leaves that choice to the owner). At the
   production placement the pn-edge excess `b_pair(1 − w_like/w_pn) = 0.483 MeV` per edge capacity moves
   only 0.67 MeV per swap.
2. A Wigner (SU(4) Casimir) coefficient is a **space-exchange (Majorana)** strength. With
   `P^r_ij = −P^σ_ij P^τ_ij`, `Σ_{i<j} P^r_ij` acts on the ground supermultiplet by `−c(λ)`. Reading it off
   the bond network needs the edge weights split by the pair's spin–isospin channel `(S, T)`. The
   corpus has two classes, like (`T = 1`) and pn (a mixture of `T = 0` and `T = 1`), and no derived
   rule for the pn channel mixture. So `κ_W` is **underdetermined** by the existing edge classes.
3. No block, audit or Lean file derives a Majorana or SU(4)-Casimir coefficient
   (`corpus_search "Wigner supermultiplet symmetry energy"`, gap-scout; grep of `docs/audits` for
   isovector, Majorana and potential-symmetry coefficients).

Per the card, the arm stops here. Candidate routes for the owner (none chosen, and none chosen
against data):

- **(a)** Derive the `(S, T)` channel split of the pn edge class (a Lean statement on the bond
  network, then `κ_W` as a Majorana strength). This is new work and the only route that meets the card as
  written.
- **(b)** Take `κ_W = 4·a_bond` (match the `D²/A` part of `4C₂ = D² + 8|D|` to `bond_mix_expansion`).
  This rests on the exchangeable-occupation Reading, so the row would be Conditional on that Reading.
- **(c)** Leave `κ_W` open and test only the shape. In `4C₂ = D² + 8|D|` the ratio of the linear
  term to the quadratic term is 8, against 4 for the production `D(D+4)`, and `κ_W` cancels in that
  ratio. The double differences `δV_np` (Van Isacker–Warner–Brenner 1995) isolate the linear (cusp)
  part, but the other `arm_4` terms do not cancel in them exactly. This route needs its own
  residual definition, preregistered before it runs. It moves no binding row.

## 5. Outputs and comparison (fixed in advance, for whichever route is approved)

- Observables: all AME2020 bindings `B` (2,548), composite `Q_β⁻` (1,013), `Q_α` (1,051), the
  same cohorts as `arm_4`; plus, for route (c), the `δV_np` cusp ratios at `N = Z` (A ≤ 100) under the residual definition route (c) requires.
- Report per arm: median |ΔB|/B, `Q_β⁻` median |error| and per class (odd-A, ee→oo, oo→ee), `Q_α`
  median by the 30-A bands of #13355, signed means. Side by side, `selected = "none"`.
- Precision: `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1`, no float64, no
  quadrature, root-finder or grid search. Two-step SHA witness stamp.
- Falsifier (route (c)): if the cusp ratios agree with `4T(T+2)` better than with `T(T+4)` on the
  N = Z cohort, the SU(4) shape is not supported at the production placement. That result is reported,
  not tuned.
