# Preregistration: 2-loop invariants of m203 and the Borromean rings against the proton's 12 (plan item C, owner card 2026-12-15)

Committed before the first run on m203 / L6a4. Only the 4₁ validation (below) was run beforehand, to pin the formula.

## Literature
Dimofte–Garoufalidis, *The quantum content of the gluing equations*, Geom. Topol. 17 (2013), eqs (1-10), (1-16),
(1-19), (1-20), §5.6: S₂ from Neumann–Zagier data (A, B, ν, flattening f); S₂ is well defined only modulo (1/24)ℤ
("We expect S_{T,2} to be well-defined modulo Z/24"); S₃ is a genuine invariant; 4₁: S₂ = 11i/(72√3), S₃ = −1/54.
§1.10: the multi-cusp case is "quite straightforward" but not written out.

## Method
Six-diagram sum of (1-19) with vertices (1-20), propagator Π = H⁻¹, H = −(B⁻¹A − Δ_{z'}), z' = 1/(1−z),
Γ⁽¹⁾ = (z' − B⁻¹ν)/2, vacuum (1/8)fᵀB⁻¹Af − (1/12)Σz'. The OCR of the paper loses signs; the sign choice was fixed
by reproducing the 4₁ value exactly from the paper's own 4₁ NZ data (A = [[2,2],[1,1]], B = [[1,1],[1,0]], ν = (2,1),
f = (0,1)): result 11√3·i/216 = 11i/(72√3), rational part 0. One other sign choice gives the complex conjugate with
rational part −1/4 ≡ 0 mod 1/24; both are run and must agree up to conjugation and (1/24)ℤ.
Multi-cusp extension (r cusps): keep N − r independent edge equations and the r meridian equations; shapes exact in
ℚ(√−3) (m203) and ℚ(i) (L6a4, Borromean). Second gate: the SnapPy-derived NZ data of m004 must reproduce 4₁.

## Measured quantities and candidates (declared; 2 manifolds × 3 = 6 trials)
For M ∈ {m203, L6a4}: write S₂ = r + c·√−d (d = 3 or 1), r, c ∈ ℚ.
(i) c; (ii) 6c (F_Bor(1) normalisation); (iii) r mod (1/24)ℤ — recorded, but by DG it cannot carry an integer 12,
since 12 ∈ (1/24)ℤ: any rational-part reading of 12 from S₂ is void by construction.

## Pass
c or 6c equals ±12 exactly. Prior: negative. S₃ is not computed here (34 further diagrams); it is the follow-up if
this pipeline holds.
