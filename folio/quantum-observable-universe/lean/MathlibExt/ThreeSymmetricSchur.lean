import MathlibExt.ThreeSymmetricComplex

/-!
# Invariant metrics and complex structures on the flag manifold

`flag_unique` compares structures that are standard on each of three parts, up to a scale and a
sign. Here every structure that the isotropy algebra preserves is shown to have this form. For
`SU(3)/T²` the isotropy algebra is the Lie algebra of the torus, and this is Schur's lemma for its
three irreducible parts.

* `TorusParts`: three operators `Z₀, Z₁, Z₂` on `𝔪` such that `Zₖ` vanishes exactly on the part
  `mₖ`, has square `-3` on the other parts, and `Zₖ₊₁ = -(2s + 1)` on `mₖ`.
* `TorusParts.metric_eq`: a symmetric form for which each `Zₖ` is skew is a multiple of `g` on each
  part.
* `TorusParts.complex_eq`: an operator `J'` with square `-3` that commutes with each `Zₖ` and is
  skew for such a form is `± (2s + 1)` on each part.
* `flag_strict_nearlyKahler_unique`: a strict nearly Kähler structure on the algebra behind the flag
  manifold that the isotropy algebra preserves is unique up to a scale and a sign.

Each part is assumed to be spanned by `v` and `(2s + 1) v` for one `v` whose square length is a
unit. For the complex matrices the parts are complex lines, and any `v ≠ 0` will do.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace MathlibExt.ThreeSymmetric

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- Three operators that separate three parts of `𝔪`. For the flag manifold they are the brackets
with the three diagonal elements `(ω - ω²) eₖ` of the isotropy algebra. -/
structure TorusParts (s : M →ₗ[R] M) (m : Fin 3 → Submodule R M) (Z : Fin 3 → M →ₗ[R] M) :
    Prop where
  iSup_eq : ⨆ k, m k = ⊤
  mem_iff : ∀ k X, X ∈ m k ↔ Z k X = 0
  next : ∀ k, ∀ X ∈ m k, Z (k + 1) X = -twice s X
  sq : ∀ k l, l ≠ k → ∀ X ∈ m l, Z k (Z k X) = -((3 : R) • X)

namespace TorusParts

variable {s J' : M →ₗ[R] M} {b : M →ₗ[R] M →ₗ[R] M} {g g' : LinearMap.BilinForm R M}
  {m : Fin 3 → Submodule R M} {Z : Fin 3 → M →ₗ[R] M}

/-- Different parts are orthogonal for every invariant form. -/
theorem orthogonal (h : TorusParts s m Z) (h3 : ∀ r : R, 3 * r = 0 → r = 0)
    (hZ : ∀ k X Y, g (Z k X) Y = -g X (Z k Y)) {k l : Fin 3} (hkl : l ≠ k) {X Y : M}
    (hX : X ∈ m k) (hY : Y ∈ m l) : g X Y = 0 := by
  have h1 := hZ k X (Z k Y)
  rw [(h.mem_iff k X).mp hX, h.sq k l hkl Y hY, map_zero, LinearMap.zero_apply, map_neg, neg_neg,
    map_smul, smul_eq_mul] at h1
  exact h3 _ h1.symm

/-- On each part `2s + 1` is skew for every invariant form. -/
theorem skew (h : TorusParts s m Z) (hZ : ∀ k X Y, g (Z k X) Y = -g X (Z k Y)) {k : Fin 3}
    {X Y : M} (hX : X ∈ m k) (hY : Y ∈ m k) : g (twice s X) Y = -g X (twice s Y) := by
  have h1 := hZ (k + 1) X Y
  rw [h.next k X hX, h.next k Y hY, map_neg, map_neg, LinearMap.neg_apply, neg_neg] at h1
  rw [← h1, neg_neg]

/-- The values of an invariant form on `v` and `(2s + 1) v`. -/
theorem form_values (h : TorusParts s m Z) (hT : Torsion s b) (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (hstab : ∀ k, ∀ X ∈ m k, twice s X ∈ m k) (hsymm : ∀ X Y, g X Y = g Y X)
    (hZ : ∀ k X Y, g (Z k X) Y = -g X (Z k Y)) {k : Fin 3} {v : M} (hv : v ∈ m k) :
    g v (twice s v) = 0 ∧ g (twice s v) (twice s v) = 3 * g v v := by
  constructor
  · refine h2 _ ?_
    have h1 := h.skew hZ hv hv
    rw [hsymm] at h1
    linear_combination h1
  · rw [h.skew hZ hv (hstab k v hv), hT.twice_twice, map_neg, map_smul, smul_eq_mul, neg_neg]

/-- **Every invariant form is a multiple of `g` on each part.** -/
theorem metric_eq (h : TorusParts s m Z) (hT : Torsion s b) (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (h3 : ∀ r : R, 3 * r = 0 → r = 0) (hstab : ∀ k, ∀ X ∈ m k, twice s X ∈ m k)
    (hsymm : ∀ X Y, g X Y = g Y X) (hZ : ∀ k X Y, g (Z k X) Y = -g X (Z k Y))
    (hsymm' : ∀ X Y, g' X Y = g' Y X) (hZ' : ∀ k X Y, g' (Z k X) Y = -g' X (Z k Y))
    {v : Fin 3 → M} (hv : ∀ k, v k ∈ m k)
    (hspan : ∀ k, ∀ X ∈ m k, ∃ p q : R, X = p • v k + q • twice s (v k))
    (k : Fin 3) {X : M} (hX : X ∈ m k) (Y : M) :
    g (v k) (v k) * g' X Y = g' (v k) (v k) * g X Y := by
  have key : g (v k) (v k) • g' X - g' (v k) (v k) • g X = 0 := by
    refine linearMap_eq_zero_of_iSup h.iSup_eq _ fun l Y hY => ?_
    change g (v k) (v k) * g' X Y - g' (v k) (v k) * g X Y = 0
    by_cases hlk : l = k
    · subst hlk
      obtain ⟨p, q, rfl⟩ := hspan l X hX
      obtain ⟨p', q', rfl⟩ := hspan l Y hY
      obtain ⟨a1, a2⟩ := h.form_values hT h2 hstab hsymm hZ (hv l)
      obtain ⟨b1, b2⟩ := h.form_values hT h2 hstab hsymm' hZ' (hv l)
      have a3 := (hsymm _ _).trans a1
      have b3 := (hsymm' _ _).trans b1
      simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, a1, a2,
        a3, b1, b2, b3]
      ring
    · rw [h.orthogonal h3 hZ hlk hX hY, h.orthogonal h3 hZ' hlk hX hY]; ring
  exact sub_eq_zero.mp (LinearMap.congr_fun key Y)

/-- **Every invariant complex structure is `± (2s + 1)` on each part.** -/
theorem complex_eq [IsDomain R] (h : TorusParts s m Z) (hT : Torsion s b) (h2 : (2 : R) ≠ 0)
    (h3 : (3 : R) ≠ 0) (hstab : ∀ k, ∀ X ∈ m k, twice s X ∈ m k)
    (hsymm' : ∀ X Y, g' X Y = g' Y X) (hZ' : ∀ k X Y, g' (Z k X) Y = -g' X (Z k Y))
    (hJZ : ∀ k X, J' (Z k X) = Z k (J' X)) (hJ : ∀ X, J' (J' X) = -((3 : R) • X))
    (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y)) {v : Fin 3 → M} (hv : ∀ k, v k ∈ m k)
    (hspan : ∀ k, ∀ X ∈ m k, ∃ p q : R, X = p • v k + q • twice s (v k))
    (k : Fin 3) (hvv : g' (v k) (v k) ≠ 0) :
    ∃ q : R, q * q = 1 ∧ ∀ X ∈ m k, J' X = q • twice s X := by
  have h2' : ∀ r : R, 2 * r = 0 → r = 0 := fun r hr => (mul_eq_zero.mp hr).resolve_left h2
  have hmem : J' (v k) ∈ m k := by
    rw [h.mem_iff, ← hJZ, (h.mem_iff k _).mp (hv k), map_zero]
  have hJK : ∀ X ∈ m k, J' X ∈ m k → J' (twice s X) = twice s (J' X) := fun X hX hX' => by
    have h1 := hJZ (k + 1) X
    rw [h.next k X hX, h.next k _ hX', map_neg] at h1
    exact neg_injective h1
  obtain ⟨p, q, hpq⟩ := hspan k _ hmem
  obtain ⟨b1, b2⟩ := h.form_values hT h2' hstab hsymm' hZ' (hv k)
  have hp : p = 0 := by
    have h1 : g' (J' (v k)) (v k) = 0 := by
      refine h2' _ ?_
      have := hskew (v k) (v k)
      rw [hsymm' (v k)] at this
      linear_combination this
    rw [hpq, map_add, map_smul, map_smul, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, hsymm' (twice s (v k)), b1, smul_zero, add_zero, smul_eq_mul] at h1
    exact (mul_eq_zero.mp h1).resolve_right hvv
  rw [hp, zero_smul, zero_add] at hpq
  have hJv : J' (twice s (v k)) = q • twice s (twice s (v k)) := by
    rw [hJK _ (hv k) hmem, hpq, map_smul]
  refine ⟨q, ?_, fun X hX => ?_⟩
  · have h1 := congrArg (fun W => g' W (v k)) (hJ (v k))
    simp only [hpq, map_smul, hJv, hT.twice_twice, map_neg, LinearMap.neg_apply,
      LinearMap.smul_apply, smul_eq_mul] at h1
    have h4 : 3 * g' (v k) (v k) * (q * q - 1) = 0 := by linear_combination -h1
    exact sub_eq_zero.mp ((mul_eq_zero.mp h4).resolve_left (mul_ne_zero h3 hvv))
  · obtain ⟨p', q', rfl⟩ := hspan k X hX
    rw [map_add, map_smul, map_smul, hpq, hJv, map_add, map_smul, map_smul]
    module

end TorusParts

/-! ## The isotropy action -/

section Isotropy

variable {L : Type*} [LieRing L] [LieAlgebra R L] {σ : L →ₗ⁅R⁆ L}

/-- The action of an element of the fixed subalgebra on `𝔪`. -/
def isotropy (z : fixed σ) : compl σ →ₗ[R] compl σ where
  toFun X := ⟨⁅(z : L), (X : L)⁆, lie_mem_compl z.2 X.2⟩
  map_add' _ _ := Subtype.ext (lie_add _ _ _)
  map_smul' _ _ := Subtype.ext (lie_smul _ _ _)

theorem coe_isotropy (z : fixed σ) (X : compl σ) : (isotropy z X : L) = ⁅(z : L), (X : L)⁆ := rfl

end Isotropy

/-! ## The torus of the flag manifold -/

section Flag

variable {A : Type*} [Ring A] {e : Fin 3 → A} {ω : A}

/-- `(ω - ω²)² = -3`. -/
theorem Flag.theta_mul_theta (h : Flag e ω) (y : A) :
    (ω - ω * ω) * ((ω - ω * ω) * y) = -(3 * y) := by
  have h1 : (ω - ω * ω) * (ω - ω * ω) = -3 := by
    have h2 : (ω - ω * ω) * (ω - ω * ω) = (ω * ω + ω + 1) + ω * (ω * ω * ω) - ω * ω * ω - ω * ω * ω
        - ω - 1 := by noncomm_ring
    rw [h2, h.root, h.cube, mul_one, zero_add, show (3 : A) = 1 + 1 + 1 by norm_num]; abel
  rw [← mul_assoc, h1, neg_mul]

/-- The entries of `(ω - ω²) (eₖ x - x eₖ)`. -/
theorem Flag.corner_theta (h : Flag e ω) (k i j : Fin 3) (x : A) :
    e i * ((ω - ω * ω) * (e k * x - x * e k)) * e j =
      (if i = k then (ω - ω * ω) * (e i * x * e j) else 0) -
        (if j = k then (ω - ω * ω) * (e i * x * e j) else 0) := by
  have hc : ∀ y, e i * ((ω - ω * ω) * y) = (ω - ω * ω) * (e i * y) := fun y => by
    simp only [sub_mul, mul_sub, mul_assoc, h.comm_left_assoc]
  have h1 : e i * (e k * x) * e j = if i = k then e i * x * e j else 0 := by
    rw [← mul_assoc, h.mul_eq]; split <;> simp
  have h2 : e i * (x * e k) * e j = if j = k then e i * x * e j else 0 := by
    rw [mul_assoc, mul_assoc x, h.mul_eq]
    by_cases hjk : j = k
    · subst hjk; simp [mul_assoc]
    · simp [hjk, Ne.symm hjk]
  rw [hc, mul_assoc]
  generalize ω - ω * ω = θ
  rw [mul_sub, sub_mul, h1, h2, mul_sub]
  congr 1 <;> split <;> simp

variable [Algebra R A] [StarRing A] [Star R] [TrivialStar R] [StarModule R A]
  [Invertible (3 : R)] (h : Flag e ω) (he : ∀ i, star (e i) = e i) (hω : star ω = ω * ω)

/-- The diagonal element `(ω - ω²) eₖ` of the isotropy algebra. -/
def Flag.torus (k : Fin 3) : fixed (skewConj R h.unit (h.star_unit he hω)) :=
  ⟨⟨(ω - ω * ω) * e k, by
    have h1 : star (ω * ω) = ω := by
      rw [← hω, star_star]
    rw [mem_skew, star_mul, star_sub, h1, hω, he]
    simp only [mul_sub, sub_mul, h.comm_left, h.comm_left_assoc, mul_assoc]; abel⟩, by
    rw [mem_fixed_skewConj, h.mem_fixed_iff R]
    intro i j hij
    change e i * ((ω - ω * ω) * e k) * e j = 0
    simp only [sub_mul, mul_sub, mul_assoc, h.comm_left_assoc, h.mul_eq]
    by_cases h1 : k = j
    · subst h1; simp [hij]
    · by_cases h2 : i = k
      · subst h2; simp [h.mul_eq, hij]
      · simp [h2]⟩

theorem Flag.coe_isotropy_torus (k : Fin 3)
    (X : compl (skewConj R h.unit (h.star_unit he hω))) :
    ((isotropy (h.torus (R := R) he hω k) X : skew R A) : A) =
      (ω - ω * ω) * (e k * ((X : skew R A) : A) - ((X : skew R A) : A) * e k) := by
  change (ω - ω * ω) * e k * ((X : skew R A) : A) - ((X : skew R A) : A) * ((ω - ω * ω) * e k) = _
  have h1 : ((X : skew R A) : A) * ((ω - ω * ω) * e k) =
      (ω - ω * ω) * (((X : skew R A) : A) * e k) := by
    simp only [sub_mul, mul_sub, ← mul_assoc, ← h.comm]
  rw [h1, mul_sub, mul_assoc]

/-- The three diagonal elements separate the three parts. -/
theorem Flag.torusParts
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x) :
    TorusParts (shiftCompl hσ) (h.part he hω) fun k => isotropy (h.torus he hω k) where
  iSup_eq := h.iSup_part he hω
  mem_iff k X := by
    have h0 : isotropy (h.torus he hω k) X = 0 ↔
        (ω - ω * ω) * (e k * ((X : skew R A) : A) - ((X : skew R A) : A) * e k) = 0 := by
      rw [← h.coe_isotropy_torus (R := R) he hω]
      exact ⟨fun h1 => by rw [h1]; rfl, fun h1 => Subtype.ext (Subtype.ext h1)⟩
    rw [h0, h.mem_part he hω]
    constructor
    · rintro ⟨h1, h2⟩
      rw [h1, h2, sub_zero, mul_zero]
    · intro h1
      have h2 : (3 : R) • (e k * ((X : skew R A) : A) - ((X : skew R A) : A) * e k) = 0 := by
        have h3 := h.theta_mul_theta (e k * ((X : skew R A) : A) - ((X : skew R A) : A) * e k)
        rw [h1, mul_zero, eq_comm, neg_eq_zero] at h3
        rw [Algebra.smul_def, map_ofNat]; exact h3
      have h4 := sub_eq_zero.mp ((isUnit_of_invertible (3 : R)).smul_eq_zero.mp h2)
      have h5 : e k * ((X : skew R A) : A) = 0 := by
        have h6 := h.diag he hω X k
        rwa [mul_assoc, ← h4, ← mul_assoc, h.mul_eq, if_pos rfl] at h6
      exact ⟨h5, h4 ▸ h5⟩
  next k X hX := by
    refine Subtype.ext (Subtype.ext ?_)
    rw [h.coe_isotropy_torus he hω]
    change _ = -((2 : R) • conj R h.unit ((X : skew R A) : A) + ((X : skew R A) : A))
    have hd := h.diag he hω X
    obtain ⟨h1, h2⟩ := hX
    generalize ((X : skew R A) : A) = x at *
    refine h.ext_corner fun i j => ?_
    have h3 : ∀ j, e k * x * e j = 0 := fun j => by rw [h1, zero_mul]
    have h4 : ∀ i, e i * x * e k = 0 := fun i => by rw [mul_assoc, h2, mul_zero]
    have h5 : e i * -((2 : R) • conj R h.unit x + x) * e j =
        -((2 : R) • (e i * conj R h.unit x * e j) + e i * x * e j) := by
      rw [mul_neg, neg_mul, mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
    have h6 := h.root_mul (e i * x * e j)
    rw [h5, h.corner_theta, h.corner_conj R]
    by_cases hy : e i * x * e j = 0
    · simp [hy]
    have hij : i ≠ j := fun h7 => hy (h7 ▸ hd i)
    have hik : i ≠ k := fun h7 => hy (h7 ▸ h3 j)
    have hjk : j ≠ k := fun h7 => hy (h7 ▸ h4 i)
    have h7 : (ω - ω * ω) * (e i * x * e j) = ω * (e i * x * e j) - ω * ω * (e i * x * e j) :=
      sub_mul _ _ _
    have h8 : ω * (e i * x * e j) = -(ω * ω * (e i * x * e j)) - e i * x * e j := by
      rw [← sub_eq_zero, ← h6]; abel
    have h9 : i = k + 1 ∧ j ≠ k + 1 ∧
          ![![1, ω * ω, ω], ![ω, 1, ω * ω], ![ω * ω, ω, 1]] i j = ω * ω ∨
        i ≠ k + 1 ∧ j = k + 1 ∧
          ![![1, ω * ω, ω], ![ω, 1, ω * ω], ![ω * ω, ω, 1]] i j = ω := by
      clear * - hij hik hjk
      fin_cases k <;> fin_cases i <;> fin_cases j <;> simp_all
    rcases h9 with ⟨h10, h11, h12⟩ | ⟨h10, h11, h12⟩
    · rw [if_pos h10, if_neg h11, h12, h7, h8]; module
    · rw [if_neg h10, if_pos h11, h12, h7, h8]; module
  sq k l hl X hX := by
    refine Subtype.ext (Subtype.ext ?_)
    rw [h.coe_isotropy_torus he hω, h.coe_isotropy_torus he hω]
    change _ = -((3 : R) • ((X : skew R A) : A))
    have hd := h.diag he hω X
    obtain ⟨h1, h2⟩ := hX
    generalize ((X : skew R A) : A) = x at *
    refine h.ext_corner fun i j => ?_
    have h3 : ∀ j, e l * x * e j = 0 := fun j => by rw [h1, zero_mul]
    have h4 : ∀ i, e i * x * e l = 0 := fun i => by rw [mul_assoc, h2, mul_zero]
    have h5 : e i * -((3 : R) • x) * e j = -(3 * (e i * x * e j)) := by
      rw [mul_neg, neg_mul, mul_smul_comm, smul_mul_assoc, Algebra.smul_def, map_ofNat]
    have h6 := h.theta_mul_theta (e i * x * e j)
    rw [h5, h.corner_theta, h.corner_theta]
    by_cases hij : i = j
    · subst hij; simp [hd]
    by_cases hik : i = k
    · have hjk : j ≠ k := fun hjk => hij (hik.trans hjk.symm)
      simp only [if_pos hik, if_neg hjk, sub_zero, h6]
    by_cases hjk : j = k
    · simp only [if_neg hik, if_pos hjk, zero_sub, mul_neg, neg_neg, h6]
    · have : i = l ∨ j = l := by omega
      rcases this with rfl | rfl
      · simp [h3, hik, hjk]
      · simp [h4, hik, hjk]

/-- **The strict nearly Kähler structure of the flag manifold is unique** (Butruille, §3). Let
`g'` be a metric on `𝔪` and `J'` an operator with square `-3` that is skew for `g'`, so `J'` is `√3`
times an almost complex structure. Suppose that the isotropy algebra preserves both. If the
structure is nearly Kähler and strict, then `g'` is a multiple of the trace form and
`J' = ± (2s + 1)`.

Each part is spanned by `v` and `(2s + 1) v` for one `v` whose square length is a unit. -/
theorem flag_strict_nearlyKahler_unique [Invertible (2 : R)] [IsDomain R] {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0)
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x)
    {v : Fin 3 → compl (skewConj R h.unit (h.star_unit he hω))}
    (hv : ∀ k, v k ∈ h.part he hω k)
    (hspan : ∀ k, ∀ X ∈ h.part he hω k,
      ∃ p q : R, X = p • v k + q • twice (shiftCompl hσ) (v k))
    (hunit : ∀ k, IsUnit (traceForm R A τ (v k) (v k)))
    {g' : LinearMap.BilinForm R (compl (skewConj R h.unit (h.star_unit he hω)))}
    {J' : compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω))}
    {Λ' : compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω))}
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0)
    (hginv : ∀ z X Y, g' (isotropy z X) Y = -g' X (isotropy z Y))
    (hJinv : ∀ z X, J' (isotropy z X) = isotropy z (J' X))
    (hJ : ∀ X, J' (J' X) = -((3 : R) • X)) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket hσ) Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∃ c : R, ∀ X Y, g' X Y = c * traceForm R A τ X Y) ∧
      (J' = twice (shiftCompl hσ) ∨ J' = -twice (shiftCompl hσ)) := by
  have hT := torsion_bracket hσ
  have hP := h.torusParts he hω hσ
  have h2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (2 : R)).mul_right_eq_zero.mp
  have h3 : ∀ r : R, 3 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (3 : R)).mul_right_eq_zero.mp
  have hstab : ∀ k, ∀ X ∈ h.part he hω k, twice (shiftCompl hσ) X ∈ h.part he hω k :=
    fun k X hX => add_mem (Submodule.smul_mem _ _ (h.shift_mem_part he hω hσ hX)) hX
  -- the trace form on `𝔪`, which the isotropy algebra preserves
  let g : LinearMap.BilinForm R (compl (skewConj R h.unit (h.star_unit he hω))) :=
    (traceForm R A τ).restrict _
  have hgZ : ∀ k X Y, g (isotropy (h.torus he hω k) X) Y = -g X (isotropy (h.torus he hω k) Y) :=
    fun k X Y => traceForm_lie hτ _ _ _
  have hm := fun k X (hX : X ∈ h.part he hω k) Y => hP.metric_eq (g := g) (g' := g') hT h2 h3 hstab
    (fun X Y => traceForm_symm hτ _ _) hgZ hsymm (fun k => hginv _) hv hspan k hX Y
  have hc : ∀ k, ∀ X ∈ h.part he hω k, ∀ Y,
      g' X Y = ↑(hunit k).unit⁻¹ * g' (v k) (v k) * traceForm R A τ X Y := fun k X hX Y => by
    refine (hunit k).mul_left_cancel ((hm k X hX Y).trans ?_)
    rw [mul_assoc, ← mul_assoc (traceForm R A τ (v k) (v k)), IsUnit.mul_val_inv, one_mul]
    rfl
  have hvv : ∀ k, g' (v k) (v k) ≠ 0 := fun k h0 => by
    have h4 : v k = 0 := hn' _ fun Y => by rw [hc k _ (hv k), h0, mul_zero, zero_mul]
    have h5 := hunit k
    rw [h4, Submodule.coe_zero, map_zero] at h5
    exact not_isUnit_zero h5
  choose ε hε hεJ using fun k => hP.complex_eq hT (isUnit_of_invertible (2 : R)).ne_zero
    (isUnit_of_invertible (3 : R)).ne_zero hstab hsymm (fun k => hginv _) (fun k => hJinv _) hJ
    hskew hv hspan k (hvv k)
  obtain ⟨r1, r2⟩ := flag_unique h he hω hτ hs hn hσ hc hsymm hn' hεJ hε hskew hΛ' hnk hst
  refine ⟨⟨_, r1⟩, ?_⟩
  rcases mul_self_eq_one_iff.mp (hε 0) with h6 | h6
  · left; rw [r2, h6, one_smul]
  · right; rw [r2, h6]; module

end Flag

end MathlibExt.ThreeSymmetric
