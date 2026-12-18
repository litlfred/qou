# PREREG: step-by-step folding of the μ and τ words on the Hecke tower (2026-12-15, before any run)

Owner, verbatim: "can we go back and do tetrahedra folding step by step in \g\g production for \t and
\mu in simplest particle. full strands, track q^k on the tower. we must have dropped a vertex
operator or so".

This is a DIAGNOSTIC: bookkeeping only, no candidate mass rule, no measured value used, no pass/fail.
Any rule suggested by it is written in a new PREREG before it is evaluated against data.

## What is computed (fixed now)
1. Full strands. In H_3(q) (σ² = hσ + 1, h = q − q⁻¹; basis T_w, w ∈ S_3) expand, exactly in q:
   - the photon γ = 1 + φ0σ0 + φ1σ1 + φ01·V, V = σ0σ1⁻¹ (owner ruling 2026-12-15), and the product γγ'
     of two photons, collecting the coefficient of every basis element (the γγ production vertex);
   - the tower x_k = σ0^k σ1⁻¹ for k = 0..6 (k = 4 the μ word, k = 6 the τ word), and the connectors
     x e⁻¹ (e = σ0σ1σ0); for each, the Hecke normal form, the three block characters
     χ_(3), χ_(2,1), χ_(1,1,1) and the convention-D Markov trace (z = q³/(q²+1)).
   - the step k → k+2 (multiplication by σ0² = 1 + hσ0): which factor each block picks up
     (q², q⁻², or a 2×2 matrix on (2,1)), i.e. the q^k bookkeeping per generation.
   - the decomposition of the τ connector σ0³σ1⁻¹ = V + h·σ0²σ1⁻¹ = (1 + h²)V + h·σ1⁻¹ + …
     in the γγ-vertex basis {1, σ0, σ1, V, …}: which photon-vertex terms each lepton connector uses.
2. Tetrahedra. Layered triangulations of the connector monodromies RL (μ) and R³L (τ), one
   tetrahedron per letter (proved: TauConnectorMonodromy.lean): SnapPy shapes z_i per tetrahedron
   (high precision), the Bloch–Wigner terms D(z_i), their sum (= volume), and the folding order.

## Reported
Tables only, to probe.out.txt, and a short reading in the audit: where a factor present in the
Hecke expansion or in the per-tetrahedron sum is absent from the volume rule Vol/ħ².
