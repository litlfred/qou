# A Koszul bicomplex with one grading for light and one for matter (option K)

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, nothing that derives q
(owner ruling 2026-08-02).

Owner, 2027-01-02: "or bikoszul complex for light and V or matter?" The earlier note
`2027-01-01-fine-structure-and-koszul-bicomplex.md` (answer: no) took V and W, both matter. Here one grading
is light (symmetric letters x_i) and one is matter (exterior letters θ_i). The swarm manager's start, at
q = 1: with d = λΣ x_i ∂/∂θ_i and e = μΣ θ_i ∂/∂x_i, (d + e)² = λμ·(number of light letters + number of matter
letters), so light and matter count with the same weight and only λμ is free. Its objection: x ↦ tx sends
λ ↦ tλ and μ ↦ μ/t and leaves the square unchanged.

## 1. Rules, fixed before the derivation

- **B1. Quantum version.** Say what replaces the count for a Hecke strand, from the book's
  `prop:koszul-dirac` (Lean `MathlibExt.KoszulPair.koszul_dirac`). Is it one q-number of the total degree,
  or separate weights for light and for matter?
- **B2. Star structure.** Say whether the book's star structure makes e the adjoint of d, and which norm of a
  light letter then follows. Say which freedom the rescaling x ↦ tx leaves.
- **B3. Neutral light.** The letters x carry the strand's index, so they are charged, while light is neutral.
  Say whether the equal weight survives for a neutral light object (V*⊗V, the line's pair, or a mixed part).
- **B4. What a norm of a light letter is.** Say whether it is the coefficient K of the curvature term at
  long wavelength, or only the normalisation of one letter at one place, and say exactly where it stops.
- **B5. The photon-twisted Koszul complex.** Check what
  `2026-12-30-generic-bsm-empirical-sandbox-and-photon-koszul-bridge.md` calls an "exact electromagnetic
  coupling size", and whether it is a choice of vertex.
- **B6.** One comparison with a measured number is allowed, only after these rules are committed, and only
  if a number comes out.
