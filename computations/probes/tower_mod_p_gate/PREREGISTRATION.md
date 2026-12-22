# Preregistration: the mod-p tower sweep against exact rational engines

- **Work item:** qou-9c5t, issue #11112. Design note `docs/design/2026-12-03-gpu-3d-visualization-engine.md` §10.5, "First experiment", step 2.
- **Date:** 2026-12-22. Committed before either new Rust kernel has produced a number.
- **Scope:** exact algebra at a rational value of q. No measured value enters, nothing is fitted, and no recorded value can change: a failure is a bug in the new code.

## What is new

Two kernels in `crates/qou-tower`, each written once over an exact field and run both over ℚ and over 𝔽_p for 31-bit primes p:

1. **Temperley–Lieb program sweep.** Letters σ, σ⁻¹ and σ − h/2, with strands that open and close during the sweep, as in `computations/probes/light_nuclei_a2_a3/hecke_tl.py::sweep_trace`.
2. **Coloured path basis.** The action of σ_g^{±1} on the fusion paths of V_k^{⊗n}, in the gauge where the recoupling has no square roots.

## The gauge

The engine `computations/mtower_fusion_engine.py` uses σ_g = U diag(λ) Uᵀ, with U[e,c] = ± x_e S(e,c) y_c. Here S is the rational Racah sum, x_e² = [e+1] Δ²(a,k,e) Δ²(k,J,e) and y_c² = [c+1] Δ²(a,J,c) Δ²(k,k,c). Scaling each path (j₁, …, j_n) by ∏√[j_i+1] over interior labels and ∏Δ(j_i,k,j_{i+1}) over steps turns the entry into Σ_c S(e′,c) y_c² λ_c S(e,c) x_e², which is rational in q. The labels c are even, so λ_c = ± q^{c(c+2)/4} is an integer power of q, and s = q^{1/4} is not needed for this braiding.

## Tests, fixed before the run

- **T1 (Temperley–Lieb gate).** For ²H, ³H, ³He and ⁴He, the routes "gg chain" and "sequential capture" (over and under), with the programs of `atom_program`, protons first, at q = 3/2. The value lifted from residues modulo several primes must equal the exact `fmpq` value of `hecke_tl.sweep_trace` as a reduced fraction. The ℚ run of the same Rust kernel must equal it too.
- **T2 (coloured gate).** For k = 1, 2, 3, 4, on fixed words with n = 2, 3, 4 strands at q = 3/2: the ℚ value of the quantum trace must lie in the ball that `mtower_fusion_engine.qtrace` returns at 360 bits, with relative radius below 10⁻⁵⁰. The lifted mod-p value must equal the ℚ value.
- **T3 (relations).** In the path basis over ℚ, σ_g σ_g⁻¹ = 1, the braid relation and far commutation hold exactly for k = 1, 2, 3 and n = 4.
- **T4 (Laurent lift).** For a short word, the quantum trace interpolated from mod-p samples of q has integer coefficients and takes the exact value at q = 3/2.

**Pass:** every equality exact, every ball test inside the radius. **Fail:** any other outcome; it is reported and the kernel is fixed. No tolerance is adjusted.

## Not tested here

The GPU step of the experiment and any timing claim.

## Literature

Kauffman and Lins, *Temperley–Lieb recoupling theory and invariants of 3-manifolds* (1994): the recoupling theory with coefficients rational in the loop variable. Kirillov and Reshetikhin (1989): the q-Racah sum used by the engine. Multi-modular lifting by Chinese remaindering and rational reconstruction is standard (von zur Gathen and Gerhard, *Modern Computer Algebra*, ch. 5).
