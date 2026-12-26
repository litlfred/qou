/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Tower
import BraidKnotOctonion.Topology.PL.LinkDiagram.Lift

set_option autoImplicit false

/-!
# Two towers with the same number of components have the same type

A tower of triangles can be moved to a standard one along straight lines: first the first and the last vertex of each triangle
over the origin, then the middle vertex over `(1, 0)`, and then the heights. The triangles stay in disjoint layers and do not
degenerate (`TriGood`). So the type of a tower depends only on the number of components
(`IsTower.deltaEquiv`): this is the unlink. The same holds for ascending polygons; the sign is
the number `s`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- The height, with the factor `s`. -/
noncomputable def ht (s : ℝ) : (Fin 3 → ℝ) →ₗ[ℝ] ℝ := s • LinearMap.proj 2

@[simp] lemma ht_apply (s : ℝ) (z : Fin 3 → ℝ) : ht s z = s * z 2 := rfl

variable {n : ℕ}

/-- How far the middle vertex of a triangle lies from the opposite edge, in the horizontal direction. -/
noncomputable def offset (a x b : Fin 3 → ℝ) : ℝ × ℝ :=
  (b 2 - a 2) • (pr x - pr a) - (x 2 - a 2) • (pr b - pr a)

/-- **Triangles in disjoint layers**, each descending and not degenerate. -/
structure TriGood (s : ℝ) (P : Fin n → Fin 3 → Fin 3 → ℝ) : Prop where
  d01 : ∀ i, s * P i 1 2 < s * P i 0 2
  d12 : ∀ i, s * P i 2 2 < s * P i 1 2
  stack : ∀ i i' j j', i < i' → s * P i' j' 2 < s * P i j 2
  off : ∀ i, offset (P i 0) (P i 1) (P i 2) ≠ 0

/-- The edges of the triangles. -/
def triangleEdges (P : Fin n → Fin 3 → Fin 3 → ℝ) : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)) :=
  edgeSet (fun q : Fin n × Fin 3 => P q.1 q.2) (fun q => P q.1 (q.2 + 1))

lemma offset_eq_zero {a x b : Fin 3 → ℝ} {θ : ℝ} (h : x = a + θ • (b - a)) : offset a x b = 0 := by
  subst h
  unfold offset
  ext <;> simp [pr_apply] <;> ring

/-- An edge at the middle vertex meets the opposite edge only in their common vertex. -/
lemma tri_apex {a x b z : Fin 3 → ℝ}
    (ho : ∀ θ : ℝ, x ≠ a + θ • (b - a)) (hz : z ∈ segment ℝ a x) (hz' : z ∈ segment ℝ a b) : z = a := by
  obtain ⟨u, v, -, -, huv, rfl⟩ := hz
  obtain ⟨u', v', -, -, huv', e⟩ := hz'
  obtain rfl : u = 1 - v := by linarith
  obtain rfl : u' = 1 - v' := by linarith
  by_cases hv : v = 0
  · subst hv; module
  · exfalso; refine ho (v⁻¹ * v') ?_
    have e' : v • (x - a) = v' • (b - a) := by
      calc v • (x - a) = ((1 - v) • a + v • x) - a := by module
        _ = ((1 - v') • a + v' • b) - a := by rw [e]
        _ = _ := by module
    rw [mul_smul, ← e', smul_smul, inv_mul_cancel₀ hv]; module

lemma TriGood.edgeSystem {s : ℝ} {P : Fin n → Fin 3 → Fin 3 → ℝ} (h : TriGood s P) :
    EdgeSystem ℝ (fun q : Fin n × Fin 3 => P q.1 q.2) (fun q => P q.1 (q.2 + 1)) := by
  have key : ∀ i, (∀ θ : ℝ, P i 1 ≠ P i 0 + θ • (P i 2 - P i 0)) ∧ ∀ θ : ℝ, P i 1 ≠ P i 2 + θ • (P i 0 - P i 2) :=
    fun i => ⟨fun θ e => h.off i (offset_eq_zero e),
      fun θ e => h.off i (offset_eq_zero (θ := 1 - θ) (by rw [e]; module))⟩
  -- the three pairs of edges of one triangle
  have m1 : ∀ i z, z ∈ segment ℝ (P i 0) (P i 1) → z ∈ segment ℝ (P i 1) (P i 2) → z = P i 1 := by
    intro i z h1 h2
    by_contra hne
    have k1 : ht s (P i 1) ≤ ht s z := lin_ge (h.d01 i).le le_rfl h1
    obtain ⟨u, v, hu, hv, huv, rfl⟩ := h2
    rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul] at k1
    have k2 : ht s (P i 2) < ht s (P i 1) := h.d12 i
    obtain rfl : u = 1 - v := by linarith
    rcases hv.eq_or_lt with rfl | hv
    · exact hne (by module)
    · nlinarith
  have m2 : ∀ i z, z ∈ segment ℝ (P i 0) (P i 1) → z ∈ segment ℝ (P i 2) (P i 0) → z = P i 0 := fun i z h1 h2 =>
    tri_apex (key i).1 h1 (by rwa [segment_symm])
  have m3 : ∀ i z, z ∈ segment ℝ (P i 1) (P i 2) → z ∈ segment ℝ (P i 2) (P i 0) → z = P i 2 := fun i z h1 h2 =>
    tri_apex (key i).2 (by rwa [segment_symm]) h2
  refine EdgeSystem.of_closed ?_ ?_ (fun q => ⟨(q.1, q.2 + 1), rfl⟩) (fun q => ⟨(q.1, q.2 - 1), by simp⟩)
  · rintro ⟨i, j⟩ e
    have e' : s * P i j 2 = s * P i (j + 1) 2 := congrArg (ht s) e
    have := h.d01 i
    have := h.d12 i
    fin_cases j
    · exact (h.d01 i).ne' e'
    · exact (h.d12 i).ne' e'
    · exact ((h.d12 i).trans (h.d01 i)).ne e'
  · rintro ⟨i, j⟩ ⟨i', j'⟩ hne z h1 h2
    have layer : ∀ {i₁ i₂ : Fin n} {j₁ j₂ : Fin 3}, i₁ < i₂ → z ∈ segment ℝ (P i₁ j₁) (P i₁ (j₁ + 1)) →
        z ∈ segment ℝ (P i₂ j₂) (P i₂ (j₂ + 1)) → False := by
      intro i₁ i₂ j₁ j₂ hlt h1 h2
      have k1 : ht s z ≤ max (ht s (P i₂ j₂)) (ht s (P i₂ (j₂ + 1))) := lin_le (le_max_left _ _) (le_max_right _ _) h2
      have k2 : max (ht s (P i₂ j₂)) (ht s (P i₂ (j₂ + 1))) < min (ht s (P i₁ j₁)) (ht s (P i₁ (j₁ + 1))) :=
        max_lt (lt_min (h.stack _ _ _ _ hlt) (h.stack _ _ _ _ hlt)) (lt_min (h.stack _ _ _ _ hlt) (h.stack _ _ _ _ hlt))
      have k3 : min (ht s (P i₁ j₁)) (ht s (P i₁ (j₁ + 1))) ≤ ht s z := lin_ge (min_le_left _ _) (min_le_right _ _) h1
      exact absurd (k1.trans_lt k2) (not_lt.2 k3)
    rcases lt_trichotomy i i' with hlt | rfl | hlt
    · exact (layer hlt h1 h2).elim
    · fin_cases j <;> fin_cases j'
      · exact absurd rfl hne
      · have := m1 i z h1 h2; exact Or.inl ⟨this, this⟩
      · have := m2 i z h1 h2; exact Or.inr ⟨this, this⟩
      · have := m1 i z h2 h1; exact Or.inr ⟨this, this⟩
      · exact absurd rfl hne
      · have := m3 i z h1 h2; exact Or.inl ⟨this, this⟩
      · have := m2 i z h2 h1; exact Or.inl ⟨this, this⟩
      · have := m3 i z h2 h1; exact Or.inr ⟨this, this⟩
      · exact absurd rfl hne
    · exact (layer hlt h2 h1).elim

/-- The points on the straight lines from `P` to `Q`. -/
def mix (t : ℝ) (P Q : Fin n → Fin 3 → Fin 3 → ℝ) : Fin n → Fin 3 → Fin 3 → ℝ :=
  fun i j => (1 - t) • P i j + t • Q i j

/-- A straight motion through good triangles does not change the type. -/
lemma exists_moveTri {s : ℝ} {P Q : Fin n → Fin 3 → Fin 3 → ℝ} (h : ∀ t : ℝ, 0 ≤ t → t ≤ 1 → TriGood s (mix t P Q))
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.dedges = triangleEdges P) : ∃ L', L'.dedges = triangleEdges Q ∧ DeltaEquiv L L' := by
  have h0 : mix 0 P Q = P := by funext i j; simp [mix]
  have h1 : mix 1 P Q = Q := by funext i j; simp [mix]
  have hQ := h 1 zero_le_one le_rfl
  rw [h1] at hQ
  obtain ⟨L', hL'⟩ := hQ.edgeSystem.exists_link
  refine ⟨L', hL', EdgeSystem.deltaEquiv_of_family (fun t (q : Fin n × Fin 3) => mix t.1 P Q q.1 q.2)
    (fun t q => mix t.1 P Q q.1 (q.2 + 1)) (fun q => ?_) (fun q => ?_)
    (fun t => (h t.1 t.2.1 t.2.2).edgeSystem) ?_ ?_⟩
  · unfold mix; fun_prop
  · unfold mix; fun_prop
  · have e : ((0 : unitInterval) : ℝ) = 0 := rfl
    simp only [e, h0]; exact hL
  · have e : ((1 : unitInterval) : ℝ) = 1 := rfl
    simp only [e, h1]; exact hL'

lemma mix_lt {t a b a' b' : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ 1) (h : a < b) (h' : a' < b') :
    (1 - t) * a + t * a' < (1 - t) * b + t * b' := by
  rcases h0.eq_or_lt with rfl | h0
  · linarith
  · nlinarith [mul_pos h0 (sub_pos.2 h'), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 h).le]

/-- Between two good positions only the offsets have to be watched. -/
lemma TriGood.mix {s : ℝ} {P Q : Fin n → Fin 3 → Fin 3 → ℝ} (h : TriGood s P) (h' : TriGood s Q) {t : ℝ} (h0 : 0 ≤ t)
    (h1 : t ≤ 1) (ho : ∀ i, offset (mix t P Q i 0) (mix t P Q i 1) (mix t P Q i 2) ≠ 0) : TriGood s (mix t P Q) := by
  have e : ∀ i j, s * PL.mix t P Q i j 2 = (1 - t) * (s * P i j 2) + t * (s * Q i j 2) := fun i j => by
    simp only [PL.mix, Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring
  refine ⟨fun i => ?_, fun i => ?_, fun i i' j j' hlt => ?_, ho⟩ <;> rw [e, e]
  exacts [mix_lt h0 h1 (h.d01 i) (h'.d01 i), mix_lt h0 h1 (h.d12 i) (h'.d12 i),
    mix_lt h0 h1 (h.stack i i' j j' hlt) (h'.stack i i' j j' hlt)]

/-- The first and the last vertex over the origin, the middle one over `d i`, at the heights `g`. -/
def axisTri (g : Fin n → Fin 3 → ℝ) (d : Fin n → ℝ × ℝ) : Fin n → Fin 3 → Fin 3 → ℝ :=
  fun i j => above (if j = 1 then d i else 0) (g i j)

lemma offset_axis (d : ℝ × ℝ) (u v w : ℝ) : offset (above 0 u) (above d v) (above 0 w) = (w - u) • d := by
  unfold offset; simp only [pr_above, sub_zero, smul_zero, above_two]

/-- **Every tower of triangles has the type of the standard one.** -/
theorem TriGood.exists_standard {s : ℝ} (hs : s * s = 1) {P : Fin n → Fin 3 → Fin 3 → ℝ} (h : TriGood s P)
    {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.dedges = triangleEdges P) :
    ∃ L', L'.dedges = triangleEdges (axisTri (fun (i : Fin n) j => -s * (3 * i.val + j.val)) fun _ => (1, 0)) ∧ DeltaEquiv L L' := by
  set g : Fin n → Fin 3 → ℝ := fun i j => P i j 2 with hg
  have hs0 : s ≠ 0 := by rintro rfl; norm_num at hs
  have hw : ∀ i, g i 2 - g i 0 ≠ 0 := fun i e => by
    have := (h.d12 i).trans (h.d01 i)
    rw [sub_eq_zero] at e
    change s * g i 2 < s * g i 0 at this
    rw [e] at this; exact lt_irrefl _ this
  -- positions over the axis are good as soon as the middle vertex is not on it
  have good : ∀ d : Fin n → ℝ × ℝ, (∀ i, d i ≠ 0) → TriGood s (axisTri g d) := fun d hd =>
    ⟨h.d01, h.d12, h.stack, fun i => by
      change offset (above 0 (g i 0)) (above (d i) (g i 1)) (above 0 (g i 2)) ≠ 0
      rw [offset_axis]; exact smul_ne_zero (hw i) (hd i)⟩
  have mixAxis : ∀ (t : ℝ) (d d' : Fin n → ℝ × ℝ) (g' : Fin n → Fin 3 → ℝ),
      PL.mix t (axisTri g d) (axisTri g' d') = axisTri (fun i j => (1 - t) * g i j + t * g' i j)
        fun i => (1 - t) • d i + t • d' i := by
    intro t d d' g'
    funext i j k
    fin_cases j <;> fin_cases k <;> simp [PL.mix, axisTri, above]
  have horiz : ∀ d d' : Fin n → ℝ × ℝ, (∀ (t : ℝ), 0 ≤ t → t ≤ 1 → ∀ i, (1 - t) • d i + t • d' i ≠ 0) →
      ∀ t : ℝ, 0 ≤ t → t ≤ 1 → TriGood s (PL.mix t (axisTri g d) (axisTri g d')) := by
    intro d d' hd t h0 h1
    rw [mixAxis]
    have : (fun i j => (1 - t) * g i j + t * g i j) = g := by funext i j; ring
    rw [this]; exact good _ (hd t h0 h1)
  -- first step
  set d₀ : Fin n → ℝ × ℝ := fun i => (g i 2 - g i 0)⁻¹ • offset (P i 0) (P i 1) (P i 2) with hd₀
  have hd₀0 : ∀ i, d₀ i ≠ 0 := fun i => smul_ne_zero (inv_ne_zero (hw i)) (h.off i)
  obtain ⟨L₁, h1, e1⟩ := exists_moveTri (s := s) (P := P) (Q := axisTri g d₀) (fun t t0 t1 =>
    h.mix (good d₀ hd₀0) t0 t1 fun i => by
      have : offset (PL.mix t P (axisTri g d₀) i 0) (PL.mix t P (axisTri g d₀) i 1) (PL.mix t P (axisTri g d₀) i 2) =
          offset (P i 0) (P i 1) (P i 2) := by
        have hz : ∀ j, PL.mix t P (axisTri g d₀) i j 2 = g i j := fun j => by
          simp only [PL.mix, axisTri, Pi.add_apply, Pi.smul_apply, above_two, smul_eq_mul, hg]; ring
        have hp0 : pr (PL.mix t P (axisTri g d₀) i 0) = (1 - t) • pr (P i 0) := by
          simp [PL.mix, axisTri, -pr_apply]
        have hp2 : pr (PL.mix t P (axisTri g d₀) i 2) = (1 - t) • pr (P i 2) := by
          simp [PL.mix, axisTri, -pr_apply]
        have hp1 : pr (PL.mix t P (axisTri g d₀) i 1) = (1 - t) • pr (P i 1) + t • d₀ i := by
          simp [PL.mix, axisTri, -pr_apply]
        have hd : (g i 2 - g i 0) • d₀ i = offset (P i 0) (P i 1) (P i 2) := by
          rw [hd₀]; simp only; rw [smul_smul, mul_inv_cancel₀ (hw i), one_smul]
        have ho : offset (P i 0) (P i 1) (P i 2) =
          (g i 2 - g i 0) • (pr (P i 1) - pr (P i 0)) - (g i 1 - g i 0) • (pr (P i 2) - pr (P i 0)) := rfl
        unfold offset at hd ⊢
        rw [hz, hz, hz, hp0, hp1, hp2]
        calc _ = (1 - t) • ((g i 2 - g i 0) • (pr (P i 1) - pr (P i 0)) - (g i 1 - g i 0) • (pr (P i 2) - pr (P i 0))) +
              t • ((g i 2 - g i 0) • d₀ i) := by module
          _ = _ := by rw [hd]; change (1 - t) • offset (P i 0) (P i 1) (P i 2) + t • offset (P i 0) (P i 1) (P i 2) = offset (P i 0) (P i 1) (P i 2); module
      rw [this]; exact h.off i) hL
  -- then two steps for the middle vertex
  set d₁ : Fin n → ℝ × ℝ := fun i => if (d₀ i).2 = 0 then (0, 1) else d₀ i with hd₁
  have hd₁2 : ∀ i, (d₁ i).2 ≠ 0 := fun i => by
    rw [hd₁]; simp only; split_ifs with h2
    · norm_num
    · exact h2
  obtain ⟨L₂, h2, e2⟩ := exists_moveTri (horiz d₀ d₁ fun t t0 t1 i e => by
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero] at e1 e2
    by_cases h2 : (d₀ i).2 = 0
    · simp only [hd₁, h2, if_true] at e1 e2
      have ht : t = 0 := by linarith
      rw [ht] at e1
      exact hd₀0 i (Prod.ext (by simpa using e1) h2)
    · simp only [hd₁, h2, if_false] at e2
      exact h2 (by linarith)) h1
  obtain ⟨L₃, h3, e3⟩ := exists_moveTri (horiz d₁ (fun _ => (1, 0)) fun t t0 t1 i e => by
    have e1 := congrArg Prod.fst e
    have e2 := congrArg Prod.snd e
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Prod.fst_zero, Prod.snd_zero,
      mul_zero, add_zero] at e1 e2
    have ht := (mul_eq_zero.1 e2).resolve_right (hd₁2 i)
    rw [ht] at e1; linarith) h2
  -- and the heights
  have std : TriGood s (axisTri (fun (i : Fin n) (j : Fin 3) => -s * (3 * (i.val : ℝ) + (j.val : ℝ))) fun _ => (1, 0)) := by
    have hh : ∀ (i : Fin n) (j : Fin 3), s * axisTri (fun (i : Fin n) (j : Fin 3) => -s * (3 * (i.val : ℝ) + (j.val : ℝ)))
        (fun _ => (1, 0)) i j 2 = -(3 * (i.val : ℝ) + (j.val : ℝ)) := fun i j => by
      change s * (-s * (3 * (i.val : ℝ) + (j.val : ℝ))) = _
      linear_combination -(3 * (i.val : ℝ) + (j.val : ℝ)) * hs
    refine ⟨fun i => ?_, fun i => ?_, fun i i' j j' hlt => ?_, fun i => ?_⟩
    · rw [hh, hh]; simp
    · rw [hh, hh]; simp
    · rw [hh, hh]
      have a1 : (i.val : ℝ) + 1 ≤ i'.val := by exact_mod_cast hlt
      have a2 : (j.val : ℝ) ≤ 2 := by exact_mod_cast Nat.le_of_lt_succ j.isLt
      have a3 : (0 : ℝ) ≤ j'.val := Nat.cast_nonneg _
      linarith
    · change offset (above 0 _) (above (1, 0) _) (above 0 _) ≠ 0
      rw [offset_axis]
      refine smul_ne_zero ?_ (by simp)
      simp only [Fin.val_two, Fin.val_zero]
      intro e
      apply hs0
      push_cast at e; linarith
  obtain ⟨L₄, h4, e4⟩ := exists_moveTri (s := s) (fun t t0 t1 => (good (fun _ => (1, 0)) (by simp)).mix std t0 t1 fun i => by
    rw [mixAxis]
    change offset (above 0 _) (above _ _) (above 0 _) ≠ 0
    rw [offset_axis]
    refine smul_ne_zero ?_ (by
      intro e; rw [if_pos rfl] at e; have := congrArg Prod.fst e
      simp only [Prod.fst_add, Prod.smul_fst, smul_eq_mul, Prod.fst_zero] at this; linarith)
    intro e
    have a1 := (h.d12 i).trans (h.d01 i)
    have a2 := (std.d12 i).trans (std.d01 i)
    have := mix_lt t0 t1 a1 a2
    simp only [axisTri, above_two] at this
    change (1 - t) * (s * g i 2) + _ < (1 - t) * (s * g i 0) + _ at this
    have e' := congrArg (s * ·) e
    simp only [mul_zero] at e'
    linarith) h3
  exact ⟨L₄, h4, Relation.EqvGen.trans _ _ _ e1 (Relation.EqvGen.trans _ _ _ e2 (Relation.EqvGen.trans _ _ _ e3 e4))⟩

/-- **Two towers with the same number of components have the same type.** -/
theorem IsTower.deltaEquiv {s : ℝ} (hs : s * s = 1) {k k' : Fin n → ℕ} {p p' : Fin n → ℕ → Fin 3 → ℝ}
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (h : IsTower (ht s) k p L) (h' : IsTower (ht s) k' p' L') : DeltaEquiv L L' := by
  have key : ∀ {k : Fin n → ℕ} {p : Fin n → ℕ → Fin 3 → ℝ} {L : PolygonalLink ℝ (Fin 3 → ℝ)}, IsTower (ht s) k p L →
      ∃ K : PolygonalLink ℝ (Fin 3 → ℝ),
        K.dedges = triangleEdges (axisTri (fun (i : Fin n) j => -s * (3 * i.val + j.val)) fun _ => (1, 0)) ∧ DeltaEquiv L K := by
    intro k p L h
    obtain ⟨q, K, h1, h2⟩ := h.exists_triangles
    have hK : K.dedges = triangleEdges fun i (j : Fin 3) => q i j.val := by
      rw [h2.edges]
      ext e
      constructor
      · rintro ⟨i, ⟨j, hj, rfl⟩ | rfl⟩
        · interval_cases j
          exacts [⟨(i, 0), rfl⟩, ⟨(i, 1), rfl⟩]
        · exact ⟨(i, 2), rfl⟩
      · rintro ⟨⟨i, j⟩, rfl⟩
        fin_cases j
        exacts [⟨i, Or.inl ⟨0, by norm_num, rfl⟩⟩, ⟨i, Or.inl ⟨1, by norm_num, rfl⟩⟩, ⟨i, Or.inr rfl⟩]
    have hd01 := fun i => h2.desc i 0 1 (by norm_num) (by norm_num)
    have hd12 := fun i => h2.desc i 1 2 (by norm_num) (by norm_num)
    have hgood : TriGood s fun i (j : Fin 3) => q i j.val := by
      refine ⟨hd01, hd12, fun i i' j j' hlt =>
        h2.stack i i' j.val j'.val hlt (Nat.le_of_lt_succ j.isLt) (Nat.le_of_lt_succ j'.isLt), fun i e => ?_⟩
      -- a degenerate triangle has its middle vertex on the opposite edge
      set a := q i 0
      set x := q i 1
      set b := q i 2
      have hba : b 2 - a 2 ≠ 0 := fun h0 => by
        have := (hd12 i).trans (hd01 i)
        change s * b 2 < s * a 2 at this
        rw [sub_eq_zero.1 h0] at this; exact lt_irrefl _ this
      set θ := (x 2 - a 2) / (b 2 - a 2) with hθ
      have hx : x = a + θ • (b - a) := by
        have e' : (b 2 - a 2) • (pr x - pr a) = (x 2 - a 2) • (pr b - pr a) := sub_eq_zero.1 e
        have e2 : pr x = pr (a + θ • (b - a)) := by
          rw [map_add, map_smul, map_sub]
          have : (b 2 - a 2) • (pr x - pr a) = (b 2 - a 2) • (θ • (pr b - pr a)) := by
            rw [e', smul_smul, hθ, mul_div_cancel₀ _ hba]
          have := smul_right_injective _ hba this
          simp only at this
          rw [← this]; module
        rw [← above_pr x, e2, ← above_pr (a + θ • (b - a))]
        congr 1
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, hθ]
        rw [div_mul_cancel₀ _ hba]; ring
      have hs1 : (s * x 2 - s * a 2) = θ * (s * b 2 - s * a 2) := by
        have := congrFun hx 2
        simp only [Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul] at this
        rw [this]; ring
      have k1 : s * x 2 < s * a 2 := hd01 i
      have k2 : s * b 2 < s * x 2 := hd12 i
      have t0 : 0 ≤ θ := by by_contra hc; nlinarith
      have t1 : θ ≤ 1 := by by_contra hc; nlinarith
      have m1 : (a, x) ∈ K.dedges := by rw [h2.edges]; exact ⟨i, Or.inl ⟨0, by norm_num, rfl⟩⟩
      have m2 : (b, a) ∈ K.dedges := by rw [h2.edges]; exact ⟨i, Or.inr rfl⟩
      have hne : (a, x) ≠ (b, a) := fun e => k1.ne (congrArg (ht s) (congrArg Prod.snd e))
      have hmem : x ∈ segment ℝ b a := ⟨θ, 1 - θ, t0, by linarith, by ring, by rw [hx]; module⟩
      rcases dedges_meet m1 m2 hne (right_mem_segment ℝ _ _) hmem with ⟨-, e⟩ | ⟨e, -⟩
      · exact k2.ne' (congrArg (ht s) e)
      · exact k1.ne (congrArg (ht s) e)
    obtain ⟨K', h3, h4⟩ := hgood.exists_standard hs hK
    exact ⟨K', h3, Relation.EqvGen.trans _ _ _ h1 h4⟩
  obtain ⟨K, h1, h2⟩ := key h
  obtain ⟨K', h1', h2'⟩ := key h'
  exact Relation.EqvGen.trans _ _ _ h2 (Relation.EqvGen.trans _ _ _ (deltaEquiv_of_dedges_eq (h1.trans h1'.symm))
    (Relation.EqvGen.symm _ _ h2'))

end QOU.MathlibExt.PL
