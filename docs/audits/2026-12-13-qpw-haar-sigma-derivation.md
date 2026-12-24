# Derivation of the factor-q² ratio for the SU(3) fundamental Haar weights (bean qou-7l5v)

Status: a derivation of the ratio w_{j+1}/w_j = q² **from the modular property**, plus exact fixed-q tests of that property. The modular property itself is a hypothesis here (literature: Woronowicz 1987; Klimyk–Schmüdgen, quantum groups chapter on the Haar state of A(SL_q(N)); recalled from memory, not re-read in this session).

## Derivation (n×n, any n)
Hypotheses:
- (H1) h(ab) = h(b σ(a)) with σ(u_ij) = q^{2(i+j−n−1)} u_ij (σ an algebra automorphism). By hand for SU(2): h(ad)=1/(1+q²), h(da)=q²/(1+q²) gives σ(a)=q⁻²a, σ(d)=q²d.
- (H2) h(u_ij S(u_kl)) = δ_il δ_jk w_j.
Steps: S(u_ik) is ±(q-minor) on n−1 rows (≠k) and n−1 columns (≠i), so σ(S(u_ik)) = q^{2Σ(r+s−n−1)} S(u_ik) = q^{2(n+1−i−k)} S(u_ik). Apply h to Σ_k S(u_ik) u_ki = 1 and use (H1): 1 = Σ_k h(u_ki σ(S(u_ik))) = Σ_k q^{2(n+1−i−k)} h(u_ki S(u_ik)) = w_i Σ_k q^{2(n+1−i−k)}. Hence w_i = q^{2i}/Σ_k q^{2k}, and w_{i+1}/w_i = q². (The other identity Σ_k u_ik S(u_ki) = 1 gives Σ w_k = 1, consistent.)

## Exact test (SU(3), q=2, N=4; `computations/probes/qpw_haar/sigma_probe.py`, preregistered in `sigma_PREREG.md`)
H1: 1980 checks h(xy)=h(yσ(x)) over letters x and monomials y of degree ≤3: 0 mismatches. H2: all 81 pairs: 0 mismatches. Output `sigma_out.txt`. Fixed q only. H1 is tested, not proved; it is the content of the open Lean class.

## What this does and does not give
The gap in `SU3FundamentalWeights` reduces from "ratio is q²" to "σ is the stated automorphism and h(S(·)) pairing has Schur form" — i.e. the modular automorphism of the Haar state, which is what Woronowicz's theorem supplies.
