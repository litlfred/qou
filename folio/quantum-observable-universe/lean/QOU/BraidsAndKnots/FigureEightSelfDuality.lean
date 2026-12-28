/-
  Self-duality kills the bar-odd face — the algebraic half of the keystone
  CS(4_1)=0, formalized over a generic commutative ring with a bar-involution σ
  (NOT ℂ; §7c).

  Context (vpug / keystone). The QOU complex volume splits a substrate element
  V into a bar-EVEN (cosh / Vol / binding / Re) part and a bar-ODD (sinh /
  Chern–Simons / Q_β / Im) part — the archimedean (ℂ) instance being
  Re/Im under complex conjugation. The figure-eight 4_1 (the Higgs) is
  AMPHICHIRAL (self-dual: 4_1 = mirror 4_1), so its colored Jones is σ-fixed
  (J_N(q)=J_N(q^-1), verified exactly in figure_eight_aj_operator.py). The
  algebraic step proved here over any (R, σ) is that a σ-fixed element has zero
  bar-odd part, and (§6) that amphichirality forces CS to be 0 or half its
  period. Which of the two holds for 4_1 is Neumann's computed value
  CS(4_1) = 0, proved in `QOU.HyperbolicVolume.Neumann.figureEight_chernSimons`.

  This is the (R,σ)-generalization the literature's ℂ-results need (owner's
  "not just ℂ"): bar-involution σ replaces complex conjugation; the elementary
  self-duality argument is ring algebra. The hard saddle asymptotics
  (Vol(4_1) limit) stay conditional — see QOU/Knot/FigureEightVolume.lean.

  Complements the bar-parity descent in
  mass-endomorphism/binding-qbeta-complex-volume.lean (invol_descent); the NEW
  content here is the self-dual ⇒ Im-vanishes theorem.

  -- Ref: [kashaev1997] https://doi.org/10.1007/BF01239527
  -- Ref: [murakami-murakami2001] https://doi.org/10.1007/BF02392716
-/

import Mathlib.Algebra.Ring.Hom.Defs
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic

namespace QOU.Knot.SelfDuality

variable {R : Type*} [CommRing R] (σ : R →+* R)

/-- bar-EVEN part: `V + σV` (cosh / Vol / binding / Re face). -/
def barEven (V : R) : R := V + σ V

/-- bar-ODD part: `V − σV` (sinh / Chern–Simons / Q_β / Im face). -/
def barOdd (V : R) : R := V - σ V

/-- The two parities reconstruct `2V`. -/
theorem barEven_add_barOdd (V : R) : barEven σ V + barOdd σ V = 2 * V := by
  simp only [barEven, barOdd]; ring

/-- **Self-duality kills the imaginary face.** A σ-fixed (amphichiral /
    self-dual) element — the figure-eight 4_1 / Higgs — has zero bar-ODD part.
    This is the algebraic step behind CS(4_1) = 0; the value itself is
    the computation in `QOU.HyperbolicVolume.Neumann.figureEight_chernSimons`. -/
theorem selfDual_barOdd_zero (V : R) (hV : σ V = V) : barOdd σ V = 0 := by
  simp only [barOdd, hV, sub_self]

/-- For a self-dual element only the bar-EVEN (Vol / mass) face survives:
    `barEven σ V = 2V`. -/
theorem selfDual_barEven_two (V : R) (hV : σ V = V) : barEven σ V = 2 * V := by
  simp only [barEven, hV]; ring

/-- **Recurrence descent (the c_k ladder).** A three-term recurrence
    `Vp = c·Vk − Vm` with a σ-fixed (bar-even) multiplier `c` descends to BOTH
    parity recurrences at once — the algebraic engine of the c_k ladder
    (bar-even binding `c₂=−8` and bar-odd Q_β `c₂=−1` from one relation). -/
theorem recurrence_descent {Vp Vk Vm c : R} (hc : σ c = c)
    (h : Vp = c * Vk - Vm) :
    barEven σ Vp = c * barEven σ Vk - barEven σ Vm ∧
    barOdd σ Vp = c * barOdd σ Vk - barOdd σ Vm := by
  have hσ : σ Vp = c * σ Vk - σ Vm := by
    rw [h, map_sub, map_mul, hc]
  refine ⟨?_, ?_⟩
  · simp only [barEven]; rw [hσ, h]; ring
  · simp only [barOdd]; rw [hσ, h]; ring

/-- **Keystone corollary (algebraic form).** For any σ-fixed element `V`
    (the self-dual Higgs knot's invariant, once its σ-fixedness is granted),
    the bar-odd (CS / Q_β / Im) face is 0 and the bar-even (Vol / mass / Re)
    face is `2V`. The hypothesis `σ V = V` is an input, not derived here. Hence `Q_β` cannot be the figure-eight's own
    imaginary face — it must live in the many-body binding defect (see the
    CAL-123 reanalysis audit). -/
theorem higgs_complex_volume_real (V : R) (hSelfDual : σ V = V) :
    barOdd σ V = 0 ∧ barEven σ V = 2 * V :=
  ⟨selfDual_barOdd_zero σ V hSelfDual, selfDual_barEven_two σ V hSelfDual⟩

/-! ## §2. Explicit 3-Strand `4₁` Braid Word Mirror-Conjugation Amphichirality -/

/-- The canonical 3-strand Artin braid word `σ₁ σ₂⁻¹ σ₁ σ₂⁻¹` of the figure-eight knot `4₁`,
encoded by signed generator indices `[1, -2, 1, -2]` (`1 ↦ σ₁`, `-2 ↦ σ₂⁻¹`). -/
def figureEightBraidWord : List ℤ := [1, -2, 1, -2]

/-- The mirror braid word obtained by inverting every crossing sign (`σᵢ^ε ↦ σᵢ^{-ε}`). -/
def mirrorBraidWord (w : List ℤ) : List ℤ :=
  w.map Neg.neg

/-- The 3-strand diagram-flip involution `(1 ↔ 2, -1 ↔ -2)` corresponding to conjugation
by the half-twist `Δ₃ = σ₁ σ₂ σ₁` (`Δ₃ σ₁ Δ₃⁻¹ = σ₂`, `Δ₃ σ₂ Δ₃⁻¹ = σ₁`). -/
def flipThreeStrandGen (g : ℤ) : ℤ :=
  if g = 1 then 2
  else if g = -1 then -2
  else if g = 2 then 1
  else if g = -2 then -1
  else g

/-- Action of the 3-strand diagram-flip involution on a braid word. -/
def flipThreeStrandWord (w : List ℤ) : List ℤ :=
  w.map flipThreeStrandGen

/-- **Explicit 3-Strand `4₁` Braid Amphichirality Theorem:**
1. The mirror word `mirrorBraidWord figureEightBraidWord` is `[-1, 2, -1, 2]`.
2. Rotating `mirrorBraidWord figureEightBraidWord` cyclically by 1 step (Markov conjugation
   in the braid closure) yields `[2, -1, 2, -1]`, which is identically the diagram-flipped
   (`Δ₃`-conjugated) word `flipThreeStrandWord figureEightBraidWord`. -/
theorem figureEightBraidWord_mirror_rotate_eq_flip :
    mirrorBraidWord figureEightBraidWord = [-1, 2, -1, 2] ∧
    (mirrorBraidWord figureEightBraidWord).rotate 1 =
      flipThreeStrandWord figureEightBraidWord := by
  decide

/-! ## §3. Explicit `LaurentPolynomial ℤ` Bar-Involution (`q ↦ q⁻¹`) for `4₁` vs. `3₁` -/

open LaurentPolynomial

/-- The additive-group negation isomorphism `k ↦ -k` on `ℤ`, corresponding
to the multiplicative inversion `q^k ↦ q^{-k}` on Laurent monomials `T k`. -/
def negIntAddEquiv : ℤ ≃+ ℤ where
  toFun x := -x
  invFun x := -x
  left_inv x := neg_neg x
  right_inv x := neg_neg x
  map_add' x y := neg_add x y

/-- The bar-involution `q ↦ q⁻¹` on `LaurentPolynomial ℤ`, sending `T k ↦ T (-k)`. -/
noncomputable def laurentBar : LaurentPolynomial ℤ →+* LaurentPolynomial ℤ :=
  (AddMonoidAlgebra.domCongr ℤ ℤ negIntAddEquiv).toRingHom

@[simp]
theorem laurentBar_T (k : ℤ) :
    laurentBar (T k : LaurentPolynomial ℤ) = (T (-k) : LaurentPolynomial ℤ) := by
  unfold laurentBar T
  exact AddMonoidAlgebra.domCongr_single (R := ℤ) (A := ℤ) negIntAddEquiv k (1 : ℤ)

/-- Evaluating `T k : LaurentPolynomial ℤ` at exponent `m : ℤ` gives `if k = m then 1 else 0`. -/
theorem coeff_T (k m : ℤ) :
    (T k : LaurentPolynomial ℤ).coeff m = if k = m then 1 else 0 := by
  unfold T
  exact AddMonoidAlgebra.coeff_single_apply

/-- The Jones polynomial of the figure-eight knot `4₁` in `ℤ[q, q⁻¹]`:
`J(4₁; q) = q² - q + 1 - q⁻¹ + q⁻²`. -/
noncomputable def jonesFigureEight : LaurentPolynomial ℤ :=
  T 2 - T 1 + 1 - T (-1) + T (-2)

/-- The Jones polynomial of the right-handed trefoil knot `3₁` in `ℤ[q, q⁻¹]`:
`J(3₁; q) = q + q³ - q⁴`. -/
noncomputable def jonesTrefoil : LaurentPolynomial ℤ :=
  T 1 + T 3 - T 4

/-- **Exact Bar-Invariance of the Figure-Eight Jones Polynomial (`4₁` Amphichirality):**
`laurentBar jonesFigureEight = jonesFigureEight` (`J(4₁; q⁻¹) = J(4₁; q)`), so its bar-odd
part in `ℤ[q, q⁻¹]` vanishes identically. -/
theorem laurentBar_jonesFigureEight :
    laurentBar jonesFigureEight = jonesFigureEight ∧
    barOdd laurentBar jonesFigureEight = 0 := by
  have hfix : laurentBar jonesFigureEight = jonesFigureEight := by
    unfold jonesFigureEight
    have h1 : (1 : LaurentPolynomial ℤ) = T 0 := rfl
    rw [h1]
    simp only [map_add, map_sub, laurentBar_T, neg_zero]
    have h2 : (- -1 : ℤ) = 1 := rfl
    have h3 : (- -2 : ℤ) = 2 := rfl
    rw [h2, h3]
    ring
  exact ⟨hfix, selfDual_barOdd_zero laurentBar jonesFigureEight hfix⟩

/-- **Chirality Contrast for the Trefoil (`3₁` is NOT Bar-Invariant):**
`laurentBar jonesTrefoil ≠ jonesTrefoil` (`q⁻¹ + q⁻³ - q⁻⁴ ≠ q + q³ - q⁴`), so its
bar-odd part `barOdd laurentBar jonesTrefoil` is non-zero. -/
theorem laurentBar_jonesTrefoil_ne :
    laurentBar jonesTrefoil ≠ jonesTrefoil ∧
    barOdd laurentBar jonesTrefoil ≠ 0 := by
  have hne : laurentBar jonesTrefoil ≠ jonesTrefoil := by
    intro h
    have hcoeff : (laurentBar jonesTrefoil).coeff 1 = jonesTrefoil.coeff 1 :=
      congrArg (fun p : LaurentPolynomial ℤ => p.coeff 1) h
    have hL : (laurentBar jonesTrefoil).coeff 1 = 0 := by
      unfold jonesTrefoil
      rw [map_sub, map_add, laurentBar_T, laurentBar_T, laurentBar_T,
        AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add,
        Finsupp.sub_apply, Finsupp.add_apply, coeff_T, coeff_T, coeff_T]
      decide
    have hR : jonesTrefoil.coeff 1 = 1 := by
      unfold jonesTrefoil
      rw [AddMonoidAlgebra.coeff_sub, AddMonoidAlgebra.coeff_add,
        Finsupp.sub_apply, Finsupp.add_apply, coeff_T, coeff_T, coeff_T]
      decide
    rw [hL, hR] at hcoeff
    exact zero_ne_one hcoeff
  refine ⟨hne, ?_⟩
  intro hodd
  unfold barOdd at hodd
  exact hne (sub_eq_zero.mp hodd).symm

/-! ## §4. Archimedean Complex Conjugation Reality Theorem (`ℂ`) -/

/-- **Archimedean Self-Duality Reality Theorem (`ℂ`):**
Under the complex conjugation bar-involution `starRingEnd ℂ : ℂ →+* ℂ`, a complex
volume / log-asymptotic invariant `V = Vol + i · CS ∈ ℂ` is fixed (`star V = V`, i.e.
the mirror invariant `V_mirror = star V` equals `V`) if and only if its imaginary
(Chern–Simons) face vanishes (`V.im = 0`), in which case `barOdd (starRingEnd ℂ) V = 0`
and `(barEven (starRingEnd ℂ) V).im = 0 ∧ (barEven (starRingEnd ℂ) V).re = 2 * V.re`. -/
theorem archimedean_selfDual_iff_im_eq_zero (V : ℂ) :
    (starRingEnd ℂ V = V ↔ V.im = 0) ∧
    (starRingEnd ℂ V = V →
      barOdd (starRingEnd ℂ) V = 0 ∧
      barEven (starRingEnd ℂ) V = 2 * (V.re : ℂ)) := by
  have hiff : starRingEnd ℂ V = V ↔ V.im = 0 := Complex.conj_eq_iff_im
  refine ⟨hiff, fun h => ⟨selfDual_barOdd_zero (starRingEnd ℂ) V h, ?_⟩⟩
  rw [selfDual_barEven_two (starRingEnd ℂ) V h]
  have hre : (V.re : ℂ) = V := Complex.conj_eq_iff_re.mp h
  rw [hre]

/-! ## §5. Markov-Trace Frobenius Pairing & `4₁` Amphichiral Self-Duality (bean `8gzz`)

In the $\hat{A}_{4_1}$ module construction, a $(\sigma_A, \sigma)$-equivariant trace
$\tau : A \to R$ on a ring $A$ equipped with a mirror/bar anti-involution
$\sigma_A : A \to A$ defines the $\sigma$-sesquilinear Frobenius pairing
$$\langle x, y \rangle_{\tau, \sigma_A} := \tau(x \cdot \sigma_A(y)).$$
Over any `[CommRing R]` and `[Ring A]`:
1. `figureEightWrithe_eq_zero`: writhe $w(4_1) = 1 - 1 + 1 - 1 = 0$.
2. `sigma_frobeniusPairing`: $\sigma(\langle x, y \rangle) = \langle y, x \rangle$
   ($\sigma$-Hermitian symmetry).
3. `frobeniusPairing_self_barOdd_zero` & `frobeniusPairing_self_barEven_two`:
   every diagonal pairing $\langle x, x \rangle$ is $\sigma$-fixed, with zero
   bar-odd (Chern–Simons) face and bar-even face $2\langle x, x \rangle$.
4. `frobeniusPairing_amphichiral_eq_trace_sq` & `frobeniusPairing_amphichiral_selfAdjoint`:
   for an amphichiral ($\sigma_A(u) = u$) element $u$ (instantiated concretely by
   `jonesFigureEight` under `laurentBar`), $\langle u, u \rangle = \tau(u^2)$ and
   right multiplication by $u$ is self-adjoint under $\langle \cdot, \cdot \rangle_{\tau, \sigma_A}$. -/

/-- Crossing signs of the 4-crossing braid word $\sigma_1 \sigma_2^{-1} \sigma_1 \sigma_2^{-1}$
    of the figure-eight knot $4_1$. -/
def figureEightCrossingSigns : List ℤ := [1, -1, 1, -1]

/-- Total writhe $w(4_1) = \sum \epsilon_i$ of the figure-eight braid word. -/
def figureEightWrithe : ℤ := figureEightCrossingSigns.sum

/-- Amphichiral writhe vanishing: $w(4_1) = 1 - 1 + 1 - 1 = 0$. -/
theorem figureEightWrithe_eq_zero : figureEightWrithe = 0 := rfl

section FrobeniusPairing

variable {A : Type*} [Ring A]

/-- Markov-trace Frobenius pairing $\langle x, y \rangle_{\tau, \sigma_A} := \tau(x \cdot \sigma_A(y))$. -/
def frobeniusPairing (τ : A → R) (σA : A → A) (x y : A) : R :=
  τ (x * σA y)

/-- **$\sigma$-Hermitian symmetry of the Markov-trace Frobenius form (`8gzz`).** -/
theorem sigma_frobeniusPairing
    (τ : A → R) (σA : A → A)
    (hcyc : ∀ a b : A, τ (a * b) = τ (b * a))
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    (hequiv : ∀ a : A, σ (τ a) = τ (σA a))
    (x y : A) :
    σ (frobeniusPairing τ σA x y) = frobeniusPairing τ σA y x := by
  unfold frobeniusPairing
  rw [hequiv, hanti, hinv, hcyc]

/-- Every diagonal Frobenius pairing $\langle x, x \rangle$ is $\sigma$-fixed in $R$. -/
theorem sigma_frobeniusPairing_self
    (τ : A → R) (σA : A → A)
    (hcyc : ∀ a b : A, τ (a * b) = τ (b * a))
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    (hequiv : ∀ a : A, σ (τ a) = τ (σA a))
    (x : A) :
    σ (frobeniusPairing τ σA x x) = frobeniusPairing τ σA x x :=
  sigma_frobeniusPairing σ τ σA hcyc hanti hinv hequiv x x

/-- The bar-odd (imaginary / Chern–Simons) face of $\langle x, x \rangle$ vanishes identically. -/
theorem frobeniusPairing_self_barOdd_zero
    (τ : A → R) (σA : A → A)
    (hcyc : ∀ a b : A, τ (a * b) = τ (b * a))
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    (hequiv : ∀ a : A, σ (τ a) = τ (σA a))
    (x : A) :
    barOdd σ (frobeniusPairing τ σA x x) = 0 :=
  selfDual_barOdd_zero σ (frobeniusPairing τ σA x x)
    (sigma_frobeniusPairing_self σ τ σA hcyc hanti hinv hequiv x)

/-- The bar-even (real / volume) face of $\langle x, x \rangle$ equals $2\langle x, x \rangle$. -/
theorem frobeniusPairing_self_barEven_two
    (τ : A → R) (σA : A → A)
    (hcyc : ∀ a b : A, τ (a * b) = τ (b * a))
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    (hequiv : ∀ a : A, σ (τ a) = τ (σA a))
    (x : A) :
    barEven σ (frobeniusPairing τ σA x x) = 2 * frobeniusPairing τ σA x x :=
  selfDual_barEven_two σ (frobeniusPairing τ σA x x)
    (sigma_frobeniusPairing_self σ τ σA hcyc hanti hinv hequiv x)

omit [CommRing R] in
/-- For an amphichiral ($\sigma_A(u) = u$) element $u \in A$, $\langle u, u \rangle = \tau(u^2)$. -/
theorem frobeniusPairing_amphichiral_eq_trace_sq
    (τ : A → R) (σA : A → A) {u : A} (hu : σA u = u) :
    frobeniusPairing τ σA u u = τ (u * u) := by
  unfold frobeniusPairing
  rw [hu]

omit [CommRing R] in
/-- Adjointness of multiplication under the Frobenius pairing:
    $\langle x \cdot a, y \rangle = \langle x, y \cdot \sigma_A(a) \rangle$. -/
theorem frobeniusPairing_mul_adjoint
    (τ : A → R) (σA : A → A)
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    (a x y : A) :
    frobeniusPairing τ σA (x * a) y = frobeniusPairing τ σA x (y * σA a) := by
  unfold frobeniusPairing
  rw [hanti, hinv, mul_assoc]

omit [CommRing R] in
/-- **Self-adjointness of amphichiral multiplication (`8gzz`)**:
    for $\sigma_A(u) = u$, $\langle x \cdot u, y \rangle = \langle x, y \cdot u \rangle$. -/
theorem frobeniusPairing_amphichiral_selfAdjoint
    (τ : A → R) (σA : A → A)
    (hanti : ∀ a b : A, σA (a * b) = σA b * σA a)
    (hinv : ∀ a : A, σA (σA a) = a)
    {u : A} (hu : σA u = u) (x y : A) :
    frobeniusPairing τ σA (x * u) y = frobeniusPairing τ σA x (y * u) := by
  rw [frobeniusPairing_mul_adjoint τ σA hanti hinv u x y, hu]

omit [CommRing R] in
/-- Concrete instantiation on `jonesFigureEight ∈ LaurentPolynomial ℤ`:
    under `laurentBar`, `⟨J(4₁), J(4₁)⟩ = τ(J(4₁)²)`. -/
theorem frobeniusPairing_jonesFigureEight_self
    (τ : LaurentPolynomial ℤ → R) :
    frobeniusPairing τ laurentBar jonesFigureEight jonesFigureEight =
      τ (jonesFigureEight * jonesFigureEight) :=
  frobeniusPairing_amphichiral_eq_trace_sq τ laurentBar laurentBar_jonesFigureEight.1

end FrobeniusPairing

/-! ## §6. The Chern–Simons half-period step

Orientation reversal negates the Chern–Simons invariant modulo its period
(`π²` in the Neumann–Zagier normalisation). An amphichiral knot complement is
isometric to its own reverse, so `CS ≡ −CS`, i.e. `2·CS` is a multiple of the
period. This section proves the arithmetic consequence: `CS` is a multiple of
half the period, so modulo the period it is `0` or `p/2`. Which of the two
holds for `4₁` is the value `CS(4₁) = 0` of `QOU.HyperbolicVolume.Neumann.figureEight_chernSimons`. -/

/-- If `cs ≡ −cs` modulo `p`, then `cs` is an integer multiple of `p/2`. -/
theorem cs_half_period_of_amphichiral (cs p : ℝ) (h : ∃ k : ℤ, cs + cs = k * p) :
    ∃ m : ℤ, cs = m * (p / 2) := by
  obtain ⟨k, hk⟩ := h
  exact ⟨k, by linarith⟩

/-- Modulo the period, the two possible values are `0` and `p/2`: an integer multiple
of `p/2` differs from one of them by an integer multiple of `p`. -/
theorem cs_mod_period_zero_or_half (cs p : ℝ) (h : ∃ k : ℤ, cs + cs = k * p) :
    ∃ n : ℤ, cs = n * p ∨ cs = n * p + p / 2 := by
  obtain ⟨m, hm⟩ := cs_half_period_of_amphichiral cs p h
  obtain ⟨n, hn | hn⟩ := Int.even_or_odd' m
  · exact ⟨n, Or.inl (by rw [hm, hn]; push_cast; ring)⟩
  · exact ⟨n, Or.inr (by rw [hm, hn]; push_cast; ring)⟩

/-- **Figure-eight self-duality, bundled.** The four formal facts behind the
self-dual Higgs statement: the `4₁` braid word is carried to its mirror by
rotation and the diagram flip; its Jones polynomial is bar-fixed with zero
bar-odd part; the trefoil's is not (so bar-fixedness detects chirality); and an
amphichiral Chern–Simons value is `0` or half the period modulo the period.
That `CS(4₁)` is the `0` branch is `QOU.HyperbolicVolume.Neumann.figureEight_chernSimons`. -/
theorem figure_eight_self_dual_real_volume :
    ((mirrorBraidWord figureEightBraidWord = [-1, 2, -1, 2] ∧
      (mirrorBraidWord figureEightBraidWord).rotate 1 =
        flipThreeStrandWord figureEightBraidWord) ∧
    (laurentBar jonesFigureEight = jonesFigureEight ∧
      barOdd laurentBar jonesFigureEight = 0) ∧
    (laurentBar jonesTrefoil ≠ jonesTrefoil ∧
      barOdd laurentBar jonesTrefoil ≠ 0)) ∧
    ∀ cs p : ℝ, (∃ k : ℤ, cs + cs = k * p) →
      ∃ n : ℤ, cs = n * p ∨ cs = n * p + p / 2 :=
  ⟨⟨figureEightBraidWord_mirror_rotate_eq_flip, laurentBar_jonesFigureEight,
    laurentBar_jonesTrefoil_ne⟩, cs_mod_period_zero_or_half⟩

end QOU.Knot.SelfDuality
