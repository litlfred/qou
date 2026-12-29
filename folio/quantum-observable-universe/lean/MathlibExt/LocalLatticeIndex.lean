import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-!
# Standard lattices and their index, without matrices in the statements

Let `O` be a commutative ring, `ϖ ∈ O`, and `K = O[1/ϖ]`.  On `V = Fin N → K`:

* `LocalLattice.L₀`: the lattice `O^N`;
* `LocalLattice.std a`, for `a : ℤ`: the lattice of the `x` with `ϖ ^ ex a i * x i ∈ O`, where
  `ex a i = a / N + [i < a % N]`; so `std 0 = O^N`, `std (a + N) = ϖ⁻¹ std a`, and passing from
  `std a` to `std (a + 1)` divides one coordinate by `ϖ`;
* `LocalLattice.det_mem_integral`: a `K`-linear map that sends the standard basis into `O^N` has
  its determinant in `O`;
* `LocalLattice.eq_of_map_std_eq`: if `ϖ` is not a unit and `O → K` is injective, an automorphism
  whose determinant is the image of a unit of `O` and which sends `std a` onto `std b` has
  `a = b`.  The index of a lattice is well defined.
-/

namespace LocalLattice

variable {O : Type*} [CommRing O] {K : Type*} [CommRing K] [Algebra O K] {N : ℕ}

variable (O K) in
/-- The elements of `O` in `K`. -/
def integral : Submodule O K := LinearMap.range (Algebra.linearMap O K)

theorem mem_integral {x : K} : x ∈ integral O K ↔ ∃ c : O, algebraMap O K c = x := Iff.rfl

theorem mul_mem_integral {x y : K} (hx : x ∈ integral O K) (hy : y ∈ integral O K) :
    x * y ∈ integral O K := by
  obtain ⟨c, rfl⟩ := hx
  obtain ⟨d, rfl⟩ := hy
  exact ⟨c * d, map_mul (algebraMap O K) _ _⟩

variable (O K N) in
/-- The lattice `O^N`. -/
def L₀ : Submodule O (Fin N → K) := Submodule.pi Set.univ fun _ => integral O K

theorem mem_L₀ {x : Fin N → K} : x ∈ L₀ O K N ↔ ∀ i, x i ∈ integral O K := by
  simp [L₀, Submodule.mem_pi]

/-- A `K`-linear map that sends the standard basis into `O^N` has its determinant in `O`. -/
theorem det_mem_integral (h : (Fin N → K) →ₗ[K] (Fin N → K))
    (hh : ∀ j, h (Pi.single j 1) ∈ L₀ O K N) : LinearMap.det h ∈ integral O K := by
  have hc : ∀ i j, ∃ c : O, algebraMap O K c = h (Pi.single j 1) i :=
    fun i j => (mem_L₀.1 (hh j)) i
  let c : Fin N → Fin N → O := fun i j => (hc i j).choose
  have hcs : ∀ i j, algebraMap O K (c i j) = h (Pi.single j 1) i := fun i j => (hc i j).choose_spec
  let h₀ : (Fin N → O) →ₗ[O] (Fin N → O) :=
    LinearMap.pi fun i => ∑ j, c i j • LinearMap.proj j
  refine ⟨LinearMap.det h₀, ?_⟩
  change algebraMap O K _ = _
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix', RingHom.map_det]
  congr 1
  ext i j
  have e : (fun j' => if j' = j then (1 : K) else 0) = Pi.single j 1 := by
    funext j'; simp [Pi.single_apply]
  simp [RingHom.mapMatrix_apply, LinearMap.toMatrix'_apply, e, h₀, ← hcs, Finset.sum_apply,
    FunLike.coe_sum, _root_.sum_apply, Pi.single_apply, apply_ite (algebraMap O K)]

/-- An automorphism that maps the standard basis into `O^N`, and whose inverse does too, has
determinant the image of a unit of `O`, when `O → K` is injective. -/
theorem exists_unit_det (hinj : Function.Injective (algebraMap O K))
    (h : (Fin N → K) ≃ₗ[K] (Fin N → K)) (hh : ∀ j, h (Pi.single j 1) ∈ L₀ O K N)
    (hh' : ∀ j, h.symm (Pi.single j 1) ∈ L₀ O K N) :
    ∃ c : Oˣ, algebraMap O K c = LinearMap.det (h : (Fin N → K) →ₗ[K] (Fin N → K)) := by
  obtain ⟨a, ha⟩ := det_mem_integral _ hh
  obtain ⟨b, hb⟩ := det_mem_integral _ hh'
  change algebraMap O K a = _ at ha
  change algebraMap O K b = _ at hb
  have hab : a * b = 1 := hinj (by
    rw [map_mul, map_one, ha, hb, ← LinearMap.det_comp]
    simp)
  exact ⟨⟨a, b, hab, by rw [mul_comm, hab]⟩, ha⟩

variable (ϖ : O) [IsLocalization.Away ϖ K]

variable (K) in
/-- `ϖ` as a unit of `K`. -/
noncomputable def u : Kˣ := (IsLocalization.Away.algebraMap_isUnit (S := K) ϖ).unit

theorem coe_u : (u K ϖ : K) = algebraMap O K ϖ := rfl

variable (N) in
/-- The exponents of the standard lattice `std a`. -/
def ex (a : ℤ) (i : Fin N) : ℤ := a / N + if (i : ℤ) < a % N then 1 else 0

variable (K N) in
/-- The standard lattice of index `a`. -/
def std (a : ℤ) : Submodule O (Fin N → K) where
  carrier := {x | ∀ i, ((u K ϖ ^ ex N a i : Kˣ) : K) * x i ∈ integral O K}
  add_mem' hx hy i := by rw [Pi.add_apply, mul_add]; exact add_mem (hx i) (hy i)
  zero_mem' i := by rw [Pi.zero_apply, mul_zero]; exact zero_mem _
  smul_mem' c x hx i := by
    rw [Pi.smul_apply, mul_smul_comm]; exact Submodule.smul_mem _ c (hx i)

theorem mem_std {a : ℤ} {x : Fin N → K} :
    x ∈ std K N ϖ a ↔ ∀ i, ((u K ϖ ^ ex N a i : Kˣ) : K) * x i ∈ integral O K := Iff.rfl

variable (K N) in
/-- The diagonal automorphism that carries `O^N` onto `std a`. -/
noncomputable def D (a : ℤ) : (Fin N → K) ≃ₗ[K] (Fin N → K) where
  toFun x i := ((u K ϖ ^ (-ex N a i) : Kˣ) : K) * x i
  invFun x i := ((u K ϖ ^ ex N a i : Kˣ) : K) * x i
  map_add' x y := by funext i; simp [mul_add]
  map_smul' c x := by funext i; simp [mul_left_comm]
  left_inv x := by
    funext i; simp only [← mul_assoc, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero,
      Units.val_one, one_mul]
  right_inv x := by
    funext i; simp only [← mul_assoc, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero,
      Units.val_one, one_mul]

theorem D_apply (a : ℤ) (x : Fin N → K) (i : Fin N) :
    D K N ϖ a x i = ((u K ϖ ^ (-ex N a i) : Kˣ) : K) * x i := rfl

theorem D_symm_apply (a : ℤ) (x : Fin N → K) (i : Fin N) :
    (D K N ϖ a).symm x i = ((u K ϖ ^ ex N a i : Kˣ) : K) * x i := rfl

theorem D_mem_std (a : ℤ) {x : Fin N → K} (hx : x ∈ L₀ O K N) : D K N ϖ a x ∈ std K N ϖ a := by
  intro i
  rw [D_apply, ← mul_assoc, ← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one,
    one_mul]
  exact mem_L₀.1 hx i

theorem D_symm_mem_L₀ (a : ℤ) {x : Fin N → K} (hx : x ∈ std K N ϖ a) :
    (D K N ϖ a).symm x ∈ L₀ O K N := mem_L₀.2 hx

theorem prod_zpow_u (s : Finset (Fin N)) (f : Fin N → ℤ) :
    ∏ i ∈ s, ((u K ϖ ^ f i : Kˣ) : K) = ((u K ϖ ^ (∑ i ∈ s, f i) : Kˣ) : K) := by
  induction s using Finset.induction_on with
  | empty => simp
  | insert j s hj ih => rw [Finset.prod_insert hj, Finset.sum_insert hj, ih, zpow_add,
      Units.val_mul]

/-- The exponents of `std a` add up to `a`. -/
theorem sum_ex (hN : 0 < N) (a : ℤ) : ∑ i, ex N a i = a := by
  have hr0 : 0 ≤ a % N := Int.emod_nonneg a (by omega)
  have hrN : a % N < N := Int.emod_lt_of_pos a (by omega)
  obtain ⟨m, hm⟩ : ∃ m : ℕ, a % N = m := ⟨(a % N).toNat, (Int.toNat_of_nonneg hr0).symm⟩
  have hmN : m < N := by omega
  have hcard : (Finset.univ.filter fun i : Fin N => (i : ℤ) < a % N).card = m := by
    have : (Finset.univ.filter fun i : Fin N => (i : ℤ) < a % N) = Finset.Iio ⟨m, hmN⟩ := by
      ext i; simp [Fin.lt_def, hm]
    rw [this, Fin.card_Iio]
  simp only [ex, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    Finset.sum_boole, hcard, nsmul_eq_mul]
  have := Int.mul_ediv_add_emod a N
  rw [hm] at this
  linarith

theorem det_D (hN : 0 < N) (a : ℤ) :
    LinearMap.det (D K N ϖ a : (Fin N → K) →ₗ[K] (Fin N → K)) = ((u K ϖ ^ (-a) : Kˣ) : K) := by
  have : (D K N ϖ a : (Fin N → K) →ₗ[K] (Fin N → K)) = LinearMap.pi fun i =>
      (((u K ϖ ^ (-ex N a i) : Kˣ) : K) • LinearMap.id).comp (LinearMap.proj i) := by
    ext x i; simp [D_apply]
  rw [this, LinearMap.det_pi]
  simp only [LinearMap.det_ring, LinearMap.smul_apply, LinearMap.id_apply, smul_eq_mul, mul_one]
  rw [prod_zpow_u, Finset.sum_neg_distrib, sum_ex hN]

/-- A power of `ϖ` that is the image of a unit of `O` is `ϖ ^ 0`. -/
theorem eq_zero_of_zpow_eq (hϖ : ¬IsUnit ϖ) (hinj : Function.Injective (algebraMap O K))
    {d : ℤ} {c : Oˣ} (h : ((u K ϖ ^ d : Kˣ) : K) = algebraMap O K c) : d = 0 := by
  rcases lt_trichotomy d 0 with hd | hd | hd
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, -d = (m + 1 : ℕ) := ⟨(-d - 1).toNat, by omega⟩
    have h1 : ((u K ϖ ^ d : Kˣ) : K) * algebraMap O K (ϖ ^ (m + 1)) = 1 := by
      rw [map_pow, ← coe_u, ← Units.val_pow_eq_pow_val, ← Units.val_mul, ← zpow_natCast,
        ← zpow_add, ← hm, add_neg_cancel, zpow_zero, Units.val_one]
    rw [h, ← map_mul, ← map_one (algebraMap O K)] at h1
    have h2 := hinj h1
    exact absurd ((isUnit_pow_iff (by omega)).1 (IsUnit.of_mul_eq_one_right (b := _) _ h2)) hϖ
  · exact hd
  · obtain ⟨m, hm⟩ : ∃ m : ℕ, d = (m + 1 : ℕ) := ⟨(d - 1).toNat, by omega⟩
    rw [hm, zpow_natCast, Units.val_pow_eq_pow_val, coe_u, ← map_pow] at h
    have h2 := hinj h
    exact absurd ((isUnit_pow_iff (by omega)).1 (h2 ▸ c.isUnit)) hϖ

/-- **The index is well defined.**  An automorphism whose determinant is the image of a unit
of `O` and which sends `std a` onto `std b` has `a = b`. -/
theorem eq_of_map_std_eq (hϖ : ¬IsUnit ϖ) (hinj : Function.Injective (algebraMap O K))
    (hN : 0 < N) (g : (Fin N → K) ≃ₗ[K] (Fin N → K))
    (hg : ∃ c : Oˣ, algebraMap O K c = LinearMap.det (g : (Fin N → K) →ₗ[K] (Fin N → K)))
    {a b : ℤ} (hab : (std K N ϖ a).map ((g : (Fin N → K) →ₗ[K] (Fin N → K)).restrictScalars O) =
      std K N ϖ b) : a = b := by
  let h := (D K N ϖ a).trans (g.trans (D K N ϖ b).symm)
  have hgs : ∀ x ∈ std K N ϖ a, g x ∈ std K N ϖ b := fun x hx => hab ▸ Submodule.mem_map_of_mem hx
  have hgs' : ∀ y ∈ std K N ϖ b, g.symm y ∈ std K N ϖ a := by
    intro y hy
    rw [← hab] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    simpa using hx
  have hstd : ∀ j : Fin N, (Pi.single j 1 : Fin N → K) ∈ L₀ O K N := by
    intro j; refine mem_L₀.2 fun i => ⟨if i = j then 1 else 0, ?_⟩
    by_cases hij : i = j
    · subst hij; simp
    · simp [hij]
  obtain ⟨c, hc⟩ := exists_unit_det hinj h
    (fun j => D_symm_mem_L₀ ϖ b (hgs _ (D_mem_std ϖ a (hstd j))))
    (fun j => D_symm_mem_L₀ ϖ a (hgs' _ (D_mem_std ϖ b (hstd j))))
  obtain ⟨c', hc'⟩ := hg
  have hdet : LinearMap.det (h : (Fin N → K) →ₗ[K] (Fin N → K)) =
      ((u K ϖ ^ (b - a) : Kˣ) : K) * algebraMap O K c' := by
    have e1 : (h : (Fin N → K) →ₗ[K] (Fin N → K)) = ((D K N ϖ b).symm : (Fin N → K) →ₗ[K] _) ∘ₗ
        ((g : (Fin N → K) →ₗ[K] _) ∘ₗ (D K N ϖ a : (Fin N → K) →ₗ[K] _)) := rfl
    have e2 : LinearMap.det ((D K N ϖ b).symm : (Fin N → K) →ₗ[K] _) =
        ((u K ϖ ^ b : Kˣ) : K) := by
      have := LinearMap.det_comp ((D K N ϖ b).symm : (Fin N → K) →ₗ[K] _)
        (D K N ϖ b : (Fin N → K) →ₗ[K] _)
      rw [show ((D K N ϖ b).symm : (Fin N → K) →ₗ[K] _) ∘ₗ (D K N ϖ b : (Fin N → K) →ₗ[K] _) =
        LinearMap.id by ext; simp, LinearMap.det_id, det_D ϖ hN] at this
      have h' := congrArg (· * ((u K ϖ ^ b : Kˣ) : K)) this
      simp only [one_mul, mul_assoc, ← Units.val_mul, ← zpow_add, neg_add_cancel, zpow_zero,
        Units.val_one, mul_one] at h'
      exact h'.symm
    rw [e1, LinearMap.det_comp, LinearMap.det_comp, e2, det_D ϖ hN, ← hc', sub_eq_add_neg,
      zpow_add, Units.val_mul]
    ring
  have key : ((u K ϖ ^ (b - a) : Kˣ) : K) = algebraMap O K (c * c'⁻¹ : Oˣ) := by
    rw [Units.val_mul, map_mul, hc, hdet, mul_assoc, ← map_mul, ← Units.val_mul, mul_inv_cancel,
      Units.val_one, map_one, mul_one]
  have := eq_zero_of_zpow_eq ϖ hϖ hinj key
  omega

end LocalLattice
