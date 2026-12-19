# Preregistration: the potential symmetry half from a whole-nucleus spin–isospin state (route B)

Written 2026-12-15, before any number below is computed. Owner, project thread, 18:29Z: *"and B"* (route B of the
symmetry-energy derivation; route A, the one-pion tensor term, runs in the thread "Re-derive the bulk binding terms").
Front 1 of `docs/audits/2026-12-01-symmetry-energy-derivation-routes.md` (a recorded negative: not derivable inside the
adopted M(W)). Target, from PR #14965 `computations/probes/bulk_coefficients_derived/RESULTS.md` §§10–11: about +11 %
on the isobar step, the potential (isovector) half that production carries as the "Reading (virial)"
a_kin·D(D+4)/A (owner ruling 2026-12-11), D = N − Z. The scope is a probe. Nothing is wired. Any production change
needs a later card.

## Literature first

* Wigner 1937 (Phys. Rev. 51, 106): with spin–isospin independent forces and equal exchange integrals the energy is
  −a Σ P^r_ij, and the supermultiplet Casimir gives the symmetry shape T(T+4) (even–even ground supermultiplet).
* Franzini and Radicati 1963: SU(4) is broken in heavy nuclei; the T(T+4) linear term is not seen at full strength.
* Satuła, Dean, Gary, Mizutori, Nazarewicz, [nucl-th/9702054](https://arxiv.org/abs/nucl-th/9702054): the Wigner
  energy (the term linear in |N − Z|) traced to the T = 0 pairing / spin–isospin correlations of shell-model
  interactions, not to a mean field.
* Neergård, [arXiv:0905.4095](https://arxiv.org/abs/0905.4095): isovector pairing in an isospin-invariant state
  produces a T(T+1) term; the symmetry energy is level spacing (∝ T²) plus pairing (∝ T(T+1)).
* Corpus: `docs/audits/2026-12-04-wigner-spatial-symmetry-ordering.md` and Lean `QOU/Nuclear/WignerContentOrdering.lean`
  (content sum, Hecke Jucys–Murphy sum Σ q^{2c}, 0p shell only); `bulk_terms_site_geometry` arm L1 (Wigner contact
  exchange, c_pot = (a_vol + (3/5)ε_F)/3 = 12.99911 MeV, a Hartree–Fock computation); route-1 lemma
  `normalised_ratio_scale_invariant` (the weight count cancels in a normalised state).
* What is new here: the bulk (any A) whole-nucleus state, its spatial symmetry exactly, and the *shape* of the
  potential half, which no corpus object derives (the 2026-12-11 ruling labels D(D+4) a reading).

## Construction (all choices named)

* Nucleon label space V = V_spin ⊗ V_iso, dim 4, the four labels χ ∈ {n↑, n↓, p↑, p↓}. Spatial orbitals are the
  plane waves of the same Fermi-gas reading that gives a_kin (degeneracy 4), filled lowest first; occupations
  n_χ = (⌈N/2⌉, ⌊N/2⌋, ⌈Z/2⌉, ⌊Z/2⌋).
* The whole-nucleus state is the antisymmetrised product (one Slater determinant), not a cluster product. This is the
  "leave cluster decomposition" step the 2026-12-01 audit names.
* Claim S (structural, to be proved): with λ = sort(n_χ) (≤ 4 rows), the state lies in the single spatial irrep λᵀ
  and the single spin–isospin irrep λ. Argument: Kostka positivity forces the spatial irrep f ⊵ (orbital occupation
  type) = λᵀ and the label irrep fᵀ ⊵ λ, so f = λᵀ. Hence Σ_{i<j} P^r_ij acts by the content c(λᵀ) = −c(λ). Braided
  lift: in H_A(q) the same diagram carries Σ_b q^{2c(b)} (corpus lemma); the energy uses its q → 1 limit.
* Force: the contact force, the same reading as arm L1. For plane waves every direct and exchange integral of the
  contact force equals 1/Ω (choice-free). The energy is then exactly
  E_pot = −g [C(A,2) − Σ_χ C(n_χ,2)],
  with no equal-integral assumption.
* Normalisation (no fit): g is fixed at D = 0 by the model's own potential energy per nucleon,
  V0 = a_vol + (3/5)ε_F, the input L1 already uses (a_vol = a_vol_tfcg of arm L1's base).

## Arms

| arm | potential half | source of the shape |
|---|---|---|
| B0 | c_B·D²/A | contact force on the whole-nucleus state (derived here) |
| B2 | c_B·D(D+8)/A | Wigner's equal-integral Majorana reading, SU(4) Casimir T(T+4) (comparison reading, not derived) |

c_B is the bulk coefficient of D²/A that the construction gives. Both arms keep production's surface softening
1/(1 + κ_ss u) on the potential half and production's kinetic half a_kin·D²/A. Base: arm WX of PR #14965 (derived
a_vol, a_surf, site-sum Coulomb with exchange). Scored with that PR's `score.py` (D2 block: isobar steps, β valley),
AME2020 on the comparison side only. Parity residues of Σ C(n_χ, 2) (an odd species adds 1/4) are reported, not
scored: production carries pairing separately.

## Predictions (fixed now)

* **S1** For every filling A ≤ 300, ⟨Σ P^r⟩ on the Slater state (same-orbital pairs − same-label pairs) equals c(λᵀ)
  exactly (integer check).
* **S2** The D-dependence of Σ_χ C(n_χ, 2) is exactly D²/8 plus a parity residue in {0, 1/4, 1/2}: **no term linear in
  D** from the contact force on this state.
* **S3** c_B = V0/3 in the bulk limit, equal to arm L1's 12.99911 MeV to working precision. The whole-nucleus state
  adds **no** D² stiffness beyond L1.
* **S4** Braided lift: the Hecke content sum on λᵀ at q0 = 1.10998 is not a pair energy: its D-dependence is not
  quadratic (ratio of the D = 40 to D = 20 parts at A = 208 differs from 4 by more than a factor 2). Recorded as a
  check only.
* **P-B0** Against production's D(D+4), B0 removes 4D/A·c_B from the potential half, so it **softens** the isobar step
  by about 8c_B/A (0.5–1.0 MeV at A = 100–208). Step residual r (WX: −0.80 / −1.22 / −2.11) gets more negative in
  every band by 0.2–0.9 MeV. Q_β worsens against WX (25.3 %).
* **P-B2** B2 adds 4D/A·c_B against production, stiffening the step by about the same amount: r moves toward zero by
  0.2–0.9 MeV, the symmetry step part rises by 3–8 %, short of the 11 % target. The > 208 band median r stays ≤ −1.5.
* **Pass** (closes the route-B target): |median r| ≤ 0.5 MeV in every band with |median ΔZ₀| ≤ 1. Predicted: **both
  fail**. If so, route B's result is the shape (S2) and the negative on stiffness (S3).

## Not in scope (named for the owner)

* B3, isovector pairing in the isospin-invariant state (Neergård): a T(T+1) term whose coefficient is the pairing
  strength, which production carries as a separate term. Needs its own preregistration.

## Addendum 1 (written 2026-12-15 before any B3 number): B3, isovector pairing in the isospin-invariant state

Owner card 18:43Z, verbatim: *"PR the probe, then try pairing"*.

**Literature.** Neergård, [arXiv:0905.4095](https://arxiv.org/abs/0905.4095) (Phys. Rev. C 80, 044313), Hamiltonian
with an isovector pairing force G and a symmetry force κ t·t, Hartree–Bogolyubov plus RPA, equidistant levels of
spacing D_lev:
* without pairing, Eq. (67): E − E_{T=0} = ½[(D_lev + κ)T² + κT]. The level-spacing (kinetic) part is pure T²;
* with pairing (G > 0), the neutron–proton Nambu–Goldstone RPA mode (frequency D_lev·T) adds ½D_lev·T, so the
  kinetic part becomes ½D_lev·T(T+1) (Eq. 65); small-T form Eq. (66) ½(D_lev(1 − a²/b + D_lev/4Δ) + κ)T(T+x),
  x = 1.010 / 1.008 / 1.005 at A = 48 / 100 / 240. The a, b of Eq. (66) are numerical fits inside that paper's model
  with mass-formula inputs, so the correction factor is **not** used here;
* the κ part is T(T+1) because κ t·t is the isospin Casimir, not because of pairing.

**Map to the model.** The Fermi-gas kinetic half a_kin·D²/A = 4a_kin·T²/A is ½D_lev·T² with D_lev = 8a_kin/A. The
Nambu–Goldstone term ½D_lev·T = 2a_kin·D/A. So the kinetic half becomes a_kin·D(D+2)/A. The model's potential half
is the contact force of B0, whose exact value on the state is D² (S2): it is not an isospin Casimir, so it gets no κT
term.

| arm | kinetic half | potential half | status |
|---|---|---|---|
| B3 | a_kin·D(D+2)/A | c_B·D²/A | kinetic T(T+1) derived under the isovector-pairing reading (G > 0 only, size-independent at leading order); potential derived (B0) |
| B3κ | a_kin·D(D+2)/A | c_B·D(D+2)/A | comparison: treats the potential half as a κ t·t Casimir, which S2 shows the contact force is not |

Both keep production's 1/(1 + κ_ss u) softening on both halves, base WX, same scorer (D2 block).

**Predictions.**
* **P-B3** B3 is B0 plus 2a_kin·D/A on the kinetic half, which stiffens each step by about 4a_kin/A·(softening)
  (0.3–0.55 MeV). Median r: between B0 and WX in every band, within [−1.25, −0.9] / [−1.6, −1.3] / [−2.45, −2.15].
  Q_β between WX's 25.3 % and B0's 40.8 %.
* **P-B3κ** B3κ is (a_kin + c_B)·D(D+2)/A, production's 2a_kin·D(D+2)/A to 1.1 %. Median r within 0.1 MeV of WX in
  every band; Q_β within 2 points of 25.3 %.
* **Pass** (|r| ≤ 0.5 every band): both fail. Predicted reading: no isospin-invariant whole-nucleus state, with or
  without isovector pairing, is stiffer than production; the +11 % lies outside the isospin-invariant sector (route A
  tensor, or an effective mass).
