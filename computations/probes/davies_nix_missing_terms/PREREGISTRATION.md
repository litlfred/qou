# Which terms do the Davies–Nix decay energies leave out?

Written and committed 2027-01-02, before any effect below was computed. Thread "Derive the selected choices".

**Question.** With the proved deformation cost, the median half-life error of the Davies–Nix rows rose from 0.98 to 6.86 powers of ten. The cause is the decay energies (`docs/audits/2027-01-02-cell-weights-and-spin-orbit-strength.md`, section 3, on branch `claude/two-unsettled-choices-2027-01-02`). Here we ask, from the theory alone, which terms belong in those energies and are missing or only partly there.

**Rules.** Nothing is fitted, scaled or chosen by its effect. Each item is put in a group before it is computed. Every effect is reported, better or worse. No published row changes.

**What was known beforehand.** The measured decay energies and the present errors. Also the result that a similar minimisation over shapes, run on the production model (T18 in `computations/probes/deformation_stiffness/RESULTS.md`), made its alpha-decay energies less accurate. None of the effects below was known for this model.

## What the energy contains now

`B = strong bonds (a straight line in A and A^(2/3), for the given N/Z) - symmetry - Coulomb + shell + pairing - deformation cost`, for one of two shapes: a sphere, or the prolate shape of the polar placement. ⁴He is the exact four-nucleon cell, with its own pairing and Coulomb energy.

Notation: `u = A^(-1/3)`, `I = (N - Z)/A`, `t = β₂²/β₀²` with `β₀² = (4π/5) u²`, `S` the spherical shell energy and `E_C` the Coulomb energy.

## Group A: must be there, and nothing new has to be chosen

**A1. Binding of the electrons, in the comparison of the decay energy only.** The measured decay energies are differences of the masses of neutral atoms. By the mass bookkeeping of item 4 of `thm:isobaric-perturbation-wigner-and-atomic-rearrangement`, applied to an alpha step, the atomic decay energy is the nuclear one plus `B_e(Z-2) + B_e(2) - B_e(Z)`. This is missing from the table. The alpha particle inside the electron cloud has the nuclear decay energy, so the half-lives already use the right one and do not change. Size: the neutral-atom formula that production uses. Expected sign: lowers the decay energy.

**A2. The lowest energy over all deformations.** A ground state has the lowest energy in its family of shapes. The model tries only two members. With its own terms the family is, in binding energy,
`B(t) = S e^(-t) - K t`, with `K = (2/5) a_s - (1/5) E_C u²`,
since `(5/4π) C₂ β₂² = K t`. For `S ≥ 0`, or `|S| ≤ K`, the best `t` is `0`. Otherwise it is `t* = ln(|S|/K)`. The hexadecapole part has a cost and no gain in this model, so its best value is `0`. The barrier of the half-life must use the shape of the daughter that the energy selects; now it uses the shape of the polar placement. This step removes a choice, the placement rule, and keeps the chosen damping. To second order the sign of `β₂` is free; the barrier formula is for prolate shapes, and we take that sign. Expected sign: binding can only rise; the sign for a decay energy is open.

**A3. The proton radius that goes with the symmetry energy.** The droplet form of the symmetry energy is the cheapest split of the neutron excess into a volume part and a surface part (`prop:droplet-skin-ratio-free`). The same split puts neutrons at the surface, so the protons fill a smaller ball:
`(R_p/R_0)³ = (1 - I)/(1 - I_v)`, where `I_v` is the volume part of `I` and the interior has constant density.
The model uses the split in the symmetry energy but keeps `R_0` in the Coulomb energy. We minimise the symmetry energy and the Coulomb energy together over `I_v`. Given the chosen `κ`, nothing new is chosen. Expected sign: raises the Coulomb energy of neutron-rich nuclei, and raises the decay energy.

## Group B: must be there, but its size is not derived

**B1. Exchange of protons in the Coulomb energy.** Protons are fermions, so the energy of the antisymmetric state contains the exchange part, which lowers the repulsion. The factor `Z(Z-1)` only removes the self-energy. Size, cited and not derived: the uniform gas, `Z(Z-1) - c_FS (Z^(4/3) - Z)` as in `def:surface-skin-exchange-quartet-terms`. Expected sign: lowers the decay energy.

**B2. The rest of the bond sum.** The bond energy of the placement is known exactly for each closed shell of the lattice. The model keeps only the parts in `A` and `A^(2/3)` of eight of them. A body with a curved surface also has a part in `A^(1/3)`. Size: the same least squares on the same eight shells with a third term; the model does not say how to separate it from shell structure, so this is one reading. Expected sign: open.

**B3. Octupole coupling.** Mixing with the state of opposite parity can only lower a ground state (`thm:shared-cluster-octupole-alpha-and-spin-projected-beta`, item 2). Missing here. Size: production's chosen coupling. Expected sign: open.

**B4. Vacuum polarisation in the Coulomb energy.** The photon exchanged by protons couples to electron pairs, which strengthens the repulsion at nuclear distances. Size, cited and not derived: Uehling's short-distance form `1 + (2α/3π)(ln(1/(m_e r)) - γ_E - 5/6)`, averaged over pairs in a uniform ball. Expected sign: raises the decay energy.

## Group C: in production, but not required by the theory, so not added

- the skewness of the shell term, shown free by `ShellSkewnessIndependence`;
- the pairing strength and the number projection, whose strength is free; pairing itself is present;
- Pauli blocking of the alpha cluster, and the quartet term: each is a choice of the model;
- the second half of production's symmetry energy, a reading of the virial theorem;
- a shell energy for ⁴He: its four nucleons are summed exactly, so nothing was smoothed away.

## What will be reported

For the present model, each item of A and B alone, all of A together, and A and B together: the six decay energies and half-lives, and the median errors of the 2,542 bindings, the 1,051 decay energies (all, and A ≥ 150) and the 1,009 beta decays. For A1 the beta decays get the matching electron term. The combination A is the answer to "what must be there"; it is fixed here and is not to be replaced by a better-scoring one.

## Literature

Myers and Świątecki, Ann. Phys. 55 (1969) 395 (droplet, skin); Danielewicz, Nucl. Phys. A 727 (2003) 233 (split of the excess); Davies and Nix, Phys. Rev. C 14 (1976) 1977 (folded Coulomb energy); Strutinsky, Nucl. Phys. A 95 (1967) 420, and Brack et al., Rev. Mod. Phys. 44 (1972) 320 (minimum over shapes with a shell energy); Slater, Phys. Rev. 81 (1951) 385 (exchange); Uehling, Phys. Rev. 48 (1935) 55 (vacuum polarisation). Cited from memory of standard sources; not reread for this note.
