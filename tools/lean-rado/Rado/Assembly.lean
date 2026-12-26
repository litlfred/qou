/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import Rado.LocTriangulation
import Rado.Fan
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# From a cell structure to a triangulation

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S5 (assembly).

A `CellStructure` on `X` is a finite set of segments (embedded arcs `π σ : [0, 1] → X` that meet
only at their ends, at most one segment between two points) and a finite set of closed cells.
Each cell is a continuous injection `Φ f` of the closed unit disc whose boundary circle, cut into
`m f ≥ 3` equal sectors, runs along segments: sector `i` is the segment `bd f i`, forwards or
backwards. Open cells are disjoint from each other and from the segments, and the closed cells
cover `X`.

`CellStructure.triangulation` cones each cell from its centre `Φ f 0` over its boundary points
`Φ f (exp (2πi i / m))`, with the fan of `MathlibExt.Rado.Fan`. Two cells meeting along a segment
give the same map on it, because on the segment both are the segment's own parametrisation; so
the fans glue (`FiniteTriangulation.ofPieces`).

No axiom, no `sorry`.
-/

namespace MathlibExt.Rado

open Set Metric

/-- The point at angle `θ` on the unit circle. -/
noncomputable def cis (θ : ℝ) : ℂ := Complex.exp (θ * Complex.I)

/-- A segment run forwards (`true`) or backwards (`false`). -/
def orient {S X : Type*} (π : S → ℝ → X) (b : S × Bool) (s : ℝ) : X :=
  if b.2 then π b.1 s else π b.1 (1 - s)

/-- A finite cell structure on `X`: segments and closed cells, as described in the module
docstring. -/
structure CellStructure (X : Type) [TopologicalSpace X] where
  /-- The segments. -/
  S : Type
  /-- The parametrisation of a segment. -/
  π : S → ℝ → X
  cont : ∀ σ, ContinuousOn (π σ) (Icc 0 1)
  injOn : ∀ σ, InjOn (π σ) (Icc 0 1)
  /-- Two segments meet only at their ends. -/
  meet : ∀ σ σ' s s', s ∈ Icc (0 : ℝ) 1 → s' ∈ Icc (0 : ℝ) 1 → π σ s = π σ' s' →
    (σ = σ' ∧ s = s') ∨ ((s = 0 ∨ s = 1) ∧ (s' = 0 ∨ s' = 1))
  /-- At most one segment joins two points. -/
  nomulti : ∀ σ σ', ({π σ 0, π σ 1} : Set X) = {π σ' 0, π σ' 1} → σ = σ'
  /-- The cells. -/
  F : Type
  /-- The number of boundary sectors of a cell. -/
  m : F → ℕ
  three_le : ∀ f, 3 ≤ m f
  /-- The segment along each boundary sector, with its direction. -/
  bd : ∀ f, Fin (m f) → S × Bool
  /-- The closed cell. -/
  Φ : F → ℂ → X
  Φ_cont : ∀ f, ContinuousOn (Φ f) (closedBall 0 1)
  Φ_inj : ∀ f, InjOn (Φ f) (closedBall 0 1)
  Φ_bd : ∀ f (i : Fin (m f)) (s : ℝ), s ∈ Icc (0 : ℝ) 1 →
    Φ f (cis (((i : ℕ) + s) * Fan.α (m f))) = orient π (bd f i) s
  /-- An open cell meets no other closed cell. -/
  open_disj : ∀ f g z w, ‖z‖ < 1 → ‖w‖ ≤ 1 → Φ f z = Φ g w → f = g
  /-- An open cell meets no segment. -/
  open_seg : ∀ f z σ s, ‖z‖ < 1 → s ∈ Icc (0 : ℝ) 1 → Φ f z ≠ π σ s
  /-- The closed cells cover. -/
  cover : ∀ x, ∃ f, ∃ z, ‖z‖ ≤ 1 ∧ Φ f z = x
  /-- The closed cells form a locally finite family. -/
  locFin : LocallyFinite fun f => Φ f '' closedBall 0 1

namespace CellStructure

open scoped Classical

variable {X : Type} [TopologicalSpace X] (C : CellStructure X)

theorem norm_cis (θ : ℝ) : ‖cis θ‖ = 1 := Complex.norm_exp_ofReal_mul_I θ

/-- The vertices of the cone on a cell: the centre and the `m` boundary points. -/
noncomputable def ι (f : C.F) : Option (Fin (C.m f)) → X := fun o =>
  Option.elim o (C.Φ f 0) fun i => C.Φ f (cis (((i : ℕ) : ℝ) * Fan.α (C.m f)))

theorem ι_some_eq (f : C.F) (i : Fin (C.m f)) :
    C.ι f (some i) = orient C.π (C.bd f i) 0 := by
  rw [← C.Φ_bd f i 0 ⟨le_rfl, zero_le_one⟩, add_zero]; rfl

theorem cis_injOn {m : ℕ} (hm : 0 < m) :
    InjOn (fun i : Fin m => cis (((i : ℕ) : ℝ) * Fan.α m)) univ := by
  intro i _ j _ h
  have hm' : (0 : ℝ) < m := by exact_mod_cast hm
  have ha := Fan.α_pos hm
  simp only [cis] at h
  obtain ⟨n, hn⟩ := Complex.exp_eq_exp_iff_exists_int.1 h
  have hn' : ((i : ℕ) : ℝ) * Fan.α m = ((j : ℕ) : ℝ) * Fan.α m + n * (2 * Real.pi) := by
    have := congrArg Complex.im hn
    simpa [Complex.mul_im, mul_comm] using this
  have hαm : Fan.α m * m = 2 * Real.pi := by unfold Fan.α; field_simp
  rw [← hαm] at hn'
  have hij : ((i : ℕ) : ℝ) = (j : ℕ) + n * m := by
    have := mul_right_cancel₀ ha.ne' (show ((i : ℕ) : ℝ) * Fan.α m = ((j : ℕ) + n * m) * Fan.α m
      by linarith)
    exact this
  have hi := i.isLt; have hj := j.isLt
  have hz : (n : ℝ) = 0 := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have : (n : ℝ) ≤ -1 := by
        have h' : n < (0 : ℤ) := by exact_mod_cast h
        exact_mod_cast (show n ≤ (-1 : ℤ) by omega)
      have : ((i : ℕ) : ℝ) < 0 := by
        have hjm : ((j : ℕ) : ℝ) < m := by exact_mod_cast hj
        nlinarith
      exact absurd this (not_lt.2 (by positivity))
    · have : (1 : ℝ) ≤ n := by
        have h' : (0 : ℤ) < n := by exact_mod_cast h
        exact_mod_cast (show (1 : ℤ) ≤ n by omega)
      have : (m : ℝ) ≤ ((i : ℕ) : ℝ) := by
        have : (0 : ℝ) ≤ ((j : ℕ) : ℝ) := by positivity
        nlinarith
      have him : ((i : ℕ) : ℝ) < m := by exact_mod_cast hi
      linarith
  rw [hz, zero_mul, add_zero] at hij
  exact Fin.ext (by exact_mod_cast hij)

theorem ι_injective (f : C.F) : Function.Injective (C.ι f) := by
  have hm : 0 < C.m f := by linarith [C.three_le f]
  have h0 : (0 : ℂ) ∈ closedBall 0 1 := mem_closedBall_self zero_le_one
  have hc : ∀ θ, cis θ ∈ closedBall (0 : ℂ) 1 := fun θ => by
    rw [mem_closedBall, dist_zero_right, norm_cis]
  rintro (_ | i) (_ | j) h
  · rfl
  · have := C.Φ_inj f h0 (hc _) h
    have h1 := norm_cis (((j : ℕ) : ℝ) * Fan.α (C.m f))
    rw [← this, norm_zero] at h1; exact absurd h1 zero_ne_one
  · have := C.Φ_inj f (hc _) h0 h
    have h1 := norm_cis (((i : ℕ) : ℝ) * Fan.α (C.m f))
    rw [this, norm_zero] at h1; exact absurd h1 zero_ne_one
  · exact congrArg some (cis_injOn hm (mem_univ i) (mem_univ j) (C.Φ_inj f (hc _) (hc _) h))

/-! ### The vertex set and the pushforward of fan coordinates -/

/-- All cone vertices. -/
def verts : Set X := ⋃ f, range (C.ι f)

/-- The vertex type of the triangulation. -/
abbrev V : Type := ↥C.verts

theorem ι_mem (f : C.F) (o : Option (Fin (C.m f))) : C.ι f o ∈ C.verts :=
  mem_iUnion.2 ⟨f, o, rfl⟩

/-- The cone vertex as a vertex of the triangulation. -/
noncomputable def ιV (f : C.F) (o : Option (Fin (C.m f))) : C.V := ⟨C.ι f o, C.ι_mem f o⟩

theorem ιV_injective (f : C.F) : Function.Injective (C.ιV f) := fun o o' h =>
  C.ι_injective f (congrArg Subtype.val h)

/-- Fan coordinates of cell `f`, pushed to coordinates on all vertices. -/
noncomputable def push (f : C.F) (y : Option (Fin (C.m f)) → ℝ) : C.V → ℝ := fun v =>
  ∑ o, y o * vertexVec (C.ιV f o) v

theorem vertexVec_apply {α : Type*} [DecidableEq α] (a b : α) :
    vertexVec a b = if b = a then 1 else 0 := by
  simp [vertexVec, Pi.single_apply]

theorem push_ιV (f : C.F) (y : Option (Fin (C.m f)) → ℝ) (o : Option (Fin (C.m f))) :
    C.push f y (C.ιV f o) = y o := by
  unfold push
  rw [Finset.sum_eq_single o]
  · simp [vertexVec_apply]
  · intro o' _ ho'
    rw [vertexVec_apply, if_neg fun h => ho' (C.ιV_injective f h).symm, mul_zero]
  · simp

theorem push_notMem (f : C.F) (y : Option (Fin (C.m f)) → ℝ) (v : C.V)
    (hv : ∀ o, C.ιV f o ≠ v) : C.push f y v = 0 := by
  unfold push
  refine Finset.sum_eq_zero fun o _ => ?_
  rw [vertexVec_apply, if_neg (Ne.symm (hv o)), mul_zero]

theorem push_injective (f : C.F) : Function.Injective (C.push f) := fun y y' h =>
  funext fun o => by rw [← C.push_ιV f y o, ← C.push_ιV f y' o, h]

/-! ### Segment coordinates -/

/-- The barycentric weights of the point `π σ t` of a segment, as a function on points. -/
noncomputable def sk (σ : C.S) (t : ℝ) (x : X) : ℝ :=
  (if x = C.π σ 0 then 1 - t else 0) + (if x = C.π σ 1 then t else 0)

theorem π_zero_ne_one (σ : C.S) : C.π σ 0 ≠ C.π σ 1 := fun h =>
  zero_ne_one (C.injOn σ ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ h)

theorem sk_zero_end (σ : C.S) (t : ℝ) : C.sk σ t (C.π σ 0) = 1 - t := by
  simp [sk, C.π_zero_ne_one σ]

theorem sk_one_end (σ : C.S) (t : ℝ) : C.sk σ t (C.π σ 1) = t := by
  simp [sk, (C.π_zero_ne_one σ).symm]

/-- At an end the weights are those of a single vertex. -/
theorem sk_of_end (σ : C.S) {t : ℝ} (ht : t = 0 ∨ t = 1) (x : X) :
    C.sk σ t x = if x = C.π σ t then 1 else 0 := by
  rcases ht with rfl | rfl
  · by_cases h : x = C.π σ 0
    · subst h; simp [sk, C.π_zero_ne_one σ]
    · by_cases h' : x = C.π σ 1 <;> simp [sk, h, h']
  · by_cases h : x = C.π σ 1
    · subst h; simp [sk, (C.π_zero_ne_one σ).symm]
    · by_cases h' : x = C.π σ 0 <;> simp [sk, h, h']

theorem sk_eq_zero (σ : C.S) (t : ℝ) {x : X} (h0 : x ≠ C.π σ 0) (h1 : x ≠ C.π σ 1) :
    C.sk σ t x = 0 := by simp [sk, h0, h1]

/-- Equal weights at an interior parameter: the same segment and parameter. -/
theorem sk_inj_interior {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1)
    (h : ∀ x ∈ ({C.π σ 0, C.π σ 1} : Set X), C.sk σ t x = C.sk σ' t' x) :
    σ = σ' ∧ t = t' := by
  have hu := h _ (Or.inl rfl)
  have hw := h _ (Or.inr rfl)
  rw [sk_zero_end] at hu
  rw [sk_one_end] at hw
  have hu' : C.π σ 0 ∈ ({C.π σ' 0, C.π σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [C.sk_eq_zero σ' t' hn.1 hn.2] at hu; linarith [ht.2]
  have hw' : C.π σ 1 ∈ ({C.π σ' 0, C.π σ' 1} : Set X) := by
    by_contra hn
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hn
    rw [C.sk_eq_zero σ' t' hn.1 hn.2] at hw; linarith [ht.1]
  have hne := C.π_zero_ne_one σ
  simp only [mem_insert_iff, mem_singleton_iff] at hu' hw'
  have hset : ({C.π σ 0, C.π σ 1} : Set X) = {C.π σ' 0, C.π σ' 1} := by
    rcases hu' with h1 | h1 <;> rcases hw' with h2 | h2
    · exact absurd (h1.trans h2.symm) hne
    · rw [h1, h2]
    · rw [h1, h2, pair_comm]
    · exact absurd (h1.trans h2.symm) hne
  have hσ := C.nomulti σ σ' hset
  subst hσ
  rw [sk_zero_end] at hu
  exact ⟨rfl, by linarith⟩

/-- **Claim B.** Equal weights give the same point. -/
theorem π_eq_of_sk {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (ht' : t' ∈ Icc (0 : ℝ) 1)
    (h : ∀ x ∈ ({C.π σ 0, C.π σ 1, C.π σ' 0, C.π σ' 1} : Set X), C.sk σ t x = C.sk σ' t' x) :
    C.π σ t = C.π σ' t' := by
  by_cases hti : t ∈ Ioo (0 : ℝ) 1
  · obtain ⟨rfl, rfl⟩ := C.sk_inj_interior hti fun x hx => h x (by
      rcases hx with rfl | rfl <;> simp)
    rfl
  by_cases hti' : t' ∈ Ioo (0 : ℝ) 1
  · obtain ⟨rfl, rfl⟩ := C.sk_inj_interior hti' fun x hx => (h x (by
      rcases hx with rfl | rfl <;> simp)).symm
    rfl
  have he : t = 0 ∨ t = 1 := by
    simp only [mem_Ioo, not_and_or, not_lt] at hti
    rcases hti with h1 | h1
    · exact Or.inl (le_antisymm h1 ht.1)
    · exact Or.inr (le_antisymm ht.2 h1)
  have he' : t' = 0 ∨ t' = 1 := by
    simp only [mem_Ioo, not_and_or, not_lt] at hti'
    rcases hti' with h1 | h1
    · exact Or.inl (le_antisymm h1 ht'.1)
    · exact Or.inr (le_antisymm ht'.2 h1)
  have hmem : C.π σ t ∈ ({C.π σ 0, C.π σ 1, C.π σ' 0, C.π σ' 1} : Set X) := by
    rcases he with rfl | rfl <;> simp
  have := h _ hmem
  rw [C.sk_of_end σ he, C.sk_of_end σ' he', if_pos rfl] at this
  by_contra hne
  rw [if_neg hne] at this
  exact one_ne_zero this

/-- **Claim C.** The same point gives equal weights. -/
theorem sk_eq_of_π {σ σ' : C.S} {t t' : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) (ht' : t' ∈ Icc (0 : ℝ) 1)
    (h : C.π σ t = C.π σ' t') (x : X) : C.sk σ t x = C.sk σ' t' x := by
  rcases C.meet σ σ' t t' ht ht' h with ⟨rfl, rfl⟩ | ⟨he, he'⟩
  · rfl
  · rw [C.sk_of_end σ he, C.sk_of_end σ' he', h]

/-! ### Boundary points of a cell (Claim A) -/

theorem cis_succ {m : ℕ} (hm : 0 < m) (i : Fin m) :
    cis (((Fan.succ hm i : ℕ) : ℝ) * Fan.α m) = cis ((((i : ℕ) : ℝ) + 1) * Fan.α m) := by
  have hm' : (m : ℝ) ≠ 0 := by exact_mod_cast hm.ne'
  by_cases h : (i : ℕ) + 1 < m
  · simp [Fan.succ, Nat.mod_eq_of_lt h]
  · have him : (i : ℕ) + 1 = m := by have := i.isLt; omega
    have hs : (Fan.succ hm i : ℕ) = 0 := by simp [Fan.succ, him]
    rw [hs]
    have : (((i : ℕ) : ℝ) + 1) = m := by exact_mod_cast him
    rw [this, Fan.α, mul_div_cancel₀ _ hm']
    simp only [cis, Nat.cast_zero, zero_mul, Complex.ofReal_zero, Complex.exp_zero]
    rw [Complex.ofReal_mul, Complex.ofReal_ofNat]
    exact Complex.exp_two_pi_mul_I.symm

theorem eq_cis_of_arg {z : ℂ} (hz : ‖z‖ = 1) {θ : ℝ}
    (harg : (Complex.arg z : Real.Angle) = (θ : Real.Angle)) : z = cis θ := by
  refine Complex.ext_norm_arg (by rw [hz, norm_cis]) (Complex.arg_coe_angle_eq_iff.1 ?_)
  rw [harg, cis, Complex.arg_exp_mul_I, Real.Angle.coe_toIocMod]

theorem ψ_circle {m : ℕ} (hm : 3 ≤ m) {z : ℂ} (hz : ‖z‖ = 1) {i : Fin m} {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s ≤ 1) (harg : (Complex.arg z : Real.Angle) = ((((i : ℕ) + s) * Fan.α m : ℝ) :
      Real.Angle)) (o : Option (Fin m)) :
    Fan.ψ m z o = (1 - s) * vertexVec (some i) o +
      s * vertexVec (some (Fan.succ (by omega) i)) o := by
  cases o with
  | none => simp [Fan.ψ_none, hz, vertexVec_apply]
  | some v =>
    rw [Fan.ψ_some hm h0 h1 harg, hz, one_mul, vertexVec_apply, vertexVec_apply]
    simp only [Option.some.injEq]
    split_ifs <;> ring

theorem push_comb (f : C.F) (a b : ℝ) (o₁ o₂ : Option (Fin (C.m f))) (v : C.V) :
    C.push f (fun o => a * vertexVec o₁ o + b * vertexVec o₂ o) v =
      a * vertexVec (C.ιV f o₁) v + b * vertexVec (C.ιV f o₂) v := by
  unfold push
  simp only [add_mul, Finset.sum_add_distrib, mul_assoc, ← Finset.mul_sum, vertexVec_apply,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]

/-- **Claim A.** A boundary point of a cell is a point of a segment, and its pushed fan
coordinates are the segment weights. -/
theorem bd_point (f : C.F) {z : ℂ} (hz : ‖z‖ = 1) :
    ∃ σ t, t ∈ Icc (0 : ℝ) 1 ∧ C.Φ f z = C.π σ t ∧ C.π σ 0 ∈ C.verts ∧ C.π σ 1 ∈ C.verts ∧
      ∀ v : C.V, C.push f (Fan.ψ (C.m f) z) v = C.sk σ t v := by
  have hm := C.three_le f
  have hm0 : 0 < C.m f := by omega
  obtain ⟨i, s, hs0, hs1, harg⟩ := Fan.sector_decomp hm0 (Complex.arg z)
  have hzc := eq_cis_of_arg hz harg
  have hψ : Fan.ψ (C.m f) z = fun o => (1 - s) * vertexVec (some i) o +
      s * vertexVec (some (Fan.succ hm0 i)) o := funext (ψ_circle hm hz hs0 hs1.le harg)
  have hι0 : C.ι f (some i) = orient C.π (C.bd f i) 0 := C.ι_some_eq f i
  have hι1 : C.ι f (some (Fan.succ hm0 i)) = orient C.π (C.bd f i) 1 := by
    rw [← C.Φ_bd f i 1 ⟨zero_le_one, le_rfl⟩]
    show C.Φ f (cis _) = _
    rw [cis_succ hm0 i]
  have hΦ : C.Φ f z = orient C.π (C.bd f i) s := by
    rw [hzc]; exact C.Φ_bd f i s ⟨hs0, hs1.le⟩
  generalize C.bd f i = p at hι0 hι1 hΦ
  obtain ⟨σ, b⟩ := p
  have hmem0 := C.ι_mem f (some i)
  have hmem1 := C.ι_mem f (some (Fan.succ hm0 i))
  have hval : ∀ (o : Option (Fin (C.m f))) (v : C.V),
      vertexVec (C.ιV f o) v = if (v : X) = C.ι f o then 1 else 0 := by
    intro o v
    rw [vertexVec_apply]
    exact if_congr Subtype.ext_iff rfl rfl
  cases b with
  | true =>
    simp only [orient, if_true] at hι0 hι1 hΦ
    refine ⟨σ, s, ⟨hs0, hs1.le⟩, hΦ, hι0 ▸ hmem0, hι1 ▸ hmem1, fun v => ?_⟩
    rw [hψ, push_comb, hval, hval, hι0, hι1, sk]
    split_ifs with h1 h2 h3 <;> first
      | ring
      | (exfalso; exact C.π_zero_ne_one σ (by simp_all))
  | false =>
    simp only [orient, Bool.false_eq_true, if_false, sub_zero, sub_self] at hι0 hι1 hΦ
    refine ⟨σ, 1 - s, ⟨by linarith, by linarith⟩, hΦ, hι1 ▸ hmem1, hι0 ▸ hmem0, fun v => ?_⟩
    rw [hψ, push_comb, hval, hval, hι0, hι1, sk]
    split_ifs with h1 h2 h3 <;> first
      | ring
      | (exfalso; exact C.π_zero_ne_one σ (by simp_all))

/-! ### Pushing and pulling simplices -/

theorem vertexVec_nonneg {α : Type*} [DecidableEq α] (a b : α) : 0 ≤ vertexVec a b := by
  rw [vertexVec_apply]; split_ifs <;> norm_num

theorem sum_vertexVec {α : Type*} [Fintype α] [DecidableEq α] (a : α) :
    ∑ b, vertexVec a b = 1 := by
  simp [vertexVec_apply]

/-- Fan coordinates of a fan triangle push to coordinates of its image triangle. -/
theorem push_mem_simplex (f : C.F) {t : Finset (Option (Fin (C.m f)))}
    {y : Option (Fin (C.m f)) → ℝ} (hy : y ∈ simplex t) :
    C.push f y ∈ simplex (t.image (C.ιV f)) := by
  rw [mem_simplex_iff] at hy
  rw [mem_simplex_iff']
  obtain ⟨hnn, hout, hsum⟩ := hy
  refine ⟨fun v => Finset.sum_nonneg fun o _ => mul_nonneg (hnn o) (vertexVec_nonneg _ _),
    fun v hv => Finset.sum_eq_zero fun o _ => ?_, ?_⟩
  · by_cases ho : o ∈ t
    · rw [vertexVec_apply, if_neg fun (h : v = C.ιV f o) => hv (by rw [h]; exact Finset.mem_image_of_mem _ ho),
      mul_zero]
    · rw [hout o ho, zero_mul]
  · rw [Finset.sum_image fun a _ b _ h => C.ιV_injective f h]
    simp_rw [push_ιV]
    rw [← hsum, Finset.sum_subset (Finset.subset_univ t) fun o _ ho => hout o ho]

/-- Coordinates on all vertices, read back on the cone vertices of `f`. -/
noncomputable def pull (f : C.F) (x : C.V → ℝ) : Option (Fin (C.m f)) → ℝ := fun o => x (C.ιV f o)

theorem pull_mem_simplex (f : C.F) {t : Finset (Option (Fin (C.m f)))} {x : C.V → ℝ}
    (hx : x ∈ simplex (t.image (C.ιV f))) : C.pull f x ∈ simplex t := by
  rw [mem_simplex_iff'] at hx
  rw [mem_simplex_iff]
  obtain ⟨hnn, hout, hsum⟩ := hx
  refine ⟨fun o => hnn _, fun o ho => hout _ fun h => ?_, ?_⟩
  · obtain ⟨o', ho', he⟩ := Finset.mem_image.1 h
    exact ho (C.ιV_injective f he ▸ ho')
  · unfold pull
    rw [← Finset.sum_subset (Finset.subset_univ t) fun o _ ho => hout _ fun h => by
      obtain ⟨o', ho', he⟩ := Finset.mem_image.1 h
      exact ho (C.ιV_injective f he ▸ ho'),
      ← Finset.sum_image fun a _ b _ h => C.ιV_injective f h]
    exact hsum

theorem push_pull (f : C.F) {t : Finset (Option (Fin (C.m f)))} {x : C.V → ℝ}
    (hx : x ∈ simplex (t.image (C.ιV f))) : C.push f (C.pull f x) = x := by
  funext v
  by_cases hv : ∃ o, C.ιV f o = v
  · obtain ⟨o, rfl⟩ := hv
    rw [push_ιV]; rfl
  · push_neg at hv
    rw [C.push_notMem f _ v hv]
    rw [mem_simplex_iff'] at hx
    refine (hx.2.1 v fun h => ?_).symm
    obtain ⟨o, -, he⟩ := Finset.mem_image.1 h
    exact hv o he

/-! ### The cones agree where they overlap -/

theorem ι_eq_Φ (g : C.F) (o : Option (Fin (C.m g))) : ∃ w, ‖w‖ ≤ 1 ∧ C.ι g o = C.Φ g w := by
  cases o with
  | none => exact ⟨0, by simp, rfl⟩
  | some i => exact ⟨_, (norm_cis _).le, rfl⟩

theorem interior_case {f g : C.F} {z w : ℂ} (hz : ‖z‖ < 1) (hw : ‖w‖ ≤ 1)
    (h : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w)) : f = g ∧ HEq z w := by
  have hpos : C.push g (Fan.ψ (C.m g) w) (C.ιV f none) ≠ 0 := by
    rw [← h, push_ιV, Fan.ψ_none]; linarith
  obtain ⟨o, ho⟩ : ∃ o, C.ιV g o = C.ιV f none := by
    by_contra hn
    push_neg at hn
    exact hpos (C.push_notMem g _ _ hn)
  obtain ⟨w', hw', he⟩ := C.ι_eq_Φ g o
  have hfg : f = g := C.open_disj f g 0 w' (by simp) hw'
    ((congrArg Subtype.val ho).symm.trans he)
  subst hfg
  have := Fan.ψ_injective (C.three_le f) (C.push_injective f h)
  exact ⟨rfl, heq_of_eq this⟩

/-- Equal pushed coordinates give the same point. -/
theorem Φ_eq_of_push_eq {f g : C.F} {z w : ℂ} (hz : ‖z‖ ≤ 1) (hw : ‖w‖ ≤ 1)
    (h : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w)) : C.Φ f z = C.Φ g w := by
  by_cases hz' : ‖z‖ < 1
  · obtain ⟨rfl, he⟩ := C.interior_case hz' hw h
    rw [eq_of_heq he]
  by_cases hw' : ‖w‖ < 1
  · obtain ⟨rfl, he⟩ := C.interior_case hw' hz h.symm
    rw [eq_of_heq he]
  have hz1 : ‖z‖ = 1 := le_antisymm hz (not_lt.1 hz')
  have hw1 : ‖w‖ = 1 := le_antisymm hw (not_lt.1 hw')
  obtain ⟨σ, t, ht, hΦ, h0, h1, hA⟩ := C.bd_point f hz1
  obtain ⟨σ', t', ht', hΦ', h0', h1', hA'⟩ := C.bd_point g hw1
  rw [hΦ, hΦ']
  refine C.π_eq_of_sk ht ht' fun x hx => ?_
  have hxv : x ∈ C.verts := by
    rcases hx with rfl | rfl | rfl | rfl
    exacts [h0, h1, h0', h1']
  have := congrFun h ⟨x, hxv⟩
  rw [hA, hA'] at this
  exact this

/-- The same point gives equal pushed coordinates. -/
theorem push_eq_of_Φ_eq {f g : C.F} {z w : ℂ} (hz : ‖z‖ ≤ 1) (hw : ‖w‖ ≤ 1)
    (h : C.Φ f z = C.Φ g w) : C.push f (Fan.ψ (C.m f) z) = C.push g (Fan.ψ (C.m g) w) := by
  by_cases hz' : ‖z‖ < 1
  · obtain rfl := C.open_disj f g z w hz' hw h
    rw [C.Φ_inj f (mem_closedBall_zero_iff.2 hz) (mem_closedBall_zero_iff.2 hw) h]
  by_cases hw' : ‖w‖ < 1
  · obtain rfl := C.open_disj g f w z hw' hz h.symm
    rw [C.Φ_inj g (mem_closedBall_zero_iff.2 hz) (mem_closedBall_zero_iff.2 hw) h]
  have hz1 : ‖z‖ = 1 := le_antisymm hz (not_lt.1 hz')
  have hw1 : ‖w‖ = 1 := le_antisymm hw (not_lt.1 hw')
  obtain ⟨σ, t, ht, hΦ, -, -, hA⟩ := C.bd_point f hz1
  obtain ⟨σ', t', ht', hΦ', -, -, hA'⟩ := C.bd_point g hw1
  funext v
  rw [hA, hA']
  exact C.sk_eq_of_π ht ht' (hΦ.symm.trans (h.trans hΦ')) v

/-! ### The triangulation -/

theorem m_pos (f : C.F) : 0 < C.m f := by have := C.three_le f; omega

/-- The triangles: the fan triangles of every cell, carried to the common vertex set. -/
def K : Set (Finset C.V) :=
  ⋃ f, (fun t : Finset (Option (Fin (C.m f))) => t.image (C.ιV f)) '' ↑(Fan.faces (C.m f) (C.m_pos f))

theorem mem_K {s : Finset C.V} :
    s ∈ C.K ↔ ∃ f, ∃ t ∈ Fan.faces (C.m f) (C.m_pos f), t.image (C.ιV f) = s := by
  simp [K]

theorem push_mem_realization (f : C.F) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    C.push f (Fan.ψ (C.m f) z) ∈ realizationS C.K := by
  have h := Fan.ψ_mapsTo (C.three_le f) hz
  simp only [realization, realizationS, mem_iUnion] at h ⊢
  obtain ⟨t, ht, hzt⟩ := h
  exact ⟨_, C.mem_K.2 ⟨f, t, ht, rfl⟩, C.push_mem_simplex f hzt⟩

theorem exists_of_mem_realization {x : C.V → ℝ} (hx : x ∈ realizationS C.K) :
    ∃ f z, ‖z‖ ≤ 1 ∧ C.push f (Fan.ψ (C.m f) z) = x := by
  simp only [realizationS, mem_iUnion] at hx
  obtain ⟨s, hs, hxs⟩ := hx
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  have hp := C.pull_mem_simplex f hxs
  obtain ⟨z, hz, hzx⟩ := Fan.ψ_surj (C.three_le f)
    (show C.pull f x ∈ realization (Fan.faces (C.m f) _) from
      mem_iUnion₂.2 ⟨t, ht, hp⟩)
  exact ⟨f, z, hz, by rw [hzx, C.push_pull f hxs]⟩

variable [Nonempty X]

/-- The map from the realization: on the cone of a cell, the cell map. -/
noncomputable def G (x : C.V → ℝ) : X :=
  if h : ∃ f z, ‖z‖ ≤ 1 ∧ C.push f (Fan.ψ (C.m f) z) = x then
    C.Φ h.choose h.choose_spec.choose
  else Classical.arbitrary X

theorem G_push (f : C.F) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    C.G (C.push f (Fan.ψ (C.m f) z)) = C.Φ f z := by
  have h : ∃ f' z', ‖z'‖ ≤ 1 ∧ C.push f' (Fan.ψ (C.m f') z') = C.push f (Fan.ψ (C.m f) z) :=
    ⟨f, z, hz, rfl⟩
  rw [G, dif_pos h]
  exact C.Φ_eq_of_push_eq h.choose_spec.choose_spec.1 hz h.choose_spec.choose_spec.2

theorem continuousOn_G {s : Finset C.V} (hs : s ∈ C.K) : ContinuousOn C.G (simplex s) := by
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  have h3 := C.three_le f
  have hmem : ∀ x : simplex (t.image (C.ιV f)), C.pull f x ∈ realization (Fan.faces (C.m f) _) :=
    fun x => mem_iUnion₂.2 ⟨t, ht, C.pull_mem_simplex f x.2⟩
  let r : simplex (t.image (C.ιV f)) → closedBall (0 : ℂ) 1 := fun x =>
    (Fan.discHomeo h3).symm ⟨C.pull f x, hmem x⟩
  have hr : Continuous r :=
    (Fan.discHomeo h3).symm.continuous.comp (Continuous.subtype_mk
      ((continuous_pi fun o => continuous_apply _).comp continuous_subtype_val) _)
  have hψ : ∀ x, Fan.ψ (C.m f) (r x : ℂ) = C.pull f x := fun x => by
    rw [← Fan.discHomeo_apply h3, Homeomorph.apply_symm_apply]
  rw [continuousOn_iff_continuous_restrict]
  have heq : (simplex (t.image (C.ιV f))).restrict C.G = fun x => C.Φ f (r x : ℂ) := by
    funext x
    have hrx : ‖(r x : ℂ)‖ ≤ 1 := mem_closedBall_zero_iff.1 (r x).2
    simp only [restrict_apply]
    rw [← C.G_push f hrx, hψ, C.push_pull f x.2]
  rw [heq]
  exact (C.Φ_cont f).comp_continuous (continuous_subtype_val.comp hr) fun x => (r x).2

theorem injOn_G : InjOn C.G (realizationS C.K) := by
  intro x hx x' hx' h
  obtain ⟨f, z, hz, rfl⟩ := C.exists_of_mem_realization hx
  obtain ⟨g, w, hw, rfl⟩ := C.exists_of_mem_realization hx'
  rw [C.G_push f hz, C.G_push g hw] at h
  exact C.push_eq_of_Φ_eq hz hw h

theorem surjOn_G : SurjOn C.G (realizationS C.K) univ := by
  intro y _
  obtain ⟨f, z, hz, rfl⟩ := C.cover y
  exact ⟨_, C.push_mem_realization f hz, C.G_push f hz⟩

theorem card_K {s : Finset C.V} (hs : s ∈ C.K) : s.card = 3 := by
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  rw [Finset.card_image_of_injective _ (C.ιV_injective f)]
  exact (Fan.discTriangulation (C.three_le f)).card_face t ht

theorem cov_K (v : C.V) : ∃ s ∈ C.K, v ∈ s := by
  obtain ⟨f, o, ho⟩ := mem_iUnion.1 v.2
  obtain ⟨t, ht, hot⟩ := (Fan.discTriangulation (C.three_le f)).vertex_mem o
  exact ⟨_, C.mem_K.2 ⟨f, t, ht, rfl⟩,
    Finset.mem_image.2 ⟨o, hot, Subtype.ext ho⟩⟩

/-- The image of a triangle of cell `f` lies in the closed cell `f`. -/
theorem G_image_subset (f : C.F) {t : Finset (Option (Fin (C.m f)))}
    (ht : t ∈ Fan.faces (C.m f) (C.m_pos f)) :
    C.G '' simplex (t.image (C.ιV f)) ⊆ C.Φ f '' closedBall 0 1 := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨z, hz, hzx⟩ := Fan.ψ_surj (C.three_le f)
    (show C.pull f x ∈ realization (Fan.faces (C.m f) _) from
      mem_iUnion₂.2 ⟨t, ht, C.pull_mem_simplex f hx⟩)
  refine ⟨z, mem_closedBall_zero_iff.2 hz, ?_⟩
  rw [← C.G_push f hz, hzx, C.push_pull f hx]

/-- The triangles coming from a finite set of cells form a finite set. -/
theorem finite_K_of (A : Set C.F) (hA : A.Finite) :
    (⋃ f ∈ A, (fun t : Finset (Option (Fin (C.m f))) => t.image (C.ιV f)) ''
      ↑(Fan.faces (C.m f) (C.m_pos f))).Finite :=
  hA.biUnion fun f _ => (Finset.finite_toSet _).image _

/-- Each vertex lies in finitely many triangles. -/
theorem locFin_K (v : C.V) : {s | s ∈ C.K ∧ v ∈ s}.Finite := by
  obtain ⟨U, hU, hUf⟩ := C.locFin v.1
  refine (C.finite_K_of _ hUf).subset ?_
  rintro s ⟨hs, hv⟩
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  obtain ⟨o, -, rfl⟩ := Finset.mem_image.1 hv
  obtain ⟨w, hw, he⟩ := C.ι_eq_Φ f o
  refine mem_iUnion₂.2 ⟨f, ⟨C.ι f o, ⟨w, mem_closedBall_zero_iff.2 hw, he.symm⟩,
    mem_of_mem_nhds hU⟩, t, ht, rfl⟩

/-- The images of the triangles form a locally finite family. -/
theorem locallyFinite_G : LocallyFinite fun s : C.K => C.G '' simplex (s : Finset C.V) := by
  intro y
  obtain ⟨U, hU, hUf⟩ := C.locFin y
  refine ⟨U, hU, ((C.finite_K_of _ hUf).preimage Subtype.val_injective.injOn).subset ?_⟩
  rintro ⟨s, hs⟩ ⟨x, hxs, hxU⟩
  obtain ⟨f, t, ht, rfl⟩ := C.mem_K.1 hs
  exact mem_iUnion₂.2 ⟨f, ⟨x, C.G_image_subset f ht hxs, hxU⟩, t, ht, rfl⟩

/-- **Assembly.** A locally finite cell structure on a Hausdorff space gives a triangulation. -/
noncomputable def toTriangulation [T2Space X] : Triangulation X :=
  Triangulation.ofPieces C.K (fun _ => C.card_K) C.cov_K C.locFin_K C.G
    (fun _ => C.continuousOn_G) C.injOn_G C.surjOn_G C.locallyFinite_G

/-- **Assembly, finite case.** A cell structure with finitely many cells gives a finite
triangulation. -/
noncomputable def triangulation [T2Space X] [Finite C.F] : FiniteTriangulation X :=
  C.toTriangulation.toFinite (by
    show C.K.Finite
    simpa [K] using C.finite_K_of univ finite_univ)

end CellStructure

end MathlibExt.Rado
