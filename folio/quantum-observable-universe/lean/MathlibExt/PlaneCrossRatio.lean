import MathlibExt.ConfigurationValue
import MathlibExt.CrossRatioAlternating
import MathlibExt.LineConfiguration

/-!
# The cross-ratio of four lines in a plane

Let `R` be a commutative ring with general position in the plane, and `k` a `ℚ`-algebra.

* `PlaneCrossRatio.exists_vectors`, `PlaneCrossRatio.lines_mem`: lines in general position in `R²` are spanned
  by vectors of which any two form a basis.
* `PlaneCrossRatio.lineClass`: the class of the cross-ratio of four lines in `k ⊗ P(R)`.
* `PlaneCrossRatio.isCocycle_lineClass`: it is an alternating cocycle, by the five-term relation.
-/

open TensorProduct AlternatingChains Config Submodule Module LineConfiguration CrossRatioAlternating
  MathlibExt.PlaneConfiguration MathlibExt.BlochSuslinAndGoncharovB3
open scoped Pointwise

universe u

namespace PlaneCrossRatio

variable {R : Type u} [CommRing R]

theorem sup_eq_top {u v : Fin 2 → R} (h : IsBasis u v) : (R ∙ u) ⊔ (R ∙ v) = ⊤ := by
  obtain ⟨c, hc⟩ := h.exists_left_inv
  refine top_le_iff.1 fun w _ => ?_
  have : w = (c * area w v) • u + (c * area u w) • v := funext fun i => by
    have h : area u v * w i = area w v * u i + area u w * v i := by
      fin_cases i <;> simp only [area, Fin.zero_eta, Fin.mk_one] <;> ring
    calc w i = c * area u v * w i := by rw [hc, one_mul]
      _ = c * (area w v * u i + area u w * v i) := by rw [← h, mul_assoc]
      _ = _ := by simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  rw [this]
  exact add_mem (mem_sup_left (smul_mem _ _ (mem_span_singleton_self u)))
    (mem_sup_right (smul_mem _ _ (mem_span_singleton_self v)))

theorem isBasis_of_sup {u v : Fin 2 → R} (h : (R ∙ u) ⊔ (R ∙ v) = ⊤) : IsBasis u v := by
  have key (w : Fin 2 → R) : ∃ a b : R, a • u + b • v = w := by
    obtain ⟨x, hx, y, hy, hxy⟩ := mem_sup.1 (h.ge (mem_top : w ∈ ⊤))
    obtain ⟨a, rfl⟩ := mem_span_singleton.1 hx
    obtain ⟨b, rfl⟩ := mem_span_singleton.1 hy
    exact ⟨a, b, hxy⟩
  obtain ⟨a, b, h₁⟩ := key ![1, 0]
  obtain ⟨c, d, h₂⟩ := key ![0, 1]
  refine isUnit_iff_exists_inv.2 ⟨a * d - b * c, ?_⟩
  have h₁₀ := congrFun h₁ 0
  have h₁₁ := congrFun h₁ 1
  have h₂₀ := congrFun h₂ 0
  have h₂₁ := congrFun h₂ 1
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one] at h₁₀ h₁₁ h₂₀ h₂₁
  simp only [area]
  linear_combination (c * u 1 + d * v 1) * h₁₀ + h₂₁ - (c * u 0 + d * v 0) * h₁₁

/-- Lines in general position are spanned by vectors of which any two form a basis. -/
theorem exists_vectors {n : ℕ} {x : Fin n → Submodule R (Fin 2 → R)} (hx : x ∈ (lines R (Fin 2 → R) 2).S n) :
    ∃ v : Fin n → Fin 2 → R, (∀ i, x i = R ∙ v i) ∧ ∀ i j, i ≠ j → IsBasis (v i) (v j) := by
  have h (i : Fin n) : ∃ v : Fin 2 → R, x i = R ∙ v := by
    obtain ⟨b, e, -, h⟩ := hx {i} (by rw [Finset.card_singleton]; norm_num)
    exact ⟨_, h i (Finset.mem_singleton_self i)⟩
  choose v hv using h
  refine ⟨v, hv, fun i j hij => isBasis_of_sup ?_⟩
  obtain ⟨b, e, he, h⟩ := hx {i, j} (Finset.card_le_two)
  have hi : i ∈ ({i, j} : Finset (Fin n)) := Finset.mem_insert_self _ _
  have hj : j ∈ ({i, j} : Finset (Fin n)) := Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  have hne : e i ≠ e j := fun h => hij (he hi hj h)
  rw [← hv i, ← hv j, h i hi, h j hj, ← top_le_iff, ← b.span_eq, span_le]
  rintro _ ⟨l, rfl⟩
  have : l = e i ∨ l = e j := by omega
  rcases this with rfl | rfl
  · exact mem_sup_left (mem_span_singleton_self _)
  · exact mem_sup_right (mem_span_singleton_self _)

/-- Vectors of which any two form a basis span lines in general position. -/
theorem lines_mem {n : ℕ} (hn : 2 ≤ n) {v : Fin n → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) :
    (fun i => R ∙ v i) ∈ (lines R (Fin 2 → R) 2).S n := by
  intro s hs
  obtain ⟨t, hst, ht⟩ := Finset.exists_superset_card_eq hs (by rwa [Fintype.card_fin])
  obtain ⟨i, j, hij, rfl⟩ := Finset.card_eq_two.1 ht
  obtain ⟨b, hb⟩ := exists_basis_eq (Pi.basisFun R (Fin 2)) ![v i, v j] (by
    rw [← sup_eq_top (hv i j hij), sup_le_iff, span_singleton_le_iff_mem, span_singleton_le_iff_mem]
    exact ⟨subset_span ⟨0, rfl⟩, subset_span ⟨1, rfl⟩⟩)
  refine ⟨b, fun l => if l = i then 0 else 1, fun l hl m hm h => ?_, fun l hl => ?_⟩
  · have hl' := Finset.mem_insert.1 (hst hl)
    have hm' := Finset.mem_insert.1 (hst hm)
    rw [Finset.mem_singleton] at hl' hm'
    beta_reduce at h
    rcases hl' with rfl | rfl <;> rcases hm' with rfl | rfl
    · rfl
    · rw [if_pos rfl, if_neg hij.symm] at h; exact absurd h (by decide)
    · rw [if_pos rfl, if_neg hij.symm] at h; exact absurd h (by decide)
    · rfl
  · rw [hb]
    beta_reduce
    rcases Finset.mem_insert.1 (hst hl) with rfl | hl'
    · rw [if_pos rfl]; rfl
    · rw [Finset.mem_singleton.1 hl', if_neg hij.symm]; rfl

theorem exists_unit_smul {u u' w : Fin 2 → R} (h : (R ∙ u) = R ∙ u') (hu : IsBasis u w) :
    ∃ r : Rˣ, u' = r • u := by
  obtain ⟨r, hr⟩ := mem_span_singleton.1 (h ▸ mem_span_singleton_self u' : u' ∈ R ∙ u)
  obtain ⟨s, hs⟩ := mem_span_singleton.1 (h ▸ mem_span_singleton_self u : u ∈ R ∙ u')
  have h₁ : s * r = 1 := by
    refine hu.mul_right_cancel ?_
    have : area (s • r • u) w = s * r * area u w := by
      simp only [area, Pi.smul_apply, smul_eq_mul]; ring
    rw [← this, hr, hs, one_mul]
  exact ⟨⟨r, s, (mul_comm _ _).trans h₁, h₁⟩, hr.symm⟩

noncomputable section

theorem isBasis_smul {u v : Fin 2 → R} (h : IsBasis u v) (r s : Rˣ) : IsBasis (r • u) (s • v) := by
  have : area (r • u) (s • v) = r * s * area u v := by
    simp only [area, Pi.smul_apply, Units.smul_def, smul_eq_mul]; ring
  rw [IsBasis, this]
  exact (r.isUnit.mul s.isUnit).mul h

theorem areaUnit_smul_smul {u v : Fin 2 → R} (h : IsBasis u v) (r s : Rˣ) :
    areaUnit (isBasis_smul h r s) = r * s * areaUnit h := Units.ext (by
  rw [coe_areaUnit, Units.val_mul, Units.val_mul, coe_areaUnit]
  simp only [area, Pi.smul_apply, Units.smul_def, smul_eq_mul]; ring)

theorem crossRatio_smul_smul {a b c d : Fin 2 → R} (h : Gen₄ a b c d) (r s t w : Rˣ) :
    crossRatio (isBasis_smul h.ab r s) (isBasis_smul h.ac r t) (isBasis_smul h.ad r w) (isBasis_smul h.bc s t)
      (isBasis_smul h.bd s w) (isBasis_smul h.cd t w) = crossRatio h.ab h.ac h.ad h.bc h.bd h.cd := by
  refine AdmissibleUnit.ext_u ?_
  change _ / _ = _ / _
  rw [areaUnit_smul_smul h.ad, areaUnit_smul_smul h.bc, areaUnit_smul_smul h.ac, areaUnit_smul_smul h.bd,
    mul_mul_mul_comm, mul_mul_mul_comm (r * t), show r * w * (s * t) = r * t * (s * w) by ac_rfl,
    mul_div_mul_left_eq_div]

variable (k : Type u) [CommRing k]

theorem clsV_smul {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) (r : Fin 4 → Rˣ) :
    clsV k (fun i => r i • v i) = clsV k v := by
  have h := gen₄_of hv
  refine congrArg (1 ⊗ₜ ·) ?_
  rw [crossClass_apply (isBasis_smul h.ab _ _) (isBasis_smul h.ac _ _) (isBasis_smul h.ad _ _)
    (isBasis_smul h.bc _ _) (isBasis_smul h.bd _ _) (isBasis_smul h.cd _ _),
    crossClass_apply h.ab h.ac h.ad h.bc h.bd h.cd, crossRatio_smul_smul h]

/-- **The class of the cross-ratio of four lines.** -/
def lineClass : (Fin 4 → Submodule R (Fin 2 → R)) → k ⊗[ℤ] PreBlochGroup₂ R :=
  Function.extend (fun v : {v : Fin 4 → Fin 2 → R // ∀ i j, i ≠ j → IsBasis (v i) (v j)} => fun i => R ∙ v.1 i)
    (fun v => clsV k v.1) 0

theorem lineClass_apply {v : Fin 4 → Fin 2 → R} (hv : ∀ i j, i ≠ j → IsBasis (v i) (v j)) :
    lineClass k (fun i => R ∙ v i) = clsV k v := by
  refine Function.FactorsThrough.extend_apply (fun v w h => ?_)
    (0 : (Fin 4 → Submodule R (Fin 2 → R)) → k ⊗[ℤ] PreBlochGroup₂ R)
    (⟨v, hv⟩ : {v : Fin 4 → Fin 2 → R // ∀ i j, i ≠ j → IsBasis (v i) (v j)})
  have h' (i : Fin 4) : ∃ r : Rˣ, w.1 i = r • v.1 i := by
    obtain ⟨j, hj⟩ := exists_ne i
    exact exists_unit_smul (congrFun h i) (v.2 i j hj.symm)
  choose r hr using h'
  rw [show w.1 = fun i => r i • v.1 i from funext hr, clsV_smul k v.2 r]

theorem isCocycle_lineClass [Algebra ℚ k] [HasGeneralPosition R] :
    (lines R (Fin 2 → R) 2).IsCocycle k 3 (lineClass k) where
  perm σ x hx := by
    obtain ⟨v, hv, h⟩ := exists_vectors hx
    obtain rfl : x = fun i => R ∙ v i := funext hv
    rw [lineClass_apply k h, ← class_perm k σ h]
    exact lineClass_apply k (v := v ∘ σ) fun i j hij => h _ _ fun h' => hij (σ.injective h')
  smul g x hx := by
    obtain ⟨v, hv, h⟩ := exists_vectors hx
    obtain rfl : x = fun i => R ∙ v i := funext hv
    have e : g • (fun i => R ∙ v i) = fun i => R ∙ (g • v i) := funext fun i => smul_span_singleton g (v i)
    rw [e, lineClass_apply k h, lineClass_apply k (v := fun i => g • v i) fun i j hij => (h i j hij).smul g]
    have h := gen₄_of h
    refine congrArg (1 ⊗ₜ ·) ?_
    rw [crossClass_apply (h.ab.smul g) (h.ac.smul g) (h.ad.smul g) (h.bc.smul g) (h.bd.smul g) (h.cd.smul g),
      crossRatio_smul, crossClass_apply h.ab h.ac h.ad h.bc h.bd h.cd]
  bdry x hx := by
    obtain ⟨v, hv, h⟩ := exists_vectors hx
    obtain rfl : x = fun i => R ∙ v i := funext hv
    have e (i : Fin 5) : lineClass k ((fun i => R ∙ v i) ∘ i.succAbove) = clsV k (v ∘ i.succAbove) :=
      lineClass_apply k (v := v ∘ i.succAbove) fun a b hab => h _ _ fun h' => hab (i.succAbove_right_injective h')
    have hg : Gen₄ (v 0) (v 1) (v 2) (v 3) := ⟨h _ _ (by decide), h _ _ (by decide), h _ _ (by decide),
      h _ _ (by decide), h _ _ (by decide), h _ _ (by decide)⟩
    have h₅ := cls_five k hg (h 0 4 (by decide)) (h 1 4 (by decide)) (h 2 4 (by decide)) (h 3 4 (by decide))
    refine (Finset.sum_congr rfl fun i _ => congrArg (_ • ·) (e i)).trans ?_
    rw [Fin.sum_univ_five, ← h₅]
    change (-1 : k) ^ 0 • cls k (v 1) (v 2) (v 3) (v 4) + (-1 : k) ^ 1 • cls k (v 0) (v 2) (v 3) (v 4) +
      (-1 : k) ^ 2 • cls k (v 0) (v 1) (v 3) (v 4) + (-1 : k) ^ 3 • cls k (v 0) (v 1) (v 2) (v 4) +
      (-1 : k) ^ 4 • cls k (v 0) (v 1) (v 2) (v 3) = _
    simp only [pow_zero, pow_one, one_smul, neg_smul, even_two, Even.neg_pow, one_pow, show (-1 : k) ^ 3 = -1 by ring,
      show (-1 : k) ^ 4 = 1 by ring]
    abel

end

end PlaneCrossRatio
