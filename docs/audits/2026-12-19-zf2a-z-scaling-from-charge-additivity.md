# zf2a: the Z scaling of hydrogen-like ions from charge additivity

Date 2026-12-19. Bean qou-zf2a (closed, run recorded in
`computations/benchmarks/RESULT_hydrogenlike_ie_zf2a.md`). Milestone qou-zfm0.
This note does not change any content block. It proposes one sentence for
`prop:rydberg-scale-balance` and leaves that change to the owner.

## Question

The zf2a run took `kappa(Z) = Z kappa(1)` as a Selected input, so the
hydrogen-like ladder `E = -Z^2 kappa(1)^2 / (4 tau n^2)` passed without the
Z scaling being derived. Can the scaling come from what the Z = 1 route
already assumes?

## Literature first

- Pauli (1926, Z. Phys. 36, 336) and Fock (1935, `fock1935`) treat the
  Coulomb problem with a general nuclear charge: the potential is
  `-Z e^2 / r` and the levels are `-Z^2 R / n^2`. The Z enters only through
  the coupling constant, never through the SO(4) structure.
- Bethe and Salpeter, *Quantum Mechanics of One- and Two-Electron Atoms*
  (1957), section 2: the point-nucleus hydrogen-like levels, with the
  reduced-mass and finite-size corrections listed separately. These are the
  same corrections the zf2a bar already allows for.
- In the corpus: `prop:rydberg-scale-balance` ("Both degrees from one
  Laplacian") and `knots-particles-confinement/coulomb-charge` (strand
  charge `Q = T_3 + B/2`, block charge `a - 1`, pair term `e^2 Q Q'`).
  Neither states the Z dependence. A corpus grep for "Z^2" in
  `predicted-spectra/` finds no derivation.

## Derivation

Work inside the hypothesis the Z = 1 route already uses.

1. **Sources add.** Under "Both degrees from one Laplacian", a field with
   source `J` has energy `phi^T L phi - 2 J^T phi`, minimised at
   `phi = G J` with value `-J^T G J`, `G = L^{-1}`. For `J = J_e + J_N`
   (electron plus nucleus) the electron-nucleus energy is the cross term
   `-2 J_e^T G J_N`. It is linear in `J_N`.
2. **Charge adds.** By `coulomb-charge`, every strand carries
   `Q = T_3 + B/2`, a nucleon block has charge `a - 1` (proton 1,
   neutron 0), and charge enters the source linearly. A nucleus of Z
   protons and N neutrons at one site has source `J_N = Z J_p + N * 0`.
3. **Point nucleus.** If all nucleons sit at one lattice site (the
   point-nucleus case; the finite size is one of the omitted corrections),
   `J_p` is the same vector for every proton, so `J_N = Z J_p`.
4. **Conclusion.** The degree -1 coefficient is
   `kappa(Z) = Z kappa(1)`. The nuclear self-energy `-J_N^T G J_N` does not
   depend on the electron scale `s`, so it drops out of the minimisation.
   The degree -2 coefficient `tau (L^2 + M^2 + 1)` belongs to the electron
   and does not see Z (the reduced-mass factor is the other omitted
   correction). Hence `E_n(Z) = -Z^2 kappa(1)^2 / (4 tau n^2)`.

## What this does and does not establish

- The Z scaling needs no input beyond the Z = 1 route plus the
  point-nucleus approximation, which the zf2a bar already covers. So the
  Selected input "kappa proportional to Z" can be retired as a separate
  item: it is a consequence of linearity, not a choice.
- It does not derive the Coulomb pair term. That still needs the mixing
  `s^2` and the removal of the Z-boson term (`coulomb-charge`), and it does
  not derive `tau` or `kappa(1)`. The zf2a route's status stays Selected
  for those reasons; only one of its inputs is removed.
- No Lean is written. The step is linearity of `J -> J^T G J'` in each
  argument, which needs no new lemma.

## Proposed content change (owner decision)

Add to `prop:rydberg-scale-balance`, after "Both degrees from one
Laplacian", one paragraph: "For a nucleus of Z protons at one site the
source is Z times the proton source, so kappa scales as Z and the minimum
as Z^2, with the self-energy of the nucleus independent of s." This is a
math-content change and waits on the owner per the ask-first rule.
