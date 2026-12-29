import QOU.BraidsAndKnots.LinkCarrier

set_option autoImplicit false

/-!
# Braid groups acting on coloured strands, with a cocycle

A crossing of a braid changes the colour of the strand that passes under, by an operation that
depends on the colour of the strand passing over. If the operation is self-distributive, the
braid group acts on the colourings of its strands, for any set of colours. A weight attached to
each crossing, additive and satisfying the matching cocycle condition, then has a sum over the
crossings of a braid that depends on the braid only, not on the word.

* `Rack` : the operation, invertible in the under colour, self-distributive.
* `Rack.Cocycle` : a crossing weight with values in an abelian group.
* `Rack.Cocycle.act` : the action of the braid group on m + 1 strands on pairs (colouring, sum).
* `Rack.Cocycle.col`, `Rack.Cocycle.total` : its two components.
* `perm` : the permutation of the strands, and `label_col` : a colour label that no crossing
  changes is carried along by the permutation.

Convention: σᵢ takes the strand at position i under the strand at position i + 1.

-- Ref: [joyce1982] Joyce, "A classifying invariant of knots, the knot quandle",
--   J. Pure Appl. Algebra 23 (1982) 37–65
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier

/-- A self-distributive operation on colours: `op y x` is the colour of a strand of colour `x`
after it has passed under a strand of colour `y`. -/
structure Rack (X : Type*) where
  op : X → X ≃ X
  dist : ∀ x y z, op z (op y x) = op (op z y) (op z x)

namespace Rack

variable {X : Type*} {A : Type*} [AddCommGroup A]

/-- A weight of crossings; `wt x y` is the weight of a positive crossing at which colour `x`
passes under colour `y`. -/
structure Cocycle (Q : Rack X) (A : Type*) [AddCommGroup A] where
  wt : X → X → A
  cocycle : ∀ x y z, wt x y + wt (Q.op y x) z = wt x z + wt (Q.op z x) (Q.op z y)

variable {Q : Rack X} (w : Q.Cocycle A) {m : ℕ}

/-- The positive crossing of the strands at positions `i` and `i + 1`, on colours. -/
def crossFun (Q : Rack X) (i : Fin m) (t : Fin (m + 1) → X) : Fin (m + 1) → X := fun p =>
  if p = i.castSucc then t i.succ else if p = i.succ then Q.op (t i.succ) (t i.castSucc) else t p

/-- The negative crossing on colours. -/
def uncrossFun (Q : Rack X) (i : Fin m) (t : Fin (m + 1) → X) : Fin (m + 1) → X := fun p =>
  if p = i.castSucc then (Q.op (t i.castSucc)).symm (t i.succ)
  else if p = i.succ then t i.castSucc else t p

theorem castSucc_ne_succ (i : Fin m) : i.castSucc ≠ i.succ := by
  intro h; have := congrArg Fin.val h; simp at this

@[simp] theorem crossFun_castSucc (i : Fin m) (t : Fin (m + 1) → X) :
    crossFun Q i t i.castSucc = t i.succ := by simp [crossFun]

@[simp] theorem crossFun_succ (i : Fin m) (t : Fin (m + 1) → X) :
    crossFun Q i t i.succ = Q.op (t i.succ) (t i.castSucc) := by
  simp [crossFun, (castSucc_ne_succ i).symm]

theorem crossFun_other (i : Fin m) (t : Fin (m + 1) → X) {p : Fin (m + 1)}
    (h : p ≠ i.castSucc) (h' : p ≠ i.succ) : crossFun Q i t p = t p := by
  simp [crossFun, h, h']

theorem uncross_cross (i : Fin m) (t : Fin (m + 1) → X) :
    uncrossFun Q i (crossFun Q i t) = t := by
  funext p
  by_cases h : p = i.castSucc
  · subst h; simp [uncrossFun]
  · by_cases h' : p = i.succ
    · subst h'; simp [uncrossFun, (castSucc_ne_succ i).symm]
    · simp [uncrossFun, h, h', crossFun]

theorem cross_uncross (i : Fin m) (t : Fin (m + 1) → X) :
    crossFun Q i (uncrossFun Q i t) = t := by
  funext p
  by_cases h : p = i.castSucc
  · subst h; simp [uncrossFun, (castSucc_ne_succ i).symm]
  · by_cases h' : p = i.succ
    · subst h'; simp [uncrossFun, (castSucc_ne_succ i).symm]
    · simp [uncrossFun, h, h', crossFun]

namespace Cocycle

/-- The generator σᵢ acting on a colouring together with a running sum. -/
def gen (i : Fin m) : Equiv.Perm ((Fin (m + 1) → X) × A) where
  toFun s := (crossFun Q i s.1, s.2 + w.wt (s.1 i.castSucc) (s.1 i.succ))
  invFun s := (uncrossFun Q i s.1,
    s.2 - w.wt (uncrossFun Q i s.1 i.castSucc) (uncrossFun Q i s.1 i.succ))
  left_inv s := by simp [uncross_cross]
  right_inv s := by simp [cross_uncross]

theorem gen_apply (i : Fin m) (s : (Fin (m + 1) → X) × A) :
    w.gen i s = (crossFun Q i s.1, s.2 + w.wt (s.1 i.castSucc) (s.1 i.succ)) := rfl

theorem gen_comm (i j : Fin m) (h : i.val + 2 ≤ j.val) : w.gen i * w.gen j = w.gen j * w.gen i := by
  have h1 : i.castSucc ≠ j.castSucc := by simp [Fin.ext_iff]; omega
  have h2 : i.castSucc ≠ j.succ := by simp [Fin.ext_iff]; omega
  have h3 : i.succ ≠ j.castSucc := by simp [Fin.ext_iff]; omega
  have h4 : i.succ ≠ j.succ := by simp [Fin.ext_iff]; omega
  ext1 s
  simp only [Equiv.Perm.mul_apply, gen_apply]
  refine Prod.ext ?_ ?_
  · funext p
    by_cases a : p = i.castSucc
    · subst a; simp [crossFun, h1, h2, h3, h4]
    by_cases b : p = i.succ
    · subst b; simp [crossFun, h1, h2, h3, h4]
    by_cases c : p = j.castSucc
    · subst c; simp [crossFun, h1.symm, h3.symm, h2.symm, h4.symm]
    by_cases d : p = j.succ
    · subst d; simp [crossFun, h1.symm, h3.symm, h2.symm, h4.symm]
    simp [crossFun, a, b, c, d]
  · simp only [crossFun_other j _ h1 h2, crossFun_other j _ h3 h4,
      crossFun_other i _ h1.symm h3.symm, crossFun_other i _ h2.symm h4.symm]
    abel

theorem gen_braid (i j : Fin m) (h : i.val + 1 = j.val) :
    w.gen i * w.gen j * w.gen i = w.gen j * w.gen i * w.gen j := by
  have e : j.castSucc = i.succ := by simp [Fin.ext_iff]; omega
  have h1 : i.castSucc ≠ i.succ := castSucc_ne_succ i
  have h2 : i.castSucc ≠ j.succ := by simp [Fin.ext_iff]; omega
  have h3 : i.succ ≠ j.succ := by simp [Fin.ext_iff]; omega
  ext1 s
  simp only [Equiv.Perm.mul_apply, gen_apply]
  refine Prod.ext ?_ ?_
  · funext p
    by_cases a : p = i.castSucc
    · subst a; simp only [crossFun, e, h1, h2, h3, h1.symm, h2.symm, h3.symm, if_true, if_false]
    by_cases b : p = i.succ
    · subst b; simp only [crossFun, e, h1, h2, h3, h1.symm, h2.symm, h3.symm, if_true, if_false]
    by_cases d : p = j.succ
    · subst d
      simp only [crossFun, e, h1, h2, h3, h1.symm, h2.symm, h3.symm, if_true, if_false]
      exact Q.dist _ _ _
    simp [crossFun, e, a, b, d]
  · have k := w.cocycle (s.1 i.castSucc) (s.1 i.succ) (s.1 j.succ)
    simp only [crossFun, e, h1, h2, h3, h1.symm, h2.symm, h3.symm, if_true, if_false]
    rw [show ∀ a b c d : A, a + b + c + d = a + (b + c) + d from fun a b c d => by abel, k]
    abel

/-- **The action of the braid group** on colourings of its strands with a running sum. -/
def act (m : ℕ) : Braid m →* Equiv.Perm ((Fin (m + 1) → X) × A) :=
  lift (fun i => w.gen i) (fun i j h => w.gen_braid i j h) (fun i j h => w.gen_comm i j h)

@[simp] theorem act_σ (i : Fin m) : w.act m (σ i) = w.gen i := lift_σ _ _ _ _

/-- The colouring after the braid. -/
def col (b : Braid m) (t : Fin (m + 1) → X) : Fin (m + 1) → X := (w.act m b (t, 0)).1

/-- The sum of the crossing weights of the braid. -/
def total (b : Braid m) (t : Fin (m + 1) → X) : A := (w.act m b (t, 0)).2

end Cocycle

/-! ### Induction on braids -/

/-- A property of braids that holds for 1, for the generators, and is stable under products and
inverses holds for every braid. -/
theorem braid_induction {P : Braid m → Prop} (h1 : P 1) (hσ : ∀ i, P (σ i))
    (hmul : ∀ a b, P a → P b → P (a * b)) (hinv : ∀ a, P a → P a⁻¹) (b : Braid m) : P b := by
  refine QuotientGroup.induction_on b fun x => ?_
  induction x using FreeGroup.induction_on with
  | one => exact h1
  | of i => exact hσ i
  | inv_of i h => exact hinv _ h
  | mul x y hx hy => exact hmul _ _ hx hy

namespace Cocycle

theorem act_eq (b : Braid m) : ∀ t : Fin (m + 1) → X, ∀ a : A,
    w.act m b (t, a) = (w.col b t, a + w.total b t) := by
  induction b using braid_induction with
  | h1 => intro t a; simp [col, total]
  | hσ i => intro t a; simp [col, total, gen_apply]
  | hmul x y hx hy =>
    intro t a
    have h0 : w.act m (x * y) (t, 0) = (w.col x (w.col y t), w.total y t + w.total x (w.col y t)) := by
      rw [map_mul, Equiv.Perm.mul_apply, hy, hx, zero_add]
    have h1 : w.col (x * y) t = w.col x (w.col y t) := by rw [col, h0]
    have h2 : w.total (x * y) t = w.total y t + w.total x (w.col y t) := by rw [total, h0]
    rw [map_mul, Equiv.Perm.mul_apply, hy, hx, h1, h2, add_assoc]
  | hinv x hx =>
    intro t a
    have key : ∀ a : A, w.act m x⁻¹ (t, a) =
        (w.col x⁻¹ t, a - w.total x (w.col x⁻¹ t)) := by
      intro a
      rw [map_inv, Equiv.Perm.inv_eq_iff_eq, hx]
      have h2 : w.act m x (w.act m x⁻¹ (t, 0)) = (t, 0) := by
        rw [map_inv]; exact Equiv.apply_symm_apply _ _
      have h3 : w.act m x⁻¹ (t, 0) = (w.col x⁻¹ t, w.total x⁻¹ t) := rfl
      rw [h3, hx] at h2
      have h4 := congrArg Prod.fst h2
      simp only at h4
      rw [h4, sub_add_cancel]
    have h5 : w.total x⁻¹ t = 0 - w.total x (w.col x⁻¹ t) := congrArg Prod.snd (key 0)
    rw [key, h5, zero_sub, sub_eq_add_neg]

@[simp] theorem col_one (t : Fin (m + 1) → X) : w.col 1 t = t := by simp [col]
@[simp] theorem total_one (t : Fin (m + 1) → X) : w.total 1 t = 0 := by simp [total]
@[simp] theorem col_σ (i : Fin m) (t : Fin (m + 1) → X) : w.col (σ i) t = crossFun Q i t := by
  simp [col, gen_apply]
@[simp] theorem total_σ (i : Fin m) (t : Fin (m + 1) → X) :
    w.total (σ i) t = w.wt (t i.castSucc) (t i.succ) := by simp [total, gen_apply]

theorem col_mul (x y : Braid m) (t : Fin (m + 1) → X) : w.col (x * y) t = w.col x (w.col y t) := by
  have := w.act_eq (x * y) t 0
  rw [map_mul, Equiv.Perm.mul_apply, act_eq, act_eq] at this
  exact (congrArg Prod.fst this).symm

theorem total_mul (x y : Braid m) (t : Fin (m + 1) → X) :
    w.total (x * y) t = w.total y t + w.total x (w.col y t) := by
  have := w.act_eq (x * y) t 0
  rw [map_mul, Equiv.Perm.mul_apply, act_eq, act_eq] at this
  simpa using (congrArg Prod.snd this).symm

@[simp] theorem col_inv_col (x : Braid m) (t : Fin (m + 1) → X) : w.col x⁻¹ (w.col x t) = t := by
  rw [← col_mul, inv_mul_cancel, col_one]

@[simp] theorem col_col_inv (x : Braid m) (t : Fin (m + 1) → X) : w.col x (w.col x⁻¹ t) = t := by
  rw [← col_mul, mul_inv_cancel, col_one]

theorem total_inv (x : Braid m) (t : Fin (m + 1) → X) :
    w.total x⁻¹ t = - w.total x (w.col x⁻¹ t) := by
  have := w.total_mul x x⁻¹ t
  rw [mul_inv_cancel, total_one] at this
  exact eq_neg_of_add_eq_zero_left this.symm

theorem col_conj (g b : Braid m) {t : Fin (m + 1) → X} (h : w.col b t = t) :
    w.col (g * b * g⁻¹) (w.col g t) = w.col g t := by
  rw [col_mul, col_inv_col, col_mul, h]

/-- The sum over the crossings of a closed colouring does not change under conjugation. -/
theorem total_conj (g b : Braid m) {t : Fin (m + 1) → X} (h : w.col b t = t) :
    w.total (g * b * g⁻¹) (w.col g t) = w.total b t := by
  rw [total_mul, total_inv, col_inv_col, total_mul, h]
  abel

/-- **Telescoping.** If each generator changes `P` by its weight, the total weight of a braid is
the change of `P`; in particular it vanishes on a closed colouring. -/
theorem total_eq_sub (P : (Fin (m + 1) → X) → A)
    (h : ∀ i t, w.wt (t i.castSucc) (t i.succ) = P (crossFun Q i t) - P t)
    (b : Braid m) : ∀ t, w.total b t = P (w.col b t) - P t := by
  induction b using braid_induction with
  | h1 => intro t; simp
  | hσ i => intro t; simp [h]
  | hmul x y hx hy => intro t; rw [total_mul, hx, hy, col_mul]; abel
  | hinv x hx => intro t; rw [total_inv, hx, col_col_inv]; abel

end Cocycle

/-! ### The colouring alone, and maps of colours -/

/-- The zero cocycle. -/
def zeroCocycle (Q : Rack X) : Q.Cocycle ℤ := ⟨fun _ _ => 0, by simp⟩

/-- The action of a braid on colourings of its strands. -/
def braidCol (Q : Rack X) (b : Braid m) (t : Fin (m + 1) → X) : Fin (m + 1) → X :=
  Q.zeroCocycle.col b t

variable (Q)

@[simp] theorem braidCol_one (t : Fin (m + 1) → X) : Q.braidCol 1 t = t := Cocycle.col_one _ _
@[simp] theorem braidCol_σ (i : Fin m) (t : Fin (m + 1) → X) :
    Q.braidCol (σ i) t = crossFun Q i t := Cocycle.col_σ _ _ _
theorem braidCol_mul (x y : Braid m) (t : Fin (m + 1) → X) :
    Q.braidCol (x * y) t = Q.braidCol x (Q.braidCol y t) := Cocycle.col_mul _ _ _ _
@[simp] theorem braidCol_inv_col (x : Braid m) (t : Fin (m + 1) → X) :
    Q.braidCol x⁻¹ (Q.braidCol x t) = t := Cocycle.col_inv_col _ _ _
@[simp] theorem braidCol_col_inv (x : Braid m) (t : Fin (m + 1) → X) :
    Q.braidCol x (Q.braidCol x⁻¹ t) = t := Cocycle.col_col_inv _ _ _

variable {Q}

/-- Two actions of the braid group, given on generators, that are intertwined by `f` on
generators are intertwined by `f` for every braid. -/
theorem intertwine {T S : Type*} (F : Braid m →* Equiv.Perm T) (G : Braid m →* Equiv.Perm S)
    (f : T → S) (h : ∀ i t, f (F (σ i) t) = G (σ i) (f t)) (b : Braid m) :
    ∀ t, f (F b t) = G b (f t) := by
  induction b using braid_induction with
  | h1 => intro t; simp
  | hσ i => exact h i
  | hmul x y hx hy => intro t; rw [map_mul, map_mul, Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hx, hy]
  | hinv x hx =>
    intro t
    have := hx (F x⁻¹ t)
    rw [map_inv, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    rw [map_inv, map_inv, Equiv.Perm.eq_inv_iff_eq, Equiv.Perm.inv_def, ← this]

theorem Cocycle.col_eq (w : Q.Cocycle A) (b : Braid m) (t : Fin (m + 1) → X) :
    w.col b t = Q.braidCol b t := by
  induction b using braid_induction generalizing t with
  | h1 => simp
  | hσ i => simp
  | hmul x y hx hy => rw [col_mul, braidCol_mul, hy, hx]
  | hinv x hx =>
    have := hx (w.col x⁻¹ t)
    rw [Cocycle.col_col_inv] at this
    conv_rhs => rw [this]
    rw [braidCol_inv_col]

/-- A map of colours that respects the two operations and weights respects the actions and the
sums. -/
theorem map_col {Y : Type*} {Q' : Rack Y} (f : X → Y) (hf : ∀ x y, f (Q.op y x) = Q'.op (f y) (f x))
    (b : Braid m) : ∀ t : Fin (m + 1) → X, f ∘ Q.braidCol b t = Q'.braidCol b (f ∘ t) := by
  have hg : ∀ (i : Fin m) (t : Fin (m + 1) → X),
      f ∘ crossFun Q i t = crossFun Q' i (f ∘ t) := by
    intro i t; funext p
    simp only [crossFun, Function.comp_apply]
    split_ifs <;> simp [hf]
  induction b using braid_induction with
  | h1 => intro t; simp
  | hσ i => intro t; simp [hg]
  | hmul x y hx hy => intro t; rw [braidCol_mul, hx, hy, braidCol_mul]
  | hinv x hx =>
    intro t
    have := hx (Q.braidCol x⁻¹ t)
    rw [braidCol_col_inv] at this
    rw [this, braidCol_inv_col]

theorem map_total {Y B : Type*} [AddCommGroup B] {Q' : Rack Y} (w : Q.Cocycle A) (w' : Q'.Cocycle B)
    (f : X → Y) (hf : ∀ x y, f (Q.op y x) = Q'.op (f y) (f x)) (g : A →+ B)
    (hw : ∀ x y, g (w.wt x y) = w'.wt (f x) (f y))
    (b : Braid m) : ∀ t : Fin (m + 1) → X, g (w.total b t) = w'.total b (f ∘ t) := by
  induction b using braid_induction with
  | h1 => intro t; simp
  | hσ i => intro t; simp [hw]
  | hmul x y hx hy =>
    intro t
    rw [Cocycle.total_mul, map_add, hx, hy, Cocycle.total_mul, w.col_eq, map_col f hf, w'.col_eq]
  | hinv x hx =>
    intro t
    rw [Cocycle.total_inv, map_neg, hx, Cocycle.total_inv, w.col_eq, map_col f hf, w'.col_eq]

/-- Totals are additive in the weight. -/
theorem total_of_lin {A₁ : Type*} [AddCommGroup A₁] (w₁ w₂ : Q.Cocycle A) (w₃ : Q.Cocycle A₁)
    (g : A₁ →+ A) (T : (Fin (m + 1) → X) → Prop)
    (hT : ∀ (b : Braid m) t, T t → T (Q.braidCol b t))
    (h : ∀ (i : Fin m) t, T t → w₁.wt (t i.castSucc) (t i.succ) =
      w₂.wt (t i.castSucc) (t i.succ) + g (w₃.wt (t i.castSucc) (t i.succ)))
    (b : Braid m) : ∀ t, T t → w₁.total b t = w₂.total b t + g (w₃.total b t) := by
  induction b using braid_induction with
  | h1 => intro t _; simp
  | hσ i => intro t ht; simp [h i t ht]
  | hmul x y hx hy =>
    intro t ht
    simp only [Cocycle.total_mul, Cocycle.col_eq, hy t ht, hx _ (hT y t ht), map_add]
    abel
  | hinv x hx =>
    intro t ht
    simp only [Cocycle.total_inv, Cocycle.col_eq, hx _ (hT x⁻¹ t ht), map_neg]
    abel

/-! ### The permutation of the strands -/

/-- The operation that changes no colour. -/
def trivialRack (C : Type*) : Rack C := ⟨fun _ => Equiv.refl C, fun _ _ _ => rfl⟩

end Rack

theorem swap_braid {T : Type*} [DecidableEq T] {a b c : T} (h1 : a ≠ b) (h2 : a ≠ c) (h3 : b ≠ c) :
    Equiv.swap a b * Equiv.swap b c * Equiv.swap a b =
      Equiv.swap b c * Equiv.swap a b * Equiv.swap b c := by
  rw [Equiv.swap_mul_swap_mul_swap h1 h2, Equiv.swap_comm a b, Equiv.swap_comm b c,
    Equiv.swap_mul_swap_mul_swap h3.symm h2.symm]
  exact Equiv.swap_comm _ _

theorem swap_far {T : Type*} [DecidableEq T] {a b c d : T} (h1 : a ≠ c) (h2 : a ≠ d) (h3 : b ≠ c)
    (h4 : b ≠ d) : Equiv.swap a b * Equiv.swap c d = Equiv.swap c d * Equiv.swap a b := by
  refine (Equiv.Perm.Disjoint.commute fun x => ?_)
  by_cases h : x = a ∨ x = b
  · right
    rcases h with rfl | rfl
    exacts [Equiv.swap_apply_of_ne_of_ne h1 h2, Equiv.swap_apply_of_ne_of_ne h3 h4]
  · left
    rw [not_or] at h
    exact Equiv.swap_apply_of_ne_of_ne h.1 h.2

theorem swap_gen_braid {m : ℕ} (i j : Fin m) (h : i.val + 1 = j.val) :
    Equiv.swap i.castSucc i.succ * Equiv.swap j.castSucc j.succ * Equiv.swap i.castSucc i.succ =
      Equiv.swap j.castSucc j.succ * Equiv.swap i.castSucc i.succ *
        Equiv.swap j.castSucc j.succ := by
  have e : j.castSucc = i.succ := by simp [Fin.ext_iff]; omega
  have h2 : i.castSucc ≠ j.succ := by simp [Fin.ext_iff]; omega
  have h3 : i.succ ≠ j.succ := by simp [Fin.ext_iff]; omega
  rw [e]
  exact swap_braid (Rack.castSucc_ne_succ i) h2 h3

theorem swap_gen_comm {m : ℕ} (i j : Fin m) (h : i.val + 2 ≤ j.val) :
    Equiv.swap i.castSucc i.succ * Equiv.swap j.castSucc j.succ =
      Equiv.swap j.castSucc j.succ * Equiv.swap i.castSucc i.succ := by
  have h1 : i.castSucc ≠ j.castSucc := by simp [Fin.ext_iff]; omega
  have h2 : i.castSucc ≠ j.succ := by simp [Fin.ext_iff]; omega
  have h3 : i.succ ≠ j.castSucc := by simp [Fin.ext_iff]; omega
  have h4 : i.succ ≠ j.succ := by simp [Fin.ext_iff]; omega
  exact swap_far h1 h2 h3 h4

/-- The permutation of a braid: the strand that starts at position `p` ends at `perm b p`. -/
def perm (m : ℕ) : Braid m →* Equiv.Perm (Fin (m + 1)) :=
  lift (fun i => Equiv.swap i.castSucc i.succ) swap_gen_braid swap_gen_comm

@[simp] theorem perm_σ {m : ℕ} (i : Fin m) : perm m (σ i) = Equiv.swap i.castSucc i.succ :=
  lift_σ _ _ _ _

/-- A label that no crossing changes is carried along by the permutation. -/
theorem label_col {X C : Type*} {Q : Rack X} {m : ℕ} (f : X → C) (hf : ∀ x y, f (Q.op y x) = f x)
    (b : Braid m) : ∀ (t : Fin (m + 1) → X) p, f (Q.braidCol b t (perm m b p)) = f (t p) := by
  induction b using Rack.braid_induction with
  | h1 => intro t p; simp
  | hσ i =>
    intro t p
    rw [Rack.braidCol_σ, perm_σ]
    by_cases a : p = i.castSucc
    · subst a; simp [hf]
    by_cases a' : p = i.succ
    · subst a'; simp
    rw [Equiv.swap_apply_of_ne_of_ne a a', Rack.crossFun_other i t a a']
  | hmul x y hx hy => intro t p; rw [Rack.braidCol_mul, map_mul, Equiv.Perm.mul_apply, hx, hy]
  | hinv x hx =>
    intro t p
    have := hx (Q.braidCol x⁻¹ t) (perm m x⁻¹ p)
    rw [Rack.braidCol_col_inv, map_inv, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    rw [map_inv]; exact this.symm

end BraidKnotOctonion.MilnorTriple
