The QOU Visualizer provides interactive views of the mathematical structures
described in the Quantum Observable Universe paper. Rather than duplicating
content, it references definitions and theorems from the main paper via
cross-references and renders them through specialized visualization modes:

- **Bring's surface** — quaternionic spectral resolvents rendered as 3D
  surfaces, with controls for the torsion parameter $q$, projection mode,
  and camera orbit.

- **Knot complements** — hyperbolic 3-manifold computations via the SnapPea
  kernel (compiled to WebAssembly), providing volumes, Dehn fillings,
  fundamental group presentations, and homology for knot complements in
  the particle registry.

- **Double-slit interferometry** — controlled single-particle buildup,
  piezoelectric single-slit/double-slit masking ($P_1 \to P_{12} \to P_2$),
  evanescent wall-grazing $q_{\mathrm{local}}(y)$ boundary layers, cylindrical
  Jackson $q$-Bessel diffraction, photonic Golden–Julia fractal envelopes, and
  secondary Huygens wavelet rings compiled to WebAssembly.

- **Evolving particle and vortex networks** — symplectic Velocity–Verlet
  simulation of deformable double-slit atomic lattices, multi-generation
  2-component lepton link clusters, quantized vortex-filament $q^{-2}$
  reconnection conserving categorical helicity $\mathcal{H}$, and Huygens's
  1673 cycloid tautochrone with evolute cheek constraints.

- **Dependency graph** — the content-object DAG, showing how definitions,
  theorems, and conjectures depend on each other, with formalization status
  overlaid from the Lean build.
