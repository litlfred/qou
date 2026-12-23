import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Data.Finset.Sort

/-!
# Moving disjoint boxes by Hamiltonian flows

Two finite families of pairwise disjoint closed boxes in the plane, with the same areas, are carried to
each other by a composition of time-one flows of smooth Hamiltonians with compact support, and the map is
affine on each box (`connected_of_area_eq`).

One box is moved at a time, by a Hamiltonian that is linear (translation) or a product of the coordinates
(squeezing) near the box and zero near all the others. The box with the largest left end can leave the
family to the right. So all boxes can be parked far away, squeezed there to the wanted shape, and brought
back in the opposite order.
-/

open Set Topology
open scoped ContDiff Manifold

noncomputable section

namespace MathlibExt.BoxIsotopy

/-- The Hamiltonian vector field `(∂h/∂y, -∂h/∂x)`. -/
def field (h : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (fderiv ℝ h p (0, 1), -fderiv ℝ h p (1, 0))

/-- The time-one flow of `h` carries `p` to `q`, inside the ball of radius `M`. -/
def Flows (M : ℝ) (h : ℝ × ℝ → ℝ) (p q : ℝ × ℝ) : Prop :=
  ∃ γ : ℝ → ℝ × ℝ, γ 0 = p ∧ γ 1 = q ∧
    ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt γ (field h (γ t)) t ∧ ‖γ t‖ ≤ M

/-- The flows of the Hamiltonians in the list, one after the other, carry `p` to `q`, inside the ball
of radius `M`. -/
def Path (M : ℝ) : List (ℝ × ℝ → ℝ) → ℝ × ℝ → ℝ × ℝ → Prop
  | [], p, q => p = q
  | h :: L, p, q => ∃ r, Flows M h p r ∧ Path M L r q

/-- A smooth function with compact support. -/
def Good (h : ℝ × ℝ → ℝ) : Prop := ContDiff ℝ ∞ h ∧ HasCompactSupport h

theorem Flows.mono {M M' : ℝ} (hM : M ≤ M') {h : ℝ × ℝ → ℝ} {p q : ℝ × ℝ} (H : Flows M h p q) :
    Flows M' h p q := by
  obtain ⟨γ, h0, h1, h2⟩ := H
  exact ⟨γ, h0, h1, fun t ht => ⟨(h2 t ht).1, (h2 t ht).2.trans hM⟩⟩

theorem Path.mono {M M' : ℝ} (hM : M ≤ M') {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (h : Path M L p q) :
    Path M' L p q := by
  induction L generalizing p with
  | nil => exact h
  | cons a L ih => obtain ⟨s, h1, h2⟩ := h; exact ⟨s, h1.mono hM, ih h2⟩

variable {M : ℝ}

theorem Path.append {L L' : List (ℝ × ℝ → ℝ)} {p q r : ℝ × ℝ} (h : Path M L p q)
    (h' : Path M L' q r) : Path M (L ++ L') p r := by
  induction L generalizing p with
  | nil => rw [show p = q from h]; exact h'
  | cons a L ih => obtain ⟨s, h1, h2⟩ := h; exact ⟨s, h1, ih h2⟩

theorem field_neg (h : ℝ × ℝ → ℝ) (p : ℝ × ℝ) : field (fun x => -h x) p = -field h p := by
  simp [field]

theorem Flows.symm {h : ℝ × ℝ → ℝ} {p q : ℝ × ℝ} (H : Flows M h p q) :
    Flows M (fun x => -h x) q p := by
  obtain ⟨γ, h0, h1, h2⟩ := H
  refine ⟨fun t => γ (1 - t), by simpa using h1, by simpa using h0, fun t ht => ?_⟩
  obtain ⟨h3, h4⟩ := h2 (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have := h3.scomp t ((hasDerivAt_id t).const_sub 1)
  refine ⟨?_, h4⟩
  rw [field_neg]
  simpa using this

theorem Path.symm {L : List (ℝ × ℝ → ℝ)} {p q : ℝ × ℝ} (h : Path M L p q) :
    Path M (L.map fun h x => -h x).reverse q p := by
  induction L generalizing p with
  | nil => exact (show p = q from h).symm
  | cons a L ih =>
    obtain ⟨s, h1, h2⟩ := h
    rw [List.map_cons, List.reverse_cons]
    exact (ih h2).append ⟨p, h1.symm, rfl⟩

/-- A box: its lower left corner, its width and its height. -/
@[ext] structure Box where
  x : ℝ
  y : ℝ
  w : ℝ
  h : ℝ

/-- The point of the box with relative coordinates `s, t`. -/
def Box.pt (b : Box) (s t : ℝ) : ℝ × ℝ := (b.x + s * b.w, b.y + t * b.h)

/-- The box as a closed set. -/
def Box.set (b : Box) : Set (ℝ × ℝ) := Icc b.x (b.x + b.w) ×ˢ Icc b.y (b.y + b.h)

theorem Box.pt_mem {b : Box} (hw : 0 ≤ b.w) (hh : 0 ≤ b.h) {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 1)
    (ht : t ∈ Icc (0 : ℝ) 1) : b.pt s t ∈ b.set := by
  simp only [Box.pt, Box.set, mem_prod, mem_Icc]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> nlinarith [hs.1, hs.2, ht.1, ht.2]

variable {ι : Type*}

/-- Finitely many Hamiltonian flows carry each box of the first family to the box of the second family with
the same index, and preserve the relative coordinates. -/
def Conn (b b' : ι → Box) : Prop :=
  ∃ (M : ℝ) (L : List (ℝ × ℝ → ℝ)), (∀ h ∈ L, Good h) ∧
    ∀ i, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, Path M L ((b i).pt s t) ((b' i).pt s t)

theorem Conn.refl (b : ι → Box) : Conn b b := ⟨0, [], by simp, fun _ _ _ _ _ => rfl⟩

theorem Conn.trans {b b' b'' : ι → Box} (h : Conn b b') (h' : Conn b' b'') : Conn b b'' := by
  obtain ⟨M, L, hL, h⟩ := h
  obtain ⟨M', L', hL', h'⟩ := h'
  exact ⟨max M M', L ++ L', fun x hx => (List.mem_append.1 hx).elim (hL x) (hL' x),
    fun i s hs t ht => ((h i s hs t ht).mono (le_max_left _ _)).append
      ((h' i s hs t ht).mono (le_max_right _ _))⟩

theorem Conn.symm {b b' : ι → Box} (h : Conn b b') : Conn b' b := by
  obtain ⟨M, L, hL, h⟩ := h
  refine ⟨M, _, fun x hx => ?_, fun i s hs t ht => (h i s hs t ht).symm⟩
  simp only [List.mem_reverse, List.mem_map] at hx
  obtain ⟨g, hg, rfl⟩ := hx
  exact ⟨(hL g hg).1.neg, by simpa [Function.comp_def] using (hL g hg).2.comp_left (g := fun x : ℝ => -x) neg_zero⟩

/-- A smooth Hamiltonian can be cut off: it is unchanged near the compact set `C` and zero near the closed
set `F`. -/
theorem exists_cutoff {C F : Set (ℝ × ℝ)} (hC : IsCompact C) (hF : IsClosed F) (hd : Disjoint C F)
    {g : ℝ × ℝ → ℝ} (hg : ContDiff ℝ ∞ g) :
    ∃ h, Good h ∧ (∀ p ∈ C, field h p = field g p) ∧ ∀ p ∈ F, field h p = 0 := by
  obtain ⟨K, hK, hCK, hKF⟩ := exists_compact_between hC hF.isOpen_compl hd.subset_compl_right
  obtain ⟨f, hf1, hf0, -⟩ := exists_smooth_one_nhds_of_subset_interior (𝓘(ℝ, ℝ × ℝ)) hC.isClosed hCK
  have hfs : ContDiff ℝ ∞ f := f.contMDiff.contDiff
  have hsupp : HasCompactSupport fun p => f p * g p :=
    HasCompactSupport.intro hK fun p hp => by simp [hf0 p hp]
  refine ⟨fun p => f p * g p, ⟨hfs.mul hg, hsupp⟩, fun p hp => ?_, fun p hp => ?_⟩
  · have : (fun p => f p * g p) =ᶠ[𝓝 p] g := by
      filter_upwards [hf1.filter_mono (nhds_le_nhdsSet hp)] with x hx
      simp [hx]
    simp only [field, this.fderiv_eq]
  · have : (fun p => f p * g p) =ᶠ[𝓝 p] fun _ => 0 := by
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds fun h => hKF h hp] with x hx
      simp [hf0 x hx]
    simp [field, this.fderiv_eq]

theorem isCompact_set (b : Box) : IsCompact b.set := isCompact_Icc.prod isCompact_Icc

/-- **Moving one box.** The box `i` flows inside the box `C`, and the other boxes do not meet `C`. -/
theorem conn_update [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h) (i : ι)
    (c C : Box) (hd : ∀ j ≠ i, Disjoint C.set (b j).set) {g : ℝ × ℝ → ℝ} (hg : ContDiff ℝ ∞ g)
    (H : ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, ∃ γ : ℝ → ℝ × ℝ, γ 0 = (b i).pt s t ∧
      γ 1 = c.pt s t ∧ ∀ r ∈ Icc (0 : ℝ) 1, HasDerivAt γ (field g (γ r)) r ∧ γ r ∈ C.set) :
    Conn b (Function.update b i c) := by
  have hF : IsClosed (⋃ j : {j // j ≠ i}, (b j).set) :=
    isClosed_iUnion_of_finite fun j => (isCompact_set _).isClosed
  obtain ⟨h, hh, h1, h2⟩ := exists_cutoff (isCompact_set C) hF
    (disjoint_iUnion_right.2 fun j => hd j j.2) hg
  obtain ⟨M, hM⟩ := ((isCompact_set C).union (isCompact_iUnion fun j => isCompact_set (b j))).isBounded
    |>.exists_norm_le
  refine ⟨M, [h], by simpa using hh, fun j s hs t ht => ⟨_, ?_, rfl⟩⟩
  by_cases hj : j = i
  · subst hj
    obtain ⟨γ, h0, h1', h3⟩ := H s hs t ht
    exact ⟨γ, h0, by simpa using h1', fun r hr =>
      ⟨by rw [h1 _ (h3 r hr).2]; exact (h3 r hr).1, hM _ (Or.inl (h3 r hr).2)⟩⟩
  · refine ⟨fun _ => (b j).pt s t, rfl, by simp [Function.update_of_ne hj], fun r _ => ?_⟩
    have hp := Box.pt_mem (hb j).1 (hb j).2 hs ht
    rw [h2 _ (mem_iUnion.2 ⟨⟨j, hj⟩, hp⟩)]
    exact ⟨hasDerivAt_const _ _, hM _ (Or.inr (mem_iUnion.2 ⟨j, hp⟩))⟩

theorem field_linear (u v : ℝ) (p : ℝ × ℝ) : field (fun p => u * p.2 - v * p.1) p = (u, v) := by
  have h : HasFDerivAt (fun p : ℝ × ℝ => u * p.2 - v * p.1)
      (u • ContinuousLinearMap.snd ℝ ℝ ℝ - v • ContinuousLinearMap.fst ℝ ℝ ℝ) p :=
    ((hasFDerivAt_snd).const_mul u).sub ((hasFDerivAt_fst).const_mul v)
  simp [field, h.fderiv]

theorem field_mul (m c d : ℝ) (p : ℝ × ℝ) :
    field (fun p => m * ((p.1 - c) * (p.2 - d))) p = (m * (p.1 - c), -(m * (p.2 - d))) := by
  have h : HasFDerivAt (fun p : ℝ × ℝ => m * ((p.1 - c) * (p.2 - d)))
      (m • ((p.1 - c) • ContinuousLinearMap.snd ℝ ℝ ℝ + (p.2 - d) • ContinuousLinearMap.fst ℝ ℝ ℝ)) p :=
    (((hasFDerivAt_fst).sub_const c).mul ((hasFDerivAt_snd).sub_const d)).const_mul m
  simp [field, h.fderiv]

/-- **Translating one box** by `(u, v)` inside the box `C`. -/
theorem conn_translate [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h) (i : ι)
    (u v : ℝ) (C : Box) (hd : ∀ j ≠ i, Disjoint C.set (b j).set)
    (h1 : C.x ≤ (b i).x) (h2 : C.x ≤ (b i).x + u) (h3 : (b i).x + (b i).w ≤ C.x + C.w)
    (h4 : (b i).x + u + (b i).w ≤ C.x + C.w) (h5 : C.y ≤ (b i).y) (h6 : C.y ≤ (b i).y + v)
    (h7 : (b i).y + (b i).h ≤ C.y + C.h) (h8 : (b i).y + v + (b i).h ≤ C.y + C.h) :
    Conn b (Function.update b i ⟨(b i).x + u, (b i).y + v, (b i).w, (b i).h⟩) := by
  refine conn_update hb i _ C hd (g := fun p => u * p.2 - v * p.1) (by fun_prop) fun s hs t ht =>
    ⟨fun r => (((b i).pt s t).1 + r * u, ((b i).pt s t).2 + r * v), ?_, ?_, fun r hr => ⟨?_, ?_⟩⟩
  · simp
  · simp only [Box.pt, one_mul, Prod.mk.injEq]; constructor <;> ring
  · rw [field_linear]
    have h : ∀ a c : ℝ, HasDerivAt (fun r => a + r * c) c r := fun a c => by
      simpa using ((hasDerivAt_id r).mul_const c).const_add a
    exact (h _ u).prodMk (h _ v)
  · obtain ⟨w0, h0⟩ := hb i
    have a1 := mul_nonneg hs.1 w0
    have a2 := mul_le_of_le_one_left w0 hs.2
    have a3 := mul_nonneg ht.1 h0
    have a4 := mul_le_of_le_one_left h0 ht.2
    have key : ∀ a : ℝ, min 0 a ≤ r * a ∧ r * a ≤ max 0 a := fun a => by
      rcases le_total 0 a with ha | ha
      · rw [min_eq_left ha, max_eq_right ha]
        exact ⟨mul_nonneg hr.1 ha, mul_le_of_le_one_left ha hr.2⟩
      · rw [min_eq_right ha, max_eq_left ha]
        exact ⟨by nlinarith [hr.2], mul_nonpos_of_nonneg_of_nonpos hr.1 ha⟩
    obtain ⟨b1, b2⟩ := key u
    obtain ⟨b3, b4⟩ := key v
    simp only [Box.pt, Box.set, mem_prod, mem_Icc]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩
    · rcases min_cases 0 u with h | h <;> linarith
    · rcases max_cases 0 u with h | h <;> linarith
    · rcases min_cases 0 v with h | h <;> linarith
    · rcases max_cases 0 v with h | h <;> linarith

/-- **Squeezing one box** at its lower left corner, inside the box `C` with the same corner. -/
theorem conn_squeeze [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (i : ι)
    {w h : ℝ} (hw : 0 < w) (ha : w * h = (b i).w * (b i).h) (C : Box)
    (hd : ∀ j ≠ i, Disjoint C.set (b j).set) (hx : C.x = (b i).x) (hy : C.y = (b i).y)
    (h1 : (b i).w ≤ C.w) (h2 : w ≤ C.w) (h3 : (b i).h ≤ C.h) (h4 : h ≤ C.h) :
    Conn b (Function.update b i ⟨(b i).x, (b i).y, w, h⟩) := by
  obtain ⟨w0, h0⟩ := hb i
  set m := Real.log (w / (b i).w) with hm
  have em : Real.exp m = w / (b i).w := Real.exp_log (by positivity)
  have em' : Real.exp (-m) = h / (b i).h := by
    rw [Real.exp_neg, em, inv_div, div_eq_div_iff hw.ne' h0.ne']; linarith
  have key : ∀ (a r W z : ℝ), r ∈ Icc (0 : ℝ) 1 → 0 < z → z ≤ W → z * Real.exp a ≤ W →
      z * Real.exp (r * a) ≤ W := by
    intro a r W z hr hz h1 h2
    refine le_trans ?_ (max_le h1 h2)
    rcases le_total 0 a with ha | ha
    · exact le_max_of_le_right (mul_le_mul_of_nonneg_left
        (Real.exp_le_exp.2 (mul_le_of_le_one_left ha hr.2)) hz.le)
    · exact le_max_of_le_left (mul_le_of_le_one_right hz.le
        (Real.exp_le_one_iff.2 (mul_nonpos_of_nonneg_of_nonpos hr.1 ha)))
  refine conn_update (fun i => ⟨(hb i).1.le, (hb i).2.le⟩) i _ C hd
    (g := fun p => m * ((p.1 - (b i).x) * (p.2 - (b i).y))) (by fun_prop) fun s hs t ht =>
    ⟨fun r => ((b i).x + s * (b i).w * Real.exp (r * m), (b i).y + t * (b i).h * Real.exp (r * -m)),
      ?_, ?_, fun r hr => ⟨?_, ?_⟩⟩
  · simp [Box.pt]
  · simp only [Box.pt, one_mul, em, em', Prod.mk.injEq]
    constructor <;> field_simp
  · rw [field_mul]
    have h : ∀ a z c : ℝ, HasDerivAt (fun r => a + z * Real.exp (r * c)) (z * (Real.exp (r * c) * c)) r :=
      fun a z c => by
        simpa using (((hasDerivAt_id r).mul_const c).exp.const_mul z).const_add a
    have h' := HasDerivAt.prodMk (h (b i).x (s * (b i).w) m) (h (b i).y (t * (b i).h) (-m))
    have e : ∀ {f : ℝ → ℝ × ℝ} {u v : ℝ × ℝ}, HasDerivAt f u r → u = v → HasDerivAt f v r :=
      fun h e => e ▸ h
    refine e h' ?_
    simp only [Prod.mk.injEq]
    constructor <;> ring
  · have k1 := key m r C.w _ hr w0 h1 (by rw [em, mul_div_cancel₀ _ w0.ne']; exact h2)
    have k2 := key (-m) r C.h _ hr h0 h3 (by rw [em', mul_div_cancel₀ _ h0.ne']; exact h4)
    have p1 : 0 ≤ (b i).w * Real.exp (r * m) := by positivity
    have p2 : 0 ≤ (b i).h * Real.exp (r * -m) := by positivity
    have q1 := mul_nonneg hs.1 p1
    have q2 := mul_le_of_le_one_left p1 hs.2
    have q3 := mul_nonneg ht.1 p2
    have q4 := mul_le_of_le_one_left p2 ht.2
    simp only [Box.set, mem_prod, mem_Icc, hx, hy, mul_assoc]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith

/-! ### Parking -/

/-- Two boxes are separated by a vertical or a horizontal line. -/
def Sep (b c : Box) : Prop :=
  b.x + b.w < c.x ∨ c.x + c.w < b.x ∨ b.y + b.h < c.y ∨ c.y + c.h < b.y

theorem Sep.disjoint {b c : Box} (h : Sep b c) : Disjoint b.set c.set := by
  rw [Set.disjoint_left]
  rintro ⟨x, y⟩ h1 h2
  simp only [Box.set, mem_prod, mem_Icc] at h1 h2
  rcases h with h | h | h | h <;> linarith [h1.1.1, h1.1.2, h1.2.1, h1.2.2, h2.1.1, h2.1.2, h2.2.1, h2.2.2]

theorem sep_of_disjoint {b c : Box} (hb : 0 ≤ b.w ∧ 0 ≤ b.h) (hc : 0 ≤ c.w ∧ 0 ≤ c.h)
    (h : Disjoint b.set c.set) : Sep b c := by
  by_contra hn
  simp only [Sep, not_or, not_lt] at hn
  obtain ⟨h1, h2, h3, h4⟩ := hn
  have h' := Set.disjoint_left.1 h
  refine @h' (max b.x c.x, max b.y c.y) ?_ ?_ <;>
  · simp only [Box.set, mem_prod, mem_Icc, le_max_left, le_max_right, true_and, max_le_iff]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith [hb.1, hb.2, hc.1, hc.2]

/-- The parking position: the boxes stand in a row, one in each column of width `W`. -/
def park (e : ι → ℕ) (X Y W : ℝ) (b : ι → Box) : ι → Box :=
  fun i => ⟨X + e i * W, Y, (b i).w, (b i).h⟩

theorem column_sep {e : ι → ℕ} (he : Function.Injective e) {i j : ι} (hij : j ≠ i) {X W w w' : ℝ}
    (hw : w < W) (hw' : w' < W) (h0 : 0 ≤ W) :
    X + e i * W + w < X + e j * W ∨ X + e j * W + w' < X + e i * W := by
  rcases lt_or_gt_of_ne (fun h => hij (he h) : e j ≠ e i) with h | h
  · right
    have : ((e j + 1 : ℕ) : ℝ) ≤ e i := by exact_mod_cast h
    push_cast at this; nlinarith
  · left
    have : ((e i + 1 : ℕ) : ℝ) ≤ e j := by exact_mod_cast h
    push_cast at this; nlinarith

/-- **All boxes can be parked.** The box with the largest left end leaves first. -/
theorem conn_park [Finite ι] [DecidableEq ι] {b : ι → Box} (hb : ∀ i, 0 ≤ (b i).w ∧ 0 ≤ (b i).h)
    (hd : Pairwise fun i j => Disjoint (b i).set (b j).set) {e : ι → ℕ} (he : Function.Injective e)
    {X Y W : ℝ} (hX : ∀ i, (b i).x + (b i).w < X) (hY : ∀ i j, Y + (b i).h < (b j).y)
    (hW : ∀ i, (b i).w < W) (hW0 : 0 ≤ W) : Conn b (park e X Y W b) := by
  haveI := Fintype.ofFinite ι
  suffices h : ∀ S : Finset ι, Conn (fun j => if j ∈ S then b j else park e X Y W b j)
      (park e X Y W b) by simpa using h Finset.univ
  intro S
  induction S using Finset.strongInduction with
  | H S ih =>
    rcases S.eq_empty_or_nonempty with rfl | hS
    · simpa using Conn.refl _
    obtain ⟨i, hi, hmax⟩ := S.exists_max_image (fun i => (b i).x) hS
    refine Conn.trans ?_ (ih _ (Finset.erase_ssubset hi))
    set c : ι → Box := fun j => if j ∈ S then b j else park e X Y W b j with hc
    have hci : c i = b i := by simp [hc, hi]
    have hcb : ∀ j, 0 ≤ (c j).w ∧ 0 ≤ (c j).h := fun j => by
      by_cases hj : j ∈ S <;> simp [hc, hj, park, hb]
    have hpos : 0 ≤ (e i : ℝ) * W := by positivity
    obtain ⟨w0, h0⟩ := hb i
    -- to the right, into its own column
    have s1 := conn_translate hcb i (X + e i * W - (b i).x) 0
      ⟨(b i).x, (b i).y, X + e i * W - (b i).x + (b i).w, (b i).h⟩ (fun j hj => by
        by_cases hjS : j ∈ S
        · simp only [hc, hjS, if_true]
          apply Sep.disjoint
          have h1 := hmax j hjS
          rcases sep_of_disjoint (hb i) (hb j) (hd hj.symm) with h | h | h | h
          · linarith
          · exact Or.inr (Or.inl h)
          · exact Or.inr (Or.inr (Or.inl h))
          · exact Or.inr (Or.inr (Or.inr h))
        · simp only [hc, hjS, if_false, park]
          exact Sep.disjoint (Or.inr (Or.inr (Or.inr (hY j i)))))
      (by rw [hci]) (by rw [hci]; simp only; linarith [hX i]) (by rw [hci]; simp only; linarith [hX i])
      (by rw [hci]; simp only; linarith) (by rw [hci]) (by rw [hci]; simp) (by rw [hci])
      (by rw [hci]; simp)
    set c' := Function.update c i ⟨(c i).x + (X + e i * W - (b i).x), (c i).y + 0, (c i).w, (c i).h⟩
      with hc'
    have hci' : c' i = ⟨X + e i * W, (b i).y, (b i).w, (b i).h⟩ := by
      simp [hc', hci]
    have hcb' : ∀ j, 0 ≤ (c' j).w ∧ 0 ≤ (c' j).h := fun j => by
      by_cases hj : j = i
      · subst hj; rw [hci']; exact hb j
      · rw [hc', Function.update_of_ne hj]; exact hcb j
    -- down, inside the column
    have s2 := conn_translate hcb' i 0 (Y - (b i).y)
      ⟨X + e i * W, Y, (b i).w, (b i).y + (b i).h - Y⟩ (fun j hj => by
        rw [hc', Function.update_of_ne hj]
        by_cases hjS : j ∈ S
        · simp only [hc, hjS, if_true]
          exact Sep.disjoint (Or.inr (Or.inl (by simp only; linarith [hX j])))
        · simp only [hc, hjS, if_false, park]
          apply Sep.disjoint
          rcases column_sep he hj (X := X) (hW i) (hW j) hW0 with h | h
          · exact Or.inl h
          · exact Or.inr (Or.inl h))
      (by rw [hci']) (by rw [hci']; simp) (by rw [hci']) (by rw [hci']; simp)
      (by rw [hci']; simp only; linarith [hY i i]) (by rw [hci']; simp)
      (by rw [hci']; simp only; linarith) (by rw [hci']; simp only; linarith [hY i i])
    refine (s1.trans s2).trans (Eq.subst ?_ (Conn.refl _))
    funext j
    by_cases hj : j = i
    · subst hj; rw [hci']; simp [park]
    · rw [Function.update_of_ne hj, hc', Function.update_of_ne hj]
      simp [hc, hj]

/-- **Squeezing in the parking position**, one box after the other. -/
theorem conn_squeeze_park [Finite ι] [DecidableEq ι] {b b' : ι → Box}
    (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (hb' : ∀ i, 0 < (b' i).w ∧ 0 < (b' i).h)
    (ha : ∀ i, (b i).w * (b i).h = (b' i).w * (b' i).h) {e : ι → ℕ} (he : Function.Injective e)
    {X Y W : ℝ} (hW : ∀ i, (b i).w < W) (hW' : ∀ i, (b' i).w < W) (hW0 : 0 ≤ W) :
    Conn (park e X Y W b) (park e X Y W b') := by
  haveI := Fintype.ofFinite ι
  suffices h : ∀ S : Finset ι, Conn (park e X Y W b)
      (fun j => if j ∈ S then park e X Y W b' j else park e X Y W b j) by simpa using h Finset.univ
  intro S
  induction S using Finset.induction_on with
  | empty => simpa using Conn.refl _
  | insert i S hi ih =>
    refine ih.trans ?_
    set c : ι → Box := fun j => if j ∈ S then park e X Y W b' j else park e X Y W b j with hc
    have hci : c i = ⟨X + e i * W, Y, (b i).w, (b i).h⟩ := by simp [hc, hi, park]
    have hcb : ∀ j, 0 < (c j).w ∧ 0 < (c j).h := fun j => by
      by_cases hj : j ∈ S <;> simp [hc, hj, park, hb, hb']
    have s := conn_squeeze hcb i (hb' i).1 (h := (b' i).h) (by rw [hci]; exact (ha i).symm)
      ⟨X + e i * W, Y, max (b i).w (b' i).w, max (b i).h (b' i).h⟩ (fun j hj => by
        apply Sep.disjoint
        have hcj : (c j).x = X + e j * W ∧ (c j).w < W := by
          by_cases hjS : j ∈ S <;> simp [hc, hjS, park, hW, hW']
        rcases column_sep he hj (X := X) (max_lt (hW i) (hW' i)) hcj.2 hW0 with h | h
        · exact Or.inl (by rw [hcj.1]; exact h)
        · exact Or.inr (Or.inl (by rw [hcj.1]; exact h)))
      (by rw [hci]) (by rw [hci]) (by rw [hci]; exact le_max_left _ _) (le_max_right _ _)
      (by rw [hci]; exact le_max_left _ _) (le_max_right _ _)
    refine Eq.subst ?_ s
    funext j
    by_cases hj : j = i
    · subst hj; rw [hci]; simp [park]
    · rw [Function.update_of_ne hj]; simp [hc, hj]

/-- **Disjoint boxes can be moved to disjoint boxes of the same areas** by finitely many flows of smooth
Hamiltonians with compact support, and the map is affine on each box. -/
theorem connected_of_area_eq [Finite ι] {b b' : ι → Box}
    (hb : ∀ i, 0 < (b i).w ∧ 0 < (b i).h) (hb' : ∀ i, 0 < (b' i).w ∧ 0 < (b' i).h)
    (hd : Pairwise fun i j => Disjoint (b i).set (b j).set)
    (hd' : Pairwise fun i j => Disjoint (b' i).set (b' j).set)
    (ha : ∀ i, (b i).w * (b i).h = (b' i).w * (b' i).h) : Conn b b' := by
  classical
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  have he : Function.Injective fun i => (e i : ℕ) := Fin.val_injective.comp e.injective
  have bound : ∀ f : ι → ℝ, ∃ C : ℝ, ∀ i, f i < C := fun f => by
    obtain ⟨C, hC⟩ := (Set.finite_range f).bddAbove
    exact ⟨C + 1, fun i => by linarith [hC ⟨i, rfl⟩]⟩
  obtain ⟨X₁, hX₁⟩ := bound fun i => (b i).x + (b i).w
  obtain ⟨X₂, hX₂⟩ := bound fun i => (b' i).x + (b' i).w
  obtain ⟨W₁, hW₁⟩ := bound fun i => (b i).w
  obtain ⟨W₂, hW₂⟩ := bound fun i => (b' i).w
  obtain ⟨H₁, hH₁⟩ := bound fun i => (b i).h
  obtain ⟨H₂, hH₂⟩ := bound fun i => (b' i).h
  obtain ⟨Y₁, hY₁⟩ := bound fun i => -(b i).y
  obtain ⟨Y₂, hY₂⟩ := bound fun i => -(b' i).y
  set X := max X₁ X₂
  set W := max 0 (max W₁ W₂)
  set Y := min (-Y₁ - H₁) (-Y₂ - H₂)
  have w1 : ∀ i, (b i).w < W := fun i => (hW₁ i).trans_le ((le_max_left _ _).trans (le_max_right _ _))
  have w2 : ∀ i, (b' i).w < W := fun i => (hW₂ i).trans_le ((le_max_right _ _).trans (le_max_right _ _))
  have w0 : 0 ≤ W := le_max_left _ _
  have y1 : Y ≤ -Y₁ - H₁ := min_le_left _ _
  have y2 : Y ≤ -Y₂ - H₂ := min_le_right _ _
  have p1 := conn_park (fun i => ⟨(hb i).1.le, (hb i).2.le⟩) hd he (X := X) (Y := Y)
    (fun i => (hX₁ i).trans_le (le_max_left _ _)) (fun i j => by linarith [hH₁ i, hY₁ j]) w1 w0
  have p2 := conn_park (fun i => ⟨(hb' i).1.le, (hb' i).2.le⟩) hd' he (X := X) (Y := Y)
    (fun i => (hX₂ i).trans_le (le_max_right _ _)) (fun i j => by linarith [hH₂ i, hY₂ j]) w2 w0
  exact (p1.trans (conn_squeeze_park hb hb' ha he w1 w2 w0)).trans p2.symm

end MathlibExt.BoxIsotopy
