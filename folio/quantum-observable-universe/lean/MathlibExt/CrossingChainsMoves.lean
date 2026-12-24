import MathlibExt.CrossingChainsSum
import Mathlib.GroupTheory.Congruence.Basic
import Mathlib.Algebra.FreeMonoid.Basic

/-!
# The volume chain depends on the braid only

Two words are `SameChain` if they move every colouring in the same way and their volume chains differ
by relations and boundaries, for every group with colours. This is a congruence for concatenation
(`sameCon`). It contains

* `same_cancel`: a crossing followed by its inverse, and the empty word;
* `same_far`: two crossings at distance at least two, in either order;
* `same_braid`: the two sides of the braid relation `σᵢ σᵢ₊₁ σᵢ = σᵢ₊₁ σᵢ σᵢ₊₁`.

So the class of the volume chain is a function on the braid group.

**Why the braid relation holds.** Let `a, b, e` be the colours of the three strands. Add the vertex
`e` to the chain of the crossing of `a` and `b`, once before and once after the strand `e` has
passed over both. The boundary of the difference is the sum of the six crossing chains of the two
sides (`d_J_K`). The two terms with a front vertex left out are zero up to the relations: one front
vertex does not move, and the other moves with the group.

The coefficients are in any commutative ring.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CrossingChains

open Finsupp MathlibExt.OrbitChains Colours

variable {R : Type} [CommRing R] {G : Type} [Group G] {X : Type} [MulAction G X] [Colours G X]

/-! ### The cone on a crossing chain -/

/-- The boundary of a cone. -/
theorem d_J {n : ℕ} (x : X) (c : C R X (n + 1)) :
    d R X (n + 1) (J R x c) = J R x (d R X n c) + (-1 : R) ^ (n + 1) • c := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb, smul_add]; abel
  | single s a =>
    have : (single s a : C R X (n + 1)) = a • single s 1 := by simp
    rw [this, map_smul, map_smul, map_smul, map_smul, J_single, d_single, d_single, dS_sn, smul_add,
      smul_comm a]

/-- The chain of a crossing is a difference of cones on the terms of its first strand. -/
theorem K_eq_J {k : ℕ} (U : G → Fin k → X) (g : G) (a b : X) :
    K R U g a b = J R b (A R U g a) - J R b (A R U (g * μ b) ((μ b : G)⁻¹ • a)) := by
  have e1 : g * μ b * μ ((μ b : G)⁻¹ • a) = g * μ a * μ b := by rw [μ_smul]; group
  rw [A, A, map_sub, map_sub, J_single, J_single, J_single, J_single, e1, K, cell, cell, cell, cell]
  abel

/-- The boundary of the cone on the difference of two crossing chains, before and after the strand
`e` has passed over the strands `a` and `b`. -/
theorem d_J_K {k : ℕ} (U : G → Fin (k + 1) → X) (g : G) (a b e : X) :
    d R X (k + 3) (J R e (K R U g a b -
        K R U (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b))) =
      ∑ j : Fin (k + 1), (-1 : R) ^ (j : ℕ) • J R e (K R (fun g => U g ∘ j.succAbove) g a b -
        K R (fun g => U g ∘ j.succAbove) (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b))
      + (-1 : R) ^ (k + 1) • ((K R U g a b + K R U (g * μ b) ((μ b : G)⁻¹ • a) e + K R U g b e)
        - (K R U (g * μ a) b e + K R U g a e
          + K R U (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b))) := by
  have e1 : ∀ x : X, g * μ x * μ e = g * μ e * μ ((μ e : G)⁻¹ • x) := fun x => by
    rw [μ_smul]; group
  have e2 : (μ e : G)⁻¹ • (μ b : G)⁻¹ • a = (μ ((μ e : G)⁻¹ • b) : G)⁻¹ • (μ e : G)⁻¹ • a := by
    rw [μ_smul, smul_smul, smul_smul]; congr 1; group
  rw [d_J, map_sub, d_K, d_K, K_eq_J U g b e, K_eq_J U (g * μ b) _ e, K_eq_J U g a e,
    K_eq_J U (g * μ a) b e, e1, e1, e2]
  simp only [map_add, map_sub, map_smul, map_sum, smul_sub, smul_add, Finset.sum_sub_distrib,
    pow_add (-1 : R) k]
  module

/-- The chain of a crossing moves with the group. -/
theorem J_K_smul_mem {k : ℕ} {U : G → Fin k → X} (hU : ∀ g h, U (g * h) = h⁻¹ • U g) (g : G)
    (a b e : X) : J R e (K R U g a b -
      K R U (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b)) ∈ rel R G X (k + 3) := by
  have he : (μ e : G)⁻¹ • e = e := by rw [inv_smul_eq_iff, μ_fix]
  have hcell : ∀ (h h' : G) (x y : X), h' = h * μ e →
      J R e (cell R (U h) x y) - J R e (cell R (U h') ((μ e : G)⁻¹ • x) ((μ e : G)⁻¹ • y))
        ∈ rel R G X (k + 3) := by
    rintro h _ x y rfl
    have : sn (sn (sn (U (h * μ e)) ((μ e : G)⁻¹ • x)) ((μ e : G)⁻¹ • y)) e
        = (μ e : G)⁻¹ • sn (sn (sn (U h) x) y) e := by
      rw [hU]
      funext j
      refine Fin.lastCases ?_ (fun j => ?_) j
      · simp [sn, he]
      · refine Fin.lastCases ?_ (fun j => ?_) j
        · simp [sn]
        · refine Fin.lastCases ?_ (fun j => ?_) j <;> simp [sn]
    rw [cell, cell, J_single, J_single, this, ← neg_sub]
    exact Submodule.neg_mem _ (smul_mem_rel _ _)
  have e2 : (μ ((μ e : G)⁻¹ • b) : G)⁻¹ • (μ e : G)⁻¹ • a = (μ e : G)⁻¹ • (μ b : G)⁻¹ • a := by
    rw [μ_smul, smul_smul, smul_smul]; congr 1; group
  have h1 := hcell g _ a b rfl
  have h2 := hcell (g * μ a) (g * μ e * μ ((μ e : G)⁻¹ • a)) a b (by rw [μ_smul]; group)
  have h3 := hcell (g * μ b) (g * μ e * μ ((μ e : G)⁻¹ • b)) ((μ b : G)⁻¹ • a) b
    (by rw [μ_smul]; group)
  have h4 := hcell (g * μ a * μ b) (g * μ e * μ ((μ e : G)⁻¹ • a) * μ ((μ e : G)⁻¹ • b))
    ((μ b : G)⁻¹ • a) b (by rw [μ_smul, μ_smul]; group)
  have := Submodule.add_mem _ (Submodule.sub_mem _ (Submodule.sub_mem _ h1 h2) h3) h4
  convert this using 1
  simp only [K, map_add, map_sub, e2]
  abel

/-- **The braid relation for crossing chains.** -/
theorem K_braid_mem (p r : X) (g : G) (a b e : X) :
    (K R (front (G := G) p r) g a b + K R (front (G := G) p r) (g * μ b) ((μ b : G)⁻¹ • a) e
        + K R (front (G := G) p r) g b e)
      - (K R (front (G := G) p r) (g * μ a) b e + K R (front (G := G) p r) g a e
        + K R (front (G := G) p r) (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b)) ∈ bd R G X 4 := by
  have h := d_J_K (R := R) (front (G := G) p r) g a b e
  have e0 : (fun g : G => front (G := G) p r g ∘ (0 : Fin 2).succAbove) = fun g => ![g⁻¹ • r] := by
    funext g j; fin_cases j; rfl
  have e1 : (fun g : G => front (G := G) p r g ∘ (1 : Fin 2).succAbove) = fun _ => ![p] := by
    funext g j; fin_cases j; rfl
  have m0 := J_K_smul_mem (R := R) (U := fun g : G => ![g⁻¹ • r])
    (fun g h => by funext j; fin_cases j; simp [mul_smul]) g a b e
  rw [Fin.sum_univ_two, e0, e1, K_of_const (U := fun _ : G => ![p]) (fun _ _ => rfl),
    K_of_const (U := fun _ : G => ![p]) (fun _ _ => rfl), sub_self,
    map_zero, smul_zero, add_zero, ← sub_eq_iff_eq_add'] at h
  have h1 := Submodule.sub_mem _ (d_mem_bd (G := G) (J R e (K R (front (G := G) p r) g a b -
    K R (front (G := G) p r) (g * μ e) ((μ e : G)⁻¹ • a) ((μ e : G)⁻¹ • b))))
    (Submodule.smul_mem _ ((-1 : R) ^ ((0 : Fin 2) : ℕ)) (rel_le_bd _ m0))
  rw [h] at h1
  simpa using h1

/-! ### Words with the same volume chain -/

variable (R) in
/-- Two words move every colouring in the same way, and their volume chains differ by relations and
boundaries. -/
def SameChain (w w' : Word) : Prop :=
  ∀ (G X : Type) [Group G] [MulAction G X] [Colours G X] (c : ℕ → X),
    actW G w c = actW G w' c ∧ ∀ p r : X, vol R G p r c w - vol R G p r c w' ∈ bd R G X 4

variable (R) in
/-- Being the same is a congruence for concatenation. -/
def sameCon : Con (FreeMonoid (ℕ × Bool)) where
  r w w' := SameChain R w.toList w'.toList
  iseqv :=
    { refl := fun w G X _ _ _ c => ⟨rfl, fun p r => by rw [sub_self]; exact Submodule.zero_mem _⟩
      symm := fun h G X _ _ _ c => ⟨(h G X c).1.symm, fun p r => by
        rw [← neg_sub]; exact Submodule.neg_mem _ ((h G X c).2 p r)⟩
      trans := fun h h' G X _ _ _ c => ⟨(h G X c).1.trans (h' G X c).1, fun p r => by
        have := Submodule.add_mem _ ((h G X c).2 p r) ((h' G X c).2 p r)
        rwa [sub_add_sub_cancel] at this⟩ }
  mul' := fun {w x y z} h h' G X _ _ _ c => by
    rw [FreeMonoid.toList_mul, FreeMonoid.toList_mul]
    refine ⟨by rw [actW_append, actW_append, (h G X c).1, (h' G X _).1], fun p r => ?_⟩
    have := Submodule.add_mem _ ((h G X c).2 p r) ((h' G X (actW G x.toList c)).2 p r)
    rw [vol, vol, Z_append, Z_append, (h G X c).1]
    convert this using 1
    simp only [vol]; abel

theorem same_append {w w' v v' : Word} (h : SameChain R w w') (h' : SameChain R v v') :
    SameChain R (w ++ v) (w' ++ v') := (sameCon R).mul h h'

/-- A crossing followed by its inverse. -/
theorem same_cancel (i : ℕ) (b : Bool) : SameChain R [(i, b), (i, !b)] [] := by
  intro G X _ _ _ c
  constructor
  · funext k
    cases b <;> simp only [actW, act, Bool.not_true, Bool.not_false] <;>
      · by_cases h1 : k = i
        · subst h1; simp
        · by_cases h2 : k = i + 1
          · subst h2; simp
          · simp [h1, h2]
  · intro p r
    have : vol R G p r c [(i, b), (i, !b)] - vol R G p r c [] = 0 := by
      cases b <;> simp [vol, Z, Kl, P_act, act]
    rw [this]; exact Submodule.zero_mem _

/-- Two crossings at distance at least two. -/
theorem same_far {i j : ℕ} (hij : i + 2 ≤ j) (b b' : Bool) :
    SameChain R [(i, b), (j, b')] [(j, b'), (i, b)] := by
  intro G X _ _ _ c
  constructor
  · funext k
    simp only [actW, act]
    by_cases h1 : k = i
    · subst h1; simp [show k ≠ j by omega, show k ≠ j + 1 by omega, show k + 1 ≠ j by omega]
    · by_cases h2 : k = i + 1
      · subst h2
        simp [show i + 1 ≠ j by omega, show i ≠ j by omega, show i ≠ j + 1 by omega]
      · by_cases h3 : k = j
        · subst h3
          simp [h1, h2, show k + 1 ≠ i by omega]
        · by_cases h4 : k = j + 1
          · subst h4
            simp [show j ≠ i by omega, show j ≠ i + 1 by omega, show j + 1 ≠ i by omega]
          · simp [h1, h2, h3, h4]
  · intro p r
    have a1 : ∀ k, k ≠ i → k ≠ i + 1 → act G (i, b) c k = c k := fun k h h' =>
      act_of_ne _ _ h h'
    have a2 : ∀ k, k ≠ j → k ≠ j + 1 → act G (j, b') c k = c k := fun k h h' =>
      act_of_ne _ _ h h'
    have : vol R G p r c [(i, b), (j, b')] - vol R G p r c [(j, b'), (i, b)] = 0 := by
      simp only [vol, Z, Kl, P_act _ _ (show j ≠ (i, b).1 + 1 by simp; omega),
        P_act _ _ (show i ≠ (j, b').1 + 1 by simp; omega), a1 j (by omega) (by omega),
        a1 (j + 1) (by omega) (by omega), a2 i (by omega) (by omega),
        a2 (i + 1) (by omega) (by omega)]
      abel
    rw [this]; exact Submodule.zero_mem _

/-- The braid relation. -/
theorem same_braid (i : ℕ) :
    SameChain R [(i, true), (i + 1, true), (i, true)] [(i + 1, true), (i, true), (i + 1, true)] := by
  intro G X _ _ _ c
  have n1 : ∀ k : ℕ, (k + 1 + 1 = k) = False := fun k => eq_false (by omega)
  have n2 : ∀ k : ℕ, (k = k + 1 + 1) = False := fun k => eq_false (by omega)
  have n3 : ∀ k : ℕ, (k + 1 = k) = False := fun k => eq_false (by omega)
  have n4 : ∀ k : ℕ, (k = k + 1) = False := fun k => eq_false (by omega)
  constructor
  · funext k
    simp only [actW, act, if_true, n1, n2, n3, n4, if_false]
    by_cases h1 : k = i
    · subst h1; simp only [if_true, n2, n4, if_false]
    · by_cases h2 : k = i + 1
      · subst h2; simp only [if_true, n3, n4, if_false]
      · by_cases h3 : k = i + 1 + 1
        · subst h3
          simp only [if_true, n1, n3, if_false, μ_smul, smul_smul]
          congr 1; group
        · simp only [h1, h2, h3, if_false]
  · intro p r
    have h := K_braid_mem (R := R) p r (P G c i) (c i) (c (i + 1)) (c (i + 1 + 1))
    have q1 : ∀ c : ℕ → X, P G (act G (i, true) c) i = P G c i := fun c =>
      P_act _ c (show i ≠ i + 1 by omega)
    have q2 : ∀ c : ℕ → X, P G (act G (i + 1, true) c) i = P G c i := fun c =>
      P_act _ c (show i ≠ i + 1 + 1 by omega)
    convert h using 1
    simp only [vol, Z, Kl, if_true, P, q1, q2]
    simp only [act, if_true, n1, n2, n3, n4, if_false]
    abel

end MathlibExt.CrossingChains
