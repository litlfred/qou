/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Refine
import BraidKnotOctonion.Topology.PL.Seifert.PlaneCut
import BraidKnotOctonion.Topology.PL.ConnectedSum.SumUnique

set_option autoImplicit false

/-!
# Paths in a plane, with the link on one side

* `exists_apex` : a link consists of a path in the plane `φ = c` from `q` to `p` and of edges `U` below the plane. **It is Δ-equivalent to the
  link in which the path is replaced by `[q, z] ∪ [z, p]`, for each point `z` above the plane.** So the path in the plane may be knotted or
  not in any way: it does not matter for the type of the link.
* `slab_triangle` : a triangle between two parallel planes and a segment.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ}

/-- The part of a triangle on the side of its base is the base. -/
lemma tri_level {a b z x : Fin 3 → ℝ} (ha : φ a = c) (hb : φ b = c) (hz : c < φ z) (hx : x ∈ convexHull ℝ {a, b, z}) (hxc : φ x ≤ c) : x ∈ segment ℝ a b := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := exists_bary hx
  simp only [map_add, map_smul, smul_eq_mul, ha, hb] at hxc
  have h5 : γ * (φ z - c) ≤ 0 := by
    obtain rfl : α = 1 - β - γ := by linarith
    linarith
  have h6 : γ = 0 := le_antisymm (by by_contra h; push_neg at h; nlinarith [mul_pos h (sub_pos.2 hz)]) h3
  exact ⟨α, β, h1, h2, by linarith, by rw [h6, zero_smul, add_zero]⟩

/-- The two sides of a triangle at the apex. -/
lemma sides_meet {a b z : Fin 3 → ℝ} (ha : φ a = c) (hb : φ b = c) (hz : c < φ z) (hab : a ≠ b) : segment ℝ a z ∩ segment ℝ z b ⊆ {z} := by
  rintro x ⟨⟨s, t, s0, t0, st, rfl⟩, ⟨s', t', s0', t0', st', h⟩⟩
  have h1 := congrArg φ h
  simp only [map_add, map_smul, smul_eq_mul, ha, hb] at h1
  have h2 : (s' - t) * (φ z - c) = 0 := by
    obtain rfl : s = 1 - t := by linarith
    obtain rfl : t' = 1 - s' := by linarith
    linarith
  have h3 : s' = t := by rcases mul_eq_zero.1 h2 with h | h <;> linarith
  subst h3
  have h4 : t' = s := by linarith
  subst h4
  have h5 : t' • (b - a) = 0 := by rw [← sub_eq_zero.2 h]; module
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h5 with h | h
  · rw [mem_singleton_iff, h, show s' = 1 by linarith]; module
  · exact (hab (sub_eq_zero.1 h).symm).elim

/-- A segment from the plane to the apex meets the triangle in the apex, or starts in the base. -/
lemma apex_meet {q v w z x : Fin 3 → ℝ} (hq : φ q = c) (hv : φ v = c) (hw : φ w = c) (hz : c < φ z) (hx : x ∈ convexHull ℝ {z, w, v}) (hx' : x ∈ segment ℝ q z) :
    x = z ∨ q ∈ segment ℝ v w := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := exists_bary hx
  obtain ⟨s, t, s0, t0, st, h⟩ := hx'
  have e := congrArg φ h
  simp only [map_add, map_smul, smul_eq_mul, hq, hv, hw] at e
  have e2 : (α - t) * (φ z - c) = 0 := by
    obtain rfl : s = 1 - t := by linarith
    obtain rfl : γ = 1 - α - β := by linarith
    linarith
  obtain rfl : α = t := by rcases mul_eq_zero.1 e2 with h | h <;> linarith
  rcases s0.eq_or_lt with h0 | h0
  · left; rw [← h, ← h0, show α = 1 by linarith]; module
  · right
    have h5 : s • q = β • w + γ • v := by
      have : s • q - (β • w + γ • v) = (s • q + α • z) - (α • z + β • w + γ • v) := by module
      rw [← sub_eq_zero, this, h, sub_self]
    refine ⟨γ / s, β / s, div_nonneg h3 h0.le, div_nonneg h2 h0.le, by rw [← add_div, div_eq_one_iff_eq h0.ne']; linarith, ?_⟩
    have h6 : q = s⁻¹ • (β • w + γ • v) := by rw [← h5, smul_smul, inv_mul_cancel₀ h0.ne', one_smul]
    rw [h6, smul_add, smul_smul, smul_smul, div_eq_inv_mul, div_eq_inv_mul, add_comm]

/-- **A triangle between two parallel planes.** If `[q, q']` and `[p, p']` go from the first plane to the second and are disjoint, then
the triangle `q', p, p'` meets `[q, q']` only in `q'`. -/
lemma slab_triangle {c' : ℝ} {p q p' q' x : Fin 3 → ℝ} (hcc : c ≠ c') (hp : φ p = c) (hq : φ q = c) (hp' : φ p' = c') (hq' : φ q' = c')
    (hd : Disjoint (segment ℝ q q') (segment ℝ p p')) (hx : x ∈ convexHull ℝ {q', p, p'}) (hx' : x ∈ segment ℝ q q') : x = q' := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := exists_bary hx
  obtain ⟨s, t, s0, t0, st, h⟩ := hx'
  have e := congrArg φ h
  simp only [map_add, map_smul, smul_eq_mul, hq, hp, hp', hq'] at e
  have e2 : (β - s) * (c - c') = 0 := by
    obtain rfl : t = 1 - s := by linarith
    obtain rfl : γ = 1 - α - β := by linarith
    linarith
  obtain rfl : β = s := by rcases mul_eq_zero.1 e2 with h | h; exacts [by linarith, (hcc (by linarith)).elim]
  have hb : β + γ = 0 := by
    by_contra hne
    have hpos : 0 < β + γ := lt_of_le_of_ne (by linarith) (Ne.symm hne)
    have h5 : β • q + γ • q' = β • p + γ • p' := by
      obtain rfl : t = α + γ := by linarith
      have : β • q + γ • q' - (β • p + γ • p') = (β • q + (α + γ) • q') - (α • q' + β • p + γ • p') := by module
      rw [← sub_eq_zero, this, h, sub_self]
    have n0 : 0 ≤ β / (β + γ) := div_nonneg h2 hpos.le
    have n1 : 0 ≤ γ / (β + γ) := div_nonneg h3 hpos.le
    have n2 : β / (β + γ) + γ / (β + γ) = 1 := by rw [← add_div, div_self hne]
    refine Set.disjoint_left.1 hd (show (β / (β + γ)) • q + (γ / (β + γ)) • q' ∈ segment ℝ q q' from ⟨_, _, n0, n1, n2, rfl⟩) ⟨_, _, n0, n1, n2, ?_⟩
    have := congrArg (fun y => (β + γ)⁻¹ • y) h5
    simp only [smul_add, smul_smul] at this
    simp only [div_eq_inv_mul]; exact this.symm
  have hb0 : β = 0 := by linarith
  have hc0 : γ = 0 := by linarith
  rw [hb0, hc0, show α = 1 by linarith]; module

/-- What the smaller link of a Δ-replacement consists of. -/
lemma PolygonalLink.IsDelta.eq_small {N K : PolygonalLink ℝ (Fin 3 → ℝ)} {a b z : Fin 3 → ℝ} (h : IsDelta N K a b z) :
    N.dedges = insert (a, b) (K.dedges \ {(a, z), (z, b)}) := by
  have h1 : (a, z) ∉ N.dedges := fun h' => h.cb_ne (dedges_fst_unique h' h.mem)
  have h2 : (z, b) ∉ N.dedges := fun h' => h.ca (dedges_snd_unique h' h.mem)
  have hm := h.mem
  rw [h.eq]
  ext e
  have e1 : e = (a, z) → e ∉ N.dedges := fun g => g ▸ h1
  have e2 : e = (z, b) → e ∉ N.dedges := fun g => g ▸ h2
  have e3 : e = (a, b) → e ∈ N.dedges := fun g => g ▸ hm
  simp only [mem_insert_iff, mem_diff, mem_union, mem_singleton_iff]
  tauto

section cone

variable {p q z : Fin 3 → ℝ} {C : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {U : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))}

/-- The path is replaced one edge at a time. -/
lemma exists_apex_step (hC : IsLoop C) (hpq : (p, q) ∈ C) (hqc : φ q = c) (hz : c < φ z) (hA : ∀ e ∈ C, e ≠ (p, q) → φ e.1 = c ∧ φ e.2 = c)
    (hU : ∀ e ∈ U, ∀ x ∈ segment ℝ e.1 e.2, φ x ≤ c) (hU' : ∀ e ∈ U, ¬(φ e.1 = c ∧ φ e.2 = c)) (hUp : ∀ e ∈ U, φ e.1 = c → e.1 = p) (n : ℕ) :
    ∀ (A : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (v : Fin 3 → ℝ) (R : PolygonalLink ℝ (Fin 3 → ℝ)), A.card = n → A ⊆ C → (p, q) ∉ A → φ v = c → v ≠ q →
      (∀ a b, (a, b) ∈ C → (a, b) ∉ A → b = v ∨ ∃ d, (b, d) ∈ C ∧ (b, d) ∉ A) → R.dedges = U ∪ {(q, z), (z, v)} ∪ ↑A →
      ∃ G : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv R G ∧ G.dedges = U ∪ {(q, z), (z, p)} := by
  induction n with
  | zero =>
    intro A v R hn hAC hpA hv hvq hinv hR
    obtain rfl := Finset.card_eq_zero.1 hn
    have hzv : (z, v) ∈ R.dedges := by rw [hR]; exact Or.inl (Or.inr (Or.inr rfl))
    obtain ⟨⟨⟨v', u⟩, hf⟩, h'⟩ := R.edgeSystem.ends ⟨_, hzv⟩
    obtain rfl : v' = v := h'
    have hvz : v' ≠ z := fun h => by rw [h] at hv; linarith
    rw [hR] at hf
    rcases hf with (hf | hf | hf) | hf
    · obtain rfl := hUp _ hf hv
      exact ⟨R, Relation.EqvGen.refl _, by rw [hR]; simp⟩
    · exact (hvq (congrArg Prod.fst hf)).elim
    · exact (hvz (congrArg Prod.fst hf)).elim
    · simp at hf
  | succ n ih =>
    intro A v R hn hAC hpA hv hvq hinv hR
    have hzv : (z, v) ∈ R.dedges := by rw [hR]; exact Or.inl (Or.inr (Or.inr rfl))
    have hqz : (q, z) ∈ R.dedges := by rw [hR]; exact Or.inl (Or.inr (Or.inl rfl))
    obtain ⟨⟨⟨v', w⟩, hf⟩, h'⟩ := R.edgeSystem.ends ⟨_, hzv⟩
    obtain rfl : v' = v := h'
    have hvz : v' ≠ z := fun h => by rw [h] at hv; linarith
    have hfR := hf
    rw [hR] at hf
    rcases hf with (hf | hf | hf) | hf
    · -- the path has ended, so nothing is left
      exfalso
      obtain rfl := hUp _ hf hv
      have hE : C.filter (· ∉ A) = C := hC.conn _ (Finset.filter_subset _ _) ⟨_, Finset.mem_filter.2 ⟨hpq, hpA⟩⟩ fun a b d h h' => by
        obtain ⟨h1, h2⟩ := Finset.mem_filter.1 h
        refine Finset.mem_filter.2 ⟨h', ?_⟩
        rcases hinv a b h1 h2 with rfl | ⟨d', h3, h4⟩
        · obtain rfl := hC.out h' hpq; exact hpA
        · obtain rfl := hC.out h' h3; exact h4
      obtain ⟨x, hx⟩ := Finset.card_pos.1 (by omega : 0 < A.card)
      have hx' := hAC hx
      rw [← hE] at hx'
      exact (Finset.mem_filter.1 hx').2 hx
    · exact (hvq (congrArg Prod.fst hf)).elim
    · exact (hvz (congrArg Prod.fst hf)).elim
    have hvw : (v', w) ∈ A := hf
    have hw : φ w = c := (hA _ (hAC hvw) fun h => hpA (h ▸ hvw)).2
    have hwq : w ≠ q := by
      rintro rfl
      obtain rfl := hC.inn (hAC hvw) hpq
      exact hpA hvw
    have hwz : z ≠ w := fun h => by rw [← h] at hw; linarith
    obtain ⟨N, hN⟩ := exists_unvertex hzv hfR hwz (by
      rintro ⟨e, he, he1, he2⟩ x hx hx'
      -- a point of the base
      have base : φ x ≤ c → (x = z ∧ x = e.2) ∨ (x = w ∧ x = e.1) := fun h => by
        have h1 : x ∈ segment ℝ v' w := tri_level hv hw hz (by
          rwa [show ({z, w, v'} : Set (Fin 3 → ℝ)) = {v', w, z} by ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hx) h
        rcases dedges_meet hfR he he2.symm h1 hx' with g | ⟨g1, g2⟩
        · exact Or.inr g
        · refine (he1 (Prod.ext ?_ (g2.symm.trans g1))).elim
          have h2 : (e.1, v') ∈ R.dedges := by rw [show v' = e.2 from g1.symm.trans g2]; exact he
          exact dedges_snd_unique h2 hzv
      have he' := he
      rw [hR] at he'
      rcases he' with (he' | rfl | rfl) | he'
      · exact base (hU e he' x hx')
      · rcases apex_meet hqc hv hw hz hx hx' with h | h
        · exact Or.inl ⟨h, h⟩
        · rcases dedges_meet hfR hqz he2.symm h (left_mem_segment ℝ _ _) with g | g
          exacts [(hwq g.1.symm).elim, (hvq g.1.symm).elim]
      · exact (he1 rfl).elim
      · have g := hA e (hAC he') fun h => hpA (h ▸ he')
        obtain ⟨s, t, -, -, st, rfl⟩ := hx'
        exact base (by rw [map_add, map_smul, map_smul, g.1, g.2, ← add_smul, st, one_smul]))
    have hNe : N.dedges = U ∪ {(q, z), (z, w)} ∪ ↑(A.erase (v', w)) := by
      rw [hN.eq_small, hR]
      ext e
      have n1 : e ∈ U → e ≠ (z, v') ∧ e ≠ (v', w) := fun h => by
        constructor <;> rintro rfl
        · have := hU _ h z (left_mem_segment ℝ _ _); linarith
        · exact hU' _ h ⟨hv, hw⟩
      have n2 : e = (q, z) → e ≠ (z, v') ∧ e ≠ (v', w) := by
        rintro rfl
        exact ⟨fun h => hvz (congrArg Prod.snd h).symm, fun h => hvq (congrArg Prod.fst h).symm⟩
      have n3 : e ∈ A → e ≠ (z, v') := fun h => by
        rintro rfl
        have := (hA _ (hAC h) fun h' => hpA (h' ▸ h)).1; simp only at this; linarith
      constructor
      · rintro (h | ⟨(h | h | h) | h, hn⟩)
        exacts [Or.inl (Or.inr (Or.inr h)), Or.inl (Or.inl h), Or.inl (Or.inr (Or.inl h)), (hn (Or.inl h)).elim,
          Or.inr (Finset.mem_coe.2 (Finset.mem_erase.2 ⟨fun h' => hn (Or.inr h'), h⟩))]
      · rintro ((h | h | h) | h)
        · exact Or.inr ⟨Or.inl (Or.inl h), fun h' => h'.elim (n1 h).1 (n1 h).2⟩
        · exact Or.inr ⟨Or.inl (Or.inr (Or.inl h)), fun h' => h'.elim (n2 h).1 (n2 h).2⟩
        · exact Or.inl h
        · obtain ⟨h3, h4⟩ := Finset.mem_erase.1 (Finset.mem_coe.1 h)
          exact Or.inr ⟨Or.inr h4, fun h' => h'.elim (n3 h4) h3⟩
    obtain ⟨G, h1, h2⟩ := ih (A.erase (v', w)) w N (by rw [Finset.card_erase_of_mem hvw]; omega) ((Finset.erase_subset _ _).trans hAC)
      (fun h => hpA (Finset.mem_of_mem_erase h)) hw hwq (fun a b h h' => by
        by_cases h3 : (a, b) ∈ A
        · have h4 : (a, b) = (v', w) := by by_contra hne; exact h' (Finset.mem_erase.2 ⟨hne, h3⟩)
          exact Or.inl (congrArg Prod.snd h4)
        · rcases hinv a b h h3 with rfl | ⟨d, h4, h5⟩
          · exact Or.inr ⟨w, hAC hvw, Finset.notMem_erase _ _⟩
          · exact Or.inr ⟨d, h4, fun h => h5 (Finset.mem_of_mem_erase h)⟩) hNe
    exact ⟨G, Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ hN.deltaEquiv) h1, h2⟩

/-- **The path in the plane is replaced by two segments.** -/
theorem exists_apex (hC : IsLoop C) (hpq : (p, q) ∈ C) (hne : p ≠ q) (hqc : φ q = c) (hz : c < φ z) (hA : ∀ e ∈ C, e ≠ (p, q) → φ e.1 = c ∧ φ e.2 = c)
    (hU : ∀ e ∈ U, ∀ x ∈ segment ℝ e.1 e.2, φ x ≤ c) (hU' : ∀ e ∈ U, ¬(φ e.1 = c ∧ φ e.2 = c)) (hUp : ∀ e ∈ U, φ e.1 = c → e.1 = p)
    {R : PolygonalLink ℝ (Fin 3 → ℝ)} (hR : R.dedges = U ∪ ↑(C.erase (p, q))) :
    ∃ G : PolygonalLink ℝ (Fin 3 → ℝ), DeltaEquiv R G ∧ G.dedges = U ∪ {(q, z), (z, p)} := by
  obtain ⟨v, hv⟩ := hC.next hpq
  have hvA : (q, v) ∈ C.erase (p, q) := Finset.mem_erase.2 ⟨fun h => hne (congrArg Prod.fst h).symm, hv⟩
  have hvc : φ v = c := (hA _ hv (Finset.ne_of_mem_erase hvA)).2
  have hvR : (q, v) ∈ R.dedges := by rw [hR]; exact Or.inr hvA
  have hqv : q ≠ v := dedges_ne hvR
  obtain ⟨R₁, h1, h2⟩ := R.exists_isDelta hvR (c := z) (fun h => by rw [h] at hz; linarith) (fun h => by rw [h] at hz; linarith)
    (sides_meet hqc hvc hz hqv) (by
      rintro e he x ⟨hx, hx'⟩
      refine tri_level hqc hvc hz hx ?_
      rw [hR] at he
      rcases he with he | he
      · exact hU e he x hx'
      · have g := hA e (Finset.mem_of_mem_erase he) (Finset.ne_of_mem_erase he)
        obtain ⟨s, t, -, -, st, rfl⟩ := hx'
        rw [map_add, map_smul, map_smul, g.1, g.2, ← add_smul, st, one_smul])
  obtain ⟨G, h3, h4⟩ := exists_apex_step hC hpq hqc hz hA hU hU' hUp _ ((C.erase (p, q)).erase (q, v)) v R₁ rfl
    ((Finset.erase_subset _ _).trans (Finset.erase_subset _ _)) (fun h => Finset.notMem_erase _ _ (Finset.mem_of_mem_erase h)) hvc hqv.symm
    (fun a b h h' => by
      by_cases h5 : (a, b) = (p, q)
      · exact Or.inr ⟨v, by rw [show b = q from congrArg Prod.snd h5]; exact ⟨hv, Finset.notMem_erase _ _⟩⟩
      · have h6 : (a, b) = (q, v) := by by_contra hc'; exact h' (Finset.mem_erase.2 ⟨hc', Finset.mem_erase.2 ⟨h5, h⟩⟩)
        exact Or.inl (congrArg Prod.snd h6)) (by
      rw [h2.eq, hR]
      ext e
      have n1 : e ∈ U → e ≠ (q, v) := by rintro h rfl; exact hU' _ h ⟨hqc, hvc⟩
      simp only [mem_insert_iff, mem_union, mem_diff, mem_singleton_iff, Finset.coe_erase, Finset.mem_coe]
      tauto)
  exact ⟨G, Relation.EqvGen.trans _ _ _ h1 h3, h4⟩

end cone

end QOU.MathlibExt.PL
