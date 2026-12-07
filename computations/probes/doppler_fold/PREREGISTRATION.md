# Doppler in folding: preregistration (2026-12-06, frozen before the probe was run)
Scope (a), Conditional only. No empirical inputs; exact `Fraction` arithmetic, q in {11/10, 13/10}.
- H0 validity: Young seminormal rep of H_n(q) satisfies the Hecke and braid relations and L_1=1, L_{k+1}=s_k L_k s_k is diagonal with eigenvalue q^(2 content). If false, the tracker is void.
- H1 content step: Doppler ratio q^2 per fold holds for adjacent standard-tableau steps only when content differs by 1. Predicted: a minority of steps.
- H2 velocity addition: (1+o)/(1-o)=q^2, o=(q^2-1)/(q^2+1), k-fold composition = (q^2k-1)/(q^2k+1). Predicted exact. Decoy: base q^3 and 3/2 satisfy the same identity, so H2 cannot discriminate (group law).
- H3 q-Casimir heat rates mu_k=[k][k+1]: successive ratio constant q^2? Predicted false. H3b tracker: adding a box of content c shifts C(lambda)=sum q^(2c) by exactly q^(2c). Predicted exact.
- H4 Hahn-Exton coefficient ratio times [k+1]: constant iff a=-q (existing Lean theorem). Doppler rescaling q^(+-2k) predicted to destroy it. Decoys a=q^2, a=1/3.
Nothing here is wired into any dashboard value.

## Addendum 2026-12-06 (Podles -> E_r(2) contraction test; frozen before running contraction_dilation_probe.py)
Source: Arhancet arXiv-style 2610.00649, (8.3) Lambda_l = tau^-l (1-tau^l)(1-tau^(l+1)), (8.5) (C f)(k) = tau^-k((1+tau^-l) f(k) - r^-l f(k+1) - r^-l f(k-1)), tau = r^2. Identification q = 1/r is an ASSUMPTION (Conditional).
- C1: Lambda_l = q^-1 (q-1/q)^2 [l][l+1] exactly (same rates as H3).
- C2: shift T f(k)=f(k+1) satisfies C T = tau T C exactly on finite vectors, all bands l in -3..3. Decoys: C T = r T C, C T = tau^2 T C must fail.
- C3: compact Lambda_{l+1}/Lambda_l is not constant (so the compact spectrum itself carries no per-step Doppler factor; the step lives in the plane limit).
