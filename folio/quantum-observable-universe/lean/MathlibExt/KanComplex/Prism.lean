import MathlibExt.KanComplex.HomotopyGroup

/-!
# Prisms over the simplices of a Kan complex

Let `E` be a family of sets of simplices of a Kan complex `X`, closed under faces and degeneracies.
Suppose that every vertex is joined by an edge to one in `E`, and that every simplex `r` with faces in
`E` is homotopic, relative to its faces, to a simplex in `E` (`SSet.Deformation`). Then every simplex
of `X` can be moved to one in `E`, compatibly with the faces, and without moving the simplices in `E`.

The motion of an `n`-simplex `σ` is a map of the prism `Δⁿ × I`, that is, a sequence of `n + 1`
simplices `H 0, …, H n` of dimension `n + 1`, with the relations of a simplicial homotopy between
their faces (May, *Simplicial objects in algebraic topology*, Definition 5.1). The main result is
`SSet.Deformation.exists_prisms`. The prisms are constructed by induction on `n`, and for each `n` by
filling one horn after the other. The last horn is filled a second time to bring the end into `E`.

Faces and degeneracies are indexed by natural numbers here: `SSet.face i z` and `SSet.degen i z`.
-/

set_option autoImplicit false

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

variable {X : SSet.{u}}

/-- The face with number `i`, and the last face if `i` is too large. -/
def face {n : ℕ} (i : ℕ) (z : X _⦋n + 1⦌) : X _⦋n⦌ := X.δ ⟨min i (n + 1), by omega⟩ z

theorem face_eq {n : ℕ} {i : ℕ} (hi : i < n + 2) (z : X _⦋n + 1⦌) : face i z = X.δ ⟨i, hi⟩ z := by
  simp only [face, min_eq_left (Nat.le_of_lt_succ hi)]

theorem face_face {n i j : ℕ} (h : i ≤ j) (hj : j < n + 2) (z : X _⦋n + 2⦌) :
    face i (face (j + 1) z) = face j (face i z) := by
  rw [face_eq (show i < n + 2 by omega), face_eq (show j + 1 < n + 3 by omega), face_eq hj,
    face_eq (show i < n + 3 by omega)]
  exact δ_δ (i := ⟨i, by omega⟩) (j := ⟨j, hj⟩) h z

/-- The degeneracy with number `i`, and the last one if `i` is too large. -/
def degen {n : ℕ} (i : ℕ) (z : X _⦋n⦌) : X _⦋n + 1⦌ := X.σ ⟨min i n, by omega⟩ z

theorem degen_eq {n : ℕ} {i : ℕ} (hi : i < n + 1) (z : X _⦋n⦌) : degen i z = X.σ ⟨i, hi⟩ z := by
  simp only [degen, min_eq_left (Nat.le_of_lt_succ hi)]

theorem face_degen_self {n j : ℕ} (hj : j < n + 1) (z : X _⦋n⦌) : face j (degen j z) = z := by
  rw [degen_eq hj, face_eq (by omega)]
  exact CategoryTheory.types_congr_hom (SimplicialObject.δ_comp_σ_self X (i := ⟨j, hj⟩)) z

theorem face_degen_succ {n j : ℕ} (hj : j < n + 1) (z : X _⦋n⦌) : face (j + 1) (degen j z) = z := by
  rw [degen_eq hj, face_eq (by omega)]
  exact CategoryTheory.types_congr_hom (SimplicialObject.δ_comp_σ_succ X (i := ⟨j, hj⟩)) z

theorem face_degen_lt {n i j : ℕ} (h : i ≤ j) (hj : j < n + 1) (z : X _⦋n + 1⦌) :
    face i (degen (j + 1) z) = degen j (face i z) := by
  rw [degen_eq (show j + 1 < n + 2 by omega), face_eq (show i < n + 3 by omega), degen_eq hj,
    face_eq (show i < n + 2 by omega)]
  exact CategoryTheory.types_congr_hom (SimplicialObject.δ_comp_σ_of_le X (i := ⟨i, by omega⟩) (j := ⟨j, hj⟩) h) z

theorem face_degen_gt {n i j : ℕ} (h : j < i) (hi : i < n + 2) (z : X _⦋n + 1⦌) :
    face (i + 1) (degen j z) = degen j (face i z) := by
  rw [degen_eq (show j < n + 2 by omega), face_eq (show i + 1 < n + 3 by omega),
    degen_eq (show j < n + 1 by omega), face_eq hi]
  exact CategoryTheory.types_congr_hom (SimplicialObject.δ_comp_σ_of_gt X (i := ⟨i, hi⟩) (j := ⟨j, by omega⟩) h) z

theorem HornFilling.fill_face [HornFilling X] {n k : ℕ} (hk : k < n + 3) (y : ℕ → X _⦋n + 1⦌)
    (h : ∀ i j, i ≤ j → j < n + 2 → i ≠ k → j + 1 ≠ k → face i (y (j + 1)) = face j (y i)) :
    ∃ z : X _⦋n + 2⦌, ∀ i < n + 3, i ≠ k → face i z = y i := by
  obtain ⟨z, hz⟩ := HornFilling.fill n ⟨k, hk⟩ (fun i => y i) fun i j hij h₁ h₂ => by
    have := h i j hij j.2 (fun h => h₁ (Fin.ext h)) (fun h => h₂ (Fin.ext h))
    rwa [face_eq i.2, face_eq j.2] at this
  exact ⟨z, fun i hi hik => (face_eq hi z).trans (hz ⟨i, hi⟩ fun h => hik (congrArg Fin.val h))⟩

/-- The relations for a prism over `σ`: a sequence of simplices `H 0, …, H n`, where `h` gives the
prisms over the faces of `σ`. -/
structure IsPrism {n : ℕ} (h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌) (σ : X _⦋n + 1⦌) (H : ℕ → X _⦋n + 2⦌)
    (m : ℕ) : Prop where
  zero : face 0 (H 0) = σ
  succ : ∀ j < m, face (j + 1) (H (j + 1)) = face (j + 1) (H j)
  lt : ∀ j ≤ m, ∀ i < j, face i (H j) = h (face i σ) (j - 1)
  gt : ∀ j ≤ m, ∀ i, j < i → i < n + 2 → face (i + 1) (H j) = h (face i σ) j

/-- The relations between two simplices of a prism, without the relations with other prisms. -/
structure IsChain {n : ℕ} (h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌) : Prop where
  zero : ∀ σ, face 0 (h σ 0) = σ
  succ : ∀ σ, ∀ j < n, face (j + 1) (h σ (j + 1)) = face (j + 1) (h σ j)

/-- The prisms over the faces of a simplex agree over the common faces. -/
structure IsCompatible {n : ℕ} (h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌) : Prop where
  lt : ∀ (σ : X _⦋n + 1⦌) (j a b : ℕ), a ≤ b → b < j → j ≤ n →
    face a (h (face (b + 1) σ) j) = face b (h (face a σ) j)
  mid : ∀ (σ : X _⦋n + 1⦌) (j a b : ℕ), a ≤ j → j < b → b ≤ n →
    face a (h (face (b + 1) σ) (j + 1)) = face (b + 1) (h (face a σ) j)
  gt : ∀ (σ : X _⦋n + 1⦌) (j a b : ℕ), j < a → a ≤ b → b ≤ n →
    face (a + 1) (h (face (b + 1) σ) j) = face (b + 1) (h (face a σ) j)

theorem exists_prism [HornFilling X] {n : ℕ} {h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌} (h₁ : IsChain h)
    (h₂ : IsCompatible h) (σ : X _⦋n + 1⦌) (m : ℕ) (hm : m ≤ n + 1) : ∃ H, IsPrism h σ H m := by
  induction m with
  | zero =>
    obtain ⟨z, hz⟩ := HornFilling.fill_face (X := X) (n := n) (k := 1) (by omega)
      (fun i => if i = 0 then σ else h (face (i - 1) σ) 0) fun i j hij hj hi hj' => by
        rcases i with _ | _ | i
        · obtain ⟨j, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
          simp [h₁.zero]
        · exact absurd rfl hi
        · obtain ⟨j, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
          simpa using h₂.gt σ 0 (i + 1) j (by omega) (by omega) (by omega)
    refine ⟨fun _ => z, ⟨by simpa using hz 0 (by omega) (by omega), fun j hj => absurd hj (by omega),
      fun j hj i hi => absurd hi (by omega), fun j hj i hi hi' => ?_⟩⟩
    obtain rfl : j = 0 := by omega
    simpa using hz (i + 1) (by omega) (by omega)
  | succ m ih =>
    obtain ⟨H, hH⟩ := ih (by omega)
    obtain ⟨z, hz⟩ := HornFilling.fill_face (X := X) (n := n) (k := m + 2) (by omega)
      (fun i => if i ≤ m then h (face i σ) m else if i = m + 1 then face (m + 1) (H m) else
        h (face (i - 1) σ) (m + 1)) fun i j hij hj hi hj' => by
        beta_reduce
        rcases Nat.lt_or_ge j m with h₃ | h₃
        · rw [if_pos (by omega), if_pos (by omega)]
          exact h₂.lt σ m i j hij h₃ (by omega)
        rcases h₃.eq_or_lt with rfl | h₃
        · rw [if_neg (by omega), if_pos rfl, if_pos hij, face_face hij (by omega)]
          rcases hij.eq_or_lt with rfl | hij
          · rcases i with _ | i
            · rw [hH.zero, h₁.zero]
            · rw [hH.succ i (by omega), ← face_face le_rfl (by omega),
                hH.gt i (by omega) (i + 1) (by omega) (by omega), h₁.succ _ i (by omega)]
          · obtain ⟨m, rfl⟩ : ∃ l, m = l + 1 := ⟨m - 1, by omega⟩
            rw [hH.lt _ le_rfl i hij, Nat.add_sub_cancel, h₁.succ _ m (by omega)]
        · obtain ⟨j, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
          rw [if_neg (by omega), if_neg (by omega), Nat.add_sub_cancel]
          by_cases h₄ : i ≤ m
          · rw [if_pos h₄]
            exact h₂.mid σ m i j h₄ (by omega) (by omega)
          rw [if_neg h₄]
          by_cases h₅ : i = m + 1
          · subst h₅
            rw [if_pos rfl, ← face_face (by omega) (by omega),
              hH.gt m le_rfl (j + 1) (by omega) (by omega), h₁.succ _ m (by omega)]
          · obtain ⟨i, rfl⟩ : ∃ l, i = l + 1 := ⟨i - 1, by omega⟩
            rw [if_neg h₅, Nat.add_sub_cancel]
            exact h₂.gt σ (m + 1) i j (by omega) (by omega) (by omega)
    refine ⟨Function.update H (m + 1) z, ⟨?_, fun j hj => ?_, fun j hj i hi => ?_,
      fun j hj i hi hi' => ?_⟩⟩
    · rw [Function.update_of_ne (by omega), hH.zero]
    · rw [Function.update_of_ne (show j ≠ m + 1 by omega)]
      by_cases h : j = m
      · subst h
        rw [Function.update_self, hz _ (by omega) (by omega), if_neg (by omega), if_pos rfl]
      · rw [Function.update_of_ne (by omega), hH.succ j (by omega)]
    · by_cases h : j = m + 1
      · subst h
        rw [Function.update_self, hz _ (by omega) (by omega), if_pos (by omega), Nat.add_sub_cancel]
      · rw [Function.update_of_ne h, hH.lt j (by omega) i hi]
    · by_cases h : j = m + 1
      · subst h
        rw [Function.update_self, hz _ (by omega) (by omega), if_neg (by omega), if_neg (by omega),
          Nat.add_sub_cancel]
      · rw [Function.update_of_ne h, hH.gt j (by omega) i hi hi']

/-- The prisms of one dimension higher satisfy the relations again. -/
theorem IsPrism.isChain {n : ℕ} {h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌} {H : X _⦋n + 1⦌ → ℕ → X _⦋n + 2⦌}
    (hH : ∀ σ, IsPrism h σ (H σ) (n + 1)) : IsChain H where
  zero σ := (hH σ).zero
  succ σ := (hH σ).succ

theorem IsPrism.isCompatible {n : ℕ} {h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌}
    {H : X _⦋n + 1⦌ → ℕ → X _⦋n + 2⦌} (hH : ∀ σ, IsPrism h σ (H σ) (n + 1)) : IsCompatible H where
  lt σ j a b hab hb hj := by
    rw [(hH _).lt j hj a (by omega), (hH _).lt j hj b hb, face_face hab (by omega)]
  mid σ j a b ha hj hb := by
    rw [(hH _).lt (j + 1) (by omega) a (by omega), (hH _).gt j (by omega) b hj (by omega),
      face_face (by omega) (by omega), Nat.add_sub_cancel]
  gt σ j a b ha hab hb := by
    rw [(hH _).gt j (by omega) a ha (by omega), (hH _).gt j (by omega) b (by omega) (by omega),
      face_face hab (by omega)]

/-- A family of sets of simplices to which all simplices can be moved. -/
structure Deformation (X : SSet.{u}) where
  /-- The simplices of the family. -/
  carrier (n : ℕ) : Set (X _⦋n⦌)
  face_mem {n : ℕ} {z : X _⦋n + 1⦌} (h : z ∈ carrier (n + 1)) (i : ℕ) : face i z ∈ carrier n
  exists_edge (v : X _⦋0⦌) : ∃ e : X _⦋1⦌, face 0 e = v ∧ face 1 e ∈ carrier 0
  exists_homotopy {n : ℕ} (r : X _⦋n + 1⦌) (h : ∀ i < n + 2, face i r ∈ carrier n) :
    ∃ t : X _⦋n + 2⦌, face (n + 2) t = r ∧ face (n + 1) t ∈ carrier (n + 1) ∧
      ∀ i ≤ n, face i t = degen n (face i r)

namespace Deformation

variable (E : Deformation X)

/-- The prisms end in `E`, and they are constant on `E`. -/
structure IsGood {n : ℕ} (h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌) : Prop where
  end_mem : ∀ σ, face (n + 1) (h σ n) ∈ E.carrier n
  const : ∀ σ ∈ E.carrier n, ∀ j ≤ n, h σ j = degen j σ

variable {E}

theorem isPrism_const {n : ℕ} {h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌} (h₃ : E.IsGood h) {σ : X _⦋n + 1⦌}
    (hσ : σ ∈ E.carrier (n + 1)) : IsPrism h σ (fun j => degen j σ) (n + 1) where
  zero := face_degen_self (by omega) σ
  succ j hj := by rw [face_degen_self (by omega), face_degen_succ (by omega)]
  lt j hj i hi := by
    obtain ⟨j, rfl⟩ : ∃ l, j = l + 1 := ⟨j - 1, by omega⟩
    rw [Nat.add_sub_cancel, face_degen_lt (by omega) (by omega),
      h₃.const _ (E.face_mem hσ i) j (by omega)]
  gt j hj i hi hi' := by
    rw [face_degen_gt hi hi', h₃.const _ (E.face_mem hσ i) j (by omega)]

theorem exists_good_prism [HornFilling X] {n : ℕ} {h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌} (h₁ : IsChain h)
    (h₂ : IsCompatible h) (h₃ : E.IsGood h) (σ : X _⦋n + 1⦌) :
    ∃ H, IsPrism h σ H (n + 1) ∧ face (n + 2) (H (n + 1)) ∈ E.carrier (n + 1) ∧
      (σ ∈ E.carrier (n + 1) → ∀ j ≤ n + 1, H j = degen j σ) := by
  by_cases hσ : σ ∈ E.carrier (n + 1)
  · exact ⟨_, isPrism_const h₃ hσ, by rwa [face_degen_succ (by omega)], fun _ _ _ => rfl⟩
  obtain ⟨H, hH⟩ := exists_prism h₁ h₂ σ (n + 1) le_rfl
  obtain ⟨t, ht, ht', hts⟩ := E.exists_homotopy (face (n + 2) (H (n + 1))) fun i hi => by
    rw [face_face (by omega) (by omega)]
    by_cases h : i = n + 1
    · subst h
      rw [hH.succ n (by omega), ← face_face le_rfl (by omega),
        hH.gt n (by omega) (n + 1) (by omega) (by omega)]
      exact h₃.end_mem _
    · rw [hH.lt (n + 1) le_rfl i (by omega)]
      exact h₃.end_mem _
  obtain ⟨w, hw⟩ := HornFilling.fill_face (X := X) (n := n + 1) (k := n + 1) (by omega)
    (fun i => if i ≤ n then degen n (face i (H (n + 1))) else if i = n + 2 then H (n + 1) else t)
    fun i j hij hj hi hj' => by
      beta_reduce
      rcases lt_trichotomy j n with h | rfl | h
      · obtain ⟨n, rfl⟩ : ∃ l, n = l + 1 := ⟨n - 1, by omega⟩
        rw [if_pos (by omega), if_pos (by omega), face_degen_lt (by omega) (by omega),
          face_degen_lt (by omega) (by omega), face_face hij (by omega)]
      · exact absurd rfl hj'
      rw [if_neg (by omega)]
      by_cases h' : j = n + 1
      · subst h'
        rw [if_pos rfl, if_pos (by omega), face_degen_succ (by omega)]
      obtain rfl : j = n + 2 := by omega
      rw [if_neg (by omega)]
      by_cases h' : i ≤ n
      · rw [if_pos h', hts i h', face_face (by omega) (by omega), face_degen_gt (by omega) (by omega)]
      · obtain rfl : i = n + 2 := by omega
        rw [if_neg (by omega), if_pos rfl, ht]
  have h₄ (i : ℕ) (hi : i ≤ n + 1) : face i (face (n + 1) w) = face i (H (n + 1)) := by
    by_cases h : i = n + 1
    · subst h
      rw [← face_face le_rfl (by omega), hw (n + 2) (by omega) (by omega), if_neg (by omega),
        if_pos rfl]
    · rw [face_face (by omega) (by omega), hw i (by omega) h, if_pos (by omega),
        face_degen_self (by omega)]
  refine ⟨Function.update H (n + 1) (face (n + 1) w), ⟨?_, fun j hj => ?_, fun j hj i hi => ?_,
    fun j hj i hi hi' => ?_⟩, ?_, fun h => absurd h hσ⟩
  · rw [Function.update_of_ne (by omega), hH.zero]
  · rw [Function.update_of_ne (show j ≠ n + 1 by omega)]
    by_cases h : j = n
    · subst h
      rw [Function.update_self, h₄ _ le_rfl, hH.succ _ hj]
    · rw [Function.update_of_ne (by omega), hH.succ j hj]
  · by_cases h : j = n + 1
    · subst h
      rw [Function.update_self, h₄ i (by omega), hH.lt _ le_rfl i hi]
    · rw [Function.update_of_ne h, hH.lt j hj i hi]
  · rw [Function.update_of_ne (by omega), hH.gt j hj i hi hi']
  · rw [Function.update_self, ← face_face (by omega) (by omega), hw (n + 3) (by omega) (by omega),
      if_neg (by omega), if_neg (by omega)]
    exact ht'

/-- The prisms over all simplices of dimension `n`, with all properties that the induction needs. -/
structure Stage (E : Deformation X) (n : ℕ) where
  /-- The prisms. -/
  h : X _⦋n⦌ → ℕ → X _⦋n + 1⦌
  isChain : IsChain h
  isCompatible : IsCompatible h
  isGood : E.IsGood h

theorem nonempty_stage_zero : Nonempty (Stage E 0) := by
  have : ∀ v : X _⦋0⦌, ∃ e : X _⦋1⦌, face 0 e = v ∧ face 1 e ∈ E.carrier 0 ∧
      (v ∈ E.carrier 0 → e = degen 0 v) := fun v => by
    by_cases hv : v ∈ E.carrier 0
    · exact ⟨degen 0 v, face_degen_self (by omega) v, by rwa [face_degen_succ (by omega)],
        fun _ => rfl⟩
    · obtain ⟨e, he, he'⟩ := E.exists_edge v
      exact ⟨e, he, he', fun h => absurd h hv⟩
  choose e he he' hc using this
  exact ⟨⟨fun v _ => e v, ⟨he, fun _ j hj => absurd hj (by omega)⟩,
    ⟨fun _ _ _ _ _ _ _ => by omega, fun _ _ _ _ _ _ _ => by omega,
      fun _ _ _ _ _ _ _ => by omega⟩,
    ⟨he', fun v hv j hj => by rw [hc v hv, Nat.le_zero.mp hj]⟩⟩⟩

theorem exists_next [HornFilling X] {n : ℕ} (S : Stage E n) :
    ∃ T : Stage E (n + 1), ∀ σ, IsPrism S.h σ (T.h σ) (n + 1) := by
  choose H h₁ h₂ h₃ using exists_good_prism S.isChain S.isCompatible S.isGood
  exact ⟨⟨H, IsPrism.isChain h₁, IsPrism.isCompatible h₁, ⟨h₂, h₃⟩⟩, h₁⟩

variable (E) in
/-- **Every simplex can be moved to `E`, compatibly with the faces.** -/
theorem exists_prisms [HornFilling X] : ∃ h : ∀ n, X _⦋n⦌ → ℕ → X _⦋n + 1⦌,
    (∀ n, IsChain (h n)) ∧ (∀ n, E.IsGood (h n)) ∧ ∀ n σ, IsPrism (h n) σ (h (n + 1) σ) (n + 1) := by
  let S : ∀ n, Stage E n := fun n =>
    Nat.rec nonempty_stage_zero.some (fun _ S => (exists_next S).choose) n
  exact ⟨fun n => (S n).h, fun n => (S n).isChain, fun n => (S n).isGood,
    fun n => (exists_next (S n)).choose_spec⟩

end Deformation

end SSet
