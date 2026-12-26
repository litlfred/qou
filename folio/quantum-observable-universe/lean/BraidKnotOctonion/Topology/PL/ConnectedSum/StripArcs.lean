/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.EdgeSystem

set_option autoImplicit false

/-!
# Strands closed by arcs in parallel planes

A closed braid is drawn here with the closing arc of position `q` in its own plane `y = y q`.
Arcs in different planes cannot meet, so the picture is an edge system as soon as each arc is a
simple path in its plane that stays off the strands. Two kinds of arcs are used: the rectangle
`arc₃` (up, across at height `T`, down), and `arc₅`, the same with a corner on each vertical
side that may be pushed outwards.

## What is a DEFINITION here

* `PathInj M w` : the half-open pieces of the plane path `w 0, …, w M` are jointly injective.
* `arcPt y w` : the point `(w.1, y, w.2)` of the plane at depth `y`.
* `arcS`, `arcT` : starts and ends of the pieces of the arcs `a q 0, …, a q M` in the planes
  `y q`.
* `arc₃`, `arc₅` : the two arcs, from `(r, 0)` over the height `T` to `(l, 0)`.

## What is a THEOREM here

* `deltaEquiv_arc₃_arc₅` : closing by `arc₃` or by `arc₅` with midpoints as corners gives
  Δ-equivalent links.
* `edgeSystem_strandsArcs` : strands and arcs that join up and do not meet form an edge system;
  `edgeSystem_stripArcs` is the case of arcs in parallel planes.
* `arc₃_pathInj`, `arc₅_pathInj`, `arc₃_avoid`, `arc₅_avoid` : both arcs are simple and stay off
  the strip `l ≤ x < r`, `z < T` (at `x = l` only the height `0` is excluded).

Scalars: any ordered commutative ring for the arcs and the systems. Only `deltaEquiv_arc₃_arc₅`,
which uses midpoints, is stated over `ℝ`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

section ring

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]

/-- The half-open pieces of the path `w 0, …, w M` are jointly injective. -/
def PathInj (M : ℕ) (w : ℕ → 𝕜 × 𝕜) : Prop :=
  ∀ j < M, ∀ j' < M, ∀ u ∈ Ico (0 : 𝕜) 1, ∀ u' ∈ Ico (0 : 𝕜) 1,
    (1 - u) • w j + u • w (j + 1) = (1 - u') • w j' + u' • w (j' + 1) → j = j' ∧ u = u'

/-- The point `(w.1, y, w.2)`. -/
def arcPt (y : 𝕜) (w : 𝕜 × 𝕜) : Fin 3 → 𝕜 := ![w.1, y, w.2]

/-- The linear functional `x - y`. -/
noncomputable def subYX : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜 :=
  (LinearMap.proj 0 : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜) - (LinearMap.proj 1 : (Fin 3 → 𝕜) →ₗ[𝕜] 𝕜)

@[simp] lemma arcPt_zero (y : 𝕜) (w : 𝕜 × 𝕜) : arcPt y w 0 = w.1 := rfl
@[simp] lemma arcPt_one (y : 𝕜) (w : 𝕜 × 𝕜) : arcPt y w 1 = y := rfl
@[simp] lemma arcPt_two (y : 𝕜) (w : 𝕜 × 𝕜) : arcPt y w 2 = w.2 := rfl

variable {S Q : Type*}

/-- Starts of the pieces of the arcs. -/
def arcS (y : Q → 𝕜) (M : ℕ) (a : Q → ℕ → 𝕜 × 𝕜) (i : Q × Fin M) : Fin 3 → 𝕜 :=
  arcPt (y i.1) (a i.1 i.2)

/-- Ends of the pieces of the arcs. -/
def arcT (y : Q → 𝕜) (M : ℕ) (a : Q → ℕ → 𝕜 × 𝕜) (i : Q × Fin M) : Fin 3 → 𝕜 :=
  arcPt (y i.1) (a i.1 (i.2 + 1))

lemma arcPt_lerp (y : 𝕜) (w w' : 𝕜 × 𝕜) (u : 𝕜) :
    (1 - u) • arcPt y w + u • arcPt y w' = arcPt y ((1 - u) • w + u • w') := by
  ext i; fin_cases i <;> simp [arcPt]; ring

/-- **Strands and arcs that join up and do not meet form an edge system.** The arc of `q` is the
path `w q 0, …, w q M`. -/
theorem edgeSystem_strandsArcs {s t : S → Fin 3 → 𝕜} {M : ℕ} (hM : 0 < M)
    {w : Q → ℕ → Fin 3 → 𝕜}
    (hS : ∀ (i j : S) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 →
      (1 - u) • s i + u • t i = (1 - u') • s j + u' • t j → i = j ∧ u = u')
    (hW : ∀ q q', ∀ j < M, ∀ j' < M, ∀ u ∈ Ico (0 : 𝕜) 1, ∀ u' ∈ Ico (0 : 𝕜) 1,
      (1 - u) • w q j + u • w q (j + 1) = (1 - u') • w q' j' + u' • w q' (j' + 1) →
        q = q' ∧ j = j' ∧ u = u')
    (hA : ∀ i, ∀ u ∈ Ico (0 : 𝕜) 1, ∀ q, ∀ j < M, ∀ u' ∈ Ico (0 : 𝕜) 1,
      (1 - u) • s i + u • t i ≠ (1 - u') • w q j + u' • w q (j + 1))
    (he : ∀ i, (∃ j, s j = t i) ∨ ∃ q, w q 0 = t i)
    (hst : ∀ i, (∃ j, t j = s i) ∨ ∃ q, w q M = s i)
    (ha : ∀ q, ∃ j, s j = w q M) (ha' : ∀ q, ∃ j, t j = w q 0) :
    EdgeSystem 𝕜 (Sum.elim s fun i : Q × Fin M => w i.1 i.2)
      (Sum.elim t fun i : Q × Fin M => w i.1 (i.2 + 1)) := by
  refine ⟨?_, ?_, ?_⟩
  · rintro (i | ⟨q, k⟩) (j | ⟨q', k'⟩) u u' hu hu' h
    · obtain ⟨h1, h2⟩ := hS i j u u' hu hu' h
      exact ⟨congrArg _ h1, h2⟩
    · exact absurd h (hA i u hu q' k' k'.isLt u' hu')
    · exact absurd h.symm (hA j u' hu' q k k.isLt u hu)
    · obtain ⟨rfl, h1, h2⟩ := hW q q' k k.isLt k' k'.isLt u hu u' hu' h
      exact ⟨by rw [Fin.ext h1], h2⟩
  · rintro (i | ⟨q, k⟩)
    · rcases he i with ⟨j, hj⟩ | ⟨q, hq⟩
      · exact ⟨Sum.inl j, hj⟩
      · exact ⟨Sum.inr (q, ⟨0, hM⟩), hq⟩
    · by_cases hk : k.val + 1 < M
      · exact ⟨Sum.inr (q, ⟨k + 1, hk⟩), rfl⟩
      · obtain ⟨j, hj⟩ := ha q
        refine ⟨Sum.inl j, hj.trans ?_⟩
        have : M = k.val + 1 := by have := k.isLt; omega
        exact congrArg (w q) this
  · rintro (i | ⟨q, k⟩)
    · rcases hst i with ⟨j, hj⟩ | ⟨q, hq⟩
      · exact ⟨Sum.inl j, hj⟩
      · refine ⟨Sum.inr (q, ⟨M - 1, by omega⟩), Eq.trans ?_ hq⟩
        show w q (M - 1 + 1) = _
        rw [Nat.sub_add_cancel hM]
    · by_cases hk : k.val = 0
      · obtain ⟨j, hj⟩ := ha' q
        exact ⟨Sum.inl j, hj.trans (congrArg (w q) hk.symm)⟩
      · refine ⟨Sum.inr (q, ⟨k - 1, by have := k.isLt; omega⟩), ?_⟩
        show w q (k.val - 1 + 1) = _
        rw [Nat.sub_add_cancel (by omega)]; rfl

/-- **Strands closed by arcs in different parallel planes form an edge system**, when each arc
is a simple path in its plane that stays off the strands. -/
theorem edgeSystem_stripArcs {s t : S → Fin 3 → 𝕜} {y : Q → 𝕜} {M : ℕ} (hM : 0 < M)
    {a : Q → ℕ → 𝕜 × 𝕜}
    (hS : ∀ (i j : S) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 →
      (1 - u) • s i + u • t i = (1 - u') • s j + u' • t j → i = j ∧ u = u')
    (hy : Function.Injective y) (hP : ∀ q, PathInj M (a q))
    (hA : ∀ i, ∀ u ∈ Ico (0 : 𝕜) 1, ∀ q, ((1 - u) • s i + u • t i) 1 = y q →
      ∀ j < M, ∀ u' ∈ Ico (0 : 𝕜) 1, (1 - u') • a q j + u' • a q (j + 1) ≠
        (((1 - u) • s i + u • t i) 0, ((1 - u) • s i + u • t i) 2))
    (he : ∀ i, (∃ j, s j = t i) ∨ ∃ q, arcPt (y q) (a q 0) = t i)
    (hst : ∀ i, (∃ j, t j = s i) ∨ ∃ q, arcPt (y q) (a q M) = s i)
    (ha : ∀ q, ∃ j, s j = arcPt (y q) (a q M)) (ha' : ∀ q, ∃ j, t j = arcPt (y q) (a q 0)) :
    EdgeSystem 𝕜 (Sum.elim s (arcS y M a)) (Sum.elim t (arcT y M a)) := by
  refine edgeSystem_strandsArcs (w := fun q j => arcPt (y q) (a q j)) hM hS ?_ ?_ he hst ha ha'
  · intro q q' j hj j' hj' u hu u' hu' h
    rw [arcPt_lerp, arcPt_lerp] at h
    have hq : q = q' := hy (congrFun h 1)
    subst hq
    exact ⟨rfl, hP q j hj j' hj' u hu u' hu' (Prod.ext (congrFun h 0) (congrFun h 2))⟩
  · intro i u hu q j hj u' hu' h
    rw [arcPt_lerp] at h
    refine hA i u hu q (by rw [h]; rfl) j hj u' hu' ?_
    rw [h]; rfl

/-! ## The two arcs -/

/-- The rectangle from `(r, 0)` up to height `T`, across, and down to `(l, 0)`. -/
def arc₃ (l r T : 𝕜) : ℕ → 𝕜 × 𝕜
  | 0 => (r, 0)
  | 1 => (r, T)
  | 2 => (l, T)
  | _ => (l, 0)

/-- The arc from `(r, 0)` to `(l, 0)` over the height `T`, with corners `(r + δ, α)` and
`(l - δ', α')`. -/
def arc₅ (l r T δ α δ' α' : 𝕜) : ℕ → 𝕜 × 𝕜
  | 0 => (r, 0)
  | 1 => (r + δ, α)
  | 2 => (r + δ, T)
  | 3 => (l - δ', T)
  | 4 => (l - δ', α')
  | _ => (l, 0)

/-- The conditions under which `arc₅` is simple and stays off the strip. -/
structure ArcOK (l r T δ α δ' α' : 𝕜) : Prop where
  lr : l < r
  δ0 : 0 ≤ δ
  α0 : 0 ≤ α
  αT : α < T
  pos : 0 < δ ∨ 0 < α
  δ0' : 0 ≤ δ'
  α0' : 0 ≤ α'
  αT' : α' < T
  pos' : 0 < δ' ∨ 0 < α'

variable {l r T δ α δ' α' : 𝕜}

theorem arc₃_pathInj (hlr : l < r) (hT : 0 < T) : PathInj 3 (arc₃ l r T) := by
  rintro j hj j' hj' u ⟨hu0, hu1⟩ u' ⟨hu0', hu1'⟩ h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  interval_cases j <;> interval_cases j' <;> simp [arc₃] at h1 h2 <;>
    first
    | (refine ⟨rfl, ?_⟩
       first
       | exact h2.resolve_right hT.ne'
       | nlinarith
       | (rcases lt_trichotomy u u' with h | h | h
          · nlinarith [mul_pos (sub_pos.2 h) (sub_pos.2 hlr), mul_pos (sub_pos.2 h) hT]
          · exact h
          · nlinarith [mul_pos (sub_pos.2 h) (sub_pos.2 hlr), mul_pos (sub_pos.2 h) hT]))
    | (exfalso; nlinarith [mul_pos (sub_pos.2 hu1) (sub_pos.2 hlr), mul_pos (sub_pos.2 hu1) hT,
        mul_pos (sub_pos.2 hu1') (sub_pos.2 hlr), mul_pos (sub_pos.2 hu1') hT])

theorem arc₃_avoid (hlr : l < r) (hT : 0 < T) {j : ℕ} (hj : j < 3) {u : 𝕜}
    (hu : u ∈ Ico (0 : 𝕜) 1) {x z : 𝕜} (hx : l ≤ x) (hx' : x < r) (hz : z < T)
    (h0 : x = l → z = 0) : (1 - u) • arc₃ l r T j + u • arc₃ l r T (j + 1) ≠ (x, z) := by
  obtain ⟨hu0, hu1⟩ := hu
  intro h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  have := mul_pos (sub_pos.2 hu1) hT
  interval_cases j <;> simp [arc₃] at h1 h2
  · linarith
  · linarith
  · have := h0 (by linarith)
    rcases h2 with h2 | h2 <;> linarith

/-- Coordinates of the points of `arc₅`. -/
lemma arc₅_lerp (j : ℕ) (hj : j < 5) (u : 𝕜) :
    (1 - u) • arc₅ l r T δ α δ' α' j + u • arc₅ l r T δ α δ' α' (j + 1) =
      match j with
      | 0 => (r + u * δ, u * α)
      | 1 => (r + δ, α + u * (T - α))
      | 2 => (r + δ - u * (r + δ - (l - δ')), T)
      | 3 => (l - δ', T - u * (T - α'))
      | _ => (l - (1 - u) * δ', (1 - u) * α') := by
  interval_cases j <;> ext <;> simp [arc₅] <;> ring

theorem arc₅_pathInj (h : ArcOK l r T δ α δ' α') : PathInj 5 (arc₅ l r T δ α δ' α') := by
  obtain ⟨hlr, hδ, hα, hαT, hp, hδ', hα', hαT', hp'⟩ := h
  rintro j hj j' hj' u ⟨hu0, hu1⟩ u' ⟨hu0', hu1'⟩ h
  rw [arc₅_lerp j hj, arc₅_lerp j' hj'] at h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  clear h
  have hw : 0 < r + δ - (l - δ') := by linarith
  have a1 := mul_nonneg hu0 hδ
  have a2 := mul_nonneg hu0 hα
  have a3 := mul_nonneg hu0 (sub_pos.2 hαT).le
  have a4 := mul_nonneg hu0 hw.le
  have a5 := mul_nonneg hu0 (sub_pos.2 hαT').le
  have a6 := mul_nonneg (sub_pos.2 hu1).le hδ'
  have a7 := mul_nonneg (sub_pos.2 hu1).le hα'
  have a8 := mul_pos (sub_pos.2 hu1) hw
  have a9 := mul_pos (sub_pos.2 hu1) (sub_pos.2 hαT)
  have a10 := mul_pos (sub_pos.2 hu1) (sub_pos.2 hαT')
  have b1 := mul_nonneg hu0' hδ
  have b2 := mul_nonneg hu0' hα
  have b3 := mul_nonneg hu0' (sub_pos.2 hαT).le
  have b4 := mul_nonneg hu0' hw.le
  have b5 := mul_nonneg hu0' (sub_pos.2 hαT').le
  have b6 := mul_nonneg (sub_pos.2 hu1').le hδ'
  have b7 := mul_nonneg (sub_pos.2 hu1').le hα'
  have b8 := mul_pos (sub_pos.2 hu1') hw
  have b9 := mul_pos (sub_pos.2 hu1') (sub_pos.2 hαT)
  have b10 := mul_pos (sub_pos.2 hu1') (sub_pos.2 hαT')
  have d1 := mul_nonneg hu0 hα'
  have d2 := mul_nonneg hu0' hα'
  have c1 : 0 < δ → 0 < (1 - u) * δ ∧ 0 < (1 - u') * δ := fun h =>
    ⟨mul_pos (sub_pos.2 hu1) h, mul_pos (sub_pos.2 hu1') h⟩
  have c2 : 0 < α → 0 < (1 - u) * α ∧ 0 < (1 - u') * α := fun h =>
    ⟨mul_pos (sub_pos.2 hu1) h, mul_pos (sub_pos.2 hu1') h⟩
  have c3 : 0 < δ' → 0 < (1 - u) * δ' ∧ 0 < (1 - u') * δ' := fun h =>
    ⟨mul_pos (sub_pos.2 hu1) h, mul_pos (sub_pos.2 hu1') h⟩
  have c4 : 0 < α' → 0 < (1 - u) * α' ∧ 0 < (1 - u') * α' := fun h =>
    ⟨mul_pos (sub_pos.2 hu1) h, mul_pos (sub_pos.2 hu1') h⟩
  have cancel : ∀ {x : 𝕜}, 0 < x → u * x = u' * x → u = u' := fun hx h =>
    mul_right_cancel₀ hx.ne' h
  interval_cases j <;> interval_cases j' <;> simp only at h1 h2
  all_goals first
    | (refine ⟨rfl, ?_⟩
       first
       | (rcases hp with hp | hp
          · exact cancel hp (by linarith)
          · exact cancel hp (by linarith))
       | exact cancel (sub_pos.2 hαT) (by linarith)
       | exact cancel hw (by linarith)
       | exact cancel (sub_pos.2 hαT') (by linarith)
       | (rcases hp' with hp' | hp'
          · exact cancel hp' (by linarith)
          · exact cancel hp' (by linarith)))
    | (exfalso
       first
       | linarith
       | (rcases hp with hp | hp
          · linarith [c1 hp]
          · have := c2 hp; linarith)
       | (rcases hp' with hp' | hp'
          · have := c3 hp'; linarith
          · have := c4 hp'; linarith))

theorem arc₅_avoid (h : ArcOK l r T δ α δ' α') {j : ℕ} (hj : j < 5) {u : 𝕜}
    (hu : u ∈ Ico (0 : 𝕜) 1) {x z : 𝕜} (hx : l ≤ x) (hx' : x < r) (hz : z < T)
    (h0 : x = l → z = 0) :
    (1 - u) • arc₅ l r T δ α δ' α' j + u • arc₅ l r T δ α δ' α' (j + 1) ≠ (x, z) := by
  obtain ⟨hlr, hδ, hα, hαT, hp, hδ', hα', hαT', hp'⟩ := h
  obtain ⟨hu0, hu1⟩ := hu
  rw [arc₅_lerp j hj]
  intro h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  clear h
  have a1 := mul_nonneg hu0 hδ
  have a6 := mul_nonneg (sub_pos.2 hu1).le hδ'
  have a7 := mul_nonneg (sub_pos.2 hu1).le hα'
  have a10 := mul_pos (sub_pos.2 hu1) (sub_pos.2 hαT')
  interval_cases j <;> simp only at h1 h2
  · linarith
  · linarith
  · linarith
  · have := h0 (by linarith); nlinarith
  · rcases hp' with hp' | hp'
    · have := mul_pos (sub_pos.2 hu1) hp'; linarith
    · have := mul_pos (sub_pos.2 hu1) hp'
      have := h0 (by linarith)
      linarith

/-! ## From one arc to the other -/

end ring

variable {S Q : Type*}

/-- The points of `arc₃` with the midpoints of its vertical sides inserted, side by side. -/
noncomputable def midChain (l r T : ℝ) : ℕ → ℕ → ℝ × ℝ
  | 0, 0 => (r, 0)
  | 0, 1 => (r, T / 2)
  | 0, _ => (r, T)
  | 1, 0 => (r, T)
  | 1, _ => (l, T)
  | _, 0 => (l, T)
  | _, 1 => (l, T / 2)
  | _, _ => (l, 0)

/-- **Inserting the midpoints of the vertical sides** turns the arcs `arc₃` into the arcs
`arc₅` with corners on the sides. -/
theorem deltaEquiv_arc₃_arc₅ {s t : S → Fin 3 → ℝ} {y l r : Q → ℝ} {T : ℝ} (hT : 0 < T)
    (h : EdgeSystem ℝ (Sum.elim s (arcS y 3 fun q => arc₃ (l q) (r q) T))
      (Sum.elim t (arcT y 3 fun q => arc₃ (l q) (r q) T)))
    {L L' : PolygonalLink ℝ (Fin 3 → ℝ)}
    (hL : L.dedges = edgeSet (Sum.elim s (arcS y 3 fun q => arc₃ (l q) (r q) T))
      (Sum.elim t (arcT y 3 fun q => arc₃ (l q) (r q) T)))
    (hL' : L'.dedges =
      edgeSet (Sum.elim s (arcS y 5 fun q => arc₅ (l q) (r q) T 0 (T / 2) 0 (T / 2)))
        (Sum.elim t (arcT y 5 fun q => arc₅ (l q) (r q) T 0 (T / 2) 0 (T / 2)))) :
    DeltaEquiv L L' := by
  let d : S ⊕ (Q × Fin 3) → ℕ := Sum.elim (fun _ => 0) fun i => if i.2 = 1 then 0 else 1
  let c : S ⊕ (Q × Fin 3) → ℕ → Fin 3 → ℝ := Sum.elim
    (fun i j => if j = 0 then s i else t i)
    fun i j => arcPt (y i.1) (midChain (l i.1) (r i.1) T i.2 j)
  obtain ⟨L'', hd, hL''⟩ := h.exists_refine hL d c
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · fin_cases j <;> rfl)
    (by
      rintro (i | ⟨q, j⟩)
      · rfl
      · fin_cases j <;> rfl)
    (by
      rintro (i | ⟨q, j⟩) k hk hk'
      · simp [d] at hk'; omega
      · fin_cases j <;> simp [d] at hk'
        · obtain rfl : k = 1 := by omega
          refine ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, ?_⟩
          ext k; fin_cases k <;> simp [c, arcS, arcPt, arc₃, midChain] <;> ring
        · omega
        · obtain rfl : k = 1 := by omega
          refine ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, ?_⟩
          ext k; fin_cases k <;> simp [c, arcS, arcPt, arc₃, midChain] <;> ring)
  refine Relation.EqvGen.trans _ _ _ hd (PolygonalLink.deltaEquiv_of_dedges_eq ?_)
  rw [hL'', hL']
  ext e
  constructor
  · rintro ⟨i | ⟨q, j⟩, k, hk, rfl⟩
    · obtain rfl : k = 0 := by simpa [d] using hk
      exact ⟨Sum.inl i, rfl⟩
    · fin_cases j <;> simp [d] at hk
      · interval_cases k
        · exact ⟨Sum.inr (q, 0), by simp [arcS, arcT, arc₅, c, midChain]⟩
        · exact ⟨Sum.inr (q, 1), by simp [arcS, arcT, arc₅, c, midChain]⟩
      · subst hk
        exact ⟨Sum.inr (q, 2), by simp [arcS, arcT, arc₅, c, midChain]⟩
      · interval_cases k
        · exact ⟨Sum.inr (q, 3), by simp [arcS, arcT, arc₅, c, midChain]⟩
        · exact ⟨Sum.inr (q, 4), by simp [arcS, arcT, arc₅, c, midChain]⟩
  · rintro ⟨i | ⟨q, j⟩, rfl⟩
    · exact ⟨Sum.inl i, 0, le_rfl, rfl⟩
    · fin_cases j
      · exact ⟨Sum.inr (q, 0), 0, by simp, by simp [arcS, arcT, arc₅, c, midChain]⟩
      · exact ⟨Sum.inr (q, 0), 1, by simp [d], by simp [arcS, arcT, arc₅, c, midChain]⟩
      · exact ⟨Sum.inr (q, 1), 0, by simp, by simp [arcS, arcT, arc₅, c, midChain]⟩
      · exact ⟨Sum.inr (q, 2), 0, by simp, by simp [arcS, arcT, arc₅, c, midChain]⟩
      · exact ⟨Sum.inr (q, 2), 1, by simp [d], by simp [arcS, arcT, arc₅, c, midChain]⟩

end QOU.MathlibExt.PL
