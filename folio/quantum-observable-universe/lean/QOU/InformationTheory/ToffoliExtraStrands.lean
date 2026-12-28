import QOU.InformationTheory.ToffoliFlipAndPart
import Mathlib.Data.Fin.Tuple.Basic

/-!
# A controlled flip cannot start from inactive pairs

Backs `prop:controlled-flip-inactive-pairs`. Two control strands, one target strand and `m` extra
strands to their right carry types (`true` a proton). The crossings act on the types as in
`QOU.InformationTheory.FlipAndPart`.

* `lower`: the lowering operator of isospin, proton to neutron, in its action on functions of the
  types. A strand that is lowered takes a factor `p` for each proton and `q` for each neutron to
  its left (`p = 1/q`).
* `act_lower`: every combination of braids commutes with `lower`.
* `Killed a`: lowering sends the state `a` of the extra strands to zero. `Inactive.killed`: inactive
  pairs and neutrons, side by side in any order, form such a state.
* `no_controlled_flip`: with the extra strands in such a state, no combination of braids returns
  the controls and turns the target into a proton exactly when both controls are protons.

Operators are given by their entries `K s t` (from `s` to `t`), over any commutative ring.

-- Ref: [leitner2026] folio/quantum-observable-universe/information-theory/controlled-flip-inactive-pairs.ts
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.InformationTheory.ExtraStrands

open QOU.InformationTheory.FlipAndPart (sigma exch)

variable {R : Type*} [CommRing R]

/-- Combinations of braids: sums, scalar multiples and products of crossings of neighbours. -/
inductive Braids {n : ℕ} (q p : R) : ((Fin n → Bool) → (Fin n → Bool) → R) → Prop
  | sigma (i j : Fin n) (hij : j.val = i.val + 1) : Braids q p (sigma q p i j)
  | one : Braids q p fun s t => if t = s then 1 else 0
  | add {K L} : Braids q p K → Braids q p L → Braids q p fun s t => K s t + L s t
  | smul (c : R) {K} : Braids q p K → Braids q p fun s t => c * K s t
  | comp {K L} : Braids q p K → Braids q p L → Braids q p fun s t => ∑ u, K s u * L u t

/-- The action of an operator on functions of the types. -/
def act {n : ℕ} (K : (Fin n → Bool) → (Fin n → Bool) → R) (f : (Fin n → Bool) → R)
    (s : Fin n → Bool) : R := ∑ t, K s t * f t

/-- The factor that a strand gives to a lowered strand on its right. -/
def weight (q p : R) (x : Bool) : R := if x then p else q

/-- Lowering of isospin: the sum over the protons of the state with that proton made a neutron,
with the factor `weight` for every strand to its left. -/
def lower (q p : R) : {n : ℕ} → ((Fin n → Bool) → R) → (Fin n → Bool) → R
  | 0, _, _ => 0
  | _ + 1, f, s =>
      (if s 0 then f (Fin.cons false (Fin.tail s)) else 0)
        + weight q p (s 0) * lower q p (fun u => f (Fin.cons (s 0) u)) (Fin.tail s)

theorem lower_cons {n : ℕ} (q p : R) (f : (Fin (n + 1) → Bool) → R) (x : Bool)
    (s : Fin n → Bool) :
    lower q p f (Fin.cons x s) = (if x then f (Fin.cons false s) else 0)
      + weight q p x * lower q p (fun u => f (Fin.cons x u)) s := by
  simp only [lower, Fin.cons_zero, Fin.tail_cons]

theorem lower_add {n : ℕ} (q p : R) (f g : (Fin n → Bool) → R) (s : Fin n → Bool) :
    lower q p (fun u => f u + g u) s = lower q p f s + lower q p g s := by
  induction n with
  | zero => simp only [lower, add_zero]
  | succ n ih =>
    simp only [lower, ih]
    split_ifs <;> ring

theorem lower_smul {n : ℕ} (q p c : R) (f : (Fin n → Bool) → R) (s : Fin n → Bool) :
    lower q p (fun u => c * f u) s = c * lower q p f s := by
  induction n with
  | zero => simp only [lower, mul_zero]
  | succ n ih =>
    simp only [lower, ih]
    split_ifs <;> ring

/-- The action of a crossing on functions, without the sum. -/
theorem act_sigma {n : ℕ} (q p : R) (i j : Fin n) (f : (Fin n → Bool) → R) (s : Fin n → Bool) :
    act (sigma q p i j) f s = if s i = s j then q * f s
      else f (exch i j s) + if s i = false then (q - p) * f s else 0 := by
  unfold act sigma
  by_cases h : s i = s j
  · simp [h]
  · by_cases h' : s i = false
    · simp [h', add_mul, Finset.sum_add_distrib]
    · simp [h']

theorem exch_succ {n : ℕ} (i j : Fin n) (x : Bool) (s : Fin n → Bool) :
    exch i.succ j.succ (Fin.cons x s : Fin (n + 1) → Bool) = Fin.cons x (exch i j s) := by
  funext k
  refine Fin.cases ?_ (fun k => ?_) k
  · simp only [exch, Function.comp_apply, Fin.cons_zero]
    rw [Equiv.swap_apply_of_ne_of_ne (Fin.succ_ne_zero i).symm (Fin.succ_ne_zero j).symm,
      Fin.cons_zero]
  · simp only [exch, Function.comp_apply, Fin.cons_succ]
    rw [(Fin.succ_injective n).swap_apply, Fin.cons_succ]

/-- A crossing that leaves the first strand alone acts on the others. -/
theorem act_sigma_succ {n : ℕ} (q p : R) (i j : Fin n) (f : (Fin (n + 1) → Bool) → R)
    (x : Bool) (s : Fin n → Bool) :
    act (sigma q p i.succ j.succ) f (Fin.cons x s)
      = act (sigma q p i j) (fun u => f (Fin.cons x u)) s := by
  simp only [act_sigma, exch_succ, Fin.cons_succ]

theorem exch_zero_one {n : ℕ} (x y : Bool) (s : Fin n → Bool) :
    exch 0 1 (Fin.cons x (Fin.cons y s) : Fin (n + 2) → Bool) = Fin.cons y (Fin.cons x s) := by
  funext k
  refine Fin.cases ?_ (fun k => Fin.cases ?_ (fun k => ?_) k) k
  · simp [exch]
  · simp [exch]
  · have h : Equiv.swap (0 : Fin (n + 2)) 1 k.succ.succ = k.succ.succ :=
      Equiv.swap_apply_of_ne_of_ne (Fin.succ_ne_zero _)
        fun h => Fin.succ_ne_zero k (Fin.succ_injective _ h)
    simp only [exch, Function.comp_apply, h, Fin.cons_succ]

theorem act_sigma_zero_one {n : ℕ} (q p : R) (f : (Fin (n + 2) → Bool) → R) (x y : Bool)
    (s : Fin n → Bool) :
    act (sigma q p 0 1) f (Fin.cons x (Fin.cons y s))
      = if x = y then q * f (Fin.cons x (Fin.cons y s))
        else f (Fin.cons y (Fin.cons x s))
          + if x = false then (q - p) * f (Fin.cons x (Fin.cons y s)) else 0 := by
  have h1 : (Fin.cons x (Fin.cons y s) : Fin (n + 2) → Bool) 1 = y := rfl
  rw [act_sigma, exch_zero_one, h1, Fin.cons_zero]

/-- The first crossing commutes with lowering. -/
theorem sigma_zero_lower {n : ℕ} {q p : R} (hp : q * p = 1) (f : (Fin (n + 2) → Bool) → R)
    (x y : Bool) (s : Fin n → Bool) :
    act (sigma q p 0 1) (lower q p f) (Fin.cons x (Fin.cons y s))
      = lower q p (act (sigma q p 0 1) f) (Fin.cons x (Fin.cons y s)) := by
  cases x <;> cases y <;>
    simp [act_sigma_zero_one, lower_cons, weight, lower_add, lower_smul] <;>
    first
      | ring1
      | linear_combination (f (Fin.cons true (Fin.cons false s))) * hp
      | linear_combination (-f (Fin.cons false (Fin.cons false s))) * hp

/-- Every crossing of neighbours commutes with lowering. -/
theorem sigma_lower {n : ℕ} {q p : R} (hp : q * p = 1) (i j : Fin n) (hij : j.val = i.val + 1)
    (f : (Fin n → Bool) → R) (s : Fin n → Bool) :
    act (sigma q p i j) (lower q p f) s = lower q p (act (sigma q p i j) f) s := by
  induction n with
  | zero => exact i.elim0
  | succ n ih =>
    obtain ⟨j, rfl⟩ : ∃ j' : Fin n, j = j'.succ :=
      ⟨j.pred fun h => by simp [h] at hij, (Fin.succ_pred _ _).symm⟩
    rw [← Fin.cons_self_tail s]
    generalize s 0 = x
    generalize Fin.tail s = u
    induction i using Fin.cases with
    | zero =>
      cases n with
      | zero => exact j.elim0
      | succ n =>
        obtain rfl : j = 0 := Fin.ext (by simpa using hij)
        rw [← Fin.cons_self_tail u]
        exact sigma_zero_lower hp f x _ _
    | succ i =>
      have hij' : j.val = i.val + 1 := by simpa using hij
      rw [act_sigma_succ, lower_cons, act_sigma_succ]
      simp only [act_sigma_succ, lower_cons]
      rw [← ih i j hij']
      simp only [act, mul_add, Finset.sum_add_distrib, Finset.mul_sum]
      congr 1
      · cases x <;> simp
      · exact Finset.sum_congr rfl fun t _ => by ring

/-- **Every combination of braids commutes with lowering.** -/
theorem act_lower {n : ℕ} {q p : R} (hp : q * p = 1)
    {K : (Fin n → Bool) → (Fin n → Bool) → R} (h : Braids q p K) :
    ∀ f, act K (lower q p f) = lower q p (act K f) := by
  induction h with
  | sigma i j hij => exact fun f => funext fun s => sigma_lower hp i j hij f s
  | one =>
    intro f
    have e : ∀ g : (Fin n → Bool) → R, act (fun s t => if t = s then 1 else 0) g = g := fun g =>
      funext fun s => by simp [act]
    rw [e, e]
  | @add K L _ _ hK hL =>
    intro f
    have e : ∀ g, act (fun s t => K s t + L s t) g = fun s => act K g s + act L g s := fun g =>
      funext fun s => by simp only [act, add_mul, Finset.sum_add_distrib]
    rw [e, e, hK, hL]
    exact funext fun s => (lower_add q p _ _ s).symm
  | @smul c K _ hK =>
    intro f
    have e : ∀ g, act (fun s t => c * K s t) g = fun s => c * act K g s := fun g =>
      funext fun s => by simp only [act, Finset.mul_sum, mul_assoc]
    rw [e, e, hK]
    exact funext fun s => (lower_smul q p c _ s).symm
  | @comp K L _ _ hK hL =>
    intro f
    have e : ∀ g, act (fun s t => ∑ u, K s u * L u t) g = act K (act L g) := fun g =>
      funext fun s => by
        simp only [act, Finset.sum_mul, Finset.mul_sum, mul_assoc]
        exact Finset.sum_comm
    rw [e, e, hL, hK]

/-- Lowering sends the state `a` (its coefficients on the types) to zero. -/
def Killed {m : ℕ} (q p : R) (a : (Fin m → Bool) → R) : Prop :=
  ∀ f : (Fin m → Bool) → R, ∑ s, a s * lower q p f s = 0

/-- The coefficients of an inactive pair, `|n p⟩ - q |p n⟩`. -/
def pair (q : R) (x y : Bool) : R := if x = y then 0 else if x then -q else 1

/-- An inactive pair is the state that a crossing multiplies by `-1/q`. -/
theorem pair_crossing {q p : R} (hp : q * p = 1) (t : Fin 2 → Bool) :
    ∑ s : Fin 2 → Bool, pair q (s 0) (s 1) * sigma q p 0 1 s t = -p * pair q (t 0) (t 1) := by
  have ht : t = ![t 0, t 1] := by funext k; fin_cases k <;> rfl
  rw [ht, ← (finTwoArrowEquiv Bool).symm.sum_comp, Fintype.sum_prod_type]
  cases t 0 <;> cases t 1 <;>
    simp [pair, sigma, exch, funext_iff, Fin.forall_fin_two, finTwoArrowEquiv] <;>
    first | ring1 | linear_combination hp | linear_combination -hp

/-- States made of inactive pairs and neutrons, side by side in any order. -/
inductive Inactive (q : R) : {m : ℕ} → ((Fin m → Bool) → R) → Prop
  | nil (c : R) : Inactive q (m := 0) fun _ => c
  | neutron {m : ℕ} {a : (Fin m → Bool) → R} : Inactive q a →
      Inactive q (m := m + 1) fun s => if s 0 then 0 else a (Fin.tail s)
  | pair {m : ℕ} {a : (Fin m → Bool) → R} : Inactive q a →
      Inactive q (m := m + 2) fun s => pair q (s 0) (s 1) * a (Fin.tail (Fin.tail s))

theorem sum_cons {m : ℕ} (g : (Fin (m + 1) → Bool) → R) :
    ∑ s, g s = ∑ s, g (Fin.cons true s) + ∑ s, g (Fin.cons false s) := by
  rw [← (Fin.consEquiv fun _ => Bool).sum_comp, Fintype.sum_prod_type, Fintype.sum_bool]
  rfl

theorem Inactive.killed {m : ℕ} {q p : R} {a : (Fin m → Bool) → R} (h : Inactive q a) :
    Killed q p a := by
  induction h with
  | nil c => intro f; simp [lower]
  | @neutron m a _ ih =>
    intro f
    have := ih fun u => f (Fin.cons false u)
    rw [sum_cons]
    simp only [lower_cons, Fin.cons_zero, Fin.tail_cons, weight]
    simp only [if_true, zero_mul, Finset.sum_const_zero, Bool.false_eq_true, if_false, zero_add]
    calc _ = q * ∑ s, a s * lower q p (fun u => f (Fin.cons false u)) s := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun s _ => by ring
      _ = 0 := by rw [this, mul_zero]
  | @pair m a _ ih =>
    intro f
    have h1 := ih fun u => f (Fin.cons true (Fin.cons false u))
    have h2 := ih fun u => f (Fin.cons false (Fin.cons true u))
    have e : ∀ (x y : Bool) (s : Fin m → Bool),
        (Fin.cons x (Fin.cons y s) : Fin (m + 2) → Bool) 1 = y := fun _ _ _ => rfl
    simp only [sum_cons, lower_cons, Fin.cons_zero, Fin.tail_cons, e, weight, ExtraStrands.pair]
    simp only [if_true, zero_mul, Finset.sum_const_zero, Bool.false_eq_true, if_false, zero_add,
      add_zero, reduceCtorEq]
    calc _ = -(q * p * q) * ∑ s, a s * lower q p (fun u => f (Fin.cons true (Fin.cons false u))) s
          + q * p * ∑ s, a s * lower q p (fun u => f (Fin.cons false (Fin.cons true u))) s := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun s _ => by ring
      _ = 0 := by rw [h1, h2, mul_zero, mul_zero, add_zero]

/-- The types of the two controls, the target and the extra strands. -/
def config {m : ℕ} (c₁ c₂ t : Bool) (s : Fin m → Bool) : Fin (m + 3) → Bool :=
  Fin.cons c₁ (Fin.cons c₂ (Fin.cons t s))

/-- The final state at the types `u`, when `K` acts on a neutron target with controls `c₁`, `c₂` and
the extra strands in the state `a`. -/
def final {m : ℕ} (K : (Fin (m + 3) → Bool) → (Fin (m + 3) → Bool) → R)
    (a : (Fin m → Bool) → R) (c₁ c₂ : Bool) (u : Fin (m + 3) → Bool) : R :=
  ∑ s, a s * K (config c₁ c₂ false s) u

/-- `K` is a controlled flip for the extra strands in the state `a`: it returns the controls, a
neutron target ends as a proton exactly when both controls are protons, and that final state is not
zero. Nothing is asked of the final state of the extra strands. -/
structure ControlledFlip {m : ℕ} (K : (Fin (m + 3) → Bool) → (Fin (m + 3) → Bool) → R)
    (a : (Fin m → Bool) → R) : Prop where
  returns : ∀ c₁ c₂ d₁ d₂ t u, ¬(d₁ = c₁ ∧ d₂ = c₂ ∧ t = (c₁ && c₂)) →
    final K a c₁ c₂ (config d₁ d₂ t u) = 0
  flips : ∃ u, final K a true true (config true true true u) ≠ 0

theorem sum_config {m : ℕ} (g : (Fin (m + 3) → Bool) → R) :
    ∑ s, g s = ∑ d₁, ∑ d₂, ∑ t, ∑ u, g (config d₁ d₂ t u) := by
  simp only [sum_cons, Fintype.sum_bool, config]

/-- **`prop:controlled-flip-inactive-pairs`, general form.** If lowering sends the state of the extra
strands to zero, no combination of braids is a controlled flip. -/
theorem no_controlled_flip {m : ℕ} {q p : R} (hp : q * p = 1)
    {K : (Fin (m + 3) → Bool) → (Fin (m + 3) → Bool) → R} (hK : Braids q p K)
    {a : (Fin m → Bool) → R} (ha : Killed q p a) : ¬ ControlledFlip K a := by
  rintro ⟨hret, u₀, hu₀⟩
  apply hu₀
  -- the function that sees only the types `n p p u₀`
  let f : (Fin (m + 3) → Bool) → R := fun s => if s = config false true true u₀ then 1 else 0
  have hf : ∀ d₁ d₂ t u, f (config d₁ d₂ t u)
      = if d₁ = false ∧ d₂ = true ∧ t = true ∧ u = u₀ then 1 else 0 := by
    intro d₁ d₂ t u
    simp only [f, config, Fin.cons_inj]
  have pairing : ∀ c₁ c₂ (g : (Fin (m + 3) → Bool) → R),
      ∑ s, a s * act K g (config c₁ c₂ false s) = ∑ u, final K a c₁ c₂ u * g u := by
    intro c₁ c₂ g
    simp only [act, final, Finset.mul_sum, Finset.sum_mul, mul_assoc]
    exact Finset.sum_comm
  -- one proton control: `f` sees nothing
  have zero : ∀ c₁ c₂, (c₁ && c₂) = false →
      ∑ s, a s * act K f (config c₁ c₂ false s) = 0 := by
    intro c₁ c₂ hc
    rw [pairing, sum_config]
    refine Finset.sum_eq_zero fun d₁ _ => Finset.sum_eq_zero fun d₂ _ =>
      Finset.sum_eq_zero fun t _ => Finset.sum_eq_zero fun u _ => ?_
    cases t
    · rw [hf, if_neg (by simp), mul_zero]
    · rw [hret _ _ _ _ _ _ (by simp [hc]), zero_mul]
  -- two proton controls, `f` lowered: braids first
  have left : ∑ s, a s * act K (lower q p f) (config true true false s) = 0 := by
    rw [act_lower hp hK]
    have h1 := zero false true rfl
    have h2 := zero true false rfl
    have h3 := ha fun u => act K f (config true true false u)
    simp only [config] at h1 h2 h3 ⊢
    simp only [lower_cons, weight, if_true, Bool.false_eq_true, if_false, zero_add]
    calc _ = ∑ s, a s * act K f (Fin.cons false (Fin.cons true (Fin.cons false s)))
          + p * ∑ s, a s * act K f (Fin.cons true (Fin.cons false (Fin.cons false s)))
          + p * (p * q) * ∑ s, a s * lower q p
              (fun u => act K f (Fin.cons true (Fin.cons true (Fin.cons false u)))) s := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
          exact Finset.sum_congr rfl fun s _ => by ring
      _ = 0 := by rw [h1, h2, h3, mul_zero, mul_zero, add_zero, add_zero]
  -- and the final state first
  have right : ∑ u, final K a true true u * lower q p f u
      = final K a true true (config true true true u₀) := by
    have hlow : ∀ u, lower q p f (config true true true u) = if u = u₀ then 1 else 0 := by
      intro u
      have z1 : ∀ v : Fin m → Bool, f (Fin.cons true (Fin.cons true (Fin.cons true v))) = 0 :=
        fun v => (hf true true true v).trans (if_neg (by simp))
      have z2 := (hf true false true u).trans (if_neg (by simp))
      have z3 := (hf true true false u).trans (if_neg (by simp))
      have z4 := hf false true true u
      have z5 := lower_smul q p 0 (fun _ : Fin m → Bool => (0 : R)) u
      simp only [config] at z2 z3 z4 ⊢
      simp only [zero_mul] at z5
      simp only [lower_cons, z1, z2, z3, z4, z5, if_true, true_and, mul_zero, add_zero]
    rw [sum_config]
    have drop : ∀ d₁ d₂ t u, ¬(d₁ = true ∧ d₂ = true ∧ t = true) →
        final K a true true (config d₁ d₂ t u) * lower q p f (config d₁ d₂ t u) = 0 :=
      fun d₁ d₂ t u h => by rw [hret _ _ _ _ _ _ (by simpa using h), zero_mul]
    simp [drop, hlow]
  rw [← right, ← pairing, left]

/-- **`prop:controlled-flip-inactive-pairs`.** With the extra strands in inactive pairs and neutrons,
no combination of braids is a controlled flip. -/
theorem no_controlled_flip_inactive {m : ℕ} {q p : R} (hp : q * p = 1)
    {K : (Fin (m + 3) → Bool) → (Fin (m + 3) → Bool) → R} (hK : Braids q p K)
    {a : (Fin m → Bool) → R} (ha : Inactive q a) : ¬ ControlledFlip K a :=
  no_controlled_flip hp hK ha.killed

end QOU.InformationTheory.ExtraStrands
