/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.OrbitChains

/-!
# The prism between a map of points and the identity

Let `r : X → X` be a map of a set. Moving the vertices of a tuple of points one after the other from
`x` to `r x` gives a homotopy `H` on chains of tuples, `d H + H d = r - id` (`d_prism`).

* `H` maps tuples of points of a set `B` with `r B ⊆ B` to such tuples (`prism_mem_on`).
* `H` maps tuples with two equal neighbours to such tuples (`prism_mem_adj`).
* If `κ ∘ r = κ` then every tuple in `κ (H s)` has two equal neighbours (`push_prism_mem_adj`).

So if `r = q ∘ κ` for a section `q` of `κ : X → S`, tuples of `X` can be compared with tuples of `S`
without `q` being equivariant.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains

variable {R : Type} [CommRing R] {X S : Type}

/-- The tuple `s` with `x` put in front. -/
abbrev cn {n : ℕ} (x : X) (s : Fin n → X) : Fin (n + 1) → X := Fin.cons (α := fun _ => X) x s

variable (R) in
/-- Adding the first vertex `x`. -/
def K {n : ℕ} (x : X) : C R X n →ₗ[R] C R X (n + 1) := lmapDomain R R (cn x)

@[simp] theorem K_single {n : ℕ} (x : X) (s : Fin n → X) (a : R) :
    K R x (single s a) = single (cn x s) a := by simp [K]

theorem cn_zero_succAbove {n : ℕ} (x : X) (s : Fin n → X) : cn x s ∘ (0 : Fin (n + 1)).succAbove = s := by
  funext k; simp [cn]

theorem cn_succ_succAbove {n : ℕ} (x : X) (s : Fin (n + 1) → X) (i : Fin (n + 1)) :
    cn x s ∘ i.succ.succAbove = cn x (s ∘ i.succAbove) := by
  funext k
  refine Fin.cases ?_ (fun k => ?_) k <;> simp [cn]

theorem chain_ext {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] {f g : C R X n →ₗ[R] V}
    (h : ∀ s, f (single s 1) = g (single s 1)) : f = g :=
  Finsupp.lhom_ext' fun s => LinearMap.ext_ring (h s)

/-- `d (x, s) = s - (x, d s)`. -/
theorem d_K {n : ℕ} (x : X) (c : C R X (n + 1)) :
    d R X (n + 1) (K R x c) = c - K R x (d R X n c) := by
  suffices h : d R X (n + 1) ∘ₗ K R x = LinearMap.id - K R x ∘ₗ d R X n from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply, K_single, d_single, dS]
  rw [Fin.sum_univ_succ, cn_zero_succAbove, map_sum]
  simp only [Fin.val_zero, pow_zero, one_smul, cn_succ_succAbove, map_smul, K_single, Fin.val_succ,
    pow_succ, mul_neg, mul_one, neg_smul, Finset.sum_neg_distrib, sub_eq_add_neg]

theorem d_K_zero (x : X) (c : C R X 0) : d R X 0 (K R x c) = c := by
  suffices h : d R X 0 ∘ₗ K R x = LinearMap.id from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp [dS]

theorem push_K (f : X → S) {n : ℕ} (x : X) (c : C R X n) :
    push R f (n + 1) (K R x c) = K R (f x) (push R f n c) := by
  suffices h : push R f (n + 1) ∘ₗ K R x = K R (f x) ∘ₗ push R f n from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp only [LinearMap.comp_apply, K_single, push_single]
  congr 1
  funext k
  refine Fin.cases ?_ (fun k => ?_) k <;> simp [cn]

theorem push_d (f : X → S) {n : ℕ} (c : C R X (n + 1)) :
    push R f n (d R X n c) = d R S n (push R f (n + 1) c) := by
  suffices h : push R f n ∘ₗ d R X n = d R S n ∘ₗ push R f (n + 1) from LinearMap.congr_fun h c
  exact chain_ext fun s => by simp [push_dS]

variable (R) in
/-- **The prism.** The vertices are moved to `r x`, the last one first. -/
def prism (r : X → X) : ∀ n : ℕ, C R X n →ₗ[R] C R X (n + 1)
  | 0 => 0
  | n + 1 => linearCombination R fun s =>
      K R (s 0) (K R (r (s 0)) (push R r n (single (Fin.tail s) 1))) -
        K R (s 0) (prism r n (single (Fin.tail s) 1))

theorem prism_K (r : X → X) {n : ℕ} (x : X) (c : C R X n) :
    prism R r (n + 1) (K R x c) = K R x (K R (r x) (push R r n c)) - K R x (prism R r n c) := by
  suffices h : prism R r (n + 1) ∘ₗ K R x =
      K R x ∘ₗ K R (r x) ∘ₗ push R r n - K R x ∘ₗ prism R r n from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp [prism, cn]

/-- A property of chains that holds for `K x c` for all `x`, `c` holds for all chains. -/
theorem eq_of_K {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] {f g : C R X (n + 1) →ₗ[R] V}
    (h : ∀ x s, f (K R x (single s 1)) = g (K R x (single s 1))) : f = g :=
  chain_ext fun s => by simpa [cn] using h (s 0) (Fin.tail s)

/-- **`d H + H d = r - id`.** -/
theorem d_prism (r : X → X) : ∀ {n : ℕ} (c : C R X (n + 1)),
    d R X (n + 1) (prism R r (n + 1) c) + prism R r n (d R X n c) = push R r (n + 1) c - c := by
  intro n
  induction n with
  | zero =>
    intro c
    suffices h : d R X 1 ∘ₗ prism R r 1 + prism R r 0 ∘ₗ d R X 0 = push R r 1 - LinearMap.id from
      LinearMap.congr_fun h c
    refine eq_of_K fun x s => ?_
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      prism_K, map_sub, d_K, d_K_zero, push_K]
    have e : r ∘ s = s := Subsingleton.elim _ _
    simp [prism, e]
  | succ n ih =>
    intro c
    suffices h : d R X (n + 2) ∘ₗ prism R r (n + 2) + prism R r (n + 1) ∘ₗ d R X (n + 1) =
        push R r (n + 2) - LinearMap.id from LinearMap.congr_fun h c
    refine eq_of_K fun x s => ?_
    have hi := eq_sub_of_add_eq (ih (single s 1))
    simp only [LinearMap.add_apply, LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.id_apply,
      prism_K, map_sub, d_K, push_K, hi, push_d]
    abel

/-! ### Tuples in a set, and tuples with equal neighbours -/

variable (R) in
/-- The chains of tuples of points of `B`. -/
def onSet (B : Set X) (n : ℕ) : Submodule R (C R X n) := supported R R {s | ∀ i, s i ∈ B}

/-- Two neighbours are equal. -/
def Adj : ∀ {n : ℕ}, (Fin n → X) → Prop
  | 0, _ => False
  | 1, _ => False
  | _ + 2, s => s 0 = s 1 ∨ Adj (Fin.tail s)

variable (R X) in
/-- The chains of tuples with two equal neighbours. -/
def adj (n : ℕ) : Submodule R (C R X n) := supported R R {s | Adj s}

theorem mem_of_single {n : ℕ} {P : Set (Fin n → X)} {V : Type*} [AddCommGroup V] [Module R V]
    (f : C R X n →ₗ[R] V) (N : Submodule R V) (h : ∀ s ∈ P, f (single s 1) ∈ N) {c : C R X n}
    (hc : c ∈ supported R R P) : f c ∈ N := by
  rw [supported_eq_span_single] at hc
  refine (Submodule.span_le (p := N.comap f)).2 ?_ hc
  rintro _ ⟨s, hs, rfl⟩
  exact h s hs

theorem single_mem {n : ℕ} {P : Set (Fin n → X)} {s : Fin n → X} (h : s ∈ P) (a : R) :
    single s a ∈ supported R R P := single_mem_supported R a h

theorem Adj.cn {n : ℕ} {s : Fin n → X} (h : Adj s) (x : X) : Adj (cn x s) := by
  cases n with
  | zero => exact h.elim
  | succ n => exact Or.inr h

theorem adj_cn_cn {n : ℕ} (x : X) (s : Fin n → X) : Adj (cn x (cn x s)) := Or.inl rfl

theorem Adj.comp {n : ℕ} {s : Fin n → X} (h : Adj s) (f : X → S) : Adj (f ∘ s) := by
  induction n with
  | zero => exact h.elim
  | succ n ih =>
    cases n with
    | zero => exact h.elim
    | succ n => exact h.imp (congrArg f) fun h => ih h

theorem K_mem_adj {n : ℕ} (x : X) {c : C R X n} (hc : c ∈ adj R X n) : K R x c ∈ adj R X (n + 1) :=
  mem_of_single _ _ (fun s hs => by rw [K_single]; exact single_mem (Adj.cn hs x) 1) hc

theorem K_K_mem_adj {n : ℕ} (x : X) (c : C R X n) : K R x (K R x c) ∈ adj R X (n + 2) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simpa only [map_add] using Submodule.add_mem _ ha hb
  | single s a => rw [K_single, K_single]; exact single_mem (adj_cn_cn x s) a

theorem push_mem_adj (f : X → S) {n : ℕ} {c : C R X n} (hc : c ∈ adj R X n) :
    push R f n c ∈ adj R S n :=
  mem_of_single _ _ (fun s hs => by rw [push_single]; exact single_mem (Adj.comp hs f) 1) hc

theorem K_mem_on {B : Set X} {n : ℕ} {x : X} (hx : x ∈ B) {c : C R X n} (hc : c ∈ onSet R B n) :
    K R x c ∈ onSet R B (n + 1) :=
  mem_of_single _ _ (fun s hs => by
    rw [K_single]
    exact single_mem (P := {s | ∀ i, s i ∈ B}) (fun i => Fin.cases hx hs i) 1) hc

theorem prism_mem_on (r : X → X) {B : Set X} (hr : ∀ x ∈ B, r x ∈ B) {n : ℕ} {c : C R X n}
    (hc : c ∈ onSet R B n) : prism R r n c ∈ onSet R B (n + 1) := by
  refine mem_of_single _ _ (fun s hs => ?_) hc
  clear hc c
  induction n with
  | zero => simp [prism]
  | succ n ih =>
    have e : single s (1 : R) = K R (s 0) (single (Fin.tail s) 1) := by simp [CuspChains.cn]
    have ht : ∀ i, Fin.tail s i ∈ B := fun i => hs i.succ
    rw [e, prism_K, push_single]
    exact Submodule.sub_mem _ (K_mem_on (hs 0) (K_mem_on (hr _ (hs 0)) (single_mem
      (P := {s | ∀ i, s i ∈ B}) (fun i => hr _ (ht i)) 1))) (K_mem_on (hs 0) (ih _ ht))

theorem prism_mem_adj (r : X → X) {n : ℕ} {c : C R X n} (hc : c ∈ adj R X n) :
    prism R r n c ∈ adj R X (n + 1) := by
  refine mem_of_single _ _ (fun s hs => ?_) hc
  clear hc c
  induction n with
  | zero => exact hs.elim
  | succ n ih =>
    cases n with
    | zero => exact hs.elim
    | succ n =>
      have e : single s (1 : R) = K R (s 0) (single (Fin.tail s) 1) := by simp [CuspChains.cn]
      rw [e, prism_K]
      rcases hs with hs | hs
      · have e' : single (Fin.tail s) (1 : R) = K R (s 0) (single (Fin.tail (Fin.tail s)) 1) := by
          rw [hs, K_single]
          exact congrArg (single · (1 : R)) (Fin.cons_self_tail (Fin.tail s)).symm
        rw [e', push_K, prism_K, map_sub]
        exact Submodule.sub_mem _ (K_mem_adj _ (K_K_mem_adj _ _))
          (Submodule.sub_mem _ (K_K_mem_adj _ _) (K_K_mem_adj _ _))
      · exact Submodule.sub_mem _ (K_mem_adj _ (K_mem_adj _ (push_mem_adj r (single_mem hs 1))))
          (K_mem_adj _ (ih _ hs))

/-- **The prism is invisible to `κ`.** -/
theorem push_prism_mem_adj {r : X → X} {κ : X → S} (h : ∀ x, κ (r x) = κ x) {n : ℕ} (c : C R X n) :
    push R κ (n + 1) (prism R r n c) ∈ adj R S (n + 1) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simpa only [map_add] using Submodule.add_mem _ ha hb
  | single s a =>
    have ea : single s a = a • single s (1 : R) := by simp
    rw [ea, map_smul, map_smul]
    refine Submodule.smul_mem _ _ ?_
    induction n with
    | zero => simp [prism]
    | succ n ih =>
      have e : single s (1 : R) = K R (s 0) (single (Fin.tail s) 1) := by simp [CuspChains.cn]
      rw [e, prism_K, map_sub, push_K, push_K, push_K, h]
      exact Submodule.sub_mem _ (K_K_mem_adj _ _) (K_mem_adj _ (ih _ (by simp)))

end MathlibExt.CuspChains
