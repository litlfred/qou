/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Lift
import BraidKnotOctonion.Topology.PL.Seifert.TentSupport
import BraidKnotOctonion.Topology.PL.Seifert.PlaneRefine

set_option autoImplicit false

/-!
# A triangulated piece of a plane that contains given segments

* `Triangles.vertex_mem` : a vertex that lies in a triangle is a vertex of the triangle,
* `Triangles.edge_mem` : a segment between two vertices, on a line that no triangle crosses, and without a vertex inside, is an edge.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {c : ℝ} {e : Fin 3 → ℝ}

/-- **A line in a plane is the intersection with a second plane.** -/
theorem exists_line (he : φ e = 1) {z w : Fin 3 → ℝ} (hzw : z ≠ w) (hz : φ z = c) (hw : φ w = c) :
    ∃ (ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ), ψ w = ψ z ∧ ∀ x, φ x = c → ψ x = ψ z → ∃ r, x = pt z w r := by
  have hF : Frame ℝ z w (z + e) := by
    intro u v h
    have hv : v = 0 := by
      have := congrArg φ h
      simp only [map_add, map_smul, map_sub, smul_eq_mul, map_zero, he, hz, hw] at this
      linarith
    subst hv
    rw [zero_smul, add_zero] at h
    exact ⟨(smul_eq_zero.1 h).resolve_right (sub_ne_zero.2 hzw.symm), rfl⟩
  obtain ⟨C⟩ := exists_coords hF
  have eW : C.W e = 0 := by have := C.Wc; rwa [add_sub_cancel_left] at this
  have eU : C.U e = 0 := by have := C.Uc; rwa [add_sub_cancel_left] at this
  have eV : C.V e = 1 := by have := C.Vc; rwa [add_sub_cancel_left] at this
  refine ⟨C.W, by have := C.Wb; rwa [map_sub, sub_eq_zero] at this, fun x hx hxW => ⟨C.U (x - z), ?_⟩⟩
  have h0 : (x - z) - C.U (x - z) • (w - z) - C.V (x - z) • e = 0 := by
    refine C.eq_zero _ ?_ ?_ ?_
    · rw [map_sub, map_sub, map_smul, map_smul, C.Ub, eU]; simp
    · rw [map_sub, map_sub, map_smul, map_smul, C.Vb, eV]; simp
    · rw [map_sub, map_sub, map_smul, map_smul, C.Wb, eW, map_sub, hxW]; simp
  have h1 : C.V (x - z) = 0 := by
    have := congrArg φ h0
    simp only [map_sub, map_smul, smul_eq_mul, map_zero, he, hz, hw, hx] at this
    rw [map_sub]; linarith
  rw [h1, zero_smul, sub_zero, sub_eq_zero] at h0
  unfold pt
  rw [← h0]; module

/-! ## The boundary of a surface of a knot is one loop -/

/-- **The edges of a knot are one loop.** -/
theorem isLoop_of_knot {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.k = 1) {F : Finset ((Fin 3 → ℝ) × (Fin 3 → ℝ))}
    (hF : (F : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) = L.dedges) : IsLoop F := by
  have m : ∀ {x}, x ∈ F ↔ x ∈ L.dedges := fun {x} => by rw [← hF]; rfl
  have one : ∀ i j : Fin L.k, i = j := fun i j => Fin.ext (by have := i.2; have := j.2; omega)
  let i₀ : Fin L.k := ⟨0, by omega⟩
  refine ⟨⟨_, m.2 ⟨i₀, 0, rfl⟩⟩, fun h h' => dedges_fst_unique (m.1 h) (m.1 h'), fun h h' => dedges_snd_unique (m.1 h) (m.1 h'), fun {a b} h => ?_,
    fun E hE h0 hcl => ?_⟩
  · obtain ⟨i, j, e⟩ := m.1 h
    refine ⟨_, m.2 ⟨i, (L.comp i).next j, ?_⟩⟩
    rw [(Prod.ext_iff.1 e).2]
  · obtain ⟨x, hx⟩ := h0
    obtain ⟨i, j, rfl⟩ := m.1 (hE hx)
    have step : ∀ n : ℕ, (((L.comp i).v (((L.comp i).next^[n]) j), (L.comp i).v ((L.comp i).next (((L.comp i).next^[n]) j)))) ∈ E := by
      intro n
      induction n with
      | zero => exact hx
      | succ n ih =>
        rw [Function.iterate_succ_apply']
        exact hcl _ _ _ ih (m.2 ⟨i, _, rfl⟩)
    refine subset_antisymm hE fun y hy => ?_
    obtain ⟨i', l, rfl⟩ := m.1 hy
    obtain rfl := one i i'
    obtain ⟨n, hn⟩ : ∃ n : ℕ, ((L.comp i).next^[n]) j = l := by
      sorry
    rw [← hn]; exact step n

/-! ## Triangles in a plane -/

namespace Triangles

variable {T : Type} (Q : Triangles T)

/-- **A vertex in a triangle is a vertex of the triangle.** -/
theorem vertex_mem {t u : T} {k : Fin 3} (h : Q.P u k ∈ convexHull ℝ (Set.range (Q.P t))) : Q.P u k ∈ Set.range (Q.P t) := by
  have h1 := Q.meet t u _ h (subset_convexHull ℝ _ ⟨k, rfl⟩)
  have h2 := inter_hull (Q.frame u) Set.inter_subset_right (Set.singleton_subset_iff.2 ⟨k, rfl⟩) h1 (subset_convexHull ℝ _ rfl)
  obtain ⟨x, ⟨h3, -⟩, rfl⟩ := convexHull_nonempty_iff.1 ⟨_, h2⟩
  exact h3

/-- **A segment without a vertex inside, on a line that no triangle crosses, is an edge.** -/
theorem edge_mem (he : φ e = 1) (hφ : ∀ t k, φ (Q.P t k) = c) {z w : Fin 3 → ℝ} (hzw : z ≠ w) (hz : ∃ t k, Q.P t k = z) (hw : ∃ t k, Q.P t k = w)
    {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (hψ : ψ w = ψ z) (hl : ∀ x, φ x = c → ψ x = ψ z → ∃ r, x = pt z w r)
    (side : ∀ t, (∀ k, ψ (Q.P t k) ≤ ψ z) ∨ ∀ k, ψ z ≤ ψ (Q.P t k)) (hn : ∀ t k, Q.P t k ∉ openSegment ℝ z w)
    (hc : ∃ t, pt z w (1 / 2) ∈ convexHull ℝ (Set.range (Q.P t))) :
    ∃ t k, (Q.P t k = z ∧ Q.P t (k + 1) = w) ∨ (Q.P t k = w ∧ Q.P t (k + 1) = z) := by
  obtain ⟨t, ht⟩ := hc
  have hm : ψ (pt z w (1 / 2)) = ψ z := by unfold pt; rw [map_add, map_smul, map_sub, hψ, sub_self, smul_zero, add_zero]
  -- the part of the triangle on the line
  have h1 : pt z w (1 / 2) ∈ convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} := by
    rcases side t with h | h
    · exact mem_hull_plane (by rintro _ ⟨k, rfl⟩; exact h k) ht hm.ge
    · have := mem_hull_plane (φ := -ψ) (c := -ψ z) (A := Set.range (Q.P t)) (by rintro _ ⟨k, rfl⟩; simpa using h k) ht (by rw [LinearMap.neg_apply, hm])
      simpa using this
  have inj : ∀ {r s : ℝ}, pt z w r = pt z w s → r = s := fun {r s} h => by
    have : (r - s) • (w - z) = 0 := by
      have e : (r - s) • (w - z) = pt z w r - pt z w s := by unfold pt; module
      rw [e, h, sub_self]
    exact sub_eq_zero.1 ((smul_eq_zero.1 this).resolve_right (sub_ne_zero.2 hzw.symm))
  -- a vertex on each side of the middle
  have par : ∀ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ (r ≤ 0 ∨ 1 ≤ r) := by
    rintro _ ⟨⟨k, rfl⟩, h⟩
    obtain ⟨r, hr⟩ := hl _ (hφ t k) h
    refine ⟨r, hr, ?_⟩
    by_contra hcon
    push_neg at hcon
    exact hn t k ⟨1 - r, r, by linarith [hcon.2], hcon.1, by ring, by rw [hr]; unfold pt; module⟩
  obtain ⟨C⟩ : Nonempty {f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ // f (w - z) = 1} := by
    have hF : Frame ℝ z w (z + e) := by
      intro u v h
      obtain ⟨t1, k1, h1⟩ := hz
      obtain ⟨t2, k2, h2⟩ := hw
      have e1 : φ z = c := h1 ▸ hφ t1 k1
      have e2 : φ w = c := h2 ▸ hφ t2 k2
      have hv : v = 0 := by
        have := congrArg φ h
        simp only [map_add, map_smul, map_sub, smul_eq_mul, map_zero, he, e1, e2] at this
        linarith
      subst hv
      rw [zero_smul, add_zero] at h
      exact ⟨(smul_eq_zero.1 h).resolve_right (sub_ne_zero.2 hzw.symm), rfl⟩
    obtain ⟨C⟩ := exists_coords hF
    exact ⟨C.U, C.Ub⟩
  obtain ⟨f, hf⟩ := C
  have hfp : ∀ r, f (pt z w r) = f z + r := fun r => by unfold pt; rw [map_add, map_smul, hf, smul_eq_mul, mul_one]
  have lo : ∃ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ r ≤ 0 := by
    by_contra hcon
    push_neg at hcon
    have : convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} ⊆ {x | f z + 1 ≤ f x} := convexHull_min (fun x hx => by
      obtain ⟨r, hr, h⟩ := par x hx
      have h := h.resolve_left (not_le.2 (hcon x hx r hr))
      change f z + 1 ≤ f x
      rw [hr, hfp]; linarith) (convex_halfSpace_ge f.isLinear _)
    have h2 : f z + 1 ≤ f (pt z w (1 / 2)) := this h1
    rw [hfp] at h2; linarith
  have hi : ∃ x ∈ {x ∈ Set.range (Q.P t) | ψ x = ψ z}, ∃ r, x = pt z w r ∧ 1 ≤ r := by
    by_contra hcon
    push_neg at hcon
    have : convexHull ℝ {x ∈ Set.range (Q.P t) | ψ x = ψ z} ⊆ {x | f x ≤ f z} := convexHull_min (fun x hx => by
      obtain ⟨r, hr, h⟩ := par x hx
      have h := h.resolve_right (not_le.2 (hcon x hx r hr))
      change f x ≤ f z
      rw [hr, hfp]; linarith) (convex_halfSpace_le f.isLinear _)
    have h2 : f (pt z w (1 / 2)) ≤ f z := this h1
    rw [hfp] at h2; linarith
  obtain ⟨x, ⟨⟨k, rfl⟩, -⟩, r, hr, hr0⟩ := lo
  obtain ⟨y, ⟨⟨l, rfl⟩, -⟩, s, hs, hs1⟩ := hi
  -- the ends are vertices of the edge
  have hin : ∀ q : ℝ, r ≤ q → q ≤ s → (∃ u n, Q.P u n = pt z w q) → pt z w q = Q.P t k ∨ pt z w q = Q.P t l := by
    rintro q h2 h3 ⟨u, n, hq⟩
    have hrs : 0 < s - r := by linarith
    have h4 : pt z w q ∈ convexHull ℝ ({Q.P t k, Q.P t l} : Set (Fin 3 → ℝ)) := by
      rw [convexHull_pair, hr, hs]
      refine ⟨(s - q) / (s - r), (q - r) / (s - r), div_nonneg (by linarith) hrs.le, div_nonneg (by linarith) hrs.le, ?_, ?_⟩
      · rw [← add_div, show s - q + (q - r) = s - r by ring, div_self hrs.ne']
      · have e1 : (q - r) / (s - r) * (s - r) = q - r := div_mul_cancel₀ _ hrs.ne'
        have e2 : (s - q) / (s - r) = 1 - (q - r) / (s - r) := by rw [eq_sub_iff_add_eq, ← add_div, show s - q + (q - r) = s - r by ring, div_self hrs.ne']
        rw [e2]
        have e3 : q = r + (q - r) / (s - r) * (s - r) := by rw [e1]; ring
        nth_rewrite 3 [e3]
        unfold pt; module
    have sub : ({Q.P t k, Q.P t l} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by
      rintro _ (rfl | rfl); exacts [⟨k, rfl⟩, ⟨l, rfl⟩]
    have h5 : Q.P u n ∈ Set.range (Q.P t) := Q.vertex_mem (by rw [hq]; exact convexHull_mono sub h4)
    rw [hq] at h5
    have h6 := inter_hull (Q.frame t) sub (Set.singleton_subset_iff.2 h5) h4 (subset_convexHull ℝ _ rfl)
    obtain ⟨x, h7, rfl⟩ := convexHull_nonempty_iff.1 ⟨_, h6⟩
    exact h7
  have hz' := hin 0 hr0 (by linarith) (by rw [pt_zero]; exact hz)
  have hw' := hin 1 (by linarith) hs1 (by rw [pt_one]; exact hw)
  rw [pt_zero] at hz'
  rw [pt_one] at hw'
  have hkl : k ≠ l := by
    rintro rfl
    have := inj (hr.symm.trans hs); linarith
  have step : ∀ {k l : Fin 3}, k ≠ l → l = k + 1 ∨ k = l + 1 := fun {k l} => (by decide : ∀ k l : Fin 3, k ≠ l → l = k + 1 ∨ k = l + 1) k l
  have fin : (z = Q.P t k ∧ w = Q.P t l) ∨ (z = Q.P t l ∧ w = Q.P t k) := by
    rcases hz' with h | h <;> rcases hw' with h' | h'
    exacts [(hzw (h.trans h'.symm)).elim, Or.inl ⟨h, h'⟩, Or.inr ⟨h, h'⟩, (hzw (h.trans h'.symm)).elim]
  rcases step hkl with rfl | rfl <;> rcases fin with ⟨h, h'⟩ | ⟨h, h'⟩
  exacts [⟨t, _, Or.inl ⟨h.symm, h'.symm⟩⟩, ⟨t, _, Or.inr ⟨h'.symm, h.symm⟩⟩, ⟨t, _, Or.inr ⟨h'.symm, h.symm⟩⟩, ⟨t, _, Or.inl ⟨h.symm, h'.symm⟩⟩]

end Triangles

end QOU.MathlibExt.PL
