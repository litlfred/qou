import QOU.Transcendental.SimplexGluing.ConeChart
import Mathlib.Topology.Instances.AddCircle.Real

/-!
# SimplexGluing: a square in the cylinder with two prescribed sectors

* `exists_cylinder_chart`: a closed square `χ u v`, `|u|, |v| ≤ 1`, in the cylinder `ℝ / ℤ × (-1, 1)`, around the
  point `P = (0, 0)`. The sector `|u| ≤ |v| / 2`, `v ≤ 0`, is given by `(u / 8, - v / 2)`, and the sector
  `|u| ≤ |v| / 2`, `v ≥ 0`, by `(v / 2, u / 8)`. The set `C` is the rest of the cylinder with the boundary of the
  square; so `χ` fits the hypotheses of `exists_merge`.

Archimedean step: T3 `exists_cylinder_chart`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **A square in the cylinder with two prescribed sectors.** -/
theorem exists_cylinder_chart : ∃ (χ : ℝ → ℝ → {c : AddCircle (1 : ℝ) × ℝ // -1 < c.2 ∧ c.2 < 1})
    (C : Set {c : AddCircle (1 : ℝ) × ℝ // -1 < c.2 ∧ c.2 < 1}),
    (IsClosedEmbedding fun x : Icc (-1 : ℝ) 1 × Icc (-1 : ℝ) 1 => χ x.1 x.2) ∧ IsClosed C ∧
    (∀ y, y ∈ C ∨ ∃ u ∈ Icc (-1 : ℝ) 1, ∃ v ∈ Icc (-1 : ℝ) 1, χ u v = y) ∧
    (∀ u ∈ Icc (-1 : ℝ) 1, ∀ v ∈ Icc (-1 : ℝ) 1, χ u v ∈ C → |u| = 1 ∨ |v| = 1) ∧
    (∀ u v, |u| < 1 → |v| < 1 → χ u v ∉ C) ∧
    (∀ u v, |v| ≤ 1 → |u| ≤ -v / 2 → (χ u v).1 = (((u / 8 : ℝ) : AddCircle (1 : ℝ)), -v / 2)) ∧
    (∀ u v, |v| ≤ 1 → |u| ≤ v / 2 → (χ u v).1 = (((v / 2 : ℝ) : AddCircle (1 : ℝ)), u / 8)) ∧
    ∀ u, 0 ≤ u → u ≤ 1 → (χ u 0).1 = (((9 * u / 16 : ℝ) : AddCircle (1 : ℝ)), 9 * u / 16) ∧
      (χ (-u) 0).1 = (((-(u / 8) : ℝ) : AddCircle (1 : ℝ)), -(u / 8)) := by
  obtain ⟨e, ce, ce', e₁, e₂, e₃, hr⟩ := exists_cone_chart
  let p : ℝ × ℝ → AddCircle (1 : ℝ) × ℝ := fun d => (d.1, d.2)
  have cp : Continuous p := ((AddCircle.continuous_mk' (1 : ℝ)).comp continuous_fst).prodMk continuous_snd
  have op : IsOpenMap p := (QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples (1 : ℝ))).prodMap IsOpenMap.id
  let m : ℝ → ℝ := fun u => max (-1) (min 1 u)
  have cm : Continuous m := by fun_prop
  have m1 : ∀ u, |m u| ≤ 1 := fun u => abs_le.2 ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩
  have m2 : ∀ {u}, |u| ≤ 1 → m u = u := fun h => by
    obtain ⟨h1, h2⟩ := abs_le.1 h
    dsimp only [m]; rw [min_eq_right h2, max_eq_right h1]
  let χ : ℝ → ℝ → {c : AddCircle (1 : ℝ) × ℝ // -1 < c.2 ∧ c.2 < 1} := fun u v =>
    ⟨p (e (m u, m v)), by
      obtain ⟨h1, h2⟩ := (hr _ _ (m1 u) (m1 v)).2
      exact ⟨by change _ < (e (m u, m v)).2; linarith, by change (e (m u, m v)).2 < _; linarith⟩⟩
  have χ1 : ∀ {u v}, |u| ≤ 1 → |v| ≤ 1 → (χ u v).1 = p (e (u, v)) := fun hu hv => by
    change p (e (m _, m _)) = _; rw [m2 hu, m2 hv]
  have inj : ∀ {u v u' v' : ℝ}, |u| ≤ 1 → |v| ≤ 1 → |u'| ≤ 1 → |v'| ≤ 1 → χ u v = χ u' v' → u = u' ∧ v = v' := by
    intro u v u' v' h1 h2 h3 h4 h
    have h' := congrArg Subtype.val h
    rw [χ1 h1 h2, χ1 h3 h4] at h'
    obtain ⟨a1, a2⟩ := Prod.ext_iff.1 h'
    change (((e (u, v)).1 : ℝ) : AddCircle (1 : ℝ)) = ((e (u', v')).1 : ℝ) at a1
    rw [← sub_eq_zero, ← AddCircle.coe_sub, AddCircle.coe_eq_zero_iff] at a1
    obtain ⟨n, hn⟩ := a1
    rw [zsmul_eq_mul, mul_one] at hn
    obtain ⟨⟨r1, r2⟩, -⟩ := hr u v h1 h2
    obtain ⟨⟨r3, r4⟩, -⟩ := hr u' v' h3 h4
    have n1 : n < 1 := by exact_mod_cast (by linarith : (n : ℝ) < 1)
    have n2 : -1 < n := by exact_mod_cast (by linarith : (-1 : ℝ) < n)
    obtain rfl : n = 0 := by omega
    rw [Int.cast_zero] at hn
    have := e.injective (Prod.ext (sub_eq_zero.1 hn.symm) a2)
    exact Prod.ext_iff.1 this
  refine ⟨χ, {y | ∀ u v, |u| < 1 → |v| < 1 → χ u v ≠ y}, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine Continuous.isClosedEmbedding ?_ ?_
    · refine Continuous.subtype_mk (cp.comp (ce.comp ?_)) _
      exact (cm.comp (continuous_subtype_val.comp continuous_fst)).prodMk
        (cm.comp (continuous_subtype_val.comp continuous_snd))
    · rintro ⟨⟨u, hu⟩, v, hv⟩ ⟨⟨u', hu'⟩, v', hv'⟩ h
      obtain ⟨rfl, rfl⟩ := inj (abs_le.2 hu) (abs_le.2 hv) (abs_le.2 hu') (abs_le.2 hv') h
      rfl
  · have o : IsOpen (e.symm ⁻¹' {d : ℝ × ℝ | |d.1| < 1 ∧ |d.2| < 1}) :=
      ((isOpen_lt (continuous_abs.comp continuous_fst) continuous_const).inter
        (isOpen_lt (continuous_abs.comp continuous_snd) continuous_const)).preimage ce'
    have o' := (op _ o).preimage (continuous_subtype_val (p := fun c : AddCircle (1 : ℝ) × ℝ => -1 < c.2 ∧ c.2 < 1))
    refine isOpen_compl_iff.1 ?_
    convert o' using 1
    ext y
    constructor
    · intro h
      by_contra hn
      refine h fun u v hu hv he => hn ⟨e (u, v), ?_, ?_⟩
      · change _ ∧ _
        rw [e.symm_apply_apply]; exact ⟨hu, hv⟩
      · rw [← χ1 hu.le hv.le, he]
    · rintro ⟨d, ⟨h1, h2⟩, h3⟩ h
      refine h _ _ h1 h2 (Subtype.ext ?_)
      rw [χ1 h1.le h2.le, ← h3]
      exact congrArg p (e.apply_symm_apply d)
  · intro y
    by_cases h : ∃ u v, |u| < 1 ∧ |v| < 1 ∧ χ u v = y
    · obtain ⟨u, v, h1, h2, h3⟩ := h
      exact .inr ⟨u, abs_le.1 h1.le, v, abs_le.1 h2.le, h3⟩
    · exact .inl fun u v h1 h2 h3 => h ⟨u, v, h1, h2, h3⟩
  · intro u hu v hv h
    by_contra hn
    rw [not_or] at hn
    exact h u v (lt_of_le_of_ne (abs_le.2 hu) hn.1) (lt_of_le_of_ne (abs_le.2 hv) hn.2) rfl
  · exact fun u v hu hv h => h u v hu hv rfl
  · intro u v hv h
    have := (abs_le.1 hv).1
    rw [χ1 (by linarith) hv, e₁ u v h]
  · intro u v hv h
    have := (abs_le.1 hv).2
    rw [χ1 (by linarith) hv, e₂ u v h]
  · intro u h h'
    have h1 : |u| ≤ 1 := by rwa [abs_of_nonneg h]
    have h2 : |(0 : ℝ)| ≤ 1 := by rw [abs_zero]; exact zero_le_one
    exact ⟨by rw [χ1 h1 h2, (e₃ u h).1], by rw [χ1 (by rwa [abs_neg]) h2, (e₃ u h).2]⟩

end QOU.Core.SimplexGluing
