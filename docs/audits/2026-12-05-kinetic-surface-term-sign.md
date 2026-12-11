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
