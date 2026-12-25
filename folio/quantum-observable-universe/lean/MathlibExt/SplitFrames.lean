import MathlibExt.UnimodularSequences

/-!
# The complex of split frames over a ring of finite stable rank

Let `R` have stable range `s ≥ 1`.  The simplices are the lists of pairwise orthogonal unimodular
pairs `(v, φ)` with `v ∈ A` and `φ ∈ B`.

* `UnimodularPair.acyclic_pairs_of_stableRange`: if `A` contains `2 n + s` vectors with dual forms
  in `B`, this complex is acyclic in length `n`.
* `UnimodularPair.exists_swaps_map_eq_of_stableRange`: products of swaps act transitively on the
  simplices of length `n`, if there are `n + s + 1` such vectors.

The proof compares pairs and vectors inside one complex.  Its vertices are both the pairs and the
vectors, and its simplices are the lists whose pairs are orthogonal and whose vectors, taken
together, are unimodular.  A cycle of pairs bounds after it is moved to the vectors, by
`acyc_vecs`.  The chain it bounds is moved back to the pairs, except for its first entry.  What
remains are cycles of pairs that are jointly unimodular with one vector `e`, and these bound
because they can be moved into the complement of a pair `(e, ε)`.
-/

open MulOpposite OrderedClique

namespace UnimodularPair

variable {R M : Type*} [Ring R] [AddCommGroup M] [Module R M]
  {A : Submodule R M} {B C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}

variable (R M) in
/-- A pair or a vector. -/
abbrev Vert := (M × (M →ₗ[R] R)) ⊕ M

/-- The vector of a vertex. -/
def vec : Vert R M → M := Sum.elim Prod.fst id

/-- Orthogonality, for two pairs. -/
def Orth' : Vert R M → Vert R M → Prop
  | .inl x, .inl y => Orth x y
  | _, _ => True

theorem Orth'.symm : ∀ {x y : Vert R M}, Orth' x y → Orth' y x
  | .inl _, .inl _, h => Orth.symm h
  | .inl _, .inr _, _ => trivial
  | .inr _, .inl _, _ => trivial
  | .inr _, .inr _, _ => trivial

/-- The vertices that are pairs in `P` or vectors in `W`. -/
def verts (P : Set (M × (M →ₗ[R] R))) (W : Set M) : Set (Vert R M) :=
  {x | Sum.elim (· ∈ P) (· ∈ W) x}

/-- Lists of pairs in `P` and vectors in `W`, jointly `C`-unimodular, with orthogonal pairs. -/
def mix (P : Set (M × (M →ₗ[R] R))) (W : Set M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) :
    Set (List (Vert R M)) :=
  {l | (∀ x ∈ l, x ∈ verts P W) ∧ l.Pairwise Orth' ∧ Unim C (l.map vec)}

theorem mix_closed (P : Set (M × (M →ₗ[R] R))) (W : Set M) (C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)) :
    SublistClosed (mix P W C) := fun hl h =>
  ⟨fun x hx => hl.1 x (h.subset hx), hl.2.1.sublist h, hl.2.2.sublist (h.map vec)⟩

theorem mix_mono {P P' : Set (M × (M →ₗ[R] R))} {W W' : Set M}
    {C' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} (hP : P ⊆ P') (hW : W ⊆ W') (hC : C ≤ C') :
    mix P W C ⊆ mix P' W' C' := by
  refine fun l hl => ⟨fun x hx => ?_, hl.2.1, Unim.mono _ hC hl.2.2⟩
  have := hl.1 x hx
  rcases x with x | x
  · exact hP this
  · exact hW this

/-- The vectors killed by the forms of the pairs in a list. -/
def kerL (σ : List (Vert R M)) : Submodule R M where
  carrier := {v | ∀ x, Sum.inl x ∈ σ → x.2 v = 0}
  add_mem' h h' x hx := by rw [map_add, h x hx, h' x hx, add_zero]
  zero_mem' x _ := map_zero _
  smul_mem' c v h x hx := by rw [map_smul, h x hx, smul_zero]

/-- The forms that kill the vectors of the pairs in a list. -/
def annP (σ : List (Vert R M)) : Submodule Rᵐᵒᵖ (M →ₗ[R] R) where
  carrier := {φ | ∀ x : M × (M →ₗ[R] R), Sum.inl x ∈ σ → φ x.1 = 0}
  add_mem' h h' x hx := by rw [LinearMap.add_apply, h x hx, h' x hx, add_zero]
  zero_mem' _ _ := rfl
  smul_mem' c φ h x hx := by rw [LinearMap.smul_apply, h x hx, smul_zero]

/-- The link of `σ` among the pairs. -/
theorem lk_mix_inl {P : Set (M × (M →ₗ[R] R))} {W : Set M} (h : pairs A B ⊆ P)
    {σ : List (Vert R M)} (hσ : σ ∈ mix P W C) :
    lk (mix P W C) (verts (pairs A B) ∅) σ =
      mix (pairs (A ⊓ kerL σ) (B ⊓ annP σ)) ∅ (annL C (σ.map vec)) := by
  ext τ
  constructor
  · rintro ⟨h1, -, h2, h3⟩
    rw [List.map_append, unim_append] at h3
    rw [List.pairwise_append] at h2
    refine ⟨fun x hx => ?_, h2.2.1, h3.2⟩
    have hx1 := h1 x hx
    rcases x with x | x
    · exact ⟨⟨hx1.1, fun y hy => (h2.2.2 _ hy _ hx).1⟩,
        ⟨hx1.2.1, fun y hy => (h2.2.2 _ hy _ hx).2⟩, hx1.2.2⟩
    · exact hx1
  · rintro ⟨h1, h2, h3⟩
    have h1' : ∀ x ∈ τ, x ∈ verts (pairs A B) (∅ : Set M) := fun x hx => by
      have := h1 x hx
      rcases x with x | x
      · exact ⟨this.1.1, this.2.1.1, this.2.2⟩
      · exact this
    refine ⟨h1', fun x hx => ?_, List.pairwise_append.2 ⟨hσ.2.1, h2, fun x hx y hy => ?_⟩, ?_⟩
    · rcases List.mem_append.1 hx with hx | hx
      · exact hσ.1 x hx
      · have := h1' x hx
        rcases x with x | x
        · exact h this
        · exact this.elim
    · have := h1 y hy
      rcases x with x | x
      · rcases y with y | y
        · exact ⟨this.1.2 x hx, this.2.1.2 x hx⟩
        · exact trivial
      · exact trivial
    · rw [List.map_append, unim_append]
      exact ⟨hσ.2.2, h3⟩

/-- The link of `σ` among the vectors. -/
theorem lk_mix_inr {P : Set (M × (M →ₗ[R] R))} {W : Set M} {σ : List (Vert R M)}
    (hσ : σ ∈ mix P W C) :
    lk (mix P W C) (verts ∅ W) σ = mix ∅ W (annL C (σ.map vec)) := by
  ext τ
  constructor
  · rintro ⟨h1, -, h2, h3⟩
    rw [List.map_append, unim_append] at h3
    exact ⟨h1, (List.pairwise_append.1 h2).2.1, h3.2⟩
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, fun x hx => ?_, List.pairwise_append.2 ⟨hσ.2.1, h2, fun x _ y hy => ?_⟩, ?_⟩
    · rcases List.mem_append.1 hx with hx | hx
      · exact hσ.1 x hx
      · have := h1 x hx
        rcases x with x | x
        · exact this.elim
        · exact this
    · have := h1 y hy
      rcases y with y | y
      · exact this.elim
      · rcases x with x | x <;> exact trivial
    · rw [List.map_append, unim_append]
      exact ⟨hσ.2.2, h3⟩

theorem HasFrame.kerL {n : ℕ} (σ : List (Vert R M)) : ∀ {A : Submodule R M}, HasFrame A C n →
    (∀ x, Sum.inl x ∈ σ → x.1 ∈ A ∧ x.2 x.1 = 1) → σ.Pairwise Orth' →
    (∀ φ ∈ C, ∀ x ∈ σ, φ (vec x) = 0) → HasFrame (A ⊓ kerL σ) C n := by
  induction σ with
  | nil =>
    intro A h _ _ _
    refine h.mono (fun a ha => ⟨ha, fun x hx => ?_⟩) le_rfl
    exact absurd hx List.not_mem_nil
  | cons y σ ih =>
    intro A h h1 h2 h3
    rw [List.pairwise_cons] at h2
    have h3' : ∀ φ ∈ C, ∀ x ∈ σ, φ (vec x) = 0 := fun φ hφ x hx => h3 φ hφ x (by simp [hx])
    rcases y with y | y
    · have hy := h1 y (by simp)
      have hp := h.project hy.1 hy.2 fun φ hφ => h3 φ hφ (.inl y) (by simp)
      refine (ih hp (fun x hx => ?_) h2.2 h3').mono (fun a ha => ⟨ha.1.1, fun x hx => ?_⟩) le_rfl
      · have hx' := h1 x (by simp [hx])
        exact ⟨⟨hx'.1, (h2.1 _ hx).1⟩, hx'.2⟩
      · rcases List.mem_cons.1 hx with hx | hx
        · obtain rfl := Sum.inl_injective hx
          exact ha.1.2
        · exact ha.2 x hx
    · refine (ih h (fun x hx => h1 x (by simp [hx])) h2.2 h3').mono
        (fun a ha => ⟨ha.1, fun x hx => ?_⟩) le_rfl
      rcases List.mem_cons.1 hx with hx | hx
      · exact absurd hx (by simp)
      · exact ha.2 x hx

/-- The room left in a link. -/
theorem HasFrame.link {s : ℕ} (hR : StableRange s R) {W : Set M} {n : ℕ} (hn : s ≤ n)
    {σ : List (Vert R M)} (hσ : σ ∈ mix (pairs A B) W C) (h : HasFrame A C (σ.length + n)) :
    HasFrame (A ⊓ UnimodularPair.kerL σ) (UnimodularPair.annL C (σ.map vec)) n := by
  refine HasFrame.kerL σ (HasFrame.annL hR hn _ hσ.2.2 (by rwa [List.length_map]))
    (fun x hx => ?_) hσ.2.1 fun φ hφ x hx => ((mem_annL _).1 hφ).2 _ (List.mem_map_of_mem hx)
  have := hσ.1 _ hx
  exact ⟨this.1, this.2.2⟩

theorem annL_le_annP (hC : C ≤ B) (σ : List (Vert R M)) :
    annL C (σ.map vec) ≤ B ⊓ annP σ := fun _ hφ =>
  ⟨hC (annL_le _ hφ), fun _ hx => ((mem_annL _).1 hφ).2 _ (List.mem_map_of_mem (f := vec) hx)⟩

variable (k : Type*) [CommRing k]

/-- A cycle of pairs that is jointly unimodular with a vector `e` bounds. -/
theorem exists_absorb {s : ℕ} (hR : StableRange s R) (hC : C ≤ B) {n : ℕ} (hn : 1 ≤ n)
    (ih : ∀ q < n, ∀ (A : Submodule R M) (B C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)), C ≤ B →
      HasFrame A C (2 * q + s) → Acyc k (mix (pairs A B) ∅ C) q)
    (h : HasFrame A C (2 * n + s)) {e : M} (he : e ∈ A) {ε : M →ₗ[R] R} (hε : ε ∈ C)
    (hεe : ε e = 1) {z : List (Vert R M) →₀ k}
    (hz : z ∈ Finsupp.supported k k (lev (mix (pairs A B) ∅ (C ⊓ ann e)) n))
    (h0 : bdry k _ z = 0) :
    ∃ w ∈ Finsupp.supported k k (lev (mix (pairs A B) ∅ C) (n + 1)), bdry k _ w = z := by
  have hF : HasFrame A (C ⊓ ann e) (2 * n + s - 1) := by
    refine HasFrame.ann hR (by omega) ?_ hε hεe
    rwa [Nat.sub_add_cancel (by omega)]
  have hCe : C ⊓ ann e ≤ B ⊓ ann e := inf_le_inf_right _ hC
  have hP1 : pairs A (B ⊓ ann e) ⊆ pairs A B := pairs_mono le_rfl inf_le_left
  have hP2 : pairs (A ⊓ LinearMap.ker ε) (B ⊓ ann e) ⊆ pairs A (B ⊓ ann e) :=
    pairs_mono inf_le_left le_rfl
  have hnil : ∀ (P : Set (M × (M →ₗ[R] R))) (C' : Submodule Rᵐᵒᵖ (M →ₗ[R] R)),
      ([] : List (Vert R M)) ∈ mix P ∅ C' := fun P C' => ⟨by simp, .nil, trivial⟩
  -- the cone
  have key2 : ∀ z ∈ Finsupp.supported k k
      (lev (mix (pairs (A ⊓ LinearMap.ker ε) (B ⊓ ann e)) ∅ (C ⊓ ann e)) n), bdry k _ z = 0 →
      ∃ w ∈ Finsupp.supported k k (lev (mix (pairs A B) ∅ C) (n + 1)), bdry k _ w = z := by
    intro z hz h0
    refine exists_cone_lev (e := (.inl (e, ε) : Vert R M)) (fun l hl => ?_) hz h0
    refine ⟨List.forall_mem_cons.2 ⟨⟨he, hC hε, hεe⟩, fun x hx => ?_⟩,
      List.pairwise_cons.2 ⟨fun x hx => ?_, hl.2.1⟩, ⟨ε, hε, hεe⟩, hl.2.2⟩
    · have := hl.1 x hx
      rcases x with x | x
      · exact hP1 (hP2 this)
      · exact this
    · have := hl.1 x hx
      rcases x with x | x
      · exact ⟨this.1.2, this.2.1.2⟩
      · exact trivial
  -- moving the vectors into the kernel of `ε`
  have key1 : ∀ z ∈ Finsupp.supported k k
      (lev (mix (pairs A (B ⊓ ann e)) ∅ (C ⊓ ann e)) n), bdry k _ z = 0 →
      ∃ w ∈ Finsupp.supported k k (lev (mix (pairs A B) ∅ C) (n + 1)), bdry k _ w = z := by
    intro z hz h0
    obtain ⟨w, hw, hzw⟩ := exists_push_tail (mix_closed _ _ _)
      (X := verts (pairs (A ⊓ LinearMap.ker ε) (B ⊓ ann e)) ∅) 0 (Nat.zero_le n) (by
        rintro m h1 h2 σ ⟨hσ, hlen⟩ -
        rw [lk_mix_inl hP2 hσ]
        refine ih _ (by omega) _ _ _ (annL_le_annP hCe σ) ?_
        have hl := HasFrame.link (n := 2 * (n - m) + s) hR (by omega) hσ (hF.of_le (by omega))
        refine (hl.project (e := e) ⟨he, fun x hx => (hσ.1 _ hx).2.1.2⟩ hεe fun φ hφ => ?_).mono
          (fun a ha => ⟨⟨ha.1.1, ha.2⟩, ha.1.2⟩) le_rfl
        exact (annL_le _ hφ).2) hz (by rw [h0]; exact zero_mem _)
    have hs : lev (mix (pairs A (B ⊓ ann e)) ∅ (C ⊓ ann e)) n ∩
        tailIn (verts (pairs (A ⊓ LinearMap.ker ε) (B ⊓ ann e)) ∅) 0 ⊆
        lev (mix (pairs (A ⊓ LinearMap.ker ε) (B ⊓ ann e)) ∅ (C ⊓ ann e)) n :=
      fun l hl => ⟨⟨fun x hx => hl.2 x (by simpa using hx), hl.1.1.2⟩, hl.1.2⟩
    obtain ⟨w', hw', hw0⟩ := key2 _ (Finsupp.supported_mono hs hzw)
      (by rw [map_sub, h0, bdry_bdry, sub_zero])
    exact ⟨w + w', add_mem (Finsupp.supported_mono
      (lev_mono (mix_mono hP1 le_rfl inf_le_left) _) hw) hw', by rw [map_add, hw0]; abel⟩
  -- moving the forms into the annihilator of `e`
  obtain ⟨w, hw, hzw⟩ := exists_push_tail (mix_closed _ _ _)
    (X := verts (pairs A (B ⊓ ann e)) ∅) 0 (Nat.zero_le n) (by
      rintro m h1 h2 σ ⟨hσ, hlen⟩ -
      rw [lk_mix_inl hP1 hσ]
      have hCe' : annL (C ⊓ ann e) (σ.map vec) ≤ (B ⊓ ann e) ⊓ annP σ := annL_le_annP hCe σ
      refine ih _ (by omega) _ _ _ hCe' ?_
      exact HasFrame.link hR (by omega) hσ (hF.of_le (by omega))) hz
    (by rw [h0]; exact zero_mem _)
  have hs : lev (mix (pairs A B) ∅ (C ⊓ ann e)) n ∩
      tailIn (verts (pairs A (B ⊓ ann e)) ∅) 0 ⊆
      lev (mix (pairs A (B ⊓ ann e)) ∅ (C ⊓ ann e)) n :=
    fun l hl => ⟨⟨fun x hx => hl.2 x (by simpa using hx), hl.1.1.2⟩, hl.1.2⟩
  obtain ⟨w', hw', hw0⟩ := key1 _ (Finsupp.supported_mono hs hzw)
    (by rw [map_sub, h0, bdry_bdry, sub_zero])
  exact ⟨w + w', add_mem (Finsupp.supported_mono
    (lev_mono (mix_mono le_rfl le_rfl inf_le_left) _) hw) hw', by rw [map_add, hw0]; abel⟩

theorem acyc_mix_vecs {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R) {n : ℕ}
    (h : HasFrame A C (n + s)) : Acyc k (mix (∅ : Set (M × (M →ₗ[R] R))) (A : Set M) C) n := by
  refine (acyc_vecs k hs hR n h).map (Sum.inr : M → Vert R M) vec ?_ ?_ ?_
  · rintro l ⟨h1, h2⟩
    refine ⟨fun x hx => ?_, List.pairwise_map.2 (List.pairwise_of_forall fun _ _ => trivial), ?_⟩
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      exact h1 y hy
    · rw [List.map_map]
      exact (List.map_id l).symm ▸ h2
  · rintro l ⟨h1, -, h2⟩
    refine ⟨fun x hx => ?_, h2⟩
    obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
    have := h1 y hy
    rcases y with y | y
    · exact this.elim
    · exact this
  · rintro l ⟨h1, -⟩
    rw [List.map_map]
    refine (List.map_congr_left fun x hx => ?_).trans (List.map_id l)
    have := h1 x hx
    rcases x with x | x
    · exact this.elim
    · rfl

/-- The complex of split frames whose vectors are `C`-unimodular. -/
theorem acyc_mix_pairs {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R) (n : ℕ) :
    ∀ (A : Submodule R M) (B C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)), C ≤ B →
      HasFrame A C (2 * n + s) → Acyc k (mix (pairs A B) ∅ C) n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro A B C hC h
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · obtain ⟨a, α, ha, hα, h3⟩ := h.of_le (show 1 ≤ 2 * 0 + s by omega)
    have h1 : [(.inl (a 0, α 0) : Vert R M)] ∈ mix (pairs A B) ∅ C :=
      ⟨List.forall_mem_singleton.2 ⟨ha 0, hC (hα 0), by simp [h3]⟩, List.pairwise_singleton _ _,
        ⟨α 0, hα 0, by simp [vec, h3]⟩, trivial⟩
    exact acyc_zero h1
  intro z hz h0
  have hsub : mix (pairs A B) ∅ C ⊆ mix (pairs A B) (A : Set M) C :=
    mix_mono le_rfl (Set.empty_subset _) le_rfl
  have hinl : ∀ {l : List (Vert R M)}, l ∈ mix (pairs A B) (A : Set M) C →
      (∀ x ∈ l, x ∈ verts (pairs A B) (∅ : Set M)) → l ∈ mix (pairs A B) ∅ C :=
    fun hl h => ⟨h, hl.2⟩
  -- the mixed complex is acyclic
  have h1 : Acyc k (mix (pairs A B) (A : Set M) C) n := by
    refine Acyc.of_push (mix_closed _ _ _) (verts ∅ (A : Set M)) ?_ ?_
    · rintro m h1 h2 σ ⟨hσ, hlen⟩ -
      rw [lk_mix_inr hσ]
      exact acyc_mix_vecs k hs hR (HasFrame.annL hR (by omega) _ hσ.2.2
        (h.of_le (by rw [List.length_map]; omega)))
    · intro z hz h0
      rw [lk_mix_inr (σ := []) ⟨by simp, .nil, trivial⟩] at hz
      obtain ⟨w, hw, hwz⟩ := acyc_mix_vecs k hs hR (h.of_le (by omega)) z hz h0
      exact ⟨w, Finsupp.supported_mono
        (lev_mono (mix_mono (Set.empty_subset _) le_rfl le_rfl) _) hw, hwz⟩
  obtain ⟨g, hg, hgz⟩ := h1 z (Finsupp.supported_mono (lev_mono hsub _) hz) h0
  -- move the filling back to the pairs, except for its first entry
  have hzs : lev (mix (pairs A B) ∅ C) n ⊆ tailIn (verts (pairs A B) (∅ : Set M)) 0 :=
    fun l hl x hx => hl.1.1 x (by simpa using hx)
  have hzX := Finsupp.supported_mono (M := k) (R := k) hzs hz
  obtain ⟨w, -, hgw⟩ := exists_push_tail (mix_closed _ _ _)
    (X := verts (pairs A B) (∅ : Set M)) 1 (by omega) (by
      rintro m h1 h2 σ ⟨hσ, hlen⟩ -
      rw [lk_mix_inl le_rfl hσ]
      exact ih _ (by omega) _ _ _ (annL_le_annP hC σ)
        (HasFrame.link hR (by omega) hσ (h.of_le (by omega)))) hg (by rw [hgz]; exact hzX)
  have hgz' : bdry k _ (g - bdry k _ w) = z := by rw [map_sub, bdry_bdry, sub_zero, hgz]
  generalize g - bdry k _ w = g at hgw hgz'
  obtain ⟨S, c, hS, hc, hcyc, hg'⟩ := exists_decomp (mix_closed _ _ _) (Nat.succ_pos n) hgw
    (by rw [hgz']; exact hzX)
  -- the first entries that are left are vectors
  have hf : ∀ σ ∈ S, ∃ f ∈ Finsupp.supported k k (lev (mix (pairs A B) ∅ C) (n + 1)),
      bdry k _ f = c σ ∧ bdry k _ (app k σ (c σ)) = c σ := by
    intro σ hσ
    obtain ⟨⟨hσm, hlen⟩, x, hx, hxX⟩ := hS σ hσ
    obtain ⟨y, rfl⟩ := List.length_eq_one_iff.1 hlen
    obtain rfl : x = y := by simpa using hx
    have hxA := hσm.1 x hx
    rcases x with x | e
    · exact absurd hxA hxX
    obtain ⟨⟨ε, hε, hεe⟩, -⟩ := hσm.2.2
    have hc' := hc _ hσ
    rw [lk_mix_inl le_rfl hσm] at hc'
    have hsub' : lev (mix (pairs (A ⊓ kerL [(.inr e : Vert R M)]) (B ⊓ annP [.inr e])) ∅
        (annL C ([(.inr e : Vert R M)].map vec))) (n + 1 - (0 + 1)) ⊆
        lev (mix (pairs A B) ∅ (C ⊓ ann e)) n :=
      lev_mono (mix_mono (pairs_mono inf_le_left inf_le_left) le_rfl le_rfl) _
    obtain ⟨f, hf, hfc⟩ := exists_absorb k hR hC hn ih h hxA hε hεe
      (Finsupp.supported_mono hsub' hc') (hcyc _ hσ)
    exact ⟨f, hf, hfc, by rw [bdry_cons, hcyc _ hσ, map_zero, sub_zero]⟩
  choose! f hf hfc hac using hf
  have hgs : lev (mix (pairs A B) (A : Set M) C) (n + 1) ∩
      tailIn (verts (pairs A B) (∅ : Set M)) 0 ⊆ lev (mix (pairs A B) ∅ C) (n + 1) :=
    fun l hl => ⟨hinl hl.1.1 fun x hx => hl.2 x (by simpa using hx), hl.1.2⟩
  refine ⟨(g - ∑ σ ∈ S, app k σ (c σ)) + ∑ σ ∈ S, f σ,
    add_mem (Finsupp.supported_mono hgs hg') (sum_mem hf), ?_⟩
  rw [map_add, map_sub, hgz', map_sum, map_sum, Finset.sum_congr rfl hac, Finset.sum_congr rfl hfc]
  abel

/-! ### The complex of pairs -/

/-- Pairwise orthogonal pairs have unimodular vectors. -/
theorem unim_of_simplex (l : List (M × (M →ₗ[R] R))) :
    ∀ {C : Submodule Rᵐᵒᵖ (M →ₗ[R] R)}, (∀ x ∈ l, x.2 ∈ C ∧ x.2 x.1 = 1) → l.Pairwise Orth →
      Unim C (l.map Prod.fst) := by
  induction l with
  | nil => exact fun _ _ => trivial
  | cons x l ih =>
    intro C h1 h2
    rw [List.pairwise_cons] at h2
    have hx := h1 x (by simp)
    exact ⟨⟨x.2, hx⟩, ih (fun y hy => ⟨⟨(h1 y (by simp [hy])).1, (h2.1 y hy).2⟩,
      (h1 y (by simp [hy])).2⟩) h2.2⟩

/-- **The complex of split unimodular frames is acyclic in a range**, over a ring of stable range
`s`. -/
theorem acyclic_pairs_of_stableRange {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R) {n : ℕ}
    (h : HasFrame A B (2 * n + s)) : Acyclic k Orth (pairs A B) n := by
  have key := (acyc_mix_pairs k hs hR n A B B le_rfl h).map
    (T' := {l | (∀ x ∈ l, x ∈ pairs A B) ∧ l.Pairwise Orth})
    (Sum.elim id fun _ => 0 : Vert R M → M × (M →ₗ[R] R)) Sum.inl ?_ ?_ ?_
  · have hl : ∀ m, simplices Orth (pairs A B) m =
        lev {l | (∀ x ∈ l, x ∈ pairs A B) ∧ l.Pairwise Orth} m := fun m => by
      ext l; simp only [simplices, lev, Set.mem_setOf_eq, and_assoc]
    intro z hz h0
    rw [hl] at hz ⊢
    exact key z hz h0
  · rintro l ⟨h1, h2, -⟩
    refine ⟨fun x hx => ?_, List.pairwise_map.2 (h2.imp_of_mem fun {a b} ha hb hab => ?_)⟩
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      have := h1 y hy
      rcases y with y | y
      · exact this
      · exact this.elim
    · have ha := h1 a ha
      have hb := h1 b hb
      rcases a with a | a
      · rcases b with b | b
        · exact hab
        · exact hb.elim
      · exact ha.elim
  · rintro l ⟨h1, h2⟩
    refine ⟨fun x hx => ?_, List.pairwise_map.2 h2, ?_⟩
    · obtain ⟨y, hy, rfl⟩ := List.mem_map.1 hx
      exact h1 y hy
    · rw [List.map_map]
      exact unim_of_simplex l (fun x hx => (h1 x hx).2) h2
  · rintro l -
    rw [List.map_map]
    exact List.map_id l

/-! ### Transitivity -/

/-- Products of swaps act transitively on the pairs. -/
theorem exists_swaps_smul_eq_of_stableRange {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R)
    (h : HasFrame A B (s + 2)) {x y : M × (M →ₗ[R] R)} (hx : x ∈ pairs A B)
    (hy : y ∈ pairs A B) : ∃ g ∈ swaps (pairs A B), g • x = y := by
  have hp := (acyclic_pairs_of_stableRange ℤ hs hR (n := 1) (h.of_le (by omega))).reflTransGen hx hy
  induction hp with
  | refl => exact ⟨1, one_mem _, one_smul _ _⟩
  | tail _ hbc ih =>
    obtain ⟨g, hg, rfl⟩ := ih hbc.1
    have ho : Orth (g • x) _ := hbc.2.2.elim id Orth.symm
    exact ⟨swap _ _ hbc.1.2.2 hbc.2.1.2.2 ho * g, mul_mem (Subgroup.subset_closure
      ⟨_, hbc.1, _, hbc.2.1, _, _, _, rfl⟩) hg, by rw [mul_smul, swap_smul_left]⟩

/-- **Products of swaps act transitively on the simplices of a given length**, in a range. -/
theorem exists_swaps_map_eq_of_stableRange {s : ℕ} (hs : 1 ≤ s) (hR : StableRange s R) (n : ℕ) :
    ∀ {A : Submodule R M} {B : Submodule Rᵐᵒᵖ (M →ₗ[R] R)} (_ : HasFrame A B (n + s + 1))
      {σ τ : List (M × (M →ₗ[R] R))} (_ : σ ∈ simplices Orth (pairs A B) n)
      (_ : τ ∈ simplices Orth (pairs A B) n), ∃ g ∈ swaps (pairs A B), σ.map (g • ·) = τ := by
  induction n with
  | zero =>
    intro A B _ σ τ hσ hτ
    obtain rfl : σ = [] := List.length_eq_zero_iff.1 hσ.2.2
    obtain rfl : τ = [] := List.length_eq_zero_iff.1 hτ.2.2
    exact ⟨1, one_mem _, rfl⟩
  | succ n ih =>
    intro A B h σ τ hσ hτ
    obtain ⟨x, σ, rfl⟩ : ∃ x σ', σ = x :: σ' :=
      List.exists_cons_of_ne_nil fun h => by have := hσ.2.2; simp [h] at this
    obtain ⟨y, τ, rfl⟩ : ∃ x σ', τ = x :: σ' :=
      List.exists_cons_of_ne_nil fun h => by have := hτ.2.2; simp [h] at this
    obtain ⟨hy, hyτ, hτ'⟩ := cons_mem_simplices.1 hτ
    obtain ⟨g, hg, hgx⟩ := exists_swaps_smul_eq_of_stableRange hs hR (h.of_le (by omega))
      (hσ.1 x (by simp)) hy
    have hgσ := smul_mem_simplices g (fun z => (swaps_smul_mem_iff hg z).2) hσ
    rw [List.map_cons, hgx] at hgσ
    obtain ⟨-, hyσ, hσ'⟩ := cons_mem_simplices.1 hgσ
    have h3 : HasFrame (A ⊓ LinearMap.ker y.2) (B ⊓ ann y.1) (n + s + 1) :=
      (HasFrame.ann hR (by omega) (h.of_le (by omega)) hy.2.1 hy.2.2).project hy.1 hy.2.2
        fun φ hφ => hφ.2
    obtain ⟨g', hg', hgg⟩ := ih h3
      ⟨fun z hz => mem_pairs_orth.2 ⟨hσ'.1 z hz, hyσ z hz⟩, hσ'.2⟩
      ⟨fun z hz => mem_pairs_orth.2 ⟨hτ'.1 z hz, hyτ z hz⟩, hτ'.2⟩
    refine ⟨g' * g, mul_mem (swaps_mono (pairs_mono inf_le_left inf_le_left) hg') hg, ?_⟩
    have h4 : g' • y = y := swaps_smul_eq (fun z hz => (mem_pairs_orth.1 hz).2.symm) hg'
    rw [List.map_cons, mul_smul, hgx, h4, ← hgg, List.map_map]
    simp [mul_smul]

end UnimodularPair
