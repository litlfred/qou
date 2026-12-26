import BraidKnotOctonion.MilnorTriple.RackCocycle

set_option autoImplicit false

/-!
# The crossing weights of the triple linking number

A strand of one of three chosen components (labels 0, 1, 2) carries, besides its label, a vector
`u` with values in a commutative ring `R`: `u d` counts, with signs, the crossings at which the
strand has so far passed under component `d`. These labels form a rack. For three different
indices `i, j, k` the weight

  `[x ∈ k, y ∈ j] (u_i(x) − u_i(y)) + [x ∈ k, y ∈ i] u_j(y)`

of a crossing at which `x` passes under `y` is a cocycle. On closed labellings its sum is
antisymmetric in `i, j` and invariant under the cyclic shift `(i, j, k) → (j, k, i)`; the
second statement uses the position of the strands in the braid.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier Finset

variable {R : Type*} [CommRing R]

/-- A label: which of the three components (`none` for any other component), and the numbers of
crossings passed so far under each of them. -/
abbrev Lab (R : Type*) := Option (Fin 3) × (Fin 3 → R)

/-- 1 if the label is `d`, else 0. -/
def ind (R : Type*) [CommRing R] (c : Option (Fin 3)) (d : Fin 3) : R := if c = some d then 1 else 0

/-- The change of `u` at a crossing: a strand labelled `c` passes under a strand labelled `c'`. -/
def bump (R : Type*) [CommRing R] (c c' : Option (Fin 3)) (d : Fin 3) : R :=
  if c = none ∨ c = some d then 0 else ind R c' d

/-- The rack of labels. -/
def labRack (R : Type*) [CommRing R] : Rack (Lab R) where
  op y :=
    { toFun := fun x => (x.1, fun d => x.2 d + bump R x.1 y.1 d)
      invFun := fun x => (x.1, fun d => x.2 d - bump R x.1 y.1 d)
      left_inv := fun x => by simp
      right_inv := fun x => by simp }
  dist x y z := by
    refine Prod.ext rfl ?_
    funext d
    simp only [Equiv.coe_fn_mk]
    ring

@[simp] theorem labRack_fst (x y : Lab R) : ((labRack R).op y x).1 = x.1 := rfl
@[simp] theorem labRack_snd (x y : Lab R) (d : Fin 3) :
    ((labRack R).op y x).2 d = x.2 d + bump R x.1 y.1 d := rfl

/-- The weight of a crossing at which `x` passes under `y`. -/
def tripleWt (i j k : Fin 3) (x y : Lab R) : R :=
  (if x.1 = some k ∧ y.1 = some j then x.2 i - y.2 i else 0) +
    (if x.1 = some k ∧ y.1 = some i then y.2 j else 0)

theorem tripleWt_cocycle {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)
    (x y z : Lab R) :
    tripleWt i j k x y + tripleWt i j k ((labRack R).op y x) z =
      tripleWt i j k x z + tripleWt i j k ((labRack R).op z x) ((labRack R).op z y) := by
  obtain ⟨cx, x⟩ := x
  obtain ⟨cy, y⟩ := y
  obtain ⟨cz, z⟩ := z
  simp only [tripleWt, labRack_fst, labRack_snd, bump, ind]
  by_cases hx : cx = some k
  swap
  · simp [hx]
  subst hx
  by_cases y1 : cy = some j
  · subst y1
    by_cases z1 : cz = some j
    · subst z1; simp [hij.symm, hik.symm, hjk.symm]; ring
    by_cases z2 : cz = some i
    · subst z2; simp [hij, hij.symm, hik, hik.symm, hjk, hjk.symm]; ring
    simp [z1, z2, hij, hij.symm, hik, hik.symm, hjk, hjk.symm]
  by_cases y2 : cy = some i
  · subst y2
    by_cases z1 : cz = some j
    · subst z1; simp [hij, hij.symm, hik, hik.symm, hjk, hjk.symm]; ring
    by_cases z2 : cz = some i
    · subst z2; simp [hij, hik.symm, hjk.symm]; ring
    simp [z1, z2, hij, hij.symm, hik, hik.symm, hjk, hjk.symm]
  simp [y1, y2]

/-- The triple weight as a cocycle. -/
def tripleCocycle {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k) :
    (labRack R).Cocycle R := ⟨tripleWt i j k, tripleWt_cocycle hij hik hjk⟩

/-! ### Potentials that see the position of a strand -/

variable {m : ℕ}

/-- The number of strands of component `d` to the left of position `p`. -/
def leftCount (t : Fin (m + 1) → Lab R) (p : Fin (m + 1)) (d : Fin 3) : R :=
  ∑ q, if q < p then ind R (t q).1 d else 0

theorem leftCount_succ (t : Fin (m + 1) → Lab R) (i : Fin m) (d : Fin 3) :
    leftCount t i.succ d = leftCount t i.castSucc d + ind R (t i.castSucc).1 d := by
  have h : ∀ q : Fin (m + 1), (if q < i.succ then ind R (t q).1 d else 0) =
      (if q < i.castSucc then ind R (t q).1 d else 0) +
        if q = i.castSucc then ind R (t i.castSucc).1 d else 0 := by
    intro q
    by_cases a : q = i.castSucc
    · subst a; simp
    · have : q < i.succ ↔ q < i.castSucc := by
        simp only [Fin.lt_def, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at a ⊢; omega
      simp [this, a]
  simp only [leftCount, h, sum_add_distrib, sum_ite_eq', mem_univ, if_true]

theorem cross_fst (t : Fin (m + 1) → Lab R) (i : Fin m) (q : Fin (m + 1)) :
    (Rack.crossFun (labRack R) i t q).1 = (t (Equiv.swap i.castSucc i.succ q)).1 := by
  by_cases a : q = i.castSucc
  · subst a; simp
  by_cases b : q = i.succ
  · subst b; simp
  rw [Rack.crossFun_other i t a b, Equiv.swap_apply_of_ne_of_ne a b]

theorem leftCount_cross (t : Fin (m + 1) → Lab R) (i : Fin m) {p : Fin (m + 1)} (hp : p ≠ i.succ)
    (d : Fin 3) : leftCount (Rack.crossFun (labRack R) i t) p d = leftCount t p d := by
  unfold leftCount
  rw [← Equiv.sum_comp (Equiv.swap i.castSucc i.succ) (fun q => if q < p then ind R (t q).1 d else 0)]
  refine sum_congr rfl fun q _ => ?_
  rw [cross_fst]
  have : Equiv.swap i.castSucc i.succ q < p ↔ q < p := by
    by_cases a : q = i.castSucc
    · subst a
      rw [Equiv.swap_apply_left]
      simp only [ne_eq, Fin.lt_def, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at hp ⊢; omega
    by_cases b : q = i.succ
    · subst b
      rw [Equiv.swap_apply_right]
      simp only [ne_eq, Fin.lt_def, Fin.ext_iff, Fin.coe_castSucc, Fin.val_succ] at hp ⊢; omega
    rw [Equiv.swap_apply_of_ne_of_ne a b]
  simp [this]

/-- A sum over the strands of a function of the label and of the number of strands to the left. -/
def posSum (g : Lab R → (Fin 3 → R) → R) (t : Fin (m + 1) → Lab R) : R :=
  ∑ p, g (t p) (leftCount t p)

/-- How such a sum changes at a crossing. -/
theorem posSum_cross (g : Lab R → (Fin 3 → R) → R) (t : Fin (m + 1) → Lab R) (i : Fin m) :
    posSum g (Rack.crossFun (labRack R) i t) - posSum g t =
      g (t i.succ) (leftCount t i.castSucc) +
        g ((labRack R).op (t i.succ) (t i.castSucc))
          (fun d => leftCount t i.castSucc d + ind R (t i.succ).1 d) -
      (g (t i.castSucc) (leftCount t i.castSucc) +
        g (t i.succ) (fun d => leftCount t i.castSucc d + ind R (t i.castSucc).1 d)) := by
  have hne := Rack.castSucc_ne_succ i
  unfold posSum
  rw [← sum_sub_distrib, sum_eq_add i.castSucc i.succ hne]
  · have h1 : leftCount (Rack.crossFun (labRack R) i t) i.castSucc = leftCount t i.castSucc :=
      funext fun d => leftCount_cross t i hne d
    have h2 : leftCount (Rack.crossFun (labRack R) i t) i.succ =
        fun d => leftCount t i.castSucc d + ind R (t i.succ).1 d := by
      funext d; rw [leftCount_succ, h1, Rack.crossFun_castSucc]
    have h3 : leftCount t i.succ = fun d => leftCount t i.castSucc d + ind R (t i.castSucc).1 d :=
      funext fun d => leftCount_succ t i d
    rw [h1, h2, h3, Rack.crossFun_castSucc, Rack.crossFun_succ]
    ring
  · intro p _ hp
    rw [Rack.crossFun_other i t hp.1 hp.2,
      show leftCount (Rack.crossFun (labRack R) i t) p = leftCount t p from
        funext fun d => leftCount_cross t i hp.2 d, sub_self]
  · intro h; exact absurd (mem_univ _) h
  · intro h; exact absurd (mem_univ _) h

/-- If the difference of two crossing weights is the change of such a sum, the two totals agree
on closed labellings. -/
theorem total_eq_of_posSum (w w' : (labRack R).Cocycle R) (g : Lab R → (Fin 3 → R) → R)
    (h : ∀ (x y : Lab R) (l : Fin 3 → R), w.wt x y - w'.wt x y =
      g y l + g ((labRack R).op y x) (fun d => l d + ind R y.1 d) -
        (g x l + g y (fun d => l d + ind R x.1 d)))
    (b : Braid m) (t : Fin (m + 1) → Lab R) (ht : (labRack R).braidCol b t = t) :
    w.total b t = w'.total b t := by
  let v : (labRack R).Cocycle R := ⟨fun x y => w.wt x y - w'.wt x y, fun x y z => by
    have h1 := w.cocycle x y z
    have h2 := w'.cocycle x y z
    linear_combination h1 - h2⟩
  have e1 := Rack.total_of_lin w w' v (AddMonoidHom.id R) (fun _ : Fin (m + 1) → Lab R => True)
    (fun _ _ _ => trivial) (fun i t _ => by simp [v]) b t trivial
  have e2 := v.total_eq_sub (posSum g) (fun i t => by rw [posSum_cross]; exact h _ _ _) b t
  rw [e1, AddMonoidHom.id_apply, e2, v.col_eq, ht, sub_self, add_zero]

variable {i j k : Fin 3} (hij : i ≠ j) (hik : i ≠ k) (hjk : j ≠ k)

/-- **Antisymmetry** in the first two components. -/
theorem triple_swap (b : Braid m) (t : Fin (m + 1) → Lab R) (ht : (labRack R).braidCol b t = t) :
    (tripleCocycle (R := R) hij.symm hjk hik).total b t = -(tripleCocycle hij hik hjk).total b t := by
  let w' : (labRack R).Cocycle R := ⟨fun x y => -tripleWt i j k x y, fun x y z => by
    have h2 := tripleWt_cocycle hij hik hjk x y z
    linear_combination -h2⟩
  have e : (tripleCocycle (R := R) hij.symm hjk hik).total b t = w'.total b t := by
    refine total_eq_of_posSum _ _ (fun x _ => ind R x.1 k * x.2 i * x.2 j) (fun x y l => ?_) b t ht
    obtain ⟨cx, x⟩ := x
    obtain ⟨cy, y⟩ := y
    simp only [tripleCocycle, w', tripleWt, labRack_fst, labRack_snd, bump, ind]
    by_cases hx : cx = some k
    · subst hx
      by_cases y1 : cy = some j
      · subst y1; simp [hij, hij.symm, hik, hik.symm, hjk, hjk.symm]; ring
      by_cases y2 : cy = some i
      · subst y2; simp [hij, hij.symm, hik, hik.symm, hjk, hjk.symm]; ring
      simp [y1, y2]; ring
    · simp [hx]
  rw [e]
  have := Rack.map_total (tripleCocycle hij hik hjk) w' id (fun _ _ => rfl) (-AddMonoidHom.id R)
    (fun x y => by simp [tripleCocycle, w']) b t
  simpa using this.symm

/-- **Cyclic symmetry.** -/
theorem triple_cyclic (b : Braid m) (t : Fin (m + 1) → Lab R)
    (ht : (labRack R).braidCol b t = t) :
    (tripleCocycle (R := R) hij hik hjk).total b t =
      (tripleCocycle (R := R) hjk hij.symm hik.symm).total b t := by
  refine total_eq_of_posSum _ _ (fun x l => -(ind R x.1 i * l k * x.2 j) +
    ind R x.1 k * x.2 j * (x.2 i - l i) - ind R x.1 j * (x.2 k - l k) * (x.2 i - l i))
    (fun x y l => ?_) b t ht
  obtain ⟨cx, x⟩ := x
  obtain ⟨cy, y⟩ := y
  simp only [tripleCocycle, tripleWt, labRack_fst, labRack_snd, bump, ind]
  have key : ∀ c : Option (Fin 3), c = some i ∨ c = some j ∨ c = some k ∨
      (c ≠ some i ∧ c ≠ some j ∧ c ≠ some k) := fun c => by tauto
  rcases key cx with rfl | rfl | rfl | ⟨a1, a2, a3⟩ <;>
    rcases key cy with rfl | rfl | rfl | ⟨b1, b2, b3⟩ <;>
    simp [*, hij.symm, hik.symm, hjk.symm] <;> ring

end BraidKnotOctonion.MilnorTriple
