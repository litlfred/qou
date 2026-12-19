# Kinetic surface term at the corpus surface (Carl's "Add a derived kinetic term", 2026-12-05)

Card `cmsg_01CLiYvjTLE97k3bqmy2GDQMHHXqJYKy8gZHn11EydQyek`, tapped 09:26Z.

## Literature
- Weyl / Hill–Wheeler hard-wall surface correction: N = g[Vk³/6π² − Sk²/16π].
- Extended Thomas–Fermi kinetic density with the Kirzhnits gradient correction (ξ = 1/9). Weizsäcker term ξ = 1 as an upper reading. (Brack, Guet & Håkansson, Phys. Rep. 123 (1985).)

## Result
- Hard wall: E_s = 1.160·ε_F·A^{2/3}, so a_s,kin = 40.7 MeV with the corpus ε_F = 35.05 MeV.
- Corpus surface (D12, 2.31 fm, a = 0.526 fm), ETF planar surface:
  - Thomas–Fermi part −1.244 MeV/fm², which is ≤ 0 for every diffuse profile (Lean `QOU.Nuclear.KineticSurfaceSign`).
  - Gradient part +0.732·ξ MeV/fm².
  - a_s,kin = −20.1 MeV (ξ = 1/9) or −8.8 MeV (ξ = 1).
- The term is positive only below 0.59 fm (ξ = 1/9) or 1.77 fm (ξ = 1) thickness.

**Conclusion.** At the corpus's derived surface, a local kinetic surface term favours light nuclei. It cannot supply the heavy-nucleus deficit. Nothing is wired and nothing is scored against AME.

Full working: `/mnt/project-files/binding-unit-m4-2026-12-05/note.md` §1–§11.

## Sign audit (2026-12-11, Carl: "investigate why wrong sign. derived properly? sign mistake?")
I checked the sign three independent ways. There is no sign mistake.
1. **Conventions.** The surface term is the kinetic energy minus the bulk energy per particle times the particle number, σ = ∫[τ(ρ) − (3/5)ε_F ρ]dz. This is the standard fixed-N subtraction.
   - The Weizsäcker term ξ(ħ²/8m)(ρ′)²/ρ is positive. Its value 0.7315 MeV/fm² matches the closed form (ħ²/8m)ρ₀/(2a).
   - The Kirzhnits ξ = 1/9 is the standard ETF value. The Laplacian term integrates to zero on a planar surface.
2. **Hard wall, exact spectrum.** Exact levels of a slab between hard walls at fixed N give a positive kinetic surface energy: 2.43 MeV/fm² per surface, against the Weyl formula g·(ħ²/2m)k_F⁴/(32π) = 2.36 for this slab. The +40.7 MeV hard-wall coefficient stands.
3. **Soft wall, exact quantum mechanics, no gradient expansion** (`computations/probes/kinetic_surface/exact_slab_kinetic_surface.py`). Exact 1D eigenstates of a slab in a Fermi-shaped well (depth ε_F + 8 MeV), filled to the Fermi level with transverse continua. Kinetic surface energy at fixed N, against the bulk at the central density:
   - hard wall +0.29 MeV/fm² (density thickness 1.14 fm);
   - a_V = 0.2: −0.52 (1.46 fm);
   - a_V = 0.4: −0.82 (1.80 fm);
   - a_V = 0.526: −1.02 (2.04 fm);
   - a_V = 0.65: −1.23 (2.40 fm).
   At the corpus 2.31 fm this is about −1.18 MeV/fm², agreeing with ETF ξ = 1/9 (−1.16).

**Why the sign is negative.** A diffuse surface puts particles where the density is low. There the local Fermi momentum, and so the kinetic energy per particle, is smaller than in the bulk (Thomas–Fermi convexity, Lean `tf_density_le`). Only a sharp edge, thinner than about 1.2–1.4 fm in the exact calculation, confines the particles enough to raise the kinetic energy. A nucleus's positive surface energy comes from the **potential** side, i.e. nucleons at the surface lose neighbours. The kinetic part partly offsets it.

**Consequence for the binding.** The surface cost has to come from missing bonds at the surface. The production port cap min(1, 3/deg) removes exactly that cost, because every nucleon with deg ≥ 3 keeps the full pair budget (note §6). So the open datum returns to conj:three-strand-port-cap: how the pair budget of a surface nucleon, which has fewer neighbours, compares with that of a bulk one.
