import MathlibExt.ListComplex
import MathlibExt.StableRangeFrames

/-!
# The complex of unimodular sequences

Let `R` have stable range `s`, let `A` be a submodule of a left `R`-module `M` and `C` a submodule
of its dual.  A list of vectors is `C`-unimodular when it has dual forms in `C`.

* `UnimodularPair.Unim C l`: the triangular form of this condition, which is equivalent to it and
  does not depend on the order (`Unim.perm`).
* `UnimodularPair.acyc_vecs`: if `A` contains `n + s` vectors with dual forms in `C`, the complex
  of `C`-unimodular lists in `A` is acyclic in length `n`.

This is the connectivity theorem of W. van der Kallen, *Homology stability for linear groups*,
Invent. Math. 60 (1980), Theorem 2.6, for homology.  The proof follows the same plan: first the
vectors with a coordinate equal to `0` or `1`, then all vectors.
-/

open MulOpposite OrderedClique

namespace UnimodularPair

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
  {A : Submodule R M} {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}

/-- The list has dual forms in `C`. -/
def Unim : Submodule Rᵐᵒᵖ (M →ₗ[R] R) → List M → Prop
  | _, [] => True
  | C, x :: l => (∃ β ∈ C, β x = 1) ∧ Unim (C ⊓ ann x) l

/-- The forms in `C` that kill the entries of a list. -/
def annL : Submodule Rᵐᵒᵖ (M →ₗ[R] R) → List M → Submodule Rᵐᵒᵖ (M →ₗ[R] R)
  | C, [] => C
  | C, x :: l => annL (C ⊓ ann x) l

theorem mem_annL (l : List M) : ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} {φ : M →ₗ[R] R},
    φ ∈ annL C l ↔ φ ∈ C ∧ ∀ x ∈ l, φ x = 0 := by
  induction l with
  | nil => intro C φ; simp [annL]
  | cons x l ih =>
    intro C φ
    rw [annL, ih, Submodule.mem_inf, mem_ann, List.forall_mem_cons, and_assoc]

theorem annL_le (l : List M) : annL C l ≤ C := fun _ h => ((mem_annL l).1 h).1

theorem Unim.mono (l : List M) : ∀ {C C' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, C ≤ C' → Unim C l →
    Unim C' l := by
  induction l with
  | nil => exact fun _ _ => trivial
  | cons x l ih =>
    rintro C C' h ⟨⟨β, hβ, hx⟩, hl⟩
    exact ⟨⟨β, h hβ, hx⟩, ih (inf_le_inf_right _ h) hl⟩

theorem unim_append (σ τ : List M) : ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)},
    Unim C (σ ++ τ) ↔ Unim C σ ∧ Unim (annL C σ) τ := by
  induction σ with
  | nil => intro C; simp [Unim, annL]
  | cons x σ ih => intro C; rw [List.cons_append, Unim, ih, Unim, annL, and_assoc]

theorem Unim.sublist {l l' : List M} (h : l'.Sublist l) :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, Unim C l → Unim C l' := by
  induction h with
  | slnil => exact fun h => h
  | cons x _ ih => exact fun h => ih (Unim.mono _ inf_le_left h.2)
  | cons_cons x _ ih => exact fun h => ⟨h.1, ih h.2⟩

theorem Unim.perm {l l' : List M} (h : l.Perm l') :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, Unim C l → Unim C l' := by
  induction h with
  | nil => exact fun h => h
  | cons x _ ih => exact fun h => ⟨h.1, ih h.2⟩
  | swap x y l =>
    rintro C ⟨⟨β, hβ, hy⟩, ⟨γ, ⟨hγ, hγy⟩, hx⟩, hl⟩
    have hγy' : γ y = 0 := hγy
    refine ⟨⟨γ, hγ, hx⟩, ⟨β - op (β x) • γ, ⟨C.sub_mem hβ (C.smul_mem _ hγ), ?_⟩, ?_⟩, ?_⟩
    · change (β - op (β x) • γ) x = 0
      simp [hx]
    · simp [hγy', hy]
    · rwa [inf_right_comm] at hl
  | trans _ _ ih1 ih2 => exact fun h => ih2 (ih1 h)

/-- A vector with a form that kills the list can be put in front. -/
theorem Unim.cons_of_ker {e : M} {η : M →ₗ[R] R} (he : η e = 1) (l : List M) :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, η ∈ C → (∀ x ∈ l, η x = 0) → Unim C l →
      Unim (C ⊓ ann e) l := by
  induction l with
  | nil => exact fun _ _ _ => trivial
  | cons x l ih =>
    rintro C hη hl ⟨⟨β, hβ, hx⟩, h⟩
    have h0 := hl x (by simp)
    refine ⟨⟨β - op (β e) • η, ⟨C.sub_mem hβ (C.smul_mem _ hη), ?_⟩, by simp [h0, hx]⟩, ?_⟩
    · change (β - op (β e) • η) e = 0
      simp [he]
    · rw [inf_right_comm]
      exact ih ⟨hη, h0⟩ (fun y hy => hl y (by simp [hy])) h

/-! ### Frames and lists -/

theorem HasFrame.annL {s : ℕ} (hR : StableRange s R) {n : ℕ} (hn : s ≤ n) (l : List M) :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, Unim C l → HasFrame A C (l.length + n) →
      HasFrame A (annL C l) n := by
  induction l with
  | nil => intro C _ h; (have hsf := h; simp at hsf ⊢; exact hsf)
  | cons x l ih =>
    rintro C ⟨⟨β, hβ, hx⟩, hl⟩ h
    refine ih hl (HasFrame.ann hR (by omega) (h.of_le ?_) hβ hx)
    rw [List.length_cons]; omega

/-- Making the vectors of a frame orthogonal to a form. -/
theorem HasFrame.project {n : ℕ} (h : HasFrame A C n) {e : M} (he : e ∈ A) {θ : M →ₗ[R] R}
    (hθ : θ e = 1) (hC : ∀ φ ∈ C, φ e = 0) : HasFrame (A ⊓ LinearMap.ker θ) C n := by
  obtain ⟨a, α, h1, h2, h3⟩ := h
  refine ⟨fun i => a i - θ (a i) • e, α, fun i => ⟨A.sub_mem (h1 i) (A.smul_mem _ he), ?_⟩, h2,
    fun i j => ?_⟩
  · change θ (a i - θ (a i) • e) = 0
    simp [hθ]
  · simp [h3, hC _ (h2 i)]

theorem Adapted.hasFrame {θ : M →ₗ[R] R} {n : ℕ} (h : Adapted A C θ n) : HasFrame A C (n + 1) := by
  obtain ⟨e, he, η, hη, -, hηe, a, α, ha, hα, h3⟩ := h
  have h1 : ∀ i, η (a i) = 0 := fun i => (ha i).2
  have h2 : ∀ i, α i e = 0 := fun i => (hα i).2
  refine ⟨Fin.cons e a, Fin.cons η α, Fin.cases he fun i => (ha i).1.1,
    Fin.cases hη fun i => (hα i).1, fun i j => ?_⟩
  refine Fin.cases ?_ (fun i => ?_) i <;> refine Fin.cases ?_ (fun j => ?_) j
  · simp [hηe]
  · simp [h1, (Fin.succ_ne_zero j).symm]
  · simp [h2, Fin.succ_ne_zero i]
  · simp [h3]

/-! ### Lists of vectors -/

/-- The `C`-unimodular lists of elements of `X`. -/
def vecs (X : Set M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) : Set (List M) :=
  {l | (∀ x ∈ l, x ∈ X) ∧ Unim C l}

theorem vecs_closed (X : Set M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) : SublistClosed (vecs X C) :=
  fun hl h => ⟨fun x hx => hl.1 x (h.subset hx), hl.2.sublist h⟩

theorem vecs_mono {X Y : Set M} (h : X ⊆ Y) : vecs X C ⊆ vecs Y C :=
  fun _ hl => ⟨fun x hx => h (hl.1 x hx), hl.2⟩

theorem lk_vecs {X Y : Set M} (h : X ⊆ Y) {σ : List M} (hσ : σ ∈ vecs Y C) :
    lk (vecs Y C) X σ = vecs X (annL C σ) := by
  ext τ
  simp only [lk, vecs, Set.mem_setOf_eq, unim_append, List.mem_append]
  exact ⟨fun h => ⟨h.1, h.2.2.2⟩,
    fun h' => ⟨h'.1, fun x hx => hx.elim (hσ.1 x) fun hx => h (h'.1 x hx), hσ.2, h'.2⟩⟩

/-- The vectors of `A` on which `θ` is `0` or `1`. -/
def strip (A : Submodule R M) (θ : M →ₗ[R] R) : Set M := {a | a ∈ A ∧ (θ a = 0 ∨ θ a = 1)}

/-- The amount of room needed for `strip A θ` in length `p`. -/
def Ready (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (θ : M →ₗ[R] R) (s : ℕ) : ℕ → Prop
  | 0 => ∃ e ∈ A, θ e = 1 ∧ ∃ η ∈ C, η e = 1
  | p + 1 => Adapted A C θ (p + s)

theorem Ready.annL {s : ℕ} (hR : StableRange s R) {θ : M →ₗ[R] R} {p : ℕ} (l : List M) :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, Unim C l → Ready A C θ s (p + l.length) →
      Ready A (annL C l) θ s p := by
  induction l with
  | nil => exact fun _ h => h
  | cons x l ih =>
    rintro C ⟨⟨β, hβ, hx⟩, hl⟩ h
    refine ih hl ?_
    rw [List.length_cons, ← add_assoc] at h
    generalize p + l.length = q at h
    cases q with
    | zero => exact Adapted.exists_ann hR (by simpa [Ready] using h) hβ hx
    | succ q =>
      have h : Adapted A C θ (q + 1 + s) := h
      rw [add_right_comm] at h
      exact Adapted.ann hR (by omega) h hβ hx

variable (k : Type*) [CommRing k]

theorem acyc_strip {s : ℕ} (hR : StableRange s R) {p : ℕ}
    (ihO : ∀ q < p, ∀ (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)),
      HasFrame A C (q + s) → Acyc k (vecs (A : Set M) C) q)
    (ihS : ∀ q < p, ∀ (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (θ : M →ₗ[R] R),
      Ready A C θ s q → Acyc k (vecs (strip A θ) C) q)
    {θ : M →ₗ[R] R} (h : Ready A C θ s p) : Acyc k (vecs (strip A θ) C) p := by
  cases p with
  | zero =>
    obtain ⟨e, he, hθ, η, hη, hηe⟩ := h
    have h1 : [e] ∈ vecs (strip A θ) C :=
      ⟨List.forall_mem_singleton.2 ⟨he, Or.inr hθ⟩, ⟨η, hη, hηe⟩, trivial⟩
    exact acyc_zero h1
  | succ p =>
  obtain ⟨e, he, η, hη, hθe, hηe, hF⟩ := id h
  -- the vectors on which `θ` and `η` agree
  let A₂ : Submodule R M := A ⊓ LinearMap.ker (θ - η)
  have hA₂ : ∀ {a}, a ∈ A₂ ↔ a ∈ A ∧ θ a = η a := fun {a} => by
    simp only [A₂, Submodule.mem_inf, LinearMap.mem_ker, LinearMap.sub_apply, sub_eq_zero]
  have he₂ : e ∈ A₂ := hA₂.2 ⟨he, by rw [hθe, hηe]⟩
  have hQ : Adapted A₂ C θ (p + s) := by
    refine ⟨e, he₂, η, hη, hθe, hηe, hF.mono (fun a ha => ?_) le_rfl⟩
    exact ⟨⟨hA₂.2 ⟨ha.1.1, (show θ a = 0 from ha.1.2).trans (show η a = 0 from ha.2).symm⟩,
      ha.1.2⟩, ha.2⟩
  have hsub : strip A₂ θ ⊆ strip A θ := fun a ha => ⟨(hA₂.1 ha.1).1, ha.2⟩
  -- the statement for `A₂`
  have key : Acyc k (vecs (strip A₂ θ) C) (p + 1) := by
    let A₃ : Submodule R M := A₂ ⊓ LinearMap.ker θ
    have hs3 : (A₃ : Set M) ⊆ strip A₂ θ := fun a ha => ⟨ha.1, Or.inl ha.2⟩
    refine Acyc.of_push (vecs_closed _ _) (A₃ : Set M) ?_ ?_
    · rintro m h1 h2 σ ⟨hσ, hlen⟩ ⟨x, hx, hx3⟩
      rw [lk_vecs hs3 hσ]
      refine ihO _ (by omega) _ _ ?_
      have hx2 := hσ.1 x hx
      have hθx : θ x = 1 := hx2.2.resolve_left fun h => hx3 ⟨hx2.1, h⟩
      refine HasFrame.project (HasFrame.annL hR (by omega) σ hσ.2 (hQ.hasFrame.of_le ?_)) hx2.1 hθx
        fun φ hφ => ((mem_annL σ).1 hφ).2 x hx
      omega
    · intro z hz h0
      rw [lk_vecs hs3 (σ := []) ⟨by simp, trivial⟩] at hz
      refine exists_cone_lev (e := e) (fun l hl => ?_) hz h0
      refine ⟨List.forall_mem_cons.2 ⟨⟨he₂, Or.inr hθe⟩, fun x hx => hs3 (hl.1 x hx)⟩,
        ⟨η, hη, hηe⟩, Unim.cons_of_ker hηe l hη (fun x hx => ?_) hl.2⟩
      have hx3 := hl.1 x hx
      exact (hA₂.1 hx3.1).2.symm.trans hx3.2
  refine Acyc.of_push (vecs_closed _ _) (strip A₂ θ) ?_ ?_
  · rintro m h1 h2 σ ⟨hσ, hlen⟩ -
    rw [lk_vecs hsub hσ]
    refine ihS _ (by omega) _ _ _ (Ready.annL hR σ hσ.2 ?_)
    rwa [hlen, Nat.sub_add_cancel h2]
  · intro z hz h0
    rw [lk_vecs hsub (σ := []) ⟨by simp, trivial⟩] at hz
    obtain ⟨w, hw, hwz⟩ := key z hz h0
    exact ⟨w, Finsupp.supported_mono
      (lev_mono (vecs_mono hsub) _) hw, hwz⟩

/-- **The complex of unimodular sequences is acyclic in a range.** -/
theorem acyc_vecs {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R) (n : ℕ) {A : Submodule R M}
    {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} (h : HasFrame A C (n + s)) :
    Acyc k (vecs (A : Set M) C) n := by
  suffices H : ∀ p, (∀ (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)),
      HasFrame A C (p + s) → Acyc k (vecs (A : Set M) C) p) ∧
      ∀ (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (θ : M →ₗ[R] R),
        Ready A C θ s p → Acyc k (vecs (strip A θ) C) p from (H n).1 A C h
  intro p
  induction p using Nat.strong_induction_on with
  | _ p ih =>
  have hS : ∀ (A : Submodule R M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) (θ : M →ₗ[R] R),
      Ready A C θ s p → Acyc k (vecs (strip A θ) C) p := fun A C θ h =>
    acyc_strip k hR (fun q hq => (ih q hq).1) (fun q hq => (ih q hq).2) h
  refine ⟨fun A C h => ?_, hS⟩
  cases p with
  | zero =>
    obtain ⟨a, α, ha, hα, h3⟩ := h.of_le (show 1 ≤ 0 + s by omega)
    have h1 : [a 0] ∈ vecs (A : Set M) C :=
      ⟨List.forall_mem_singleton.2 (ha 0), ⟨α 0, hα 0, by simp [h3]⟩, trivial⟩
    exact acyc_zero h1
  | succ p =>
  rw [add_right_comm] at h
  obtain ⟨b, hb, η, hη, a, α, ha, hα, hD⟩ := h.exists_dual
  have hQ : Ready A C η s (p + 1) := ⟨b, hb, η, hη, hD.hb, hD.hb, a, α,
    fun i => ⟨⟨ha i, hD.ha i⟩, hD.ha i⟩, fun i => ⟨hα i, hD.hα i⟩, hD.h⟩
  have hsub : strip A η ⊆ (A : Set M) := fun a ha => ha.1
  refine Acyc.of_push (vecs_closed _ _) (strip A η) ?_ ?_
  · rintro m h1 h2 σ ⟨hσ, hlen⟩ -
    rw [lk_vecs hsub hσ]
    refine (ih _ (by omega)).2 _ _ _ (Ready.annL hR σ hσ.2 ?_)
    rwa [hlen, Nat.sub_add_cancel h2]
  · intro z hz h0
    rw [lk_vecs hsub (σ := []) ⟨by simp, trivial⟩] at hz
    obtain ⟨w, hw, hwz⟩ := hS _ _ _ hQ z hz h0
    exact ⟨w, Finsupp.supported_mono
      (lev_mono (vecs_mono hsub) _) hw, hwz⟩

end UnimodularPair
