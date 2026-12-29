import MathlibExt.VolumeFormChain
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# The size of the ring of a volume form, and the number of letters

Let `ω` be a form of degree `k` on the letters `X`, over a Noetherian domain. Dimensions are ranks.

* `solution ω k t`: the functions on words of length `t` that obey the laws of `ω` in every pair of
  neighbouring slots. They pair with the part of degree `t` of the ring (`finrank_solution_le`), so the ring
  is at least as large.
* `card_le_two_of_continuum`: a ring with **one** law on its letters grows like a power of the degree only if
  it has at most two letters.
* `card_letters`: if the chain is exact, the number of letters is the rank of the partials of length one.
* `card_le_degree`, `ranks_binomial`, `card_eq_two`, `card_eq_three`: with an exact chain and a ring that
  grows like a power of the degree, there are at most `k` letters, with equality only for the ranks of the
  polynomial ring, and exactly `k` letters for `k = 2` and `k = 3`.
-/

set_option autoImplicit false

namespace MathlibExt.RegularRank

open Module Finset

variable {K : Type*} [CommRing K] {X : Type*} [Fintype X]

/-- The functions on words of length `t` that obey the laws of `ω` in every pair of neighbouring slots. -/
def solution (ω : List X → K) (k t : ℕ) : Submodule K (List X → K) where
  carrier := {f | (∀ w, w.length ≠ t → f w = 0) ∧ ∀ r ∈ L ω k 2, ∀ p s : List X,
    ∑ a, ∑ b, r [a, b] * f (p ++ a :: b :: s) = 0}
  add_mem' {f g} hf hg := ⟨fun w hw => by simp [hf.1 w hw, hg.1 w hw], fun r hr p s => by
    simp [mul_add, Finset.sum_add_distrib, hf.2 r hr p s, hg.2 r hr p s]⟩
  zero_mem' := ⟨fun _ _ => rfl, fun _ _ _ _ => by simp⟩
  smul_mem' c f hf := ⟨fun w hw => by simp [hf.1 w hw], fun r hr p s => by
    have h := hf.2 r hr p s
    simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, ← Finset.mul_sum, h, mul_zero]⟩

/-- All functions that obey the laws, of any length. -/
def allSolution (ω : List X → K) (k : ℕ) : Submodule K (List X → K) where
  carrier := {f | ∀ r ∈ L ω k 2, ∀ p s : List X, ∑ a, ∑ b, r [a, b] * f (p ++ a :: b :: s) = 0}
  add_mem' {f g} hf hg := fun r hr p s => by
    simp [mul_add, Finset.sum_add_distrib, hf r hr p s, hg r hr p s]
  zero_mem' := fun _ _ _ _ => by simp
  smul_mem' c f hf := fun r hr p s => by
    have h := hf r hr p s
    simp only [Pi.smul_apply, smul_eq_mul, mul_left_comm _ c, ← Finset.mul_sum, h, mul_zero]

/-- Fix the last letter. -/
def last (a : X) : (List X → K) →ₗ[K] (List X → K) where
  toFun f := fun w => f (w ++ [a])
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem last_mem {ω : List X → K} {k : ℕ} (a : X) {f : List X → K} (hf : f ∈ allSolution ω k) :
    last a f ∈ allSolution ω k := fun r hr p s => by
  have h := hf r hr p (s ++ [a])
  simpa [last] using h

/-- The ring acts on the solutions: a letter fixes the last letter. -/
noncomputable def shift (ω : List X → K) (k : ℕ) : FormRing ω k →ₐ[K] End K (allSolution ω k) :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K fun a => (last a).restrict fun _ h => last_mem a h, by
    rintro _ _ ⟨hr⟩
    simp only [map_sum, map_smul, map_mul, map_zero, FreeAlgebra.lift_ι_apply]
    refine LinearMap.ext fun f => Subtype.ext (funext fun w => ?_)
    have h := f.2 _ hr w []
    simpa [LinearMap.sum_apply, Finset.sum_apply, last] using h⟩

theorem shift_word (ω : List X → K) (k : ℕ) (w : List X) (f : allSolution ω k) (u : List X) :
    (shift ω k (w.map (FormRing.letter ω k)).prod f : List X → K) u = (f : List X → K) (u ++ w) := by
  induction w generalizing u with
  | nil => simp
  | cons a w ih =>
    have h : shift ω k (FormRing.letter ω k a) = (last a).restrict fun _ h => last_mem a h := by
      simp [shift, FormRing.letter]
    rw [List.map_cons, List.prod_cons, map_mul, End.mul_apply, h]
    change (shift ω k (w.map (FormRing.letter ω k)).prod f : List X → K) (u ++ [a]) = _
    rw [ih]; simp

theorem solution_le (ω : List X → K) (k t : ℕ) : solution ω k t ≤ allSolution ω k := fun _ h => h.2

/-- A solution of length `t` is a functional on the part of degree `t`. -/
noncomputable def pair (ω : List X → K) (k t : ℕ) :
    solution ω k t →ₗ[K] Dual K (part K (FormRing.letter ω k) t) where
  toFun f :=
    { toFun := fun c => (shift ω k c.1 ⟨f.1, solution_le ω k t f.2⟩ : List X → K) []
      map_add' := fun c d => by simp
      map_smul' := fun r c => by simp }
  map_add' f g := by
    ext c
    change (shift ω k c.1 (⟨f.1, solution_le ω k t f.2⟩ + ⟨g.1, solution_le ω k t g.2⟩) : List X → K) [] = _
    rw [map_add]; rfl
  map_smul' r f := by
    ext c
    change (shift ω k c.1 (r • ⟨f.1, solution_le ω k t f.2⟩) : List X → K) [] = _
    rw [map_smul]; rfl

theorem pair_injective (ω : List X → K) (k t : ℕ) : Function.Injective (pair ω k t) := by
  rw [injective_iff_map_eq_zero]
  intro f hf
  refine Subtype.ext (funext fun w => ?_)
  by_cases hw : w.length = t
  · have h := LinearMap.congr_fun hf ⟨(w.map (FormRing.letter ω k)).prod, Submodule.subset_span ⟨w, hw, rfl⟩⟩
    have e := shift_word ω k w ⟨f.1, solution_le ω k t f.2⟩ []
    rw [List.nil_append] at e
    exact e.symm.trans h
  · exact f.2.1 w hw

/-- The solutions of length `t` are functions on finitely many words. -/
instance [IsNoetherianRing K] (ω : List X → K) (k t : ℕ) : Module.Finite K (solution ω k t) := by
  have : Finite {w : List X | w.length = t} := (finite_words (X := X) t).to_subtype
  refine Module.Finite.of_injective ((LinearMap.funLeft K K
    (Subtype.val : {w : List X | w.length = t} → List X)) ∘ₗ (solution ω k t).subtype) fun f g h => ?_
  refine Subtype.ext (funext fun w => ?_)
  by_cases hw : w.length = t
  · exact congrFun h ⟨w, hw⟩
  · rw [f.2.1 w hw, g.2.1 w hw]

variable [IsDomain K]

omit [Fintype X] in
/-- The dual of a module over a domain is not larger than the module. -/
theorem finrank_le_of_dual {M S : Type*} [AddCommGroup M] [Module K M] [Module.Finite K M] [AddCommGroup S]
    [Module K S] (φ : S →ₗ[K] Dual K M) (h : Function.Injective φ) : finrank K S ≤ finrank K M := by
  obtain ⟨b, hb⟩ := exists_linearIndependent_of_le_finrank (R := K) (M := M) le_rfl
  let e : Dual K M →ₗ[K] (Fin (finrank K M) → K) := LinearMap.pi fun i => LinearMap.applyₗ (b i)
  have he : Function.Injective e := by
    rw [injective_iff_map_eq_zero]
    intro f hf
    by_contra hne
    obtain ⟨m, hm⟩ : ∃ m, f m ≠ 0 := by
      by_contra hall; push Not at hall; exact hne (LinearMap.ext hall)
    have li : LinearIndependent K (Fin.cons m b : Fin (finrank K M + 1) → M) := by
      refine hb.finCons' _ _ fun c y hy hc => ?_
      have hy' : f y = 0 := by
        have : Submodule.span K (Set.range b) ≤ LinearMap.ker f := Submodule.span_le.2 (by
          rintro _ ⟨i, rfl⟩; exact congrFun hf i)
        exact this hy
      have := congrArg f hc
      rw [map_add, map_smul, hy', add_zero, map_zero, smul_eq_mul] at this
      exact (mul_eq_zero.1 this).resolve_right hm
    have := li.fintype_card_le_finrank
    simp at this
  simpa using LinearMap.finrank_le_finrank_of_injective (f := e ∘ₗ φ) (he.comp h)

/-- Copies of a module, one for each letter. -/
theorem card_mul_finrank_le [DecidableEq X] {S : Type*} [AddCommGroup S] [Module K S] [Module.Finite K S] :
    Fintype.card X * finrank K S ≤ finrank K (X → S) := by
  obtain ⟨b, hb⟩ := exists_linearIndependent_of_le_finrank (R := K) (M := S) le_rfl
  have := (Pi.linearIndependent_single (fun (_ : X) i => b i) fun _ => hb).fintype_card_le_finrank
  simpa using this

omit [Fintype X] in
/-- The multiples of a function that is not zero. -/
theorem finrank_span_function {ω : List X → K} (h : ω ≠ 0) : finrank K (Submodule.span K {ω}) = 1 := by
  obtain ⟨w, hw⟩ := Function.ne_iff.1 h
  have li : LinearIndependent K fun _ : Fin 1 => ω := LinearIndependent.of_subsingleton' 0 fun c hc =>
    (mul_eq_zero.1 (congrFun hc w)).resolve_right hw
  have e := finrank_span_eq_card li
  rwa [Set.range_const, Fintype.card_fin] at e

/-- **The ring is at least as large as its space of solutions.** -/
theorem finrank_solution_le (ω : List X → K) (k t : ℕ) :
    finrank K (solution ω k t) ≤ finrank K (part K (FormRing.letter ω k) t) :=
  finrank_le_of_dual (M := part K (FormRing.letter ω k) t) (pair ω k t) (pair_injective ω k t)

/-! ## One letter at a time -/

/-- A function on one-letter words. -/
def single1 : (X → K) →ₗ[K] (List X → K) where
  toFun f := fun w => match w with
    | [a] => f a
    | _ => 0
  map_add' f g := by funext w; rcases w with _ | ⟨a, _ | ⟨b, w⟩⟩ <;> simp
  map_smul' c f := by funext w; rcases w with _ | ⟨a, _ | ⟨b, w⟩⟩ <;> simp

theorem card_le_solution_one [IsNoetherianRing K] (ω : List X → K) (k : ℕ) :
    Fintype.card X ≤ finrank K (solution ω k 1) := by
  have hm : ∀ f : X → K, single1 f ∈ solution ω k 1 := fun f => ⟨fun w hw => by
    rcases w with _ | ⟨a, _ | ⟨b, w⟩⟩
    · rfl
    · simp at hw
    · rfl, fun r hr p s => by
    refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => ?_
    have : single1 (K := K) f (p ++ a :: b :: s) = 0 := by
      rcases p with _ | ⟨c, _ | ⟨d, p⟩⟩ <;> rfl
    rw [this, mul_zero]⟩
  have hi : Function.Injective (single1.codRestrict (solution ω k 1) hm) := fun f g h => by
    funext a
    exact congrFun (congrArg Subtype.val h) [a]
  simpa using LinearMap.finrank_le_finrank_of_injective hi

/-- **The letters are independent**: the part of degree one has the letters as basis. -/
theorem finrank_part_one [IsNoetherianRing K] (ω : List X → K) (k : ℕ) :
    finrank K (part K (FormRing.letter ω k) 1) = Fintype.card X := by
  apply le_antisymm
  · have : part K (FormRing.letter ω k) 1 = Submodule.span K (Set.range (FormRing.letter ω k)) := by
      unfold part; congr 1; ext c; constructor
      · rintro ⟨w, hw, rfl⟩
        obtain ⟨a, rfl⟩ := List.length_eq_one_iff.1 hw
        exact ⟨a, by simp⟩
      · rintro ⟨a, rfl⟩; exact ⟨[a], rfl, by simp⟩
    rw [this]; exact finrank_range_le_card _
  · exact (card_le_solution_one ω k).trans (finrank_solution_le ω k 1)

/-! ## One law -/

section OneLaw

variable [IsNoetherianRing K] (ω : List X → K)

omit [Fintype X] in
theorem mem_L_top {r : List X → K} (h : r ∈ L ω 2 2) : ∃ c : K, r = c • ω := by
  have : L ω 2 2 ≤ Submodule.span K {ω} := Submodule.span_le.2 (by
    rintro _ ⟨p, hp, rfl⟩
    obtain rfl : p = [] := List.length_eq_zero_iff.1 (by omega)
    exact Submodule.mem_span_singleton_self _)
  obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 (this h)
  exact ⟨c, hc.symm⟩

/-- What the law says about the last two letters. -/
def lawEnd (t : ℕ) : (X → solution ω 2 (t + 1)) →ₗ[K] solution ω 2 t where
  toFun f := ⟨fun w => ∑ a, ∑ b, ω [a, b] * (f b : List X → K) (w ++ [a]), fun w hw => by
      refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => ?_
      rw [(f b).2.1 _ (by simpa using hw), mul_zero], fun r hr p s => by
      have h : ∀ a b, ∑ c, ∑ d, r [c, d] * (f b : List X → K) (p ++ c :: d :: s ++ [a]) = 0 :=
        fun a b => by simpa using (f b).2.2 r hr p (s ++ [a])
      calc ∑ c, ∑ d, r [c, d] * ∑ a, ∑ b, ω [a, b] * (f b : List X → K) (p ++ c :: d :: s ++ [a])
          = ∑ c, ∑ d, ∑ a, ∑ b, ω [a, b] * (r [c, d] * (f b : List X → K) (p ++ c :: d :: s ++ [a])) := by
            simp only [Finset.mul_sum]
            exact Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun d _ =>
              Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
        _ = ∑ a, ∑ b, ω [a, b] * ∑ c, ∑ d, r [c, d] * (f b : List X → K) (p ++ c :: d :: s ++ [a]) := by
            simp only [Finset.mul_sum]
            rw [Finset.sum_congr rfl fun c _ => Finset.sum_comm, Finset.sum_comm]
            refine Finset.sum_congr rfl fun a _ => ?_
            rw [Finset.sum_congr rfl fun c _ => Finset.sum_comm, Finset.sum_comm]
        _ = 0 := Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => by rw [h, mul_zero]⟩
  map_add' f g := by
    ext w; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by
    ext w; simp [Finset.mul_sum, mul_left_comm]

/-- A family that obeys the law at the end is a solution one letter longer. -/
def glue (t : ℕ) (f : X → solution ω 2 (t + 1)) : List X → K := fun w =>
  match w.reverse with
  | [] => 0
  | b :: u => (f b : List X → K) u.reverse

theorem glue_append (t : ℕ) (f : X → solution ω 2 (t + 1)) (w : List X) (b : X) :
    glue ω t f (w ++ [b]) = (f b : List X → K) w := by simp [glue]

theorem glue_mem (t : ℕ) (f : X → solution ω 2 (t + 1)) (h : lawEnd ω t f = 0) :
    glue ω t f ∈ solution ω 2 (t + 2) := by
  refine ⟨fun w hw => ?_, fun r hr p s => ?_⟩
  · rcases List.eq_nil_or_concat w with rfl | ⟨w, b, rfl⟩
    · rfl
    · rw [List.concat_eq_append, glue_append]; exact (f b).2.1 w (by simp at hw; omega)
  · rcases List.eq_nil_or_concat s with rfl | ⟨s, c, rfl⟩
    · obtain ⟨c, rfl⟩ := mem_L_top ω hr
      have h' : ∑ a, ∑ b, ω [a, b] * (f b : List X → K) (p ++ [a]) = 0 :=
        congrFun (congrArg Subtype.val h) p
      have e : ∀ a b, glue ω t f (p ++ [a, b]) = (f b : List X → K) (p ++ [a]) := fun a b => by
        rw [← glue_append ω t f]; simp
      simp only [e, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum, h', mul_zero]
    · rw [List.concat_eq_append]
      have e : ∀ a b, glue ω t f (p ++ a :: b :: (s ++ [c])) = (f c : List X → K) (p ++ a :: b :: s) :=
        fun a b => by rw [← glue_append ω t f]; simp
      simp only [e]
      exact (f c).2.2 r hr p s

/-- **Each new letter multiplies the size**, up to the one law. -/
theorem size_step [DecidableEq X] (t : ℕ) : Fintype.card X * finrank K (solution ω 2 (t + 1))
    ≤ finrank K (solution ω 2 (t + 2)) + finrank K (solution ω 2 t) := by
  let G : LinearMap.ker (lawEnd ω t) →ₗ[K] solution ω 2 (t + 2) :=
    { toFun := fun f => ⟨glue ω t f.1, glue_mem ω t f.1 f.2⟩
      map_add' := fun f g => Subtype.ext (funext fun w => by
        rcases List.eq_nil_or_concat w with rfl | ⟨w, b, rfl⟩
        · simp [glue]
        · rw [List.concat_eq_append]; simp [glue_append])
      map_smul' := fun c f => Subtype.ext (funext fun w => by
        rcases List.eq_nil_or_concat w with rfl | ⟨w, b, rfl⟩
        · simp [glue]
        · rw [List.concat_eq_append]; simp [glue_append]) }
  have hG : Function.Injective G := fun f g h => by
    refine Subtype.ext (funext fun b => Subtype.ext (funext fun w => ?_))
    have := congrFun (congrArg Subtype.val h) (w ++ [b])
    simpa [G, glue_append] using this
  have h1 := LinearMap.finrank_le_finrank_of_injective hG
  have h2 := LinearMap.finrank_range_add_finrank_ker (lawEnd ω t)
  have h3 := Submodule.finrank_le (LinearMap.range (lawEnd ω t))
  have h4 := card_mul_finrank_le (K := K) (X := X) (S := solution ω 2 (t + 1))
  omega

theorem double [DecidableEq X] (h : 3 ≤ Fintype.card X) (t : ℕ) :
    2 ^ t ≤ finrank K (solution ω 2 (t + 1)) ∧
      finrank K (solution ω 2 t) ≤ finrank K (solution ω 2 (t + 1)) := by
  induction t with
  | zero =>
    have h1 := card_le_solution_one ω 2
    refine ⟨by change 1 ≤ finrank K (solution ω 2 1); omega, ?_⟩
    have h0 : finrank K (solution ω 2 0) ≤ 1 := by
      refine (finrank_solution_le ω 2 0).trans ?_
      have : part K (FormRing.letter ω 2) 0 = Submodule.span K {1} := by
        unfold part; congr 1; ext c; constructor
        · rintro ⟨w, hw, rfl⟩
          obtain rfl := List.length_eq_zero_iff.1 hw; simp
        · rintro rfl; exact ⟨[], rfl, by simp⟩
      rw [this]
      exact (finrank_span_le_card _).trans (by simp)
    change _ ≤ finrank K (solution ω 2 1); omega
  | succ t ih =>
    have h2 := size_step ω t
    have h3 := Nat.mul_le_mul_right (finrank K (solution ω 2 (t + 1))) h
    change _ ≤ finrank K (solution ω 2 (t + 2)) ∧ _ ≤ finrank K (solution ω 2 (t + 2))
    rw [pow_succ]; omega

/-- **One law and growth like a power allow at most two letters.** -/
theorem card_le_two_of_continuum [DecidableEq X] (hc : (formChain ω 2).Continuum) :
    Fintype.card X ≤ 2 := by
  by_contra h
  push Not at h
  obtain ⟨C, d, hC⟩ := hc
  have key : ∀ t : ℕ, 2 ^ t ≤ C * (t + 2) ^ d := fun t =>
    ((double ω h t).1.trans (finrank_solution_le ω 2 (t + 1))).trans (hC (t + 1))
  have lim := tendsto_pow_const_div_const_pow_of_one_lt d (one_lt_two (α := ℝ))
  have lim' := (lim.const_mul ((C : ℝ) * 4)).comp (Filter.tendsto_add_atTop_nat 2)
  rw [mul_zero] at lim'
  obtain ⟨t, ht⟩ := (lim'.eventually (gt_mem_nhds one_pos)).exists
  have k := key t
  have k' : (2 : ℝ) ^ t ≤ C * ((t : ℝ) + 2) ^ d := by exact_mod_cast k
  have hp : (0 : ℝ) < 2 ^ (t + 2) := by positivity
  simp only [Function.comp_apply] at ht
  rw [mul_div_assoc', div_lt_one hp] at ht
  push_cast at ht
  have : (2 : ℝ) ^ (t + 2) = 4 * 2 ^ t := by rw [pow_add]; ring
  nlinarith

end OneLaw

/-! ## Letters and degree -/

section Degree

variable [IsNoetherianRing K] [DecidableEq X] {ω : List X → K} {k : ℕ}

theorem form_ne_zero (h : (formChain ω k).Exact k) : ω ≠ 0 := by
  rintro rfl
  have h0 : finrank K (L (0 : List X → K) k 0) = 1 := h.one_P
  have : L (0 : List X → K) k 0 = ⊥ := by
    unfold L; rw [Submodule.span_eq_bot]; rintro _ ⟨p, _, rfl⟩; rfl
  rw [this, finrank_bot] at h0
  exact zero_ne_one h0

/-- The top partials are the multiples of the form. -/
theorem finrank_top_partial (h : (formChain ω k).Exact k) : finrank K ((formChain ω k).P k) = 1 := by
  have : L ω k k = Submodule.span K {ω} := by
    unfold L; congr 1; ext t; constructor
    · rintro ⟨p, hp, rfl⟩
      obtain rfl : p = [] := List.length_eq_zero_iff.1 (by omega)
      rfl
    · rintro rfl; exact ⟨[], by simp, rfl⟩
  change finrank K (L ω k k) = 1
  rw [this]; exact finrank_span_function (form_ne_zero h)

variable [∀ k t, Module.Free K ((formChain ω k).B t)] [∀ k j, Module.Free K ((formChain ω k).P j)]

/-- **Every letter occurs in the form**: the partials of length one are as many as the letters. -/
theorem card_letters (h : (formChain ω k).Exact k) :
    finrank K ((formChain ω k).P 1) = Fintype.card X := by
  have e := LinearEquiv.finrank_eq (LinearEquiv.ofBijective _ ⟨h.first 0, h.last 0⟩)
  rw [Chain.finrank_part, Chain.finrank_part, h.one_B, h.one_P, mul_one, one_mul] at e
  exact e.trans (finrank_part_one ω k)

/-- **At most as many letters as the degree.** -/
theorem card_le_degree (h : (formChain ω k).Exact k) (hc : (formChain ω k).Continuum) :
    Fintype.card X ≤ k := card_letters h ▸ h.rank_le_degree hc

/-- **Equality only for the ranks of the polynomial ring**, and conversely. -/
theorem ranks_binomial (h : (formChain ω k).Exact k) (hc : (formChain ω k).Continuum) :
    Fintype.card X = k ↔ ∀ j, finrank K ((formChain ω k).P j) = k.choose j :=
  ⟨fun hn => h.ranks_of_eq hc ((card_letters h).trans hn), fun hj => by
    rw [← card_letters h, hj 1, Nat.choose_one_right]⟩

/-- **With as many letters as the degree, the ring has the size of the polynomial ring.** -/
theorem sizes_binomial {m : ℕ} (h : (formChain ω (m + 1)).Exact (m + 1)) (hc : (formChain ω (m + 1)).Continuum)
    (hn : Fintype.card X = m + 1) (t : ℕ) : finrank K ((formChain ω (m + 1)).B t) = (m + t).choose m :=
  h.sizes_of_eq hc ((card_letters h).trans hn) t

/-- **Degree two has two letters.** -/
theorem card_eq_two (h : (formChain ω 2).Exact 2) (hc : (formChain ω 2).Continuum) :
    Fintype.card X = 2 := card_letters h ▸ h.rank_eq_two hc (finrank_top_partial h)

/-- **Degree three has three letters.** -/
theorem card_eq_three (h : (formChain ω 3).Exact 3) (hc : (formChain ω 3).Continuum) :
    Fintype.card X = 3 := card_letters h ▸ h.rank_eq_three hc (finrank_top_partial h)

end Degree

end MathlibExt.RegularRank
