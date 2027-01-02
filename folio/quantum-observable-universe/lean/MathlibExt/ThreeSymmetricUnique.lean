import MathlibExt.ThreeSymmetricSkew

/-!
# Uniqueness of the metric of a nearly Kähler 3-symmetric space

Fix the tensors `s` and `b` of a 3-symmetric space (`MathlibExt.ThreeSymmetric`) and one naturally
reductive metric `g`. Which other invariant metrics `g'` are nearly Kähler for the same `s`?

* `isNaturallyReductive_iff_centroid`: if `g' (X, Y) = g (D X, Y)`, then `g'` is naturally
  reductive exactly when `D [X, Y]_𝔪 = [D X, Y]_𝔪`, that is, when `D` is in the centroid
  of the bracket.
* `eq_smul_of_isNaturallyReductive`: if `𝔪` is a sum of three parts, `g'` is a multiple `cᵢ g` on
  each part, and the bracket takes the first two parts to the third without torsion, then the three
  factors are equal and `g' = c g`.
* `eq_smul_of_nearlyKahler`: the same conclusion for a nearly Kähler `g'`. This is the step
  "nearly Kähler, so the three scales agree" for the flag manifold (Butruille, §3).
* `flag_metric_unique`: the hypotheses on the three parts hold for the algebra behind the flag
  manifold (`nearlyKahler_flag`), where the parts are the pairs of opposite entries
  off the diagonal.

That an invariant metric is a multiple of `g` on each part is a hypothesis here. For `SU(3)/T²` it
is Schur's lemma, because the three parts are irreducible and inequivalent for the torus.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §3.
-/

namespace MathlibExt.ThreeSymmetric

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  {s : M →ₗ[R] M} {b : M →ₗ[R] M →ₗ[R] M} {g g' : LinearMap.BilinForm R M}

/-- For a naturally reductive metric, `g ([X, Y], Z)` is invariant under cyclic permutations. -/
theorem IsNaturallyReductive.cyclic (hr : IsNaturallyReductive g b) (hb : ∀ X, b X X = 0)
    (X Y Z : M) : g (b X Y) Z = g (b Y Z) X := by
  have hs : b X Y = -b Y X := by
    have := hb (X + Y)
    simp only [map_add, LinearMap.add_apply, hb, zero_add, add_zero] at this
    rw [eq_neg_iff_add_eq_zero, add_comm]; exact this
  rw [hs, map_neg, LinearMap.neg_apply, hr Y X Z, neg_neg]

/-- **The naturally reductive metrics are the symmetric elements of the centroid.** -/
theorem isNaturallyReductive_iff_centroid (hb : ∀ X, b X X = 0) (hsymm : ∀ X Y, g X Y = g Y X)
    (hn : ∀ X, (∀ Y, g X Y = 0) → X = 0) (hr : IsNaturallyReductive g b) (D : M →ₗ[R] M)
    (hD : ∀ X Y, g' X Y = g (D X) Y) (hsymm' : ∀ X Y, g' X Y = g' Y X) :
    IsNaturallyReductive g' b ↔ ∀ X Y, D (b X Y) = b (D X) Y := by
  have key : ∀ X Y Z, g (b (D X) Y) Z = g' (b Y Z) X := fun X Y Z => by
    rw [hr.cyclic hb, hsymm, ← hD, hsymm']
  constructor
  · intro hr' X Y
    refine sub_eq_zero.mp (hn _ fun Z => ?_)
    rw [map_sub, LinearMap.sub_apply, key, ← hD, hr'.cyclic hb, sub_self]
  · intro hc X Y Z
    rw [hD, hD, hc, hc, hr]

/-- **Three parts with different scales are not naturally reductive.** -/
theorem eq_smul_of_isNaturallyReductive (hb : ∀ X, b X X = 0)
    (hn : ∀ X, (∀ Y, g X Y = 0) → X = 0) (hr : IsNaturallyReductive g b)
    (hr' : IsNaturallyReductive g' b) {m : Fin 3 → Submodule R M} (hm : ⨆ i, m i = ⊤)
    {c : Fin 3 → R} (hc : ∀ i, ∀ X ∈ m i, ∀ Y, g' X Y = c i * g X Y)
    (hsymm : ∀ X Y, g X Y = g Y X) (hsymm' : ∀ X Y, g' X Y = g' Y X)
    {X Y : M} (hX : X ∈ m 0) (hY : Y ∈ m 1) (hXY : b X Y ∈ m 2)
    (hf : ∀ r : R, r • b X Y = 0 → r = 0) : g' = c 0 • g := by
  have h02 : c 2 - c 0 = 0 := hf _ (hn _ fun Z => by
    have h1 := hc 2 _ hXY Z
    have h2 := hc 0 _ hX (b Y Z)
    rw [hsymm', ← hr'.cyclic hb, hsymm X, ← hr.cyclic hb, h1] at h2
    rw [map_smul, LinearMap.smul_apply, smul_eq_mul, sub_mul, h2, sub_self])
  have h12 : c 2 - c 1 = 0 := hf _ (hn _ fun Z => by
    have h1 := hc 2 _ hXY Z
    have h2 := hc 1 _ hY (b Z X)
    rw [hsymm', hr'.cyclic hb, hsymm Y, hr.cyclic hb, h1] at h2
    rw [map_smul, LinearMap.smul_apply, smul_eq_mul, sub_mul, h2, sub_self])
  rw [sub_eq_zero] at h02 h12
  have hall : ∀ i, c i = c 0 := fun i => by
    fin_cases i
    · rfl
    · exact h12.symm.trans h02
    · exact h02
  refine LinearMap.ext fun V => ?_
  have hV : V ∈ ⨆ i, m i := hm ▸ Submodule.mem_top
  induction hV using Submodule.iSup_induction' with
  | mem i x hx =>
    exact LinearMap.ext fun Y => by
      rw [hc i x hx, hall]; rfl
  | zero => rw [map_zero, map_zero]
  | add x y _ _ hx hy => rw [map_add, map_add, hx, hy]

/-- **Uniqueness up to homothety.** Let `g` be naturally reductive and let `g'` be a metric that is
a multiple of `g` on each of three parts of `𝔪`. If `g'` is nearly Kähler, it is a multiple of
`g`. -/
theorem eq_smul_of_nearlyKahler {Λ' : M →ₗ[R] M →ₗ[R] M} (h2 : ∀ r : R, 2 * r = 0 → r = 0)
    (h3 : ∀ r : R, 3 * r = 0 → r = 0) (h : Torsion s b) (hg : IsMetric s g)
    (hr : IsNaturallyReductive g b) (hg' : IsMetric s g') (hΛ' : IsLeviCivita g' b Λ')
    (hnk : ∀ X, nabla Λ' s X X = 0) {m : Fin 3 → Submodule R M} (hm : ⨆ i, m i = ⊤)
    {c : Fin 3 → R} (hc : ∀ i, ∀ X ∈ m i, ∀ Y, g' X Y = c i * g X Y)
    {X Y : M} (hX : X ∈ m 0) (hY : Y ∈ m 1) (hXY : b X Y ∈ m 2)
    (hf : ∀ r : R, r • b X Y = 0 → r = 0) : g' = c 0 • g :=
  eq_smul_of_isNaturallyReductive h.self hg.nondegenerate hr
    ((h.nearlyKahler_iff h2 h3 hg' hΛ').mp hnk) hm hc hg.symm hg'.symm hX hY hXY hf

/-! ## The three parts for the flag manifold -/

section Flag

variable {L : Type*} [LieRing L] [LieAlgebra R L] {σ : L →ₗ⁅R⁆ L} [Invertible (3 : R)] in
/-- The projection to `𝔪` is the identity on `𝔪`. -/
theorem coe_proj_of_mem (hσ : ∀ x, σ (σ (σ x)) = x) {x : L} (hx : x ∈ compl σ) :
    (proj hσ x : L) = x := by
  rw [coe_proj, mem_compl.mp hx, smul_zero, sub_zero]

variable {A : Type*} [Ring A] [Algebra R A] [StarRing A] [Star R] [TrivialStar R] [StarModule R A]
  [Invertible (3 : R)] {e : Fin 3 → A} {ω : A} (h : Flag e ω)
  (he : ∀ i, star (e i) = e i) (hω : star ω = ω * ω)

omit [StarRing A] [Star R] [TrivialStar R] [StarModule R A] [Algebra R A] [Invertible (3 : R)] in
theorem Flag.corner_diag {e : Fin 3 → A} {ω : A} (h : Flag e ω) {i j : Fin 3} (hij : i ≠ j)
    (l : Fin 3) (y : A) : e l * (e i * y * e j) * e l = 0 := by
  by_cases h1 : l = i
  · rw [mul_assoc, mul_assoc _ (e j), h.mul_eq, if_neg fun h2 => hij (h1.symm.trans h2.symm),
      mul_zero, mul_zero]
  · rw [← mul_assoc, ← mul_assoc, h.mul_eq, if_neg h1, zero_mul, zero_mul, zero_mul]

/-- The elements of `𝔪` whose row `k` and column `k` vanish. -/
def Flag.part (k : Fin 3) : Submodule R (compl (skewConj R h.unit (h.star_unit he hω))) where
  carrier := {X | e k * (X : skew R A) = 0 ∧ ((X : skew R A) : A) * e k = 0}
  add_mem' := by
    rintro X Y ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨?_, ?_⟩
    · change e k * (((X : skew R A) : A) + (Y : skew R A)) = 0
      rw [mul_add, h1, h3, add_zero]
    · change (((X : skew R A) : A) + (Y : skew R A)) * e k = 0
      rw [add_mul, h2, h4, add_zero]
  zero_mem' := ⟨mul_zero _, zero_mul _⟩
  smul_mem' := by
    rintro c X ⟨h1, h2⟩
    refine ⟨?_, ?_⟩
    · change e k * (c • ((X : skew R A) : A)) = 0
      rw [mul_smul_comm, h1, smul_zero]
    · change (c • ((X : skew R A) : A)) * e k = 0
      rw [smul_mul_assoc, h2, smul_zero]

omit [Invertible (3 : R)] in
theorem Flag.mem_part {k : Fin 3} {X : compl (skewConj R h.unit (h.star_unit he hω))} :
    X ∈ h.part he hω k ↔ e k * (X : skew R A) = 0 ∧ ((X : skew R A) : A) * e k = 0 := Iff.rfl

theorem Flag.diag (X : compl (skewConj R h.unit (h.star_unit he hω))) (i : Fin 3) :
    e i * ((X : skew R A) : A) * e i = 0 :=
  (h.mem_compl_iff R).mp ((mem_compl_skewConj _).mp X.2) i

/-- An element of `𝔪` is the sum of its three parts. -/
theorem Flag.iSup_part : ⨆ k, h.part (R := R) he hω k = ⊤ := by
  refine eq_top_iff.mpr fun X _ => ?_
  obtain ⟨x, hx⟩ : ∃ x : A, x = ((X : skew R A) : A) := ⟨_, rfl⟩
  have hd : ∀ i, e i * (x * e i) = 0 := fun i => by
    rw [← mul_assoc, hx]; exact h.diag he hω X i
  have hs : star x = -x := hx ▸ mem_skew.mp X.1.2
  have hee : ∀ (i j : Fin 3) (y : A), e i * (e j * y) = if i = j then e i * y else 0 :=
    fun i j y => by rw [← mul_assoc, h.mul_eq]; split <;> simp
  -- the part with the entries `(i, j)` and `(j, i)`
  have hp : ∀ i j k : Fin 3, i ≠ j → i ≠ k → j ≠ k →
      ∃ Y ∈ h.part (R := R) he hω k, ((Y : skew R A) : A) = e i * x * e j + e j * x * e i := by
    intro i j k hij hik hjk
    have hsk : e i * x * e j + e j * x * e i ∈ skew R A := by
      rw [mem_skew]
      simp only [star_add, star_mul, he, hs, mul_neg, neg_mul, mul_assoc]; abel
    refine ⟨⟨⟨_, hsk⟩, (mem_compl_skewConj _).mpr ((h.mem_compl_iff R).mpr fun l => ?_)⟩,
      ⟨?_, ?_⟩, rfl⟩
    · change e l * (e i * x * e j + e j * x * e i) * e l = 0
      rw [mul_add, add_mul, h.corner_diag hij, h.corner_diag hij.symm, add_zero]
    · change e k * (e i * x * e j + e j * x * e i) = 0
      simp only [mul_add, mul_assoc, hee, if_neg hik.symm, if_neg hjk.symm, add_zero]
    · change (e i * x * e j + e j * x * e i) * e k = 0
      simp only [add_mul, mul_assoc, h.mul_eq, if_neg hik, if_neg hjk, mul_zero, add_zero]
  obtain ⟨Y0, m0, c0⟩ := hp 0 1 2 (by decide) (by decide) (by decide)
  obtain ⟨Y1, m1, c1⟩ := hp 1 2 0 (by decide) (by decide) (by decide)
  obtain ⟨Y2, m2, c2⟩ := hp 0 2 1 (by decide) (by decide) (by decide)
  have hsum : X = Y0 + Y1 + Y2 := by
    refine Subtype.ext (Subtype.ext ?_)
    change ((X : skew R A) : A) = ((Y0 : skew R A) : A) + (Y1 : skew R A) + (Y2 : skew R A)
    rw [c0, c1, c2, ← hx]
    refine h.ext_corner fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [mul_add, add_mul, mul_assoc, h.mul_eq, hee, hd]
  rw [hsum]
  exact add_mem (add_mem (Submodule.mem_iSup_of_mem _ m0) (Submodule.mem_iSup_of_mem _ m1))
    (Submodule.mem_iSup_of_mem _ m2)

/-- **The metric of the flag manifold is unique up to homothety.** Let `g'` be a metric on `𝔪` that
is a multiple of the trace form on each of the three parts. If `g'` is nearly Kähler, it is a
multiple of the trace form. The condition on `a` and `b` says that `e₀ a e₁ b e₂` has no torsion; in
a matrix algebra it holds for `a = E₀₁` and `b = E₁₂`. -/
theorem flag_metric_unique [Invertible (2 : R)] {τ : A →ₗ[R] R}
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hs : ∀ x, τ (star x) = τ x)
    (hn : ∀ x, (∀ y, τ (x * y) = 0) → x = 0)
    (hσ : ∀ x, skewConj R h.unit (h.star_unit he hω)
      (skewConj R h.unit (h.star_unit he hω) (skewConj R h.unit (h.star_unit he hω) x)) = x)
    {g' : LinearMap.BilinForm R (compl (skewConj R h.unit (h.star_unit he hω)))}
    {Λ' : compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω)) →ₗ[R]
      compl (skewConj R h.unit (h.star_unit he hω))}
    (hg' : IsMetric (shiftCompl hσ) g') (hΛ' : IsLeviCivita g' (bracket hσ) Λ')
    (hnk : ∀ X, nabla Λ' (shiftCompl hσ) X X = 0) {c : Fin 3 → R}
    (hc : ∀ k, ∀ X ∈ h.part he hω k, ∀ Y, g' X Y = c k * traceForm R A τ X Y)
    {a b : A} (hab : ∀ r : R, r • (e 0 * a * e 1 * b * e 2) = 0 → r = 0) :
    ∃ r : R, ∀ X Y, g' X Y = r * traceForm R A τ X Y := by
  have hc2 : ∀ r : R, 2 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (2 : R)).mul_right_eq_zero.mp
  have hc3 : ∀ r : R, 3 * r = 0 → r = 0 := fun r =>
    (isUnit_of_invertible (3 : R)).mul_right_eq_zero.mp
  have hnd := traceForm_nondegenerate (R := R) (A := A) (τ := τ)
    (fun x hx => (isUnit_of_invertible (2 : R)).smul_eq_zero.mp hx) hτ hs hn
  have hB := traceForm_skewConj (R := R) (h.star_unit he hω) hτ
  have hg := isMetric_restrict hσ hB (traceForm_symm hτ) hnd
  have hr := isNaturallyReductive_restrict hσ hB (traceForm_symm hτ) (traceForm_lie hτ)
  have hee : ∀ (i j : Fin 3) (y : A), e i * (e j * y) = if i = j then e i * y else 0 :=
    fun i j y => by rw [← mul_assoc, h.mul_eq]; split <;> simp
  -- the parts in the order `{0, 1}`, `{1, 2}`, `{0, 2}`
  have hm : ⨆ i, h.part (R := R) he hω (![2, 0, 1] i) = ⊤ := by
    refine eq_top_iff.mpr ((h.iSup_part (R := R) he hω).symm.le.trans (iSup_le fun k => ?_))
    fin_cases k
    · exact le_iSup (fun i => h.part (R := R) he hω (![2, 0, 1] i)) 1
    · exact le_iSup (fun i => h.part (R := R) he hω (![2, 0, 1] i)) 2
    · exact le_iSup (fun i => h.part (R := R) he hω (![2, 0, 1] i)) 0
  have hel : ∀ (i j k : Fin 3) (y : A), i ≠ j → i ≠ k → j ≠ k →
      ∃ Y ∈ h.part (R := R) he hω k,
        ((Y : skew R A) : A) = e i * y * e j - star (e i * y * e j) := by
    intro i j k y hij hik hjk
    refine ⟨⟨⟨_, sub_star_mem_skew _⟩,
      (mem_compl_skewConj _).mpr ((h.mem_compl_iff R).mpr fun l => ?_)⟩, ⟨?_, ?_⟩, rfl⟩
    · change e l * (e i * y * e j - star (e i * y * e j)) * e l = 0
      have h1 : star (e i * y * e j) = e j * star y * e i := by
        rw [star_mul, star_mul, he, he, mul_assoc]
      rw [h1, mul_sub, sub_mul, h.corner_diag hij, h.corner_diag hij.symm, sub_zero]
    · change e k * (e i * y * e j - star (e i * y * e j)) = 0
      simp only [star_mul, he, mul_sub, mul_assoc, hee, if_neg hik.symm, if_neg hjk.symm, sub_zero]
    · change (e i * y * e j - star (e i * y * e j)) * e k = 0
      simp only [star_mul, he, sub_mul, mul_assoc, h.mul_eq, if_neg hik, if_neg hjk, mul_zero,
        sub_zero]
  obtain ⟨X, hX, cX⟩ := hel 0 1 2 a (by decide) (by decide) (by decide)
  obtain ⟨Y, hY, cY⟩ := hel 1 2 0 b (by decide) (by decide) (by decide)
  have hXY : (⁅((X : skew R A) : A), ((Y : skew R A) : A)⁆ : A) =
      e 0 * a * e 1 * b * e 2 - star (e 0 * a * e 1 * b * e 2) := by
    rw [cX, cY, Ring.lie_def]
    simp [star_mul, he, mul_sub, sub_mul, mul_assoc, hee]
  have hmem : ⁅(X : skew R A), (Y : skew R A)⁆ ∈
      compl (skewConj R h.unit (h.star_unit he hω)) := by
    refine (mem_compl_skewConj _).mpr ((h.mem_compl_iff R).mpr fun l => ?_)
    rw [LieSubalgebra.coe_bracket, hXY]
    fin_cases l <;> simp [star_mul, he, mul_sub, mul_assoc, h.mul_eq, hee]
  have hbr : ((bracket hσ X Y : skew R A) : A) =
      e 0 * a * e 1 * b * e 2 - star (e 0 * a * e 1 * b * e 2) := by
    rw [bracket_apply, coe_proj_of_mem hσ hmem, LieSubalgebra.coe_bracket, hXY]
  have hfin := eq_smul_of_nearlyKahler hc2 hc3 (torsion_bracket hσ) hg hr hg' hΛ' hnk hm
    (c := fun i => c (![2, 0, 1] i)) (fun i => hc _) hX hY
    (show bracket hσ X Y ∈ h.part he hω 1 from by
      refine ⟨?_, ?_⟩ <;> rw [hbr] <;>
        simp [star_mul, he, mul_sub, sub_mul, mul_assoc, h.mul_eq, hee])
    (fun r hr0 => hab r (by
      have h1 : r • ((bracket hσ X Y : skew R A) : A) = 0 :=
        congrArg (fun Z : compl (skewConj R h.unit (h.star_unit he hω)) => ((Z : skew R A) : A)) hr0
      have h2 := congrArg (fun z => e 0 * z) h1
      rw [hbr] at h2
      simpa [star_mul, he, mul_sub, mul_assoc, h.mul_eq, hee] using h2))
  exact ⟨_, fun X Y => by rw [hfin]; rfl⟩

end Flag

end MathlibExt.ThreeSymmetric
