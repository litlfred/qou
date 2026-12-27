/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.PLOn

set_option autoImplicit false

/-!
# Cone extension of a boundary homeomorphism (the Alexander trick)

Let `P = {y | φ i y ≤ r i}` be a polyhedral body with `0` in its interior (`0 < r i`) that contains
no ray (`BoundedBody φ`: `φ i y ≤ 0` for all `i` only for `y = 0`). Its gauge `polyGauge φ r` is
the scale factor `t` for which `y` lies on the boundary of `t P`, and `gaugeSphere φ r`, the set
where the gauge is `1`, is the boundary of `P`.

`coneExtension`: a piecewise-linear homeomorphism between the boundaries of two such bodies extends
to a piecewise-linear homeomorphism of the whole spaces, by `y ↦ t • f (t⁻¹ • y)`, where `t` is the
gauge of `y`. It preserves the gauge (`polyGauge_coneExt`), so it carries body to body.

On the cone over a piece of the boundary that lies in the face `φ i = r i`, the gauge is the linear
function `φ i / r i`, and there `t • f (t⁻¹ • y)` is linear in `y`. This is why the extension is
piecewise linear and not only continuous.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]
variable {ι κ : Type} [Fintype ι] [Fintype κ]
variable {φ : ι → E →ₗ[𝕜] 𝕜} {r : ι → 𝕜} {ψ : κ → F →ₗ[𝕜] 𝕜} {s : κ → 𝕜}

/-- The body `{y | φ i y ≤ r i}` contains no ray. -/
def BoundedBody (φ : ι → E →ₗ[𝕜] 𝕜) : Prop := ∀ y, (∀ i, φ i y ≤ 0) → y = 0

/-- The boundary of the body `{y | φ i y ≤ r i}`. -/
def gaugeSphere (φ : ι → E →ₗ[𝕜] 𝕜) (r : ι → 𝕜) : Set E := {y | polyGauge φ r y = 1}

omit [IsStrictOrderedRing 𝕜] in
lemma polyGauge_nonneg (y : E) : 0 ≤ polyGauge φ r y :=
  (Finset.le_fold_max _).mpr (Or.inl le_rfl)

omit [IsStrictOrderedRing 𝕜] in
lemma le_polyGauge (i : ι) (y : E) : φ i y / r i ≤ polyGauge φ r y :=
  (Finset.le_fold_max _).mpr (Or.inr ⟨i, Finset.mem_univ i, le_rfl⟩)

omit [IsStrictOrderedRing 𝕜] in
/-- A positive gauge is attained. -/
lemma exists_eq_polyGauge {y : E} (h : 0 < polyGauge φ r y) : ∃ i, φ i y / r i = polyGauge φ r y := by
  obtain h' | ⟨i, -, hi⟩ := (Finset.le_fold_max (polyGauge φ r y)).mp
    (le_refl (Finset.univ.fold max 0 fun i => φ i y / r i))
  · exact absurd h (not_lt.mpr h')
  · exact ⟨i, le_antisymm (le_polyGauge i y) hi⟩

omit [IsStrictOrderedRing 𝕜] in
/-- The gauge is `t > 0` when every `φ i / r i` is at most `t` and one is equal. -/
lemma polyGauge_eq {y : E} {t : 𝕜} (ht : 0 ≤ t) (hle : ∀ k, φ k y / r k ≤ t) {i : ι}
    (hi : φ i y / r i = t) : polyGauge φ r y = t :=
  le_antisymm ((Finset.fold_max_le _).mpr ⟨ht, fun k _ => hle k⟩) (hi ▸ le_polyGauge i y)

lemma polyGauge_smul {t : 𝕜} (ht : 0 ≤ t) (y : E) :
    polyGauge φ r (t • y) = t * polyGauge φ r y := by
  have e : ∀ i, φ i (t • y) / r i = t * (φ i y / r i) := fun i => by
    rw [map_smul, smul_eq_mul, mul_div_assoc]
  apply le_antisymm
  · refine (Finset.fold_max_le _).mpr ⟨mul_nonneg ht (polyGauge_nonneg y), fun i _ => ?_⟩
    rw [e]
    exact mul_le_mul_of_nonneg_left (le_polyGauge i y) ht
  · rcases (polyGauge_nonneg (φ := φ) (r := r) y).eq_or_lt with h | h
    · rw [← h, mul_zero]; exact polyGauge_nonneg _
    · obtain ⟨i, hi⟩ := exists_eq_polyGauge h
      rw [← hi, ← e]
      exact le_polyGauge i _

lemma polyGauge_zero : polyGauge φ r (0 : E) = 0 := by
  have := polyGauge_smul (φ := φ) (r := r) (le_refl (0 : 𝕜)) 0
  simpa using this

lemma polyGauge_pos (hr : ∀ i, 0 < r i) (hb : BoundedBody φ) {y : E} (hy : y ≠ 0) :
    0 < polyGauge φ r y := by
  refine lt_of_le_of_ne (polyGauge_nonneg y) fun h => hy (hb y fun i => ?_)
  have := le_polyGauge (φ := φ) (r := r) i y
  rw [← h, div_le_iff₀ (hr i), zero_mul] at this
  exact this

lemma mem_polySet_iff (hr : ∀ i, 0 < r i) {y : E} : y ∈ polySet φ r ↔ polyGauge φ r y ≤ 1 := by
  constructor
  · exact fun h => (Finset.fold_max_le _).mpr
      ⟨zero_le_one, fun i _ => (div_le_one (hr i)).mpr (h i)⟩
  · exact fun h i => (div_le_one (hr i)).mp ((le_polyGauge i y).trans h)

lemma smul_mem_gaugeSphere {y : E} (h : 0 < polyGauge φ r y) :
    (polyGauge φ r y)⁻¹ • y ∈ gaugeSphere φ r := by
  rw [gaugeSphere, mem_setOf_eq, polyGauge_smul (inv_nonneg.mpr h.le), inv_mul_cancel₀ h.ne']

/-- **The cone extension** `y ↦ t • f (t⁻¹ • y)`, where `t` is the gauge of `y`. -/
noncomputable def coneExt (φ : ι → E →ₗ[𝕜] 𝕜) (r : ι → 𝕜) (f : E → F) (y : E) : F :=
  polyGauge φ r y • f ((polyGauge φ r y)⁻¹ • y)

omit [IsStrictOrderedRing 𝕜] in
lemma coneExt_eq_of_mem {f : E → F} {y : E} (hy : y ∈ gaugeSphere φ r) : coneExt φ r f y = f y := by
  have : polyGauge φ r y = 1 := hy
  rw [coneExt, this, inv_one, one_smul, one_smul]

lemma coneExt_zero (f : E → F) : coneExt φ r f 0 = 0 := by
  rw [coneExt, polyGauge_zero, zero_smul]

/-- The cone extension preserves the gauge. -/
lemma polyGauge_coneExt (hr : ∀ i, 0 < r i) (hb : BoundedBody φ) {f : E → F}
    (hf : MapsTo f (gaugeSphere φ r) (gaugeSphere ψ s)) (y : E) :
    polyGauge ψ s (coneExt φ r f y) = polyGauge φ r y := by
  by_cases hy : y = 0
  · rw [hy, coneExt_zero, polyGauge_zero, polyGauge_zero]
  · have h := polyGauge_pos hr hb hy
    have h1 : polyGauge ψ s (f ((polyGauge φ r y)⁻¹ • y)) = 1 := hf (smul_mem_gaugeSphere h)
    rw [coneExt, polyGauge_smul h.le, h1, mul_one]

lemma coneExt_leftInverse (hr : ∀ i, 0 < r i) (hb : BoundedBody φ) {f : E → F} {g : F → E}
    (hf : MapsTo f (gaugeSphere φ r) (gaugeSphere ψ s)) (hgf : LeftInvOn g f (gaugeSphere φ r)) :
    Function.LeftInverse (coneExt ψ s g) (coneExt φ r f) := by
  intro y
  by_cases hy : y = 0
  · rw [hy, coneExt_zero, coneExt_zero]
  · have h := polyGauge_pos hr hb hy
    rw [coneExt, polyGauge_coneExt hr hb hf, coneExt, smul_smul, inv_mul_cancel₀ h.ne', one_smul,
      hgf (smul_mem_gaugeSphere h), smul_smul, mul_inv_cancel₀ h.ne', one_smul]

/-- **The cone extension of a piecewise-linear map is piecewise linear.** -/
theorem isPL_coneExt (hr : ∀ i, 0 < r i) (hb : BoundedBody φ) {f : E → F}
    (hf : IsPLOn 𝕜 f (gaugeSphere φ r)) : IsPL 𝕜 (coneExt φ r f) := by
  obtain ⟨J, _, K, A, hK, hKu, hA⟩ := hf
  choose M hM χ a hKeq using hK
  haveI : ∀ j, Fintype (M j) := hM
  -- the gauge on the cone over the face `i`
  let τ : ι → E →ₗ[𝕜] 𝕜 := fun i => (r i)⁻¹ • φ i
  have hτ : ∀ i y, τ i y = φ i y / r i := fun i y => by
    simp only [τ, LinearMap.smul_apply, smul_eq_mul, div_eq_inv_mul]
  -- the cone over the part of the piece `j` in the face `i`; one more piece is the apex
  let C : Option (ι × J) → Set E := fun o => o.elim {y | ∀ k, φ k y ≤ 0} fun p =>
    {y | 0 ≤ τ p.1 y ∧ (∀ k, τ k y ≤ τ p.1 y) ∧ ∀ m, χ p.2 m y ≤ a p.2 m * τ p.1 y}
  let B : Option (ι × J) → E →ᵃ[𝕜] F := fun o => o.elim 0 fun p =>
    ((A p.2).linear + (τ p.1).smulRight (A p.2 0)).toAffineMap
  refine ⟨Option (ι × J), inferInstance, C, B, ?_, ?_, ?_⟩
  · rintro (_ | ⟨i, j⟩)
    · exact ⟨ι, inferInstance, φ, fun _ => 0, rfl⟩
    · refine ⟨Unit ⊕ ι ⊕ M j, inferInstance,
        Sum.elim (fun _ => -τ i) (Sum.elim (fun k => τ k - τ i) fun m => χ j m - a j m • τ i),
        fun _ => 0, ?_⟩
      ext y
      simp [C, Sum.forall]
  · refine eq_univ_of_forall fun y => mem_iUnion.mpr ?_
    by_cases hy : y = 0
    · exact ⟨none, fun k => by rw [hy, map_zero]⟩
    · have h := polyGauge_pos hr hb hy
      obtain ⟨i, hi⟩ := exists_eq_polyGauge h
      have hm := smul_mem_gaugeSphere h
      rw [← hKu] at hm
      obtain ⟨j, hj⟩ := mem_iUnion.mp hm
      rw [hKeq j] at hj
      refine ⟨some (i, j), ?_, fun k => ?_, fun m => ?_⟩
      · rw [hτ, hi]; exact h.le
      · rw [hτ, hτ, hi]; exact le_polyGauge k y
      · have := hj m
        rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ h] at this
        rw [hτ, hi, mul_comm]; exact this
  · rintro (_ | ⟨i, j⟩) y hy
    · rw [hb y hy, coneExt_zero]; simp [B]
    · obtain ⟨h0, h1, h2⟩ := hy
      have hg : polyGauge φ r y = τ i y :=
        polyGauge_eq h0 (fun k => by rw [← hτ]; exact h1 k) (hτ i y).symm
      by_cases hy0 : y = 0
      · rw [hy0, coneExt_zero]; simp [B]
      · have h := polyGauge_pos hr hb hy0
        have hmem : (τ i y)⁻¹ • y ∈ K j := by
          rw [hKeq j]
          intro m
          rw [hg] at h
          rw [map_smul, smul_eq_mul, inv_mul_le_iff₀ h, mul_comm]
          exact h2 m
        rw [hg] at h
        rw [coneExt, hg, hA j hmem, affine_apply_eq 𝕜 (A j), map_smul, smul_add, smul_smul,
          mul_inv_cancel₀ h.ne', one_smul]
        simp [B]

/-- **Cone extension of a homeomorphism.** A piecewise-linear homeomorphism between the boundaries
of two bounded polyhedral bodies with `0` inside extends to a piecewise-linear bijection of the
whole spaces, piecewise linear in both directions, that carries body onto body. -/
theorem coneExtension (hr : ∀ i, 0 < r i) (hs : ∀ i, 0 < s i) (hbφ : BoundedBody φ)
    (hbψ : BoundedBody ψ) {f : E → F} {g : F → E}
    (h : PLHomeoOn 𝕜 f g (gaugeSphere φ r) (gaugeSphere ψ s)) :
    ∃ H : E ≃ F, IsPL 𝕜 H ∧ IsPL 𝕜 H.symm ∧ EqOn H f (gaugeSphere φ r) ∧
      EqOn H.symm g (gaugeSphere ψ s) ∧ H '' polySet φ r = polySet ψ s := by
  let H : E ≃ F := ⟨coneExt φ r f, coneExt ψ s g, coneExt_leftInverse hr hbφ h.mapsTo h.invOn.1,
    coneExt_leftInverse hs hbψ h.mapsTo_inv h.invOn.2⟩
  have hH : ∀ y, polyGauge ψ s (H y) = polyGauge φ r y := polyGauge_coneExt hr hbφ h.mapsTo
  refine ⟨H, isPL_coneExt hr hbφ h.isPL, isPL_coneExt hs hbψ h.isPL_inv,
    fun y hy => coneExt_eq_of_mem hy, fun y hy => coneExt_eq_of_mem hy, ?_⟩
  ext y
  rw [mem_polySet_iff hs]
  constructor
  · rintro ⟨x, hx, rfl⟩
    rw [hH]; exact (mem_polySet_iff hr).mp hx
  · intro hy
    refine ⟨H.symm y, (mem_polySet_iff hr).mpr ?_, H.apply_symm_apply y⟩
    rw [← hH, H.apply_symm_apply]; exact hy

end QOU.MathlibExt.PL
