# Preregistration: the contact-counted Wigner energy in odd-odd N = Z nuclei (bean qou-8d6i)

Written 2026-12-27, before κ_W or any prediction below is evaluated. This is a follow-on to
`computations/probes/np_pair_double_difference/` (2026-12-19), which left two things open: a derived T = 0 pair term that
falls with A, and production's cell counts jumping from one nucleus to the next. Scope (a), diagnostic. Nothing is wired.
No measured value enters a derived statement; AME2020 is used only as the comparison.

## Literature first
Wigner 1937 (supermultiplets); Jänecke 1965; Satuła et al., Phys. Lett. B 407 (1997) 103 (Wigner energy, about 1/A);
Zhang, Casten, Brenner 1989 (the double difference). All are cited, not held in the library: a library/INDEX.md grep finds
none of them. Corpus: prop:wigner-coefficient-from-channel-split (in its .md). Exact, division-free, for every
spin-isospin shape λ:

    (3A(A+4) − D(λ)) (4E − zAΣ) = 3A κ_W (4S(S+1) − 4T(T+1)),   κ_W = (32/3)(w_pn − w_like) at z = 12.

prop:spin-isospin-edge-channel-split gives the edge weights. The derived-Wigner arms of
`computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py` (lines 349–357) realise them as b_pair, b_like.
Bean qou-wg3c records three older, mutually inconsistent "Wigner coefficients". This test uses only the channel-split one.

## Derivation, fixed now (exact algebra; no number yet)
In D(Z) = B(Z,Z) − B(Z−1,Z) − B(Z,Z−1) + B(Z−1,Z−1), for odd Z = 2m+1 and A = 2Z:
* (Z−1, Z−1), A = 4m: shape (m,m,m,m), D = 0, S = T = 0, so the bracket is 0.
* the two odd-A neighbours, A = 4m+1: shape (m+1,m,m,m), S = T = 1/2, so the bracket is 0.
* (Z, Z), A = 4m+2: shape (m+1,m+1,m,m), D = 20. The (S,T) = (1,0) member gives bracket +8, and (0,1) gives −8.
* zAΣ/4 is linear in A, so it cancels in the second difference.

So, taking E as binding (as the block's own `−κ_W T(T+1)/(A+4)` reading implies), the contact-counted Wigner part of D is
exactly

    D_W(A) = ± 6 A κ_W / (3A² + 12A − 20),   + for the T = 0, S = 1 ground state.

There is no free parameter, and the A-dependence is fixed by the pair count before κ_W is known.

## Arms
* DW: D_W(A) with κ_W = (32/3)(b_pair − b_like). b_pair = m_e (1+q₀)/ℏ_q³ · b1_k2_markov and b_like = b_pair · w_like_over_pn,
  from `tetrahedral_3d_simplicial_binding.compute_k2_slot1_invariants` at the proton q₀. mpmath, 30 dps.
* AME: D_AME from the 2026-12-19 probe output (A = 10…58), plus ⁶Li.
* The production-gap arm g = D_AME − D_PROD from the same output, reported but not scored: production's cell cusp swings it
  by ±20 MeV.

## Predictions (fixed now)
* W1 (sign). κ_W > 0, so the T = 0, S = 1 member is favoured and D_W > 0 at every A.
* W2 (the test). |D_W − D_AME| < 1 MeV at 10 or more of the 13 nuclei (A = 10…58). The reading fails if this holds at 3 or
  fewer.
* W3 (shape). D_W(10)/D_W(58) = 60·10768/(400·348) = 4.641 is fixed by the algebra. Prediction: the measured
  D_AME(10)/D_AME(58) lies within 25 % of it, i.e. in [3.48, 5.80].
* W4 (literature check, not a derivation). Since D_W → 2κ_W/A for large A, the derived κ_W lies within a factor 2 of the
  empirical value implied by D_AME·A/2 at A = 58.

## Reporting
Failures are reported first. Every nucleus goes in one table. Nothing is selected by closeness, and no cutoff or rescaling
of κ_W is applied.
