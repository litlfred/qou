import MathlibExt.ConeSubdivisionChains
import Mathlib.GroupTheory.GroupAction.Defs

/-!
# Tuples of points as chains of tuples of distinct points

Let a group `Γ` act freely on a set `Y`, and let `A` be an invariant subset. Suppose that every point `y` of `Y` has infinitely many points of `A`
near it. Then there is an equivariant chain map from the tuples of points of `Y` to the tuples of distinct points of `A`, which is the identity on
the tuples of distinct points of `A`, and which only uses points near the entries of the tuple. It is a sequence of cones with new points.

So a cocycle that is only defined on tuples of distinct points of `A` extends to all tuples of points of `Y`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FreshCone

open Finsupp MathlibExt.ConeSubdivisionChains

theorem mem_mapDomain {X X' : Type*} {f : X → X'} {y : X →₀ ℤ} {w : X'} (h : w ∈ (mapDomain f y).support) : ∃ x ∈ y.support, f x = w := by
  by_contra hc
  push_neg at hc
  refine Finsupp.mem_support_iff.1 h ?_
  rw [mapDomain, Finsupp.sum, Finsupp.finset_sum_apply]
  exact Finset.sum_eq_zero fun x hx => Finsupp.single_eq_of_ne (hc x hx).symm

variable {Γ Y A : Type*} [Group Γ] [MulAction Γ Y] [MulAction Γ A]

/-- The chain is a cycle; in degree `0`, its coefficients have the sum `0`. -/
def IsCycle : ∀ n : ℕ, Ch ℤ A n → Prop
  | 0, y => aug y = 0
  | m + 1, y => bd m y = 0

theorem bd_cone_of_isCycle (b : A) {n : ℕ} {y : Ch ℤ A n} (h : IsCycle n y) : bd n (cone b n y) = y := by
  cases n with
  | zero => rw [bd_cone_zero, show aug y = 0 from h, zero_smul, sub_zero]
  | succ m => rw [bd_cone, show bd m y = 0 from h, map_zero, sub_zero]

/-- The action on chains. -/
def act (g : Γ) (n : ℕ) : Ch ℤ A n →ₗ[ℤ] Ch ℤ A n := lmapDomain ℤ ℤ fun w => g • w

theorem act_single (g : Γ) {n : ℕ} (w : Fin (n + 1) → A) : act g n (single w (1 : ℤ)) = single (g • w) 1 := by
  rw [act, lmapDomain_apply, mapDomain_single]

theorem act_cone (g : Γ) (b : A) {n : ℕ} (y : Ch ℤ A n) : act g (n + 1) (cone b n y) = cone (g • b) n (act g n y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single w c =>
    rw [← smul_single_one, map_smul, map_smul, map_smul, map_smul, cone_single, act_single, act_single, cone_single]
    congr 2
    funext i
    refine Fin.cases rfl (fun j => rfl) i

/-- The linear extension of a function from tuples to chains. -/
def ext {n : ℕ} (θ : (Fin (n + 1) → Y) → Ch ℤ A n) : Ch ℤ Y n →ₗ[ℤ] Ch ℤ A n := linearCombination ℤ θ

theorem ext_bd {n : ℕ} (θ : (Fin (n + 1) → Y) → Ch ℤ A n) (u : Fin (n + 2) → Y) :
    ext θ (bd n (single u 1)) = ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • θ (u ∘ j.succAbove) := by
  rw [bd_single, map_sum]
  exact Finset.sum_congr rfl fun j _ => by rw [map_smul, ext, linearCombination_single, one_smul]

/-- The conditions on one degree of the chain map. -/
structure Good (e : A → Y) (O : Y → Set A) (Γ : Type*) [Group Γ] [MulAction Γ Y] [MulAction Γ A] (n : ℕ) (θ : (Fin (n + 1) → Y) → Ch ℤ A n) : Prop where
  id : ∀ a : Fin (n + 1) → A, Function.Injective a → θ (e ∘ a) = single a 1
  near : ∀ u, ∀ a ∈ (θ u).support, Function.Injective a ∧ ∀ i, ∃ j, a i ∈ O (u j)
  smul : ∀ (g : Γ) u, θ (g • u) = act g n (θ u)
  cycle : ∀ u : Fin (n + 2) → Y, IsCycle n (ext θ (bd n (single u 1)))

variable {e : A → Y} {O : Y → Set A}

/-- An equivariant choice of a point near the first entry of a tuple, outside a finite set. -/
theorem exists_fresh (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) (hO : ∀ y, (O y).Infinite) (hOg : ∀ (g : Γ) y a, a ∈ O y → g • a ∈ O (g • y))
    {n : ℕ} {B : (Fin (n + 1) → Y) → Set A} (hB : ∀ u, (B u).Finite) (hBg : ∀ (g : Γ) u a, a ∈ B (g • u) → g⁻¹ • a ∈ B u) :
    ∃ z : (Fin (n + 1) → Y) → A, (∀ u, z u ∈ O (u 0) ∧ z u ∉ B u) ∧ ∀ (g : Γ) u, z (g • u) = g • z u := by
  let X := Fin (n + 1) → Y
  let Q := MulAction.orbitRel.Quotient Γ X
  let s : Q → X := Quotient.out
  have hs : ∀ p : X, ∃ g : Γ, g • s (Quotient.mk _ p) = p := fun p => by
    have : MulAction.orbitRel Γ X (s (Quotient.mk _ p)) p := Quotient.exact (Quotient.out_eq _)
    exact MulAction.mem_orbit_symm.1 (MulAction.orbitRel_apply.1 this)
  choose γ hγ using hs
  have hz : ∀ q : Q, ∃ a ∈ O (s q 0), a ∉ B (s q) := fun q => (hO _).exists_notMem_finite (hB _)
  choose z h1 h2 using hz
  refine ⟨fun u => γ u • z (Quotient.mk _ u), fun u => ⟨?_, fun h => ?_⟩, fun g u => ?_⟩
  · have := hOg (γ u) _ _ (h1 (Quotient.mk _ u))
    rwa [← Pi.smul_apply, hγ] at this
  · rw [← hγ u] at h
    have h3 := hBg _ _ _ h
    have h4 : (Quotient.mk _ (γ u • s (Quotient.mk _ u)) : Q) = Quotient.mk _ u := by rw [hγ]
    simp only [hγ, inv_smul_smul] at h3
    exact h2 _ h3
  · have h4 : (Quotient.mk _ (g • u) : Q) = Quotient.mk _ u := Quotient.sound (MulAction.orbitRel_apply.2 ⟨g, rfl⟩ : MulAction.orbitRel Γ X (g • u) u)
    show γ (g • u) • z (Quotient.mk _ (g • u)) = g • γ u • z (Quotient.mk _ u)
    have h5 := hγ (g • u)
    rw [h4] at h5 ⊢
    have h6 : γ (g • u) = g * γ u := by
      have h7 : (g * γ u)⁻¹ • γ (g • u) • s (Quotient.mk _ u) = s (Quotient.mk _ u) := by rw [h5, inv_smul_eq_iff, mul_smul, hγ]
      have h8 := hfree ((g * γ u)⁻¹ * γ (g • u)) (s (Quotient.mk _ u) 0) (by rw [mul_smul]; exact congrFun h7 0)
      exact (inv_mul_eq_one.1 h8).symm
    rw [h6, mul_smul]

/-- One step: a cone with a new point. -/
theorem exists_next (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) (he : Function.Injective e) (heg : ∀ (g : Γ) a, e (g • a) = g • e a)
    (hO : ∀ y, (O y).Infinite) (hOg : ∀ (g : Γ) y a, a ∈ O y → g • a ∈ O (g • y)) (hOe : ∀ a, a ∈ O (e a)) {n : ℕ} {θ : (Fin (n + 1) → Y) → Ch ℤ A n}
    (h : Good e O Γ n θ) : ∃ θ' : (Fin (n + 2) → Y) → Ch ℤ A (n + 1), Good e O Γ (n + 1) θ' ∧ ∀ u, bd n (θ' u) = ext θ (bd n (single u 1)) := by
  let D : (Fin (n + 2) → Y) → Ch ℤ A n := fun u => ext θ (bd n (single u 1))
  have hDs : ∀ u, ∀ a ∈ (D u).support, Function.Injective a ∧ ∀ i, ∃ j, a i ∈ O (u j) := fun u a ha => by
    by_contra hc
    refine Finsupp.mem_support_iff.1 ha ?_
    show ext θ (bd n (single u 1)) a = 0
    rw [ext_bd, Finsupp.finset_sum_apply]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [Finsupp.smul_apply]
    by_contra h0
    obtain ⟨h1, h2⟩ := h.near _ a (Finsupp.mem_support_iff.2 fun h3 => h0 (by rw [h3, smul_zero]))
    exact hc ⟨h1, fun i => (h2 i).imp' j.succAbove fun _ hk => hk⟩
  have hDg : ∀ (g : Γ) u, D (g • u) = act g n (D u) := fun g u => by
    show ext θ _ = act g n (ext θ _)
    rw [ext_bd, ext_bd, map_sum]
    exact Finset.sum_congr rfl fun j _ => by rw [map_smul, ← h.smul]; rfl
  obtain ⟨z, hz, hzg⟩ := exists_fresh (O := O) hfree hO hOg (B := fun u => ⋃ a ∈ (D u).support, Set.range a)
    (fun u => (D u).support.finite_toSet.biUnion fun a _ => Set.finite_range a) (fun g u a ha => by
      simp only [Set.mem_iUnion] at ha ⊢
      obtain ⟨w, hw, i, rfl⟩ := ha
      rw [hDg, act, lmapDomain_apply] at hw
      obtain ⟨w', hw', rfl⟩ := mem_mapDomain hw
      exact ⟨w', hw', i, (inv_smul_smul g (w' i)).symm⟩)
  have hex : ∀ u : Fin (n + 2) → Y, ∃ y : Ch ℤ A (n + 1), (∀ a, Function.Injective a → e ∘ a = u → y = single a 1) ∧
      ((¬∃ a, Function.Injective a ∧ e ∘ a = u) → y = cone (z u) n (D u)) := fun u => by
    by_cases hu : ∃ a, Function.Injective a ∧ e ∘ a = u
    · obtain ⟨a, ha, hau⟩ := hu
      refine ⟨single a 1, fun b _ hb => ?_, fun hn => absurd ⟨a, ha, hau⟩ hn⟩
      rw [show b = a from funext fun i => he (congrFun (hb.trans hau.symm) i)]
    · exact ⟨_, fun a ha hau => absurd ⟨a, ha, hau⟩ hu, fun _ => rfl⟩
  choose θ' h1 h2 using hex
  have hb : ∀ u, bd n (θ' u) = D u := fun u => by
    by_cases hu : ∃ a, Function.Injective a ∧ e ∘ a = u
    · obtain ⟨a, ha, rfl⟩ := hu
      rw [h1 _ a ha rfl]
      show _ = ext θ _
      rw [ext_bd, bd_single]
      exact Finset.sum_congr rfl fun j _ => by rw [← h.id _ (ha.comp Fin.succAbove_right_injective)]; rfl
    · rw [h2 u hu]; exact bd_cone_of_isCycle _ (h.cycle u)
  refine ⟨θ', ⟨fun a ha => h1 _ a ha rfl, fun u a ha => ?_, fun g u => ?_, fun u => ?_⟩, hb⟩
  · by_cases hu : ∃ a, Function.Injective a ∧ e ∘ a = u
    · obtain ⟨b, hb', rfl⟩ := hu
      rw [h1 _ b hb' rfl] at ha
      rw [Finset.mem_singleton.1 (Finsupp.support_single_subset ha)]
      exact ⟨hb', fun i => ⟨i, hOe _⟩⟩
    · rw [h2 u hu, cone, lmapDomain_apply] at ha
      obtain ⟨w, hw, rfl⟩ := mem_mapDomain ha
      obtain ⟨h3, h4⟩ := hDs u w hw
      refine ⟨Fin.cons_injective_iff.2 ⟨fun ⟨i, hi⟩ => (hz u).2 ?_, h3⟩, fun i => ?_⟩
      · simp only [Set.mem_iUnion]; exact ⟨w, hw, i, hi⟩
      · refine Fin.cases ⟨0, (hz u).1⟩ (fun i => h4 i) i
  · by_cases hu : ∃ a, Function.Injective a ∧ e ∘ a = u
    · obtain ⟨a, ha, rfl⟩ := hu
      rw [h1 _ a ha rfl, act_single]
      exact h1 _ _ (fun i j hij => ha (smul_left_cancel g hij)) (funext fun i => heg g (a i))
    · have hu' : ¬∃ a, Function.Injective a ∧ e ∘ a = g • u := fun ⟨a, ha, hau⟩ => hu ⟨g⁻¹ • a, fun i j hij => ha (smul_left_cancel g⁻¹ hij),
        funext fun i => by
          show e (g⁻¹ • a i) = u i
          rw [heg, inv_smul_eq_iff]; exact congrFun hau i⟩
      rw [h2 _ hu', h2 _ hu, act_cone, hDg, hzg]
  · show bd n (ext θ' (bd (n + 1) (single u 1))) = 0
    have e1 : ∀ y : Ch ℤ Y (n + 1), bd n (ext θ' y) = ext θ (bd n y) := fun y => by
      have : (bd n).comp (ext θ') = (ext θ).comp (bd n) := Finsupp.lhom_ext' fun w => LinearMap.ext_ring (by
        show bd n (linearCombination ℤ θ' (single w 1)) = _
        rw [linearCombination_single, one_smul]; exact hb w)
      exact LinearMap.congr_fun this y
    rw [e1, bd_bd, map_zero]

/-- **The chain map to the tuples of distinct points.** -/
theorem exists_chainMap (hfree : ∀ (g : Γ) (y : Y), g • y = y → g = 1) (he : Function.Injective e) (heg : ∀ (g : Γ) a, e (g • a) = g • e a)
    (hO : ∀ y, (O y).Infinite) (hOg : ∀ (g : Γ) y a, a ∈ O y → g • a ∈ O (g • y)) (hOe : ∀ a, a ∈ O (e a)) :
    ∃ θ : ∀ n, (Fin (n + 1) → Y) → Ch ℤ A n, (∀ n, Good e O Γ n (θ n)) ∧
      ∀ n u, bd n (θ (n + 1) u) = ∑ j : Fin (n + 2), ((-1 : ℤ) ^ (j : ℕ)) • θ n (u ∘ j.succAbove) := by
  have h0 : ∃ θ : (Fin 1 → Y) → Ch ℤ A 0, Good e O Γ 0 θ := by
    obtain ⟨z, hz, hzg⟩ := exists_fresh (O := O) hfree hO hOg (n := 0) (B := fun _ => ∅) (fun _ => Set.finite_empty) fun _ _ _ h => h.elim
    have hex : ∀ u : Fin 1 → Y, ∃ a : Fin 1 → A, (∀ b, e ∘ b = u → a = b) ∧ ((¬∃ b, e ∘ b = u) → a = fun _ => z u) := fun u => by
      by_cases hu : ∃ b, e ∘ b = u
      · obtain ⟨b, hb⟩ := hu
        exact ⟨b, fun c hc => funext fun i => he (congrFun (hb.trans hc.symm) i), fun hn => absurd ⟨b, hb⟩ hn⟩
      · exact ⟨_, fun b hb => absurd ⟨b, hb⟩ hu, fun _ => rfl⟩
    choose a h1 h2 using hex
    refine ⟨fun u => single (a u) 1, fun b _ => by rw [h1 _ b rfl], fun u w hw => ?_, fun g u => ?_, fun u => ?_⟩
    · rw [Finset.mem_singleton.1 (Finsupp.support_single_subset hw)]
      refine ⟨fun i j _ => (Fin.fin_one_eq_zero i).trans (Fin.fin_one_eq_zero j).symm, fun i => ⟨i, ?_⟩⟩
      by_cases hu : ∃ b, e ∘ b = u
      · obtain ⟨b, rfl⟩ := hu
        rw [h1 _ b rfl]; exact hOe _
      · rw [h2 u hu, Fin.fin_one_eq_zero i]; exact (hz u).1
    · rw [act_single]
      congr 1
      by_cases hu : ∃ b, e ∘ b = u
      · obtain ⟨b, rfl⟩ := hu
        rw [h1 _ b rfl]; exact h1 _ _ (funext fun i => heg g (b i))
      · have hu' : ¬∃ b, e ∘ b = g • u := fun ⟨b, hb⟩ => hu ⟨g⁻¹ • b, funext fun i => by
          show e (g⁻¹ • b i) = u i
          rw [heg, inv_smul_eq_iff]; exact congrFun hb i⟩
        rw [h2 _ hu', h2 _ hu, hzg]; rfl
    · show aug (ext _ (bd 0 (single u 1))) = 0
      rw [ext_bd, Fin.sum_univ_two, map_add, map_smul, map_smul]
      simp [aug]
  obtain ⟨θ₀, h0⟩ := h0
  have step : ∀ n (t : {θ : (Fin (n + 1) → Y) → Ch ℤ A n // Good e O Γ n θ}), ∃ t' : {θ : (Fin (n + 2) → Y) → Ch ℤ A (n + 1) // Good e O Γ (n + 1) θ},
      ∀ u, bd n (t'.1 u) = ext t.1 (bd n (single u 1)) := fun n t => by
    obtain ⟨θ', h1, h2⟩ := exists_next hfree he heg hO hOg hOe t.2
    exact ⟨⟨θ', h1⟩, h2⟩
  choose nxt hn using step
  let s : ∀ n, {θ : (Fin (n + 1) → Y) → Ch ℤ A n // Good e O Γ n θ} := fun n => Nat.rec ⟨θ₀, h0⟩ (fun n t => nxt n t) n
  exact ⟨fun n => (s n).1, fun n => (s n).2, fun n u => (hn n (s n) u).trans (ext_bd _ _)⟩

end MathlibExt.FreshCone
