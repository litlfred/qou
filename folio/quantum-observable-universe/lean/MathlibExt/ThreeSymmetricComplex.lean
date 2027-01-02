import MathlibExt.ThreeSymmetricUnique

/-!
# The strict nearly Kähler structures with three parts

Let `𝔪` be the sum of three parts `m₀, m₁, m₂` that `s` preserves, with `[mᵢ, mᵢ]_𝔪 = 0`. Write
`K = 2s + 1`, so that `K² = -3`, and let `g` be a naturally reductive metric. Consider all pairs
`(g', J')` with `g' = cᵢ g` and `J' = εᵢ K` on `mᵢ`, where `εᵢ = ± 1`. On the flag manifold
`SU(3)/T²` these are the invariant almost Hermitian structures (Butruille, §3): three scales and
eight choices of signs.

* `two_mul_nabla`: the derivative of `J'` for the Levi-Civita connection of `g'`. On `mᵢ × mⱼ × mₗ`
  it is `(cⱼ + cₗ - cᵢ) (εⱼ + εₗ)` times the form `g ([K X, Y], Z)`.
* `eq_smul_of_strict_nearlyKahler`: if `(g', J')` is nearly Kähler and strict, then the three scales
  are equal and the three signs are equal. So `g' = c g` and `J' = ± K`.
* `flag_unique`: the same for the algebra behind the flag manifold, where the hypotheses on the
  parts are proved.

If the signs are not all equal, the nearly Kähler condition makes `J'` parallel: this is the Kähler
structure of the flag manifold, with `cᵢ + cⱼ = cₗ`.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- A linear map that vanishes on submodules with sum `M` is zero. -/
theorem linearMap_eq_zero_of_iSup {ι N : Type*} [AddCommGroup N] [Module R N]
    {m : ι → Submodule R M} (hm : ⨆ i, m i = ⊤) (f : M →ₗ[R] N)
    (hf : ∀ i, ∀ x ∈ m i, f x = 0) : f = 0 := by
  have : ⨆ i, m i ≤ LinearMap.ker f := iSup_le fun i x hx => hf i x hx
  rw [hm, top_le_iff] at this
  exact LinearMap.ker_eq_top.mp this

/-- The tensors of an almost Hermitian structure that is a multiple of a fixed one on three parts:
`g' = cᵢ g` and `J' = εᵢ (2s + 1)` on `mᵢ`. -/
structure IsThreePart (s : M →ₗ[R] M) (b : M →ₗ[R] M →ₗ[R] M) (g g' : LinearMap.BilinForm R M)
    (J' : M →ₗ[R] M) (m : Fin 3 → Submodule R M) (c ε : Fin 3 → R) : Prop where
  iSup_eq : ⨆ i, m i = ⊤
  stable : ∀ i, ∀ X ∈ m i, s X ∈ m i
  bracket_eq : ∀ i, ∀ X ∈ m i, ∀ Y ∈ m i, b X Y = 0
  metric : ∀ i, ∀ X ∈ m i, ∀ Y, g' X Y = c i * g X Y
  symm : ∀ X Y, g' X Y = g' Y X
  complex : ∀ i, ∀ X ∈ m i, J' X = ε i • twice s X
  skew : ∀ X Y, g' (J' X) Y = -g' X (J' Y)

namespace IsThreePart

variable {s J' : M →ₗ[R] M} {b Λ' : M →ₗ[R] M →ₗ[R] M} {g g' : LinearMap.BilinForm R M}
  {m : Fin 3 → Submodule R M} {c ε : Fin 3 → R}

theorem twice_mem (h : IsThreePart s b g g' J' m c ε) {i : Fin 3} {X : M} (hX : X ∈ m i) :
    twice s X ∈ m i :=
  add_mem ((m i).smul_mem _ (h.stable i X hX)) hX

/-- The form `g ([X, Y], Z)` vanishes when two of the arguments are in the same part. -/
theorem form_eq_zero (h : IsThreePart s b g g' J' m c ε) (hT : Torsion s b)
    (hr : IsNaturallyReductive g b) {i j l : Fin 3} {X Y Z : M} (hX : X ∈ m i) (hY : Y ∈ m j)
    (hZ : Z ∈ m l) (hd : i = j ∨ j = l ∨ l = i) : g (b X Y) Z = 0 := by
  rcases hd with rfl | rfl | rfl
  · rw [h.bracket_eq i X hX Y hY, map_zero, LinearMap.zero_apply]
  · rw [hr.cyclic hT.self, h.bracket_eq j Y hY Z hZ, map_zero, LinearMap.zero_apply]
  · rw [hr.cyclic hT.self, hr.cyclic hT.self, h.bracket_eq l Z hZ X hX, map_zero,
      LinearMap.zero_apply]

/-- Koszul's formula on the three parts. -/
theorem two_mul_connection (h : IsThreePart s b g g' J' m c ε) (hT : Torsion s b)
    (hg : ∀ X Y, g X Y = g Y X) (hr : IsNaturallyReductive g b) (hΛ : IsLeviCivita g' b Λ')
    {i j l : Fin 3} {X Y Z : M} (hX : X ∈ m i) (hY : Y ∈ m j) (hZ : Z ∈ m l) :
    2 * g' (Λ' X Y) Z = (c j + c l - c i) * g (b X Y) Z := by
  rw [hΛ.koszul h.symm, h.symm _ Z, h.symm _ Y, h.symm _ X, h.metric l Z hZ, h.metric j Y hY,
    h.metric i X hX, hg Z, hg Y, hg X, hT.swap Y Z, map_neg, LinearMap.neg_apply,
    ← hr.cyclic hT.self X Y Z, hr.cyclic hT.self Z X Y]
  ring

variable (h3 : ∀ r : R, 3 * r = 0 → r = 0)
include h3

/-- **The derivative of `J'`**, on `mᵢ × mⱼ × mₗ`. -/
theorem two_mul_nabla (h : IsThreePart s b g g' J' m c ε) (hT : Torsion s b) (hg : IsMetric s g)
    (hr : IsNaturallyReductive g b) (hΛ : IsLeviCivita g' b Λ')
    {i j l : Fin 3} {X Y Z : M} (hX : X ∈ m i) (hY : Y ∈ m j) (hZ : Z ∈ m l) :
    2 * g' (Λ' X (J' Y) - J' (Λ' X Y)) Z =
      (c j + c l - c i) * (ε j + ε l) * g (b (twice s X) Y) Z := by
  have h1 := h.two_mul_connection hT hg.symm hr hΛ hX (h.twice_mem hY) hZ
  have h2 := h.two_mul_connection hT hg.symm hr hΛ hX hY (h.twice_mem hZ)
  have h3' := hg.cancel h3
  have e1 : g (b X Y) (twice s Z) = g (b (twice s X) Y) Z := by
    rw [hT.twice_left h3', map_neg, LinearMap.neg_apply, hT.twice_skew hg.invariant, neg_neg]
  rw [hT.twice_right h3', ← hT.twice_left h3'] at h1
  rw [e1] at h2
  rw [map_sub, LinearMap.sub_apply, h.skew, h.complex j Y hY, h.complex l Z hZ, map_smul, map_smul,
    LinearMap.smul_apply, map_smul, smul_eq_mul, smul_eq_mul]
  linear_combination ε j * h1 + ε l * h2

/-- The nearly Kähler condition compares two of the three products `(cⱼ + cₗ - cᵢ) (εⱼ + εₗ)`. -/
theorem nearlyKahler_relation (h : IsThreePart s b g g' J' m c ε) (hT : Torsion s b)
    (hg : IsMetric s g) (hr : IsNaturallyReductive g b) (hΛ : IsLeviCivita g' b Λ')
    (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    {i j l : Fin 3} {X Y Z : M} (hX : X ∈ m i) (hY : Y ∈ m j) (hZ : Z ∈ m l) :
    ((c j + c l - c i) * (ε j + ε l) - (c i + c l - c j) * (ε i + ε l)) *
      g (b (twice s X) Y) Z = 0 := by
  have h1 := h.two_mul_nabla h3 hT hg hr hΛ hX hY hZ
  have h2 := h.two_mul_nabla h3 hT hg hr hΛ hY hX hZ
  have h4 : Λ' X (J' Y) - J' (Λ' X Y) = -(Λ' Y (J' X) - J' (Λ' Y X)) := by
    have := hnk (X + Y)
    simp only [map_add, LinearMap.add_apply, hnk] at this
    rw [← sub_eq_zero] at this ⊢
    rw [← this]; abel
  have h5 : g (b (twice s Y) X) Z = -g (b (twice s X) Y) Z := by
    have h3' := hg.cancel h3
    rw [hT.twice_left h3', hT.swap X Y, hT.twice_left h3' X Y]
    simp only [map_neg, LinearMap.neg_apply, neg_neg]
  rw [h4, map_neg, LinearMap.neg_apply] at h1
  rw [h5] at h2
  linear_combination -h1 - h2

variable [IsDomain R]

/-- **Uniqueness of the strict nearly Kähler structure**, among the structures that are a multiple
of a fixed one on each of three parts: the three scales are equal, and the three signs are equal. -/
theorem eq_smul_of_strict_nearlyKahler (h2 : (2 : R) ≠ 0) (h : IsThreePart s b g g' J' m c ε)
    (hε : ∀ i, ε i * ε i = 1) (hT : Torsion s b) (hg : IsMetric s g)
    (hr : IsNaturallyReductive g b) (hΛ : IsLeviCivita g' b Λ')
    (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0) (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    g' = c 0 • g ∧ J' = ε 0 • twice s := by
  -- three elements of the parts on which the derivative of `J'` does not vanish
  obtain ⟨i, j, l, X, hX, Y, hY, Z, hZ, hne⟩ : ∃ i j l, ∃ X ∈ m i, ∃ Y ∈ m j, ∃ Z ∈ m l,
      (c j + c l - c i) * (ε j + ε l) * g (b (twice s X) Y) Z ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨X, Y, hXY⟩ := hst
    -- the derivative of `J'`, paired with `g'`, as a trilinear map
    let D : M →ₗ[R] M →ₗ[R] M := Λ'.compl₂ J' - Λ'.compr₂ J'
    have hD : ∀ X Y, D X Y = Λ' X (J' Y) - J' (Λ' X Y) := fun _ _ => rfl
    have h0 : D = 0 := linearMap_eq_zero_of_iSup h.iSup_eq D fun i X hX =>
      linearMap_eq_zero_of_iSup h.iSup_eq (D X) fun j Y hY => by
        have h5 : g' (D X Y) = 0 := linearMap_eq_zero_of_iSup h.iSup_eq _ fun l Z hZ => by
          have := h.two_mul_nabla h3 hT hg hr hΛ hX hY hZ
          rw [hcon i j l X hX Y hY Z hZ, ← hD] at this
          exact (mul_eq_zero.mp this).resolve_left h2
        exact hn' _ fun W => by rw [h5]; rfl
    exact hXY (sub_eq_zero.mp (by rw [← hD, h0]; rfl))
  have hq := right_ne_zero_of_mul hne
  have ht := left_ne_zero_of_mul hne
  have hd : ¬(i = j ∨ j = l ∨ l = i) := fun hd =>
    hq (h.form_eq_zero hT hr (h.twice_mem hX) hY hZ hd)
  have r1 := (mul_eq_zero.mp (h.nearlyKahler_relation h3 hT hg hr hΛ hnk hX hY hZ)).resolve_right hq
  have hq' : g (b (twice s Y) Z) X ≠ 0 := by
    have h3' := hg.cancel h3
    rw [hr.cyclic hT.self, hr.cyclic hT.self, hT.twice_right h3', ← hT.twice_left h3']
    exact hq
  have r2 := (mul_eq_zero.mp
    (h.nearlyKahler_relation h3 hT hg hr hΛ hnk hY hZ hX)).resolve_right hq'
  have hs : ∀ a b : Fin 3, ε a + ε b ≠ 0 → ε a = ε b := fun a b hab =>
    sub_eq_zero.mp ((mul_eq_zero.mp (by linear_combination hε a - hε b :
      (ε a - ε b) * (ε a + ε b) = 0)).resolve_right hab)
  have e1 := hs j l (right_ne_zero_of_mul ht)
  have e2 := hs i l fun h0 => ht (by rw [h0, mul_zero, sub_zero] at r1; exact r1)
  have hu : ε l + ε l ≠ 0 := by rw [← two_mul]; exact mul_ne_zero h2 fun h0 => by
                                  have := hε l; rw [h0, mul_zero] at this; exact zero_ne_one this
  rw [e1, e2] at r1
  rw [e1, e2] at r2
  have c1 : c j = c i := sub_eq_zero.mp ((mul_eq_zero.mp (by linear_combination r1 :
    (2 * (ε l + ε l)) * (c j - c i) = 0)).resolve_left (mul_ne_zero h2 hu))
  have c2 : c l = c j := sub_eq_zero.mp ((mul_eq_zero.mp (by linear_combination r2 :
    (2 * (ε l + ε l)) * (c l - c j) = 0)).resolve_left (mul_ne_zero h2 hu))
  have hk : ∀ k : Fin 3, k = i ∨ k = j ∨ k = l := by revert hd; clear * -; revert i j l; decide
  have hc : ∀ k, c k = c l := fun k => by
    rcases hk k with rfl | rfl | rfl
    · rw [c2, c1]
    · rw [c2]
    · rfl
  have he : ∀ k, ε k = ε l := fun k => by
    rcases hk k with rfl | rfl | rfl
    exacts [e2, e1, rfl]
  constructor
  · refine sub_eq_zero.mp (linearMap_eq_zero_of_iSup h.iSup_eq _ fun k V hV => ?_)
    refine LinearMap.ext fun W => ?_
    change g' V W - c 0 * g V W = 0
    rw [h.metric k V hV, hc k, hc 0, sub_self]
  · refine sub_eq_zero.mp (linearMap_eq_zero_of_iSup h.iSup_eq _ fun k V hV => ?_)
    change J' V - ε 0 • twice s V = 0
    rw [h.complex k V hV, he k, he 0, sub_self]

end IsThreePart

/-! ## The flag manifold -/

section Flag

variable {A : Type*} [Ring A] [Algebra R A] [StarRing A] [Star R] [TrivialStar R] [StarModule R A]
  [Invertible (3 : R)] {e : Fin 3 → A} {ω : A} (h : Flag e ω)
  (he : ∀ i, star (e i) = e i) (hω : star ω = ω * ω)

omit [Invertible (3 : R)] in
/-- The automorphism of order 3 preserves each of the three parts. -/
theorem Flag.shift_mem_part
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x)
    {k : Fin 3} {X : compl (skewConj R h.unit (h.star_unit he hω))} (hX : X ∈ h.part he hω k) :
    shiftCompl hσ X ∈ h.part he hω k := by
  obtain ⟨h1, h2⟩ := hX
  have hl : ∃ z : A, e k * (h.unit : A) = z * e k := by
    rw [h.coe_unit]
    fin_cases k
    · exact ⟨1, by simp [mul_add, h.comm_left_assoc, h.mul_eq]⟩
    · exact ⟨ω, by simp [mul_add, h.comm_left_assoc, h.mul_eq]⟩
    · exact ⟨ω * ω, by simp [mul_add, h.comm_left_assoc, h.mul_eq, mul_assoc]⟩
  have hr : ∃ z : A, (↑h.unit⁻¹ : A) * e k = e k * z := by
    rw [h.coe_unit_inv]
    fin_cases k
    · exact ⟨1, by simp [add_mul, h.mul_eq, mul_assoc]⟩
    · exact ⟨ω * ω, by simp [add_mul, h.mul_eq, mul_assoc, h.comm_left_assoc, h.comm_left]⟩
    · exact ⟨ω, by simp [add_mul, h.mul_eq, mul_assoc, h.comm_left]⟩
  obtain ⟨z, hz⟩ := hl
  obtain ⟨w, hw⟩ := hr
  refine ⟨?_, ?_⟩
  · change e k * (h.unit * ((X : skew R A) : A) * ↑h.unit⁻¹) = 0
    rw [← mul_assoc, ← mul_assoc, hz, mul_assoc z, h1, mul_zero, zero_mul]
  · change h.unit * ((X : skew R A) : A) * ↑h.unit⁻¹ * e k = 0
    rw [mul_assoc, hw, mul_assoc, ← mul_assoc _ (e k), h2, zero_mul, mul_zero]

/-- Two elements of the same part have a diagonal bracket. -/
theorem Flag.bracket_part
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x)
    {k : Fin 3} {X Y : compl (skewConj R h.unit (h.star_unit he hω))} (hX : X ∈ h.part he hω k)
    (hY : Y ∈ h.part he hω k) : bracket hσ X Y = 0 := by
  rw [bracket_apply, proj_eq_zero_iff, mem_fixed_skewConj, h.mem_fixed_iff R,
    LieSubalgebra.coe_bracket]
  have key : ∀ X Y : compl (skewConj R h.unit (h.star_unit he hω)), X ∈ h.part he hω k →
      Y ∈ h.part he hω k → ∀ i j, i ≠ j →
      e i * (((X : skew R A) : A) * ((Y : skew R A) : A)) * e j = 0 := by
    rintro X Y ⟨h1, h2⟩ ⟨h3, h4⟩ i j hij
    have hm : ∀ m : Fin 3,
        e i * ((X : skew R A) : A) * (e m * e m) * ((Y : skew R A) : A) * e j = 0 := fun m => by
      by_cases hi : i = m
      · subst hi
        rw [← mul_assoc (e i * _), h.diag he hω X i, zero_mul, zero_mul, zero_mul]
      by_cases hj : j = m
      · subst hj
        rw [← mul_assoc (e i * _), mul_assoc _ (e j) (Y : skew R A).1, mul_assoc _ (e j * _),
          h.diag he hω Y j, mul_zero]
      by_cases hk : k = m
      · subst hk
        rw [← mul_assoc (e i * _), mul_assoc (e i), h2, mul_zero, zero_mul, zero_mul, zero_mul]
      by_cases hik : i = k
      · rw [hik, h1, zero_mul, zero_mul, zero_mul]
      by_cases hjk : j = k
      · rw [hjk, mul_assoc, h4, mul_zero]
      · exfalso; omega
    have hs : ∀ m, e m * e m = e m := fun m => by rw [h.mul_eq, if_pos rfl]
    simp only [hs] at hm
    calc e i * (((X : skew R A) : A) * ((Y : skew R A) : A)) * e j
        = e i * ((X : skew R A) : A) * (e 0 + e 1 + e 2) * ((Y : skew R A) : A) * e j := by
          rw [h.sum_eq, mul_one]; simp only [mul_assoc]
      _ = 0 := by simp only [mul_add, add_mul, hm, add_zero]
  intro i j hij
  rw [Ring.lie_def, mul_sub, sub_mul, key X Y hX hY i j hij, key Y X hY hX i j hij, sub_zero]

/-- **The strict nearly Kähler structure of the flag manifold is unique**, up to a scale of the
metric and the sign of the complex structure (Butruille, §3). Here `g'` is a metric on `𝔪` that is a
multiple of the trace form on each of the three parts, and `J'` is `± (2s + 1)` on each part and
skew for `g'`. -/
theorem flag_unique [Invertible (2 : R)] [IsDomain R] {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0)
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x)
    {g' : LinearMap.BilinForm R (compl (skewConj R h.unit (h.star_unit he hω)))}
    {J' : compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω))}
    {Λ' : compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω))}
    {c ε : Fin 3 → R}
    (hc : ∀ k, ∀ X ∈ h.part he hω k, ∀ Y, g' X Y = c k * traceForm R A τ X Y)
    (hsymm : ∀ X Y, g' X Y = g' Y X) (hn' : ∀ X, (∀ Y, g' X Y = 0) → X = 0)
    (hJ : ∀ k, ∀ X ∈ h.part he hω k, J' X = ε k • twice (shiftCompl hσ) X)
    (hε : ∀ k, ε k * ε k = 1) (hskew : ∀ X Y, g' (J' X) Y = -g' X (J' Y))
    (hΛ' : IsLeviCivita g' (bracket hσ) Λ') (hnk : ∀ X, Λ' X (J' X) = J' (Λ' X X))
    (hst : ∃ X Y, Λ' X (J' Y) ≠ J' (Λ' X Y)) :
    (∀ X Y, g' X Y = c 0 * traceForm R A τ X Y) ∧ J' = ε 0 • twice (shiftCompl hσ) := by
  have hnd := traceForm_nondegenerate (R := R) (A := A) (τ := τ)
    (fun x hx => (isUnit_of_invertible (2 : R)).smul_eq_zero.mp hx) hτ hs hn
  have hB := traceForm_skewConj (R := R) (h.star_unit he hω) hτ
  have hfin := IsThreePart.eq_smul_of_strict_nearlyKahler
    (g := (traceForm R A τ).restrict (compl (skewConj R h.unit (h.star_unit he hω))))
    (m := h.part he hω)
    (fun r => (isUnit_of_invertible (3 : R)).mul_right_eq_zero.mp)
    (isUnit_of_invertible (2 : R)).ne_zero
    { iSup_eq := h.iSup_part he hω
      stable := fun k X hX => h.shift_mem_part he hω hσ hX
      bracket_eq := fun k X hX Y hY => h.bracket_part he hω hσ hX hY
      metric := hc
      symm := hsymm
      complex := hJ
      skew := hskew } hε (torsion_bracket hσ)
    (isMetric_restrict hσ hB (traceForm_symm hτ) hnd)
    (isNaturallyReductive_restrict hσ hB (traceForm_symm hτ) (traceForm_lie hτ)) hΛ' hn' hnk hst
  exact ⟨fun X Y => by rw [hfin.1]; rfl, hfin.2⟩

end Flag

end MathlibExt.ThreeSymmetric
