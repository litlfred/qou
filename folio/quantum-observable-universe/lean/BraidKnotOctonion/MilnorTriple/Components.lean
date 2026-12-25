import BraidKnotOctonion.MilnorTriple.TripleWeight
import BraidKnotOctonion.MilnorTriple.Potential
import Mathlib.GroupTheory.Perm.Fin

set_option autoImplicit false

/-!
# The triple linking number of three components of a closed braid

The components of the closure of a braid `b` are the cycles of its permutation (`Comp b`), and
`lk b I J` counts with signs the crossings at which component `I` passes under component `J`.

For three different components `T 0, T 1, T 2` and a commutative ring `R`, a *labelling* gives
every strand the numbers of crossings passed under each of the three components, consistently
around the closure. `IsTriple b T r` says that `r` is the sum of the triple weights for some
labelling.

* `exists_labelling_iff` : a labelling exists exactly when the three linking numbers vanish in `R`.
* `IsTriple.unique` : all labellings give the same value.
* `IsTriple.perm` : permuting the three components multiplies the value by the sign.

-- Ref: [milnor1954] Milnor, "Link groups", Ann. of Math. 59 (1954) 177–195
-/

namespace BraidKnotOctonion.MilnorTriple

open QOU.LinkCarrier Finset

variable {m : ℕ}

/-! ### Components and linking numbers -/

/-- The components of the closure of a braid: the cycles of its permutation. -/
abbrev Comp (b : Braid m) : Type := Quotient (Equiv.Perm.SameCycle.setoid (perm m b))

/-- The component of the strand at position `p`. -/
def comp (b : Braid m) (p : Fin (m + 1)) : Comp b := Quotient.mk _ p

theorem comp_eq_iff (b : Braid m) (p q : Fin (m + 1)) :
    comp b p = comp b q ↔ (perm m b).SameCycle p q := Quotient.eq

theorem comp_perm (b : Braid m) (p : Fin (m + 1)) : comp b (perm m b p) = comp b p := by
  rw [comp_eq_iff, Equiv.Perm.sameCycle_apply_left]

instance (b : Braid m) : DecidableEq (Comp b) := fun x y =>
  Quotient.recOnSubsingleton₂ x y fun p q => decidable_of_iff _ (comp_eq_iff b p q).symm

/-- The weight that counts crossings of `I` under `J`. -/
def lkCocycle {C : Type*} [DecidableEq C] (I J : C) : (Rack.trivialRack C).Cocycle ℤ :=
  ⟨fun x y => if x = I ∧ y = J then 1 else 0, fun _ _ _ => add_comm _ _⟩

/-- **The linking number** of two components: crossings of `I` under `J`, with signs. -/
def lk (b : Braid m) (I J : Comp b) : ℤ := (lkCocycle I J).total b (comp b)

/-- The three chosen components as labels. -/
def tag {C : Type*} [DecidableEq C] (T : Fin 3 → C) (x : C) : Option (Fin 3) :=
  if x = T 0 then some 0 else if x = T 1 then some 1 else if x = T 2 then some 2 else none

theorem tag_eq_some {C : Type*} [DecidableEq C] {T : Fin 3 → C} (hT : Function.Injective T) (x : C)
    (d : Fin 3) : tag T x = some d ↔ x = T d := by
  have h01 : T 0 ≠ T 1 := fun h => absurd (hT h) (by decide)
  have h02 : T 0 ≠ T 2 := fun h => absurd (hT h) (by decide)
  have h12 : T 1 ≠ T 2 := fun h => absurd (hT h) (by decide)
  unfold tag
  constructor
  · intro h
    split_ifs at h with h0 h1 h2 <;> simp only [Option.some.injEq, reduceCtorEq] at h <;> subst h <;>
      assumption
  · rintro rfl
    match d with
    | 0 => simp
    | 1 => simp [h01.symm]
    | 2 => simp [h02.symm, h12.symm]

/-- The label of the strand at position `p`. -/
def strandTag (b : Braid m) (T : Fin 3 → Comp b) (p : Fin (m + 1)) : Option (Fin 3) :=
  tag T (comp b p)

variable (R : Type*) [CommRing R]

/-- The count of crossings of label `d` under label `e`, with values in `R`. -/
def lkLab (d e : Fin 3) : (labRack R).Cocycle R :=
  ⟨fun x y => ind R x.1 d * ind R y.1 e, fun x y z => by simp only [labRack_fst]; ring⟩

variable {R}

theorem total_lkLab (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) (d e : Fin 3)
    (t : Fin (m + 1) → Lab R) (ht : ∀ p, (t p).1 = strandTag b T p) :
    (lkLab R d e).total b t = (lk b (T d) (T e) : R) := by
  let w : (Rack.trivialRack (Option (Fin 3))).Cocycle R :=
    ⟨fun x y => ind R x d * ind R y e, fun _ _ _ => add_comm _ _⟩
  have h1 := Rack.map_total (lkLab R d e) w (fun x : Lab R => x.1) (fun _ _ => rfl)
    (AddMonoidHom.id R) (fun _ _ => rfl) b t
  have h2 := Rack.map_total (lkCocycle (T d) (T e)) w (tag T) (fun _ _ => rfl)
    (Int.castAddHom R) (fun x y => by
      simp only [lkCocycle, w, ind, tag_eq_some hT, Int.coe_castAddHom]
      by_cases h : x = T d <;> by_cases h' : y = T e <;> simp [h, h']) b (comp b)
  rw [AddMonoidHom.id_apply] at h1
  rw [h1, show (lk b (T d) (T e) : R) = Int.castAddHom R ((lkCocycle (T d) (T e)).total b (comp b))
    from rfl, h2]
  congr 1
  funext p
  exact ht p

/-! ### Labellings -/

/-- A consistent labelling of the closure: strands carry the label of their component, strands of
other components carry nothing, and the braid gives the labelling back. -/
structure IsLabelling (b : Braid m) (T : Fin 3 → Comp b) (t : Fin (m + 1) → Lab R) : Prop where
  tag : ∀ p, (t p).1 = strandTag b T p
  zero : ∀ p, (t p).1 = none → (t p).2 = 0
  closed : (labRack R).braidCol b t = t

/-- `r` is the value of the triple weight on some labelling. -/
def IsTriple (b : Braid m) (T : Fin 3 → Comp b) (r : R) : Prop :=
  ∃ t : Fin (m + 1) → Lab R, IsLabelling b T t ∧
    (tripleCocycle (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)).total b t = r

theorem ind_mul_bump {d e : Fin 3} (h : d ≠ e) (c c' : Option (Fin 3)) :
    ind R c d * bump R c c' e = ind R c d * ind R c' e := by
  unfold bump ind
  by_cases hc : c = some d
  · subst hc; simp [h]
  · simp [hc]

/-- The linking number is the change of the sum of the numbers `u e` over component `d`. -/
theorem lk_eq_sub (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) {d e : Fin 3}
    (h : d ≠ e) (t : Fin (m + 1) → Lab R) (ht : ∀ p, (t p).1 = strandTag b T p) :
    (lk b (T d) (T e) : R) =
      ∑ p, ind R ((labRack R).braidCol b t p).1 d * ((labRack R).braidCol b t p).2 e -
        ∑ p, ind R (t p).1 d * (t p).2 e := by
  rw [← total_lkLab b hT d e t ht, ← Rack.Cocycle.col_eq (lkLab R d e)]
  refine (lkLab R d e).total_eq_sub (fun t => ∑ p, ind R (t p).1 d * (t p).2 e) (fun i t => ?_) b t
  have := posSum_cross (fun x _ => ind R x.1 d * x.2 e) t i
  unfold posSum at this
  rw [this]
  simp only [lkLab, labRack_fst, labRack_snd, mul_add, ind_mul_bump h]
  ring

/-- The tuple with `v` added. -/
def shift (t : Fin (m + 1) → Lab R) (v : Fin (m + 1) → Fin 3 → R) : Fin (m + 1) → Lab R :=
  fun p => ((t p).1, fun d => (t p).2 d + v p d)

/-- The action commutes with translation of the numbers `u`, carried along by the strands. -/
theorem braidCol_shift (b : Braid m) : ∀ (t : Fin (m + 1) → Lab R) (v : Fin (m + 1) → Fin 3 → R),
    (labRack R).braidCol b (shift t v) =
      shift ((labRack R).braidCol b t) (fun p => v ((perm m b)⁻¹ p)) := by
  induction b using Rack.braid_induction with
  | h1 => intro t v; simp
  | hσ i =>
    intro t v
    rw [Rack.braidCol_σ, Rack.braidCol_σ, perm_σ, Equiv.swap_inv]
    funext p
    by_cases a : p = i.castSucc
    · subst a; simp [shift]
    by_cases a' : p = i.succ
    · subst a'
      refine Prod.ext (by simp [shift]) (funext fun d => ?_)
      simp only [shift, Rack.crossFun_succ, labRack_snd, Equiv.swap_apply_right]
      ring
    rw [Rack.crossFun_other i _ a a', shift, shift, Rack.crossFun_other i _ a a',
      Equiv.swap_apply_of_ne_of_ne a a']
  | hmul x y hx hy =>
    intro t v
    rw [Rack.braidCol_mul, hy, hx, ← Rack.braidCol_mul]
    simp [map_mul, mul_inv_rev]
  | hinv x hx =>
    intro t v
    have := hx ((labRack R).braidCol x⁻¹ t) (fun p => v (perm m x p))
    rw [Rack.braidCol_col_inv] at this
    have e : (fun p => v (perm m x ((perm m x)⁻¹ p))) = v := by
      funext p; rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply]
    rw [e] at this
    rw [← this, Rack.braidCol_inv_col, map_inv, inv_inv]

theorem isCycleOn_comp (b : Braid m) (I : Comp b) :
    (perm m b).IsCycleOn (univ.filter fun p => comp b p = I : Finset (Fin (m + 1))) := by
  constructor
  · refine ⟨fun p hp => ?_, (perm m b).injective.injOn, fun p hp => ⟨(perm m b)⁻¹ p, ?_, ?_⟩⟩
    · simpa [comp_perm] using hp
    · have := comp_perm b ((perm m b)⁻¹ p)
      rw [Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
      simpa [← this] using hp
    · exact Equiv.apply_symm_apply _ _
  · intro p hp q hq
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hp hq
    exact (comp_eq_iff b p q).1 (hp.trans hq.symm)

theorem strandTag_perm (b : Braid m) (T : Fin 3 → Comp b) (p : Fin (m + 1)) :
    strandTag b T (perm m b p) = strandTag b T p := by
  unfold strandTag; rw [comp_perm]

/-- Numbers of crossings under the strand's own component, or on strands of other components, do
not change. -/
theorem braidCol_snd_eq (b : Braid m) (e : Fin 3) : ∀ (t : Fin (m + 1) → Lab R) (p : Fin (m + 1)),
    ((t p).1 = none ∨ (t p).1 = some e) →
      ((labRack R).braidCol b t (perm m b p)).2 e = (t p).2 e := by
  induction b using Rack.braid_induction with
  | h1 => intro t p _; simp
  | hσ i =>
    intro t p h
    rw [Rack.braidCol_σ, perm_σ]
    by_cases a : p = i.castSucc
    · subst a
      rw [Equiv.swap_apply_left, Rack.crossFun_succ, labRack_snd, bump, if_pos h, add_zero]
    by_cases a' : p = i.succ
    · subst a'; simp
    rw [Equiv.swap_apply_of_ne_of_ne a a', Rack.crossFun_other i t a a']
  | hmul x y hx hy =>
    intro t p h
    rw [Rack.braidCol_mul, map_mul, Equiv.Perm.mul_apply, hx, hy t p h]
    rwa [label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) y t p]
  | hinv x hx =>
    intro t p h
    have h1 := label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) x⁻¹ t p
    have := hx ((labRack R).braidCol x⁻¹ t) (perm m x⁻¹ p) (by rwa [h1])
    rw [Rack.braidCol_col_inv, map_inv, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
    rw [map_inv]; exact this.symm

theorem ind_strandTag (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) (d : Fin 3)
    (p : Fin (m + 1)) : ind R (strandTag b T p) d = if comp b p = T d then 1 else 0 := by
  simp only [ind, strandTag, tag_eq_some hT]

/-- If the linking number of component `d` under component `e` vanishes, the crossings that `d`
passes under `e` are the change of a function on the strands of `d`. -/
theorem exists_count_potential (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T)
    {d e : Fin 3} (h : d ≠ e) (hl : (lk b (T d) (T e) : R) = 0) :
    ∃ v : Fin (m + 1) → R, ∀ p, comp b p = T d → v (perm m b p) = v p +
      ((labRack R).braidCol b (fun p => (strandTag b T p, 0)) (perm m b p)).2 e := by
  let t₀ : Fin (m + 1) → Lab R := fun p => (strandTag b T p, 0)
  let f : Fin 3 → Fin (m + 1) → R := fun e p => ((labRack R).braidCol b t₀ (perm m b p)).2 e
  have hf : ∑ p ∈ univ.filter (fun p => comp b p = T d), f e p = 0 := by
    have h1 := lk_eq_sub b hT h t₀ (fun _ => rfl)
    rw [hl] at h1
    have h2 : ∑ p, ind R (t₀ p).1 d * (t₀ p).2 e = 0 := sum_eq_zero fun p _ => by simp [t₀]
    rw [h2, sub_zero, ← Equiv.sum_comp (perm m b)] at h1
    rw [sum_filter]
    refine Eq.trans ?_ h1.symm
    refine sum_congr rfl fun p _ => ?_
    have h3 := label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b t₀ p
    (try simp only at h3)
    rw [h3, show (t₀ p).1 = strandTag b T p from rfl, ind_strandTag b hT]
    simp [f]
  obtain ⟨v, hv⟩ := exists_potential (isCycleOn_comp b (T d)) (f e) hf
  exact ⟨v, fun p hp => hv p (by simpa using hp)⟩

/-- **A labelling exists exactly when the linking numbers of the three components vanish in
`R`.** -/
theorem exists_labelling_iff (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) :
    (∃ t : Fin (m + 1) → Lab R, IsLabelling b T t) ↔
      ∀ d e, d ≠ e → (lk b (T d) (T e) : R) = 0 := by
  constructor
  · rintro ⟨t, h1, -, h3⟩ d e h
    rw [lk_eq_sub b hT h t h1, h3, sub_self]
  intro hl
  let t₀ : Fin (m + 1) → Lab R := fun p => (strandTag b T p, 0)
  have hv : ∀ d e, ∃ v : Fin (m + 1) → R, d ≠ e → ∀ p, comp b p = T d →
      v (perm m b p) = v p + ((labRack R).braidCol b t₀ (perm m b p)).2 e := by
    intro d e
    by_cases h : d = e
    · exact ⟨0, fun h' => absurd h h'⟩
    · obtain ⟨v, hv⟩ := exists_count_potential b hT h (hl d e h)
      exact ⟨v, fun _ => hv⟩
  choose v hv using hv
  let u : Option (Fin 3) → Fin (m + 1) → Fin 3 → R := fun c p e =>
    match c with
    | none => 0
    | some d => if d = e then 0 else v d e p
  refine ⟨fun p => (strandTag b T p, u (strandTag b T p) p), fun _ => rfl, ?_, ?_⟩
  · intro p hp
    simp only at hp ⊢
    rw [hp]; rfl
  have e1 : (fun p => (strandTag b T p, u (strandTag b T p) p) : Fin (m + 1) → Lab R) =
      shift t₀ (fun p => u (strandTag b T p) p) := by
    funext p; refine Prod.ext rfl ?_; funext e; simp [shift, t₀]
  rw [e1, braidCol_shift]
  funext q
  obtain ⟨p, rfl⟩ := (perm m b).surjective q
  have h3 := label_col (Q := labRack R) (fun x : Lab R => x.1) (fun _ _ => rfl) b t₀ p
  (try simp only at h3)
  refine Prod.ext ?_ (funext fun e => ?_)
  · simp only [shift]
    rw [h3]; exact (strandTag_perm b T p).symm
  · simp only [shift, Equiv.Perm.inv_def, Equiv.symm_apply_apply]
    rw [show (t₀ (perm m b p)).2 e = 0 from rfl, zero_add, strandTag_perm]
    have h4 := braidCol_snd_eq b e t₀ p
    rw [show (t₀ p).1 = strandTag b T p from rfl, show (t₀ p).2 e = 0 from rfl] at h4
    rcases hc : strandTag b T p with _ | d
    · rw [h4 (Or.inl hc)]; simp [u]
    · by_cases hde : d = e
      · subst hde
        rw [h4 (Or.inr hc)]; simp [u]
      · have := hv d e hde p ((tag_eq_some hT _ _).1 hc)
        simp only [u, if_neg hde]
        rw [this, add_comm]

/-- The linking number is symmetric. -/
theorem lk_symm (b : Braid m) {T : Fin 3 → Comp b} (hT : Function.Injective T) {d e : Fin 3}
    (h : d ≠ e) : lk b (T d) (T e) = lk b (T e) (T d) := by
  let t : Fin (m + 1) → Lab ℤ := fun p => (strandTag b T p, 0)
  have h1 := total_lkLab b hT d e t (fun _ => rfl)
  have h2 := total_lkLab b hT e d t (fun _ => rfl)
  let v : (labRack ℤ).Cocycle ℤ := ⟨fun x y => (lkLab ℤ d e).wt x y - (lkLab ℤ e d).wt x y,
    fun x y z => by
      have h1 := (lkLab ℤ d e).cocycle x y z
      have h2 := (lkLab ℤ e d).cocycle x y z
      linear_combination h1 - h2⟩
  have e1 := Rack.total_of_lin (lkLab ℤ d e) (lkLab ℤ e d) v (AddMonoidHom.id ℤ)
    (fun _ : Fin (m + 1) → Lab ℤ => True) (fun _ _ _ => trivial) (fun i t _ => by simp [v]) b t trivial
  have e2 := v.total_eq_sub (posSum fun x l => ind ℤ x.1 d * l e) (fun i t => by
    rw [posSum_cross]; simp only [v, lkLab, labRack_fst]; ring) b t
  -- the position sum depends on the labels only, and these return
  have e3 : ∀ t t' : Fin (m + 1) → Lab ℤ, (∀ p, (t p).1 = (t' p).1) →
      posSum (fun x l => ind ℤ x.1 d * l e) t = posSum (fun x l => ind ℤ x.1 d * l e) t' := by
    intro t t' ht
    unfold posSum leftCount
    refine sum_congr rfl fun p _ => ?_
    simp only [ht]
  rw [e3 (v.col b t) t (fun q => by
    obtain ⟨p, rfl⟩ := (perm m b).surjective q
    rw [v.col_eq, label_col (Q := labRack ℤ) (fun x : Lab ℤ => x.1) (fun _ _ => rfl) b t p]
    exact (strandTag_perm b T p).symm), sub_self] at e2
  rw [h1, h2, AddMonoidHom.id_apply, e2, add_zero] at e1
  exact_mod_cast e1

/-! ### Uniqueness -/

/-- Adding a constant for each component to the numbers `u`. -/
def translate (δ : Option (Fin 3) → Fin 3 → R) (x : Lab R) : Lab R := (x.1, fun d => x.2 d + δ x.1 d)

theorem translate_op (δ : Option (Fin 3) → Fin 3 → R) (x y : Lab R) :
    translate δ ((labRack R).op y x) = (labRack R).op (translate δ y) (translate δ x) := by
  refine Prod.ext rfl (funext fun d => ?_)
  simp only [translate, labRack_fst, labRack_snd]
  ring

/-- **All labellings give the same value.** -/
theorem IsTriple.unique {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T) {r r' : R}
    (h : IsTriple b T r) (h' : IsTriple b T r') : r = r' := by
  obtain ⟨t, ht, rfl⟩ := h
  obtain ⟨t', ht', rfl⟩ := h'
  have hl := (exists_labelling_iff b hT).1 ⟨t, ht⟩
  -- the difference is constant on components
  have hconst : ∀ p, (fun d => (t' (perm m b p)).2 d - (t (perm m b p)).2 d) =
      fun d => (t' p).2 d - (t p).2 d := by
    have e : t' = shift t (fun p d => (t' p).2 d - (t p).2 d) := by
      funext p
      refine Prod.ext ((ht'.tag p).trans (ht.tag p).symm) (funext fun d => ?_)
      simp [shift]
    intro p
    have h1 := braidCol_shift b t (fun p d => (t' p).2 d - (t p).2 d)
    rw [← e, ht'.closed, ht.closed] at h1
    funext d
    have h2 := congrFun (congrArg Prod.snd (congrFun h1 (perm m b p))) d
    simp only [shift, Equiv.Perm.inv_def, Equiv.symm_apply_apply] at h2
    rw [h2]; ring
  have hrep : ∀ d : Fin 3, ∃ a, comp b a = T d := fun d => Quotient.exists_rep (T d)
  choose a ha using hrep
  let δ : Option (Fin 3) → Fin 3 → R := fun c d => match c with
    | none => 0
    | some s => (t' (a s)).2 d - (t (a s)).2 d
  have e : t' = translate δ ∘ t := by
    funext p
    refine Prod.ext ((ht'.tag p).trans (ht.tag p).symm) (funext fun d => ?_)
    simp only [Function.comp_apply, translate]
    rcases hc : (t p).1 with _ | s
    · rw [ht'.zero p ((ht'.tag p).trans ((ht.tag p).symm.trans hc)), ht.zero p hc]; simp [δ]
    · have h1 : comp b p = T s := (tag_eq_some hT _ _).1 ((ht.tag p).symm.trans hc)
      have h2 := eq_of_sameCycle (f := fun p d => (t' p).2 d - (t p).2 d) hconst ((comp_eq_iff b p (a s)).1 (h1.trans (ha s).symm))
      have h3 := congrFun h2 d
      simp only [δ] at h3 ⊢
      rw [← h3]; ring
  let w := tripleCocycle (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide)
  let w' : (labRack R).Cocycle R := ⟨fun x y => w.wt (translate δ x) (translate δ y),
    fun x y z => by
      have := w.cocycle (translate δ x) (translate δ y) (translate δ z)
      simp only [translate_op]; exact this⟩
  let l₁ : (labRack R).Cocycle R := ⟨fun x y => (δ (some 2) 0 - δ (some 1) 0) * (lkLab R 2 1).wt x y,
    fun x y z => by have := (lkLab R 2 1).cocycle x y z; linear_combination (δ (some 2) 0 - δ (some 1) 0) * this⟩
  let l₂ : (labRack R).Cocycle R := ⟨fun x y => δ (some 0) 1 * (lkLab R 2 0).wt x y,
    fun x y z => by have := (lkLab R 2 0).cocycle x y z; linear_combination δ (some 0) 1 * this⟩
  let w'' : (labRack R).Cocycle R := ⟨fun x y => w.wt x y + l₁.wt x y,
    fun x y z => by
      have h1 := w.cocycle x y z
      have h2 := l₁.cocycle x y z
      linear_combination h1 + h2⟩
  have s1 : w.total b t' = w'.total b t := by
    rw [e]
    exact (Rack.map_total w' w (translate δ) (translate_op δ) (AddMonoidHom.id R)
      (fun _ _ => rfl) b t).symm
  have s2 := Rack.total_of_lin w' w'' l₂ (AddMonoidHom.id R) (fun _ : Fin (m + 1) → Lab R => True)
    (fun _ _ _ => trivial) (fun i t _ => by
      simp only [w', w'', w, l₁, l₂, tripleCocycle, tripleWt, translate, lkLab, ind,
        AddMonoidHom.id_apply]
      generalize t i.castSucc = x
      generalize t i.succ = y
      obtain ⟨cx, x⟩ := x
      obtain ⟨cy, y⟩ := y
      simp only
      by_cases h1 : cx = some 2
      · subst h1
        by_cases h2 : cy = some 1
        · subst h2; simp; ring
        · by_cases h3 : cy = some 0
          · subst h3; simp
          · simp [h2, h3]
      · simp [h1]) b t trivial
  have s3 := Rack.total_of_lin w'' w l₁ (AddMonoidHom.id R) (fun _ : Fin (m + 1) → Lab R => True)
    (fun _ _ _ => trivial) (fun i t _ => rfl) b t trivial
  have s4 : l₁.total b t = 0 := by
    have := Rack.map_total (lkLab R 2 1) l₁ id (fun _ _ => rfl)
      (AddMonoidHom.mulLeft (δ (some 2) 0 - δ (some 1) 0)) (fun _ _ => rfl) b t
    rw [total_lkLab b hT 2 1 t ht.tag, hl 2 1 (by decide)] at this
    simpa using this.symm
  have s5 : l₂.total b t = 0 := by
    have := Rack.map_total (lkLab R 2 0) l₂ id (fun _ _ => rfl)
      (AddMonoidHom.mulLeft (δ (some 0) 1)) (fun _ _ => rfl) b t
    rw [total_lkLab b hT 2 0 t ht.tag, hl 2 0 (by decide)] at this
    simpa using this.symm
  change w.total b t = w.total b t'
  rw [s1, s2, s3, s4, s5]
  simp

/-! ### Permuting the components -/

theorem triple_perm (b : Braid m) (t : Fin (m + 1) → Lab R) (ht : (labRack R).braidCol b t = t) :
    ∀ (s : Equiv.Perm (Fin 3)) (h1 : s 0 ≠ s 1) (h2 : s 0 ≠ s 2) (h3 : s 1 ≠ s 2),
      (tripleCocycle (R := R) h1 h2 h3).total b t =
        ((Equiv.Perm.sign s : ℤ) : R) * (tripleCocycle (R := R) (i := 0) (j := 1) (k := 2)
          (by decide) (by decide) (by decide)).total b t := by
  have key : ∀ (s : Equiv.Perm (Fin 3)), (s 0, s 1, s 2, (Equiv.Perm.sign s : ℤ)) ∈
      ([(0, 1, 2, 1), (1, 2, 0, 1), (2, 0, 1, 1), (1, 0, 2, -1), (0, 2, 1, -1), (2, 1, 0, -1)] :
        List (Fin 3 × Fin 3 × Fin 3 × ℤ)) := by decide
  have c1 := triple_cyclic (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide) b t ht
  have c2 := triple_cyclic (R := R) (i := 1) (j := 2) (k := 0) (by decide) (by decide) (by decide) b t ht
  have a0 := triple_swap (R := R) (i := 0) (j := 1) (k := 2) (by decide) (by decide) (by decide) b t ht
  have a1 := triple_swap (R := R) (i := 1) (j := 2) (k := 0) (by decide) (by decide) (by decide) b t ht
  have a2 := triple_swap (R := R) (i := 2) (j := 0) (k := 1) (by decide) (by decide) (by decide) b t ht
  intro s h1 h2 h3
  have := key s
  generalize s 0 = i at *
  generalize s 1 = j at *
  generalize s 2 = k at *
  generalize (Equiv.Perm.sign s : ℤ) = ε at *
  simp only [List.mem_cons, Prod.mk.injEq, List.not_mem_nil, or_false] at this
  rcases this with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ |
    ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩
  · simp
  · rw [← c1]; simp
  · rw [← c2, ← c1]; simp
  · rw [a0]; simp
  · rw [a2, ← c2, ← c1]; simp
  · rw [a1, ← c1]; simp

/-- Relabelling the three components by a permutation. -/
def relabel (s : Equiv.Perm (Fin 3)) (x : Lab R) : Lab R :=
  (x.1.map s.symm, fun d => x.2 (s d))

theorem relabel_eq_some (s : Equiv.Perm (Fin 3)) (c : Option (Fin 3)) (d : Fin 3) :
    c.map s.symm = some d ↔ c = some (s d) := by
  cases c with
  | none => simp
  | some x => simp [Equiv.symm_apply_eq]

theorem relabel_op (s : Equiv.Perm (Fin 3)) (x y : Lab R) :
    relabel s ((labRack R).op y x) = (labRack R).op (relabel s y) (relabel s x) := by
  refine Prod.ext rfl (funext fun d => ?_)
  simp only [relabel, labRack_fst, labRack_snd, bump, ind, relabel_eq_some, Option.map_eq_none_iff]

/-- **Permuting the three components multiplies the triple linking number by the sign.** -/
theorem IsTriple.perm {b : Braid m} {T : Fin 3 → Comp b} (hT : Function.Injective T) {r : R}
    (h : IsTriple b T r) (s : Equiv.Perm (Fin 3)) :
    IsTriple b (T ∘ s) (((Equiv.Perm.sign s : ℤ) : R) * r) := by
  obtain ⟨t, ht, rfl⟩ := h
  have hTs : Function.Injective (T ∘ s) := hT.comp s.injective
  refine ⟨relabel s ∘ t, ⟨fun p => ?_, fun p hp => ?_, ?_⟩, ?_⟩
  · refine Option.ext fun d => ?_
    simp only [Function.comp_apply, relabel, relabel_eq_some, strandTag, tag_eq_some hTs]
    rw [ht.tag p, strandTag, tag_eq_some hT]
  · simp only [Function.comp_apply, relabel, Option.map_eq_none_iff] at hp
    funext d
    simp [relabel, ht.zero p hp]
  · rw [← Rack.map_col (relabel s) (relabel_op s), ht.closed]
  · have h1 : s 0 ≠ s 1 := fun h => absurd (s.injective h) (by decide)
    have h2 : s 0 ≠ s 2 := fun h => absurd (s.injective h) (by decide)
    have h3 : s 1 ≠ s 2 := fun h => absurd (s.injective h) (by decide)
    rw [← triple_perm b t ht.closed s h1 h2 h3]
    refine (Rack.map_total (tripleCocycle (R := R) h1 h2 h3) _ (relabel s) (relabel_op s)
      (AddMonoidHom.id R) (fun x y => ?_) b t).symm
    simp only [tripleCocycle, tripleWt, relabel, relabel_eq_some, AddMonoidHom.id_apply]

end BraidKnotOctonion.MilnorTriple
