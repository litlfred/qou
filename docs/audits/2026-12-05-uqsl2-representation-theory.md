# Representation and character theory of U_q(sl₂), generic and at roots of unity

Date: 2026-12-05. Status: reference writeup; classical results are cited, not re-derived.
Scope: pure algebra. Mapping characters to the Standard Model and searching for accuracy
anomalies belongs to the thread "Audit representation characters for missing content".
No measured values enter anything below.

Lean: [`QOU/QuantumGroup/QuantumIntegers.lean`](../../folio/quantum-observable-universe/lean/QOU/QuantumGroup/QuantumIntegers.lean)
(sorry-free, `lean` exit 0, core Lean only, over any `Lean.Grind.CommRing`).

## 0. Literature (read first)

| Topic | Source |
|---|---|
| Presentation, Hopf structure, R-matrix, f.d. modules at generic q | Kassel, *Quantum Groups*, Ch. VI–VII, XVII; Jantzen, *Lectures on Quantum Groups*, Ch. 2–3; Chari–Pressley, *A Guide to Quantum Groups*, §10–11 |
| Roots of unity, large centre, DK form | De Concini–Kac 1990; De Concini–Procesi; Jantzen Ch. 3; Kassel VII |
| Divided powers, Frobenius, small quantum group | Lusztig 1990 (Finite dimensional Hopf algebras arising from quantized universal enveloping algebras; Quantum groups at roots of 1) |
| Weyl, tilting, linkage, Steinberg and Donkin tensor products | Andersen–Polo–Wen 1991; Andersen 1992 (tilting at roots of unity); Andersen–Paradowski 1995 (fusion categories) |
| Negligible ideal, Verlinde category | Kirillov–Reshetikhin 1988; Andersen–Paradowski; Sawin; Turaev, *Quantum invariants*, Ch. XII |
| Tensor ideals in tilting category | Ostrik, [Tensor ideals in the category of tilting modules](https://arxiv.org/pdf/q-alg/9611033) |
| Small quantum sl₂: projectives, blocks, tame type | Xiao 1990; Suter 1994; Kerler; Chin–Musson; Farnsteiner, [support varieties and representation type of small quantum groups](https://arxiv.org/pdf/0910.1383) |
| Centre of small quantum sl₂ | Kerler; Feigin–Gainutdinov–Semikhatov–Tipunin (FGST) 2006; see also [Lachowska–Qi](https://arxiv.org/pdf/1604.07380) |
| Logarithmic/triplet picture | FGST; Creutzig–Gainutdinov–Runkel, Nagatomo–Tsuchiya (quasi-Hopf modification) |
| Schur–Weyl to Temperley–Lieb | Jimbo 1986; Martin; Du–Parshall–Scott; Härterich |

Searches for the centre and Ostrik's theorem, and for tame type, were run on 2026-12-05
and the cited papers exist; I did not re-read each proof. Entries marked (†) below are
statements I am recalling from the literature and have not re-derived or machine-checked.

## 1. Conventions

U_q = U_q(sl₂) over a field k, q ∈ k^×, q² ≠ 1. Generators E, F, K^{±1}:

    K E K⁻¹ = q² E,  K F K⁻¹ = q⁻² F,  [E,F] = (K − K⁻¹)/(q − q⁻¹)
    Δ E = 1⊗E + E⊗K,  Δ F = K⁻¹⊗F + F⊗1,  Δ K = K⊗K

E is (1,K)-skew-primitive, F is (K⁻¹,1)-skew-primitive, K group-like. So U_q is pointed with
coradical k[K^{±1}]. Quantum integer [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹) = u_n(t), t = q + q⁻¹,
where u_0 = 0, u_1 = 1, u_{n+2} = t u_{n+1} − u_n (Chebyshev of the second kind; Lean `u`).
Let ℓ = order of q² (so [ℓ] = 0 and ℓ is minimal with that property when q has order ℓ or 2ℓ).

Corpus dictionary. The Hecke generator σ_i has eigenvalues q and −q⁻¹; the R-matrix of U_q
on V(1)⊗V(1) has the same eigenvalue ratio −q² up to a global scalar. V(1) is the two-dimensional module
(isospin or spin ½ label), V(n) the (n+1)-dimensional Weyl module (spin n/2).

## 2. Generic q (not a root of unity)

All statements classical (Jantzen Ch. 2, Kassel VII, Chari–Pressley 10.1).

1. **Simple modules.** For each n ≥ 0 and sign ε = ±1 one simple V_ε(n), dim n+1, with K
   acting on the weight basis with eigenvalues ε q^{n−2i}, i = 0..n. These are all f.d. simples.
2. **Complete reducibility.** Every f.d. module is a direct sum of V_ε(n). Hence there are no
   non-split extensions: Ext¹ = 0 in the f.d. category.
3. **Characters.** ch V(n) = Σ_{i=0}^n x^{n−2i}. Characters are q-independent; they
   determine the module (type 1). The Grothendieck ring K₀ ≅ ℤ[x + x⁻¹] ≅ ℤ[X], with
   [V(n)] = U_n(X/2) (Chebyshev, same recursion as `u` with t = X). Type −1 modules add a
   factor ℤ[ℤ/2].
4. **Clebsch–Gordan.** V(m)⊗V(n) ≅ ⊕_{k=0}^{min(m,n)} V(m+n−2k). Quantum dimension
   dim_q V(n) = [n+1]. Lean: `u_cg` proves
   [m+1][m+d+1] = Σ_{k≤m} [d+2k+1], the dimension shadow of CG, over any commutative ring;
   `u_add` is the underlying addition formula `[m+n+1] = [m+1][n+1] − [m][n]`.
5. **Centre.** Z(U_q) = k[C], C = FE + (qK + q⁻¹K⁻¹)/(q − q⁻¹)². On V(n),
   C = (q^{n+1} + q^{−n−1})/(q − q⁻¹)². (Checked by acting on a highest weight vector.)
   The Harish-Chandra map identifies Z with the W-invariants under the dot action.
6. **Braiding and ribbon.** Rep U_q (type 1, completed) is braided via
   R = q^{H⊗H/2} Σ_n q^{n(n−1)/2} (q−q⁻¹)ⁿ/[n]! Eⁿ⊗Fⁿ; twist on V(n) is q^{n(n+2)/2}.
   The Drinfeld double of the Borel U_q(b₊) maps onto U_q after identifying the two Cartan copies (Kassel XVII).
7. **Schur–Weyl.** V(1)^{⊗n} ≅ ⊕_{λ⊢n, ≤2 rows} S^λ ⊗ V(λ₁−λ₂), and End_{U_q}(V(1)^{⊗n}) is the
   Temperley–Lieb quotient TL_n(δ) of the Hecke algebra H_n(q) with δ = −[2]. (Jimbo.) The
   corpus rule that the Markov weight y_λ vanishes on three-row shapes under convention D is exactly this
   quotient: it restricts Wedderburn blocks of H_n(q) to the two-row ones.
8. **Ideals (†).** Two-sided ideals of U_q: the annihilator of a Verma module M(λ) is
   generated by C − c(λ) (analogue of Dixmier for sl₂); the finite-codimension primitive ideals
   are exactly ker(U_q → End V_ε(n)), of codimension (n+1)². The Hopf ideals containing (E, F) correspond to
   subgroups of the group-like group generated by K.
9. **Hopf subalgebras (†).** Generated by group-likes and skew-primitives: k[K^{±N}] (N ≥ 0),
   B₊ = ⟨E, K^{±1}⟩, B₋ = ⟨F, K^{±1}⟩, and U_q. A subalgebra generated by E^m with m > 1 is not a
   Hopf subalgebra, because Δ(E^m) contains q-binomials [m choose j] ≠ 0.
   This is what changes at roots of unity (§3).

Everything here holds at q₀ ≈ 1.11 (real, >1): q₀ is not a root of unity
(`QOU.BringsSurface.RealQNotRootOfUnity`), so the corpus's production representation theory is
this section.

## 3. Roots of unity

Let ℓ be the order of q². Three algebras, which must not be conflated:

* U^{DK}: the De Concini–Kac form (E, F, K as above).
* U^{Lus}: Lusztig's divided-power form, generated by E^{(n)}, F^{(n)}, K^{±1} and binomials of K.
* u_q: the small (Frobenius–Lusztig kernel) quantum group, E^ℓ = F^ℓ = 0, K^ℓ = 1 (ℓ odd for the clean statements).

Hopf maps: u_q ↪ U^{Lus} ↠ U(sl₂)_k (quantum Frobenius, k of characteristic 0 here), with
u_q the Hopf kernel (Lusztig). U^{DK} → U^{Lus}-type comparison: E^ℓ, F^ℓ, K^{±ℓ} are central in U^{DK}
and generate the "Frobenius" centre Z₀.

### 3.1 De Concini–Kac form (ℓ odd)

* Centre Z = Z₀ ⊗_{Z₀∩Z₁} Z₁ with Z₀ = k[E^ℓ, F^ℓ, K^{±ℓ}] and Z₁ = k[C] (Harish-Chandra part);
  Z₀∩Z₁ = k[K^ℓ + K^{−ℓ}]. U is a free Z₀-module of rank ℓ³, a degree-ℓ PI algebra;
  [Frac Z : Frac Z₀] = ℓ. Spec Z₀ is the dual Poisson–Lie group of SL₂ (De Concini–Kac–Procesi).
* Every simple module has dimension ≤ ℓ, and is highest-weight after specialising the central character.
  Generic central characters give dimension ℓ (cyclic modules, E^ℓ, F^ℓ ≠ 0).
* Highest weight modules L(λ) (E^ℓ = F^ℓ = 0 type): dim L(λ) = r, where r ∈ {1, …, ℓ−1} is minimal with
  λ² = q^{2(r−1)}, and ℓ if no such r exists. (Computation: E F^r v = [r](λq^{1−r} − λ⁻¹q^{r−1})/(q−q⁻¹) F^{r−1}v.)

### 3.2 Lusztig form: Weyl, simple, tilting, projective

Linkage. The W_ℓ-dot-orbit of the weight μ is {±(μ+1) + 2ℓm} − 1. Weights μ ≡ −1 mod ℓ are
the Steinberg line (singular): V(μ) = L(μ) = T(μ) is simple, tilting and (over u_q) projective for μ = ℓ−1.

* **Simples** (Steinberg tensor product): L(λ₀ + ℓλ₁) = L(λ₀) ⊗ Fr*L(λ₁), 0 ≤ λ₀ ≤ ℓ−1;
  L(λ₀) = V(λ₀). dim = (λ₀+1)(λ₁+1).
* **Weyl modules.** V(n), dim n+1. For ℓ ≤ n ≤ 2ℓ−2, V(n) has the two composition factors L(n) and L(2ℓ−2−n).
  For larger n the factors follow from the Steinberg tensor product theorem (†: multiplicities are ≤ 1 for sl₂).
* **Tilting** (Andersen; Donkin tensor product): T(n) = V(n) for n ≤ ℓ−1, and
  T(ℓ−1+b+ℓm) = T(ℓ−1+b) ⊗ Fr*T(m) for 0 ≤ b ≤ ℓ−1; T(n) for ℓ ≤ n ≤ 2ℓ−2 has a Weyl filtration
  V(n), V(2ℓ−2−n), dim 2ℓ.
* **Characters.** The character map is injective on K₀ of f.d. type 1 modules and K₀(Rep U^{Lus}) ≅ ℤ[X],
  with basis [V(n)] = U_n(X/2). Frobenius: [Fr*V(1)] = [V(ℓ)] − [V(ℓ−2)] = 2T_ℓ(X/2) (first-kind Chebyshev).
  **Lean (`u_steinberg`):** with y = [ℓ+1] − [ℓ−1] (`frob`), [ℓ(m+1)] = [ℓ]·u_{m+1}(y), i.e. the Weyl character of
  V(ℓ(m+1)−1) is the Steinberg character times the Frobenius twist of V(m), and the negligible ideal (u_ℓ) contains every
  [ℓ(m+1)]. Supporting lemma `u_shift`: [n+2ℓ] + [n] = y·[n+ℓ].
  So the **characters of all simple, Weyl, tilting modules are explicit Laurent polynomials**; the new feature at a root
  of unity is that simple ≠ Weyl, not that characters are missing.
* **Quantum dimension at a root of unity.** `u_periodic`/`u_pred_sq` (Lean): if [ℓ] = 0 then
  [n+ℓ] = −[ℓ−1][n], [ℓ−1]² = 1, hence [n+2ℓ] = [n]. In particular dim_q T(n) = 0 for n ≥ ℓ−1.

### 3.3 Small quantum group u_q (ℓ odd)

* dim u_q = ℓ³. Simples L(r), r = 0..ℓ−1 (dim r+1), ℓ of them (type 1).
* Projective covers: P(ℓ−1) = L(ℓ−1) (Steinberg, dim ℓ, a block by itself); for 0 ≤ r ≤ ℓ−2
  dim P(r) = 2ℓ. Check: Σ dim L · dim P = ℓ² + 2ℓ·Σ_{r=0}^{ℓ−2}(r+1) = ℓ³. ✓
* Blocks: {Steinberg} and (ℓ−1)/2 blocks {L(r), L(ℓ−2−r)}. Each two-simple block is Morita equivalent to the
  quiver with two vertices, two arrows each way and the Kronecker-type commutation relations; P(r) has Loewy layers
  L(r) | 2·L(ℓ−2−r) | L(r), dims (r+1) + 2(ℓ−1−r) + (r+1) = 2ℓ. (†)
* Representation type: **tame** (Suter, Xiao, Farnsteiner): indecomposables in a regular block include
  one-parameter P¹-families of Kronecker type; the Steinberg block is semisimple. (†)
* Centre: dim Z(u_q) = (3ℓ−1)/2, as 3 per regular block plus 1 for Steinberg:
  3(ℓ−1)/2 + 1 = (3ℓ−1)/2. ✓ (†, Kerler; for q = e^{iπ/p} and K^{2p} = 1 the same count gives the FGST value 3p−1.)
  Z(u_q) = Harish-Chandra part (k[C]-image) + a Frobenius-type part spanned by socle elements of the P(r).
* Borel u_q(b₊) = ⟨E, K⟩ is the Taft algebra of dim ℓ²: ℓ one-dimensional simples K ↦ q^i, projectives
  uniserial of length ℓ. Cartan part k[K]/(K^ℓ − 1) ≅ k^ℓ. For ℓ prime the Hopf subalgebras of the Taft algebra are
  k, k[K], T_ℓ (†).
* Even order of q: K^{2ℓ} = 1 forms of u_q have twice as many simples (types ±), dim 2ℓ³; no
  new indecomposable families (FGST, q = e^{iπ/p}).

### 3.4 Ideals

* **Negligible (Verlinde) ideal.** Morphisms in Tilt whose composition with every morphism has trace 0; objects are
  the T(n), n ≥ ℓ−1 (zero quantum dimension). The quotient is the semisimple Verlinde category with simples
  T(0..ℓ−2), fusion V_r ⊗ V_s = ⊕_{t=|r−s|, step 2}^{min(r+s, 2ℓ−4−r−s)} V_t.
  On Grothendieck rings: K₀(Verlinde) = ℤ[X]/(U_{ℓ−1}(X/2)), U_{ℓ−1} being the class of [St]; characters are
  evaluations X = 2cos(πj/ℓ), j = 1..ℓ−1, with S-matrix √(2/ℓ)·sin(π(r+1)j/ℓ).
  (The braiding depends on a choice of root of q^{1/2} and, for ℓ odd, on a ℤ/2 sign twist (†).)
* **Tensor ideals of Tilt.** Checked against the abstract of
  [Ostrik, q-alg/9611033](https://arxiv.org/abs/q-alg/9611033): for each right cell A of the affine Weyl group the tilting
  modules with weights in alcoves of cells strictly below A form a tensor ideal, generalising Andersen's negligible ideal
  (the cell {e}). **It does not claim these are all tensor ideals, and says nothing about sl₂.** My earlier
  "exactly three ideals for sl₂" was a recollection and is **not confirmed**; I withdraw it. What is established for
  sl₂: 0 ⊂ ⟨T(ℓ−1)⟩ (negligible) ⊂ Tilt are tensor ideals. Whether there are others is open here.
* **Tensor ideals of the f.d. category.** Via support varieties, with H^•(u_q, k) ≅ O(N), N the nilcone of sl₂ (Ginzburg–Kumar),
  thick tensor ideals of the stable category correspond to specialisation-closed subsets of P¹ (†; standard
  BIK-type statement, not rechecked here).
* **Ring ideals.** In U^{DK}, central ideals from points of Spec Z; the finite-codimension primitive ideals are
  ker(U → End L) for the simples in §3.1. The Hopf ideals are generated by central group-likes and (E^ℓ, F^ℓ, K^ℓ − c).

### 3.5 Hopf subalgebras and quotients at roots of unity

New Hopf subalgebras appear exactly where q-binomials vanish: ⟨E^ℓ, F^ℓ, K^{±ℓ}⟩ (Frobenius image), u_q, the Borels u_q(b_±),
U(sl₂)-quotient Fr: U^{Lus} → U(sl₂) with Hopf kernel u_q, and the Taft algebras above.

## 4. Link to the corpus

| Corpus object | Representation-theoretic content | Where |
|---|---|---|
| H_n(q), Hecke σ_i, eigenvalues q, −q⁻¹ | Schur–Weyl partner of U_q(sl₂); Wedderburn blocks (λ ⊢ n) with ≤ 2 rows are the image | §2 item 7; `JimboGLWeyl.lean`, `KauffmanTL3.lean` |
| Convention D, y_(1³) = 0 | TL quotient (negligible three-row block) | `ConventionDAdmissibleRoots.lean` (cited) |
| Markov trace, Jones–Wenzl | quantum trace tr_q on V(1)^{⊗n}, [n+1] weights | `JonesMarkovWenzl.lean` |
| Quantum dimensions [n+1], CG | `u_cg`, `u_add` here | this PR |
| Fibonacci at 5th root, Kirillov–Ostrik ADE | Verlinde category ℓ = 5, T(0..3); even part {T(0), T(2)} = Fibonacci | `FibonacciAtRootOfUnity.lean`, `KirillovOstrikADE.lean` |
| E₈ spectra at 60th roots | [2]_q = t roots of Coxeter polynomials, same recursion as `u` | `KirillovOstrikADE.lean` §3 |
| q₀ real | generic case: semisimple, no negligible ideal | `RealQNotRootOfUnity.lean` |
| SU_q(2) fibre algebras, divided powers | basis theorem in `enveloping-algebra.md`; divided powers only for [n]! ≠ 0 | `braids-and-knots/enveloping-algebra.md` |

**Which cases the QOU model needs.** Production compute sits at generic real q₀: Weyl characters, CG, TL quotient
(§2). Roots of unity enter only through Fibonacci, the ADE/Bring chain, and string-net statements. For those the
needed objects are the Verlinde categories at ℓ = 5 (and ℓ = 30 for E₈), i.e. §3.4.

**Missing from the corpus (as far as a grep of `folio/` shows; not exhaustive):** a block stating the classification of
simples/Weyl/tilting at roots of unity (§3.2); the small-quantum-group block structure and tame type (§3.3);
the type −1 (sign) modules and the K₀ ring statement; the three-ideal classification of tensor ideals; the explicit
Frobenius character 2T_ℓ(X/2). These are candidate content blocks; the owner decides whether to promote any
(ask-owner rule, new content).

## 5. Verification status of the recalled items (checked against sources on 2026-12-05)

| Item | Status | Source read |
|---|---|---|
| Block quiver of u_q(sl₂) (two vertices, arrows τ₁^±, τ₂^±, relations τ_i^±τ_i^∓ = 0, τ₁^±τ₂^∓ = τ₂^±τ₁^∓), 8-dim basic block algebra | checked | [arXiv 0901.4221](https://arxiv.org/pdf/0901.4221v2), for the restricted quantum group at a primitive 2p-th root (so K^{2p}=1, two simples per index; the ℓ-odd u_q has half as many simples, same block shape) |
| P_s^± top and socle X_s^±, Loewy length 3, dim 2p; P = injective | checked | same |
| Tame representation type; Kronecker/Ã₁ real and imaginary root families | checked (stated there as known, attributed to Suter/Xiao) | same; original Suter 1994 and Xiao 1997 not opened |
| Centre dimension (3ℓ−1)/2 for sl₂; regular block contributes 3, Steinberg 1; regular block local algebra {1,t,s}, t s = t² = s² = 0 | checked | [arXiv math/0107098](https://arxiv.org/pdf/math/0107098), Cor. 6.2, Thm 5.5; it says this agrees with Kerler |
| 3p−1 for the K^{2p}=1 version (FGST) | not checked (FGST not opened); consistent with the same block count | none |
| Ostrik's tensor ideals | partly checked, see §3.4; "exactly three for sl₂" **withdrawn** | Ostrik abstract |
| Steinberg tensor product theorem L(λ₀+λ₁) = L(λ₀) ⊗ Fr*L(λ₁), Steinberg module projective and injective over u_q | checked | Lusztig 1989 Thm 7.4 as restated in [arXiv 2306.14453](https://arxiv.org/pdf/2306.14453) Thm 8.7, Cor. 8.8, intro (any torsion q; sl₂ is the case ℓ_α = ℓ) |
| Linkage with the ℓ-dilated dot action and translations by ℓ·(root lattice), so for sl₂ the orbit is {±(μ+1)+2ℓm}−1 | checked for ℓ odd, ℓ ≥ h | [arXiv 2304.07796](https://arxiv.org/html/2304.07796v2) §1.4–1.5 (cites Jantzen II.7); even ℓ not covered by that source |
| Thick tensor ideals of the f.d. category, general g | checked as existing: classified in [Boe–Kujawa–Nakano, arXiv 1702.01289](https://arxiv.org/abs/1702.01289) | abstract only. **My "specialisation-closed subsets of P¹ for sl₂" is NOT stated there and is unverified; re-checked 2026-12-05 against 1702.01289, 1909.04304 (abstract) and 2304.07796 with no hit; BKN state the small-quantum-group tensor product property is open. The earlier attribution to Nakano–Vashaw–Yakimov was wrong.** |
| Right coideal subalgebras of ū_q(sl₂), N odd: ⟨K^r⟩, ⟨K^r,E⟩, ⟨K^r,F̃⟩ (r\|N), the whole algebra, plus the families with E+αF̃+βK | checked | [arXiv 2410.10064](https://arxiv.org/pdf/2410.10064) Thm 4.1. It does not classify Hopf subalgebras or Hopf ideals. |
| Hopf subalgebras of the finite quotient (N odd): ⟨K^r⟩ (r\|N), ⟨K,E⟩, ⟨K,F̃⟩, whole | derived by me from Thm 4.1 (a (1,K)-skew-primitive E forces K into a Hopf subalgebra); consistent with Gelaki, [arXiv math/9801130](https://arxiv.org/pdf/math/9801130) Lemma 2.8 (non-group Hopf subalgebras of Radford/Taft-type algebras are k⟨a^{N/s}, x⟩) | derivation mine; sources are Thm 4.1 and Lemma 2.8 |
| Hopf subalgebras and Hopf ideals of generic U_q(sl₂); primitive-ideal list | **not verified** (coideal list at generic q is Vocke's, with a group-like-intersection hypothesis, per 2410.10064) | none |
| Donkin tensor product theorem for tilting modules, T(n) for ℓ ≤ n ≤ 2ℓ−2 has a two-step Weyl filtration of dim 2ℓ | **not verified** (re-checked 2026-12-05: Andersen CMP 149 abstract, arXiv 2211.10037 and 1702.01289 do not state it either): Ostrik's [arXiv math/9902093](https://arxiv.org/pdf/math/9902093) does not state it; Andersen's original not opened | none |
| Kerler / Suter / Xiao originals | not opened | none |

## 6. What is proved here versus recalled

* Proved in Lean (sorry-free, any commutative ring): Steinberg factorisation `u_steinberg` and shift `u_shift`, addition formula, Cassini identity, CG dimension identity,
  periodicity and 2ℓ-periodicity at [ℓ] = 0, [ℓ−1]² = 1, classical limit [n] = n at t = 2,
  explicit zeros at ℓ = 2, 3.
* Verified by hand here: Casimir eigenvalue, dimension count ℓ³ of u_q, centre count (3ℓ−1)/2 from block decomposition,
  highest-weight dimension formula.
* Recalled from the literature (†): everything else marked.

Not formalised: injectivity of the character map on K₀ and the full ring isomorphism K₀ ≅ ℤ[X] (needs polynomial rings; the Lean file works over an arbitrary commutative ring R in place of ℤ[X], with t the class of V(1)).
