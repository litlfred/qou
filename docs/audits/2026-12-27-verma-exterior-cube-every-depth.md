# The braided exterior cube of a Verma slot: every depth, all but finitely many weights (2026-12-27)

Context: N18's level premise. With the braiding of the slot module, the braided exclusion algebra
Λ_σ M(λ) = T(M)/⟨S²_σ M⟩ of the Verma slot has Λ³_σ = 0, so it keeps at most two occupied levels.
Until now this was checked at depth ≤ 18 (PR 19932). This note proves it at every depth for all but
finitely many highest weights per depth. It also records what is known at λ = −1.

Here S²_σ M is the sum of the components M(2λ − 2j), j even, of M ⊗ M. These are the generalised
eigenspaces of the braiding σ with eigenvalue of sign (−1)^j = +1. The depth-n weight space of M^{⊗3}
is the one of weight 3λ − 2n. Throughout, q is generic (transcendental, or real q > 1 avoiding
finitely many values per depth), and t = q^λ.

## Literature

A. Berenstein and S. Zwicknagl, "Braided symmetric and exterior algebras", Trans. Amer. Math. Soc. 360
(2008) 3429–3472, arXiv:math/0504155, Main Theorem 2.35, eq. (2.16). For the simple module V_ℓ of
U_q(sl₂):
Λ³_σ V_ℓ = 0 if ℓ is odd, and Λ³_σ V_ℓ ≅ ⊕_{ℓ/2 ≤ i ≤ (3ℓ−2)/4} V_{3ℓ−4i−2} if ℓ is even.
Main Theorem 2.34 gives Λⁿ_σ V_ℓ = 0 for ℓ ≥ 3, n ≥ 4. The proof uses braided triple products and
quantum Howe duality, not q-6j symbols. S. Zwicknagl (arXiv:1009.2931, Thm 1.2) restates it.

So the highest weights of Λ³_σ V_ℓ are at most ℓ − 2. In particular **Λ³_σ V_ℓ has no nonzero
vector of weight 3ℓ − 2n for n ≤ ℓ**, because 3ℓ − 2n ≥ ℓ > ℓ − 2.

## Theorem

For each depth n, Λ³_σ M(λ) has zero weight space at depth n for every t = q^λ outside a finite set.

**Proof.**

1. *Families.* Fix n. The depth-n weight space W_n of M(λ)^{⊗3} has the PBW basis
   F^a v ⊗ F^b v ⊗ F^c v, a + b + c = n, of constant dimension C(n+2, 2). The universal R-matrix acts
   on it by matrices rational in t.
2. *Projectors.* On M ⊗ M the braiding has eigenvalue ±q^{e_j}(t) on the component j, with sign
   (−1)^j. For real q > 0 and real t > 0 an even and an odd eigenvalue never coincide, because they
   have opposite signs. So the projector P_even onto the even generalised eigenspaces (a Riesz
   projector) is a rational function of t with no pole there. Its rank is locally constant, hence
   constant. A(t) = (P_even ⊗ 1)W_n and B(t) = (1 ⊗ P_even)W_n are families of constant dimension.
   The depth-n part of Λ³_σ vanishes iff the matrix [P_even ⊗ 1 | 1 ⊗ P_even] on W_n has full rank
   C(n+2, 2). That holds off the common zeros of its maximal minors, which are rational in t. So it
   holds either nowhere or for all but finitely many t.
3. *Specialisation to V_ℓ.* Take t = q^ℓ with ℓ ≥ n an integer. The quotient map M(ℓ) → V_ℓ is a
   module map, and it is injective on the weight spaces of depth ≤ ℓ. In W_n every tensor factor has
   depth ≤ n ≤ ℓ, so W_n(M(ℓ)^{⊗3}) maps isomorphically onto the weight-(3ℓ−2n) space of V_ℓ^{⊗3}.
   R acts on the first two factors and keeps their total depth, so this isomorphism intertwines
   R ⊗ 1 and 1 ⊗ R, and with them the even projectors. So the depth-n part of Λ³_σ M(ℓ) is
   isomorphic to the weight-(3ℓ−2n) space of Λ³_σ V_ℓ, which is zero by Main Theorem 2.35.
4. So full rank holds at t = q^ℓ for every ℓ ≥ n, and by step 2 for all but finitely many t. ∎

The same argument, with S²_σ in place of Λ², relates the braided symmetric cube of M(λ) to S³_σ V_ℓ
(eq. (2.15) of the same theorem).

## Exceptions exist, so λ = −1 needs its own argument

Another thread computed the depth-5 block determinant at q = 2 (`det2.py`, `rootsmodp.py`, copied into
`computations/probes/n18_braided_fock_levels/`). It has the factor t⁴ − 17t³ − 68t² − 272t + 256,
whose real roots t ≈ 0.7671 and t ≈ 20.857 give Λ³_σ ≠ 0 at depth 5. That was checked modulo five
primes. None of the factors vanishes at t = 2^ℓ with ℓ ≥ n, as step 3 requires. So "every depth, all
but finitely many weights" is the right form of the statement, and the generic result does not by
itself give the slot weight λ = −1 (t = q⁻¹).

At λ = −1 and q = 2, the same thread found the deficit is 0 at every depth n ≤ 40. That was computed
modulo p = 1000003, and rank can only drop mod p, so it is exact over ℚ at q = 2, hence over ℚ(q)
(`modp.py`, `deep.py`). These runs were not preregistered. They extend a preregistered check and are
reported as such.

## λ = −1 is not isolated (preregistered scan, 2026-12-27)

Preregistered in `computations/probes/n18_braided_fock_levels/integral_weights/PREREGISTRATION.md`.
- At q = 2, the deficit is 0 at every depth ≤ 15 for **every integer λ from −1 to −8**. That was
  exact over ℚ, computed mod p. The preregistered guess that only odd λ would vanish was wrong: the
  even ones vanish too.
- The exceptional positive real roots t of the block determinant at q = 2 are all above 1/2 = q⁻¹ at
  depths 3 and 5. The lowest is t ≈ 0.767, λ ≈ −0.38. An exact sign scan on t ∈ (0, 1/2] found no
  sign change or zero at depths 3, 5 and 7. That scan was not preregistered.

## The missing statement

Write det_n(t) for the depth-n block determinant: the highest-weight parts of S²_σ ⊗ M and
M ⊗ S²_σ against the highest-weight space of M^{⊗3}. It is rational in t with coefficients in ℚ(q).
The slot case needs exactly this:

> **(V)** For real q > 1 and every depth n, det_n has no zero at t = q⁻¹.

The evidence supports a stronger and more natural statement:

> **(V′)** For real q > 1 and every depth n, det_n has no zero with 0 < t ≤ q⁻¹. That is,
> Λ³_σ M(λ) = 0 for every real λ ≤ −1.

What is proved: (V) and (V′) hold for all but finitely many t at each depth (the theorem above), and
(V) holds at depths ≤ 40 at q = 2. A proof at every depth needs one of these:
1. a closed product formula for det_n;
2. a positivity argument valid exactly for λ ≤ −1. For real q > 1 the braiding is self-adjoint for
   the tensor Shapovalov form, so Λ³_σ = 0 iff the two orthogonal projections onto Λ²⊗M and M⊗Λ²
   have no common vector. That form is definite on each weight space, up to the sign (−1)^depth, for
   **every** real λ < 0. The exceptional λ ≈ −0.38 is also negative, so definiteness alone cannot give
   (V′). What is needed is a bound on the angle between the two ranges that holds exactly for λ ≤ −1;
3. a limit argument at t → 0 together with control of the roots on (0, q⁻¹].

## A reflection that would give λ = −1 at every depth (2026-12-28)

At q = 2 the block determinant factors as follows.
- n = 1: t⁴ + t² + 1.
- n = 3: reducibility factors (t² ∓ 2)²(t³ ∓ 4)(t³ ∓ 16).
- n = 5: (t² ∓ 2)²(t² ∓ 8)²(t² ∓ 32)²(t³ ∓ 16)(t³ ∓ 256)(t² ± 4t + 16)(t⁴ ∓ 17t³ − 68t² ∓ 272t + 256).

**Observation.** Every factor except (t² ∓ q)², which sits at λ = 1/2 and has even multiplicity, is
invariant up to a unit under t ↦ q^{n−1}/t, i.e. λ ↦ n − 1 − λ. For example, t³ = 16 ↔ t³ = 256 at
n = 5, and in the quartic t = q²s the equation reads s² + s⁻² = (q² + q⁻²)(s + 1 + s⁻¹), which is
symmetric in s ↔ 1/s. An exact real-root scan (`integral_weights/real_root_pairs.py`) found that all
sign-change roots pair under the reflection: at n = 5, λ = −0.3825 ↔ 4.3825 and 1.3333 ↔ 2.6667; at
n = 7, λ = −0.5118 ↔ 6.5118, −0.2284 ↔ 6.2284, 2.6667 ↔ 3.3333. The preregistered mod-p version of
this test failed as written, because the unpaired point λ = 1/2 cannot be separated from intrinsic
roots over F_p. That is recorded in `integral_weights/PREREGISTRATION.md`.

**Reduction.** Suppose that, after the even-multiplicity factor at t² = q is removed, the depth-n
determinant satisfies D_n(t) ≐ D_n(q^{n−1}/t) (equality up to a unit), for every n. Then (V) follows.
Berenstein–Zwicknagl give D_n(q^n) ≠ 0, the reflection sends t = q^n to t = q⁻¹, and t² = q⁻² ≠ q.
More generally it gives every integer λ ≤ −1, which matches the preregistered scan. The exceptional
roots then lie in the window −1 < λ < n, symmetric about (n − 1)/2.

**Literature.** For the classical su(1,1) positive discrete series the recoupling coefficients are
Racah polynomials R_y(x; 2k−1, 2k−1, −n−1, 4k+n−1) in the equal-weight case (Groenevelt,
arXiv:math/0501511 §2.3, with λ = −2k). The reflection is k ↦ −(n−1)/2 − k. The sources read state
no such symmetry. The 4F3 here is balanced and terminating, so a Sears transformation is the natural
candidate, and its q-analogue for q-Racah polynomials (Koekoek–Lesky–Swarttouw §14.2) is the next
thing to check. This route is open.

### The reflection at the level of the recoupling matrix (2026-12-28)

Let L_0, …, L_n be the left-coupled highest-weight vectors of depth n in M(λ)^{⊗3}: L_i comes from the
component of M(λ) ⊗ M(λ) at depth i. Let R_0, …, R_n be the right-coupled ones, and write
R_j = Σ_i C_{j,i}(t) L_i. Then A = span{L_i : i even} and B = span{R_j : j even}, and Λ³ vanishes at
depth n exactly when the block C[even, odd] has full column rank.

Three facts reduce the reflection of the determinant to one identity for C.
1. **Reflection identity (checked, not proved).** Up to rescaling rows and columns,
   C(q^{n−1}/t)_{n−j, n−i} = C(t)_{j,i}. This was checked through the cross-ratios
   C_{ij}C_{kl}/(C_{il}C_{kj}), exactly mod 10⁹+7 at random t, for q = 2 at n = 3, 5, 7, 8 and q = 3 at
   n = 3, 4, 5, 6 (`integral_weights/recoupling_reflection*.py`).
2. **Orthogonality.** The tensor Shapovalov form makes the L_i pairwise orthogonal, and the R_j as
   well, so C⁻¹ equals Cᵀ up to rescaling (also checked numerically).
3. **Parity.** For even n the reversal i ↦ n − i keeps parity, so the identity in (1) maps the block
   C[even, odd] at t to the same block at q^{n−1}/t. For odd n it swaps the parities, and Jacobi's
   complementary-minor identity together with (2) gives det C(q^{n−1}/t)[E, O] ≐ det C(t) · det C(t)[E, O].

At t = q^n and t = q^{−1} every entry of C is nonzero, and (1) holds there (same depths and primes),
so for those depths BZ at λ = n carries over to λ = −1.

**The entries are q-Racah polynomials (identified exactly).** Normalise C at row 0 and column 0,
N_{j,i} = C_{j,i}C_{0,0}/(C_{j,0}C_{0,i}). Then, exactly mod 10⁹+7 at random t and q = 2, for n = 4 and 5
(`integral_weights/qracah_identify_*.py`; the search over monomial parameters found exactly one hit):

N_{j,i} = R_j(μ(i); α, β, γ, δ | b) = ₄φ₃(b^{−j}, αβb^{j+1}, b^{−i}, γδb^{i+1}; αb, βδb, γb; b, b),

with base b = q², α = β = b^{−λ−1}, γ = b^{−n−1} and δ = b^{n−1−2λ}. This is the q-analogue of
Groenevelt's classical parameters (2k−1, 2k−1, −n−1, 4k+n−1) with λ = −2k. My first attempt used the
same parameters but compared the wrong variable: the intrinsic depth-5 factor is the quartic in
s = t^{−2} that it produced, 65536s⁴ − 108800s³ − 4112s² − 425s + 1, which vanishes at both exceptional
roots t ≈ 0.767 and t ≈ 20.857.

**Identity (1) follows from two Sears transformations.** Write S(i, j; λ) for the normalised entry
N_{j,i} above. Apply Sears' transformation of a terminating balanced ₄φ₃ (Gasper–Rahman (2.10.4)) twice.
1. Terminate at b^{−j}, take a = b^{j−1−2λ} and d = b^{−n}. The upper parameters become
   (b^{−j}, b^{j−1−2λ}, b^{i−n}, b^{2λ−n−i+1}).
2. Terminate at the new parameter b^{i−n}, with N = n − i (a nonnegative integer), a = b^{2λ−n−i+1} and
   d = b^{−n}.

The result is exactly the reflected series S(n − i, n − j; n − 1 − λ). The chain was found by searching
over Sears and reversal moves (`integral_weights/sears_chain_search.py`); the parameter bookkeeping is
exact linear algebra on the exponents. The prefactor of step 1 depends only on (j, λ, n) and that of
step 2 only on (i, λ, n), so the two series agree up to rescaling rows and columns, which is (1). At
λ = −1 every q-Pochhammer factor in both prefactors is nonzero: their exponents avoid 0 for
0 ≤ i, j ≤ n.

**Gaps that remain before this is a proof at every depth (status 2026-12-28, 22:40Z).**
- (a) *q-Racah form of C.* The form now holds exactly (mod 10⁹+7, random t) at every depth
  n = 2, …, 8 for both q = 2 and q = 3 (`integral_weights/qracah_form_check.py`), but it is not yet
  proved. The published source for Verma 6j-symbols is Solovyev, arXiv:2410.18463, Theorem 6.1.
  Its closed formula could not be read from here: the text extraction garbles exactly that display,
  and the network policy blocks the arXiv source files. Without that formula the proof is missing,
  and so are the explicit row and column normalisations needed to see that they are nonzero at
  t = q^n and t = q^{−1} for every n; they were checked only for n ≤ 8. A citation-free route
  exists. Ω₁₂ and Ω₂₃ act on the depth-n highest-weight space as a Leonard pair (each is tridiagonal
  in the other's eigenbasis; Granovskii–Zhedanov, Askey–Wilson algebra). Terwilliger's
  classification then gives the q-Racah form from the eigenvalue sequences, which are the Casimir
  values of M(2λ − 2i) and have the right shape b^{−i} + b^{i−2λ−1}, together with the split
  sequence. That still has to be computed.
- (b) *Orthogonality.* Solovyev states 3j orthogonality (Thm 4.2, Eqs. (32)–(33), read verbatim)
  and 6j orthogonality (Thm 6.3, not read verbatim) for generic weights, meaning that the sum of the
  half-weights is not in ½ℤ≥0. The weight λ = −1 is generic in that sense, so C⁻¹ ≐ Cᵀ holds there
  as cited. The other endpoint t = q^n is not generic. There the argument has to run through
  continuity in t of the rational identity, which again needs the normalisations from (a).

So the Sears step is done. What fails is the input to it: the q-6j closed form, with its
normalisations, at every depth.

### Scalings at both endpoints, without the closed form (Leonard-pair argument, 2026-12-28)

Let A = Ω₁₂ and A* = Ω₂₃ act on the depth-n highest-weight space H_n.
1. **dim H_n = n + 1 at both endpoints.** At λ = −1 the Verma module is irreducible. At λ = n,
   E e_k = [k][λ − k + 1] e_{k−1} is nonzero for 1 ≤ k ≤ n, so on depths ≤ n the structure is the
   generic one (this is the identification with V_ℓ used above). Hence E is onto from depth n to
   depth n − 1.
2. **Eigenbases exist.** The eigenvalues of A are the Casimir values on M(2λ − 2i), affine in
   θ_i = b^{−i} + b^{i−2λ−1}, i = 0, …, n. They are pairwise distinct at λ = −1
   (b^{−i} + b^{i+1}) and at λ = n, where b^{−i} = b^{i′−2n−1} would need i + i′ = 2n + 1.
   So A is diagonalisable at both endpoints. Its eigenvectors are the L_i, they depend
   holomorphically on t through the Riesz projectors, and no explicit construction is needed. The
   same holds for A* and the R_j.
3. **Leonard pair at both endpoints.** Tridiagonality and the q-Racah form are proved in the next
   section from the Askey–Wilson relations. The off-diagonal products are then the q-Racah recurrence
   products A_k C_{k+1}: The products of its off-diagonal entries do not depend on the basis, and they equal the
   q-Racah recurrence products A_k C_{k+1}:
   - A_k = (1−αb^{k+1})(1−αβb^{k+1})(1−βδb^{k+1})(1−γb^{k+1}) / ((1−αβb^{2k+1})(1−αβb^{2k+2}));
   - C_k = b(1−b^k)(1−βb^k)(γ−αβb^k)(δ−αb^k) / ((1−αβb^{2k})(1−αβb^{2k+1})).

   At λ = −1 (α = β = 1, γ = b^{−n−1}, δ = b^{n+1}) and at λ = n (α = β = γ = δ = b^{−n−1}), every
   factor is nonzero for 0 ≤ k ≤ n − 1 in A_k and 1 ≤ k ≤ n in C_k: each exponent avoids 0 in that
   range. Tridiagonality is a closed condition, so it persists at the endpoints by continuity. So
   (A, A*) is an irreducible tridiagonal pair, and with the symmetric statement a Leonard pair, at
   both endpoints.
4. **Hence the scalings are nonzero.** In a Leonard system, E*₀E_i ≠ 0 and E₀E*_j ≠ 0 for all i and
   j (Terwilliger, "Two linear transformations each tridiagonal with respect to an eigenbasis of the
   other", Linear Algebra Appl. 330 (2001) 149–203). That says exactly that C_{0,i} ≠ 0 and
   C_{j,0} ≠ 0, so the normalisation N = D_r C D_c is invertible at t = q^n and t = q^{−1}, at every
   depth.

### The q-Racah form at every depth, from the Askey–Wilson relations (2026-12-28)

Notation: Ω = FE + (qK + q^{−1}K^{−1})/(q − q^{−1})², with the coproduct ΔE = E⊗K + 1⊗E,
ΔF = F⊗1 + K^{−1}⊗F (the probe's). Write Ω_i for Ω on factor i, A = Ω₁₂, B = Ω₂₃, Ω_T for Ω on the
whole triple product, β = q² + q^{−2} and ρ = ((q + q^{−1})/(q − q^{−1}))².

**Askey–Wilson relations (proved).** In U_q(sl₂)^{⊗3}, with q a formal variable:
- (AW1) A²B − βABA + BA² + ρB = −(q − q^{−1})²(Ω₁Ω₃ + Ω₂Ω_T)A + (q + q^{−1})(Ω₁Ω_T + Ω₂Ω₃);
- (AW2) B²A − βBAB + AB² + ρA = −(q − q^{−1})²(Ω₁Ω₃ + Ω₂Ω_T)B + (q + q^{−1})(Ω₃Ω_T + Ω₁Ω₂).

Proof: an exact computation in the PBW basis F^aK^kE^c of each factor, with coefficients in ℚ(q)
(`integral_weights/askey_wilson_relations_check.py`); the residual is zero for both relations. The
coefficients were found by a linear fit at q = 2 and q = 3 and then verified symbolically.

**Tridiagonality.** Take the commutator of (AW2) with B. The right side commutes with B, so
[B, B²A − βBAB + AB² + ρA] = 0. In an eigenbasis of B with eigenvalues θ_j, this gives
(θ_j − θ_k)P(θ_j, θ_k)A_{jk} = 0, where P(x, y) = x² − βxy + y² + ρ. For θ_j = c(u_j + u_j^{−1}) with
u_j = q^{2λ−2j+1}, P factors as
(r − b)(r − b^{−1})·(stuff), with r = u_k/u_j and b = q², and the second factor vanishes only if
2λ = j + k or 2λ = j + k − 2. So at λ = −1, at λ = n, and at generic λ, A is tridiagonal in the
B-eigenbasis. The same argument with (AW1) gives the symmetric statement, and the eigenvalues are
distinct (2λ ≠ j + k − 1). The tridiagonality was also confirmed directly
(`tridiagonality_check.py`, q = 2 and 3, n up to 9, generic t and both endpoints).

**The recurrence is the q-Racah recurrence.** On H_n the Casimirs act as scalars:
Ω₁ = Ω₂ = Ω₃ = ω(λ) and Ω_T = ω(3λ − 2n). Then the (j, j) entry of (AW2) gives the diagonal entries
of A in the B-eigenbasis,
ã_j = (ω² + ωω_T)((q + q^{−1}) − (q − q^{−1})²θ_j) / ((2 − β)θ_j² + ρ).
The (j, j) entry of (AW1) gives a first-order recursion for x̃_j = A_{j,j−1}A_{j−1,j}, starting
from x̃₀ = 0. Both agree identically, as rational functions of q, t, q^{2j} and q^{2n}, with the
q-Racah recurrence data ã_j = κ(1 + γδb − A_j − C_j) and x̃_j = κ²A_{j−1}C_j. Here κ = q^{2λ+1}/(q − q^{−1})²,
and the parameters are base b = q², α = β = b^{−λ−1}, γ = b^{−n−1}, δ = b^{n−1−2λ}
(`qracah_dictionary_from_aw.py`, sympy `simplify` to 0). A tridiagonal matrix with these entries has
eigenvectors whose coordinates are q-Racah polynomials R_j(μ(i)), and A's eigenvectors are the L_i.
So the normalised recoupling matrix is the q-Racah matrix at every depth. This is a derivation, not
a citation, and it agrees with the exact checks at n = 2, …, 8.

**Orthogonality** (fact 2) then follows from the finite orthogonality of q-Racah polynomials
(Koekoek–Lesky–Swarttouw (14.2.2)). At λ = −1 every weight factor is nonzero for 0 ≤ x ≤ n:
(b; b)_x, (b^{−n}; b)_x, (b^{n+2}; b)_x and 1 − b^{2x+1}.

### The whole chain

For every depth n, at λ = −1:
1. AW relations, which give tridiagonality and the q-Racah form.
2. Two Sears transformations, which give the reflection C(q^{n−1}/t) ≐ C(t) with both indices reversed.
3. Nonzero prefactors and scalings at λ = −1 and at λ = n.
4. Berenstein–Zwicknagl at λ = n, so the even/odd block has full rank there.
5. Transfer of the full rank to λ = −1: directly for even n, and through Jacobi plus orthogonality
   for odd n.

So Λ³_σ M(−1) = 0 at every depth **for generic q**: q transcendental, or outside a countable set. Berenstein–Zwicknagl work over ℂ(q), so at a fixed real q the rank at λ = n is known only for all but finitely many q per depth. Statement (V) at a fixed q, such as q₀, needs BZ's rank statement at that q. Every other step needs only that q is not a root of unity. Statement (V′) for the other integer weights
λ = −m ≤ −1 needs step 3 at λ = −m and λ = n − 1 + m. It is the same kind of exponent check and has
not yet been written out.

**Caveats.** The AW proof is a computer-algebra computation and should be checked independently,
for example by a second implementation or in Lean. The endpoint nonvanishing in step 3 was checked
by hand on the exponents and numerically for n ≤ 9.

### Independent checks and referee review (2026-12-28)

**Second implementation.** `integral_weights/askey_wilson_independent_check.py` is separate code: explicit
matrices on the weight spaces of M(λ₁) ⊗ M(λ₂) ⊗ M(λ₃), with no PBW normal ordering. Both relations
hold exactly in 30 of 30 cases (random rational q, distinct λ_i, depths 0 to 4).

**Fresh referee.** A referee read the whole argument and reran the scripts. They found no fatal gap.
They confirmed:
- the AW relations, and that they are non-vacuous;
- the tridiagonality direction, the factorisation of P, and the endpoint exclusions;
- the dictionary;
- the Sears chain, done independently, with prefactors
  P₁(j) = (b^{λ+1−j}, b^{n−j−λ}; b)_j / (b^{−λ}, b^{n−1−3λ}; b)_j · b^{j(j−1−2λ)} and
  P₂(i) = (b^{n+i−1−3λ}, b^{i−λ}; b)_{n−i} / (b^{−λ}, b^{λ+1−n}; b)_{n−i} · b^{(n−i)(2λ−n−i+1)},
  in the (e/a, f/a) form of Gasper–Rahman (2.10.4). Both are nonzero and finite at λ = −1 and at λ = n;
- every recurrence and weight factor at both endpoints. At λ = n the weights are (b^{−n})_x, (b^{−2n−1})_x,
  (b^{n+2})_x and 1 − b^{2x−2n−1}, and A_n ≡ 0 identically;
- the block convention, and the Jacobi step;
- that BZ at λ = n is legitimate, since depths ≤ n embed in the semisimple V_n^{⊗3}.

Fixes adopted from the review (they supersede the text above where the two differ):
1. **Which matrix is q-Racah.** The recurrence shows that D = C⁻¹ (L_i = Σ_j D_{ij}R_j) has
   D_{ij} ≐ R_j(μ(i)). The form of C then follows from the *external* finite orthogonality of q-Racah
   polynomials (KLS (14.2.2)), C = D⁻¹ = D₁PᵀD₂. Orthogonality is not derived from the form of C,
   which would be circular. The Sears reflection is a statement about P and holds for D and C alike.
2. **Generic t, then continuity.** At (λ = −1, j = 0) and (λ = n, j = n) the AW diagonal equation is
   0 = 0, so ã_j is not determined there. The identification is proved as an identity of rational
   functions at generic t and extended to the endpoints by continuity of the normalised matrix. That
   continuity uses C_{0,i}, C_{j,0} ≠ 0, which the Leonard-pair argument supplies at both endpoints.
3. **Jacobi at λ = −1.** Use C(q^{−1})[O, E] ≐ C(q^n)[E, O] ≠ 0 (reflection plus BZ). Then Jacobi and
   orthogonality *at λ = −1* give det C(q^{−1})[E, O] ≐ det C(q^{−1})[O, E] / det C(q^{−1}) ≠ 0.
4. **Generic q** (see above): the result holds for generic q, not yet at a fixed real q.
5. **From the block to the whole weight space.** M(−1)^{⊗3} is semisimple: the components M(−3−2m) are
   irreducible with distinct Casimirs. So W_n = ⊕_m F^{n−m}H_m, and induction over the depths m ≤ n
   turns block rank at every depth into Λ³ = 0 on all of W_n. At λ = n the passage from BZ's vanishing
   to the highest-weight block uses semisimplicity of the truncation inside V_n^{⊗3}.
6. **Dual data.** The AW pair is symmetric under A ↔ B, Ω₁ ↔ Ω₃, and Ω₁ = Ω₃ on H_n. So B in the
   A-basis has the same irreducible q-Racah data, which gives a Leonard pair at both endpoints.
7. **Sign classes.** BZ define S²_σ as the span of the positive-eigenvalue eigenvectors of σ.
   Rescaling R by a positive scalar, or using σ⁻¹, does not change the classes (−1)^j.

The "Gaps that remain (a), (b)" paragraph and the λ = −1 status lines earlier in this note record
the state before this section and are superseded by it.

### Fixed q: the statement fails at special real q (2026-12-28)

The block at λ = n, i.e. the q-Racah matrix with α = β = γ = δ = b^{−n−1}, was computed exactly as a
rational function of q (`integral_weights/fixed_q_block_det.py`). For even n the Gram determinant was
used.
- n = 3: −q⁴(q−1)²(q+1)²Φ₁₀(q)Φ₅(q) over cyclotomic factors. It vanishes only at q = ±1.
- n = 4: cyclotomic factors times a degree-72 polynomial with positive coefficients. No real root
  except at roots of unity.
- **n = 5:** the numerator contains **q⁶ + q⁵ − q⁴ − q³ − q² + q + 1**, which has the real roots
  q ≈ 1.5560302 and q ≈ 0.6426611 (reciprocal).
- n = 6: positive real roots only at q = 1.
- **n = 7:** further real roots q ≈ 1.4452257 and 1.6635204, and their reciprocals.

At a root of the n = 5 factor, Λ³_σ M(−1) is **nonzero** at depth 5: the deficit is 1 at λ = −1 and at
λ = 5. This was checked exactly mod p at two roots for each of p = 10009, 10037 and 10061, with
deficit 0 at q = 3 as a control (`fixed_q_counterexample_modp.py`). So BZ's vanishing over ℂ(q) does
not specialise to every real q.

**Corrected statement.** Let Z be the set of q > 0, q ≠ 1, at which some depth-n block determinant
vanishes. Z is a countable set of algebraic numbers. Then Λ³_σ M(−1) = 0 at every depth if and only
if q ∉ Z. The "if" direction is the proof above, run at fixed q. The "only if" direction holds
because the transfer is an equivalence at λ = −1.

**At q₀ ≈ 1.10997858.** At the 16-digit decimal value 1.109978582751381 of q₀, the λ = −1 block
has full column rank at every depth n ≤ 23. This is an exact rational computation
(`q0_block_exact.py`). It replaces an earlier floating-point scan, which also found no zero.
Whether q₀ ∉ Z is **open**. It depends on what q₀ is as a number, and no finite computation
settles it. Until then the slot premise at q₀ is the named condition q₀ ∉ Z.

Tracked in bean `qou-vm1x`.

## Status

- Every depth, all λ outside a finite set per depth: **proved**, citing Berenstein–Zwicknagl 2.35.
- λ = −1: exact to depth 40. Every depth is open; the missing statement is (V), and the evidence points to (V′) (all real λ ≤ −1). What is needed is a closed form of det_n(q⁻¹, q), or
  a reason the accidental factors never vanish at t = q⁻¹.
- Consequence for N18: the level premise is not supplied by the slot's own braiding. Now that holds
  at every depth for almost every weight, not only up to a checked depth. N18's register sentence
  ("exact to depth 12") understates this. Changing it is the owner's decision.
