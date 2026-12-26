/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.DirectedEdges
import BraidKnotOctonion.Topology.PL.GenBraid.Closure

set_option autoImplicit false

/-!
# Links from finite systems of directed edges

To write down a polygonal link it is enough to list its directed edges `(s i, t i)`, in any
order: the half-open edges must have no point in common, and every end must be a start and every
start an end. The components are then the cycles of the successor map. No list of components and
no numbering of vertices has to be given.

## What is a DEFINITION here

* `EdgeSystem 𝕜 s t` : the edges `(s i, t i)`, `i` in a finite type, have jointly injective
  half-open pieces, and their starts and their ends are the same points.

## What is a THEOREM here

* `EdgeSystem.exists_perm` : the successor map of an edge system is a permutation.
* `EdgeSystem.exists_link` : **an edge system is the set of directed edges of a link.**
* `EdgeSystem.exists_refine` : inserting points on the edges of a system.
* `EdgeSystem.join` : two edge systems that share one edge, with opposite directions, and
  otherwise lie on the two sides of a plane, form one system when that edge is dropped.

Scalars: any ordered commutative ring `𝕜` with a number strictly between `0` and `1`
(`DenselyOrdered 𝕜`), such as `ℤ[1/2]`. Over `ℤ` the half-open edge `[a, b)` has only the point `a`,
so `EdgeSystem` would allow edges that cross or have length zero, and `EdgeSystem.ne` is false.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
  [DenselyOrdered 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [NoZeroSMulDivisors 𝕜 E] {I : Type*}

/-- **A finite system of directed edges** `(s i, t i)` that closes up. -/
structure EdgeSystem (𝕜 : Type*) [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    {E : Type*} [AddCommGroup E] [Module 𝕜 E] {I : Type*} (s t : I → E) : Prop where
  /-- The half-open edges have no point in common, and none meets itself. -/
  inj : ∀ (i j : I) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 →
    (1 - u) • s i + u • t i = (1 - u') • s j + u' • t j → i = j ∧ u = u'
  /-- Every end is a start. -/
  ends : ∀ i, ∃ j, s j = t i
  /-- Every start is an end. -/
  starts : ∀ i, ∃ j, t j = s i

/-- The set of the edges of a system. -/
def edgeSet (s t : I → E) : Set (E × E) := range fun i => (s i, t i)

namespace EdgeSystem

variable {s t : I → E}

lemma start_injective (h : EdgeSystem 𝕜 s t) : Function.Injective s := fun i j e =>
  (h.inj i j 0 0 ⟨le_rfl, one_pos⟩ ⟨le_rfl, one_pos⟩ (by simpa using e)).1

/-- The two ends of an edge differ. This uses a parameter strictly between `0` and `1`. -/
lemma ne (h : EdgeSystem 𝕜 s t) (i : I) : s i ≠ t i := by
  intro e
  obtain ⟨θ, h0, h1⟩ := exists_between (zero_lt_one' 𝕜)
  exact h0.ne (h.inj i i 0 θ ⟨le_rfl, one_pos⟩ ⟨h0.le, h1⟩ (by rw [e]; module)).2

/-- **The successor map is a permutation.** -/
theorem exists_perm [Finite I] (h : EdgeSystem 𝕜 s t) : ∃ σ : Equiv.Perm I, ∀ i, t i = s (σ i) := by
  choose f hf using h.ends
  have hsurj : Function.Surjective f := fun j => by
    obtain ⟨i, hi⟩ := h.starts j
    exact ⟨i, h.start_injective ((hf i).trans hi)⟩
  exact ⟨Equiv.ofBijective f (Finite.injective_iff_bijective.1
    (Finite.injective_iff_surjective.2 hsurj)), fun i => (hf i).symm⟩

lemma comp_equiv {J : Type*} (h : EdgeSystem 𝕜 s t) (e : J ≃ I) : EdgeSystem 𝕜 (s ∘ e) (t ∘ e) where
  inj i j u u' hu hu' he := by
    obtain ⟨h1, h2⟩ := h.inj (e i) (e j) u u' hu hu' he
    exact ⟨e.injective h1, h2⟩
  ends i := by
    obtain ⟨j, hj⟩ := h.ends (e i)
    exact ⟨e.symm j, by simpa using hj⟩
  starts i := by
    obtain ⟨j, hj⟩ := h.starts (e i)
    exact ⟨e.symm j, by simpa using hj⟩

end EdgeSystem

/-! ## The link of a system indexed by `Fin n` -/

section fin

open GenBraid (period period_pos pow_eq_of_period pow_period reps repOf repOf_mem)

variable {n : ℕ} (V : Fin n → E) (σ : Equiv.Perm (Fin n))

variable (𝕜) in
/-- The half-open pieces `[V i, V (σ i))` are jointly injective. -/
def CycInj : Prop := ∀ (i j : Fin n) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 → u' ∈ Ico (0 : 𝕜) 1 →
  (1 - u) • V i + u • V (σ i) = (1 - u') • V j + u' • V (σ j) → i = j ∧ u = u'

/-- The vertices `V r, V (σ r), …` of the component through `r`. -/
noncomputable def cycVerts (r : Fin n) : Fin (period σ r - 3 + 3) → E := fun i => V ((σ ^ i.val) r)

variable {V σ}

lemma CycInj.three_le (h : CycInj 𝕜 V σ) (r : Fin n) : 3 ≤ period σ r := by
  have hp := pow_period σ r
  have h0 := period_pos σ r
  by_contra hlt
  have : period σ r = 1 ∨ period σ r = 2 := by omega
  -- a parameter strictly between `0` and `1`; there is none over `ℤ`
  obtain ⟨θ, h0', h1'⟩ := exists_between (zero_lt_one' 𝕜)
  have hθ : θ ∈ Ico (0 : 𝕜) 1 := ⟨h0'.le, h1'⟩
  have hθ' : 1 - θ ∈ Ico (0 : 𝕜) 1 := ⟨by linarith, by linarith⟩
  rcases this with h1 | h1 <;> rw [h1] at hp
  · have e : σ r = r := by simpa using hp
    exact h0'.ne (h r r 0 θ ⟨le_rfl, one_pos⟩ hθ (by rw [e]; module)).2
  · have e : σ (σ r) = r := by simpa [pow_two] using hp
    have h2 := (h r (σ r) θ (1 - θ) hθ hθ' (by rw [e]; module)).1
    exact h0'.ne (h r r 0 θ ⟨le_rfl, one_pos⟩ hθ (by rw [← h2]; module)).2

lemma cyc_seg (h : CycInj 𝕜 V σ) (r : Fin n) (i : Fin ((polyOf 𝕜 (cycVerts V σ r)).n + 1)) :
    (polyOf 𝕜 (cycVerts V σ r)).v i = V ((σ ^ i.val) r) ∧
    (polyOf 𝕜 (cycVerts V σ r)).v ((polyOf 𝕜 (cycVerts V σ r)).next i) =
      V (σ ((σ ^ i.val) r)) := by
  have h3 := h.three_le r
  refine ⟨rfl, ?_⟩
  show V ((σ ^ ((polyOf 𝕜 (cycVerts V σ r)).next i).val) r) = _
  rw [Polygon.next_val, ← Equiv.Perm.mul_apply, ← pow_succ']
  split_ifs with hi
  · have e : (polyOf 𝕜 (cycVerts V σ r)).n = period σ r - 3 + 2 := rfl
    rw [hi, e, show period σ r - 3 + 2 + 1 = period σ r by omega, pow_period, pow_zero]
    rfl
  · rfl

/-- A point and the representative of its cycle. -/
lemma exists_rep (σ : Equiv.Perm (Fin n)) (j : Fin n) :
    ∃ (a : Fin (reps σ).card) (m : ℕ), m < period σ (repOf σ a) ∧ (σ ^ m) (repOf σ a) = j := by
  set S : Finset (Fin n) := Finset.univ.filter fun x => σ.SameCycle j x
  have hS : S.Nonempty := ⟨j, Finset.mem_filter.2 ⟨Finset.mem_univ _, Equiv.Perm.SameCycle.refl σ j⟩⟩
  have hmem := S.min'_mem hS
  have hsc : σ.SameCycle j (S.min' hS) := (Finset.mem_filter.1 hmem).2
  have hr : S.min' hS ∈ reps σ := by
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and]
    exact fun x hx => S.min'_le x (Finset.mem_filter.2 ⟨Finset.mem_univ _, hsc.trans hx⟩)
  have : S.min' hS ∈ Set.range ((reps σ).orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin]; exact hr
  obtain ⟨a, ha⟩ := this
  have ha' : repOf σ a = S.min' hS := ha
  obtain ⟨m, hm⟩ := hsc.symm.exists_nat_pow_eq
  refine ⟨a, m % period σ (repOf σ a), Nat.mod_lt _ (period_pos _ _), ?_⟩
  rw [← hm, ← ha', ← Equiv.Perm.iterate_eq_pow, ← Equiv.Perm.iterate_eq_pow]
  exact Function.iterate_mod_minimalPeriod_eq

/-- **The link of a permutation of points** with jointly injective pieces. -/
theorem CycInj.exists_link (h : CycInj 𝕜 V σ) : ∃ L : PolygonalLink 𝕜 E,
    (∃ hk : (reps σ).card = L.k, ∀ a, L.comp (Fin.cast hk a) =
      polyOf 𝕜 (cycVerts V σ (repOf σ a))) ∧ L.dedges = edgeSet V (V ∘ σ) := by
  have hseg : ∀ (r : Fin n) (i : Fin ((polyOf 𝕜 (cycVerts V σ r)).n + 1)) (u : 𝕜),
      (polyOf 𝕜 (cycVerts V σ r)).seg i u =
        (1 - u) • V ((σ ^ i.val) r) + u • V (σ ((σ ^ i.val) r)) := fun r i u => by
    rw [Polygon.seg, (cyc_seg h r i).1, (cyc_seg h r i).2]
  have hlt : ∀ (r : Fin n) (i : Fin ((polyOf 𝕜 (cycVerts V σ r)).n + 1)), i.val < period σ r :=
    fun r i => by
      have h3 := h.three_le r
      have := i.isLt
      have e : (polyOf 𝕜 (cycVerts V σ r)).n = period σ r - 3 + 2 := rfl
      have h4 : i.val < period σ r - 3 + 2 + 1 := e ▸ this
      omega
  refine ⟨PolygonalLink.ofPieceInjective (reps σ).card
    (fun a => polyOf 𝕜 (cycVerts V σ (repOf σ a))) ?_ ?_, ⟨rfl, fun a => rfl⟩, ?_⟩
  · intro a b i j u u' hu hu' he
    rw [hseg, hseg] at he
    have hp := (h _ _ u u' hu hu' he).1
    have hsc : σ.SameCycle (repOf σ a) (repOf σ b) := by
      have h0 : σ.SameCycle ((σ ^ i.val) (repOf σ a)) ((σ ^ j.val) (repOf σ b)) := by rw [hp]
      rwa [Equiv.Perm.sameCycle_pow_left, Equiv.Perm.sameCycle_pow_right] at h0
    have ha := repOf_mem σ a
    have hb := repOf_mem σ b
    simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and] at ha hb
    have : repOf σ a = repOf σ b := le_antisymm (ha _ hsc) (hb _ hsc.symm)
    exact ((reps σ).orderEmbOfFin rfl).injective this
  · intro a i j u u' hu hu' he
    rw [hseg, hseg] at he
    obtain ⟨hp, hu⟩ := h _ _ u u' hu hu' he
    exact ⟨Fin.ext (pow_eq_of_period (hlt _ i) (hlt _ j) hp), hu⟩
  · ext e
    constructor
    · rintro ⟨a, i, rfl⟩
      refine ⟨(σ ^ i.val) (repOf σ a), ?_⟩
      exact Prod.ext rfl (cyc_seg h (repOf σ a) i).2.symm
    · rintro ⟨j, rfl⟩
      obtain ⟨a, m, hm, rfl⟩ := exists_rep σ j
      have h3 := h.three_le (repOf σ a)
      have hm' : m < (polyOf 𝕜 (cycVerts V σ (repOf σ a))).n + 1 := by
        show m < period σ (repOf σ a) - 3 + 2 + 1
        omega
      exact ⟨a, ⟨m, hm'⟩, Prod.ext rfl (cyc_seg h (repOf σ a) ⟨m, hm'⟩).2.symm⟩

end fin

namespace EdgeSystem

variable {s t : I → E}

/-- **An edge system is the set of directed edges of a polygonal link.** -/
theorem exists_link [Finite I] (h : EdgeSystem 𝕜 s t) :
    ∃ L : PolygonalLink 𝕜 E, L.dedges = edgeSet s t := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin I
  have h' := h.comp_equiv e.symm
  obtain ⟨σ, hσ⟩ := h'.exists_perm
  have hc : CycInj 𝕜 (s ∘ e.symm) σ := fun i j u u' hu hu' he =>
    h'.inj i j u u' hu hu' (by rw [hσ, hσ]; exact he)
  obtain ⟨L, -, hL⟩ := hc.exists_link
  refine ⟨L, hL.trans ?_⟩
  ext x
  constructor
  · rintro ⟨i, rfl⟩; exact ⟨e.symm i, Prod.ext rfl (hσ i)⟩
  · rintro ⟨i, rfl⟩
    refine ⟨e i, Prod.ext (by simp) ?_⟩
    have := hσ (e i)
    simp only [Function.comp_apply, Equiv.symm_apply_apply] at this ⊢
    exact this.symm

/-- A translated edge system is an edge system. -/
theorem translate (h : EdgeSystem 𝕜 s t) (e : E) : EdgeSystem 𝕜 (fun i => s i + e) (fun i => t i + e) where
  inj i j u u' hu hu' he := h.inj i j u u' hu hu' (by
    have h1 : ∀ (v : 𝕜) (a b : E), (1 - v) • (a + e) + v • (b + e) =
        ((1 - v) • a + v • b) + e := fun v a b => by module
    rw [h1, h1] at he
    exact add_right_cancel he)
  ends i := by
    obtain ⟨j, hj⟩ := h.ends i
    exact ⟨j, by rw [hj]⟩
  starts i := by
    obtain ⟨j, hj⟩ := h.starts i
    exact ⟨j, by rw [hj]⟩

/-- **Inserting points on the edges of a system**: `d i` points `c i 1, …, c i (d i)` on the edge
`i`, listed from its start to its end. -/
theorem exists_refine (h : EdgeSystem 𝕜 s t) {L : PolygonalLink 𝕜 E} (hL : L.dedges = edgeSet s t)
    (d : I → ℕ) (c : I → ℕ → E) (h0 : ∀ i, c i 0 = s i) (h1 : ∀ i, c i (d i + 1) = t i)
    (hc : ∀ i j, 1 ≤ j → j ≤ d i → c i j ∈ openSegment 𝕜 (s i) (c i (j + 1))) :
    ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      L'.dedges = {x | ∃ i, x ∈ PolygonalLink.chainEdges (d i) (c i)} := by
  -- read `d` and `c` off the edges
  let e : I → E × E := fun i => (s i, t i)
  have he : Function.Injective e := fun i j h' => h.start_injective (congrArg Prod.fst h')
  let d' : E × E → ℕ := Function.extend e d fun _ => 0
  let c' : E × E → ℕ → E := Function.extend e c fun _ _ => 0
  have hd' : ∀ i, d' (s i, t i) = d i := fun i => he.extend_apply _ _ i
  have hc' : ∀ i, c' (s i, t i) = c i := fun i => he.extend_apply _ _ i
  obtain ⟨L', hd, hL'⟩ := L.exists_refine d' c'
    (by rw [hL]; rintro _ ⟨i, rfl⟩; simp only [hc', h0])
    (by rw [hL]; rintro _ ⟨i, rfl⟩; simp only [hd', hc', h1])
    (by
      rw [hL]; rintro _ ⟨i, rfl⟩ j hj hj'
      simp only [hd', hc'] at hj' ⊢
      rw [h0]; exact hc i j hj hj')
  refine ⟨L', hd, ?_⟩
  rw [hL', hL]
  ext x
  constructor
  · rintro ⟨_, ⟨i, rfl⟩, hx⟩
    simp only [hd', hc'] at hx
    exact ⟨i, hx⟩
  · rintro ⟨i, hx⟩
    refine ⟨_, ⟨i, rfl⟩, ?_⟩
    simp only [hd', hc']
    exact hx

/-- **Two systems glued across a plane.** The first system lies on the side `φ ≤ c` and has the
edge `(q, p)`, the second lies on the side `c ≤ φ` and has the edge `(p, q)`, and the other
edges meet the plane `φ = c` only in `p` and `q`. Without these two edges, the two systems
together are again a system. -/
theorem join {J : Type*} {s' t' : J → E} (h : EdgeSystem 𝕜 s t) (h' : EdgeSystem 𝕜 s' t')
    (φ : E →ₗ[𝕜] 𝕜) (c : 𝕜) {p q : E} (i₀ : I) (j₀ : J) (hi : s i₀ = q ∧ t i₀ = p)
    (hj : s' j₀ = p ∧ t' j₀ = q)
    (hφ : ∀ i ≠ i₀, ∀ x ∈ segment 𝕜 (s i) (t i), φ x ≤ c ∧ (φ x = c → x = p ∨ x = q))
    (hφ' : ∀ j ≠ j₀, ∀ x ∈ segment 𝕜 (s' j) (t' j), c ≤ φ x ∧ (φ x = c → x = p ∨ x = q)) :
    EdgeSystem 𝕜 (Sum.elim (fun i : {i // i ≠ i₀} => s i) (fun j : {j // j ≠ j₀} => s' j))
      (Sum.elim (fun i : {i // i ≠ i₀} => t i) (fun j : {j // j ≠ j₀} => t' j)) := by
  have h01 : (0 : 𝕜) ∈ Ico (0 : 𝕜) 1 := ⟨le_rfl, one_pos⟩
  have seg : ∀ (a b : E) {u : 𝕜}, u ∈ Ico (0 : 𝕜) 1 → (1 - u) • a + u • b ∈ segment 𝕜 a b :=
    fun a b u hu => ⟨1 - u, u, by linarith [hu.2], hu.1, by ring, rfl⟩
  have hpq : p ≠ q := fun e => h.ne i₀ (by rw [hi.1, hi.2, e])
  -- no point is on a half-open edge of both sides
  have cross : ∀ (i : {i // i ≠ i₀}) (j : {j // j ≠ j₀}) (u u' : 𝕜), u ∈ Ico (0 : 𝕜) 1 →
      u' ∈ Ico (0 : 𝕜) 1 → (1 - u) • s i + u • t i ≠ (1 - u') • s' j + u' • t' j := by
    rintro ⟨i, hii⟩ ⟨j, hjj⟩ u u' hu hu' he
    have h1 := hφ i hii _ (seg _ _ hu)
    have h2 := hφ' j hjj _ (seg _ _ hu')
    have hc : φ ((1 - u) • s i + u • t i) = c := le_antisymm h1.1 (by rw [he]; exact h2.1)
    rcases h1.2 hc with e | e
    · refine hjj (h'.inj j j₀ u' 0 hu' h01 ?_).1
      rw [← he, e, hj.1]; simp
    · refine hii (h.inj i i₀ u 0 hu h01 ?_).1
      rw [e, hi.1]; simp
  refine ⟨?_, ?_, ?_⟩
  · rintro (i | i) (j | j) u u' hu hu' he
    · obtain ⟨e1, e2⟩ := h.inj i j u u' hu hu' he
      exact ⟨congrArg Sum.inl (Subtype.ext e1), e2⟩
    · exact absurd he (cross i j u u' hu hu')
    · exact absurd he.symm (cross j i u' u hu' hu)
    · obtain ⟨e1, e2⟩ := h'.inj i j u u' hu hu' he
      exact ⟨congrArg Sum.inr (Subtype.ext e1), e2⟩
  · -- an end of an edge before `q` or `p` is taken over by the other side
    have hq : ∃ j : {j // j ≠ j₀}, s' j = q := by
      obtain ⟨j, hj'⟩ := h'.ends j₀
      exact ⟨⟨j, fun e => hpq (by rw [← hj.1, ← hj.2, ← hj', e])⟩, hj'.trans hj.2⟩
    have hp : ∃ i : {i // i ≠ i₀}, s i = p := by
      obtain ⟨i, hi'⟩ := h.ends i₀
      exact ⟨⟨i, fun e => hpq (by rw [← hi.1, ← hi.2, ← hi', e])⟩, hi'.trans hi.2⟩
    rintro (i | j)
    · obtain ⟨k, hk⟩ := h.ends i
      by_cases hki : k = i₀
      · obtain ⟨j, hj'⟩ := hq
        exact ⟨Sum.inr j, hj'.trans (hi.1.symm.trans ((congrArg s hki.symm).trans hk))⟩
      · exact ⟨Sum.inl ⟨k, hki⟩, hk⟩
    · obtain ⟨k, hk⟩ := h'.ends j
      by_cases hkj : k = j₀
      · obtain ⟨i, hi'⟩ := hp
        exact ⟨Sum.inl i, hi'.trans (hj.1.symm.trans ((congrArg s' hkj.symm).trans hk))⟩
      · exact ⟨Sum.inr ⟨k, hkj⟩, hk⟩
  · have hq : ∃ i : {i // i ≠ i₀}, t i = q := by
      obtain ⟨i, hi'⟩ := h.starts i₀
      exact ⟨⟨i, fun e => hpq (by rw [← hi.1, ← hi.2, ← hi', e])⟩, hi'.trans hi.1⟩
    have hp : ∃ j : {j // j ≠ j₀}, t' j = p := by
      obtain ⟨j, hj'⟩ := h'.starts j₀
      exact ⟨⟨j, fun e => hpq (by rw [← hj.1, ← hj.2, ← hj', e])⟩, hj'.trans hj.1⟩
    rintro (i | j)
    · obtain ⟨k, hk⟩ := h.starts i
      by_cases hki : k = i₀
      · obtain ⟨j, hj'⟩ := hp
        exact ⟨Sum.inr j, hj'.trans (hi.2.symm.trans ((congrArg t hki.symm).trans hk))⟩
      · exact ⟨Sum.inl ⟨k, hki⟩, hk⟩
    · obtain ⟨k, hk⟩ := h'.starts j
      by_cases hkj : k = j₀
      · obtain ⟨i, hi'⟩ := hq
        exact ⟨Sum.inl i, hi'.trans (hj.2.symm.trans ((congrArg t' hkj.symm).trans hk))⟩
      · exact ⟨Sum.inr ⟨k, hkj⟩, hk⟩

end EdgeSystem

end QOU.MathlibExt.PL
