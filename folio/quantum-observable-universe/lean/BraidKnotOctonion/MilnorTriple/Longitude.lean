import BraidKnotOctonion.MilnorTriple.Markov
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The triple linking number is Milnor's coefficient of the longitude

Colour the strands of a braid by elements of a group, so that a strand of colour `x` passing under
a strand of colour `y` gets colour `y⁻¹ x y`. The colourings that the braid gives back are the
homomorphisms from the group of the closed braid. The word read along a component, one factor `y`
for each crossing passed under `y`, is the image of the longitude.

`Magnus R` is the group of truncated Magnus series `1 + a X + b Y + z XY`. Send the meridians of
component `T 0` to `1 + X + ∗ XY`, those of `T 1` to `1 + Y + ∗ XY`, and those of every other
component to `1`. Then:

* `longitude_eq` : the longitude of `T 2` is `1 + ℓ₂₀ X + ℓ₂₁ Y + z XY`;
* `longitude_triple` : if the linking numbers vanish in `R`, then `z` is the triple value, for
  every such colouring and every starting strand;
* `exists_colouring_iff` : such a colouring exists exactly when `ℓ₀₁` vanishes in `R`;
* `longitude_independent_iff` : `z` is the same for all colourings exactly when `ℓ₂₀` and `ℓ₂₁`
  vanish in `R`.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier Finset

variable {m : ℕ}

/-! ### Relations between two actions -/

theorem braidCol_σ_inv {X : Type*} (Q : Rack X) (i : Fin m) (t : Fin (m + 1) → X) :
    Q.braidCol (σ i)⁻¹ t = Rack.uncrossFun Q i t := by
  conv_lhs => rw [← Rack.cross_uncross (Q := Q) i t, ← Rack.braidCol_σ]
  exact Rack.braidCol_inv_col _ _ _

/-- A relation between colours that respects both operations and their inverses respects the
actions. -/
theorem rel_col {X Y : Type*} {Q : Rack X} {Q' : Rack Y} (r : X → Y → Prop)
    (h1 : ∀ x y x' y', r x x' → r y y' → r (Q.op y x) (Q'.op y' x'))
    (h2 : ∀ x y x' y', r x x' → r y y' → r ((Q.op y).symm x) ((Q'.op y').symm x'))
    (b : Braid m) : (∀ t t', (∀ p, r (t p) (t' p)) → ∀ p, r (Q.braidCol b t p) (Q'.braidCol b t' p)) ∧
      (∀ t t', (∀ p, r (t p) (t' p)) → ∀ p, r (Q.braidCol b⁻¹ t p) (Q'.braidCol b⁻¹ t' p)) := by
  induction b using Rack.braid_induction with
  | h1 => simp
  | hσ i =>
    constructor <;> intro t t' h p
    · rw [Rack.braidCol_σ, Rack.braidCol_σ]
      unfold Rack.crossFun
      split_ifs
      exacts [h _, h1 _ _ _ _ (h _) (h _), h _]
    · rw [braidCol_σ_inv, braidCol_σ_inv]
      unfold Rack.uncrossFun
      split_ifs
      exacts [h2 _ _ _ _ (h _) (h _), h _, h _]
  | hmul x y hx hy =>
    constructor <;> intro t t' h
    · rw [Rack.braidCol_mul, Rack.braidCol_mul]; exact hx.1 _ _ (hy.1 _ _ h)
    · rw [mul_inv_rev, Rack.braidCol_mul, Rack.braidCol_mul]; exact hy.2 _ _ (hx.2 _ _ h)
  | hinv x hx => exact ⟨hx.2, by rw [inv_inv]; exact hx.1⟩

/-! ### Colourings by a group, and the longitude -/

/-- The operation on pairs (colour, word): the strand passes under `y`, its colour is conjugated
and its word is multiplied by the colour of `y`. -/
def framedRack (G : Type*) [Group G] : Rack (G × G) where
  op y :=
    { toFun := fun x => (y.1⁻¹ * x.1 * y.1, x.2 * y.1)
      invFun := fun x => (y.1 * x.1 * y.1⁻¹, x.2 * y.1⁻¹)
      left_inv := fun x => by simp [mul_assoc]
      right_inv := fun x => by simp [mul_assoc] }
  dist x y z := by simp [mul_assoc]

/-- The operation on colours alone: conjugation. -/
def conjRack (G : Type*) [Group G] : Rack G where
  op y := ⟨fun x => y⁻¹ * x * y, fun x => y * x * y⁻¹, fun x => by simp [mul_assoc],
    fun x => by simp [mul_assoc]⟩
  dist x y z := by simp [mul_assoc]

section Group

variable {G : Type*} [Group G]

/-- The word that the strand starting at `p` picks up in one passage through the braid. -/
def pass (b : Braid m) (t : Fin (m + 1) → G) (p : Fin (m + 1)) : G :=
  ((framedRack G).braidCol b (fun q => (t q, 1)) (perm m b p)).2

/-- The number of strands of the component of `p`. -/
def strands (b : Braid m) (p : Fin (m + 1)) : ℕ := (univ.filter fun q => comp b q = comp b p).card

/-- **The longitude** of the component of `p`, read from the strand `p` once around the closure. -/
def longitude (b : Braid m) (t : Fin (m + 1) → G) (p : Fin (m + 1)) : G :=
  ((List.range (strands b p)).map fun n => pass b t ((perm m b ^ n) p)).prod

/-- Words multiply on the left by what the strand carried at the start. -/
theorem framed_mul (b : Braid m) (t h : Fin (m + 1) → G) (p : Fin (m + 1)) :
    ((framedRack G).braidCol b (fun q => (t q, h q)) (perm m b p)).2 = h p * pass b t p := by
  -- compare the tuple with words `h` and the tuple with words `1`, with an index carried along
  let Q : Rack ((G × G) × Fin (m + 1)) :=
    ⟨fun y => ((framedRack G).op y.1).prodCongr (Equiv.refl _), fun x y z =>
      Prod.ext ((framedRack G).dist x.1 y.1 z.1) rfl⟩
  have h1 := (rel_col (Q := Q) (Q' := framedRack G)
    (fun x y => y.1 = x.1.1 ∧ y.2 = h x.2 * x.1.2)
    (fun x y x' y' hx hy => by
      refine ⟨?_, ?_⟩
      · change y'.1⁻¹ * x'.1 * y'.1 = y.1.1⁻¹ * x.1.1 * y.1.1
        rw [hx.1, hy.1]
      · change x'.2 * y'.1 = h x.2 * (x.1.2 * y.1.1)
        rw [hx.2, hy.1, mul_assoc])
    (fun x y x' y' hx hy => by
      refine ⟨?_, ?_⟩
      · change y'.1 * x'.1 * y'.1⁻¹ = y.1.1 * x.1.1 * y.1.1⁻¹
        rw [hx.1, hy.1]
      · change x'.2 * y'.1⁻¹ = h x.2 * (x.1.2 * y.1.1⁻¹)
        rw [hx.2, hy.1, mul_assoc]) b).1 (fun q => ((t q, 1), q)) (fun q => (t q, h q))
    (fun q => ⟨rfl, (mul_one _).symm⟩) (perm m b p)
  have h2 := label_col (Q := Q) (fun x => x.2) (fun _ _ => rfl) b (fun q => ((t q, 1), q)) p
  have h3 := congrFun (Rack.map_col (Q := Q) (Q' := framedRack G) (fun x => x.1) (fun _ _ => rfl) b
    (fun q => ((t q, 1), q))) (perm m b p)
  simp only [Function.comp_apply] at h3
  rw [h1.2, h2, h3]
  rfl

/-- A tuple of words that changes along the closure by the words of the braid, up to central
factors, computes the longitude. -/
theorem longitude_of_telescope (b : Braid m) (t h c : Fin (m + 1) → G) (p : Fin (m + 1))
    (hc : ∀ q g, c q * g = g * c q)
    (hh : ∀ q, comp b q = comp b p → h q * pass b t q = h (perm m b q) * c q) :
    longitude b t p = ((List.range (strands b p)).map fun n => c ((perm m b ^ n) p)).prod := by
  have hcomp : ∀ n : ℕ, comp b ((perm m b ^ n) p) = comp b p := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [pow_succ', Equiv.Perm.mul_apply, comp_perm, ih]
  have key : ∀ n : ℕ, h p * ((List.range n).map fun n => pass b t ((perm m b ^ n) p)).prod =
      h ((perm m b ^ n) p) * ((List.range n).map fun n => c ((perm m b ^ n) p)).prod := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ, List.map_append, List.prod_append, ← mul_assoc, ih, List.map_append,
        List.prod_append]
      simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
      have hcen : ∀ (l : List ℕ) (g : G), (l.map fun n => c ((perm m b ^ n) p)).prod * g =
          g * (l.map fun n => c ((perm m b ^ n) p)).prod := by
        intro l g
        induction l with
        | nil => simp
        | cons a l ihl => rw [List.map_cons, List.prod_cons, mul_assoc, ihl, ← mul_assoc, hc, mul_assoc]
      rw [mul_assoc, hcen, ← mul_assoc, hh _ (hcomp n), pow_succ', Equiv.Perm.mul_apply, mul_assoc,
        ← hcen]
  have e : (perm m b ^ strands b p) p = p :=
    (isCycleOn_comp b (comp b p)).pow_card_apply (by simp)
  have := key (strands b p)
  rw [e] at this
  exact mul_left_cancel this

end Group

/-! ### Truncated Magnus series -/

/-- The series `1 + a X + b Y + z XY`; products of `X, Y` other than `XY` are dropped. -/
@[ext] structure Magnus (R : Type*) where
  a : R
  b : R
  z : R

namespace Magnus

variable {R : Type*} [CommRing R]

instance : Mul (Magnus R) := ⟨fun x y => ⟨x.a + y.a, x.b + y.b, x.z + y.z + x.a * y.b⟩⟩
instance : One (Magnus R) := ⟨⟨0, 0, 0⟩⟩
instance : Inv (Magnus R) := ⟨fun x => ⟨-x.a, -x.b, -x.z + x.a * x.b⟩⟩

@[simp] theorem mul_a (x y : Magnus R) : (x * y).a = x.a + y.a := rfl
@[simp] theorem mul_b (x y : Magnus R) : (x * y).b = x.b + y.b := rfl
@[simp] theorem mul_z (x y : Magnus R) : (x * y).z = x.z + y.z + x.a * y.b := rfl
@[simp] theorem one_a : (1 : Magnus R).a = 0 := rfl
@[simp] theorem one_b : (1 : Magnus R).b = 0 := rfl
@[simp] theorem one_z : (1 : Magnus R).z = 0 := rfl
@[simp] theorem inv_a (x : Magnus R) : (x⁻¹).a = -x.a := rfl
@[simp] theorem inv_b (x : Magnus R) : (x⁻¹).b = -x.b := rfl
@[simp] theorem inv_z (x : Magnus R) : (x⁻¹).z = -x.z + x.a * x.b := rfl

instance : Group (Magnus R) := Group.ofLeftAxioms
  (fun x y z => by ext <;> simp <;> ring) (fun x => by ext <;> simp) (fun x => by ext <;> simp)

end Magnus

variable {R : Type*} [CommRing R]

/-- A colouring of the closure that sends the meridians of `T 0` to `1 + X + ∗ XY`, those of `T 1`
to `1 + Y + ∗ XY` and all others to `1`. -/
structure IsColouring (b : Braid m) (T : Fin 3 → Comp b) (t : Fin (m + 1) → Magnus R) : Prop where
  first : ∀ p, comp b p = T 0 → (t p).a = 1 ∧ (t p).b = 0
  second : ∀ p, comp b p = T 1 → (t p).a = 0 ∧ (t p).b = 1
  other : ∀ p, comp b p ≠ T 0 → comp b p ≠ T 1 → t p = 1
  closed : (conjRack (Magnus R)).braidCol b t = t

/-! ### Comparison with the labels -/

/-- Labels together with the weight that the strand has collected. -/
def sumRack (R : Type*) [CommRing R] : Rack (Lab R × R) where
  op y :=
    { toFun := fun x => ((labRack R).op y.1 x.1, x.2 + tripleWt 0 1 2 x.1 y.1)
      invFun := fun x => (((labRack R).op y.1).symm x.1,
        x.2 - tripleWt 0 1 2 (((labRack R).op y.1).symm x.1) y.1)
      left_inv := fun x => by simp
      right_inv := fun x => by simp }
  dist x y z := by
    refine Prod.ext ((labRack R).dist _ _ _) ?_
    have := tripleWt_cocycle (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)
      x.1 y.1 z.1
    simp only [Equiv.coe_fn_mk]
    linear_combination this

/-- The colour that belongs to a label. -/
def mer (x : Lab R) : Magnus R :=
  match x.1 with
  | some 0 => ⟨1, 0, x.2 1⟩
  | some 1 => ⟨0, 1, -x.2 0⟩
  | _ => 1

/-- The word of a strand of the third component, read from its label. -/
def Match (x : Lab R × R) (y : Magnus R × Magnus R) : Prop :=
  y.1 = mer x.1 ∧ (x.1.1 = some 2 → y.2 = ⟨x.1.2 0, x.1.2 1, x.2⟩) ∧ (x.1.1 ≠ some 2 → x.2 = 0)

theorem tag_cases (c : Option (Fin 3)) : c = none ∨ c = some 0 ∨ c = some 1 ∨ c = some 2 := by
  revert c; decide

theorem match_op (x y : Lab R × R) (x' y' : Magnus R × Magnus R) (hx : Match x x') (hy : Match y y') :
    Match ((sumRack R).op y x) ((framedRack (Magnus R)).op y' x') := by
  obtain ⟨⟨cx, ux⟩, zx⟩ := x
  obtain ⟨⟨cy, uy⟩, zy⟩ := y
  obtain ⟨gx, wx⟩ := x'
  obtain ⟨gy, wy⟩ := y'
  obtain ⟨h1, h2, h3⟩ := hx
  obtain ⟨k1, -, -⟩ := hy
  simp only at h1 h2 h3 k1
  subst h1 k1
  refine ⟨?_, fun h => ?_, fun h => ?_⟩
  · change (mer (cy, uy))⁻¹ * mer (cx, ux) * mer (cy, uy) = mer ((labRack R).op (cy, uy) (cx, ux))
    rcases tag_cases cx with rfl | rfl | rfl | rfl <;> rcases tag_cases cy with rfl | rfl | rfl | rfl <;>
      ext <;> simp [mer, labRack, bump, ind] <;> ring
  · change cx = some 2 at h
    subst h
    change wx * mer (cy, uy) = _
    rw [h2 rfl]
    rcases tag_cases cy with rfl | rfl | rfl | rfl <;>
      ext <;> simp [mer, labRack, sumRack, bump, ind, tripleWt] <;> ring
  · change cx ≠ some 2 at h
    change zx + tripleWt 0 1 2 (cx, ux) (cy, uy) = 0
    rw [h3 h]; simp [tripleWt, h]

theorem match_symm (x y : Lab R × R) (x' y' : Magnus R × Magnus R) (hx : Match x x')
    (hy : Match y y') :
    Match (((sumRack R).op y).symm x) (((framedRack (Magnus R)).op y').symm x') := by
  obtain ⟨⟨cx, ux⟩, zx⟩ := x
  obtain ⟨⟨cy, uy⟩, zy⟩ := y
  obtain ⟨gx, wx⟩ := x'
  obtain ⟨gy, wy⟩ := y'
  obtain ⟨h1, h2, h3⟩ := hx
  obtain ⟨k1, -, -⟩ := hy
  simp only at h1 h2 h3 k1
  subst h1 k1
  refine ⟨?_, fun h => ?_, fun h => ?_⟩
  · change mer (cy, uy) * mer (cx, ux) * (mer (cy, uy))⁻¹ =
      mer (((labRack R).op (cy, uy)).symm (cx, ux))
    rcases tag_cases cx with rfl | rfl | rfl | rfl <;> rcases tag_cases cy with rfl | rfl | rfl | rfl <;>
      ext <;> simp [mer, labRack, bump, ind] <;> ring
  · change cx = some 2 at h
    subst h
    change wx * (mer (cy, uy))⁻¹ = _
    rw [h2 rfl]
    rcases tag_cases cy with rfl | rfl | rfl | rfl <;>
      ext <;> simp [mer, labRack, sumRack, bump, ind, tripleWt] <;> ring
  · change cx ≠ some 2 at h
    change zx - tripleWt 0 1 2 (((labRack R).op (cy, uy)).symm (cx, ux)) (cy, uy) = 0
    rw [h3 h]
    have : (((labRack R).op (cy, uy)).symm (cx, ux)).1 = cx := rfl
    simp [tripleWt, this, h]

/-- The labels before and after a braid determine the words of the third component. -/
theorem match_col (b : Braid m) (s : Fin (m + 1) → Lab R × R) (t : Fin (m + 1) → Magnus R × Magnus R)
    (h : ∀ p, Match (s p) (t p)) (p : Fin (m + 1)) :
    Match ((sumRack R).braidCol b s p) ((framedRack (Magnus R)).braidCol b t p) :=
  (rel_col Match match_op match_symm b).1 s t h p

/-- The weights collected by the strands add up to the total weight of the braid. -/
theorem sum_collected (b : Braid m) (t : Fin (m + 1) → Lab R) :
    ∑ p, ((sumRack R).braidCol b (fun q => (t q, 0)) p).2 =
      (tripleCocycle (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)).total b t := by
  let w := tripleCocycle (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)
  let w' : (sumRack R).Cocycle R := ⟨fun x y => w.wt x.1 y.1, fun x y z => w.cocycle x.1 y.1 z.1⟩
  have h1 := Rack.map_total w' w (fun x : Lab R × R => x.1) (fun _ _ => rfl) (AddMonoidHom.id R)
    (fun _ _ => rfl) b (fun q => (t q, 0))
  have h2 := w'.total_eq_sub (fun s => ∑ p, (s p).2) (fun i s => by
    have hne := Rack.castSucc_ne_succ i
    rw [← sum_sub_distrib, sum_eq_add i.castSucc i.succ hne]
    · rw [Rack.crossFun_castSucc, Rack.crossFun_succ]
      change tripleWt 0 1 2 (s i.castSucc).1 (s i.succ).1 = (s i.succ).2 - (s i.castSucc).2 +
        ((s i.castSucc).2 + tripleWt 0 1 2 (s i.castSucc).1 (s i.succ).1 - (s i.succ).2)
      ring
    · intro p _ hp
      rw [Rack.crossFun_other i s hp.1 hp.2, sub_self]
    · intro h; exact absurd (mem_univ _) h
    · intro h; exact absurd (mem_univ _) h) b (fun q => (t q, 0))
  rw [w'.col_eq] at h2
  simp only [sum_const_zero, sub_zero] at h2
  rw [← h2]
  exact h1

/-- The label read from a colouring. -/
def labOf (b : Braid m) (T : Fin 3 → Comp b) (t : Fin (m + 1) → Magnus R) (p : Fin (m + 1)) : Lab R :=
  (strandTag b T p, fun d => if strandTag b T p = some 0 ∧ d = 1 then (t p).z else
    if strandTag b T p = some 1 ∧ d = 0 then -(t p).z else 0)

theorem mer_labOf {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {t : Fin (m + 1) → Magnus R} (ht : IsColouring b T t) (p : Fin (m + 1)) :
    mer (labOf b T t p) = t p := by
  rcases tag_cases (strandTag b T p) with h | h | h | h
  · have h0 : comp b p ≠ T 0 := fun e => by
      have := (tag_eq_some hT (comp b p) 0).2 e; rw [strandTag] at h; rw [h] at this; cases this
    have h1 : comp b p ≠ T 1 := fun e => by
      have := (tag_eq_some hT (comp b p) 1).2 e; rw [strandTag] at h; rw [h] at this; cases this
    rw [ht.other p h0 h1]; simp [mer, labOf, h]
  · have h0 := ht.first p ((tag_eq_some hT _ _).1 h)
    ext <;> simp [mer, labOf, h, h0.1, h0.2]
  · have h0 := ht.second p ((tag_eq_some hT _ _).1 h)
    ext <;> simp [mer, labOf, h, h0.1, h0.2]
  · have e := (tag_eq_some hT _ _).1 h
    rw [ht.other p (fun h' => absurd (hT (e.symm.trans h')) (by decide))
      (fun h' => absurd (hT (e.symm.trans h')) (by decide))]
    simp [mer, labOf, h]

/-- What a strand of the third component picks up, in terms of labels. -/
theorem pass_eq {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {t : Fin (m + 1) → Magnus R} (ht : IsColouring b T t) {p : Fin (m + 1)} (hp : comp b p = T 2) :
    pass b t p =
      ⟨((labRack R).braidCol b (labOf b T t) (perm m b p)).2 0,
        ((labRack R).braidCol b (labOf b T t) (perm m b p)).2 1,
        ((sumRack R).braidCol b (fun q => (labOf b T t q, 0)) (perm m b p)).2⟩ := by
  have hp' : strandTag b T p = some 2 := (tag_eq_some hT _ _).2 hp
  have h1 := match_col b (fun q => (labOf b T t q, 0)) (fun q => (t q, 1)) (fun q =>
    ⟨(mer_labOf hT ht q).symm, fun h => by
      change strandTag b T q = some 2 at h
      ext <;> simp [labOf, h], fun _ => rfl⟩) (perm m b p)
  have h2 := congrFun (Rack.map_col (Q := sumRack R) (Q' := labRack R) (fun x => x.1)
    (fun _ _ => rfl) b (fun q => (labOf b T t q, 0))) (perm m b p)
  simp only [Function.comp_def] at h2
  have h3 := label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b (labOf b T t) p
  have h4 := h1.2.1 (by rw [h2]; exact h3.trans hp')
  rw [h2] at h4
  exact h4

theorem list_prod_a (l : List (Magnus R)) : l.prod.a = (l.map Magnus.a).sum := by
  induction l with
  | nil => rfl
  | cons x l ih => simp [ih]

theorem list_prod_b (l : List (Magnus R)) : l.prod.b = (l.map Magnus.b).sum := by
  induction l with
  | nil => rfl
  | cons x l ih => simp [ih]

/-- A sum along the closure from a strand is a sum over the component. -/
theorem list_sum_orbit {A : Type*} [AddCommGroup A] (b : Braid m) (p : Fin (m + 1))
    (f : Fin (m + 1) → A) :
    ((List.range (strands b p)).map fun n => f ((perm m b ^ n) p)).sum =
      ∑ q ∈ univ.filter (fun q => comp b q = comp b p), f q := by
  rw [sum_orbit (isCycleOn_comp b (comp b p)) (a := p) (by simp)]
  exact (Multiset.sum_coe _).symm

/-- The crossings that a component passes under another add up to the linking number. -/
theorem sum_collected_lk (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) {d e : Fin 3}
    (h : d ≠ e) (s : Fin (m + 1) → Lab R) (hs : ∀ p, (s p).1 = strandTag b T p)
    (h0 : ∀ p, strandTag b T p = some d → (s p).2 e = 0) :
    ∑ q ∈ univ.filter (fun q => comp b q = T d), ((labRack R).braidCol b s (perm m b q)).2 e =
      (lk b (T d) (T e) : R) := by
  have h1 := lk_eq_sub b hT h s hs
  have h2 : ∑ p, ind R (s p).1 d * (s p).2 e = 0 := sum_eq_zero fun p _ => by
    rw [hs, ind]
    split_ifs with h'
    · rw [h0 p h', mul_zero]
    · rw [zero_mul]
  rw [h1, h2, sub_zero, ← Equiv.sum_comp (perm m b), sum_filter]
  refine sum_congr rfl fun p _ => ?_
  rw [label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b s p, hs,
    ind_strandTag b hT]
  simp

/-- **The longitude of the third component** begins with its two linking numbers. -/
theorem longitude_eq {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {t : Fin (m + 1) → Magnus R} (ht : IsColouring b T t) {p : Fin (m + 1)} (hp : comp b p = T 2) :
    (longitude b t p).a = (lk b (T 2) (T 0) : R) ∧ (longitude b t p).b = (lk b (T 2) (T 1) : R) := by
  have h0 : ∀ d : Fin 3, ∀ q, strandTag b T q = some 2 → (labOf b T t q).2 d = 0 := fun d q h => by
    simp [labOf, h]
  constructor
  · rw [longitude, list_prod_a, List.map_map]
    rw [show (Magnus.a ∘ fun n => pass b t ((perm m b ^ n) p)) =
      fun n => (fun q => (pass b t q).a) ((perm m b ^ n) p) from rfl,
      list_sum_orbit b p (fun q => (pass b t q).a), hp,
      ← sum_collected_lk b hT (d := 2) (e := 0) (by decide) (labOf b T t) (fun _ => rfl) (h0 0)]
    refine sum_congr rfl fun q hq => ?_
    rw [pass_eq hT ht (by simpa using hq)]
  · rw [longitude, list_prod_b, List.map_map]
    rw [show (Magnus.b ∘ fun n => pass b t ((perm m b ^ n) p)) =
      fun n => (fun q => (pass b t q).b) ((perm m b ^ n) p) from rfl,
      list_sum_orbit b p (fun q => (pass b t q).b), hp,
      ← sum_collected_lk b hT (d := 2) (e := 1) (by decide) (labOf b T t) (fun _ => rfl) (h0 1)]
    refine sum_congr rfl fun q hq => ?_
    rw [pass_eq hT ht (by simpa using hq)]

theorem mer_op (x y : Lab R) : mer ((labRack R).op y x) = (conjRack (Magnus R)).op (mer y) (mer x) := by
  obtain ⟨cx, ux⟩ := x
  obtain ⟨cy, uy⟩ := y
  change _ = (mer (cy, uy))⁻¹ * mer (cx, ux) * mer (cy, uy)
  rcases tag_cases cx with rfl | rfl | rfl | rfl <;> rcases tag_cases cy with rfl | rfl | rfl | rfl <;>
    ext <;> simp [mer, labRack, bump, ind] <;> ring

/-- The label read from a colouring is given back in the two numbers that the colour shows. -/
theorem col_labOf {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {t : Fin (m + 1) → Magnus R} (ht : IsColouring b T t) (p : Fin (m + 1)) :
    mer ((labRack R).braidCol b (labOf b T t) p) = t p := by
  have h1 := congrFun (Rack.map_col (Q := labRack R) (Q' := conjRack (Magnus R)) mer mer_op b
    (labOf b T t)) p
  rw [show mer ∘ labOf b T t = t from funext fun q => mer_labOf hT ht q, ht.closed] at h1
  exact h1

theorem col_labOf_fst (b : Braid m) (T : Fin 3 → Comp b) (t : Fin (m + 1) → Magnus R)
    (p : Fin (m + 1)) : ((labRack R).braidCol b (labOf b T t) p).1 = strandTag b T p := by
  obtain ⟨q, rfl⟩ := (perm m b).surjective p
  rw [label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b (labOf b T t) q,
    strandTag_perm]
  rfl

/-- **Colourings exist exactly when the first two components have linking number zero in `R`.** -/
theorem exists_colouring_iff (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) :
    (∃ t : Fin (m + 1) → Magnus R, IsColouring b T t) ↔ (lk b (T 0) (T 1) : R) = 0 := by
  constructor
  · rintro ⟨t, ht⟩
    rw [lk_eq_sub b hT (by decide : (0 : Fin 3) ≠ 1) (labOf b T t) (fun _ => rfl), ← sum_sub_distrib]
    refine sum_eq_zero fun p _ => ?_
    have h1 := col_labOf hT ht p
    have h2 := mer_labOf hT ht p
    have h3 := col_labOf_fst b T t p
    rw [h3, show (labOf b T t p).1 = strandTag b T p from rfl]
    by_cases h : strandTag b T p = some 0
    · have e1 := congrArg Magnus.z (h1.trans h2.symm)
      simp only [mer, h3, show (labOf b T t p).1 = strandTag b T p from rfl, h] at e1
      rw [e1, sub_self]
    · simp [ind, h]
  · intro hl
    have hl' : (lk b (T 1) (T 0) : R) = 0 := by rw [← lk_symm b hT (by decide)]; exact hl
    obtain ⟨v, hv⟩ := exists_count_potential b hT (by decide : (0 : Fin 3) ≠ 1) hl
    obtain ⟨u, hu⟩ := exists_count_potential b hT (by decide : (1 : Fin 3) ≠ 0) hl'
    let t₀ : Fin (m + 1) → Lab R := fun p => (strandTag b T p, 0)
    let x : Fin (m + 1) → Fin 3 → R := fun p d => if d = 1 then v p else if d = 0 then u p else 0
    refine ⟨mer ∘ shift t₀ x, ⟨fun p hp => ?_, fun p hp => ?_, fun p h0 h1 => ?_, ?_⟩⟩
    · have := (tag_eq_some hT _ 0).2 hp
      simp [mer, shift, t₀, strandTag, this]
    · have := (tag_eq_some hT _ 1).2 hp
      simp [mer, shift, t₀, strandTag, this]
    · have e0 : strandTag b T p ≠ some 0 := fun h => h0 ((tag_eq_some hT _ _).1 h)
      have e1 : strandTag b T p ≠ some 1 := fun h => h1 ((tag_eq_some hT _ _).1 h)
      rcases tag_cases (strandTag b T p) with h | h | h | h
      · simp [mer, shift, t₀, h]
      · exact absurd h e0
      · exact absurd h e1
      · simp [mer, shift, t₀, h]
    · rw [← Rack.map_col (Q := labRack R) (Q' := conjRack (Magnus R)) mer mer_op, braidCol_shift]
      funext q
      obtain ⟨p, rfl⟩ := (perm m b).surjective q
      have h3 := label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b t₀ p
      try simp only at h3
      have h4 : (t₀ (perm m b p)).1 = strandTag b T p := strandTag_perm b T p
      have h5 : (t₀ p).1 = strandTag b T p := rfl
      simp only [Function.comp_apply, shift, mer, Equiv.Perm.inv_def, Equiv.symm_apply_apply, h3, h4, h5]
      rcases tag_cases (strandTag b T p) with h | h | h | h
      · simp [h]
      · have := hv p ((tag_eq_some hT _ _).1 h)
        simp only [h, x, if_true]
        rw [this]; ext <;> simp [t₀, add_comm]
      · have := hu p ((tag_eq_some hT _ _).1 h)
        simp only [h, x, if_true, if_neg (show (0 : Fin 3) ≠ 1 by decide)]
        rw [this]; ext <;> simp [t₀, add_comm]
      · simp [h]

/-! ### The coefficient of `XY` -/

theorem list_prod_central {A : Type*} (l : List A) (f : A → R) :
    (l.map fun x => (⟨0, 0, f x⟩ : Magnus R)).prod = ⟨0, 0, (l.map f).sum⟩ := by
  induction l with
  | nil => rfl
  | cons x l ih => rw [List.map_cons, List.prod_cons, ih, List.map_cons, List.sum_cons]; ext <;> simp

/-- **The longitude of the third component carries the triple linking number.** If the three
linking numbers vanish in `R`, the longitude is `1 + r XY` with `r` the triple value, for every
colouring and every starting strand. -/
theorem longitude_triple {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    (hl : ∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0)
    {t : Fin (m + 1) → Magnus R} (ht : IsColouring b T t) {p : Fin (m + 1)} (hp : comp b p = T 2)
    {r : R} (hr : IsTriple b T r) : longitude b t p = ⟨0, 0, r⟩ := by
  obtain ⟨t₁, ht₁⟩ := (exists_labelling_iff (R := R) b hT).2 hl
  -- the labelling can be chosen to show the given colours
  have hdiff : ∀ d e : Fin 3, (∀ q, strandTag b T q = some d →
      ((labRack R).braidCol b (labOf b T t) q).2 e = (labOf b T t q).2 e) →
      ∃ c : R, ∀ q, strandTag b T q = some d → (labOf b T t q).2 e = (t₁ q).2 e + c := by
    intro d e h
    let f : Fin (m + 1) → R := fun q => if strandTag b T q = some d then
      (labOf b T t q).2 e - (t₁ q).2 e else 0
    have hf : ∀ q, f (perm m b q) = f q := by
      intro q
      simp only [f, strandTag_perm]
      split_ifs with hq
      · have e1 : labOf b T t = shift t₁ (fun p d => (labOf b T t p).2 d - (t₁ p).2 d) := by
          funext p
          refine Prod.ext (ht₁.tag p).symm (funext fun d => ?_)
          simp [shift]
        have h1 := braidCol_shift b t₁ (fun p d => (labOf b T t p).2 d - (t₁ p).2 d)
        rw [← e1, ht₁.closed] at h1
        have h2 := congrFun (congrArg Prod.snd (congrFun h1 (perm m b q))) e
        simp only [shift, Equiv.Perm.inv_def, Equiv.symm_apply_apply] at h2
        rw [h _ ((strandTag_perm b T q).trans hq)] at h2
        rw [h2]; ring
      · rfl
    obtain ⟨a, ha⟩ : ∃ a, comp b a = T d := Quotient.exists_rep (T d)
    refine ⟨f a, fun q hq => ?_⟩
    have h1 := eq_of_sameCycle hf ((comp_eq_iff b q a).1 (((tag_eq_some hT _ _).1 hq).trans ha.symm))
    rw [← h1]; simp [f, hq]
  have hcol : ∀ q, mer ((labRack R).braidCol b (labOf b T t) q) = mer (labOf b T t q) := fun q =>
    (col_labOf hT ht q).trans (mer_labOf hT ht q).symm
  obtain ⟨c₀, hc₀⟩ := hdiff 0 1 fun q hq => by
    have h1 := congrArg Magnus.z (hcol q)
    simpa only [mer, col_labOf_fst, show (labOf b T t q).1 = strandTag b T q from rfl, hq] using h1
  obtain ⟨c₁, hc₁⟩ := hdiff 1 0 fun q hq => by
    have h1 := congrArg Magnus.z (hcol q)
    simp only [mer, col_labOf_fst, show (labOf b T t q).1 = strandTag b T q from rfl, hq] at h1
    exact neg_injective h1
  let δ : Option (Fin 3) → Fin 3 → R := fun c d =>
    if c = some 0 ∧ d = 1 then c₀ else if c = some 1 ∧ d = 0 then c₁ else 0
  let t₂ : Fin (m + 1) → Lab R := translate δ ∘ t₁
  have ht₂ : IsLabelling b T t₂ := by
    refine ⟨ht₁.tag, fun q hq => ?_, ?_⟩
    · funext d
      have h1 : (t₁ q).1 = none := hq
      simp [t₂, translate, δ, h1, ht₁.zero q h1]
    · rw [← Rack.map_col (Q := labRack R) (translate δ) (translate_op δ), ht₁.closed]
  have hmer : ∀ q, mer (t₂ q) = t q := by
    intro q
    rw [← mer_labOf hT ht q]
    have h1 : (t₂ q).1 = strandTag b T q := ht₂.tag q
    simp only [mer, h1, show (labOf b T t q).1 = strandTag b T q from rfl]
    rcases tag_cases (strandTag b T q) with h | h | h | h
    · simp [h]
    · simp only [h]
      rw [hc₀ q h]; simp [t₂, translate, δ, ht₁.tag q, h]
    · simp only [h]
      rw [hc₁ q h]; simp [t₂, translate, δ, ht₁.tag q, h]
    · simp [h]
  let Z : Fin (m + 1) → R := fun q => ((sumRack R).braidCol b (fun q => (t₂ q, 0)) q).2
  let h : Fin (m + 1) → Magnus R := fun q => ⟨(t₂ q).2 0, (t₂ q).2 1, 0⟩
  have hM := match_col b (fun q => (t₂ q, 0)) (fun q => (t q, h q))
    (fun q => ⟨(hmer q).symm, fun _ => rfl, fun _ => rfl⟩)
  have hfst : ∀ q, ((sumRack R).braidCol b (fun q => (t₂ q, 0)) q).1 = t₂ q := fun q => by
    have h2 := congrFun (Rack.map_col (Q := sumRack R) (Q' := labRack R) (fun x => x.1)
      (fun _ _ => rfl) b (fun q => (t₂ q, (0 : R)))) q
    have h3 : (labRack R).braidCol b (fun q => t₂ q) = t₂ := ht₂.closed
    simp only [Function.comp_def] at h2
    rw [h2, h3]
  have hr' := longitude_of_telescope b t h (fun q => ⟨0, 0, Z (perm m b q)⟩) p
    (fun q g => by ext <;> simp [add_comm]) (fun q hq => by
      rw [← framed_mul]
      have h1 := (hM (perm m b q)).2.1 (by
        rw [hfst, ht₂.tag, strandTag_perm]; exact (tag_eq_some hT _ _).2 (hq.trans hp))
      rw [h1, hfst]
      ext <;> simp [h, Z])
  rw [hr', list_prod_central, list_sum_orbit b p (fun q => Z (perm m b q)), hp]
  have h1 : ∑ q ∈ univ.filter (fun q => comp b q = T 2), Z (perm m b q) = ∑ q, Z (perm m b q) := by
    refine sum_subset (subset_univ _) fun q _ hq => ?_
    refine (hM (perm m b q)).2.2 fun h2 => hq ?_
    rw [hfst, ht₂.tag, strandTag_perm] at h2
    simpa using (tag_eq_some hT _ _).1 h2
  rw [h1, Equiv.sum_comp (perm m b) Z, sum_collected b t₂]
  exact congrArg _ (IsTriple.unique hT ⟨t₂, ht₂, rfl⟩ hr)

/-! ### Dependence on the colouring -/

theorem longitude_map {G H : Type*} [Group G] [Group H] (φ : G →* H) (b : Braid m)
    (t : Fin (m + 1) → G) (p : Fin (m + 1)) :
    longitude b (φ ∘ t) p = φ (longitude b t p) := by
  have h : ∀ q, pass b (φ ∘ t) q = φ (pass b t q) := by
    intro q
    have := congrFun (Rack.map_col (Q := framedRack G) (Q' := framedRack H)
      (fun x => (φ x.1, φ x.2)) (fun x y => by simp [framedRack]) b (fun q => (t q, 1))) (perm m b q)
    simp only [Function.comp_def, map_one] at this
    unfold pass
    simp only [Function.comp_def]
    rw [← this]
  rw [longitude, longitude, map_list_prod, List.map_map]
  congr 2
  funext n
  exact h _

/-- The change of generators `X ↦ X + δ XY`, `Y ↦ Y + ε XY`. -/
def regauge (δ ε : R) : Magnus R →* Magnus R where
  toFun x := ⟨x.a, x.b, x.z + δ * x.a + ε * x.b⟩
  map_one' := by ext <;> simp
  map_mul' x y := by ext <;> simp; ring

theorem IsColouring.regauge {b : Braid m} {T : Fin 3 → Comp b} {t : Fin (m + 1) → Magnus R}
    (ht : IsColouring b T t) (δ ε : R) : IsColouring b T (regauge δ ε ∘ t) := by
  refine ⟨ht.first, ht.second, fun p h0 h1 => ?_, ?_⟩
  · rw [Function.comp_apply, ht.other p h0 h1, map_one]
  · rw [← Rack.map_col (Q := conjRack (Magnus R)) (Q' := conjRack (Magnus R)) _
      (fun x y => by simp [conjRack]), ht.closed]

/-- **The coefficient is independent of the colouring exactly when the linking numbers of the
third component vanish in `R`.** -/
theorem longitude_independent_iff {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T)
    (hl : (lk b (T 0) (T 1) : R) = 0) {p : Fin (m + 1)} (hp : comp b p = T 2) :
    (∀ t t' : Fin (m + 1) → Magnus R, IsColouring b T t → IsColouring b T t' →
      (longitude b t p).z = (longitude b t' p).z) ↔
      (lk b (T 2) (T 0) : R) = 0 ∧ (lk b (T 2) (T 1) : R) = 0 := by
  constructor
  · intro h
    obtain ⟨t, ht⟩ := (exists_colouring_iff (R := R) b hT).2 hl
    obtain ⟨h1, h2⟩ := longitude_eq hT ht hp
    have k : ∀ δ ε : R, δ * (lk b (T 2) (T 0) : R) + ε * (lk b (T 2) (T 1) : R) = 0 := by
      intro δ ε
      have h3 := h t _ ht (ht.regauge δ ε)
      rw [longitude_map] at h3
      change (longitude b t p).z = (longitude b t p).z + δ * (longitude b t p).a +
        ε * (longitude b t p).b at h3
      rw [h1, h2] at h3
      linear_combination -h3
    exact ⟨by simpa using k 1 0, by simpa using k 0 1⟩
  · rintro ⟨h20, h21⟩ t t' ht ht'
    have hall : ∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0 := by
      have s1 := lk_symm b hT (d := 0) (e := 1) (by decide)
      have s2 := lk_symm b hT (d := 0) (e := 2) (by decide)
      have s3 := lk_symm b hT (d := 1) (e := 2) (by decide)
      intro d e hde
      fin_cases d <;> fin_cases e <;> first
        | exact absurd rfl hde
        | exact hl
        | exact h20
        | exact h21
        | exact s1 ▸ hl
        | exact s2 ▸ h20
        | exact s3 ▸ h21
    obtain ⟨s, hs⟩ := (exists_labelling_iff (R := R) b hT).2 hall
    rw [longitude_triple hT hall ht hp ⟨s, hs, rfl⟩, longitude_triple hT hall ht' hp ⟨s, hs, rfl⟩]

end BraidKnotOctonion.MilnorTriple
