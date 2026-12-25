import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.LinearAlgebra.Eigenspace.Minpoly
import Mathlib.Algebra.MonoidAlgebra.Basic
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

/-!
# Sums of transpositions inside clusters have integer eigenvalues

Let `ι` be a finite set of strands and `b : ι → β` a clustering. In the group algebra of the
permutations of `ι` the sum `S = Σ_{x ≠ y, b x = b y} (x y)` is killed by a polynomial
`∏_i (X − m_i)` with integer roots `m_i`; hence so is its image in every algebra over every
commutative ring (`exists_int_roots`).

**Proof.** For a set `T` of strands and `x ∉ T` let `J(T,x) = Σ_{y ∈ T} (x y)`, a Jucys–Murphy element.
With `s = (x z)`, `J(T ∪ z, x) = s J(T,z) s + s`, and `J(T ∪ z, x)` commutes with `J(T,z)`. If `v` is a joint
eigenvector, `J(T,z) v = a v` and `J(T ∪ z, x) v = β v`, then either `β = a`, or
`w = s v + (a − β)⁻¹ v` satisfies `J(T,z) w = β w`, and `w = 0` forces `β = a ± 1`. So the eigenvalues
of `J` are integers by induction on `T` (`IntSpec.jm_step`). The sum of commuting operators with
integer eigenvalues has integer eigenvalues (`IntSpec.add`), and `S` is a sum of commuting
Jucys–Murphy elements, each taken twice.

The eigenvectors live over `ℚ̄`, the algebraic closure of `ℚ`. The relation itself has integer
coefficients and the group ring `ℤ[S_ι]` embeds in `ℚ̄[S_ι]`, so it holds in `ℤ[S_ι]`, and from there
it maps to every algebra over every commutative ring.

-- Ref: [okounkov-vershik1996] Okounkov–Vershik, *A new approach to representation theory of
--   symmetric groups*, §4 (the same step, with `s_i` and the pair of eigenvalues).
-/

set_option autoImplicit false

open Finset Module Polynomial

namespace KZHolonomy.SwapSum

/-- The scalars of the eigenvector argument: the algebraic closure of `ℚ`. -/
local notation "K" => AlgebraicClosure ℚ

variable {V : Type*} [AddCommGroup V] [Module K V]

/-- Every eigenvalue is an integer. -/
def IntSpec (T : End K V) : Prop := ∀ (μ : K) (v : V), v ≠ 0 → T v = μ • v → ∃ n : ℤ, μ = n

theorem IntSpec.zero : IntSpec (0 : End K V) := fun μ v hv h => ⟨0, by
  have h' : μ • v = 0 := by rw [← h]; rfl
  simpa using (eq_zero_or_eq_zero_of_smul_eq_zero h').resolve_right hv⟩

theorem IntSpec.one : IntSpec (1 : End K V) := fun μ v hv h => ⟨1, by
  have h' : (1 - μ) • v = 0 := by rw [sub_smul, one_smul, sub_eq_zero]; exact h
  have := (eq_zero_or_eq_zero_of_smul_eq_zero h').resolve_right hv
  rw [Int.cast_one]
  exact (sub_eq_zero.1 this).symm⟩

variable [FiniteDimensional K V]

/-- Commuting operators have a joint eigenvector in every eigenspace of the first. -/
theorem exists_joint {S T : End K V} (h : Commute S T) {μ : K} {v : V} (hv : v ≠ 0)
    (hS : S v = μ • v) : ∃ (a : K) (w : V), w ≠ 0 ∧ S w = μ • w ∧ T w = a • w := by
  have hmem : ∀ x ∈ End.eigenspace S μ, T x ∈ End.eigenspace S μ := fun x hx => by
    rw [End.mem_eigenspace_iff] at hx ⊢
    have : S (T x) = T (S x) := LinearMap.congr_fun h.eq x
    rw [this, hx, map_smul]
  haveI : Nontrivial (End.eigenspace S μ) :=
    ⟨⟨⟨v, End.mem_eigenspace_iff.2 hS⟩, 0, fun e => hv (congrArg Subtype.val e)⟩⟩
  obtain ⟨a, ha⟩ := End.exists_eigenvalue (T.restrict hmem)
  obtain ⟨w, hw⟩ := ha.exists_hasEigenvector
  refine ⟨a, w, fun e => hw.2 (Subtype.ext e), End.mem_eigenspace_iff.1 w.2, ?_⟩
  exact congrArg Subtype.val hw.apply_eq_smul

theorem IntSpec.add {S T : End K V} (hS : IntSpec S) (hT : IntSpec T) (h : Commute S T) :
    IntSpec (S + T) := fun μ v hv hμ => by
  obtain ⟨a, w, hw, h1, h2⟩ := exists_joint (S := S + T) (T := T)
    (h.add_left (Commute.refl T)) hv hμ
  obtain ⟨n, hn⟩ := hT a w hw h2
  have h3 : S w = (μ - a) • w := by
    rw [sub_smul, ← h1, ← h2, LinearMap.add_apply, add_sub_cancel_right]
  obtain ⟨m, hm⟩ := hS _ w hw h3
  exact ⟨m + n, by push_cast; rw [← hm, ← hn]; ring⟩

theorem IntSpec.sum {α : Type*} [DecidableEq α] (s : Finset α) (T : α → End K V)
    (hT : ∀ a ∈ s, IntSpec (T a)) (h : ∀ a ∈ s, ∀ b ∈ s, a ≠ b → Commute (T a) (T b)) :
    IntSpec (∑ a ∈ s, T a) := by
  induction s using Finset.induction_on with
  | empty => simpa using IntSpec.zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    refine (hT a (mem_insert_self a s)).add
      (ih (fun b hb => hT b (mem_insert_of_mem hb)) fun b hb c hc =>
        h b (mem_insert_of_mem hb) c (mem_insert_of_mem hc))
      (Commute.sum_right _ _ _ fun b hb => h a (mem_insert_self a s) b (mem_insert_of_mem hb) ?_)
    rintro rfl
    exact ha hb

/-- **The Jucys–Murphy step.** -/
theorem IntSpec.jm_step {s X Y : End K V} (hs : s * s = 1) (hY : Y = s * X * s + s)
    (hXY : Commute Y X) (hX : IntSpec X) : IntSpec Y := fun μ v hv hμ => by
  obtain ⟨a, w, hw, h1, h2⟩ := exists_joint hXY hv hμ
  obtain ⟨n, hn⟩ := hX a w hw h2
  by_cases hab : a = μ
  · exact ⟨n, by rw [← hab, hn]⟩
  have hab' : a - μ ≠ 0 := sub_ne_zero.2 hab
  -- `X s = s Y − 1`
  have hXs : X * s = s * Y - 1 := by
    rw [hY, mul_add, hs, ← mul_assoc, ← mul_assoc, hs, one_mul, add_sub_cancel_right]
  have h3 : X (s w) = μ • s w - w := by
    have := LinearMap.congr_fun hXs w
    simpa [h1] using this
  by_cases hz : s w + (a - μ)⁻¹ • w = 0
  · -- `s w = -(a-μ)⁻¹ w`, so `(a - μ)² = 1`
    have h4 : s w = (-(a - μ)⁻¹) • w := by rw [neg_smul]; exact eq_neg_of_add_eq_zero_left hz
    have h5 : ((a - μ)⁻¹ * (a - μ)⁻¹ - 1) • w = 0 := by
      have h6 : s (s w) = w := LinearMap.congr_fun hs w
      rw [h4, map_smul, h4, smul_smul, neg_mul_neg] at h6
      rw [sub_smul, one_smul, h6, sub_self]
    have h6 := (eq_zero_or_eq_zero_of_smul_eq_zero h5).resolve_right hw
    have h7 : (a - μ) * (a - μ) = 1 := by
      have h9 := mul_inv_cancel₀ hab'
      linear_combination (-(a - μ) * (a - μ)) * h6 + ((a - μ) * (a - μ)⁻¹ + 1) * h9
    rcases mul_self_eq_one_iff.1 h7 with h | h
    · exact ⟨n - 1, by push_cast; linear_combination hn - h⟩
    · exact ⟨n + 1, by push_cast; linear_combination hn - h⟩
  · refine hX μ _ hz ?_
    rw [map_add, map_smul, h2, h3, smul_add, smul_smul, smul_smul, sub_add_eq_add_sub, add_sub_assoc]
    congr 1
    have h8 : (a - μ)⁻¹ * a = 1 + μ * (a - μ)⁻¹ := by linear_combination inv_mul_cancel₀ hab'
    rw [h8, add_smul, one_smul, add_sub_cancel_left]

/-! ## Transpositions -/

variable {ι : Type*} [DecidableEq ι] (ρ : Equiv.Perm ι →* End K V)

/-- `J(T,x) = Σ_{y ∈ T} (x y)`. -/
noncomputable def jm (T : Finset ι) (x : ι) : End K V := ∑ y ∈ T, ρ (Equiv.swap x y)

omit [FiniteDimensional K V] in
theorem perm_mul_jm {π : Equiv.Perm ι} {T : Finset ι} (hT : ∀ y, π y ∈ T ↔ y ∈ T) (x : ι) :
    ρ π * jm ρ T x = jm ρ T (π x) * ρ π := by
  unfold jm
  rw [Finset.mul_sum, Finset.sum_mul]
  refine Finset.sum_bij (fun y _ => π y) (fun y hy => (hT y).2 hy) (fun _ _ _ _ h => π.injective h)
    (fun y hy => ⟨π⁻¹ y, (hT _).1 (by simpa using hy), by simp⟩) fun y _ => ?_
  rw [← map_mul, ← map_mul, Equiv.mul_swap_eq_swap_mul]

omit [FiniteDimensional K V] in
theorem jm_insert {T : Finset ι} {x z : ι} (hz : z ∉ T) (hx : x ∉ insert z T) :
    jm ρ (insert z T) x =
      ρ (Equiv.swap x z) * jm ρ T z * ρ (Equiv.swap x z) + ρ (Equiv.swap x z) := by
  have hxz : x ≠ z := fun e => hx (by simp [e])
  have hxT : x ∉ T := fun e => hx (mem_insert_of_mem e)
  have hs : ρ (Equiv.swap x z) * ρ (Equiv.swap x z) = 1 := by
    rw [← map_mul, Equiv.swap_mul_self, map_one]
  rw [perm_mul_jm, mul_assoc, hs, mul_one, Equiv.swap_apply_right]
  · unfold jm
    rw [Finset.sum_insert hz, add_comm]
  · intro y
    by_cases h1 : y = x
    · subst h1; simp [hz, hxT]
    by_cases h2 : y = z
    · subst h2; simp [hz, hxT]
    rw [Equiv.swap_apply_of_ne_of_ne h1 h2]

omit [FiniteDimensional K V] in
theorem jm_commute_jm {T T' : Finset ι} {x z : ι} (hx : x ∉ T) (hz : z ∈ T) (hT : T' ⊆ T) :
    Commute (jm ρ T x) (jm ρ T' z) := by
  refine Commute.sum_right _ _ _ fun y hy => Commute.symm ?_
  have h := perm_mul_jm ρ (π := Equiv.swap z y) (T := T) (fun u => ?_) x
  · rwa [Equiv.swap_apply_of_ne_of_ne (fun e => hx (by rwa [e])) (fun e => hx (by rw [e]; exact hT hy))] at h
  · have hy' := hT hy
    rw [Equiv.swap_apply_def]
    split_ifs with h1 h2
    · subst h1; simp [hz, hy']
    · subst h2; simp [hz, hy']
    · rfl

theorem intSpec_jm (T : Finset ι) : ∀ x, x ∉ T → IntSpec (jm ρ T x) := by
  induction T using Finset.induction_on with
  | empty => intro x _; simpa [jm] using IntSpec.zero
  | insert z T hz ih =>
    intro x hx
    exact IntSpec.jm_step (by rw [← map_mul, Equiv.swap_mul_self, map_one]) (jm_insert ρ hz hx)
      (jm_commute_jm ρ hx (mem_insert_self z T) (subset_insert z T)) (ih z hz)

/-- `Σ_{x ≠ y ∈ T} (x y)`. -/
noncomputable def pairSum (T : Finset ι) : End K V :=
  ∑ x ∈ T, ∑ y ∈ T, if x ≠ y then ρ (Equiv.swap x y) else 0

omit [FiniteDimensional K V] in
theorem pairSum_insert {T : Finset ι} {x : ι} (hx : x ∉ T) :
    pairSum ρ (insert x T) = pairSum ρ T + (jm ρ T x + jm ρ T x) := by
  have hne : ∀ y ∈ T, x ≠ y := fun y hy e => hx (by rwa [e])
  unfold pairSum jm
  rw [Finset.sum_insert hx, Finset.sum_insert hx, if_neg (by simp), zero_add,
    Finset.sum_congr rfl fun y hy => if_pos (hne y hy),
    Finset.sum_congr rfl fun y hy => (Finset.sum_insert hx).trans (by
      rw [if_pos (hne y hy).symm, Equiv.swap_comm]), Finset.sum_add_distrib]
  abel

omit [FiniteDimensional K V] in
theorem pairSum_commute_jm {T : Finset ι} {x : ι} (hx : x ∉ T) :
    Commute (pairSum ρ T) (jm ρ T x) := by
  refine Commute.sum_left _ _ _ fun u hu => Commute.sum_left _ _ _ fun v hv => ?_
  split_ifs
  · have h := jm_commute_jm ρ (T' := {v}) hx hu (by simpa using hv)
    simpa [jm] using h.symm
  · exact Commute.zero_left _

theorem intSpec_pairSum (T : Finset ι) : IntSpec (pairSum ρ T) := by
  induction T using Finset.induction_on with
  | empty => simpa [pairSum] using IntSpec.zero
  | insert x T hx ih =>
    rw [pairSum_insert ρ hx]
    have hJ := intSpec_jm ρ T x hx
    have hc := pairSum_commute_jm ρ hx
    exact ih.add (hJ.add hJ (Commute.refl _)) (hc.add_right hc)

omit [FiniteDimensional K V] in
theorem pairSum_commute {T T' : Finset ι} (h : Disjoint T T') :
    Commute (pairSum ρ T) (pairSum ρ T') := by
  refine Commute.sum_left _ _ _ fun x hx => Commute.sum_left _ _ _ fun y hy =>
    Commute.sum_right _ _ _ fun z hz => Commute.sum_right _ _ _ fun w hw => ?_
  split_ifs
  · show _ * _ = _ * _
    have hd : ∀ u ∈ T, ∀ v ∈ T', v ≠ u := fun u hu v hv e =>
      Finset.disjoint_left.1 h hu (by rwa [← e])
    rw [← map_mul, ← map_mul, Equiv.mul_swap_eq_swap_mul,
      Equiv.swap_apply_of_ne_of_ne (hd x hx z hz) (hd y hy z hz),
      Equiv.swap_apply_of_ne_of_ne (hd x hx w hw) (hd y hy w hw)]
  all_goals simp

variable [Fintype ι] {β : Type*} [DecidableEq β]

/-- **The sum of the transpositions inside the clusters has integer eigenvalues.** -/
theorem intSpec_clusterSum (b : ι → β) :
    IntSpec (∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0) := by
  have e : (∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0) =
      ∑ c ∈ univ.image b, pairSum ρ (univ.filter fun x => b x = c) := by
    rw [← Finset.sum_fiberwise_of_maps_to (g := b) (t := univ.image b)
      (fun x _ => mem_image_of_mem b (mem_univ x))]
    refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun x hx => ?_
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [(mem_filter.1 hx).2]
    by_cases h : b y = c
    · simp [h]
    · simp [h, Ne.symm h]
  rw [e]
  exact IntSpec.sum _ _ (fun _ _ => intSpec_pairSum ρ _) fun c _ c' _ hc =>
    pairSum_commute ρ (Finset.disjoint_left.2 fun x h1 h2 =>
      hc ((mem_filter.1 h1).2.symm.trans (mem_filter.1 h2).2))

/-! ## The annihilating polynomial -/

omit ρ in
/-- An operator with integer eigenvalues is killed by a product of `X − m_i`, `m_i ∈ ℤ`. -/
theorem IntSpec.exists_roots {T : End K V} (hT : IntSpec T) :
    ∃ (n : ℕ) (m : Fin n → ℤ), aeval T (∏ i, (X - C ((m i : ℤ) : K))) = 0 := by
  have hroot : ∀ a ∈ (minpoly K T).roots, ∃ n : ℤ, a = n := fun a ha => by
    have h1 : T.HasEigenvalue a :=
      End.hasEigenvalue_of_isRoot (isRoot_of_mem_roots ha)
    obtain ⟨v, hv⟩ := h1.exists_hasEigenvector
    exact hT a v hv.2 hv.apply_eq_smul
  have hsplit : (minpoly K T) = ((minpoly K T).roots.map fun a => X - C a).prod := by
    conv_lhs => rw [eq_prod_roots_of_splits_id (IsAlgClosed.splits (minpoly K T))]
    rw [(minpoly.monic (Algebra.IsIntegral.isIntegral T)).leadingCoeff, C_1, one_mul]
  set l := (minpoly K T).roots.toList with hl
  have hmem : ∀ i : Fin l.length, l[i] ∈ (minpoly K T).roots := fun i => by
    rw [← Multiset.mem_toList]; exact List.getElem_mem _
  choose! f hf using hroot
  refine ⟨l.length, fun i => f l[i], ?_⟩
  have hprod : (∏ i : Fin l.length, (X - C ((f l[i] : ℤ) : K)) : K[X]) = (minpoly K T) := by
    calc _ = ∏ i : Fin l.length, (X - C l[i]) :=
          Finset.prod_congr rfl fun i _ => by rw [← hf _ (hmem i)]
      _ = (l.map fun x => X - C x).prod := Fin.prod_univ_fun_getElem l (fun x => X - C x)
      _ = (minpoly K T) := by
          rw [← Multiset.prod_coe, ← Multiset.map_coe, hl, Multiset.coe_toList, ← hsplit]
  rw [hprod]
  exact minpoly.aeval K T

omit ρ [FiniteDimensional K V] [AddCommGroup V] [Module K V] in
/-- The relation in the integral group ring. -/
theorem exists_int_roots_int (b : ι → β) :
    ∃ (n : ℕ) (m : Fin n → ℤ),
      aeval (∑ x, ∑ y, if b x = b y ∧ x ≠ y then
        MonoidAlgebra.of ℤ (Equiv.Perm ι) (Equiv.swap x y) else 0) (∏ i, (X - C (m i))) = 0 := by
  -- the group algebra over `ℚ̄`, acting on itself on the left
  let G := MonoidAlgebra K (Equiv.Perm ι)
  haveI : FiniteDimensional K G := inferInstanceAs (FiniteDimensional K (Equiv.Perm ι →₀ K))
  let L : G →ₐ[K] End K G := Algebra.lmul K G
  let S : G := ∑ x, ∑ y, if b x = b y ∧ x ≠ y then MonoidAlgebra.of K _ (Equiv.swap x y) else 0
  obtain ⟨n, m, h⟩ := (intSpec_clusterSum (V := G)
    ((L : G →* End K G).comp (MonoidAlgebra.of K (Equiv.Perm ι))) b).exists_roots
  refine ⟨n, m, ?_⟩
  have e1 : (∑ x, ∑ y, if b x = b y ∧ x ≠ y then
      ((L : G →* End K G).comp (MonoidAlgebra.of K (Equiv.Perm ι))) (Equiv.swap x y) else 0) = L S := by
    simp only [S, map_sum, apply_ite L, map_zero]
    rfl
  rw [e1, aeval_algHom_apply] at h
  have hS : aeval S (∏ i, (X - C ((m i : ℤ) : K))) = 0 := by
    have := LinearMap.congr_fun h (1 : G)
    simpa [L] using this
  -- back to the integers
  let F : MonoidAlgebra ℤ (Equiv.Perm ι) →+* G := MonoidAlgebra.mapRangeRingHom _ (Int.castRingHom K)
  have hF : Function.Injective F := fun x y h => Finsupp.ext fun a => by
    have h1 : F x a = F y a := by rw [h]
    exact RingHom.injective_int (Int.castRingHom K)
      ((MonoidAlgebra.mapRangeRingHom_apply _ x a).symm.trans
        (h1.trans (MonoidAlgebra.mapRangeRingHom_apply _ y a)))
  have e2 : F (∑ x, ∑ y, if b x = b y ∧ x ≠ y then
      MonoidAlgebra.of ℤ (Equiv.Perm ι) (Equiv.swap x y) else 0) = S := by
    rw [map_sum]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [map_sum]
    refine Finset.sum_congr rfl fun y _ => ?_
    split_ifs
    · exact (MonoidAlgebra.mapRangeRingHom_single _ _ _).trans
        (congrArg (MonoidAlgebra.single _) (map_one (Int.castRingHom K)))
    · exact map_zero F
  have e3 : (∏ i, (X - C (m i))).map (Int.castRingHom K) = ∏ i, (X - C ((m i : ℤ) : K)) := by
    rw [Polynomial.map_prod]
    refine Finset.prod_congr rfl fun i _ => ?_
    rw [Polynomial.map_sub, map_X, map_C]; rfl
  refine hF ?_
  rw [map_aeval_eq_aeval_map (φ := Int.castRingHom K) (ψ := F) (RingHom.ext_int _ _), e2, e3, hS,
    map_zero]

omit ρ [FiniteDimensional K V] [AddCommGroup V] [Module K V] in
/-- **In every algebra over every commutative ring** the image of the sum of the transpositions
inside the clusters is killed by a product of `X − m_i` with integers `m_i`. -/
theorem exists_int_roots {R A : Type*} [CommRing R] [Ring A] [Algebra R A] (ρ : Equiv.Perm ι →* A)
    (b : ι → β) :
    ∃ (n : ℕ) (m : Fin n → ℤ),
      aeval (∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0)
        (∏ i, (X - C ((m i : ℤ) : R))) = 0 := by
  obtain ⟨n, m, h⟩ := exists_int_roots_int b
  refine ⟨n, m, ?_⟩
  have e2 : (∑ x, ∑ y, if b x = b y ∧ x ≠ y then ρ (Equiv.swap x y) else 0) =
      MonoidAlgebra.lift ℤ _ A ρ (∑ x, ∑ y, if b x = b y ∧ x ≠ y then
        MonoidAlgebra.of ℤ (Equiv.Perm ι) (Equiv.swap x y) else 0) := by
    simp only [map_sum, apply_ite (MonoidAlgebra.lift ℤ _ A ρ), map_zero, MonoidAlgebra.lift_of]
  have e3 : (∏ i, (X - C ((m i : ℤ) : R))) = (∏ i, (X - C (m i))).map (Int.castRingHom R) := by
    simp only [Polynomial.map_prod, Polynomial.map_sub, map_X, map_C]
    rfl
  rw [e2, e3, ← algebraMap_int_eq, aeval_map_algebraMap, aeval_algHom_apply, h, map_zero]

end KZHolonomy.SwapSum
