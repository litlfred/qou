/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Cross

set_option autoImplicit false

/-!
# Skein triples in space

Three links that agree outside of one crossing. At the crossing the first one has the segments
`[a, b]`, `[c, d]`; the second one goes from `a` to `b` through a point `m` on the other side of
`[c, d]`; the third one has the segments `[a, d]`, `[c, b]`, which follow the directions. All other edges
meet the convex hull of `a, b, c, d, m` only in the four ends (`SkeinAt`, `SkeinTriple`).

The crossing can be made shorter: move one of its ends along its strand towards the crossing point, and
give the piece left behind to the rest (`SkeinAt.shrink_a`, …). The three links keep their types, and
the first one only gets a new vertex on one of its edges.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-- **Three links that differ at one crossing**, with the places of the crossing points. -/
structure SkeinAt (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b c d m : Fin 3 → ℝ) (μ κ ν : ℝ)
    (P N O : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop where
  cross : Crossing a b c d m μ κ ν
  /-- The rest of the links meets the crossing only in its four ends. -/
  clean : ∀ e ∈ S, ∀ z ∈ convexHull ℝ {a, b, c, d, m}, z ∈ segment ℝ e.1 e.2 →
    z = a ∨ z = b ∨ z = c ∨ z = d
  /-- The strand from `a` to `b` passes straight. -/
  pass : P.dedges = insert (a, b) (insert (c, d) S)
  /-- It passes on the other side. -/
  other : N.dedges = insert (a, m) (insert (m, b) (insert (c, d) S))
  /-- The smoothing. -/
  smooth : O.dedges = insert (a, d) (insert (c, b) S)

/-- **A skein triple**: three links that agree outside of one crossing, which is positive in the first,
negative in the second and smoothed in the third. -/
def SkeinTriple (P N O : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  ∃ S a b c d m μ κ ν, SkeinAt S a b c d m μ κ ν P N O

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c d m z u v w : Fin 3 → ℝ} {μ κ ν τ : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)}

lemma pt_inj' {x y : Fin 3 → ℝ} (hxy : x ≠ y) {s t : ℝ} (e : pt x y s = pt x y t) : s = t := by
  have h1 : (s - t) • (y - x) = 0 := by rw [← sub_eq_zero.2 e]; unfold pt; module
  exact sub_eq_zero.1 ((eq_zero_or_eq_zero_of_smul_eq_zero h1).resolve_right (sub_ne_zero.2 hxy.symm))

lemma segment_infinite {x y : Fin 3 → ℝ} (hxy : x ≠ y) : (segment ℝ x y).Infinite :=
  infinite_of_injOn_mapsTo (f := pt x y) (s := Icc (0 : ℝ) 1)
    (fun _ _ _ _ e => pt_inj' hxy e) (fun _ ht => pt_mem ht.1 ht.2) (Icc_infinite zero_lt_one)

lemma pt_open (h0 : 0 < τ) (h1 : τ < 1) : pt a b τ ∈ openSegment ℝ a b :=
  ⟨1 - τ, τ, by linarith, h0, by ring, by unfold pt; module⟩

/-- A triangle that is seen by two affine functionals is not degenerate. -/
lemma frame_of {f g : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ}
    (h : (f v - f u) * (g w - g u) - (f w - f u) * (g v - g u) ≠ 0) : Frame ℝ u v w := by
  intro s t e
  have el : ∀ (F : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ), s * (F v - F u) + t * (F w - F u) = 0 := fun F => by
    have e1 : F.linear (s • (v - u) + t • (w - u)) = 0 := by rw [e, map_zero]
    have e2 : ∀ x y, F.linear (x - y) = F x - F y := fun x y => by
      have := F.linearMap_vsub x y; simpa using this
    rwa [map_add, map_smul, map_smul, e2, e2, smul_eq_mul, smul_eq_mul] at e1
  have h1 := el f
  have h2 := el g
  constructor
  · refine (mul_eq_zero.1 (?_ : s * _ = 0)).resolve_right h
    linear_combination (g w - g u) * h1 - (f w - f u) * h2
  · refine (mul_eq_zero.1 (?_ : t * _ = 0)).resolve_right h
    linear_combination (f v - f u) * h2 - (g v - g u) * h1

/-! ## Points where a functional is extremal -/

/-- On a triangle, a functional that is `r` at one corner and smaller at the others. -/
lemma tri_top {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : f u < r) (hv : f v = r) (hw : f w < r)
    (hz : z ∈ convexHull ℝ {u, v, w}) : f z ≤ r ∧ (r ≤ f z → z = v) := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  rw [aff_three f _ _ _ h4, hv]
  have e1 := mul_nonneg h1 (sub_pos.2 hu).le
  have e2 := mul_nonneg h3 (sub_pos.2 hw).le
  have e3 : α * f u + β * r + γ * f w = r - (α * (r - f u) + γ * (r - f w)) := by
    linear_combination r * h4
  rw [e3]
  refine ⟨by linarith, fun h => ?_⟩
  have g1 := (mul_eq_zero.1 (le_antisymm (by linarith) e1)).resolve_right (sub_pos.2 hu).ne'
  have g2 := (mul_eq_zero.1 (le_antisymm (by linarith) e2)).resolve_right (sub_pos.2 hw).ne'
  obtain rfl : β = 1 := by linarith
  rw [g1, g2]; module

lemma aff_neg (f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ) (z : Fin 3 → ℝ) : (-f) z = -f z := rfl

/-- On a triangle, a functional that is `r` at one corner and larger at the others. -/
lemma tri_bot {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : f u = r) (hv : r < f v) (hw : r < f w)
    (hz : z ∈ convexHull ℝ {u, v, w}) : r ≤ f z ∧ (f z ≤ r → z = u) := by
  have := tri_top (f := -f) (r := -r) (u := v) (v := u) (w := w) (z := z)
    (by rw [aff_neg]; linarith) (by rw [aff_neg, hu]) (by rw [aff_neg]; linarith)
    (by rwa [insert_comm] at hz)
  rw [aff_neg] at this
  exact ⟨by linarith [this.1], fun h => this.2 (by linarith)⟩

lemma tri_const {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : f u = r) (hv : f v = r) (hw : f w = r)
    (hz : z ∈ convexHull ℝ {u, v, w}) : f z = r := by
  obtain ⟨α, β, γ, h1, h2, h3, h4, rfl⟩ := mem_tri.1 hz
  rw [aff_three f _ _ _ h4, hu, hv, hw]; linear_combination r * h4

lemma seg_ge {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : r ≤ f u) (hv : r ≤ f v)
    (hz : z ∈ segment ℝ u v) : r ≤ f z := by
  obtain ⟨β, h0, h1, rfl⟩ := aff_seg hz
  rw [aff_pt]; nlinarith

lemma seg_le {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : f u ≤ r) (hv : f v ≤ r)
    (hz : z ∈ segment ℝ u v) : f z ≤ r := by
  obtain ⟨β, h0, h1, rfl⟩ := aff_seg hz
  rw [aff_pt]; nlinarith

lemma seg_const {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {r : ℝ} (hu : f u = r) (hv : f v = r)
    (hz : z ∈ segment ℝ u v) : f z = r :=
  le_antisymm (seg_le hu.le hv.le hz) (seg_ge hu.ge hv.ge hz)

/-- A functional that is smallest at `p` finds `p` in a convex hull. -/
lemma hull_bot {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {p : Fin 3 → ℝ} {T : Set (Fin 3 → ℝ)}
    (hT : ∀ t ∈ T, f p < f t) (hz : z ∈ convexHull ℝ (insert p T)) (hle : f z ≤ f p) : z = p := by
  have hc : Convex ℝ {t | f p < f t} := by
    intro x hx y hy s t hs ht hst
    simp only [mem_setOf_eq] at hx hy ⊢
    obtain rfl : s = 1 - t := by linarith
    have e : (1 - t) • x + t • y = pt x y t := by unfold pt; module
    rw [e, aff_pt]
    rcases ht.eq_or_lt with rfl | ht
    · linarith
    · nlinarith [mul_pos ht (sub_pos.2 hy), mul_nonneg hs (sub_pos.2 hx).le]
  rcases T.eq_empty_or_nonempty with rfl | h0
  · simpa using hz
  rw [convexHull_insert h0, mem_convexJoin] at hz
  obtain ⟨_, rfl, k, hk, hz⟩ := hz
  have hk' : f _ < f k := convexHull_min hT hc hk
  obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz
  rw [aff_pt] at hle
  rcases b0.eq_or_lt with rfl | b0
  · exact pt_zero
  · nlinarith [mul_pos b0 (sub_pos.2 hk')]

/-- A functional that is largest at `p` finds `p` in a convex hull. -/
lemma hull_top {f : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} {p : Fin 3 → ℝ} {T : Set (Fin 3 → ℝ)}
    (hT : ∀ t ∈ T, f t < f p) (hz : z ∈ convexHull ℝ (insert p T)) (hle : f p ≤ f z) : z = p :=
  hull_bot (f := -f) (fun t ht => by rw [aff_neg, aff_neg]; linarith [hT t ht]) hz
    (by rw [aff_neg, aff_neg]; linarith)

/-! ## Hulls of the corners -/

lemma hull_five {T : Set (Fin 3 → ℝ)} (hu : u ∈ convexHull ℝ T) (hv : v ∈ convexHull ℝ T)
    (hw : w ∈ convexHull ℝ T) (hz : z ∈ convexHull ℝ {u, v, w}) : z ∈ convexHull ℝ T :=
  convexHull_min (by rintro x (rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ T) hz

lemma c5a : a ∈ convexHull ℝ ({a, b, c, d, m} : Set (Fin 3 → ℝ)) := subset_convexHull ℝ _ (by simp)
lemma c5b : b ∈ convexHull ℝ ({a, b, c, d, m} : Set (Fin 3 → ℝ)) := subset_convexHull ℝ _ (by simp)
lemma c5c : c ∈ convexHull ℝ ({a, b, c, d, m} : Set (Fin 3 → ℝ)) := subset_convexHull ℝ _ (by simp)
lemma c5d : d ∈ convexHull ℝ ({a, b, c, d, m} : Set (Fin 3 → ℝ)) := subset_convexHull ℝ _ (by simp)
lemma c5m : m ∈ convexHull ℝ ({a, b, c, d, m} : Set (Fin 3 → ℝ)) := subset_convexHull ℝ _ (by simp)

lemma c5seg {T : Set (Fin 3 → ℝ)} (hu : u ∈ convexHull ℝ T) (hv : v ∈ convexHull ℝ T)
    (h0 : 0 ≤ τ) (h1 : τ ≤ 1) : pt u v τ ∈ convexHull ℝ T :=
  (convex_convexHull ℝ T).segment_subset hu hv (pt_mem h0 h1)

lemma five_sub {T : Set (Fin 3 → ℝ)} {a b c d m : Fin 3 → ℝ} (ha : a ∈ convexHull ℝ T)
    (hb : b ∈ convexHull ℝ T) (hc : c ∈ convexHull ℝ T) (hd : d ∈ convexHull ℝ T)
    (hm : m ∈ convexHull ℝ T) : convexHull ℝ {a, b, c, d, m} ⊆ convexHull ℝ T :=
  convexHull_min (by rintro x (rfl | rfl | rfl | rfl | rfl) <;> assumption) (convex_convexHull ℝ T)

/-! ## Where the triangles of the moves meet the other strands -/

namespace Chart

variable {X Y Z : (Fin 3 → ℝ) →ᵃ[ℝ] ℝ} (C : Chart X Y Z a b c d m μ κ ν) (h : Crossing a b c d m μ κ ν)
include C h


/-- In the plane of `a, b` parallel to `c, d`. -/
lemma low_cd (hu : Z u = 0) (hv : Z v = 0) (hw : Z w = 0) (hz : z ∈ convexHull ℝ {u, v, w})
    (hz' : z ∈ segment ℝ c d) : False := by
  have h1 := tri_const hu hv hw hz
  have h2 := seg_const C.Zc C.Zd hz'
  linarith [h.ν0]

/-- In the plane of `c, d` parallel to `a, b`. -/
lemma high_ab (hu : Z u = ν) (hv : Z v = ν) (hw : Z w = ν) (hz : z ∈ convexHull ℝ {u, v, w})
    (hz' : z ∈ segment ℝ a b) : False := by
  have h1 := tri_const hu hv hw hz
  have h2 := seg_const C.Za C.Zb hz'
  linarith [h.ν0]

end Chart

namespace SkeinAt

variable (h : SkeinAt S a b c d m μ κ ν P N O)
include h

/-- An obstacle inside the crossing meets the rest only in the four ends. -/
lemma clean_tri (hu : u ∈ convexHull ℝ {a, b, c, d, m}) (hv : v ∈ convexHull ℝ {a, b, c, d, m})
    (hw : w ∈ convexHull ℝ {a, b, c, d, m})
    (H : ∀ z ∈ convexHull ℝ {u, v, w}, (z = a ∨ z = b ∨ z = c ∨ z = d) → z = u ∨ z = v) :
    Clean u v w S := fun e he z hz hz' =>
  H z hz (h.clean e he z (hull_five hu hv hw hz) hz')

/-- **The crossing gets shorter at `a`.** -/
theorem shrink_a (h0 : 0 < τ) (h1 : τ < μ) :
    ∃ P' N' O', SkeinAt (insert (a, pt a b τ) S) (pt a b τ) b c d m ((μ - τ) / (1 - τ)) κ ν P' N' O' ∧
      IsDelta P P' a b (pt a b τ) ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  have hC := h.cross
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have t1 : 0 < 1 - τ := by linarith
  obtain ⟨a', ha'⟩ : ∃ a', a' = pt a b τ := ⟨_, rfl⟩
  have Xa' : X a' = τ - μ := by rw [ha', aff_pt, C.Xa, C.Xb]; ring
  have Ya' : Y a' = 0 := by rw [ha', aff_pt, C.Ya, C.Yb]; ring
  have Za' : Z a' = 0 := by rw [ha', aff_pt, C.Za, C.Zb]; ring
  have k' : a' ∈ convexHull ℝ {a, b, c, d, m} := ha' ▸ c5seg c5a c5b h0.le (by linarith)
  have xa : X a < 0 := by rw [C.Xa]; linarith
  have xa' : X a' < 0 := by rw [Xa']; linarith
  have xb : 0 < X b := by rw [C.Xb]; linarith
  -- the first link: a new vertex on `[a, b]`
  have hclP : Clean a b a' (insert (c, d) S) :=
    Clean.insert (fun z hz hz' => (C.low_cd hC C.Za C.Zb Za' hz hz').elim)
      (h.clean_tri c5a c5b k' fun z hz hz' => by
        have e := tri_const C.Za C.Zb Za' hz
        rcases hz' with rfl | rfl | rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
        · rw [C.Zc] at e; linarith
        · rw [C.Zd] at e; linarith)
  obtain ⟨P', dP, eP⟩ := exists_insert h.pass (Or.inr (ha' ▸ pt_open h0 (by linarith))) hclP
  -- the second link
  have hclN : Clean a m a' (insert (m, b) (insert (c, d) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5a c5m k' fun z hz hz' => ?_)) <;> have T := tri_top xa C.Xm xa' hz
    · exact Or.inr (T.2 (seg_ge C.Xm.ge xb.le hz'))
    · exact Or.inr (T.2 (seg_const C.Xc C.Xd hz').ge)
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact absurd T.1 (not_le.2 xb)
      · exact Or.inr (T.2 C.Xc.ge)
      · exact Or.inr (T.2 C.Xd.ge)
  obtain ⟨N', dN, eN⟩ := exists_insert h.other (Or.inl (frame_of (f := X) (g := Z) (by
    rw [C.Xa, C.Za, C.Xm, C.Zm, Xa', Za']; intro e; linarith))) hclN
  -- the third link
  have hclO : Clean a d a' (insert (c, b) S) := by
    refine Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5a c5d k' fun z hz hz' => ?_) <;> have T := tri_top xa C.Xd xa' hz
    · exact Or.inr (T.2 (seg_ge C.Xc.ge xb.le hz'))
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact absurd T.1 (not_le.2 xb)
      · exact Or.inr (T.2 C.Xc.ge)
      · exact Or.inr rfl
  obtain ⟨O', dO, eO⟩ := exists_insert h.smooth (Or.inl (frame_of (f := X) (g := Y) (by
    rw [C.Xa, C.Ya, C.Xd, C.Yd, Xa', Ya']; intro e; nlinarith [mul_pos h0 (sub_pos.2 κ1)]))) hclO
  rw [← ha']
  refine ⟨P', N', O', ⟨⟨?_, div_pos (by linarith) t1, ?_, κ0, κ1, ν0, ν1, ?_⟩, ?_, ?_, ?_, ?_⟩, dP,
    dN.deltaEquiv, dO.deltaEquiv⟩
  · have : det₃ (b - a') (d - c) (a' - c) = (1 - τ) * det₃ (b - a) (d - c) (a - c) := by
      rw [ha']; simp only [det₃, pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact mul_pos t1 hpos
  · rw [div_lt_one t1]; linarith
  · rw [heq, ha', ← pt_right (by linarith)]
  · have low : ∀ z ∈ convexHull ℝ {a', b, c, d, m}, X z ≤ X a' → z = a' := fun z hz =>
      hull_bot (f := X) (by
        rintro t (rfl | rfl | rfl | rfl)
        · linarith
        · rw [C.Xc]; exact xa'
        · rw [C.Xd]; exact xa'
        · rw [C.Xm]; exact xa') hz
    have xx : X a ≤ X a' := by rw [C.Xa, Xa']; linarith
    rintro e (rfl | he) z hz hz'
    · exact Or.inl (low z hz (seg_le xx le_rfl hz'))
    · rcases h.clean e he z (five_sub k' c5b c5c c5d c5m hz) hz' with rfl | h' | h' | h'
      · exact Or.inl (low z hz xx)
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr (Or.inl h'))
      · exact Or.inr (Or.inr (Or.inr h'))
  · rw [eP]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eN]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eO]; ext e; simp only [mem_insert_iff]; tauto

/-- **The crossing gets shorter at `b`.** -/
theorem shrink_b (h0 : μ < τ) (h1 : τ < 1) :
    ∃ P' N' O', SkeinAt (insert (pt a b τ, b) S) a (pt a b τ) c d m (μ / τ) κ ν P' N' O' ∧
      IsDelta P P' a b (pt a b τ) ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  have hC := h.cross
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have t1 : 0 < τ := by linarith
  obtain ⟨b', hb'⟩ : ∃ b', b' = pt a b τ := ⟨_, rfl⟩
  have Xb' : X b' = τ - μ := by rw [hb', aff_pt, C.Xa, C.Xb]; ring
  have Yb' : Y b' = 0 := by rw [hb', aff_pt, C.Ya, C.Yb]; ring
  have Zb' : Z b' = 0 := by rw [hb', aff_pt, C.Za, C.Zb]; ring
  have k' : b' ∈ convexHull ℝ {a, b, c, d, m} := hb' ▸ c5seg c5a c5b t1.le h1.le
  have xa : X a < 0 := by rw [C.Xa]; linarith
  have xb' : 0 < X b' := by rw [Xb']; linarith
  have xb : 0 < X b := by rw [C.Xb]; linarith
  have hclP : Clean a b b' (insert (c, d) S) :=
    Clean.insert (fun z hz hz' => (C.low_cd hC C.Za C.Zb Zb' hz hz').elim)
      (h.clean_tri c5a c5b k' fun z hz hz' => by
        have e := tri_const C.Za C.Zb Zb' hz
        rcases hz' with rfl | rfl | rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
        · rw [C.Zc] at e; linarith
        · rw [C.Zd] at e; linarith)
  obtain ⟨P', dP, eP⟩ := exists_insert h.pass (Or.inr (hb' ▸ pt_open t1 h1)) hclP
  have hclN : Clean m b b' (insert (a, m) (insert (c, d) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5m c5b k' fun z hz hz' => ?_)) <;> have T := tri_bot C.Xm xb xb' hz
    · exact Or.inl (T.2 (seg_le xa.le C.Xm.le hz'))
    · exact Or.inl (T.2 (seg_const C.Xc C.Xd hz').le)
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact absurd T.1 (not_le.2 xa)
      · exact Or.inr rfl
      · exact Or.inl (T.2 C.Xc.le)
      · exact Or.inl (T.2 C.Xd.le)
  obtain ⟨N', dN, eN⟩ := exists_insert (h.other.trans (insert_comm _ _ _)) (Or.inl (frame_of (f := X)
    (g := Z) (by rw [C.Xb, C.Zb, C.Xm, C.Zm, Xb', Zb']; intro e; linarith))) hclN
  have hclO : Clean c b b' (insert (a, d) S) := by
    refine Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5c c5b k' fun z hz hz' => ?_) <;> have T := tri_bot C.Xc xb xb' hz
    · exact Or.inl (T.2 (seg_le xa.le C.Xd.le hz'))
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact absurd T.1 (not_le.2 xa)
      · exact Or.inr rfl
      · exact Or.inl rfl
      · exact Or.inl (T.2 C.Xd.le)
  obtain ⟨O', dO, eO⟩ := exists_insert (h.smooth.trans (insert_comm _ _ _)) (Or.inl (frame_of (f := X)
    (g := Y) (by
      rw [C.Xc, C.Yc, C.Xb, C.Yb, Xb', Yb']; intro e; nlinarith [mul_pos (sub_pos.2 h1) κ0]))) hclO
  rw [← hb']
  refine ⟨P', N', O', ⟨⟨?_, div_pos μ0 t1, ?_, κ0, κ1, ν0, ν1, ?_⟩, ?_, ?_, ?_, ?_⟩, dP,
    dN.deltaEquiv, dO.deltaEquiv⟩
  · have : det₃ (b' - a) (d - c) (a - c) = τ * det₃ (b - a) (d - c) (a - c) := by
      rw [hb']; simp only [det₃, pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact mul_pos t1 hpos
  · rw [div_lt_one t1]; exact h0
  · rw [heq, hb', ← pt_left t1]
  · have low : ∀ z ∈ convexHull ℝ {a, b', c, d, m}, X b' ≤ X z → z = b' := fun z hz =>
      hull_top (f := X) (T := {a, c, d, m}) (by
        rintro t (rfl | rfl | rfl | rfl)
        · linarith
        · rw [C.Xc]; exact xb'
        · rw [C.Xd]; exact xb'
        · rw [C.Xm]; exact xb') (by rwa [insert_comm] at hz)
    have xx : X b' ≤ X b := by rw [C.Xb, Xb']; linarith
    rintro e (rfl | he) z hz hz'
    · exact Or.inr (Or.inl (low z hz (seg_ge le_rfl xx hz')))
    · rcases h.clean e he z (five_sub c5a k' c5c c5d c5m hz) hz' with h' | rfl | h' | h'
      · exact Or.inl h'
      · exact Or.inr (Or.inl (low z hz xx))
      · exact Or.inr (Or.inr (Or.inl h'))
      · exact Or.inr (Or.inr (Or.inr h'))
  · rw [eP]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eN]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eO]; ext e; simp only [mem_insert_iff]; tauto

/-- **The crossing gets shorter at `c`.** -/
theorem shrink_c (h0 : 0 < τ) (h1 : τ < κ) :
    ∃ P' N' O', SkeinAt (insert (c, pt c d τ) S) a b (pt c d τ) d m μ ((κ - τ) / (1 - τ)) ν P' N' O' ∧
      IsDelta P P' c d (pt c d τ) ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  have hC := h.cross
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have t1 : 0 < 1 - τ := by linarith
  obtain ⟨c', hc'⟩ : ∃ c', c' = pt c d τ := ⟨_, rfl⟩
  have Xc' : X c' = 0 := by rw [hc', aff_pt, C.Xc, C.Xd]; ring
  have Yc' : Y c' = τ - κ := by rw [hc', aff_pt, C.Yc, C.Yd]; ring
  have Zc' : Z c' = ν := by rw [hc', aff_pt, C.Zc, C.Zd]; ring
  have k' : c' ∈ convexHull ℝ {a, b, c, d, m} := hc' ▸ c5seg c5c c5d h0.le (by linarith)
  have yc : Y c < 0 := by rw [C.Yc]; linarith
  have yc' : Y c' < 0 := by rw [Yc']; linarith
  have yd : 0 < Y d := by rw [C.Yd]; linarith
  have xa : X a < 0 := by rw [C.Xa]; linarith
  have xb : 0 < X b := by rw [C.Xb]; linarith
  have base : Clean c d c' S := h.clean_tri c5c c5d k' fun z hz hz' => by
    have e := tri_const C.Zc C.Zd Zc' hz
    rcases hz' with rfl | rfl | rfl | rfl
    · rw [C.Za] at e; linarith
    · rw [C.Zb] at e; linarith
    · exact Or.inl rfl
    · exact Or.inr rfl
  obtain ⟨P', dP, eP⟩ := exists_insert (h.pass.trans (insert_comm _ _ _))
    (Or.inr (hc' ▸ pt_open h0 (by linarith)))
    (Clean.insert (fun z hz hz' => (C.high_ab hC C.Zc C.Zd Zc' hz hz').elim) base)
  have hclN : Clean c d c' (insert (a, m) (insert (m, b) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_) base) <;>
    · have e1 := tri_const C.Xc C.Xd Xc' hz
      have e2 := tri_const C.Zc C.Zd Zc' hz
      exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      rw [aff_pt] at e1 e2
      simp only [C.Xa, C.Xm, C.Za, C.Zm, C.Xb, C.Zb] at e1 e2
      nlinarith
  obtain ⟨N', dN, eN⟩ := exists_insert (S := insert (a, m) (insert (m, b) S)) (h.other.trans (by
    ext e; simp only [mem_insert_iff]; tauto)) (Or.inr (hc' ▸ pt_open h0 (by linarith))) hclN
  have hclO : Clean c b c' (insert (a, d) S) := by
    refine Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5c c5b k' fun z hz hz' => ?_) <;> have T := tri_top yc C.Yb yc' hz
    · exact Or.inr (T.2 (seg_ge C.Ya.ge yd.le hz'))
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inr (T.2 C.Ya.ge)
      · exact Or.inr rfl
      · exact Or.inl rfl
      · exact absurd T.1 (not_le.2 yd)
  obtain ⟨O', dO, eO⟩ := exists_insert (h.smooth.trans (insert_comm _ _ _)) (Or.inl (frame_of (f := X)
    (g := Y) (by
      rw [C.Xc, C.Yc, C.Xb, C.Yb, Xc', Yc']; intro e; nlinarith [mul_pos (sub_pos.2 μ1) h0]))) hclO
  rw [← hc']
  refine ⟨P', N', O', ⟨⟨?_, μ0, μ1, div_pos (by linarith) t1, ?_, ν0, ν1, ?_⟩, ?_, ?_, ?_, ?_⟩, dP,
    dN.deltaEquiv, dO.deltaEquiv⟩
  · have : det₃ (b - a) (d - c') (a - c') = (1 - τ) * det₃ (b - a) (d - c) (a - c) := by
      rw [hc']; simp only [det₃, pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact mul_pos t1 hpos
  · rw [div_lt_one t1]; linarith
  · rw [← heq, hc', ← pt_right (by linarith)]
  · have low : ∀ z ∈ convexHull ℝ {a, b, c', d, m}, Y z ≤ Y c' → z = c' := fun z hz =>
      hull_bot (f := Y) (T := {a, b, d, m}) (by
        rintro t (rfl | rfl | rfl | rfl)
        · rw [C.Ya]; exact yc'
        · rw [C.Yb]; exact yc'
        · linarith
        · rw [C.Ym]; exact yc') (by
          rwa [show ({a, b, c', d, m} : Set (Fin 3 → ℝ)) = insert c' {a, b, d, m} by
            ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hz)
    have xx : Y c ≤ Y c' := by rw [C.Yc, Yc']; linarith
    rintro e (rfl | he) z hz hz'
    · exact Or.inr (Or.inr (Or.inl (low z hz (seg_le xx le_rfl hz'))))
    · rcases h.clean e he z (five_sub c5a c5b k' c5d c5m hz) hz' with h' | h' | rfl | h'
      · exact Or.inl h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr (Or.inl (low z hz xx)))
      · exact Or.inr (Or.inr (Or.inr h'))
  · rw [eP]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eN]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eO]; ext e; simp only [mem_insert_iff]; tauto

/-- **The crossing gets shorter at `d`.** -/
theorem shrink_d (h0 : κ < τ) (h1 : τ < 1) :
    ∃ P' N' O', SkeinAt (insert (pt c d τ, d) S) a b c (pt c d τ) m μ (κ / τ) ν P' N' O' ∧
      IsDelta P P' c d (pt c d τ) ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  obtain ⟨fX, fY, fZ, C, -⟩ := h.cross.exists_chart
  generalize affAt (pt a b μ) fX = X at C
  generalize affAt (pt a b μ) fY = Y at C
  generalize affAt (pt a b μ) fZ = Z at C
  have hC := h.cross
  obtain ⟨hpos, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := id h.cross
  have t1 : 0 < τ := by linarith
  obtain ⟨d', hd'⟩ : ∃ d', d' = pt c d τ := ⟨_, rfl⟩
  have Xd' : X d' = 0 := by rw [hd', aff_pt, C.Xc, C.Xd]; ring
  have Yd' : Y d' = τ - κ := by rw [hd', aff_pt, C.Yc, C.Yd]; ring
  have Zd' : Z d' = ν := by rw [hd', aff_pt, C.Zc, C.Zd]; ring
  have k' : d' ∈ convexHull ℝ {a, b, c, d, m} := hd' ▸ c5seg c5c c5d t1.le h1.le
  have yc : Y c < 0 := by rw [C.Yc]; linarith
  have yd' : 0 < Y d' := by rw [Yd']; linarith
  have yd : 0 < Y d := by rw [C.Yd]; linarith
  have base : Clean c d d' S := h.clean_tri c5c c5d k' fun z hz hz' => by
    have e := tri_const C.Zc C.Zd Zd' hz
    rcases hz' with rfl | rfl | rfl | rfl
    · rw [C.Za] at e; linarith
    · rw [C.Zb] at e; linarith
    · exact Or.inl rfl
    · exact Or.inr rfl
  obtain ⟨P', dP, eP⟩ := exists_insert (h.pass.trans (insert_comm _ _ _))
    (Or.inr (hd' ▸ pt_open t1 h1))
    (Clean.insert (fun z hz hz' => (C.high_ab hC C.Zc C.Zd Zd' hz hz').elim) base)
  have hclN : Clean c d d' (insert (a, m) (insert (m, b) S)) := by
    refine Clean.insert (fun z hz hz' => ?_) (Clean.insert (fun z hz hz' => ?_) base) <;>
    · have e1 := tri_const C.Xc C.Xd Xd' hz
      have e2 := tri_const C.Zc C.Zd Zd' hz
      exfalso
      obtain ⟨β, b0, b1, rfl⟩ := aff_seg hz'
      rw [aff_pt] at e1 e2
      simp only [C.Xa, C.Xm, C.Za, C.Zm, C.Xb, C.Zb] at e1 e2
      nlinarith
  obtain ⟨N', dN, eN⟩ := exists_insert (S := insert (a, m) (insert (m, b) S)) (h.other.trans (by
    ext e; simp only [mem_insert_iff]; tauto)) (Or.inr (hd' ▸ pt_open t1 h1)) hclN
  have hclO : Clean a d d' (insert (c, b) S) := by
    refine Clean.insert (fun z hz hz' => ?_)
      (h.clean_tri c5a c5d k' fun z hz hz' => ?_) <;> have T := tri_bot C.Ya yd yd' hz
    · exact Or.inl (T.2 (seg_le yc.le C.Yb.le hz'))
    · rcases hz' with rfl | rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inl (T.2 C.Yb.le)
      · exact absurd T.1 (not_le.2 yc)
      · exact Or.inr rfl
  obtain ⟨O', dO, eO⟩ := exists_insert h.smooth (Or.inl (frame_of (f := X) (g := Y) (by
      rw [C.Xa, C.Ya, C.Xd, C.Yd, Xd', Yd']; intro e; nlinarith [mul_pos μ0 (sub_pos.2 h1)]))) hclO
  rw [← hd']
  refine ⟨P', N', O', ⟨⟨?_, μ0, μ1, div_pos κ0 t1, ?_, ν0, ν1, ?_⟩, ?_, ?_, ?_, ?_⟩, dP,
    dN.deltaEquiv, dO.deltaEquiv⟩
  · have : det₃ (b - a) (d' - c) (a - c) = τ * det₃ (b - a) (d - c) (a - c) := by
      rw [hd']; simp only [det₃, pt, Pi.add_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]; ring
    rw [this]; exact mul_pos t1 hpos
  · rw [div_lt_one t1]; exact h0
  · rw [← heq, hd', ← pt_left t1]
  · have low : ∀ z ∈ convexHull ℝ {a, b, c, d', m}, Y d' ≤ Y z → z = d' := fun z hz =>
      hull_top (f := Y) (T := {a, b, c, m}) (by
        rintro t (rfl | rfl | rfl | rfl)
        · rw [C.Ya]; exact yd'
        · rw [C.Yb]; exact yd'
        · linarith
        · rw [C.Ym]; exact yd') (by
          rwa [show ({a, b, c, d', m} : Set (Fin 3 → ℝ)) = insert d' {a, b, c, m} by
            ext; simp only [mem_insert_iff, mem_singleton_iff]; tauto] at hz)
    have xx : Y d' ≤ Y d := by rw [C.Yd, Yd']; linarith
    rintro e (rfl | he) z hz hz'
    · exact Or.inr (Or.inr (Or.inr (low z hz (seg_ge le_rfl xx hz'))))
    · rcases h.clean e he z (five_sub c5a c5b c5c k' c5m hz) hz' with h' | h' | h' | rfl
      · exact Or.inl h'
      · exact Or.inr (Or.inl h')
      · exact Or.inr (Or.inr (Or.inl h'))
      · exact Or.inr (Or.inr (Or.inr (low z hz xx)))
  · rw [eP]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eN]; ext e; simp only [mem_insert_iff]; tauto
  · rw [eO]; ext e; simp only [mem_insert_iff]; tauto

/-- **An edge of the rest gets a new vertex**, in all three links. -/
theorem split {u v : Fin 3 → ℝ} (he : (u, v) ∈ S) (h0 : 0 < τ) (h1 : τ < 1) :
    ∃ P' N' O', SkeinAt (insert (u, pt u v τ) (insert (pt u v τ, v) (S \ {(u, v)}))) a b c d m μ κ ν
      P' N' O' ∧ IsDelta P P' u v (pt u v τ) ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have key : ∀ {L : PolygonalLink ℝ (Fin 3 → ℝ)} {R : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))},
      L.dedges = R ∪ S → (∀ e ∈ R, e ≠ (u, v)) →
      ∃ L', IsDelta L L' u v (pt u v τ) ∧
        L'.dedges = R ∪ insert (u, pt u v τ) (insert (pt u v τ, v) (S \ {(u, v)})) := by
    intro L R hL hR
    obtain ⟨L', hd⟩ := exists_isDelta_flat (L := L) (by rw [hL]; exact Or.inr he) (pt_open h0 h1)
    refine ⟨L', hd, ?_⟩
    rw [hd.eq, hL]
    ext e
    simp only [mem_union, mem_diff, mem_insert_iff, mem_singleton_iff]
    constructor
    · tauto
    · rintro (h' | h')
      · exact Or.inl ⟨Or.inl h', hR e h'⟩
      · tauto
  -- the edges of the crossing are not edges of the rest
  have hn : ∀ x y, x ∈ convexHull ℝ {a, b, c, d, m} → y ∈ convexHull ℝ {a, b, c, d, m} → x ≠ y →
      (x, y) ≠ (u, v) := by
    intro x y hx hy hxy e
    rw [← e] at he
    have hsub := fun z hz => h.clean _ he z ((convex_convexHull ℝ _).segment_subset hx hy hz) hz
    exact (segment_infinite hxy) ((Set.toFinite {a, b, c, d}).subset fun z hz => by
      simpa using hsub z hz)
  have nP : ∀ {x y}, (x, y) ∈ P.dedges → x ≠ y := fun h => dedges_ne h
  obtain ⟨P', dP, eP⟩ := key (L := P) (R := {(a, b), (c, d)}) (by rw [h.pass]; ext e; simp; tauto) (by
    rintro e (rfl | rfl)
    · exact hn _ _ c5a c5b (dedges_ne (L := P) (by rw [h.pass]; simp))
    · exact hn _ _ c5c c5d (dedges_ne (L := P) (by rw [h.pass]; simp)))
  obtain ⟨N', dN, eN⟩ := key (L := N) (R := {(a, m), (m, b), (c, d)})
    (by rw [h.other]; ext e; simp; tauto) (by
    rintro e (rfl | rfl | rfl)
    · exact hn _ _ c5a c5m (dedges_ne (L := N) (by rw [h.other]; simp))
    · exact hn _ _ c5m c5b (dedges_ne (L := N) (by rw [h.other]; simp))
    · exact hn _ _ c5c c5d (dedges_ne (L := N) (by rw [h.other]; simp)))
  obtain ⟨O', dO, eO⟩ := key (L := O) (R := {(a, d), (c, b)}) (by rw [h.smooth]; ext e; simp; tauto) (by
    rintro e (rfl | rfl)
    · exact hn _ _ c5a c5d (dedges_ne (L := O) (by rw [h.smooth]; simp))
    · exact hn _ _ c5c c5b (dedges_ne (L := O) (by rw [h.smooth]; simp)))
  refine ⟨P', N', O', ⟨h.cross, ?_, ?_, ?_, ?_⟩, dP, dN.deltaEquiv, dO.deltaEquiv⟩
  · have hp := pt_mem (a := u) (b := v) h0.le h1.le
    rintro e (rfl | rfl | he') z hz hz'
    · exact h.clean _ he z hz ((convex_segment u v).segment_subset (left_mem_segment ℝ _ _) hp hz')
    · exact h.clean _ he z hz ((convex_segment u v).segment_subset hp (right_mem_segment ℝ _ _) hz')
    · exact h.clean _ he'.1 z hz hz'
  · rw [eP]; ext e; simp; tauto
  · rw [eN]; ext e; simp; tauto
  · rw [eO]; ext e; simp; tauto

end SkeinAt

end QOU.MathlibExt.PL
