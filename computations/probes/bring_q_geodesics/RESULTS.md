# q-geodesics on Bring that respect a triangulation (owner question 2026-12-07 09:19Z)

Owner: *"what about q-geodesic curves of q-brings? respecing brings q-ttitalion of q-triangles?"*
Exploratory scoping, **not preregistered** (run in the same session as the question). Exact
arithmetic only (sympy over ℚ(√5) and ℤ[q^{±1/2}]); no measured value enters.

## Literature first

- **Corpus.** The corpus has no q-deformed Bring tessellation. "q-triangle" appears only as the
  Turaev–Viro face of a q-tetrahedron (`docs/audits/2026-11-29-bring-icosahedral-volume-options.md` §6,
  `QOU/BraidsAndKnots/QTetrahedronChirality.lean`) and as the turning angle 2cos θ = −(1 + H),
  H = (q − q⁻¹)², of the 2-dimensional Hecke block (`computations/probes/nonabelian_stokes_kites/turning_angle_tetra_schlafli.py`).
  `brings-q-hyperbolic-geometry` names SU_q(1,1) and Jackson q-Bessel functions, with no lengths.
- **Rigidity.** Bring is tiled by 240 (2,4,5) triangles, Γ ⊂ Δ⁺(2,4,5) of index 120. A triangle
  group has a one-point Teichmüller space, so no deformation keeps the tiles as hyperbolic
  triangles. A q-deformation must deform the *functions* on the surface, not its shape
  (or give up discreteness: cone angles).
- **Quantum trace.** Chekhov–Fock (quantum Teichmüller space, 1999); Hiatt, *Quantum traces in
  quantum Teichmüller theory* ([arXiv:0809.5118](https://arxiv.org/abs/0809.5118)); Bonahon–Wong,
  *Quantum traces for representations of surface groups in SL₂(ℂ)*, Geom. Topol. 15 (2011)
  ([arXiv:1003.5250](https://arxiv.org/abs/1003.5250)). For an ideal triangulation, each closed curve
  has a quantum trace: a Laurent polynomial in Weyl-ordered square roots of the shear
  coordinates, with coefficients in ℤ[q^{±1/2}], whose q = 1 value is the classical trace
  2 cosh(ℓ/2). This is the standard meaning of a q-length that respects q-triangles.

## Findings (exact)

1. **Classical shear traces** (`fock_classical.py`): on a one-holed torus cut into two ideal
   triangles with edges a, b, c, the three Farey curves have traces uv + 1/(uv) + v/u etc.
   (u² = eᵃ, …), and x² + y² + z² − xyz − 2 = −(m + m⁻¹) with m = e^{a+b+c} the boundary
   multiplier. Checked symbolically.
2. **Quantum product-to-sum** (`quantum_torus.py`): in the Weyl quantum torus
   UV = qVU, VW = qWV, WU = qUW,
   T_ab · T_bc = q^{−1/2} T_ca + q^{1/2} T_rest,
   T_rest = [−1,−2,−1] + [−1,−2,1] + (q + q⁻¹)[−1,0,1] + [−1,2,1] + [1,2,1].
   T_rest has nonnegative coefficients, a q-integer [2]_q appears, and at q = 1 it is the
   classical trace of the fourth curve (xy − z, Fricke). This is the Kauffman skein relation
   at A = q^{1/2}, i.e. the q-deformed Fricke identity.
3. **Bring's systole torus has explicit shears** (`bring_shears.py`): for the pair of
   `bring_surface_braids` (traces 2 + 5φ, 2 + 5φ, 12 + 20φ), the Gröbner basis over ℚ(√5) gives
   - boundary multiplier m: m² − (648 + 1050φ) m + 1 = 0 (exactly −tr[A, B], as required);
   - the shear eᶜ = w² is linear in m over ℚ(√5); the basis also gives u linear in w and
     v cubic in w, so every square-root shear lies in ℚ(√5)(m, w), of degree at most 4 over ℚ(√5).
   So the q-geodesics of this torus are formal objects (quantum traces) whose specialisation
   q = 1, shears ↦ these algebraic numbers, returns the exact ℤ[φ] length spectrum entries.

## What this answers, and what it does not

- A q-geodesic in the Bonahon–Wong sense exists for every closed curve on the systole torus,
  exact and pre-archimedean (a Laurent polynomial; the length 2 arccosh(t/2) is an Archimedean
  step taken only at q = 1).
- It respects an **ideal** triangulation of the immersed torus, not Bring's compact (2,4,5)
  tiling. The (2,4,5) tiles cannot be q-deformed as hyperbolic triangles (rigidity).
- q → 1 here means the classical limit of the quantum torus. It is not the QOU anchor q₀; no
  identification with the corpus q is claimed.
- Open: a quantum trace for the closed surface (e.g. through the Kauffman bracket skein algebra of the
  closed surface) and whether the braid action of `bring_surface_braids` acts on these
  quantum traces by quantum cluster mutations (expected from Chekhov–Fock, not checked here).
