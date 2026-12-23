import MathlibExt.KLR.Grading

/-!
# The level-one KLR algebra of type `A_∞` is a matrix algebra

A *path* from the word `u` to the word `w` exchanges adjacent letters at distance at least two, one
pair at a time. It gives a product of crossings `ψ`.

* `LevelOneKLR.Path.unique`: the product depends only on `u` and `w`, not on the path.
* `LevelOneKLR.exists_path`: two admissible words with the same letters are joined by a path.
* `LevelOneKLRAlgebra.toEnd_bijective`: the action on the homogeneous module is an isomorphism of
  `LevelOneKLRAlgebra k α` with the endomorphism algebra of that module, over any commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.KLR

/-! ## Words with the same letters end in the same configuration -/

theorem admFrom_count {d : ℤ → Bool} {u : List ℤ} (h : AdmFrom d u) (z : ℤ) :
    ((u.foldl move d z).toNat : ℤ) = (d z).toNat + u.count z - u.count (z + 1) := by
  induction u generalizing d with
  | nil => simp
  | cons x u ih =>
    obtain ⟨⟨h1, h2⟩, h3⟩ := h
    rw [List.foldl_cons, ih h3, List.count_cons, List.count_cons]
    unfold move
    by_cases hx : z = x
    · subst hx; simp [h2]; omega
    · by_cases hx' : z = x - 1
      · subst hx'; simp [h1]; omega
      · have h5 : ¬ x = z + 1 := by omega
        simp [hx, hx', Ne.symm hx, h5]

theorem config_eq_of_perm {i j : List ℤ} (hi : Admissible i) (hj : Admissible j) (h : i.Perm j) :
    config i = config j := by
  funext z
  have h1 := admFrom_count ((admissible_iff i).1 hi) z
  have h2 := admFrom_count ((admissible_iff j).1 hj) z
  rw [h.count_eq, h.count_eq, ← h2, ← config_eq, ← config_eq] at h1
  revert h1
  cases config i z <;> cases config j z <;> simp

/-- If an admissible word with the same letters ends in `x`, the last `x` can be moved to the end. -/
theorem exists_last_of_perm {i j : List ℤ} {x : ℤ} (hi : Admissible i)
    (hj : Admissible (j ++ [x])) (h : i.Perm (j ++ [x])) :
    ∃ a b, i = a ++ x :: b ∧ (∀ c ∈ b, Far x c) ∧ (a ++ b).Perm j := by
  have hc := config_eq_of_perm hi hj h
  obtain ⟨a, b, rfl, hb⟩ := exists_last i x (by rw [hc, config_snoc]; simp)
    (by rw [hc, config_snoc]; simp)
  refine ⟨a, b, rfl, fun c hc => ?_, ?_⟩
  · have := hb c hc
    unfold Far; omega
  · have h1 : (x :: (a ++ b)).Perm (x :: j) :=
      List.perm_middle.symm.trans (h.trans (List.perm_append_singleton x j))
    exact h1.cons_inv

theorem append_cons_inj {x : ℤ} {a a' b b' : List ℤ} (hb : x ∉ b) (hb' : x ∉ b')
    (h : a ++ x :: b = a' ++ x :: b') : a = a' ∧ b = b' := by
  induction a generalizing a' with
  | nil =>
    cases a' with
    | nil => exact ⟨rfl, (List.cons.inj h).2⟩
    | cons c a' =>
      have h1 : b = a' ++ x :: b' := (List.cons.inj h).2
      exact absurd (h1 ▸ List.mem_append_right _ List.mem_cons_self) hb
  | cons c a ih =>
    cases a' with
    | nil =>
      have h1 : a ++ x :: b = b' := (List.cons.inj h).2
      exact absurd (h1 ▸ List.mem_append_right _ List.mem_cons_self) hb'
    | cons c' a' =>
      obtain ⟨h0, h1⟩ := List.cons.inj h
      obtain ⟨h2, h3⟩ := ih h1
      exact ⟨by rw [h0, h2], h3⟩

/-- Two letters and one letter of the same word: the two letters come first. -/
theorem cut_before {c d x : ℤ} {b b₀ : List ℤ} (a₀ a : List ℤ)
    (h : a₀ ++ c :: d :: b₀ = a ++ x :: b) (hl : a₀.length + 1 < a.length) :
    ∃ a₂, a = a₀ ++ c :: d :: a₂ ∧ b₀ = a₂ ++ x :: b := by
  induction a₀ generalizing a with
  | nil =>
    match a, hl with
    | y :: z :: a₂, _ =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      exact ⟨a₂, by simp [h.1, h.2.1], h.2.2⟩
  | cons y a₀ ih =>
    match a, hl with
    | z :: a, hl =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨a₂, h1, h2⟩ := ih a h.2 (by simpa using hl)
      exact ⟨a₂, by rw [h.1, h1]; rfl, h2⟩

/-- Two letters and one letter of the same word: the two letters come last. -/
theorem cut_after {c d x : ℤ} {b b₀ : List ℤ} (a₀ a : List ℤ)
    (h : a₀ ++ c :: d :: b₀ = a ++ x :: b) (hl : a.length < a₀.length) :
    ∃ b₁, a₀ = a ++ x :: b₁ ∧ b = b₁ ++ c :: d :: b₀ := by
  induction a generalizing a₀ with
  | nil =>
    match a₀, hl with
    | y :: b₁, _ =>
      simp only [List.nil_append, List.cons_append, List.cons.injEq] at h
      exact ⟨b₁, by simp [h.1], h.2.symm⟩
  | cons y a ih =>
    match a₀, hl with
    | z :: a₀, hl =>
      simp only [List.cons_append, List.cons.injEq] at h
      obtain ⟨b₁, h1, h2⟩ := ih a₀ h.2 (by simpa using hl)
      exact ⟨b₁, by rw [h.1, h1]; rfl, h2⟩

namespace LevelOneKLR

variable {A : Type*} [Ring A] (S : LevelOneKLR A)

/-- `S.Path v u w p`: the element `p` is the product of the crossings along a path from the word
`u ++ v` to the word `w ++ v` that does not move the letters `v`. -/
inductive Path (v : List ℤ) (u : List ℤ) : List ℤ → A → Prop
  /-- the constant path -/
  | refl : Path v u u (S.e (u ++ v))
  /-- one more exchange -/
  | step {a b : List ℤ} {x z : ℤ} {p : A} (h : Path v u (a ++ x :: z :: b) p) (hf : Far x z) :
      Path v u (a ++ z :: x :: b) (S.ψ a.length * p)

variable {S}

theorem Path.e_mul {v u w : List ℤ} {p : A} (h : S.Path v u w p) : S.e (w ++ v) * p = p := by
  induction h with
  | refl => exact S.e_mul_self _
  | @step a b x z p _ _ ih =>
    have h1 := S.ψ_e a x z (b ++ v)
    simp only [List.append_assoc, List.cons_append] at ih ⊢
    rw [← mul_assoc, ← h1, mul_assoc, ih]

theorem Path.mul_e {v u w : List ℤ} {p : A} (h : S.Path v u w p) : p * S.e (u ++ v) = p := by
  induction h with
  | refl => exact S.e_mul_self _
  | step _ _ ih => rw [mul_assoc, ih]

theorem Path.perm {v u w : List ℤ} {p : A} (h : S.Path v u w p) : w.Perm u := by
  induction h with
  | refl => exact .refl _
  | step _ _ ih => exact ((List.Perm.swap _ _ _).append_left _).trans ih

theorem Path.trans {v u w w' : List ℤ} {p q : A} (h : S.Path v u w p) (h' : S.Path v w w' q) :
    S.Path v u w' (q * p) := by
  induction h' with
  | refl => rw [h.e_mul]; exact h
  | step _ hf ih => rw [mul_assoc]; exact ih.step hf

theorem Path.snoc {v u w : List ℤ} {x : ℤ} {p : A} (h : S.Path (x :: v) u w p) :
    S.Path v (u ++ [x]) (w ++ [x]) p := by
  induction h with
  | refl => simpa using Path.refl (S := S) (v := v) (u := u ++ [x])
  | @step a b y z p _ hf ih =>
    have := Path.step (S := S) (v := v) (u := u ++ [x]) (a := a) (b := b ++ [x]) (x := y) (z := z)
      (p := p) (by simpa using ih) hf
    simpa using this

variable (S) in
/-- The product `ψ_{s+m-1} ⋯ ψ_{s+1} ψ_s`, which moves a letter from place `s` to place `s + m`. -/
def run (s : ℕ) : ℕ → A
  | 0 => 1
  | m + 1 => S.ψ (s + m) * run s m

theorem run_succ' (s m : ℕ) : S.run s (m + 1) = S.run (s + 1) m * S.ψ s := by
  induction m with
  | zero => simp [run]
  | succ m ih =>
    rw [run, ih, run, mul_assoc, show s + (m + 1) = s + 1 + m by omega]

theorem run_add (s m m' : ℕ) : S.run s (m + m') = S.run (s + m) m' * S.run s m := by
  induction m' with
  | zero => simp [run]
  | succ m' ih => rw [← add_assoc, run, ih, run, mul_assoc, add_assoc]

theorem ψ_run_lt {r s : ℕ} (h : r + 1 < s) (m : ℕ) : S.ψ r * S.run s m = S.run s m * S.ψ r := by
  induction m with
  | zero => simp [run]
  | succ m ih =>
    rw [run, ← mul_assoc, S.ψ_ψ_far r (s + m) (by omega), mul_assoc, ih, mul_assoc]

theorem ψ_run_gt {r s m : ℕ} (h : s + m < r) : S.ψ r * S.run s m = S.run s m * S.ψ r := by
  induction m with
  | zero => simp [run]
  | succ m ih =>
    rw [run, ← mul_assoc, ← S.ψ_ψ_far (s + m) r (by omega), mul_assoc, ih (by omega), mul_assoc]

/-- Moving `x` to the right past letters that are all far from it. -/
theorem run_e {x : ℤ} (b : List ℤ) (hb : ∀ c ∈ b, Far x c) (a v : List ℤ) :
    S.run a.length b.length * S.e (a ++ x :: (b ++ v))
      = S.e (a ++ b ++ x :: v) * S.run a.length b.length := by
  induction b generalizing a with
  | nil => simp [run]
  | cons c b ih =>
    have h1 := ih (fun d hd => hb d (List.mem_cons_of_mem _ hd)) (a ++ [c])
    simp only [List.length_append, List.length_singleton, List.append_assoc, List.cons_append,
      List.nil_append] at h1
    simp only [List.length_cons, List.append_assoc, List.cons_append]
    rw [run_succ', mul_assoc, S.ψ_e, ← mul_assoc, h1, mul_assoc]

/-- That move can be undone. -/
theorem exists_undo {x : ℤ} (b : List ℤ) (hb : ∀ c ∈ b, Far x c) (a v : List ℤ) :
    ∃ t, t * (S.run a.length b.length * S.e (a ++ x :: (b ++ v))) = S.e (a ++ x :: (b ++ v)) := by
  induction b generalizing a with
  | nil => exact ⟨1, by simp [run]⟩
  | cons c b ih =>
    obtain ⟨t, ht⟩ := ih (fun d hd => hb d (List.mem_cons_of_mem _ hd)) (a ++ [c])
    simp only [List.length_append, List.length_singleton, List.append_assoc,
      List.singleton_append] at ht
    have hc := hb c List.mem_cons_self
    refine ⟨S.ψ a.length * t, ?_⟩
    simp only [List.length_cons, List.cons_append]
    rw [run_succ', mul_assoc (S.run _ _), S.ψ_e, ← mul_assoc (S.run _ _), mul_assoc (S.ψ _),
      ← mul_assoc t, ht, ← S.ψ_e, ← mul_assoc, S.ψ_sq_far _ _ _ _ hc.1 hc.2.1 hc.2.2]

theorem Path.eq_of_run {x : ℤ} {b : List ℤ} (hb : ∀ c ∈ b, Far x c) {a v u : List ℤ} {p p' : A}
    (h : S.Path v u (a ++ x :: b) p) (h' : S.Path v u (a ++ x :: b) p')
    (e : S.run a.length b.length * p = S.run a.length b.length * p') : p = p' := by
  obtain ⟨t, ht⟩ := S.exists_undo b hb a v
  have h1 := h.e_mul
  have h2 := h'.e_mul
  simp only [List.append_assoc, List.cons_append] at h1 h2
  rw [← h1, ← ht, ← h2]
  conv_rhs => rw [← ht]
  simp only [mul_assoc, h1, h2, e]

/-- **Following the last letter.** A path from `u ++ [x]` to a word `a ++ x :: b` becomes, after `x`
is moved back to the end, a path from `u` to `a ++ b`. -/
theorem Path.follow {x : ℤ} {u v w : List ℤ} {p : A} (h : S.Path v (u ++ [x]) w p) :
    ∃ a b, w = a ++ x :: b ∧ (∀ c ∈ b, Far x c) ∧
      S.Path (x :: v) u (a ++ b) (S.run a.length b.length * p) := by
  induction h with
  | refl =>
    refine ⟨u, [], rfl, by simp, ?_⟩
    simpa [run] using Path.refl (S := S) (v := x :: v) (u := u)
  | @step a₀ b₀ c d p hp hf ih =>
    obtain ⟨a, b, hw, hb, hq⟩ := ih
    have hpe := hp.e_mul
    rcases Nat.lt_trichotomy (a₀.length + 1) a.length with hlt | heq | hgt
    · -- both letters are before `x`
      obtain ⟨a₂, rfl, rfl⟩ : ∃ a₂, a = a₀ ++ c :: d :: a₂ ∧ b₀ = a₂ ++ x :: b :=
        cut_before a₀ a hw hlt
      refine ⟨a₀ ++ d :: c :: a₂, b, by simp, hb, ?_⟩
      have h1 := Path.step (a := a₀) (b := a₂ ++ b) (x := c) (z := d) (by simpa using hq) hf
      rw [← mul_assoc, S.ψ_run_lt (by simp)] at h1
      simpa [mul_assoc] using h1
    · -- `c` is just before `x = d`
      obtain ⟨h1, h2⟩ := List.append_inj (s₁ := a₀ ++ [c]) (t₁ := d :: b₀) (by simpa using hw)
        (by simpa using heq)
      obtain ⟨rfl, rfl⟩ := List.cons.inj h2
      subst h1
      refine ⟨a₀, c :: b₀, rfl, ?_, ?_⟩
      · rintro e (_ | ⟨_, he⟩)
        exacts [hf.symm, hb e he]
      · have h2 := S.ψ_sq_far a₀ c d (b₀ ++ v) hf.1 hf.2.1 hf.2.2
        simp only [List.append_assoc, List.cons_append] at hpe
        have h3 : S.run a₀.length (c :: b₀).length * (S.ψ a₀.length * p)
            = S.run (a₀ ++ [c]).length b₀.length * p := by
          rw [List.length_cons, run_succ', ← hpe]
          simp only [mul_assoc] at h2 ⊢
          rw [← mul_assoc (S.ψ _) (S.e _), ← mul_assoc (S.ψ _) (S.ψ _ * _), h2]
          simp
        rw [h3]
        simpa using hq
    · rcases Nat.lt_or_ge a.length a₀.length with hlt | hge
      · -- both letters are after `x`
        obtain ⟨b₁, rfl, rfl⟩ : ∃ b₁, a₀ = a ++ x :: b₁ ∧ b = b₁ ++ c :: d :: b₀ :=
          cut_after a₀ a hw hlt
        refine ⟨a, b₁ ++ d :: c :: b₀, by simp, ?_, ?_⟩
        · intro e he
          apply hb
          simp only [List.mem_append, List.mem_cons] at he ⊢
          tauto
        · have hxd : x ≠ d := (hb d (by simp)).1
          have h1 := Path.step (a := a ++ b₁) (b := b₀) (x := c) (z := d) (by simpa using hq) hf
          have h2 : S.run a.length (b₁ ++ d :: c :: b₀).length * (S.ψ (a ++ x :: b₁).length * p)
              = S.ψ (a ++ b₁).length * (S.run a.length (b₁ ++ c :: d :: b₀).length * p) := by
            have hbr := S.braid (a ++ b₁) x c d (b₀ ++ v) fun h => hxd h.1
            have hY : S.e (a ++ b₁ ++ x :: c :: d :: (b₀ ++ v)) * (S.run a.length b₁.length * p)
                = S.run a.length b₁.length * p := by
              have := S.run_e b₁ (fun e he => hb e (List.mem_append_left _ he)) a
                (c :: d :: (b₀ ++ v))
              simp only [List.append_assoc, List.cons_append] at hpe this ⊢
              rw [← mul_assoc, ← this, mul_assoc, hpe]
            have hrun : ∀ m, S.run a.length (b₁.length + (m + 2))
                = S.run (a.length + b₁.length + 2) m * S.ψ (a.length + b₁.length + 1)
                  * S.ψ (a.length + b₁.length) * S.run a.length b₁.length := fun m => by
              rw [run_add, run_succ', run_succ']
            rw [List.length_append] at hbr
            simp only [List.length_append, List.length_cons]
            rw [hrun, ← add_assoc a.length, mul_assoc _ (S.run a.length _),
              ← mul_assoc (S.run a.length _), 
              ← S.ψ_run_gt (r := a.length + b₁.length + 1) (s := a.length) (m := b₁.length)
                (by omega), mul_assoc (S.ψ _) _ p, ← hY]
            generalize hYd : S.run a.length b₁.length * p = Y at *
            generalize S.e (a ++ b₁ ++ x :: c :: d :: (b₀ ++ v)) = E at *
            have hc := S.ψ_run_lt (r := a.length + b₁.length) (s := a.length + b₁.length + 2)
              (by omega) b₀.length
            generalize S.run (a.length + b₁.length + 2) b₀.length = R at *
            generalize S.ψ (a.length + b₁.length + 1) = P' at *
            generalize S.ψ (a.length + b₁.length) = P at *
            calc R * P' * P * (P' * (E * Y)) = R * (P' * P * P' * E) * Y := by noncomm_ring
              _ = R * P * (P' * P * (E * Y)) := by
                rw [← hbr]; simp only [mul_assoc]
              _ = _ := by rw [← hc, hY, ← hYd]; simp only [mul_assoc]
          rw [h2]
          simpa using h1
      · -- `x = c` is just before `d`
        obtain ⟨rfl, h2⟩ := List.append_inj hw (by omega)
        obtain ⟨rfl, rfl⟩ := List.cons.inj h2
        refine ⟨a₀ ++ [d], b₀, by simp, fun e he => hb e (List.mem_cons_of_mem _ he), ?_⟩
        rw [List.length_cons, run_succ', mul_assoc] at hq
        simpa using hq

/-- **The product of the crossings along a path depends only on its ends.** -/
theorem Path.unique {u v w : List ℤ} {p p' : A} (h : S.Path v u w p) (h' : S.Path v u w p') :
    p = p' := by
  induction u using List.reverseRecOn generalizing v w p p' with
  | nil =>
    have hw : w = [] := h.perm.eq_nil
    subst hw
    have key : ∀ {w p}, S.Path v [] w p → w = [] → p = S.e ([] ++ v) := by
      intro w p h hw
      cases h with
      | refl => rfl
      | step _ _ => simp at hw
    rw [key h rfl, key h' rfl]
  | append_singleton u x ih =>
    obtain ⟨a, b, rfl, hb, hq⟩ := h.follow
    obtain ⟨a', b', hw, hb', hq'⟩ := h'.follow
    obtain ⟨rfl, rfl⟩ := append_cons_inj (fun hx => (hb x hx).1 rfl) (fun hx => (hb' x hx).1 rfl) hw
    exact h.eq_of_run hb h' (ih hq hq')

/-- Moving `x` to the left past letters that are far from it is a path. -/
theorem exists_path_left {x : ℤ} (b : List ℤ) (hb : ∀ c ∈ b, Far x c) (a v : List ℤ) :
    ∃ p, S.Path v (a ++ b ++ [x]) (a ++ x :: b) p := by
  induction b generalizing a with
  | nil => exact ⟨_, by simpa using Path.refl⟩
  | cons c b ih =>
    obtain ⟨p, hp⟩ := ih (fun d hd => hb d (List.mem_cons_of_mem _ hd)) (a ++ [c])
    simp only [List.append_assoc, List.singleton_append] at hp
    exact ⟨_, by simpa using hp.step (hb c List.mem_cons_self).symm⟩

theorem admissible_move {x : ℤ} (b : List ℤ) (hb : ∀ c ∈ b, Far x c) (a : List ℤ)
    (h : Admissible (a ++ x :: b)) : Admissible (a ++ b ++ [x]) := by
  induction b generalizing a with
  | nil => simpa using h
  | cons c b ih =>
    simpa using ih (fun d hd => hb d (List.mem_cons_of_mem _ hd)) (a ++ [c])
      (by simpa using h.swap (hb c List.mem_cons_self))

variable (S) in
/-- **Two admissible words with the same letters are joined by a path.** -/
theorem exists_path (v : List ℤ) {i j : List ℤ} (hi : Admissible i) (hj : Admissible j)
    (h : i.Perm j) : ∃ p, S.Path v j i p := by
  induction j using List.reverseRecOn generalizing v i with
  | nil => rw [h.eq_nil]; exact ⟨_, .refl⟩
  | append_singleton j x ih =>
    obtain ⟨a, b, rfl, hb, hab⟩ := exists_last_of_perm hi hj h
    obtain ⟨p, hp⟩ := ih (x :: v) (admissible_move b hb a hi).of_append hj.of_append hab
    obtain ⟨q, hq⟩ := S.exists_path_left b hb a v
    exact ⟨_, hp.snoc.trans hq⟩

end LevelOneKLR

/-! ## The algebra acts faithfully and fully on the homogeneous module -/

namespace LevelOneKLRAlgebra

variable {k : Type*} [CommRing k] {α : Multiset ℤ}

variable (k α) in
/-- The action on the homogeneous module. -/
noncomputable def toEnd : LevelOneKLRAlgebra k α →ₐ[k] Module.End k (homogeneous k α) :=
  lift (homogeneousSystem k α)

variable (α) in
/-- The product of the crossings along a path from `j` to `i` acts as the matrix unit that sends
the word `j` to the word `i`. -/
theorem toEnd_path {i j : List ℤ} {p : LevelOneKLRAlgebra k α}
    (h : (system k α).Path [] j i p) (f : homogeneous k α) :
    (toEnd k α p f : List ℤ → k) = (f : List ℤ → k) j • delta k (some i) := by
  induction h with
  | refl =>
    rw [toEnd, List.append_nil, lift_e]
    exact coe_resE' α j f
  | @step a b x z p _ hf ih =>
    rw [toEnd, map_mul, lift_ψ, Module.End.mul_apply]
    change exch k a.length (toEnd k α p f : List ℤ → k) = _
    rw [ih, map_smul, exch_delta, Option.bind_some, swp_append, if_pos hf]

/-- Every element is, on the right of `e(j)`, a combination of paths that start at `j`. -/
theorem mul_e_mem (a : LevelOneKLRAlgebra k α) {j : List ℤ} (hj : (j : Multiset ℤ) = α) :
    a * (system k α).e j ∈ Submodule.span k {p | ∃ i, (system k α).Path [] j i p} := by
  have key : ∀ a : LevelOneKLRAlgebra k α,
      ∀ x ∈ Submodule.span k {p | ∃ i, (system k α).Path [] j i p},
        a * x ∈ Submodule.span k {p | ∃ i, (system k α).Path [] j i p} := by
    intro a x hx
    have ha : a ∈ Algebra.adjoin k (Set.range (system k α).e ∪ Set.range (system k α).y
        ∪ Set.range (system k α).ψ) := by rw [adjoin_eq_top]; trivial
    induction ha using Algebra.adjoin_induction generalizing x with
    | algebraMap c => rw [← Algebra.smul_def]; exact Submodule.smul_mem _ c hx
    | add a b _ _ ha hb => rw [add_mul]; exact add_mem (ha x hx) (hb x hx)
    | mul a b _ _ ha hb => rw [mul_assoc]; exact ha _ (hb x hx)
    | mem a ha =>
      induction hx using Submodule.span_induction with
      | zero => rw [mul_zero]; exact zero_mem _
      | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
      | smul c x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ c hx
      | mem p hp =>
        obtain ⟨i, hp⟩ := hp
        have he := hp.e_mul
        rw [List.append_nil] at he
        rcases ha with (⟨l, rfl⟩ | ⟨r, rfl⟩) | ⟨r, rfl⟩
        · by_cases hl : l = i
          · rw [hl, he]; exact Submodule.subset_span ⟨i, hp⟩
          · rw [← he, ← mul_assoc, (system k α).e_mul_ne l i hl, zero_mul]; exact zero_mem _
        · rw [y_eq_zero, zero_mul]; exact zero_mem _
        · rcases Nat.lt_or_ge (r + 1) (Multiset.card α) with hr | hr
          · have hlen : i.length = Multiset.card α := by
              rw [hp.perm.length_eq, ← hj]; rfl
            obtain ⟨u, x, z, v, rfl, rfl⟩ :
                ∃ u x z v, r = List.length u ∧ i = u ++ x :: z :: v :=
              ⟨i.take r, i[r], i[r + 1], i.drop (r + 2), by simp; omega, by simp⟩
            by_cases hf : Far x z
            · exact Submodule.subset_span ⟨_, hp.step hf⟩
            · rw [← he, ← mul_assoc, ψ_mul_e_eq_zero u v hf, zero_mul]; exact zero_mem _
          · rw [(system k α).ψ_out r hr, zero_mul]; exact zero_mem _
  refine key a _ (Submodule.subset_span ⟨j, ?_⟩)
  simpa using LevelOneKLR.Path.refl (S := (system k α).toLevelOneKLR) (v := []) (u := j)

/-- **`e(i) R e(j)` is spanned by one element**, the product along any path from `j` to `i`. -/
theorem exists_smul {i j : List ℤ} (hj : (j : Multiset ℤ) = α) {p : LevelOneKLRAlgebra k α}
    (hp : (system k α).Path [] j i p) (a : LevelOneKLRAlgebra k α) :
    ∃ c : k, (system k α).e i * (a * (system k α).e j) = c • p := by
  have hm := mul_e_mem a hj
  generalize a * (system k α).e j = t at hm ⊢
  induction hm using Submodule.span_induction with
  | zero => exact ⟨0, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨c, hc⟩ := hx
    obtain ⟨d, hd⟩ := hy
    exact ⟨c + d, by rw [mul_add, hc, hd, add_smul]⟩
  | smul b x _ hx =>
    obtain ⟨c, hc⟩ := hx
    exact ⟨b * c, by rw [mul_smul_comm, hc, mul_smul]⟩
  | mem q hq =>
    obtain ⟨l, hq⟩ := hq
    have he := hq.e_mul
    rw [List.append_nil] at he
    by_cases hl : l = i
    · subst hl
      exact ⟨1, by rw [he, one_smul, hq.unique hp]⟩
    · exact ⟨0, by
        rw [← he, ← mul_assoc, (system k α).e_mul_ne i l (Ne.symm hl), zero_mul, zero_smul]⟩

theorem coe_eq_of_mem {i : List ℤ} (hi : i ∈ α.lists.toFinset) : (i : Multiset ℤ) = α := by
  rw [Multiset.mem_toFinset, Multiset.mem_lists_iff] at hi
  exact hi.symm

/-- **The level-one KLR algebra of type `A_∞` acts faithfully on the homogeneous module.** -/
theorem toEnd_injective : Function.Injective (toEnd k α) := by
  rw [injective_iff_map_eq_zero]
  intro a ha
  have h1 : ∀ i ∈ α.lists.toFinset, ∀ j ∈ α.lists.toFinset,
      (system k α).e i * (a * (system k α).e j) = 0 := by
    intro i hi j hj
    by_cases hai : Admissible i
    · by_cases haj : Admissible j
      · have hij : i.Perm j :=
          Multiset.coe_eq_coe.1 ((coe_eq_of_mem hi).trans (coe_eq_of_mem hj).symm)
        obtain ⟨p, hp⟩ := (system k α).exists_path [] hai haj hij
        obtain ⟨c, hc⟩ := exists_smul (coe_eq_of_mem hj) hp a
        have hmem : delta k (some j) ∈ homogeneous k α := fun l hl => by
          rw [delta, if_neg]
          intro e
          obtain rfl := Option.some.inj e
          exact hl ⟨haj, coe_eq_of_mem hj⟩
        have h2 : toEnd k α (c • p) = 0 := by rw [← hc, map_mul, map_mul, ha, zero_mul, mul_zero]
        have h3 := congrArg Subtype.val (LinearMap.congr_fun h2 ⟨_, hmem⟩)
        rw [map_smul] at h3
        change c • (toEnd k α p ⟨_, hmem⟩ : List ℤ → k) = 0 at h3
        rw [toEnd_path α hp] at h3
        have h4 := congrFun h3 i
        have h5 : c = 0 := by simpa [delta] using h4
        rw [hc, h5, zero_smul]
      · rw [(system k α).e_eq_zero haj, mul_zero, mul_zero]
    · rw [(system k α).e_eq_zero hai, zero_mul]
  calc a = ∑ i ∈ α.lists.toFinset, ∑ j ∈ α.lists.toFinset,
        (system k α).e i * (a * (system k α).e j) := by
        simp_rw [← Finset.mul_sum, ← Finset.sum_mul, (system k α).sum_e, mul_one, one_mul]
    _ = 0 := Finset.sum_eq_zero fun i hi => Finset.sum_eq_zero fun j hj => h1 i hi j hj

/-- **Every endomorphism of the homogeneous module comes from the algebra.** -/
theorem toEnd_surjective : Function.Surjective (toEnd k α) := by
  rw [← AlgHom.range_eq_top, eq_top_iff]
  intro φ _
  have hsum := (homogeneousSystem k α).sum_e
  have h1 : φ = ∑ i ∈ α.lists.toFinset, ∑ j ∈ α.lists.toFinset,
      resE' α i * (φ * resE' α j) := by
    change ∑ i ∈ α.lists.toFinset, resE' α i = 1 at hsum
    simp_rw [← Finset.mul_sum, ← Finset.sum_mul, hsum, mul_one, one_mul]
  rw [h1]
  refine Subalgebra.sum_mem _ fun i hi => Subalgebra.sum_mem _ fun j hj => ?_
  by_cases hai : Admissible i
  · by_cases haj : Admissible j
    · have hij : i.Perm j :=
        Multiset.coe_eq_coe.1 ((coe_eq_of_mem hi).trans (coe_eq_of_mem hj).symm)
      obtain ⟨p, hp⟩ := (system k α).exists_path [] hai haj hij
      have hmem : delta k (some j) ∈ homogeneous k α := fun l hl => by
        rw [delta, if_neg]
        intro e
        obtain rfl := Option.some.inj e
        exact hl ⟨haj, coe_eq_of_mem hj⟩
      have h2 : resE' α i * (φ * resE' α j)
          = (φ ⟨_, hmem⟩ : List ℤ → k) i • toEnd k α p := by
        refine LinearMap.ext fun f => Subtype.ext ?_
        have h3 : resE' α j f = (f : List ℤ → k) j • (⟨_, hmem⟩ : homogeneous k α) :=
          Subtype.ext (coe_resE' α j f)
        rw [Module.End.mul_apply, Module.End.mul_apply, h3, map_smul, coe_resE',
          LinearMap.smul_apply]
        change ((f : List ℤ → k) j * (φ ⟨_, hmem⟩ : List ℤ → k) i) • _
          = (φ ⟨_, hmem⟩ : List ℤ → k) i • (toEnd k α p f : List ℤ → k)
        rw [toEnd_path α hp, smul_smul, mul_comm]
      rw [h2]
      exact Subalgebra.smul_mem _ (AlgHom.mem_range_self _ p) _
    · rw [resE'_eq_zero α fun h => haj h.1, mul_zero, mul_zero]; exact Subalgebra.zero_mem _
  · rw [resE'_eq_zero α fun h => hai h.1, zero_mul]; exact Subalgebra.zero_mem _

/-- **The level-one KLR algebra of type `A_∞` is the endomorphism algebra of the homogeneous
module**, over any commutative ring. -/
theorem toEnd_bijective : Function.Bijective (toEnd k α) := ⟨toEnd_injective, toEnd_surjective⟩

end LevelOneKLRAlgebra

end MathlibExt.KLR
