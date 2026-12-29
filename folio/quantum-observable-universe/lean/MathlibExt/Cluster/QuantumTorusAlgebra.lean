import MathlibExt.Cluster.QuantumMutation
import Mathlib.Algebra.Group.UniqueProds.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.RingTheory.OreLocalization.OreSet
import Mathlib.RingTheory.OreLocalization.Ring

/-!
# The quantum torus algebra and its skew field of fractions

The algebra `QTorus q ω` is realised by the operators `X_v` on the free module with basis `Λ`;
`QTorus.basis` is its basis. Over a domain it has no zero divisors when `Λ` has unique sums
(`noZeroDivisors_of_isTorus`), and over an integral domain its nonzero elements form an Ore set
(`nonempty_oreSet`): the sums of at most `N` elements of a finite set grow polynomially in `N`, so
two multiplication maps on a large enough box cannot both be injective with independent images.

Nothing is assumed about `q` beyond being a unit; it may be a root of unity.
-/

set_option autoImplicit false


namespace MathlibExt.Cluster.QuantumMutation

section Algebra

variable {K : Type*} [CommRing K] {Λ : Type*} [AddCommGroup Λ]

/-- Lean v4.35 port: instance search no longer finds this inside `Module.End.instRing`. -/
noncomputable instance : AddCommGroup (Λ →₀ K) := Finsupp.instAddCommGroup

/-- Multiplication by `X_v` on the free module with basis `Λ`. -/
noncomputable def torusMon (q : Kˣ) (ω : Λ →+ Λ →+ ℤ) (v : Λ) : Module.End K (Λ →₀ K) :=
  Finsupp.lsum K fun w => ((q ^ ω v w : Kˣ) : K) • Finsupp.lsingle (v + w)

variable {q : Kˣ} {ω : Λ →+ Λ →+ ℤ}

theorem torusMon_single (v w : Λ) (a : K) :
    torusMon q ω v (Finsupp.single w a) = ((q ^ ω v w : Kˣ) : K) • Finsupp.single (v + w) a := by
  simp [torusMon]

theorem torusMon_isTorus : IsTorus q ω (torusMon q ω) where
  zero := by
    ext w a
    simp [torusMon_single]
  mul v w := by
    refine Finsupp.lhom_ext fun u a => ?_
    rw [Module.End.mul_apply, torusMon_single, map_smul, torusMon_single, LinearMap.smul_apply,
      torusMon_single, smul_smul, smul_smul, ← Units.val_mul, ← Units.val_mul, ← zpow_add,
      ← zpow_add, add_assoc]
    congr 3
    rw [map_add, map_add, AddMonoidHom.add_apply]
    ring

variable (q ω)

/-- The combinations of the `X_v`. -/
noncomputable def torusComb : (Λ →₀ K) →ₗ[K] Module.End K (Λ →₀ K) :=
  Finsupp.linearCombination K (torusMon q ω)

theorem torusComb_single (v : Λ) (a : K) :
    torusComb q ω (Finsupp.single v a) = a • torusMon q ω v := by
  simp [torusComb]

/-- The coefficients are the value at the basis vector of `0`. -/
theorem torusComb_apply_zero (f : Λ →₀ K) : torusComb q ω f (Finsupp.single 0 1) = f := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f g hf hg => rw [map_add, LinearMap.add_apply, hf, hg]
  | single v a => rw [torusComb_single, LinearMap.smul_apply, torusMon_single]; simp

theorem torusComb_mul_mem (f g : Λ →₀ K) :
    torusComb q ω f * torusComb q ω g ∈ LinearMap.range (torusComb q ω) := by
  induction f using Finsupp.induction_linear with
  | zero => rw [map_zero, zero_mul]; exact zero_mem _
  | add f f' hf hf' => rw [map_add, add_mul]; exact add_mem hf hf'
  | single v a =>
    induction g using Finsupp.induction_linear with
    | zero => rw [map_zero, mul_zero]; exact zero_mem _
    | add f f' hf hf' => rw [map_add, mul_add]; exact add_mem hf hf'
    | single w c =>
      rw [torusComb_single, torusComb_single, smul_mul_smul_comm, (torusMon_isTorus (q := q) (ω := ω)).mul]
      refine Submodule.smul_mem _ _ (Submodule.smul_mem _ _ ⟨Finsupp.single (v + w) 1, ?_⟩)
      rw [torusComb_single, one_smul]

/-- The span of the `X_v` as a subalgebra of the endomorphisms. -/
noncomputable def torusSubalgebra : Subalgebra K (Module.End K (Λ →₀ K)) :=
  (LinearMap.range (torusComb q ω)).toSubalgebra
    ⟨Finsupp.single 0 1, by rw [torusComb_single, one_smul, (torusMon_isTorus (q := q) (ω := ω)).zero]⟩
    fun x y ⟨f, hf⟩ ⟨g, hg⟩ => hf ▸ hg ▸ torusComb_mul_mem q ω f g

/-- **The quantum torus algebra**: the free module on `X_v`, `v ∈ Λ`, with
`X_v X_w = q ^ ω(v, w) X_{v + w}`. -/
def QTorus : Type _ := torusSubalgebra q ω

noncomputable instance : Ring (QTorus q ω) := inferInstanceAs (Ring (torusSubalgebra q ω))

noncomputable instance : Algebra K (QTorus q ω) :=
  inferInstanceAs (Algebra K (torusSubalgebra q ω))

/-- The basis `X_v` of the quantum torus algebra. -/
noncomputable def QTorus.basis : Module.Basis Λ K (QTorus q ω) :=
  .ofRepr (LinearEquiv.symm
    { toFun := fun f => (⟨torusComb q ω f, f, rfl⟩ : torusSubalgebra q ω)
      map_add' := fun f g => Subtype.ext (map_add _ f g)
      map_smul' := fun a f => Subtype.ext (map_smul _ a f)
      invFun := fun t => (show torusSubalgebra q ω from t).1 (Finsupp.single 0 1)
      left_inv := torusComb_apply_zero q ω
      right_inv := by
        rintro ⟨_, f, rfl⟩
        exact Subtype.ext (congrArg (torusComb q ω) (torusComb_apply_zero q ω f)) })

theorem QTorus.coe_basis (v : Λ) :
    (show torusSubalgebra q ω from QTorus.basis q ω v).1 = torusMon q ω v := by
  change torusComb q ω (Finsupp.single v 1) = _
  rw [torusComb_single, one_smul]

theorem QTorus.isTorus : IsTorus q ω (QTorus.basis q ω) where
  zero := Subtype.ext ((QTorus.coe_basis q ω 0).trans (torusMon_isTorus (q := q) (ω := ω)).zero)
  mul v w := Subtype.ext <| by
    change (show torusSubalgebra q ω from QTorus.basis q ω v).1
        * (show torusSubalgebra q ω from QTorus.basis q ω w).1
      = _ • (show torusSubalgebra q ω from QTorus.basis q ω (v + w)).1
    rw [coe_basis, coe_basis, coe_basis, (torusMon_isTorus (q := q) (ω := ω)).mul]

end Algebra

/-! ### Zero divisors and the Ore condition -/

section Domain

variable {K : Type*} [CommRing K] {Λ : Type*} [AddCommGroup Λ] {q : Kˣ} {ω : Λ →+ Λ →+ ℤ}
variable {T : Type*} [Ring T] [Algebra K T] {b : Module.Basis Λ K T}

theorem repr_mul [DecidableEq Λ] (hb : IsTorus q ω b) (x y : T) (u : Λ) :
    b.repr (x * y) u = ∑ v ∈ (b.repr x).support, ∑ w ∈ (b.repr y).support,
      if v + w = u then b.repr x v * b.repr y w * ((q ^ ω v w : Kˣ) : K) else 0 := by
  conv_lhs => rw [← b.linearCombination_repr x, ← b.linearCombination_repr y,
    Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.sum,
    Finset.sum_mul_sum]
  simp only [smul_mul_smul_comm, hb.mul, smul_smul, map_sum, map_smul, Finsupp.finset_sum_apply,
    Finsupp.smul_apply, b.repr_self, Finsupp.single_apply, smul_eq_mul, mul_ite, mul_one, mul_zero]

/-- The quantum torus algebra over a domain has no zero divisors. -/
theorem noZeroDivisors_of_isTorus [DecidableEq Λ] [IsDomain K] [UniqueSums Λ] (hb : IsTorus q ω b) :
    NoZeroDivisors T where
  eq_zero_or_eq_zero_of_mul_eq_zero {x y} h := by
    by_contra! hn
    have hx : (b.repr x).support.Nonempty :=
      Finsupp.support_nonempty_iff.2 (by simpa using hn.1)
    have hy : (b.repr y).support.Nonempty :=
      Finsupp.support_nonempty_iff.2 (by simpa using hn.2)
    obtain ⟨v, hv, w, hw, hu⟩ := UniqueSums.uniqueAdd_of_nonempty hx hy
    have e := repr_mul hb x y (v + w)
    rw [h, map_zero, Finset.sum_eq_single_of_mem v hv, Finset.sum_eq_single_of_mem w hw,
      if_pos rfl] at e
    · exact mul_ne_zero (mul_ne_zero (Finsupp.mem_support_iff.1 hv) (Finsupp.mem_support_iff.1 hw))
        (Units.ne_zero _) e.symm
    · exact fun w' hw' hne => if_neg fun he => hne (hu hv hw' he).2
    · exact fun v' hv' hne => Finset.sum_eq_zero fun w' hw' => if_neg fun he => hne (hu hv' hw' he).1

end Domain

section Ore

/-- The sums of `N` or fewer elements of `S`, with multiplicities. -/
def boxSums {Λ : Type*} [AddCommGroup Λ] [DecidableEq Λ] (S : Finset Λ) (N : ℕ) : Finset Λ :=
  (Finset.univ : Finset (S → Fin (N + 1))).image fun f => ∑ s : S, (f s : ℕ) • (s : Λ)

section

variable {Λ : Type*} [AddCommGroup Λ] [DecidableEq Λ] {S : Finset Λ}

theorem card_boxSums_le (N : ℕ) : (boxSums S N).card ≤ (N + 1) ^ S.card := by
  refine Finset.card_image_le.trans ?_
  rw [Finset.card_univ, Fintype.card_fun, Fintype.card_fin, Fintype.card_coe]

theorem zero_mem_boxSums (N : ℕ) : (0 : Λ) ∈ boxSums S N :=
  Finset.mem_image.2 ⟨fun _ => 0, Finset.mem_univ _, by simp⟩

theorem add_mem_boxSums {N : ℕ} {v s : Λ} (hv : v ∈ boxSums S N) (hs : s ∈ S) :
    v + s ∈ boxSums S (N + 1) := by
  obtain ⟨f, -, rfl⟩ := Finset.mem_image.1 hv
  refine Finset.mem_image.2 ⟨fun t => ⟨f t + if t = ⟨s, hs⟩ then 1 else 0, ?_⟩,
    Finset.mem_univ _, ?_⟩
  · have := (f t).2; split <;> omega
  · simp [add_smul, Finset.sum_add_distrib, ite_smul]

theorem exists_pow_lt (k : ℕ) : ∃ N, (N + 1) ^ k < 2 ^ N := by
  have h : ∀ n, 5 ≤ n → n * n < 2 ^ n := fun n hn => by
    induction n, hn using Nat.le_induction with
    | base => norm_num
    | succ n hn ih => rw [pow_succ]; nlinarith
  have h1 := h (k + 5) (by omega)
  refine ⟨2 ^ (k + 5) - 1, ?_⟩
  rw [Nat.sub_add_cancel Nat.one_le_two_pow, ← pow_mul]
  refine Nat.pow_lt_pow_right one_lt_two ?_
  have : (k + 5) * k + 1 ≤ (k + 5) * (k + 5) := by nlinarith
  omega

/-- The boxes grow slower than exponentially, so one of them is less than doubled in the next
step. -/
theorem exists_card_lt (S : Finset Λ) :
    ∃ N, (boxSums S (N + 1)).card < 2 * (boxSums S N).card := by
  by_contra! h
  have key : ∀ N, 2 ^ N ≤ (boxSums S N).card := fun N => by
    induction N with
    | zero => exact Finset.card_pos.2 ⟨0, zero_mem_boxSums 0⟩
    | succ N ih => rw [pow_succ]; have := h N; omega
  obtain ⟨N, hN⟩ := exists_pow_lt S.card
  exact absurd ((key N).trans (card_boxSums_le N)) (not_le.2 hN)

end

variable {K : Type*} [CommRing K] [IsDomain K] {Λ : Type*} [AddCommGroup Λ] [DecidableEq Λ] {q : Kˣ}
  {ω : Λ →+ Λ →+ ℤ}
variable {T : Type*} [Ring T] [Algebra K T] {b : Module.Basis Λ K T}

/-- **The Ore condition** for the quantum torus algebra over an integral domain. -/
theorem exists_ore [UniqueSums Λ] (hb : IsTorus q ω b) (x y : T) (hy : y ≠ 0) :
    ∃ d n : T, d ≠ 0 ∧ d * x = n * y := by
  haveI := noZeroDivisors_of_isTorus hb
  let S := (b.repr x).support ∪ (b.repr y).support
  obtain ⟨N, hN⟩ := exists_card_lt S
  let D : (boxSums S N → K) →ₗ[K] T := Fintype.linearCombination K fun v => b v
  have hD : Function.Injective D := by
    have : LinearIndependent K fun v : boxSums S N => b v :=
      b.linearIndependent.comp _ Subtype.val_injective
    exact linearIndependent_iff_injective_fintypeLinearCombination.1 this
  -- the coefficients of a product lie in the next box
  have supp : ∀ (z : T), (b.repr z).support ⊆ S → ∀ d u, u ∉ boxSums S (N + 1) →
      b.repr (D d * z) u = 0 := by
    intro z hz d u hu
    rw [Fintype.linearCombination_apply, Finset.sum_mul, map_sum, Finsupp.finset_sum_apply]
    refine Finset.sum_eq_zero fun v _ => ?_
    rw [repr_mul hb]
    refine Finset.sum_eq_zero fun v' hv' => Finset.sum_eq_zero fun w hw => if_neg ?_
    rintro rfl
    have e : v' = v := by
      by_contra hne
      refine Finsupp.mem_support_iff.1 hv' ?_
      rw [map_smul, b.repr_self, Finsupp.smul_apply, Finsupp.single_apply, if_neg (Ne.symm hne),
        smul_zero]
    rw [e] at hu
    exact hu (add_mem_boxSums v.2 (hz hw))
  let φ : (boxSums S N → K) × (boxSums S N → K) →ₗ[K] (boxSums S (N + 1) → K) :=
    LinearMap.pi fun u => (Finsupp.lapply (u : Λ) ∘ₗ b.repr.toLinearMap) ∘ₗ
      (LinearMap.mulRight K x ∘ₗ D ∘ₗ LinearMap.fst K _ _
        - LinearMap.mulRight K y ∘ₗ D ∘ₗ LinearMap.snd K _ _)
  have hker : LinearMap.ker φ ≠ ⊥ := fun h => by
    have := LinearMap.finrank_le_finrank_of_injective (LinearMap.ker_eq_bot.1 h)
    rw [Module.finrank_prod, Module.finrank_fintype_fun_eq_card,
      Module.finrank_fintype_fun_eq_card, Fintype.card_coe, Fintype.card_coe] at this
    omega
  obtain ⟨⟨d, n⟩, hdn, hne⟩ := (Submodule.ne_bot_iff _).1 hker
  have e : D d * x = D n * y := by
    rw [← sub_eq_zero, ← b.repr.map_eq_zero_iff]
    ext u
    by_cases hu : u ∈ boxSums S (N + 1)
    · exact congrFun (LinearMap.mem_ker.1 hdn) ⟨u, hu⟩
    · rw [map_sub, Finsupp.sub_apply, supp x Finset.subset_union_left d u hu,
        supp y Finset.subset_union_right n u hu, sub_zero, Finsupp.zero_apply]
  refine ⟨D d, D n, fun h0 => hne ?_, e⟩
  rw [h0, zero_mul] at e
  have hn := (mul_eq_zero.1 e.symm).resolve_right hy
  rw [Prod.mk_eq_zero]
  exact ⟨hD (h0.trans (map_zero D).symm), hD (hn.trans (map_zero D).symm)⟩

/-- The nonzero elements of the quantum torus algebra form an Ore set. -/
theorem nonempty_oreSet [UniqueSums Λ] (hb : IsTorus q ω b) :
    Nonempty (OreLocalization.OreSet (nonZeroDivisors T)) := by
  haveI := noZeroDivisors_of_isTorus hb
  rcases subsingleton_or_nontrivial T with h | h
  · exact ⟨OreLocalization.oreSetOfNoZeroDivisors (fun _ _ => 0) (fun _ _ => 1)
      fun _ _ => Subsingleton.elim _ _⟩
  · have := fun (x : T) (y : nonZeroDivisors T) =>
      exists_ore hb x y (nonZeroDivisors.coe_ne_zero y)
    choose d n hd e using this
    exact ⟨OreLocalization.oreSetOfNoZeroDivisors n
      (fun x y => ⟨d x y, mem_nonZeroDivisors_of_ne_zero (hd x y)⟩) e⟩

end Ore

end MathlibExt.Cluster.QuantumMutation
