# The rational Drinfeld associator on the adeles: poles, function types, and the variety it carves out

Date: 2026-12-05. Thread request (voice-dictated): "Do we have the Drinfeld rational associator on the adeles? What does that tell us about the poles? What types of functions are its coefficients, and does that mean it carves out an algebra / an algebraic variety?" Reading taken: *Drinfeld rational associator, adelic*. Related beans: `qou-3fdg`, `qou-rat8`, `qou-undc`, `qou-tnz5`.
No measured value enters; everything below is mathematics. Items marked **[lit]** are quoted from the literature and not re-derived here; items marked **[mine]** are deductions made in this note and not checked in Lean.

## 1. Literature first

* Drinfeld, *On quasitriangular quasi-Hopf algebras and a group closely connected with Gal(Q̄/Q)*, Leningrad Math J. 2 (1991): associators `Φ` (group-like, pentagon, hexagon with parameter `μ`), the group `GRT₁` acting by `Φ ↦ Φ∘g`, its Lie algebra `grt₁` (his (5.17)–(5.20)), Prop. 5.7.
* Bar-Natan, *On associators and the Grothendieck–Teichmüller group I*, Selecta 4 (1998): rational associators exist, degree by degree.
* Le–Murakami 1996 and Furusho 2010/2011: `Φ_KZ` has coefficients that are multiple zeta values; the pentagon implies the hexagon (Furusho).
* Alekseev–Podkopaeva–Ševera, *On rational Drinfeld associators*, Selecta 17 (2011), arXiv:1002.2331: natural rational associators, denominators `D(n)`; the prime `p` first appears in degree `p−1`, with a simple pole.
* Deligne–Goncharov 2005; Brown, *Mixed Tate motives over Z*, Annals 2012: `grt₁` receives the motivic Galois Lie algebra, which is free on `σ₃, σ₅, …`; equality with `grt₁` is the open Deligne–Ihara conjecture.
* Drinfeld 1991 / Enriquez 2007 (cyclotomic): `Φ_KZ` modulo the second derived subalgebra is a ratio of Gamma functions (normalisation and sign conventions **not re-checked** here).

## 2. What the corpus has

| Item | Where | Status |
|---|---|---|
| Associator (pentagon, hexagon, inversion, group-like) as polynomial equations over `ℚ` in the truncated universal Drinfeld–Kohno algebra `U4 N` | `RationalAssociator/UniversalDK`, `AssociatorChain`, `Obstruction` | Lean, sorry-free |
| `GRT₁` conditions (5.12)–(5.15), group law (5.16), closure under composition | `GRTComposite`, `GRTClosure`, `GRTAction`, `HexagonUniversal` | Lean, sorry-free |
| `grt ⇒ GRT₁` by exponentiation, without a doubling hypothesis | `GRTFlowExact` | Lean, sorry-free |
| Existence of a rational associator mod every `N` from one `K`-associator (descent along `ℚ ⊂ K`) | `Descent`, `AssociatorChain.rational_associator_of_tower` | Lean; the input `KZAssociatorExists K` is a named hypothesis, no instance |
| Even rational associator through degree 10, exact; natural denominators `D(n)` met sharply | `NaturalDenominators*`, audit `2026-12-05-rational-associator-natural-denominators.md` | exact rational computation + Lean for the denominators; the degree ≥ 6 lifting step is a computer check, not Lean |
| The adelic shape of one transcendental step: finite places = algebraic tower, real place = one tail bound | `Core/ArchimedeanStep`, `Transcendental/BraidsAndKnots/AssociatorKZ` (`kz_associator`, tag T2) | Lean |

**There is no object called "the associator on the adeles" in the corpus**, and none in the literature as a single construction that I know of. What exists is the data of an associator at each place: `Φ_KZ ∈ M(ℂ)` at the real/complex place (Drinfeld; Le–Murakami), `M(ℚ_p) ≠ ∅` at each finite place (Drinfeld's `GT_p`; Furusho's p-adic KZ), and `M(ℚ)` (Bar-Natan; APŠ).

## 3. The variety **[lit] + [mine]**

Let `M_μ(K)` be the set of associators over a `ℚ`-algebra `K` with hexagon parameter `μ`.

1. **It is an affine pro-scheme over `ℚ`.** Every condition is a polynomial identity in the coefficients of `Φ` (this is exactly how `Obstruction.lean` and `GRTComposite.lean` state them). Truncated at degree `< N`, `M_μ^{(N)}` is an affine scheme of finite type over `ℚ`, cut out inside the affine space of group-like series by the pentagon, hexagon and inversion equations.
2. **It is a torsor.** `GRT₁` is a pro-unipotent group scheme over `ℚ`; it acts on `M_μ` on the right (`GRTAction`), and `M_1` is a `GRT₁`-torsor (Drinfeld). With `G_m` acting by rescaling, `⊔_μ M_μ` is a torsor under `GRT = GRT₁ ⋊ G_m` **[lit]**.
3. **Consequence: each truncation is an affine space.** A torsor under a unipotent group over `ℚ` with a rational point is isomorphic, as a variety, to the group, and by `exp` to its Lie algebra, which is a vector space. So `M_1^{(N)} ≅ 𝔸^{d_N}`, `d_N = dim grt₁^{(<N)}` **[mine]**. In particular it is smooth and rational, and `ℚ` is dense in `ℚ_p` and in `ℝ` there, so weak approximation holds at every truncation **[mine]**.
4. **Dimension.** `d_N` is not known in general. Brown gives `≥` (free Lie algebra on `σ₃, σ₅, …`); the matching upper bound is the open Deligne–Ihara conjecture **[lit]**. Corpus data are consistent with freeness: in degree 6 the even solution is unique, in degrees 8 and 10 the kernel is one-dimensional (`[σ₃,σ₅]`, `[σ₃,σ₇]`), as the free Lie algebra predicts. This is evidence from an even-part slice through degree 10, not a proof.
5. **The algebra.** The coordinate ring of `M_1^{(N)}` is a quotient of a polynomial ring over `ℚ` by the associator equations, and `GRT₁` acts through its Hopf algebra of functions. The `ℚ`-algebra generated by the coefficients of the Furusho `Φ_KZ` is the algebra of multiple zeta values; Brown shows it is spanned by motivic MZVs, whose structure as a graded algebra over `ℚ` is as predicted by the free Lie algebra count (Zagier's dimension conjecture is the open statement) **[lit]**.

So the answer to "does it carve out a variety" is yes, an affine pro-scheme over `ℚ`, a `GRT₁`-torsor, each truncation an affine space. The honest limits: the dimension count and the identification `grt₁ = Lie(motivic Galois)` are conjectures, and the corpus has proved only the polynomial form of the equations and the group-law pieces above.

## 4. The adelic reading **[mine]**

A rational associator is a point of `M(ℚ)`. Since `ℚ ⊂ ℝ` and `ℚ ⊂ ℚ_p` for every `p`, it **is** a point of `M(𝔸)` at every place at once, by base change; this is the content of `Descent.lean` run in the other direction. The extra structure is integrality: APŠ's *natural* condition says the degree-`n` coefficients lie in `D(n)⁻¹ ℤ`, i.e. the tower stays in an explicit `p`-adic ball at each finite `p`. In the corpus's adelic split (`Core/ArchimedeanStep`) that is the finite-place half, and the one archimedean input is `kz_associator`.

## 5. What this says about poles

* **At finite places** the poles are the denominators. APŠ: the prime `p` enters first in degree `p−1`, simple pole **[lit]**, matching the corpus table (5 in degree 4, 7 in degree 6, 11 in degree 10; bound attained in degrees 2, 4, 8). The degree-2 coefficient `1/24` is the size of `ζ(2)/(2πi)²`, consistent with `ζ(2k)/π^{2k}` having Bernoulli denominators (von Staudt–Clausen) **[mine, not re-checked in Lean]**.
* **At the real place** `Φ_KZ` has no poles in its coefficients. The poles of the KZ system sit at `0, 1, ∞` with residues `A, B, −A−B`; `Φ` is the regularised connection matrix between two of them. Modulo the second commutator, its generating function is the Gamma ratio `Γ(1−A)Γ(1−B)/Γ(1−A−B)` **[lit]**, whose poles at `A, B, A+B ∈ ℤ_{>0}` are the poles of the single-zeta part.
* **q-Gamma link (thread cmsg_011bkBLBMGfXd4kzKFRJBWKuV1Gd5M8qRhFV86iJ54dbk3).** The q-Gamma audit (PR 11992) already separates one real-place statement from finite-place towers. The associator fits the same shape: finite places algebraic and free, real place one hypothesis (`KZAssociatorExists`). I have **not** shown that the q-Gamma tower is the `q`-deformation of the Gamma ratio in this section; that would be the next question, and it is a conjecture here.
* **Braid-move poles (PR 12006).** Those are poles of a network response function (eigenvalues of a weighted Laplacian). I found no derivation connecting them to associator poles, and do not claim one.

## 6. Types of functions in the coefficients

| Place / object | Coefficient type |
|---|---|
| `Φ_KZ` over ℂ | multiple zeta values, iterated integrals of `dz/z, dz/(1−z)` on `[0,1]`, periods of mixed Tate motives over `ℤ` (Brown) **[lit]** |
| `Φ` over `ℚ_p` | p-adic MZVs (Coleman integration; Furusho) **[lit]** |
| rational `Φ` | rationals with denominators dividing `D(n)` (APŠ; corpus through degree 10) |
| q-analogue | q-MZVs (Bradley–Zhao), q-Gamma ratios; **no corpus statement** relating them to this `Φ` |

## 7. Open, and what I did not do

* No Lean added: the new statements (torsor, affine space, approximation) need Mathlib's group-scheme and unipotent-group machinery, which is not in the checkout; the polynomial form that they rest on is already in `RationalAssociator/`.
* Not proved: `M(ℚ)` torsor structure in Lean, freeness of `grt₁` (open in the literature), the degree ≥ 6 lifting in Lean, any `q`-deformation of the Gamma-ratio statement.
* Question to owner (not blocking): whether an *even* natural associator exists in all degrees (APŠ do not settle it); the corpus has it through degree 10.
