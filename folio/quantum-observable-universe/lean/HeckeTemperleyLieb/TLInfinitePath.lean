import HeckeTemperleyLieb.TLWeightedPath

/-!
# Cups and caps on the infinite paths of a graph

Let `A` be a finite graph with edge weights `w`, `w a x * w x a = 1` and `Σ_{x ∼ a} w a x = δ`, over
a commutative ring. On the functions on infinite paths `p 0, p 1, …` let

* `cup i` be the operator that forgets the detour `p (i+1), p (i+2)` when `p i = p (i+2)`;
* `cap i` be the weighted sum over the detours at `p i`.

All operators act on one module, so no strand count has to be carried along. The relations are
`cap i ∘ cup i = δ`, and `cap (i+1) ∘ cup i` and `cap i ∘ cup (i+1)` are multiplications by the
weight of the step from `p (i+1)` to `p i`, respectively back. So `cup i ∘ cap i` satisfies the
Temperley–Lieb relations; `actOp` is this action, written as a right action.

* `actOp_eq_zero`: an element that acts by zero on the finite paths acts by zero here.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.TemperleyLiebPath

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov MulOpposite

/-- The infinite paths of the graph `A`. -/
abbrev IPath {V : Type*} (A : V → V → Prop) := {p : ℕ → V // ∀ t, A (p t) (p (t + 1))}

variable {K : Type*} [CommRing K] {V : Type*} {A : V → V → Prop}

/-- Remove the detour after the vertex number `i`. -/
def del (i : ℕ) (p : IPath A) (h : p.1 i = p.1 (i + 2)) : IPath A :=
  ⟨fun t => if t ≤ i then p.1 t else p.1 (t + 2), fun t => by
    dsimp only
    split_ifs with h1 h2 h2
    · exact p.2 t
    · obtain rfl : t = i := by omega
      rw [h]; exact p.2 (t + 2)
    · omega
    · exact p.2 (t + 2)⟩

/-- Insert the detour through `x` after the vertex number `i`. -/
def ins (hA : ∀ a b, A a b → A b a) (i : ℕ) (x : V) (p : IPath A) (h : A (p.1 i) x) : IPath A :=
  ⟨fun t => if t ≤ i then p.1 t else if t = i + 1 then x else p.1 (t - 2), fun t => by
    dsimp only
    by_cases h1 : t + 1 ≤ i
    · rw [if_pos (by omega), if_pos h1]; exact p.2 t
    · by_cases h2 : t = i
      · subst h2; rw [if_pos le_rfl, if_neg (by omega), if_pos rfl]; exact h
      · by_cases h3 : t = i + 1
        · subst h3
          rw [if_neg (by omega), if_pos rfl, if_neg h1, if_neg (by omega),
            show i + 1 + 1 - 2 = i by omega]
          exact hA _ _ h
        · rw [if_neg (by omega), if_neg h3, if_neg h1, if_neg (by omega)]
          have := p.2 (t - 2)
          rwa [show t - 2 + 1 = t + 1 - 2 by omega] at this⟩

theorem del_le {i : ℕ} {p : IPath A} (h : p.1 i = p.1 (i + 2)) {t : ℕ} (ht : t ≤ i) :
    (del i p h).1 t = p.1 t := if_pos ht

theorem del_ge {i : ℕ} {p : IPath A} (h : p.1 i = p.1 (i + 2)) {t : ℕ} (ht : i ≤ t) :
    (del i p h).1 t = p.1 (t + 2) := by
  show (if t ≤ i then p.1 t else p.1 (t + 2)) = _
  split_ifs with h1
  · obtain rfl : t = i := by omega
    exact h
  · rfl

variable (hA : ∀ a b, A a b → A b a)

theorem ins_le {i : ℕ} {x : V} {p : IPath A} (h : A (p.1 i) x) {t : ℕ} (ht : t ≤ i) :
    (ins hA i x p h).1 t = p.1 t := if_pos ht

theorem ins_mid {i : ℕ} {x : V} {p : IPath A} (h : A (p.1 i) x) :
    (ins hA i x p h).1 (i + 1) = x := by
  show (if i + 1 ≤ i then _ else if i + 1 = i + 1 then x else _) = x
  rw [if_neg (by omega), if_pos rfl]

theorem ins_ge {i : ℕ} {x : V} {p : IPath A} (h : A (p.1 i) x) {t : ℕ} (ht : i ≤ t) :
    (ins hA i x p h).1 (t + 2) = p.1 t := by
  show (if t + 2 ≤ i then _ else if t + 2 = i + 1 then x else p.1 (t + 2 - 2)) = _
  rw [if_neg (by omega), if_neg (by omega)]; rfl

variable [DecidableEq V]

variable (K A) in
/-- The cup after the vertex number `i`. -/
def cup (i : ℕ) : Module.End K (IPath A → K) where
  toFun z p := if h : p.1 i = p.1 (i + 2) then z (del i p h) else 0
  map_add' z z' := by funext p; simp only [Pi.add_apply]; split_ifs <;> simp
  map_smul' c z := by funext p; simp only [Pi.smul_apply, RingHom.id_apply]; split_ifs <;> simp

variable [Fintype V] [DecidableRel A] in
omit [DecidableEq V] in
/-- The cap after the vertex number `i`, with edge weights `w`. -/
def cap (w : V → V → K) (i : ℕ) : Module.End K (IPath A → K) where
  toFun z p := ∑ x, if h : A (p.1 i) x then w (p.1 i) x * z (ins hA i x p h) else 0
  map_add' z z' := by
    funext p; simp only [Pi.add_apply]; rw [← sum_add_distrib]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring
  map_smul' c z := by
    funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; rw [mul_sum]
    refine sum_congr rfl fun x _ => ?_
    split_ifs <;> ring

/-- Multiplication by a function of the path. -/
def mulP (f : IPath A → K) : Module.End K (IPath A → K) where
  toFun z p := f p * z p
  map_add' z z' := by funext p; simp only [Pi.add_apply]; ring
  map_smul' c z := by funext p; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem cup_apply (i : ℕ) (z : IPath A → K) (p : IPath A) :
    cup K A i z p = if h : p.1 i = p.1 (i + 2) then z (del i p h) else 0 := rfl

variable [Fintype V] [DecidableRel A] {w : V → V → K} {δ : K}

omit [DecidableEq V] in
theorem cap_apply (i : ℕ) (z : IPath A → K) (p : IPath A) :
    cap hA w i z p = ∑ x, if h : A (p.1 i) x then w (p.1 i) x * z (ins hA i x p h) else 0 := rfl

theorem cap_cup (hδ : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ) (i : ℕ) (z : IPath A → K) :
    cap hA w i (cup K A i z) = δ • z := by
  funext p
  rw [cap_apply, Pi.smul_apply, smul_eq_mul, ← hδ (p.1 i), sum_mul, sum_filter]
  refine sum_congr rfl fun x _ => ?_
  split_ifs with h
  · rw [cup_apply, dif_pos (by rw [ins_le hA h le_rfl, ins_ge hA h le_rfl])]
    congr 2
    apply Subtype.ext; funext t
    by_cases ht : t ≤ i
    · rw [del_le _ ht, ins_le hA h ht]
    · rw [del_ge _ (by omega), ins_ge hA h (by omega)]
  · rfl

/-- The cap one place after the cup: a zigzag. -/
theorem cap_succ_cup (i : ℕ) (z : IPath A → K) :
    cap hA w (i + 1) (cup K A i z) = mulP (fun p => w (p.1 (i + 1)) (p.1 i)) z := by
  funext p
  rw [cap_apply]
  have hp : A (p.1 (i + 1)) (p.1 i) := hA _ _ (p.2 i)
  rw [sum_eq_single_of_mem (p.1 i) (mem_univ _), dif_pos hp, cup_apply, dif_pos]
  · show _ = w (p.1 (i + 1)) (p.1 i) * z p
    congr 2
    apply Subtype.ext; funext t
    by_cases ht : t ≤ i
    · rw [del_le _ ht, ins_le hA hp (by omega)]
    · rw [del_ge _ (by omega), ins_ge hA hp (by omega)]
  · rw [ins_le hA hp (by omega), ins_mid hA hp]
  · intro x _ hx
    split_ifs with h
    · rw [cup_apply, dif_neg, mul_zero]
      rw [ins_le hA h (by omega), ins_mid hA h]; exact hx.symm
    · rfl

/-- The cap one place before the cup: the other zigzag. -/
theorem cap_cup_succ (i : ℕ) (z : IPath A → K) :
    cap hA w i (cup K A (i + 1) z) = mulP (fun p => w (p.1 i) (p.1 (i + 1))) z := by
  funext p
  rw [cap_apply]
  have hp : A (p.1 i) (p.1 (i + 1)) := p.2 i
  rw [sum_eq_single_of_mem (p.1 (i + 1)) (mem_univ _), dif_pos hp, cup_apply, dif_pos]
  · show _ = w (p.1 i) (p.1 (i + 1)) * z p
    congr 2
    apply Subtype.ext; funext t
    by_cases ht : t ≤ i
    · rw [del_le _ (by omega), ins_le hA hp ht]
    · by_cases ht' : t = i + 1
      · subst ht'; rw [del_le _ le_rfl, ins_mid]
      · rw [del_ge _ (by omega), ins_ge hA hp (by omega)]
  · rw [ins_mid hA hp, ins_ge hA hp (by omega)]
  · intro x _ hx
    split_ifs with h
    · rw [cup_apply, dif_neg, mul_zero]
      rw [ins_mid hA h, ins_ge hA h (by omega)]; exact hx
    · rfl

omit [Fintype V] [DecidableRel A] in
/-- A cup before a cup. -/
theorem cup_cup {i j : ℕ} (hij : i ≤ j) (z : IPath A → K) :
    cup K A i (cup K A j z) = cup K A (j + 2) (cup K A i z) := by
  funext p
  simp only [cup_apply]
  by_cases h1 : p.1 i = p.1 (i + 2)
  · by_cases h2 : p.1 (j + 2) = p.1 (j + 2 + 2)
    · rw [dif_pos h1, dif_pos (by rw [del_ge _ hij, del_ge _ (by omega)]; exact h2), dif_pos h2,
        dif_pos (by rw [del_le _ (by omega), del_le _ (by omega)]; exact h1)]
      congr 1
      apply Subtype.ext; funext t
      simp only [del]
      split_ifs <;> first | omega | rfl
    · rw [dif_pos h1, dif_neg h2, dif_neg (by rw [del_ge _ hij, del_ge _ (by omega)]; exact h2)]
  · rw [dif_neg h1]
    split_ifs with h2 h3
    · rw [del_le _ (by omega), del_le _ (by omega)] at h3; exact absurd h3 h1
    · rfl
    · rfl

/-- A cap before a cup. -/
theorem cap_cup_far {i j : ℕ} (hij : i ≤ j) (z : IPath A → K) :
    cap hA w i (cup K A (j + 2) z) = cup K A j (cap hA w i z) := by
  funext p
  simp only [cup_apply, cap_apply]
  by_cases h : p.1 j = p.1 (j + 2)
  · rw [dif_pos h]
    refine sum_congr rfl fun x _ => ?_
    have e : (del j p h).1 i = p.1 i := del_le _ hij
    by_cases hx : A (p.1 i) x
    · have hx' : A ((del j p h).1 i) x := by rw [e]; exact hx
      have h' : (ins hA i x p hx).1 (j + 2) = (ins hA i x p hx).1 (j + 2 + 2) := by
        rw [ins_ge _ _ hij, ins_ge _ _ (by omega), h]
      rw [dif_pos hx, dif_pos hx', dif_pos h', e]
      congr 2
      apply Subtype.ext; funext t
      simp only [del, ins]
      split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega)
    · rw [dif_neg hx, dif_neg (by rw [e]; exact hx)]
  · rw [dif_neg h]
    refine sum_eq_zero fun x _ => ?_
    split_ifs with hx h2
    · rw [ins_ge _ _ hij, ins_ge _ _ (by omega)] at h2; exact absurd h2 h
    · ring
    · rfl

/-- A cap after a cup. -/
theorem cap_far_cup {i j : ℕ} (hij : i ≤ j) (z : IPath A → K) :
    cap hA w (j + 2) (cup K A i z) = cup K A i (cap hA w j z) := by
  funext p
  simp only [cup_apply, cap_apply]
  by_cases h : p.1 i = p.1 (i + 2)
  · rw [dif_pos h]
    refine sum_congr rfl fun x _ => ?_
    have e : (del i p h).1 j = p.1 (j + 2) := del_ge _ hij
    by_cases hx : A (p.1 (j + 2)) x
    · have hx' : A ((del i p h).1 j) x := by rw [e]; exact hx
      have h' : (ins hA (j + 2) x p hx).1 i = (ins hA (j + 2) x p hx).1 (i + 2) := by
        rw [ins_le _ _ (by omega), ins_le _ _ (by omega), h]
      rw [dif_pos hx, dif_pos hx', dif_pos h', e]
      congr 2
      apply Subtype.ext; funext t
      simp only [del, ins]
      split_ifs <;> first | omega | rfl | exact congrArg p.1 (by omega) |
        (obtain rfl : t = i + 2 := by omega
         exact h.symm)
    · rw [dif_neg hx, dif_neg (by rw [e]; exact hx)]
  · rw [dif_neg h]
    refine sum_eq_zero fun x _ => ?_
    split_ifs with hx h2
    · rw [ins_le _ _ (by omega), ins_le _ _ (by omega)] at h2; exact absurd h2 h
    · ring
    · rfl

/-! ### The Temperley–Lieb action -/

variable (hw : ∀ a x, A a x → w a x * w x a = 1)
  (hδ : ∀ a, ∑ x ∈ univ.filter (A a), w a x = δ)

/-- The generator `e_i` on the infinite paths. -/
def cc (w : V → V → K) (i : ℕ) : Module.End K (IPath A → K) := cup K A i * cap hA w i

theorem cc_apply (i : ℕ) (z : IPath A → K) : cc hA w i z = cup K A i (cap hA w i z) := rfl

omit [DecidableEq V] [Fintype V] [DecidableRel A] in
include hw in
theorem mulP_mulP (i : ℕ) (z : IPath A → K) :
    mulP (fun p : IPath A => w (p.1 i) (p.1 (i + 1)))
      (mulP (fun p => w (p.1 (i + 1)) (p.1 i)) z) = z := by
  funext p
  show w _ _ * (w _ _ * z p) = z p
  rw [← mul_assoc, hw _ _ (p.2 i), one_mul]

omit [DecidableEq V] [Fintype V] [DecidableRel A] in
include hA hw in
theorem mulP_mulP' (i : ℕ) (z : IPath A → K) :
    mulP (fun p : IPath A => w (p.1 (i + 1)) (p.1 i))
      (mulP (fun p => w (p.1 i) (p.1 (i + 1))) z) = z := by
  funext p
  show w _ _ * (w _ _ * z p) = z p
  rw [← mul_assoc, hw _ _ (hA _ _ (p.2 i)), one_mul]

theorem cc_cup_far {i j : ℕ} (hij : i + 2 ≤ j) (z : IPath A → K) :
    cc hA w i (cup K A j z) = cup K A j (cc hA w i z) := by
  obtain ⟨j, rfl⟩ : ∃ l, j = l + 2 := ⟨j - 2, by omega⟩
  rw [cc_apply, cap_cup_far hA (by omega), cup_cup (by omega), cc_apply]

omit [DecidableEq V] in
/-- Two caps. -/
theorem cap_cap {i j : ℕ} (hij : i ≤ j) (z : IPath A → K) :
    cap hA w j (cap hA w i z) = cap hA w i (cap hA w (j + 2) z) := by
  funext p
  have h1 : cap hA w j (cap hA w i z) p = ∑ x, ∑ y, if h : A (p.1 j) x ∧ A (p.1 i) y then
      w (p.1 j) x * (w (p.1 i) y * z (ins hA (j + 2) x (ins hA i y p h.2)
        (by rw [ins_ge _ _ hij]; exact h.1))) else 0 := by
    rw [cap_apply]
    refine sum_congr rfl fun x _ => ?_
    by_cases hx : A (p.1 j) x
    · have e : (ins hA j x p hx).1 i = p.1 i := ins_le hA hx hij
      rw [dif_pos hx, cap_apply, mul_sum]
      refine sum_congr rfl fun y _ => ?_
      by_cases hy : A (p.1 i) y
      · have hy' : A ((ins hA j x p hx).1 i) y := by rw [e]; exact hy
        rw [dif_pos hy', dif_pos ⟨hx, hy⟩, e]
        congr 3
        apply Subtype.ext; funext t
        simp only [ins]
        split_ifs <;> first | omega | rfl
      · rw [dif_neg (by rw [e]; exact hy), dif_neg fun h => hy h.2, mul_zero]
    · rw [dif_neg hx]
      exact (sum_eq_zero fun y _ => dif_neg fun h => hx h.1).symm
  rw [h1, sum_comm, cap_apply]
  refine sum_congr rfl fun y _ => ?_
  by_cases hy : A (p.1 i) y
  · have e : (ins hA i y p hy).1 (j + 2) = p.1 j := ins_ge hA hy hij
    rw [dif_pos hy, cap_apply, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    by_cases hx : A (p.1 j) x
    · rw [dif_pos ⟨hx, hy⟩, dif_pos (by rw [e]; exact hx)]; simp only [e]; ring
    · rw [dif_neg fun h => hx h.1, dif_neg (by rw [e]; exact hx), mul_zero]
  · rw [dif_neg hy]
    exact sum_eq_zero fun x _ => dif_neg fun h => hy h.2

include hδ in
theorem cc_sq (i : ℕ) : cc (K := K) hA w i * cc hA w i = δ • cc hA w i :=
  LinearMap.ext fun z => by
    rw [Module.End.mul_apply, cc_apply hA i (cc hA w i z), cc_apply, cap_cup hA hδ, map_smul]
    rfl

include hw in
theorem cc_up (i : ℕ) :
    cc (K := K) hA w i * cc hA w (i + 1) * cc hA w i = cc hA w i :=
  LinearMap.ext fun z => by
    simp only [Module.End.mul_apply, cc_apply]
    rw [cap_succ_cup, cap_cup_succ, mulP_mulP hw]

include hw in
theorem cc_down (i : ℕ) :
    cc (K := K) hA w (i + 1) * cc hA w i * cc hA w (i + 1) = cc hA w (i + 1) :=
  LinearMap.ext fun z => by
    simp only [Module.End.mul_apply, cc_apply]
    rw [cap_cup_succ, cap_succ_cup, mulP_mulP' hA hw]

theorem cap_cc_right {i j : ℕ} (hij : i + 2 ≤ j) (z : IPath A → K) :
    cap hA w j (cc hA w i z) = cc hA w i (cap hA w j z) := by
  obtain ⟨j, rfl⟩ : ∃ l, j = l + 2 := ⟨j - 2, by omega⟩
  rw [cc_apply, cap_far_cup hA (by omega), cc_apply, cap_cap hA (by omega)]

theorem cc_comm {i j : ℕ} (hij : i + 2 ≤ j) :
    cc (K := K) hA w i * cc hA w j = cc hA w j * cc hA w i :=
  LinearMap.ext fun z => by
    rw [Module.End.mul_apply, Module.End.mul_apply, cc_apply hA j, cc_cup_far hA hij,
      cc_apply hA j, cap_cc_right hA hij]

/-- **The right action of the Temperley–Lieb algebras on the functions on infinite paths.** -/
noncomputable def actOp (n : ℕ) : TLFin K δ n →ₐ[K] (Module.End K (IPath A → K))ᵐᵒᵖ :=
  lift K δ adjFin (fun i => op (cc hA w i.val))
    (fun i => by
      rw [← op_mul, cc_sq hA hδ, op_smul, Algebra.smul_def])
    (fun i j h => by
      rw [← op_mul, ← op_mul, ← mul_assoc]
      rcases h with h | h
      · rw [← h, cc_up hA hw]
      · (try dsimp only); rw [← h, cc_down hA hw])
    (fun i j h => by
      by_cases hij : i = j
      · subst hij; rfl
      have h1 : i.val ≠ j.val := fun h' => hij (Fin.ext h')
      have h2 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := h
      rw [← op_mul, ← op_mul]
      rcases (by omega : i.val + 2 ≤ j.val ∨ j.val + 2 ≤ i.val) with h3 | h3
      · rw [cc_comm hA h3]
      · rw [cc_comm hA h3])

/-- The operator of an element; `act (x * y) = act y ∘ act x`. -/
noncomputable def act (n : ℕ) (x : TLFin K δ n) : Module.End K (IPath A → K) :=
  unop (actOp hA hw hδ n x)

theorem act_e (n : ℕ) (i : Fin n) : act hA hw hδ n (e K δ adjFin i) = cc hA w i.val := by
  unfold act actOp; rw [lift_e]; rfl

theorem act_mul (n : ℕ) (x y : TLFin K δ n) (z : IPath A → K) :
    act hA hw hδ n (x * y) z = act hA hw hδ n y (act hA hw hδ n x z) := by
  unfold act; rw [map_mul]; rfl

theorem act_one (n : ℕ) (z : IPath A → K) : act hA hw hδ n 1 z = z := by
  unfold act; rw [map_one]; rfl

theorem act_smul (n : ℕ) (a : K) (x : TLFin K δ n) (z : IPath A → K) :
    act hA hw hδ n (a • x) z = a • act hA hw hδ n x z := by
  unfold act; rw [map_smul]; rfl

theorem act_add (n : ℕ) (x y : TLFin K δ n) (z : IPath A → K) :
    act hA hw hδ n (x + y) z = act hA hw hδ n x z + act hA hw hδ n y z := by
  unfold act; rw [map_add]; rfl

/-- A property of operators that is linear, multiplicative and true of the generators holds for
every element. -/
theorem act_induction {n : ℕ} (P : Module.End K (IPath A → K) → Prop)
    (he : ∀ i < n, P (cc hA w i)) (h1 : ∀ r : K, P (algebraMap K _ r))
    (ha : ∀ f g, P f → P g → P (f + g)) (hm : ∀ f g, P f → P g → P (f * g)) (x : TLFin K δ n) :
    P (act hA hw hδ n x) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; rw [act_e]; exact he _ i.2
  | algebraMap r =>
    have : act hA hw hδ n (algebraMap K _ r) = algebraMap K _ r := by
      unfold act; rw [AlgHom.commutes]; rfl
    rw [this]; exact h1 r
  | add y z _ _ hy hz =>
    have : act hA hw hδ n (y + z) = act hA hw hδ n y + act hA hw hδ n z := by
      unfold act; rw [map_add]; rfl
    rw [this]; exact ha _ _ hy hz
  | mul y z _ _ hy hz =>
    have : act hA hw hδ n (y * z) = act hA hw hδ n z * act hA hw hδ n y := by
      unfold act; rw [map_mul]; rfl
    rw [this]; exact hm _ _ hz hy

theorem act_incl (n : ℕ) (x : TLFin K δ n) :
    act hA hw hδ (n + 1) (incl δ n x) = act hA hw hδ n x := by
  have h : (actOp hA hw hδ (n + 1)).comp (incl δ n) = actOp hA hw hδ n :=
    hom_ext K δ adjFin _ _ fun i => unop_injective (by
      rw [AlgHom.comp_apply, incl_e]
      exact (act_e hA hw hδ (n + 1) i.castSucc).trans (act_e hA hw hδ n i).symm)
  exact congrArg unop (AlgHom.congr_fun h x)

end QOU.MathlibExt.TemperleyLiebPath
