import MathlibExt.BringPlaneFaceCentres

/-!
# The vertices and the face centres of the tessellation of Bring's curve

Bring's curve has a tessellation by 24 pentagons, four at each of its 30 vertices. Its rotations are
automorphisms of the curve: a rotation of order 5 about each face centre and a rotation of order 4
about each vertex. So the set of the face centres is stable under the automorphisms, which are the
permutations of the five coordinates (`RiemannRoch.IsBring.automorphism` in
`QOU.MathlibExt.BringGenus`), and each of its points is fixed by an automorphism of order 5. The
vertices have the same property for the order 4. This is all that the proof uses, and it is the
definition `IsCentres`.

`face_centres` and `vertices` prove that this property determines the set. The points with a
rotation of order 5 are one orbit of the automorphisms, and so are the points with a rotation of
order 4, so a stable set that is not empty contains them all.

`K` is an integral domain; `K = ℂ` is the classical case.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §3.2.
-/

set_option autoImplicit false

namespace MathlibExt.BringTessellationCentres

open Equiv Finset BringCyclicFixedPoints

variable {K : Type*} [CommRing K]

/-- The set `F` of points of Bring's curve can be the set of the centres of rotation of order `n`
of a tessellation of the curve whose rotations are automorphisms of the curve: `F` is not empty,
it is a set of points of the curve (first three fields), it is stable under the automorphisms, and
each of its points is fixed by an automorphism of order `n`. -/
structure IsCentres (n : ℕ) (F : Set (Fin 5 → K)) : Prop where
  nonempty : F.Nonempty
  onBring : ∀ x ∈ F, x ≠ 0 ∧ OnBring x
  proportional : ∀ x ∈ F, ∀ (y : Fin 5 → K) (a b : K), a ≠ 0 → b ≠ 0 →
    (∀ k, a * y k = b * x k) → y ∈ F
  perm : ∀ x ∈ F, ∀ σ : Perm (Fin 5), (fun k => x (σ k)) ∈ F
  rotation : ∀ x ∈ F, ∃ σ : Perm (Fin 5), orderOf σ = n ∧ FixesPoint σ x

/-- The points `[p]` and its permutations. -/
def permutations (p : Fin 5 → K) : Set (Fin 5 → K) :=
  {x | ∃ (a : K) (τ : Perm (Fin 5)), a ≠ 0 ∧ ∀ k, x (τ k) = a * p k}

variable [IsDomain K]

omit [IsDomain K] in
theorem IsCentres.eq_permutations {n : ℕ} {F : Set (Fin 5 → K)} (hF : IsCentres n F)
    {p : Fin 5 → K} (h : ∀ x, x ≠ 0 → OnBring x →
      (∃ σ : Perm (Fin 5), orderOf σ = n ∧ FixesPoint σ x) → x ∈ permutations p) :
    F = permutations p := by
  have hs : ∀ x ∈ F, x ∈ permutations p := fun x hx =>
    h x (hF.onBring x hx).1 (hF.onBring x hx).2 (hF.rotation x hx)
  refine Set.Subset.antisymm hs ?_
  rintro y ⟨b, τ', hb, hy⟩
  obtain ⟨x, hx⟩ := hF.nonempty
  obtain ⟨a, τ, ha, hx'⟩ := hs x hx
  refine hF.proportional _ (hF.perm x hx (τ * τ'⁻¹)) y a b ha hb fun k => ?_
  obtain ⟨j, rfl⟩ := τ'.surjective k
  rw [Perm.mul_apply, show τ'⁻¹ (τ' j) = j from τ'.symm_apply_apply j, hx', hy]
  ring

theorem isCentres_permutations {n : ℕ} {p : Fin 5 → K} (hp : p ≠ 0) (hB : OnBring p)
    (hr : ∀ x ∈ permutations p, ∃ σ : Perm (Fin 5), orderOf σ = n ∧ FixesPoint σ x)
    (hc : ∀ (y : Fin 5 → K) (a b : K), a ≠ 0 → (∀ k, a * y k = b * p k) →
      ∃ c, ∀ k, y k = c * p k) : IsCentres n (permutations p) := by
  have e : ∀ (x : Fin 5 → K) (a : K) (τ : Perm (Fin 5)), (∀ k, x (τ k) = a * p k) →
      x = fun k => a * p (τ⁻¹ k) := fun x a τ h => by
    funext k; rw [← h, show τ (τ⁻¹ k) = k from τ.apply_symm_apply k]
  refine ⟨⟨p, 1, 1, one_ne_zero, by simp⟩, ?_, ?_, ?_, hr⟩
  · rintro x ⟨a, τ, ha, hx⟩
    refine ⟨fun h0 => hp (funext fun k => ?_), ?_⟩
    · exact (mul_eq_zero.1 ((hx k).symm.trans (congrFun h0 _))).resolve_left ha
    · rw [e x a τ hx]; exact (hB.smul a).comp τ⁻¹
  · rintro x ⟨c, τ, hc0, hx⟩ y a b ha hb h
    obtain ⟨d, hd⟩ := hc (fun k => y (τ k)) a (b * c) ha fun k => by
      rw [h, hx, mul_assoc]
    refine ⟨d, τ, fun h0 => hp (funext fun k => ?_), hd⟩
    have := h (τ k)
    rw [hd, h0, hx, zero_mul, mul_zero] at this
    exact (mul_eq_zero.1 ((mul_eq_zero.1 this.symm).resolve_left hb)).resolve_left hc0
  · rintro x ⟨a, τ, ha, hx⟩ σ
    exact ⟨a, σ⁻¹ * τ, ha, fun k => by
      change x (σ (σ⁻¹ (τ k))) = _
      rw [show σ (σ⁻¹ (τ k)) = τ k from σ.apply_symm_apply _, hx]⟩

/-- A point fixed by an automorphism of order 4 is a permutation of `[1 : i : -1 : -i : 0]`, for
a chosen `i`. -/
theorem mem_vertices (h10 : (10 : K) ≠ 0) {i : K} (hi : i ^ 2 = -1) {x : Fin 5 → K} (hx : x ≠ 0)
    (hBx : OnBring x) (hr : ∃ σ : Perm (Fin 5), orderOf σ = 4 ∧ FixesPoint σ x) :
    x ∈ permutations (vertex i) := by
  obtain ⟨i', a, τ, hi', ha, e⟩ := (fixed_order_four_iff h10 hx).1 ⟨hBx, hr⟩
  have : (i' - i) * (i' + i) = 0 := by linear_combination hi' - hi
  rcases mul_eq_zero.1 this with h | h
  · obtain rfl := sub_eq_zero.1 h
    exact ⟨a, τ, ha, e⟩
  · obtain rfl := eq_neg_of_add_eq_zero_left h
    refine ⟨a, τ * swap 1 3, ha, fun k => ?_⟩
    rw [Perm.mul_apply, e]
    congr 1
    fin_cases k <;> simp [vertex, swap_apply_def]

/-- The sets of centres of order 4 are the set of permutations of `[1 : i : -1 : -i : 0]`. -/
theorem vertices_eq (h10 : (10 : K) ≠ 0) {i : K} (hi : i ^ 2 = -1) (F : Set (Fin 5 → K)) :
    IsCentres 4 F ↔ F = permutations (vertex i) := by
  have hB := onBring_vertex hi
  have hx0 : ∀ x ∈ permutations (vertex i), x ≠ 0 := by
    rintro x ⟨a, τ, ha, hx⟩ h0
    have := hx 0
    rw [h0] at this
    exact ha (by simpa [vertex] using this.symm)
  constructor
  · exact fun hF => hF.eq_permutations fun x hx hBx hr => mem_vertices h10 hi hx hBx hr
  · rintro rfl
    refine isCentres_permutations (hx0 _ ⟨1, 1, one_ne_zero, by simp⟩) hB (fun x hx => ?_) ?_
    · obtain ⟨a, τ, ha, e⟩ := hx
      exact ((fixed_order_four_iff h10 (hx0 x ⟨a, τ, ha, e⟩)).2 ⟨i, a, τ, hi, ha, e⟩).2
    · intro y a b ha h
      refine ⟨y 0, fun k => mul_left_cancel₀ ha ?_⟩
      have := h 0
      rw [h, ← mul_assoc, this]
      simp [vertex]

/-- The sets of centres of order 5 are the set of permutations of `[1 : ζ : ζ² : ζ³ : ζ⁴]`. -/
theorem faceCentres_eq (h30 : IsUnit (30 : K)) {z : K}
    (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) (F : Set (Fin 5 → K)) :
    IsCentres 5 F ↔ F = permutations (faceCentre z) := by
  have hx0 : ∀ x ∈ permutations (faceCentre z), x ≠ 0 := by
    rintro x ⟨a, τ, ha, hx⟩ h0
    have := hx 0
    rw [h0] at this
    exact ha (by simpa [faceCentre] using this.symm)
  constructor
  · exact fun hF => hF.eq_permutations fun x hx hBx hr =>
      (BringFaceCentres.fixed_five_iff hz h30 hx hBx).2.1 hr
  · rintro rfl
    refine isCentres_permutations (hx0 _ ⟨1, 1, one_ne_zero, by simp⟩) (onBring_faceCentre hz)
      (fun x hx => ?_) ?_
    · obtain ⟨a, τ, ha, e⟩ := hx
      exact ((fixed_order_five_iff (hx0 x ⟨a, τ, ha, e⟩)).2 ⟨z, a, τ, hz, ha, e⟩).2
    · intro y a b ha h
      refine ⟨y 0, fun k => mul_left_cancel₀ ha ?_⟩
      have := h 0
      rw [h, ← mul_assoc, this]
      simp [faceCentre]

/-- **The face centres of the tessellation of Bring's curve** are exactly the points fixed by an
automorphism of order 5. They are the permutations of `[1 : ζ : ζ² : ζ³ : ζ⁴]`. In the plane model
they are the points of the curve over the five nodes `[ζᵏ : ζ²ᵏ : 1]`, the points over `[1:0:0]`,
`[0:1:0]` and `[0:0:1]`, and the points over the ten points `planePoint`.

Cited result: s40879-023-00706-0#proposition:3.8 -/
theorem face_centres (h30 : IsUnit (30 : K)) {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
    {F : Set (Fin 5 → K)} (hF : IsCentres 5 F) :
    (∀ x, x ∈ F ↔ x ≠ 0 ∧ OnBring x ∧ ∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) ∧
    F = permutations (faceCentre z) ∧
    ∀ x, x ≠ 0 → OnBring x → ∀ v, v ≠ 0 → BringFaceCentres.LiesOver z x v →
      (x ∈ F ↔ BringFaceCentres.Listed z v) := by
  have e := (faceCentres_eq h30 hz F).1 hF
  have h : ∀ x, x ∈ F ↔ x ≠ 0 ∧ OnBring x ∧ ∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x :=
    fun x => ⟨fun hx => ⟨(hF.onBring x hx).1, (hF.onBring x hx).2, hF.rotation x hx⟩,
      fun ⟨hx, hB, hr⟩ => e ▸ (BringFaceCentres.fixed_five_iff hz h30 hx hB).2.1 hr⟩
  refine ⟨h, e, fun x hx hB v hv hxv => ?_⟩
  rw [h, ← BringFaceCentres.faceCentre_plane hz h30 hx hB hv hxv]
  simp [hx, hB]

/-- **The vertices of the tessellation of Bring's curve** are exactly the points fixed by an
automorphism of order 4. They are the permutations of `[1 : i : -1 : -i : 0]`.

Cited result: s40879-023-00706-0#proposition:3.9 -/
theorem vertices (h10 : (10 : K) ≠ 0) {i : K} (hi : i ^ 2 = -1) {F : Set (Fin 5 → K)}
    (hF : IsCentres 4 F) :
    (∀ x, x ∈ F ↔ x ≠ 0 ∧ OnBring x ∧ ∃ σ : Perm (Fin 5), orderOf σ = 4 ∧ FixesPoint σ x) ∧
    F = permutations (vertex i) := by
  have e := (vertices_eq h10 hi F).1 hF
  exact ⟨fun x => ⟨fun hx => ⟨(hF.onBring x hx).1, (hF.onBring x hx).2, hF.rotation x hx⟩,
    fun ⟨hx, hB, hr⟩ => e ▸ mem_vertices h10 hi hx hB hr⟩, e⟩

end MathlibExt.BringTessellationCentres
