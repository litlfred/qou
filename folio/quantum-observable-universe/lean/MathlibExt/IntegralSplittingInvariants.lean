/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.IntegralSplitting
import Mathlib.LinearAlgebra.Trace
import Mathlib.GroupTheory.GroupAction.Basic

set_option autoImplicit false

/-!
# Invariants, permutation modules and characters for a group that splits over the integers

Let `S` be an `IntegralSplitting` of `G` and `R` a commutative ring in which the order of `G` is a unit. Write `n_r(H)` for the rank of the
lattice of integer vectors of `W_r` that are fixed by a subgroup `H`; it is the mean of `χ_r` on `H` (`card_mul_rank`).

* `fixed_equiv`: `E^H` is the direct sum of the modules `M_r ^ n_r(H)`.
* `span_translates`: if `n_r(H) ≠ 0` whenever `M_r ≠ 0`, the translates of `E^H` span `E`.
* `mult_model`: the modules `M_r` do not depend on the decomposition.
* `mult_functions`: for the functions on a transitive `G`-set with the stabiliser `H`, `M_r` is free of rank `n_r(H)`.
* `trace_eq`: if the modules `M_r` are free of finite rank `m_r`, the character of `E` is `∑ m_r χ_r`.
-/

namespace MathlibExt.IntegralSplitting

variable {G : Type*} [Group G] [Fintype G] {ι : Type*} [Fintype ι] [DecidableEq ι] (S : IntegralSplitting G ι)
variable {R : Type*} [CommRing R] {E : Type*} [AddCommGroup E] [Module R E] (ρ : Representation R G E) (H : Subgroup G)

theorem mem_fixed_iff (u : R) (hu : u * Fintype.card G = 1) (x : ∀ r, Fin (S.d r) → S.Mult ρ r) :
    S.decomposition ρ u hu x ∈ fixed ρ H ↔ ∀ r, x r ∈ S.fixedTuple R H r (S.Mult ρ r) := by
  constructor
  · intro h r g hg k
    have h1 := (S.decomposition_equivariant ρ u hu g x).trans (h g hg)
    exact congrFun (congrFun ((S.decomposition ρ u hu).injective h1) r) k
  · intro h g hg
    rw [← S.decomposition_equivariant ρ u hu g x]
    congr 1
    exact funext fun r => funext fun k => h r g hg k

/-- **The invariants of a subgroup**: `E^H` is the direct sum of `n_r(H)` copies of each `M_r`. -/
theorem fixed_equiv (u : R) (hu : u * Fintype.card G = 1) :
    Nonempty (fixed ρ H ≃ₗ[R] ∀ r, Fin (Module.finrank ℤ (S.fixedInt H r)) → S.Mult ρ r) := by
  haveI : Finite H := inferInstance
  haveI := Fintype.ofFinite H
  obtain ⟨m, hm⟩ : Fintype.card H ∣ Fintype.card G := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]; exact H.card_subgroup_dvd_card
  have hw : (u * m) * Fintype.card H = 1 := by rw [← hu, hm]; push_cast; ring
  have e := fun r => (S.fixedTuple_equiv H (u * m) hw r (S.Mult ρ r)).some
  let f : fixed ρ H ≃ₗ[R] ∀ r, S.fixedTuple R H r (S.Mult ρ r) :=
    { toFun := fun a r => ⟨(S.decomposition ρ u hu).symm a r,
        (S.mem_fixed_iff ρ H u hu _).1 (by rw [LinearEquiv.apply_symm_apply]; exact a.2) r⟩
      map_add' := fun a b => funext fun r => Subtype.ext (congrFun (map_add (S.decomposition ρ u hu).symm (a : E) b) r)
      map_smul' := fun c a => funext fun r => Subtype.ext (congrFun (map_smul (S.decomposition ρ u hu).symm c (a : E)) r)
      invFun := fun y => ⟨S.decomposition ρ u hu fun r => y r, (S.mem_fixed_iff ρ H u hu _).2 fun r => (y r).2⟩
      left_inv := fun a => Subtype.ext ((S.decomposition ρ u hu).apply_symm_apply a)
      right_inv := fun y => funext fun r => Subtype.ext (congrFun ((S.decomposition ρ u hu).symm_apply_apply fun r => (y r).1) r) }
  exact ⟨f.trans (LinearEquiv.piCongrRight e)⟩

/-- **One quotient suffices up to translation**: if `n_r(H) ≠ 0` for all `r` with `M_r ≠ 0`, then `E` is spanned by the translates of
`E^H`. -/
theorem span_translates (u : R) (hu : u * Fintype.card G = 1) (h : ∀ r, S.Mult ρ r ≠ ⊥ → S.fixedInt H r ≠ ⊥) :
    Submodule.span R {a : E | ∃ g : G, ∃ b ∈ fixed ρ H, ρ g b = a} = ⊤ := by
  haveI := Fintype.ofFinite H
  obtain ⟨m, hm⟩ : Fintype.card H ∣ Fintype.card G := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]; exact H.card_subgroup_dvd_card
  have hw : (u * m) * Fintype.card H = 1 := by rw [← hu, hm]; push_cast; ring
  refine (Submodule.eq_top_iff').2 fun a => ?_
  rw [← S.sum_elem ρ u hu a]
  refine Submodule.sum_mem _ fun r _ => Submodule.sum_mem _ fun i _ => ?_
  have ht := S.elem_mem ρ u r i a
  set t : Fin (S.d r) → E := fun k => S.elem ρ u r k i a with htdef
  change t i ∈ _
  by_cases h0 : S.Mult ρ r = ⊥
  · rw [h0, Submodule.mem_bot] at ht
    rw [ht]; exact Submodule.zero_mem _
  obtain ⟨U, V, -, h2, h3⟩ := S.exists_factorisation H r
  have hn : 0 < Module.finrank ℤ (S.fixedInt H r) := by
    rw [Nat.pos_iff_ne_zero]
    exact fun h4 => h r h0 (Submodule.finrank_eq_zero.1 h4)
  let l : Fin (Module.finrank ℤ (S.fixedInt H r)) := ⟨0, hn⟩
  -- the invariant element
  let f : E := ∑ k, (U k l : R) • t k
  have hf : f ∈ fixed ρ H := fun g hg => by
    change ρ g (∑ k, (U k l : R) • t k) = ∑ k, (U k l : R) • t k
    simp only [map_sum, map_smul, ht g _, Finset.smul_sum, smul_smul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [← Finset.sum_smul, ← h3 g hg k l]
    push_cast
    exact congrArg (· • t k) (Finset.sum_congr rfl fun _ _ => mul_comm _ _)
  have he : ∀ j, S.elem ρ u r i j f = (U j l : R) • t i := fun j => by
    change S.elem ρ u r i j (∑ k, (U k l : R) • t k) = _
    simp only [map_sum, map_smul, S.elem_mult ρ u hu r r i j ht]
    rw [Finset.sum_eq_single j, Finset.sum_eq_single i, if_pos rfl, one_smul]
    · intro k _ hk; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
    · simp
    · intro k _ hk
      rw [Finset.sum_eq_zero, smul_zero]
      intro k' _; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
    · simp
  have h5 : t i = ∑ j, (u * m * V l j) • S.elem ρ u r i j f := by
    simp only [he, smul_smul]
    rw [← Finset.sum_smul]
    have h6 : ∑ j, u * m * (V l j : R) * U j l = u * m * ((∑ j, V l j * U j l : ℤ) : R) := by
      push_cast; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
    rw [h6, h2, if_pos rfl]
    push_cast
    rw [hw, one_smul]
  rw [h5]
  refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ ?_
  rw [S.elem_apply]
  exact Submodule.sum_mem _ fun g _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨g, f, hf, rfl⟩)

/-- **The modules `M_r` are unique**: in every equivariant decomposition `E ≃ ⨁ W_r ⊗ N_r` the module `N_r` is isomorphic to `M_r`. -/
theorem mult_model (u : R) (hu : u * Fintype.card G = 1) {N : ι → Type*} [∀ r, AddCommGroup (N r)] [∀ r, Module R (N r)]
    (Ψ : (∀ r, Fin (S.d r) → N r) ≃ₗ[R] E) (hΨ : ∀ h x, Ψ (fun r k => ∑ i, (S.c r h k i : R) • x r i) =
        ρ h (Ψ x)) (s : ι) (hs : 0 < S.d s) :
    Nonempty (N s ≃ₗ[R] S.Mult ρ s) := by
  have hsingle : ∀ (g : G) (r : ι) (i : Fin (S.d r)) (n : N r), ρ g (Ψ (Pi.single r (Pi.single i n))) =
      ∑ k, (S.c r g k i : R) • Ψ (Pi.single r (Pi.single k n)) := fun g r i n => by
    rw [← hΨ]
    simp only [← map_smul, ← map_sum]
    congr 1
    funext r' k'
    by_cases h : r' = r
    · subst h
      simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_eq_same]
      rw [Finset.sum_eq_single i, Finset.sum_eq_single k', Pi.single_eq_same, Pi.single_eq_same]
      · intro k _ hk; rw [Pi.single_eq_of_ne (Ne.symm hk), smul_zero]
      · simp
      · intro k _ hk; rw [Pi.single_eq_of_ne hk, smul_zero]
      · simp
    · simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_eq_of_ne h, Pi.zero_apply, smul_zero, Finset.sum_const_zero]
  let φ : ∀ r, N r →ₗ[R] S.Mult ρ r := fun r =>
    { toFun := fun n => ⟨fun k => Ψ (Pi.single r (Pi.single k n)), fun g i => hsingle g r i n⟩
      map_add' := fun a b => Subtype.ext <| funext fun k => by
        change Ψ _ = Ψ _ + Ψ _
        rw [← map_add, Pi.single_add, Pi.single_add]
      map_smul' := fun c a => Subtype.ext <| funext fun k => by
        change Ψ _ = c • Ψ _
        rw [← map_smul, ← Pi.single_smul, ← Pi.single_smul] }
  have hx : ∀ x, Ψ x = ∑ r, ∑ i, ((φ r (x r i) : S.Mult ρ r) : Fin (S.d r) → E) i := fun x => by
    change _ = ∑ r, ∑ i, Ψ (Pi.single r (Pi.single i (x r i)))
    simp only [← map_sum]
    congr 1
    funext r' k'
    rw [Finset.sum_apply, Finset.sum_apply, Finset.sum_eq_single r']
    · rw [Finset.sum_apply, Finset.sum_apply, Finset.sum_eq_single k', Pi.single_eq_same, Pi.single_eq_same]
      · intro k _ hk; rw [Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hk)]
      · simp
    · intro r _ hr
      simp only [Finset.sum_apply, Pi.single_eq_of_ne (Ne.symm hr), Pi.zero_apply, Finset.sum_const_zero]
    · simp
  refine ⟨LinearEquiv.ofBijective (φ s) ⟨fun a b h => ?_, fun v => ?_⟩⟩
  · have h1 : Ψ (Pi.single s (Pi.single ⟨0, hs⟩ a)) = Ψ (Pi.single s (Pi.single ⟨0, hs⟩ b)) :=
      congrFun (congrArg Subtype.val h) ⟨0, hs⟩
    have h2 := congrFun (congrFun (Ψ.injective h1) s) ⟨0, hs⟩
    simpa using h2
  · let k₀ : Fin (S.d s) := ⟨0, hs⟩
    let x := Ψ.symm ((v : Fin (S.d s) → E) k₀)
    refine ⟨x s k₀, Subtype.ext <| funext fun k => ?_⟩
    have h1 : S.elem ρ u s k k₀ ((v : Fin (S.d s) → E) k₀) = (v : Fin (S.d s) → E) k := by
      rw [S.elem_mult ρ u hu s s k k₀ v.2 k₀, Finset.sum_eq_single k, if_pos rfl, one_smul]
      · intro k' _ hk; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
      · simp
    rw [← h1, ← Ψ.apply_symm_apply ((v : Fin (S.d s) → E) k₀)]
    change _ = S.elem ρ u s k k₀ (Ψ x)
    rw [hx]
    simp only [map_sum]
    rw [Finset.sum_eq_single s, Finset.sum_eq_single k₀, S.elem_mult ρ u hu s s k k₀ (φ s (x s k₀)).2, Finset.sum_eq_single k, if_pos rfl,
      one_smul]
    · intro m _ hm; rw [if_neg (by rintro ⟨⟩; exact hm rfl), zero_smul]
    · simp
    · intro l _ hl
      rw [S.elem_mult ρ u hu s s k k₀ (φ s (x s l)).2]
      exact Finset.sum_eq_zero fun m _ => by rw [if_neg (by rintro ⟨⟩; exact hl rfl), zero_smul]
    · simp
    · intro r _ hr
      refine Finset.sum_eq_zero fun l _ => ?_
      rw [S.elem_mult ρ u hu s r k k₀ (φ r (x r l)).2]
      exact Finset.sum_eq_zero fun m _ => by rw [if_neg (fun e => hr (congrArg Sigma.fst e).symm), zero_smul]
    · simp

theorem action_eq (u : R) (hu : u * Fintype.card G = 1) (g : G) :
    ρ g = ∑ r, ∑ i, ∑ k, (S.c r g k i : R) • S.elem ρ u r k i := by
  ext a
  conv_lhs => rw [← S.sum_elem ρ u hu a]
  simp only [map_sum, LinearMap.sum_apply, LinearMap.smul_apply]
  exact Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun i _ => S.elem_mem ρ u r i a g i

/-- **The character** of `E`, if the modules `M_r` are free of finite rank. -/
theorem trace_eq (u : R) (hu : u * Fintype.card G = 1) [∀ r, Module.Free R (S.Mult ρ r)] [∀ r, Module.Finite R (S.Mult ρ r)]
    (g : G) : LinearMap.trace R E (ρ g) = ∑ r, (Module.finrank R (S.Mult ρ r) : R) * S.chi r g := by
  nontriviality R
  haveI : Module.Free R E := Module.Free.of_equiv (S.decomposition ρ u hu)
  haveI : Module.Finite R E := Module.Finite.equiv (S.decomposition ρ u hu)
  have ht : ∀ r i k, LinearMap.trace R E (S.elem ρ u r k i) = if k = i then (Module.finrank R (S.Mult ρ r) : R) else 0 := fun r i k => by
    let β : E →ₗ[R] S.Mult ρ r :=
      { toFun := fun a => ⟨fun k => S.elem ρ u r k i a, S.elem_mem ρ u r i a⟩
        map_add' := fun a b => Subtype.ext <| funext fun k => map_add _ a b
        map_smul' := fun c a => Subtype.ext <| funext fun k => map_smul _ c a }
    let α : S.Mult ρ r →ₗ[R] E := (LinearMap.proj k).comp (S.Mult ρ r).subtype
    have h1 : S.elem ρ u r k i = α ∘ₗ β := rfl
    have h2 : β ∘ₗ α = (if k = i then (1 : R) else 0) • LinearMap.id := by
      ext v m
      change S.elem ρ u r m i ((v : Fin (S.d r) → E) k) = ((if k = i then (1 : R) else 0) • (v : Fin (S.d r) → E)) m
      rw [S.elem_mult ρ u hu r r m i v.2 k, Pi.smul_apply, Finset.sum_eq_single m]
      · congr 1
        by_cases h : k = i
        · subst h; simp
        · rw [if_neg h, if_neg (by rintro ⟨⟩; exact h rfl)]
      · intro m' _ hm; rw [if_neg (by rintro ⟨⟩; exact hm rfl), zero_smul]
      · simp
    rw [h1, LinearMap.trace_comp_comm', h2, map_smul, LinearMap.trace_id]
    split_ifs <;> simp
  rw [S.action_eq ρ u hu g]
  simp only [map_sum, map_smul, ht]
  refine Finset.sum_congr rfl fun r _ => ?_
  simp [chi, Finset.sum_mul, mul_comm]

/-- If `E` is finite, so are the modules `M_r`. -/
theorem mult_finite (u : R) (hu : u * Fintype.card G = 1) [Module.Finite R E] {r : ι} (hd : 0 < S.d r) : Module.Finite R (S.Mult ρ r) := by
  let i : Fin (S.d r) := ⟨0, hd⟩
  let β : E →ₗ[R] S.Mult ρ r :=
    { toFun := fun a => ⟨fun k => S.elem ρ u r k i a, S.elem_mem ρ u r i a⟩
      map_add' := fun a b => Subtype.ext <| funext fun k => map_add _ a b
      map_smul' := fun c a => Subtype.ext <| funext fun k => map_smul _ c a }
  refine Module.Finite.of_surjective β fun v => ⟨(v : Fin (S.d r) → E) i, Subtype.ext <| funext fun k => ?_⟩
  change S.elem ρ u r k i ((v : Fin (S.d r) → E) i) = _
  rw [S.elem_mult ρ u hu r r k i v.2 i, Finset.sum_eq_single k, if_pos rfl, one_smul]
  · intro k' _ hk; rw [if_neg (by rintro ⟨⟩; exact hk rfl), zero_smul]
  · simp

/-- Isomorphic modules have isomorphic `M_r`. -/
def multCongr {E' : Type*} [AddCommGroup E'] [Module R E'] (ρ' : Representation R G E') (e : E ≃ₗ[R] E')
    (he : ∀ g a, e (ρ g a) = ρ' g (e a)) (r : ι) : S.Mult ρ r ≃ₗ[R] S.Mult ρ' r where
  toFun v := ⟨fun i => e ((v : Fin (S.d r) → E) i), fun g i => by rw [← he, v.2 g i]; simp only [map_sum, map_smul]⟩
  map_add' v w := Subtype.ext <| funext fun i => map_add e _ _
  map_smul' c v := Subtype.ext <| funext fun i => map_smul e _ _
  invFun v := ⟨fun i => e.symm ((v : Fin (S.d r) → E') i), fun g i => e.injective <| by
    rw [he, e.apply_symm_apply, v.2 g i]; simp only [map_sum, map_smul, e.apply_symm_apply]⟩
  left_inv v := Subtype.ext <| funext fun i => e.symm_apply_apply _
  right_inv v := Subtype.ext <| funext fun i => e.apply_symm_apply _

theorem chi_conj (r : ι) (x g : G) : S.chi r (x * g * x⁻¹) = S.chi r g := by
  have h : ∀ a b : G, S.chi r (a * b) = S.chi r (b * a) := fun a b => by
    simp only [chi, S.c_mul]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_comm _ _
  rw [mul_assoc, h, inv_mul_cancel_right]

/-- Conjugate subgroups have fixed lattices of the same rank. -/
theorem rank_conj {K : Subgroup G} (x : G) (h : ∀ g, g ∈ K ↔ x * g * x⁻¹ ∈ H) (r : ι) :
    Module.finrank ℤ (S.fixedInt K r) = Module.finrank ℤ (S.fixedInt H r) := by
  haveI := Fintype.ofFinite H
  haveI := Fintype.ofFinite K
  let e : K ≃ H :=
    { toFun := fun g => ⟨x * g * x⁻¹, (h g).1 g.2⟩
      invFun := fun g => ⟨x⁻¹ * g * x, (h _).2 (by simpa [mul_assoc] using g.2)⟩
      left_inv := fun g => Subtype.ext (by group)
      right_inv := fun g => Subtype.ext (by group) }
  have h1 := S.card_mul_rank H r
  have h2 := S.card_mul_rank K r
  rw [Fintype.card_congr e, Fintype.sum_equiv e _ (fun g : H => S.chi r (g : G)) fun g => (S.chi_conj r x g).symm, ← h1] at h2
  have h4 : (Fintype.card H : ℤ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  exact_mod_cast mul_left_cancel₀ h4 h2

/-! ## Functions on a transitive `G`-set -/

/-- The dual family of representations. -/
def dual : IntegralSplitting G ι where
  d := S.d
  c := fun r g i j => S.c r g⁻¹ j i
  c_one := fun r i j => by simp only [inv_one, S.c_one, eq_comm]
  c_mul := fun r g h i k => by
    rw [mul_inv_rev, S.c_mul]
    exact Finset.sum_congr rfl fun _ _ => mul_comm _ _
  sum_sq := S.sum_sq
  char_eq_zero := fun g hg => S.char_eq_zero g⁻¹ (inv_ne_one.2 hg)

theorem rank_dual (r : ι) : Module.finrank ℤ (S.dual.fixedInt H r) = Module.finrank ℤ (S.fixedInt H r) := by
  haveI := Fintype.ofFinite H
  have h1 := S.card_mul_rank H r
  have h2 := S.dual.card_mul_rank H r
  have h3 : ∑ h : H, S.dual.chi r (h : G) = ∑ h : H, S.chi r (h : G) := by
    rw [← Equiv.sum_comp (Equiv.inv H)]
    refine Finset.sum_congr rfl fun h _ => ?_
    change ∑ i, S.c r (((h⁻¹ : H) : G)⁻¹) i i = ∑ i, S.c r (h : G) i i
    rw [Subgroup.coe_inv, inv_inv]
  rw [h3, ← h1] at h2
  have h4 : (Fintype.card H : ℤ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  exact_mod_cast mul_left_cancel₀ h4 h2

variable (R) in
/-- The functions on a `G`-set. -/
def functions (X : Type*) [MulAction G X] : Representation R G (X → R) where
  toFun g := LinearMap.funLeft R R fun x => g⁻¹ • x
  map_one' := by ext; simp [LinearMap.funLeft]
  map_mul' g h := by ext; simp [LinearMap.funLeft, mul_smul]

/-- **The functions on a transitive `G`-set**: the module `M_r` is free of rank `n_r(H)`, for the stabiliser `H` of a point. -/
theorem mult_functions (u : R) (hu : u * Fintype.card G = 1) {X : Type*} [MulAction G X] [MulAction.IsPretransitive G X] (x₀ : X) (r : ι) :
    Nonempty (S.Mult (functions R X) r ≃ₗ[R] (Fin (Module.finrank ℤ (S.fixedInt (MulAction.stabilizer G x₀) r)) → R)) := by
  set H := MulAction.stabilizer G x₀ with hH
  haveI := Fintype.ofFinite H
  obtain ⟨m, hm⟩ : Fintype.card H ∣ Fintype.card G := by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card]; exact H.card_subgroup_dvd_card
  have hw : (u * m) * Fintype.card H = 1 := by rw [← hu, hm]; push_cast; ring
  have key : ∀ v : S.Mult (functions R X) r, ∀ g i, (v : Fin (S.d r) → X → R) i (g⁻¹ • x₀) =
      ∑ k, (S.c r g k i : R) * (v : Fin (S.d r) → X → R) k x₀ := fun v g i => by
    have h1 := congrFun (v.2 g i) x₀
    simpa [functions, LinearMap.funLeft, Finset.sum_apply] using h1
  let f : S.Mult (functions R X) r →ₗ[R] S.dual.fixedTuple R H r R :=
    { toFun := fun v => ⟨fun i => (v : Fin (S.d r) → X → R) i x₀, fun h hh i => by
        have h1 := key v h⁻¹ i
        rw [inv_inv, MulAction.mem_stabilizer_iff.1 hh] at h1
        exact h1.symm⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have hf : Function.Bijective f := by
    constructor
    · intro v v' h
      refine Subtype.ext <| funext fun i => funext fun x => ?_
      obtain ⟨g, rfl⟩ := MulAction.exists_smul_eq G x₀ x
      have h1 : ∀ k, (v : Fin (S.d r) → X → R) k x₀ = (v' : Fin (S.d r) → X → R) k x₀ := fun k => congrFun (congrArg Subtype.val h) k
      rw [← inv_inv g, key, key]
      simp only [h1]
    · rintro ⟨w, hw'⟩
      have hfix : ∀ h ∈ H, ∀ k, ∑ j, (S.c r h⁻¹ j k : R) * w j = w k := fun h hh k => hw' h hh k
      choose a ha using fun x : X => MulAction.exists_smul_eq G x₀ x
      have hwd : ∀ g i, ∑ k, (S.c r (a (g • x₀))⁻¹ k i : R) * w k =
          ∑ k, (S.c r g⁻¹ k i : R) * w k := fun g i => by
        have h1 : g⁻¹ * a (g • x₀) ∈ H := by
          rw [hH, MulAction.mem_stabilizer_iff, mul_smul, ha, inv_smul_smul]
        have h2 : ∀ k, ∑ j, (S.c r (g⁻¹ * a (g • x₀))⁻¹ j k : R) * w j = w k :=
          fun k => hfix _ h1 k
        have h3 : ∀ k, S.c r (a (g • x₀))⁻¹ k i = ∑ j, S.c r (g⁻¹ * a (g • x₀))⁻¹ k j * S.c r g⁻¹ j i := fun k => by
          rw [← S.c_mul]; congr 1; group
        simp only [h3]
        push_cast
        simp only [Finset.sum_mul]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [← h2 j, Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _ => by ring
      refine ⟨⟨fun i x => ∑ k, (S.c r (a x)⁻¹ k i : R) * w k, fun g i => funext fun x => ?_⟩, ?_⟩
      · change ∑ k, (S.c r (a (g⁻¹ • x))⁻¹ k i : R) * w k = _
        obtain ⟨b, rfl⟩ := MulAction.exists_smul_eq G x₀ x
        rw [← mul_smul, hwd]
        simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, hwd]
        have h3 : ∀ k, S.c r (g⁻¹ * b)⁻¹ k i = ∑ j, S.c r b⁻¹ k j * S.c r g j i := fun k => by
          rw [← S.c_mul]; congr 1; group
        simp only [h3]
        push_cast
        simp only [Finset.sum_mul, Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun k _ => by ring
      · refine Subtype.ext <| funext fun i => ?_
        have h1 := hwd 1 i
        rw [one_smul] at h1
        change ∑ k, (S.c r (a x₀)⁻¹ k i : R) * w k = _
        rw [h1]
        simp [fun x => S.c_one r x (i : Fin (S.d r))]
        exact (Finset.sum_ite_eq' Finset.univ (i : Fin (S.d r)) (fun x => w x)).trans (if_pos (Finset.mem_univ _))
  have e := (LinearEquiv.ofBijective f hf).trans (S.dual.fixedTuple_equiv H (u * m) hw r R).some
  rw [S.rank_dual H r] at e
  exact ⟨e⟩

end MathlibExt.IntegralSplitting
