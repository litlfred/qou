import QOU.BraidsAndKnots.SeminormalGeneral

/-!
# Seminormal operators on alcove paths (Wenzl 1988, §2: the representations at a root of unity)

Let `e ≥ 3` and `k ≥ 1`. A word `w : Fin n → Fin k` adds one box at a time to a diagram with `k` rows:
step `j` adds a box to the row `w j`. Let `pos w m r = λ_r - r` for the diagram `λ` after `m` steps. The
word is an *alcove path* if after each step

`pos w m r > pos w m s` and `pos w m r - pos w m s < e` for `r < s`.

The first condition says that `λ` is a Young diagram, and the second is `λ_1 - λ_k ≤ e - k`: these are
the tableaux all of whose diagrams are `(k, e)`-diagrams.

On functions of alcove paths the seminormal operators `gen` satisfy the quadratic, braid and
commutation relations as soon as the scalars satisfy the seminormal identities in the range
`|x| ≤ e - 1` and `c(±(e - 1)) = 0`, which holds when `q²` is a primitive `e`-th root of unity. The
reason: two contents within three consecutive steps differ by at most `e - 1` and not by `0`, and the
swap of two consecutive steps leaves the alcove only if the difference is `±1` or `±(e - 1)`, where the
coefficient is zero.
-/

set_option autoImplicit false

namespace QOU.WenzlPath.Alcove

open Finset QOU.BraidKnot.SeminormalGeneral

variable {k n : ℕ}

/-! ## Words and positions -/

/-- `λ_r - r` after `m` steps. -/
def pos (w : Fin n → Fin k) (m : ℕ) (r : Fin k) : ℤ :=
  (∑ j : Fin n, if (j : ℕ) < m ∧ w j = r then 1 else 0) - (r : ℕ)

theorem pos_zero (w : Fin n → Fin k) (r : Fin k) : pos w 0 r = -((r : ℕ) : ℤ) := by
  simp [pos]

theorem pos_succ (w : Fin n → Fin k) (i : Fin n) (r : Fin k) :
    pos w ((i : ℕ) + 1) r = pos w i r + if w i = r then 1 else 0 := by
  have h : ∀ j : Fin n, (if (j : ℕ) < (i : ℕ) + 1 ∧ w j = r then (1 : ℤ) else 0)
      = (if (j : ℕ) < i ∧ w j = r then 1 else 0) + if j = i then (if w i = r then 1 else 0) else 0 := by
    intro j
    by_cases hj : j = i
    · subst hj; simp
    · have : (j : ℕ) ≠ i := fun h => hj (Fin.ext h)
      have e : (j : ℕ) < (i : ℕ) + 1 ↔ (j : ℕ) < i := by omega
      simp only [e, if_neg hj, add_zero]
  simp only [pos, h, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
  ring

/-- The content of the box of step `i`. -/
def cnt (w : Fin n → Fin k) (i : Fin n) : ℤ := pos w i (w i)

/-- The axial distance. -/
def dst (w : Fin n → Fin k) (i j : Fin n) : ℤ := cnt w j - cnt w i

theorem swap_lt {i j : Fin n} (hij : (j : ℕ) = i + 1) {m : ℕ} (hm : m ≠ i + 1) (l : Fin n) :
    ((Equiv.swap i j l : Fin n) : ℕ) < m ↔ (l : ℕ) < m := by
  rcases eq_or_ne l i with rfl | h1
  · rw [Equiv.swap_apply_left]; omega
  rcases eq_or_ne l j with rfl | h2
  · rw [Equiv.swap_apply_right]; omega
  · rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

theorem pos_swap (w : Fin n → Fin k) {i j : Fin n} (hij : (j : ℕ) = i + 1) {m : ℕ} (hm : m ≠ i + 1)
    (r : Fin k) : pos (w ∘ Equiv.swap i j) m r = pos w m r := by
  unfold pos
  congr 1
  rw [← Equiv.sum_comp (Equiv.swap i j)]
  refine sum_congr rfl fun l _ => ?_
  simp only [Function.comp_apply, Equiv.swap_apply_self, swap_lt hij hm]

variable (e : ℕ)

/-- The word is an alcove path. -/
def IsPath (w : Fin n → Fin k) : Prop := ∀ m, ∀ r s : Fin k, r < s →
  0 < pos w m r - pos w m s ∧ pos w m r - pos w m s < e

variable {e}

theorem IsPath.ne {w : Fin n → Fin k} (h : IsPath e w) (m : ℕ) {r s : Fin k} (hrs : r ≠ s) :
    pos w m r - pos w m s ≠ 0 ∧ (pos w m r - pos w m s).natAbs + 1 ≤ e := by
  rcases lt_or_gt_of_ne hrs with h1 | h1
  · have := h m r s h1; omega
  · have := h m s r h1; omega

section Steps

variable {w : Fin n → Fin k} (h : IsPath e w) {i j l : Fin n} (hij : (j : ℕ) = i + 1)
  (hjl : (l : ℕ) = j + 1)

include hij in
theorem pos_next (r : Fin k) : pos w j r = pos w i r + if w i = r then 1 else 0 := by
  rw [hij, pos_succ]

include hij in
theorem dst_eq : dst w i j = if w i = w j then 1 else pos w i (w j) - pos w i (w i) := by
  rw [dst, cnt, cnt, pos_next hij]
  split_ifs with h1
  · rw [h1]; ring
  · ring

include h hij in
theorem dst_ne (he : 3 ≤ e) : dst w i j ≠ 0 ∧ (dst w i j).natAbs ≤ e - 1 := by
  rw [dst_eq hij]
  split_ifs with h1
  · omega
  · have := h.ne i (Ne.symm h1); omega

include h hij hjl in
theorem dst_two (he : 3 ≤ e) : dst w i l ≠ 0 ∧ (dst w i l).natAbs ≤ e - 1 := by
  have e1 : dst w i l = pos w i (w l) - pos w i (w i) + (if w i = w l then 1 else 0)
      + if w j = w l then 1 else 0 := by
    rw [dst, cnt, cnt, pos_next hjl, pos_next hij]; ring
  rw [e1]
  by_cases h1 : w i = w l
  · rw [if_pos h1, h1]
    split_ifs <;> omega
  · rw [if_neg h1]
    by_cases h2 : w j = w l
    · have h3 := h.ne ((l : ℕ) + 1) (Ne.symm h1)
      have h4 : w j ≠ w i := fun h => h1 (h.symm.trans h2)
      rw [pos_succ, pos_succ, pos_next hjl, pos_next hjl, pos_next hij, pos_next hij] at h3
      simp only [if_true, h2, h1, Ne.symm h1, if_false, add_zero] at h3 ⊢
      omega
    · rw [if_neg h2]
      have := h.ne i (Ne.symm h1); omega

include h hij in
/-- The swap of two steps leaves the alcove only at the distances `±1` and `±(e - 1)`. -/
theorem dst_of_not_swap (hs : ¬IsPath e (w ∘ Equiv.swap i j)) :
    dst w i j = 1 ∨ dst w i j = -1 ∨ dst w i j = e - 1 ∨ dst w i j = -(e - 1) := by
  rw [dst_eq hij]
  split_ifs with h1
  · exact Or.inl rfl
  by_contra hcon
  push_neg at hcon
  refine hs fun m r s hrs => ?_
  by_cases hm : m = i + 1
  · subst hm
    rw [pos_succ, pos_succ, pos_swap w hij (by omega), pos_swap w hij (by omega)]
    simp only [Function.comp_apply, Equiv.swap_apply_left]
    have h2 := h i r s hrs
    have h3 := h ((j : ℕ) + 1) r s hrs
    rw [pos_succ, pos_succ, pos_next hij, pos_next hij] at h3
    by_cases a1 : w j = r
    · have a2 : w j ≠ s := fun h => hrs.ne (a1 ▸ h)
      rw [if_pos a1, if_neg a2] at h3 ⊢
      by_cases a3 : w i = s
      · subst a1; subst a3; omega
      · have a4 : w i ≠ r := fun h => h1 (h.trans a1.symm)
        rw [if_neg a3, if_neg a4] at h3; omega
    · by_cases a2 : w j = s
      · rw [if_pos a2, if_neg a1] at h3 ⊢
        by_cases a3 : w i = r
        · subst a2; subst a3; omega
        · have a4 : w i ≠ s := fun h => h1 (h.trans a2.symm)
          rw [if_neg a3, if_neg a4] at h3; omega
      · rw [if_neg a1, if_neg a2]; omega
  · rw [pos_swap w hij hm, pos_swap w hij hm]
    exact h m r s hrs

end Steps

/-! ## Cells

A word determines the sequence of its cells, and the operators are the ones on all sequences of cells. -/

/-- The sequence of cells `(row, column)`. -/
def cells (w : Fin n → Fin k) (i : Fin n) : Fin k × ℤ := (w i, cnt w i)

theorem cells_injective : Function.Injective (cells : (Fin n → Fin k) → Fin n → Fin k × ℤ) :=
  fun _ _ h => funext fun i => congrArg Prod.fst (congrFun h i)

theorem cells_swap (w : Fin n → Fin k) {i j : Fin n} (hij : (j : ℕ) = i + 1) (h : w i ≠ w j) :
    cells (w ∘ Equiv.swap i j) = cells w ∘ Equiv.swap i j := by
  funext l
  have hc : ∀ l, cnt (w ∘ Equiv.swap i j) l = pos (w ∘ Equiv.swap i j) l (w (Equiv.swap i j l)) :=
    fun _ => rfl
  rcases eq_or_ne l i with rfl | h1
  · simp only [cells, hc, Function.comp_apply, Equiv.swap_apply_left, pos_swap w hij (by omega : (l : ℕ) ≠ l + 1)]
    rw [cnt, pos_next hij, if_neg h, add_zero]
  rcases eq_or_ne l j with rfl | h2
  · simp only [cells, hc, Function.comp_apply, Equiv.swap_apply_right]
    rw [hij, pos_succ, pos_swap w hij (by omega : (i : ℕ) ≠ i + 1), Function.comp_apply,
      Equiv.swap_apply_left, if_neg h.symm, add_zero, cnt]
  · have h3 : (l : ℕ) ≠ i + 1 := fun h => h2 (Fin.ext (h.trans hij.symm))
    simp only [cells, hc, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne h1 h2, pos_swap w hij h3]
    rfl

section Operators

variable {R : Type*} [CommRing R] (D : SeminormalScalars R) {N : ℕ}

/-- The distance of two cells of a sequence. -/
def rh (p : Fin n → Fin k × ℤ) (i j : Fin n) : ℤ := (p j).2 - (p i).2

/-- The operator on functions of all sequences of cells. -/
def big (i j : Fin n) (F : (Fin n → Fin k × ℤ) → R) (p : Fin n → Fin k × ℤ) : R :=
  D.a (rh p i j) * F p + D.c (-rh p i j) * F (p ∘ Equiv.swap i j)

theorem swap_swap (p : Fin n → Fin k × ℤ) (i j : Fin n) :
    (p ∘ Equiv.swap i j) ∘ Equiv.swap i j = p := by funext l; simp

theorem big_sq (L : D.Bounded N) (i j : Fin n) (F : (Fin n → Fin k × ℤ) → R) (p : Fin n → Fin k × ℤ)
    (h0 : rh p i j ≠ 0) (hb : (rh p i j).natAbs ≤ N) :
    big D i j (big D i j F) p = (D.q - D.qi) * big D i j F p + F p := by
  have hr : rh (p ∘ Equiv.swap i j) i j = -rh p i j := by
    simp only [rh, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right]; ring
  simp only [big, hr, neg_neg, swap_swap]
  linear_combination F p * L.c_mul _ h0 hb
    + (D.a (rh p i j) * F p + D.c (-rh p i j) * F (p ∘ Equiv.swap i j)) * L.a_add_neg _ h0 hb

theorem big_braid (L : D.Bounded N) {i j l : Fin n} (hij : i ≠ j) (hjl : j ≠ l) (hil : i ≠ l)
    (F : (Fin n → Fin k × ℤ) → R) (p : Fin n → Fin k × ℤ)
    (hu : rh p i j ≠ 0) (hv : rh p j l ≠ 0) (huv : rh p i l ≠ 0)
    (bu : (rh p i j).natAbs ≤ N) (bv : (rh p j l).natAbs ≤ N) (buv : (rh p i l).natAbs ≤ N) :
    big D i j (big D j l (big D i j F)) p = big D j l (big D i j (big D j l F)) p := by
  have hb : ((p ∘ Equiv.swap i j) ∘ Equiv.swap j l) ∘ Equiv.swap i j
      = ((p ∘ Equiv.swap j l) ∘ Equiv.swap i j) ∘ Equiv.swap j l := by
    have h := Equiv.swap_mul_swap_mul_swap hij hil
    funext m
    simp only [Function.comp_apply]
    congr 1
    have hji := hij.symm; have hlj := hjl.symm; have hli := hil.symm
    by_cases h1 : m = i
    · subst h1; simp [Equiv.swap_apply_of_ne_of_ne, *]
    by_cases h2 : m = j
    · subst h2; simp [Equiv.swap_apply_of_ne_of_ne, *]
    by_cases h3 : m = l
    · subst h3; simp [Equiv.swap_apply_of_ne_of_ne, *]
    simp [Equiv.swap_apply_of_ne_of_ne, *]
  simp only [big, swap_swap, hb]
  simp only [rh, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right,
    Equiv.swap_apply_of_ne_of_ne hil.symm hjl.symm, Equiv.swap_apply_of_ne_of_ne hij hil]
  unfold rh at hu hv huv bu bv buv
  generalize (p i).2 = x at *
  generalize (p j).2 = y at *
  generalize (p l).2 = z at *
  rw [show x - y = -(y - x) by ring, show y - z = -(z - y) by ring,
    show z - x = (y - x) + (z - y) by ring, neg_neg, neg_neg] at *
  generalize y - x = u at *
  generalize z - y = v at *
  have yb := L.yb u v hu hv huv bu bv buv
  linear_combination (F p * (D.a u - D.a v) + D.c (-u) * F (p ∘ Equiv.swap i j)
      - D.c (-v) * F (p ∘ Equiv.swap j l)) * yb
    + (F p * D.a (u + v) * D.a u + D.c (-u) * D.a (u + v) * F (p ∘ Equiv.swap i j))
      * L.a_add_neg u hu bu
    + (-(F p * D.a (u + v) * D.a v) - D.c (-v) * D.a (u + v) * F (p ∘ Equiv.swap j l))
      * L.a_add_neg v hv bv
    + F p * D.a (u + v) * L.c_mul u hu bu - F p * D.a (u + v) * L.c_mul v hv bv

theorem big_comm {i j l m : Fin n} (hil : i ≠ l) (him : i ≠ m) (hjl : j ≠ l) (hjm : j ≠ m)
    (F : (Fin n → Fin k × ℤ) → R) (p : Fin n → Fin k × ℤ) :
    big D i j (big D l m F) p = big D l m (big D i j F) p := by
  have hc : (p ∘ Equiv.swap i j) ∘ Equiv.swap l m = (p ∘ Equiv.swap l m) ∘ Equiv.swap i j := by
    funext x
    simp only [Function.comp_apply]
    congr 1
    have a1 := hil.symm; have a2 := him.symm; have a3 := hjl.symm; have a4 := hjm.symm
    by_cases h1 : x = i
    · subst h1; simp [Equiv.swap_apply_of_ne_of_ne, *]
    by_cases h2 : x = j
    · subst h2; simp [Equiv.swap_apply_of_ne_of_ne, *]
    by_cases h3 : x = l
    · subst h3; simp [Equiv.swap_apply_of_ne_of_ne, *]
    by_cases h4 : x = m
    · subst h4; simp [Equiv.swap_apply_of_ne_of_ne, *]
    simp [Equiv.swap_apply_of_ne_of_ne, *]
  have r1 : rh (p ∘ Equiv.swap i j) l m = rh p l m := by
    simp only [rh, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hil.symm hjl.symm,
      Equiv.swap_apply_of_ne_of_ne him.symm hjm.symm]
  have r2 : rh (p ∘ Equiv.swap l m) i j = rh p i j := by
    simp only [rh, Function.comp_apply, Equiv.swap_apply_of_ne_of_ne hil him,
      Equiv.swap_apply_of_ne_of_ne hjl hjm]
  simp only [big, r1, r2, hc]
  ring

/-! ## The operators on alcove paths -/

theorem pos_of_le (w : Fin n → Fin k) {m : ℕ} (hm : n ≤ m) (r : Fin k) : pos w m r = pos w n r := by
  unfold pos
  congr 1
  refine sum_congr rfl fun j _ => ?_
  have h1 : (j : ℕ) < m := by omega
  simp only [h1, j.isLt]

instance (w : Fin n → Fin k) : Decidable (IsPath e w) :=
  decidable_of_iff (∀ m : Fin (n + 1), ∀ r s : Fin k, r < s →
      0 < pos w m r - pos w m s ∧ pos w m r - pos w m s < e)
    ⟨fun h m => by
      rcases Nat.lt_or_ge m (n + 1) with hm | hm
      · exact h ⟨m, hm⟩
      · simp only [pos_of_le w (by omega : n ≤ m)]
        exact h ⟨n, Nat.lt_succ_self n⟩, fun h m => h m⟩

/-- The alcove paths with `n` steps. -/
def Path (e k n : ℕ) : Type := {w : Fin n → Fin k // IsPath e w}

instance : Fintype (Path e k n) := inferInstanceAs (Fintype {w : Fin n → Fin k // IsPath e w})

instance : DecidableEq (Path e k n) :=
  inferInstanceAs (DecidableEq {w : Fin n → Fin k // IsPath e w})

/-- The seminormal operator: `(σ f)(w) = a(ρ) f(w) + c(-ρ) f(s w)`, the second term only if `s w` is an
alcove path. -/
def gen (i j : Fin n) (f : Path e k n → R) : Path e k n → R := fun w =>
  D.a (dst w.1 i j) * f w +
    if h : IsPath e (w.1 ∘ Equiv.swap i j) then D.c (-dst w.1 i j) * f ⟨_, h⟩ else 0

/-- Restriction to alcove paths. -/
def pull (F : (Fin n → Fin k × ℤ) → R) : Path e k n → R := fun w => F (cells w.1)

/-- Extension by zero. -/
def extend (f : Path e k n → R) : (Fin n → Fin k × ℤ) → R := fun p =>
  ∑ w : Path e k n, if cells w.1 = p then f w else 0

theorem pull_extend (f : Path e k n → R) : pull (extend f) = f := by
  funext w
  rw [pull, extend, sum_eq_single w]
  · rw [if_pos rfl]
  · exact fun w' _ h => if_neg fun h1 => h (Subtype.ext (cells_injective h1))
  · exact fun h => absurd (mem_univ w) h

/-- The scalars vanish on the walls. -/
structure Walls (e : ℕ) : Prop where
  bounded : D.Bounded (e - 1)
  wall : D.c (e - 1) = 0
  neg_wall : D.c (-(e - 1)) = 0

variable {D} (W : Walls D e) (he : 3 ≤ e)

include W in
theorem gen_pull {i j : Fin n} (hij : (j : ℕ) = i + 1) (F : (Fin n → Fin k × ℤ) → R) :
    gen (e := e) D i j (pull F) = pull (big D i j F) := by
  funext w
  have hr : rh (cells w.1) i j = dst w.1 i j := rfl
  simp only [gen, pull, big, hr]
  congr 1
  by_cases h1 : w.1 i = w.1 j
  · have h2 : D.c (-dst w.1 i j) = 0 := by rw [dst_eq hij, if_pos h1]; exact W.bounded.c_neg_one
    rw [h2, zero_mul]
    split_ifs <;> simp
  split_ifs with h
  · rw [cells_swap w.1 hij h1]
  · have h2 : D.c (-dst w.1 i j) = 0 := by
      rcases dst_of_not_swap w.2 hij h with h | h | h | h <;> rw [h]
      · exact W.bounded.c_neg_one
      · rw [neg_neg]; exact W.bounded.c_one
      · exact W.neg_wall
      · rw [neg_neg]; exact W.wall
    rw [h2, zero_mul]

include W he

theorem gen_sq {i j : Fin n} (hij : (j : ℕ) = i + 1) (f : Path e k n → R) (w : Path e k n) :
    gen D i j (gen D i j f) w = (D.q - D.qi) * gen D i j f w + f w := by
  obtain ⟨F, rfl⟩ : ∃ F, pull F = f := ⟨_, pull_extend f⟩
  rw [gen_pull W hij, gen_pull W hij]
  have h := dst_ne w.2 hij he
  exact big_sq D W.bounded i j F _ h.1 h.2

theorem gen_braid {i j l : Fin n} (hij : (j : ℕ) = i + 1) (hjl : (l : ℕ) = j + 1)
    (f : Path e k n → R) : gen D i j (gen D j l (gen D i j f)) = gen D j l (gen D i j (gen D j l f)) := by
  obtain ⟨F, rfl⟩ : ∃ F, pull F = f := ⟨_, pull_extend f⟩
  rw [gen_pull W hij, gen_pull W hjl, gen_pull W hij, gen_pull W hjl, gen_pull W hij, gen_pull W hjl]
  funext w
  have h1 := dst_ne w.2 hij he
  have h2 := dst_ne w.2 hjl he
  have h3 := dst_two w.2 hij hjl he
  exact big_braid D W.bounded (Fin.ne_of_val_ne (by omega)) (Fin.ne_of_val_ne (by omega))
    (Fin.ne_of_val_ne (by omega)) F _ h1.1 h2.1 h3.1 h1.2 h2.2 h3.2

omit he in
theorem gen_comm {i j l m : Fin n} (hij : (j : ℕ) = i + 1) (hlm : (m : ℕ) = l + 1)
    (h : (j : ℕ) < l) (f : Path e k n → R) :
    gen D i j (gen D l m f) = gen D l m (gen D i j f) := by
  obtain ⟨F, rfl⟩ : ∃ F, pull F = f := ⟨_, pull_extend f⟩
  rw [gen_pull W hij, gen_pull W hlm, gen_pull W hij, gen_pull W hlm]
  funext w
  exact big_comm D (Fin.ne_of_val_ne (by omega)) (Fin.ne_of_val_ne (by omega))
    (Fin.ne_of_val_ne (by omega)) (Fin.ne_of_val_ne (by omega)) F _

end Operators

end QOU.WenzlPath.Alcove
