# Pre-registration: is there a per-tetrahedron constant at order ħ⁰ on the mapping tori M_{Vⁿ}?

**Date:** 2026-12-18. Written and committed before the probe runs.
**Thread:** "Derive the 12 in the proton mass formula". Owner tap 15:28:49Z "Option B now + R2 as hypothesis", then "go" (15:33Z). Beans qou-694w, qou-kpja.

## Question

Reading R2 says the 12 is one electron vacuum for each of the 12 regular ideal tetrahedra of M_{β_Bor} = M_{V³}. A non-abelian Stokes (corner) term that each tetrahedron contributes the same way, whatever its shape, would make that reading geometric. In the q → 1 (ħ → 0) expansion of the state integral of an ideal triangulation, the order ħ⁻¹ term is the volume. That term is extensive on the family: Vol(M_{Vⁿ}) = 4n·v₃, proved in `MappingTorusLetterPowers`. The order ħ⁰ term is the Dimofte–Garoufalidis 1-loop invariant τ. If the tetrahedra carry a shape-free constant at ħ⁰, then τ is extensive on the family: |τ(M_{Vⁿ})|² = A·rⁿ.

The earlier probe `proton_twelve_one_loop` (2026-12-15) compared single values with 12 (3/4, 3, 64; no hit). It did not test extensivity along the family. It also used an edge-row subset, which `computations/one_loop_torsion.py` documents can double τ at c ≥ 2.

## Literature

- Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013) 1253–1315, arXiv:1202.6268, Def. 1.2 and §3.1 (τ_{4₁} = ±½√−3).
- Garoufalidis–Yoon, arXiv:2411.03801, Def. 2.1.
- The corner (Stokes) structure of state integrals: Garoufalidis–Kashaev, *Resurgence of Faddeev's quantum dilogarithm*, arXiv:2008.12465.

No published per-tetrahedron constant at ħ⁰ is known to this thread.

## Objects (fixed now)

- M_{Vⁿ} = exterior of closure(Vⁿ) ∪ axis, for n = 1, 2, 3, 4. The braid is `[1,-2]*n + [3,2,1,1,2,3]` in SnapPy's `Link(braid_closure=…)`.
- Triangulation: the regular one with 4n tetrahedra, every shape e^{iπ/3}. It is found exactly as in `proton_twelve_arithmetic_index/mapping_torus_powers.py`: canonize, then randomize until 4n tetrahedra all have shape ζ₆.
- Peripheral rows: SnapPy's default meridian at each cusp.
- **Gate:** m004 must give |τ|² = 3/4. If it does not, nothing else is reported.

## Computation

τ is computed with `computations/one_loop_torsion.one_loop` (HNF edge basis, multi-cusp, at 60 digits). The probe reports |τ|² for each n, recognised as an exact rational of height ≤ 10⁶, together with the cusp count.

## Tests and pass rule (fixed now)

- **T1 (extensive).** The three ratios ρ_n = |τ(M_{V^{n+1}})|² / |τ(M_{Vⁿ})|², for n = 1, 2, 3, are equal to 30 digits. If they are not, there is no shape-free per-tetrahedron constant at order ħ⁰ on this family, and the probe is **negative**.
- **T2 (only if T1 passes).** Report the per-tetrahedron factor r^{1/4} = ρ^{1/4} exactly, and whether it is rational.

T2 alone cannot read "−1 per tetrahedron" in units of m_e. Turning the ħ⁰ term into a mass constant needs a normalisation that no ruling provides, so any such reading goes on an owner card and is not concluded here.

Before the run, it is noted that the cusp count grows with n, and each cusp's peripheral row enters τ. This is reported, and it is not used to excuse a T1 failure after the fact. No measured value enters.
