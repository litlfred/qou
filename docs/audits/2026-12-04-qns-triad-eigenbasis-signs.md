# q-NS Part A: signs of the Cartan-block triad couplings in the little q-Jacobi eigenbasis

Date: 2026-12-04. Beans `qou-q3dc`, `qou-pa7n` (Part A stays open). Rules: only QOU-formalised
work, Lean with a human semantic equivalent, no empirical value in any proof, no OpenAI NS work.

Lean (new): `folio/quantum-observable-universe/lean/QOU/FluidDynamics/q_ns_triad_eigen_signs.lean`.

## Question

`q_ns_block_pair_cascade` shows that on ζ-monomials the pair coupling `Π(a, b) = X₊a · X₋b`
only raises degree, with positive coefficients. The Part A thread asked whether that
"positive, forward-only" structure holds in the eigenbasis `p_n` of `L = X₊X₋`, which is what
the positive dyadic blow-up models need.

## Literature first

| Source | What it uses |
|---|---|
| Katz–Pavlović, *Finite time blow-up for a dyadic model of the Euler equations*, TAMS 357 (2005) | forward-only, positive coupling `λ^{n}a_{n-1}^2 − λ^{n+1}a_n a_{n+1}` |
| Kiselev–Zlatoš, *On discrete models of the Euler equation*, IMRN 2005 ([arXiv math/0410380](https://arxiv.org/pdf/math/0410380)) | same structure; positivity of amplitudes preserved |
| Cheskidov–Friedlander–Pavlović, *Inviscid dyadic model of turbulence: the fixed point and Onsager's conjecture*, J. Math. Phys. 48 (2007) | forward-only; one-way energy flux |
| Barbato–Flandoli–Morandin, *Energy dissipation and self-similar solutions for an unforced inviscid dyadic model*, TAMS 363 (2011) | forward-only, positive solutions |
| Jeong–Li, *A blow-up result for dyadic models of the Euler equations*, CMP (2015) ([arXiv 1406.2423](https://arxiv.org/pdf/1406.2423)) | **mixed** forward and backward links; blow-up survives when the forward part dominates |
| Cheskidov–Dai–Friedlander, *Dyadic models for fluid equations: a survey* ([arXiv 2209.10203](https://arxiv.org/pdf/2209.10203)) | survey of forward-only, mixed (Obukhov / Desnyansky–Novikov) and tree models |
| Koornwinder, little q-Legendre addition formula; Askey–Wilson polynomials and `SU_q(2)` survey ([arXiv math/9407214](https://arxiv.org/pdf/math/9407214)) | product formula for the zonal spherical functions; source to check for positivity of the linearisation coefficients `h(p_k p_m p_n)` |

In every forward-only model the triad `(n−1, n−1) → n` gains and `(n, n+1) → n` loses, and the
coefficients are positive *as an energy-conserving pair*. The question is therefore about the
energy direction per triad, not about the sign of each matrix entry.

## Result

Let `Γ(a, b) = X₋a · X₊b + q² X₊a · X₋b` and `P_n = p_n(ζ)`, `λ_n = [n]_{q⁻²}[n+1]_{q²}`.

1. **Twisted carré du champ** (`lap_mul_ev`): `L(ab) = (La) b + Γ(a, b) + a (Lb)` on `K[ζ]`.
   At `q = 1`, `Δ(fg) = fΔg + gΔf + 2∇f·∇g`.
2. **Exact triad law** (`haarState_gamma_jacobi`):
   `h(P_k Γ(P_m, P_n)) = (λ_k − λ_m − λ_n) · h(P_k P_m P_n)`.
3. **Triangle rule** (`haarState_gamma_jacobi_eq_zero_of_lt`, `…_of_gt`): zero unless
   `|m − n| ≤ k ≤ m + n` (the Clebsch–Gordan range).
4. **Backscatter of Π** (`haarState_pair_jacobi_self_ne_zero`): `h(Π(P_n, P_n)) = −q⁻² λ_n h(P_n²) ≠ 0`
   for `n ≥ 1`, so `Π(P_n, P_n)` has a nonzero component on the constant mode `P_0`.
5. **Sign rule** (`gamma_coupling_pos_iff`, `gamma_coupling_neg_iff`), given `h(P_k P_m P_n) > 0`:
   the pair `(m, n)` feeds `k` with a positive coefficient iff `λ_m + λ_n < λ_k`, negative iff
   `λ_k < λ_m + λ_n`.

**Answer to the question.** Not forward-only in the mode index: the coupling reaches down to
`k = |m − n|`, and those low modes get negative coefficients. It *is* one-way in the spectral
sense: with positive amplitudes and positive triple products, a mode gains from a pair only
when its Casimir eigenvalue exceeds the pair's sum. The monomial statement of
`q_ns_block_pair_cascade` was a degree-filtration fact; monomials are not `h`-orthogonal.

**Energy.** Summing the law over the three roles of a triad gives `−(λ_k + λ_m + λ_n) G`.
So `Γ` and `Π` are the dissipative budget, not an energy-conserving advection. A conservative
q-NS triad model will need the actual advection `μ ∘ (v ⊗ ∇_q v)`, which the corpus does not
yet define on `O_q(SU(2))` (see `q_ns_twisted_transport`). For the Part A cut-flux argument
this means: a positive forward chain cannot be read off `Π`; the mixed (Jeong–Li) class is the
honest comparison.

## Checked numerically, not proved

Exact rational arithmetic (sympy), `q ∈ {2, 11/10, 1/2, 3/2, 5}`, modes up to 5:

* `h(P_k P_m P_n) > 0` on the whole triangle (q-Legendre linearisation positivity).
* `λ_{m+n} > λ_m + λ_n`; symbolically `λ_2 − 2λ_1 = (q²+1)(q⁴−q²+1)/q²`,
  `λ_3 − λ_1 − λ_2 = (q²+1)(q⁸+1)/q⁴`. So the top of every triangle gains.
* Π's own expansion coefficients, monic `P_n`, e.g.
  `Π(P_1, P_1) = q² P_2 − q(q²−1)/(q⁴+1) P_1 − q²/((q²+1)(q⁴+q²+1)) P_0` and
  `Π(P_1, P_2) = q²(q²+1) P_3 − q(q²−1)(q⁴+q²+1)/((q⁴+1)(q⁴−q²+1)) P_2 − … P_1`.
  The middle coefficient carries `q² − 1`: it vanishes at `q = 1` (parity) and its sign flips
  with `q` against 1.
* For Π alone, `sign = sign(λ_k − λ_m − λ_n)` holds at `q = 2, 5` but fails at some entries for
  `q = 11/10, 3/2, 1/2`. The exact law is for Γ. (`X₋a · X₊b` is the `q⁻²`-dilate of `Π(a, b)`.)

## Not established

* Positivity of `h(P_k P_m P_n)` (needed by the sign rule) and of `h(P_n²)` over an ordered field.
* `λ_{m+n} > λ_m + λ_n` in Lean.
* The q-NS advection and its triad coefficients; any rate; Part A.
