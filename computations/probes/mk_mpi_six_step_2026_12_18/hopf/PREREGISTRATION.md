# PREREGISTRATION: coloured Hopf-link readings of m_K²/m_π² (2026-12-18)

Written before any value below was computed in this attack. Folder:
`mk-mpi-attack-2026-12-18/hopf/`. Repo read-only at `/tmp/qou` main @57934ec33. No measured mass
is used anywhere. Readings are not ranked or picked by closeness to data.

## Fixed inputs (from the corpus)

- Meson word: Hopf class σ₀^{±2} ∈ B₂ (N26), the SAME for π and K. Closure = Hopf link, two
  components (quark, antiquark), blackboard framing 0 on each component.
- Quark labels: π = (3,3), K = (3,5) (first = quark, second = antiquark). Half-sums h: π 3, K 4.
  Label sums ("crossing counts") c = n₁+n₂: π 6, K 8.
- q-integers [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹). Target P = [3][4]; q⁵P = Φ3Φ6Φ4Φ8 (in q); P(1) = 12.

## Conventions (fixed in advance)

- U_q(sl₂): V_a = irrep of dimension a. Twist θ_a = q^{(a²−1)/2}. Unnormalised Hopf invariant
  J(a,b) = Σ_{c ∈ V_a⊗V_b} [c] θ_c/(θ_a θ_b) (Turaev ch. II / Bakalov–Kirillov ch. 3), cross-checked by
  an explicit R-matrix quantum trace of R_{21}R on V_a⊗V_b for small a, b. Unknot U(a) = [a].
- U_q(sl₃) (and general): J(λ,μ) = dim_q(μ) · χ_λ(q^{2(μ+ρ)}) with (α,α) = 2; fractional powers
  written with s, q = s³ (the corpus cube root t). Checked against the sl₂ case.
- Mirror word σ₀^{−2}: q → q⁻¹. Every reading is also evaluated on the mirror.
- **Ratio**: R = I(K)/I(π) where I is the reading applied uniformly to each meson. No reading
  divides by the pion value of itself except through the ratio.

## Pass criteria (applied to every reading)

- **Pass (A)**: R = [3]_q[4]_q exactly as rational functions of q (also checked: R² = P, since the
  invariant might read m rather than m²; and 1/R, 1/R², i.e. 4 checks per reading — disclosed
  look-elsewhere factor).
- **Tier (B)**: R (or R², 1/R, 1/R²) = ±q^k·P for some integer k.
- **Tier (C)**: q = 1 value equals 12 (or 1/12, √12) only.
- Recorded for every reading: R at q = 1 (limit if needed), and whether the reading gives the pion
  the value 1 *by its own structure* (an absolute reading I(π) = 1), not by the ratio.

## Colourings

- **C1 labels-as-dimensions**: quark label n ↦ V_n. π: (V₃,V₃), K: (V₃,V₅).
- **C2 labels-as-2j**: n ↦ V_{n+1} (n = twice the spin). π: (V₄,V₄), K: (V₄,V₆).
- **C3 half-sum**: both components V_h. π: (V₃,V₃), K: (V₄,V₄).
- **C4 colour-only sl₃**: quark W = (1,0), antiquark W̄ = (0,1), both mesons.
- **C5 labels as sl₃ symmetric powers**: n ↦ Sym^{n−1}W = (n−1,0) for the quark, its dual
  (0,n−1) for the antiquark. π: ((2,0),(0,2)), K: ((2,0),(0,4)).
- **C6 sl₂×sl₃**: quark V_n⊗W, antiquark V_m⊗W̄ (C1 labels).

## Readings

sl₂, C1:
1. **H1** J unnormalised.
2. **H2** monodromy charge J(a,b)/(U(a)U(b)) = S_ab S_00/(S_0a S_0b) (Hopf over split unlink).
3. **H3** S_ab/S_0b = J/U(antiquark).
4. **H4** J/U(quark).

sl₂, C2:
5. **H5** J. 6. **H6** J/(UU). 7. **H7** J/U(antiquark). 8. **H8** J/U(quark).

sl₂, C3:
9. **H9** J. 10. **H10** J/(UU).

Twists / Casimirs (sl₂, C1 and C2):
11. **T1** product of component twists θ_aθ_b (C1).
12. **T2** Casimir energy E = q d/dq log(θ_aθ_b) at q = 1, i.e. (a²+b²−2)/2 (C1); only q=1 test.
13. **T3** same as T2 for C2.
14. **T4** monodromy on the lowest channel c = |a−b|+1, θ_c/(θ_aθ_b) (C1).

sl₃:
15. **S1** C4, J(W,W̄) unnormalised (colour-only Hopf).
16. **S2** C4, colour-singlet channel monodromy (θ_𝟙/(θ_Wθ_W̄)) — corpus factor; same for both.
17. **S3** sl₃ flavour weights: Cartan factor q^{2(wt_q, wt_q̄)} on u⊗d̄ (π⁺) and u⊗s̄ (K⁺) weight
    vectors of 3⊗3̄ (fundamental-weight inner product).
18. **S4** C5, J unnormalised. 19. **S5** C5, J/(UU).
20. **S6** C6, J_{sl₂}·J_{sl₃} unnormalised; and normalised by UU (two numbers, one reading).

Cyclotomic (crossing counts c = 6, 8):
21. **Y1** [c] ratio: [8]/[6].
22. **Y2** Alexander polynomial of the closure of σ^c ∈ B₂ (torus link T(2,c)), Burau formula
    Δ = (1 − (−t)^c)/(1 + t), t = q²; ratio (limit at q = 1).
23. **Y3** Jones polynomial = fundamental Markov trace of σ^c (convention: J(2,2)-type sum with
    both components V₂ for the closure of σ^c): ratio.
24. **Y4** [c/2] ratio = [h_K]/[h_π]; and the cyclotomic-index set test: is the set of cyclotomic
    factors of the K/π ratio of any of Y1–Y4 equal to {3,4,6,8} with all exponents +1?

## Disclosure of what I expected before computing

From standard theory I know J(a,b) = [ab] for sl₂ (generic q, S_ab ∝ [ab]), that unknot-normalised
Hopf values equal 1 at q = 1 (so H2, H6, H10, S5 give 1 at q = 1), and that unnormalised readings
give ratios of products of dimensions at q = 1 (e.g. 15/9 for H1). I therefore expect no reading to
pass (A) or (C); the attack is to document this exactly, with the blocking q = 1 value. Y2's ratio
I expect to contain Φ4Φ8/(Φ3Φ6) (a quotient, not a product). I have not seen the result of any
computation in this folder before writing this file. Roots of unity (level-k S-matrices) are not
included: picking a level is a free parameter, hence a fit.
