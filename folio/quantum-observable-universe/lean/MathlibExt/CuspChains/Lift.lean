/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Prism

/-!
# Lifting cycles of cusp tuples to tuples of points

Let a group `Γ` act on `Y` and on a set `S` of cusps, let `κ : Y → S` be equivariant, and let `B c ⊆ Y`
(the horoball of `c`) be sets on which `κ` is `c`, permuted by `Γ`. Only the identity fixes two
different cusps (`Cusps`). The map `κ` has no equivariant section, as a cusp may have a large
stabiliser. Still, every cycle of tuples of cusps modulo `Γ` is the image of a chain of tuples of
points of `Y` whose boundary consists of translates, of tuples with equal neighbours, and of tuples in
one horoball (`Cusps.exists_lift`).

The proof lifts one orbit of tuples at a time, by induction on the length. A tuple of cusps with two
different neighbours has trivial stabiliser, so its lift can be chosen freely and then translated. The
error of a first choice is a cycle that `κ` kills, and the prism between `q ∘ κ` and the identity
fills it, where `q` picks a point in each horoball.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains

variable {R : Type} [CommRing R] {X S Y Γ : Type} [Group Γ]

theorem d_mem_adj {n : ℕ} {c : C R X (n + 1)} (hc : c ∈ adj R X (n + 1)) :
    d R X n c ∈ adj R X n := by
  refine mem_of_single _ _ (fun s hs => ?_) hc
  clear hc c
  induction n with
  | zero => exact hs.elim
  | succ n ih =>
    have e : single s (1 : R) = K R (s 0) (single (Fin.tail s) 1) := by simp [cn]
    rw [e, d_K]
    rcases hs with hs | hs
    · have e' : single (Fin.tail s) (1 : R) = K R (s 0) (single (Fin.tail (Fin.tail s)) 1) := by
        rw [hs, K_single]
        exact congrArg (single · (1 : R)) (Fin.cons_self_tail (Fin.tail s)).symm
      rw [e']
      cases n with
      | zero => rw [d_K_zero, sub_self]; exact Submodule.zero_mem _
      | succ n => rw [d_K, map_sub, sub_sub_cancel]; exact K_K_mem_adj _ _
    · exact Submodule.sub_mem _ (single_mem hs 1) (K_mem_adj _ (ih _ hs))

theorem d_d {n : ℕ} (c : C R X (n + 2)) : d R X n (d R X (n + 1) c) = 0 := by
  suffices h : d R X n ∘ₗ d R X (n + 1) = 0 from LinearMap.congr_fun h c
  induction n with
  | zero =>
    refine eq_of_K fun x s => ?_
    simp only [LinearMap.comp_apply, d_K, map_sub, d_K_zero, sub_self, LinearMap.zero_apply]
  | succ n ih =>
    refine eq_of_K fun x s => ?_
    have := LinearMap.congr_fun (ih (single s 1)) (single s 1)
    simp only [LinearMap.comp_apply, LinearMap.zero_apply] at this
    simp only [LinearMap.comp_apply, d_K, map_sub, this, map_zero, sub_zero, sub_self,
      LinearMap.zero_apply]

theorem push_push {Z : Type} (f : X → S) (f' : S → Z) {n : ℕ} (c : C R X n) :
    push R f' n (push R f n c) = push R (f' ∘ f) n c := by
  suffices h : push R f' n ∘ₗ push R f n = push R (f' ∘ f) n from LinearMap.congr_fun h c
  refine chain_ext fun s => ?_
  simp only [LinearMap.comp_apply, push_single]
  rfl

section trans

variable [MulAction Γ X]

variable (R X Γ) in
/-- The differences of a tuple and its translates. -/
def trans (n : ℕ) : Submodule R (C R X n) :=
  Submodule.span R {c | ∃ (s : Fin n → X) (g : Γ), c = single (g • s) 1 - single s 1}

variable (R) in
/-- Translation of chains. -/
abbrev tr (g : Γ) (n : ℕ) : C R X n →ₗ[R] C R X n := push R (g • ·) n

theorem tr_single (g : Γ) {n : ℕ} (s : Fin n → X) (a : R) : tr R g n (single s a) = single (g • s) a :=
  push_single _ _ _

theorem tr_sub_mem (g : Γ) {n : ℕ} (c : C R X n) : tr R g n c - c ∈ trans R X Γ n := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, add_sub_add_comm]; exact Submodule.add_mem _ ha hb
  | single s a =>
    have e : ∀ t : Fin n → X, single t a = a • single t (1 : R) := fun t => by simp
    rw [tr_single, e, e s, ← smul_sub]
    exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨s, g, rfl⟩)

theorem trans_le_comap {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] (f : C R X n →ₗ[R] V)
    (N : Submodule R V) (h : ∀ (s : Fin n → X) (g : Γ), f (single (g • s) 1) - f (single s 1) ∈ N) :
    trans R X Γ n ≤ N.comap f := by
  refine Submodule.span_le.2 ?_
  rintro _ ⟨s, g, rfl⟩
  simpa using h s g

end trans

variable [MulAction Γ S] [MulAction Γ Y]

/-- Horoballs `B c` in `Y` for cusps `c`, with a map `κ` that sends each point to a cusp, and a point
`q c` in each horoball. -/
structure Cusps (Γ S Y : Type) [Group Γ] [MulAction Γ S] [MulAction Γ Y] where
  /-- The horoballs. -/
  B : S → Set Y
  /-- The cusp of a point. -/
  κ : Y → S
  /-- A point in each horoball. -/
  q : S → Y
  smul_B : ∀ (g : Γ) c, ∀ y ∈ B c, g • y ∈ B (g • c)
  κ_smul : ∀ (g : Γ) y, κ (g • y) = g • κ y
  κ_B : ∀ c, ∀ y ∈ B c, κ y = c
  q_mem : ∀ c, q c ∈ B c
  free : ∀ (g : Γ) (c c' : S), c ≠ c' → g • c = c → g • c' = c' → g = 1

namespace Cusps

variable (H : Cusps Γ S Y)

variable (R) in
/-- The chains of tuples with two equal neighbours or in one horoball. -/
def loc (n : ℕ) : Submodule R (C R Y n) := supported R R {s | Adj s ∨ ∃ c, ∀ i, s i ∈ H.B c}

theorem adj_le (n : ℕ) : adj R Y n ≤ H.loc R n := supported_mono fun _ h => Or.inl h

theorem on_le (c : S) (n : ℕ) : onSet R (H.B c) n ≤ H.loc R n := supported_mono fun _ h => Or.inr ⟨c, h⟩

theorem loc_le_comap {n : ℕ} {V : Type*} [AddCommGroup V] [Module R V] (f : C R Y n →ₗ[R] V)
    (N : Submodule R V) (h1 : ∀ c ∈ adj R Y n, f c ∈ N) (h2 : ∀ a, ∀ c ∈ onSet R (H.B a) n, f c ∈ N)
    {c : C R Y n} (hc : c ∈ H.loc R n) : f c ∈ N :=
  mem_of_single f N (fun _ hs => hs.elim (fun h => h1 _ (single_mem h 1)) fun ⟨a, h⟩ =>
    h2 a _ (single_mem (P := {s | ∀ i, s i ∈ H.B a}) h 1)) hc

theorem d_mem_on {B : Set Y} {n : ℕ} {c : C R Y (n + 1)} (hc : c ∈ onSet R B (n + 1)) :
    d R Y n c ∈ onSet R B n := by
  refine mem_of_single _ _ (fun s hs => ?_) hc
  rw [d_single]
  exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _
    (single_mem (P := {s | ∀ i, s i ∈ B}) (fun k => hs _) 1)

theorem d_mem_loc {n : ℕ} {c : C R Y (n + 1)} (hc : c ∈ H.loc R (n + 1)) : d R Y n c ∈ H.loc R n :=
  H.loc_le_comap _ _ (fun _ h => H.adj_le _ (d_mem_adj h)) (fun a _ h => H.on_le a _ (d_mem_on h)) hc

theorem tr_mem_loc (g : Γ) {n : ℕ} {c : C R Y n} (hc : c ∈ H.loc R n) : tr R g n c ∈ H.loc R n :=
  H.loc_le_comap _ _ (fun _ h => H.adj_le _ (push_mem_adj _ h)) (fun a _ h => H.on_le (g • a) _ <|
    mem_of_single _ _ (fun s hs => by
      rw [tr_single]
      exact single_mem (P := {s | ∀ i, s i ∈ H.B (g • a)}) (fun i => H.smul_B g a _ (hs i)) 1) h) hc

/-- The prism between `q ∘ κ` and the identity. -/
theorem prism_mem_loc {n : ℕ} {c : C R Y n} (hc : c ∈ H.loc R n) :
    prism R (H.q ∘ H.κ) n c ∈ H.loc R (n + 1) :=
  H.loc_le_comap _ _ (fun _ h => H.adj_le _ (prism_mem_adj _ h)) (fun a _ h => H.on_le a _ <|
    prism_mem_on _ (fun y hy => by
      rw [Function.comp_apply, H.κ_B a y hy]; exact H.q_mem a) h) hc

theorem κ_q (c : S) : H.κ (H.q c) = c := H.κ_B c _ (H.q_mem c)

/-- A lift of the tuples of length `n + 1`. -/
structure IsLift {n : ℕ} (θ : (Fin (n + 1) → S) → C R Y (n + 1)) : Prop where
  proj : ∀ s, push R H.κ (n + 1) (θ s) - single s 1 ∈ adj R S (n + 1)
  equi : ∀ (g : Γ) s, θ (g • s) - tr R g (n + 1) (θ s) ∈ H.loc R (n + 1)
  adj : ∀ s, Adj s → θ s ∈ H.loc R (n + 1)
  cyc : ∀ s : Fin (n + 2) → S, d R Y n (linearCombination R θ (dS R s)) ∈ H.loc R n

variable {H}

theorem IsLift.proj_lin {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)} (h : H.IsLift θ)
    (c : C R S (n + 1)) : push R H.κ (n + 1) (linearCombination R θ c) - c ∈ CuspChains.adj R S (n + 1) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, add_sub_add_comm]; exact Submodule.add_mem _ ha hb
  | single s a =>
    have e : single s a = a • single s (1 : R) := by simp
    rw [linearCombination_single, map_smul, e, ← smul_sub]
    exact Submodule.smul_mem _ _ (h.proj s)

theorem IsLift.equi_lin {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)} (h : H.IsLift θ) (g : Γ)
    (c : C R S (n + 1)) : linearCombination R θ (tr R g (n + 1) c) -
      tr R g (n + 1) (linearCombination R θ c) ∈ H.loc R (n + 1) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, add_sub_add_comm]; exact Submodule.add_mem _ ha hb
  | single s a =>
    rw [tr_single, linearCombination_single, linearCombination_single, map_smul, ← smul_sub]
    exact Submodule.smul_mem _ _ (h.equi g s)

theorem IsLift.adj_lin {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)} (h : H.IsLift θ)
    {c : C R S (n + 1)} (hc : c ∈ CuspChains.adj R S (n + 1)) :
    linearCombination R θ c ∈ H.loc R (n + 1) :=
  mem_of_single _ _ (fun s hs => by simpa using h.adj s hs) hc

variable (H)

/-- The lift of single cusps. -/
theorem isLift_zero : H.IsLift (n := 0) fun s : Fin 1 → S => single (H.q ∘ s) (1 : R) := by
  have hm : ∀ s : Fin 1 → S, single (H.q ∘ s) (1 : R) ∈ H.loc R 1 := fun s =>
    single_mem (Or.inr ⟨s 0, fun i => by rw [Subsingleton.elim i 0]; exact H.q_mem _⟩) 1
  refine ⟨fun s => ?_, fun g s => Submodule.sub_mem _ (hm _) (H.tr_mem_loc g (hm s)), fun s _ => hm s,
    fun s => H.d_mem_loc ?_⟩
  · have : H.κ ∘ H.q ∘ s = s := funext fun i => H.κ_q _
    rw [push_single, this, sub_self]; exact Submodule.zero_mem _
  · rw [linearCombination_apply]
    exact Submodule.sum_mem _ fun t _ => Submodule.smul_mem _ _ (hm t)

variable {H}

/-- **One tuple is lifted.** -/
theorem IsLift.exists_one {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)} (h : H.IsLift θ)
    (s : Fin (n + 2) → S) : ∃ x : C R Y (n + 2), push R H.κ (n + 2) x - single s 1 ∈ CuspChains.adj R S (n + 2) ∧
      d R Y (n + 1) x - linearCombination R θ (dS R s) ∈ H.loc R (n + 1) := by
  set a : C R Y (n + 2) := single (H.q ∘ s) 1
  have hκ : H.κ ∘ H.q ∘ s = s := funext fun i => H.κ_q _
  have ha : push R H.κ (n + 2) a = single s 1 := by rw [push_single, hκ]
  set e := d R Y (n + 1) a - linearCombination R θ (dS R s) with he
  have h1 : push R H.κ (n + 1) e ∈ CuspChains.adj R S (n + 1) := by
    have e1 : push R H.κ (n + 1) e =
        -(push R H.κ (n + 1) (linearCombination R θ (dS R s)) - dS R s) := by
      rw [he, map_sub, push_d, ha, d_single, neg_sub]
    rw [e1]; exact Submodule.neg_mem _ (h.proj_lin (dS R s))
  have h2 : d R Y n e ∈ H.loc R n := by
    rw [he, map_sub, d_d, zero_sub]; exact Submodule.neg_mem _ (h.cyc s)
  have h3 : push R (H.q ∘ H.κ) (n + 1) e ∈ H.loc R (n + 1) := by
    rw [← push_push]; exact H.adj_le _ (push_mem_adj _ h1)
  refine ⟨a + prism R (H.q ∘ H.κ) (n + 1) e, ?_, ?_⟩
  · rw [map_add, ha, add_sub_cancel_left]
    exact push_prism_mem_adj (fun y => H.κ_q _) e
  · have h4 := d_prism (H.q ∘ H.κ) e
    have : d R Y (n + 1) (a + prism R (H.q ∘ H.κ) (n + 1) e) - linearCombination R θ (dS R s) =
        push R (H.q ∘ H.κ) (n + 1) e - prism R (H.q ∘ H.κ) n (d R Y n e) := by
      rw [map_add, eq_sub_of_add_eq h4, he]; abel
    rw [this]
    exact Submodule.sub_mem _ h3 (H.prism_mem_loc h2)

theorem eq_one_of_not_adj (H : Cusps Γ S Y) {n : ℕ} {s : Fin (n + 2) → S} (hs : ¬ Adj s) {g : Γ}
    (hg : g • s = s) : g = 1 :=
  H.free g (s 0) (s 1) (fun h => hs (Or.inl h)) (congrFun hg 0) (congrFun hg 1)

theorem adj_smul_iff {n : ℕ} (s : Fin n → S) (g : Γ) : Adj (g • s) ↔ Adj s :=
  ⟨fun h => by
    have e : (g⁻¹ • · : S → S) ∘ (g • s) = s := funext fun i => inv_smul_smul g (s i)
    have := Adj.comp h (g⁻¹ • · : S → S)
    rwa [e] at this, fun h => Adj.comp h (g • · : S → S)⟩

/-- A representative of each orbit. -/
theorem exists_rep (n : ℕ) : ∃ ρ : (Fin n → S) → (Fin n → S), (∀ (g : Γ) s, ρ (g • s) = ρ s) ∧
    ∀ s, ∃ g : Γ, g • ρ s = s := by
  let ρ : (Fin n → S) → (Fin n → S) := fun s => (Quotient.mk (MulAction.orbitRel Γ (Fin n → S)) s).out
  refine ⟨ρ, fun g s => congrArg Quotient.out (Quotient.sound ⟨g, rfl⟩), fun s => ?_⟩
  obtain ⟨g, hg⟩ := Quotient.exact (Quotient.out_eq (Quotient.mk (MulAction.orbitRel Γ (Fin n → S)) s))
  exact ⟨g⁻¹, by rw [show ρ s = g • s from hg.symm]; exact inv_smul_smul g s⟩

/-- A congruence between `d ∘ θ'` and `θ ∘ d` on tuples holds on chains. -/
theorem lin_sub_mem {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)}
    {θ' : (Fin (n + 2) → S) → C R Y (n + 2)} (N : Submodule R (C R Y (n + 1)))
    (hb : ∀ s, d R Y (n + 1) (θ' s) - linearCombination R θ (dS R s) ∈ N) (c : C R S (n + 2)) :
    d R Y (n + 1) (linearCombination R θ' c) - linearCombination R θ (d R S (n + 1) c) ∈ N := by
  let f : C R S (n + 2) →ₗ[R] C R Y (n + 1) :=
    d R Y (n + 1) ∘ₗ linearCombination R θ' - linearCombination R θ ∘ₗ d R S (n + 1)
  have : f c ∈ N := mem_of_single (P := Set.univ) f N (fun s _ => by simpa [f] using hb s) (by simp)
  exact this

/-- **The step.** -/
theorem IsLift.exists_next {n : ℕ} {θ : (Fin (n + 1) → S) → C R Y (n + 1)} (h : H.IsLift θ) :
    ∃ θ' : (Fin (n + 2) → S) → C R Y (n + 2), H.IsLift θ' ∧
      ∀ s, d R Y (n + 1) (θ' s) - linearCombination R θ (dS R s) ∈ H.loc R (n + 1) := by
  obtain ⟨ρ, h1, h2⟩ := exists_rep (Γ := Γ) (S := S) (n + 2)
  choose x hx hx' using fun s => h.exists_one s
  choose γ hγ using h2
  have key : ∀ s, ∃ y : C R Y (n + 2), (Adj s → y = single (H.q ∘ s) 1) ∧
      (¬ Adj s → y = tr R (γ s) (n + 2) (x (ρ s))) := fun s => by
    by_cases hs : Adj s
    · exact ⟨_, fun _ => rfl, fun h => (h hs).elim⟩
    · exact ⟨_, fun h => (hs h).elim, fun _ => rfl⟩
  choose θ' ha hn using key
  have hκ : ∀ s : Fin (n + 2) → S, H.κ ∘ H.q ∘ s = s := fun s => funext fun i => H.κ_q _
  have hadj : ∀ s, Adj s → θ' s ∈ H.loc R (n + 2) := fun s hs => by
    rw [ha s hs]; exact single_mem (Or.inl (hs.comp H.q)) 1
  have hb : ∀ s, d R Y (n + 1) (θ' s) - linearCombination R θ (dS R s) ∈ H.loc R (n + 1) := fun s => by
    by_cases hs : Adj s
    · refine Submodule.sub_mem _ (H.d_mem_loc (hadj s hs)) (h.adj_lin ?_)
      rw [← d_single]; exact d_mem_adj (single_mem hs 1)
    · have e : dS R s = tr R (γ s) (n + 1) (dS R (ρ s)) := by
        rw [tr, push_dS]; exact congrArg _ (hγ s).symm
      have := Submodule.sub_mem _ (H.tr_mem_loc (γ s) (hx' (ρ s))) (h.equi_lin (γ s) (dS R (ρ s)))
      rw [map_sub, tr, push_d] at this
      rw [hn s hs, e]
      convert this using 1
      abel
  refine ⟨θ', ⟨fun s => ?_, fun g s => ?_, hadj, fun s => ?_⟩, hb⟩
  · by_cases hs : Adj s
    · rw [ha s hs, push_single, hκ, sub_self]; exact Submodule.zero_mem _
    · have hc : ∀ c : C R Y (n + 2), push R H.κ (n + 2) (tr R (γ s) (n + 2) c) =
          tr R (γ s) (n + 2) (push R H.κ (n + 2) c) := fun c => by
        rw [tr, tr, push_push, push_push]
        exact congrArg (fun f => push R f (n + 2) c) (funext fun y => H.κ_smul _ y)
      have := push_mem_adj (γ s • · : S → S) (hx (ρ s))
      rw [map_sub, push_single] at this
      rw [hn s hs, hc]
      convert this using 3
      exact (hγ s).symm
  · by_cases hs : Adj s
    · exact Submodule.sub_mem _ (hadj _ ((adj_smul_iff s g).2 hs)) (H.tr_mem_loc g (hadj s hs))
    · have hs' : ¬ Adj (g • s) := fun h => hs ((adj_smul_iff s g).1 h)
      have hr : ¬ Adj (ρ s) := fun h => hs (by rw [← hγ s]; exact (adj_smul_iff _ _).2 h)
      have e : γ (g • s) = g * γ s := by
        have e1 : γ (g • s) • ρ s = (g * γ s) • ρ s := by
          rw [mul_smul, hγ s]; have := hγ (g • s); rwa [h1] at this
        have := H.eq_one_of_not_adj hr (g := (g * γ s)⁻¹ * γ (g • s)) (by
          rw [mul_smul, e1, inv_smul_smul])
        exact (inv_mul_eq_one.1 this).symm
      have : tr R (g * γ s) (n + 2) (x (ρ s)) = tr R g (n + 2) (tr R (γ s) (n + 2) (x (ρ s))) := by
        rw [tr, tr, tr, push_push]
        exact congrArg (fun f => push R f (n + 2) _) (funext fun y => mul_smul _ _ y)
      rw [hn _ hs', hn s hs, h1, e, this, sub_self]
      exact Submodule.zero_mem _
  · have := lin_sub_mem (H.loc R (n + 1)) hb (d R S (n + 2) (single s 1))
    rwa [d_d, map_zero, sub_zero, d_single] at this

/-- Lifts in two consecutive lengths. -/
theorem exists_isLift (H : Cusps Γ S Y) : ∀ n : ℕ, ∃ (θ : (Fin (n + 1) → S) → C R Y (n + 1))
    (θ' : (Fin (n + 2) → S) → C R Y (n + 2)), H.IsLift θ ∧ H.IsLift θ' ∧
      ∀ s, d R Y (n + 1) (θ' s) - linearCombination R θ (dS R s) ∈ H.loc R (n + 1)
  | 0 => by
    obtain ⟨θ', h, h'⟩ := (H.isLift_zero (R := R)).exists_next
    exact ⟨_, θ', H.isLift_zero, h, h'⟩
  | n + 1 => by
    obtain ⟨_, θ, _, h, _⟩ := exists_isLift H n
    obtain ⟨θ', h1, h2⟩ := h.exists_next
    exact ⟨θ, θ', h, h1, h2⟩

/-- **Cycles of cusp tuples lift.** A chain `z` of tuples of cusps whose boundary is zero up to `Γ` and
tuples with equal neighbours is, up to the latter, the image of a chain `x` of tuples of points, and
the boundary of `x` is zero up to `Γ`, equal neighbours and tuples in one horoball. -/
theorem exists_lift (H : Cusps Γ S Y) {n : ℕ} {z : C R S (n + 2)}
    (hz : d R S (n + 1) z ∈ trans R S Γ (n + 1) ⊔ CuspChains.adj R S (n + 1)) :
    ∃ x : C R Y (n + 2), push R H.κ (n + 2) x - z ∈ CuspChains.adj R S (n + 2) ∧
      d R Y (n + 1) x ∈ trans R Y Γ (n + 1) ⊔ H.loc R (n + 1) := by
  obtain ⟨θ, θ', h, h', hb⟩ := H.exists_isLift (R := R) n
  refine ⟨linearCombination R θ' z, h'.proj_lin z, ?_⟩
  have hl := lin_sub_mem _ hb z
  have h1 : trans R S Γ (n + 1) ⊔ CuspChains.adj R S (n + 1) ≤
      (trans R Y Γ (n + 1) ⊔ H.loc R (n + 1)).comap (linearCombination R θ) := by
    refine sup_le (trans_le_comap _ _ fun s g => ?_) fun c hc => Submodule.mem_sup_right (h.adj_lin hc)
    have := Submodule.add_mem_sup (tr_sub_mem g (θ s)) (h.equi g s)
    rw [linearCombination_single, linearCombination_single, one_smul, one_smul]
    convert this using 1
    abel
  have h2 : linearCombination R θ (d R S (n + 1) z) ∈ trans R Y Γ (n + 1) ⊔ H.loc R (n + 1) := h1 hz
  have := Submodule.add_mem _ ((le_sup_right : _ ≤ trans R Y Γ (n + 1) ⊔ H.loc R (n + 1)) hl) h2
  rwa [sub_add_cancel] at this

end Cusps

end MathlibExt.CuspChains
