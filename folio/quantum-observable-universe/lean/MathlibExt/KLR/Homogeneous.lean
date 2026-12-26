import MathlibExt.KLR.Algebra
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Submodule.Basic
import Mathlib.LinearAlgebra.Pi

/-!
# The homogeneous module of the level-one KLR algebra of type `A_∞`

The functions on the admissible words with the letters `α` form a module over
`LevelOneKLRAlgebra k α`:
`e(i)` restricts to the word `i`, dots act by `0`, and `ψ_r` exchanges the letters in places `r` and
`r + 1` when they are at distance at least two and acts by `0` when they are not. (These are the
homogeneous representations of Kleshchev and Ram.) So the relations do not force `e(i) = 0` for any
admissible word: over a nontrivial ring, `e(i) ≠ 0` exactly when `i` is admissible.
-/

set_option autoImplicit false

namespace MathlibExt.KLR

/-- A particle moves to `x`: the site `x` becomes full and `x - 1` empty. -/
def move (d : ℤ → Bool) (x : ℤ) : ℤ → Bool :=
  fun z => if z = x then true else if z = x - 1 then false else d z

/-- Every letter of the word is a possible move, starting from the configuration `d`. -/
def AdmFrom : (ℤ → Bool) → List ℤ → Prop
  | _, [] => True
  | d, x :: v => (d (x - 1) = true ∧ d x = false) ∧ AdmFrom (move d x) v

theorem admFrom_append (d : ℤ → Bool) (u v : List ℤ) :
    AdmFrom d (u ++ v) ↔ AdmFrom d u ∧ AdmFrom (u.foldl move d) v := by
  induction u generalizing d with
  | nil => simp [AdmFrom]
  | cons x u ih => simp [AdmFrom, ih, and_assoc]

theorem config_eq (u : List ℤ) : config u = u.foldl move (fun z => decide (z < 0)) := rfl

theorem admissible_iff (i : List ℤ) : Admissible i ↔ AdmFrom (fun z => decide (z < 0)) i := by
  constructor
  · induction i using List.reverseRecOn with
    | nil => intro _; trivial
    | append_singleton u x ih =>
      intro h
      rw [admFrom_append, ← config_eq]
      exact ⟨ih h.of_append, h u x [] rfl, trivial⟩
  · rintro h u x v rfl
    rw [admFrom_append, ← config_eq] at h
    exact h.2.1

/-- The letters `x` and `z` are at distance at least two. -/
def Far (x z : ℤ) : Prop := x ≠ z ∧ z ≠ x + 1 ∧ x ≠ z + 1

instance (x z : ℤ) : Decidable (Far x z) := by unfold Far; infer_instance

theorem Far.symm {x z : ℤ} (h : Far x z) : Far z x := ⟨h.1.symm, h.2.2, h.2.1⟩

theorem admFrom_swap {d : ℤ → Bool} {x z : ℤ} {v : List ℤ} (h : Far x z)
    (hd : AdmFrom d (x :: z :: v)) : AdmFrom d (z :: x :: v) := by
  obtain ⟨h0, h1, h2⟩ := h
  have hm : move (move d x) z = move (move d z) x := by
    funext w
    unfold move
    split_ifs <;> first | rfl | omega
  simp only [AdmFrom, hm] at hd ⊢
  obtain ⟨⟨a, b⟩, ⟨c, e⟩, f⟩ := hd
  unfold move at c e ⊢
  rw [if_neg (by omega), if_neg (by omega)] at c e
  refine ⟨⟨c, e⟩, ⟨?_, ?_⟩, f⟩ <;> rw [if_neg (by omega), if_neg (by omega)] <;> assumption

theorem Admissible.swap {u v : List ℤ} {x z : ℤ} (h : Far x z)
    (hi : Admissible (u ++ x :: z :: v)) : Admissible (u ++ z :: x :: v) := by
  rw [admissible_iff, admFrom_append] at hi ⊢
  exact ⟨hi.1, admFrom_swap h hi.2⟩

/-- No admissible word repeats a letter at once. -/
theorem not_admissible_eq (u v : List ℤ) (x : ℤ) : ¬ Admissible (u ++ x :: x :: v) := by
  rw [admissible_iff, admFrom_append]
  simp [AdmFrom, move]

/-- No admissible word contains `x, x + 1, x`. -/
theorem not_admissible_up (u v : List ℤ) (x : ℤ) :
    ¬ Admissible (u ++ x :: (x + 1) :: x :: v) := by
  rw [admissible_iff, admFrom_append]
  rintro ⟨-, -, -, ⟨h, -⟩, -⟩
  unfold move at h
  rw [if_neg (by omega), if_neg (by omega), if_neg (by omega), if_pos rfl] at h
  exact Bool.false_ne_true h

/-- No admissible word contains `x + 1, x, x + 1`. -/
theorem not_admissible_down (u v : List ℤ) (x : ℤ) :
    ¬ Admissible (u ++ (x + 1) :: x :: (x + 1) :: v) := by
  rw [admissible_iff, admFrom_append]
  rintro ⟨-, -, -, ⟨-, h⟩, -⟩
  unfold move at h
  rw [if_neg (by omega), if_neg (by omega), if_pos rfl] at h
  exact Bool.false_ne_true h.symm

theorem not_admissible_cons {x : ℤ} (v : List ℤ) (hx : x ≠ 0) : ¬ Admissible (x :: v) := by
  rw [admissible_iff]
  rintro ⟨⟨a, b⟩, -⟩
  rw [decide_eq_true_iff] at a
  rw [decide_eq_false_iff_not] at b
  omega

/-! ## The exchange of two letters -/

/-- The word with the letters in places `r` and `r + 1` exchanged, if they are at distance at least
two. -/
def swp : ℕ → List ℤ → Option (List ℤ)
  | 0, x :: z :: v => if Far x z then some (z :: x :: v) else none
  | r + 1, x :: v => (swp r v).map (x :: ·)
  | _, _ => none

theorem swp_append (u v : List ℤ) (x z : ℤ) :
    swp u.length (u ++ x :: z :: v) = if Far x z then some (u ++ z :: x :: v) else none := by
  induction u with
  | nil => rfl
  | cons c u ih =>
    simp only [List.length_cons, List.cons_append, swp, ih]
    split_ifs <;> rfl

theorem swp_append' (u v : List ℤ) (c x z : ℤ) : swp (u.length + 1) (u ++ c :: x :: z :: v)
    = if Far x z then some (u ++ c :: z :: x :: v) else none := by
  simpa using swp_append (u ++ [c]) v x z

theorem swp_spec {r : ℕ} {i j : List ℤ} (h : swp r i = some j) :
    ∃ u x z v, r = u.length ∧ i = u ++ x :: z :: v ∧ j = u ++ z :: x :: v ∧ Far x z := by
  induction r generalizing i j with
  | zero =>
    match i, h with
    | x :: z :: v, h =>
      simp only [swp] at h
      split_ifs at h with hf
      exact ⟨[], x, z, v, rfl, rfl, (Option.some.inj h).symm, hf⟩
  | succ r ih =>
    match i, h with
    | c :: w, h =>
      simp only [swp, Option.map_eq_some_iff] at h
      obtain ⟨j', h', rfl⟩ := h
      obtain ⟨u, x, z, v, rfl, rfl, rfl, hf⟩ := ih h'
      exact ⟨c :: u, x, z, v, rfl, rfl, rfl, hf⟩

theorem swp_eq_none {r : ℕ} {i : List ℤ} (h : i.length ≤ r + 1) : swp r i = none := by
  induction r generalizing i with
  | zero =>
    match i, h with
    | [], _ => rfl
    | [_], _ => rfl
  | succ r ih =>
    match i, h with
    | [], _ => rfl
    | c :: w, h => simp [swp, ih (i := w) (by simpa using h)]

theorem swp_comm {r s : ℕ} (h : r + 1 < s) (i : List ℤ) :
    (swp r i).bind (swp s) = (swp s i).bind (swp r) := by
  induction r generalizing s i with
  | zero =>
    obtain ⟨s, rfl⟩ : ∃ t, s = t + 2 := ⟨s - 2, by omega⟩
    match i with
    | [] => rfl
    | [_] => rfl
    | x :: z :: v =>
      simp only [swp]
      cases hv : swp s v <;> split_ifs <;> simp [swp, *]
  | succ r ih =>
    obtain ⟨s, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
    match i with
    | [] => rfl
    | c :: w =>
      have key : ∀ a b, (swp (a + 1) (c :: w)).bind (swp (b + 1))
          = ((swp a w).bind (swp b)).map (c :: ·) := fun a b => by
        simp only [swp]
        cases swp a w <;> rfl
      rw [key, key, ih (by omega)]

/-! ## The module -/

variable (k : Type*) [CommRing k]

/-- `e(j)`: restriction of a function to the word `j`. -/
def resE (j : List ℤ) : (List ℤ → k) →ₗ[k] (List ℤ → k) where
  toFun f i := if i = j then f i else 0
  map_add' f g := by funext i; by_cases h : i = j <;> simp [h]
  map_smul' c f := by funext i; by_cases h : i = j <;> simp [h]

/-- `ψ_r`: the exchange of the letters in places `r` and `r + 1`. -/
def exch (r : ℕ) : (List ℤ → k) →ₗ[k] (List ℤ → k) where
  toFun f i := (swp r i).elim 0 f
  map_add' f g := by funext i; cases h : swp r i <;> simp [h]
  map_smul' c f := by funext i; cases h : swp r i <;> simp [h]

/-- The function that is `1` at the given word, and `0` if there is none. -/
def delta (o : Option (List ℤ)) : List ℤ → k := fun i => if o = some i then 1 else 0

variable {k}

theorem delta_none : delta k none = 0 := by funext i; simp [delta]

theorem resE_apply (j : List ℤ) (f : List ℤ → k) : resE k j f = f j • delta k (some j) := by
  funext i
  by_cases h : i = j
  · subst h; simp [resE, delta]
  · simp [resE, delta, h, Ne.symm h]

theorem swp_symm {r : ℕ} {i j : List ℤ} (h : swp r i = some j) : swp r j = some i := by
  obtain ⟨u, x, z, v, rfl, rfl, rfl, hf⟩ := swp_spec h
  rw [swp_append, if_pos hf.symm]

theorem exch_delta (r : ℕ) (o : Option (List ℤ)) :
    exch k r (delta k o) = delta k (o.bind (swp r)) := by
  funext i
  cases o with
  | none => cases h : swp r i <;> simp [exch, delta, h]
  | some j =>
    simp only [exch, delta, LinearMap.coe_mk, AddHom.coe_mk, Option.bind_some]
    cases h : swp r i with
    | none =>
      have : swp r j ≠ some i := fun h' => by simp [swp_symm h'] at h
      simp [this]
    | some l =>
      have : j = l ↔ swp r j = some i :=
        ⟨fun e => e ▸ swp_symm h, fun h' => by simpa [h] using (swp_symm h').symm⟩
      simp only [Option.elim_some, delta, Option.some.injEq, this]

variable (k) in
/-- The functions supported on the admissible words with the letters `α`. -/
def homogeneous (α : Multiset ℤ) : Submodule k (List ℤ → k) where
  carrier := {f | ∀ i, ¬ (Admissible i ∧ (i : Multiset ℤ) = α) → f i = 0}
  add_mem' hf hg i hi := by simp [hf i hi, hg i hi]
  zero_mem' _ _ := rfl
  smul_mem' c f hf i hi := by simp [hf i hi]

variable (α : Multiset ℤ)

theorem resE_mem (j : List ℤ) : ∀ f ∈ homogeneous k α, resE k j f ∈ homogeneous k α :=
  fun f hf i hi => by simp [resE, hf i hi]

theorem exch_mem (r : ℕ) : ∀ f ∈ homogeneous k α, exch k r f ∈ homogeneous k α := by
  intro f hf i hi
  change (swp r i).elim 0 f = 0
  cases h : swp r i with
  | none => rfl
  | some j =>
    refine hf j fun hj => hi ?_
    obtain ⟨u, x, z, v, rfl, rfl, rfl, hfar⟩ := swp_spec h
    refine ⟨hj.1.swap hfar.symm, ?_⟩
    rw [← hj.2, Multiset.coe_eq_coe]
    exact (List.Perm.swap _ _ _).append_left u

/-- On a function that vanishes at the word `w`, everything after `e(w)` is `0`. -/
theorem coe_eq_zero {α : Multiset ℤ} (f : homogeneous k α) {w : List ℤ} (hw : ¬ Admissible w) :
    (f : List ℤ → k) w = 0 := f.2 w fun h => hw h.1

/-- Restriction of a function in the module to the word `j`. -/
def resE' (j : List ℤ) : Module.End k (homogeneous k α) := (resE k j).restrict (resE_mem α j)

/-- The exchange of letters on the module. -/
def exch' (r : ℕ) : Module.End k (homogeneous k α) := (exch k r).restrict (exch_mem α r)

theorem coe_resE' (j : List ℤ) (f : homogeneous k α) :
    (resE' α j f : List ℤ → k) = (f : List ℤ → k) j • delta k (some j) :=
  resE_apply j (f : List ℤ → k)

theorem coe_exch' (r : ℕ) (f : homogeneous k α) :
    (exch' α r f : List ℤ → k) = exch k r f := rfl

theorem resE'_eq_zero {j : List ℤ} (h : ¬ (Admissible j ∧ (j : Multiset ℤ) = α)) :
    resE' (k := k) α j = 0 := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  rw [coe_resE', f.2 j h, zero_smul]; rfl

theorem exch'_exch'_far {r s : ℕ} (h : r + 1 < s) :
    exch' (k := k) α r * exch' α s = exch' α s * exch' α r := by
  refine LinearMap.ext fun f => Subtype.ext (funext fun i => ?_)
  have key : ∀ r s, exch k r (exch k s f) i = ((swp r i).bind (swp s)).elim 0 f := fun r s => by
    change (swp r i).elim 0 (exch k s f) = _
    cases swp r i <;> rfl
  change exch k r (exch k s f) i = exch k s (exch k r f) i
  rw [key, key, swp_comm h]

theorem exch'_resE' (u : List ℤ) (x z : ℤ) (v : List ℤ) :
    exch' (k := k) α u.length * resE' α (u ++ x :: z :: v)
      = resE' α (u ++ z :: x :: v) * exch' α u.length := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, coe_exch', coe_resE', coe_resE', map_smul,
    exch_delta, Option.bind_some, swp_append, coe_exch']
  change _ = (swp u.length (u ++ z :: x :: v)).elim 0 (f : List ℤ → k) • _
  rw [swp_append]
  by_cases h : Far x z
  · rw [if_pos h, if_pos h.symm]; rfl
  · rw [if_neg h, if_neg fun h' => h h'.symm, delta_none, smul_zero]; exact (zero_smul k _).symm

theorem exch'_exch'_resE' (u : List ℤ) (x z : ℤ) (v : List ℤ) :
    exch' (k := k) α u.length * exch' α u.length * resE' α (u ++ x :: z :: v)
      = if Far x z then resE' α (u ++ x :: z :: v) else 0 := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, coe_exch', coe_exch', coe_resE', map_smul,
    map_smul, exch_delta, exch_delta, Option.bind_some, swp_append]
  by_cases h : Far x z
  · rw [if_pos h, if_pos h, Option.bind_some, swp_append, if_pos h.symm, coe_resE']
  · rw [if_neg h, if_neg h, Option.bind_none, delta_none, smul_zero]; rfl

theorem exch'_braid (u : List ℤ) (x z w : ℤ) (v : List ℤ) :
    exch' (k := k) α u.length * exch' α (u.length + 1) * exch' α u.length
        * resE' α (u ++ x :: z :: w :: v)
      = exch' α (u.length + 1) * exch' α u.length * exch' α (u.length + 1)
        * resE' α (u ++ x :: z :: w :: v) := by
  refine LinearMap.ext fun f => Subtype.ext ?_
  simp only [Module.End.mul_apply, coe_exch', coe_resE', map_smul, exch_delta, Option.bind_some,
    swp_append, swp_append']
  by_cases h1 : Far x z <;> by_cases h2 : Far x w <;> by_cases h3 : Far z w <;>
    simp [h1, h2, h3, swp_append, swp_append']

variable (k) in
/-- **The homogeneous module satisfies the relations.** -/
def homogeneousSystem : BlockKLR (Module.End k (homogeneous k α)) α where
  e := resE' α
  y _ := 0
  ψ := exch' α
  e_mul_self i := by
    refine LinearMap.ext fun f => Subtype.ext ?_
    rw [Module.End.mul_apply, coe_resE', coe_resE']; simp [delta]
  e_mul_ne i j h := by
    refine LinearMap.ext fun f => Subtype.ext ?_
    rw [Module.End.mul_apply, coe_resE', coe_resE']; simp [delta, h.symm]
  y_comm _ _ := rfl
  y_e _ _ := by rw [zero_mul, mul_zero]
  ψ_e := exch'_resE' α
  ψ_y_far _ _ _ _ := by rw [zero_mul, mul_zero]
  ψ_ψ_far _ _ h := exch'_exch'_far α h
  ψ_y_ne _ _ _ _ _ := by simp
  ψ_y_eq u x v := by rw [resE'_eq_zero α fun h => not_admissible_eq u v x h.1]; simp
  y_ψ_ne _ _ _ _ _ := by simp
  y_ψ_eq u x v := by rw [resE'_eq_zero α fun h => not_admissible_eq u v x h.1]; simp
  ψ_sq_eq u x v := by rw [exch'_exch'_resE', if_neg fun h => h.1 rfl]
  ψ_sq_far u x z v h0 h1 h2 := by rw [exch'_exch'_resE', if_pos ⟨h0, h1, h2⟩]
  ψ_sq_up u x v := by rw [exch'_exch'_resE', if_neg fun h => h.2.1 rfl]; simp
  ψ_sq_down u x v := by rw [exch'_exch'_resE', if_neg fun h => h.2.2 rfl]; simp
  braid u x z w v _ := exch'_braid α u x z w v
  braid_up u x v := by rw [resE'_eq_zero α fun h => not_admissible_up u v x h.1]; simp
  braid_down u x v := by rw [resE'_eq_zero α fun h => not_admissible_down u v x h.1]; simp
  cyclotomic _ := zero_mul _
  cyclotomic_ne _ v h := resE'_eq_zero α fun h' => not_admissible_cons v h h'.1
  e_block _ h := resE'_eq_zero α fun h' => h h'.2
  y_out _ _ := rfl
  ψ_out r h := by
    refine LinearMap.ext fun f => Subtype.ext (funext fun i => ?_)
    change (swp r i).elim 0 (f : List ℤ → k) = 0
    by_cases hi : (i : Multiset ℤ) = α
    · rw [swp_eq_none (by rw [← hi] at h; simpa using h)]; rfl
    · exact exch_mem (k := k) α r f.1 f.2 i fun h' => hi h'.2
  sum_e := by
    refine LinearMap.ext fun f => Subtype.ext (funext fun i => ?_)
    rw [LinearMap.sum_apply, AddSubmonoidClass.coe_finset_sum, Finset.sum_apply]
    change ∑ j ∈ α.lists.toFinset, (if i = j then (f : List ℤ → k) i else 0) = (f : List ℤ → k) i
    rw [Finset.sum_ite_eq]
    split_ifs with h
    · rfl
    · refine (f.2 i fun h' => h ?_).symm
      rw [Multiset.mem_toFinset, Multiset.mem_lists_iff]
      exact h'.2.symm

/-- **The surviving idempotents.** Over a nontrivial ring, `e(i) ≠ 0` in the level-one KLR algebra
of type `A_∞` exactly when the word `i` is admissible. -/
theorem LevelOneKLRAlgebra.e_ne_zero_iff [Nontrivial k] (i : List ℤ) :
    (LevelOneKLRAlgebra.system k (i : Multiset ℤ)).e i ≠ 0 ↔ Admissible i := by
  constructor
  · exact fun h => of_not_not fun h' => h (LevelOneKLR.e_eq_zero _ h')
  · intro hi h
    have h1 := LevelOneKLRAlgebra.lift_e (k := k) (homogeneousSystem k (i : Multiset ℤ)) i
    rw [h, map_zero] at h1
    have hmem : delta k (some i) ∈ homogeneous k (i : Multiset ℤ) := fun j hj => by
      rw [delta, if_neg]
      intro e
      obtain rfl := Option.some.inj e
      exact hj ⟨hi, rfl⟩
    have h2 := congrArg Subtype.val (LinearMap.congr_fun h1 ⟨_, hmem⟩)
    have h3 := congrFun h2 i
    change (0 : k) = if i = i then (if some i = some i then 1 else 0) else 0 at h3
    simp at h3

end MathlibExt.KLR
