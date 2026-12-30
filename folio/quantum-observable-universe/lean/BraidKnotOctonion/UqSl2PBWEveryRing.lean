import BraidKnotOctonion.QuantumSl2PBW

/-!
# The PBW basis of `U_q(sl₂)` over every commutative ring, and the graded algebra

`R` is a commutative ring, `q ∈ Rˣ` and `c ∈ R`; `U = Uq q c` is `U_q(sl₂)` with
`E F = F E + c (K − K⁻¹)`. There is no hypothesis on `q` or `c`: `q` may be a root of unity.

* `basis`: the monomials `F^i E^j Kⁿ` are an `R`-basis of `U`.
* `mon_mul`: the product of two monomials is a power of `q²` times the monomial with added
  exponents, up to monomials of lower degree `i + j`.
* `graded_commutative_iff`: the associated graded algebra is commutative exactly when `q² = 1`.

The proof of independence. `U` acts on the free module on the symbols `(i, j, n)` by the formulas
for left multiplication, and `F^i E^j Kⁿ` sends `(0, 0, 0)` to `(i, j, n)`. The relations are
checked on the symbols. The one computation is `E F^i = F^i E + c (s_i(q⁻²) F^{i-1} K − …)`, with
`s_i(u) = 1 + u + ⋯ + u^{i−1}`, and it uses only `s_{i+1}(u) = s_i(u) + u^i`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Prop. VI.1.4 (PBW basis)
-/

namespace QOU.UqSl2.EveryRing

open QOU.UqSl2

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-- `q^{2m}`, `m ∈ ℤ`. -/
def qq (m : ℤ) : R := ((q ^ (2 * m) : Rˣ) : R)

theorem qq_add (m n : ℤ) : qq q (m + n) = qq q m * qq q n := by
  rw [qq, mul_add, zpow_add, Units.val_mul]; rfl

@[simp] theorem qq_zero : qq q 0 = 1 := by simp [qq]

theorem qq_one : qq q 1 = q2 q := by
  rw [qq, q2]; norm_cast

theorem qq_neg_one : qq q (-1) = q2i q := by
  rw [qq, q2i, show (2 * -1 : ℤ) = -((2 : ℕ) : ℤ) by norm_num, zpow_neg, zpow_natCast]

/-- `1 + u + ⋯ + u^{i−1}` for `u = q^{2e}`. -/
def geo (e : ℤ) (i : ℕ) : R := ∑ k ∈ Finset.range i, qq q (e * k)

@[simp] theorem geo_zero (e : ℤ) : geo q e 0 = 0 := by simp [geo]

theorem geo_succ (e : ℤ) (i : ℕ) : geo q e (i + 1) = geo q e i + qq q (e * i) :=
  Finset.sum_range_succ _ _

/-- The symbols `(i, j, n)` for the monomials `F^i E^j Kⁿ`. -/
abbrev Idx := ℕ × ℕ × ℤ

variable (R) in
/-- The basis vector of a symbol. -/
abbrev e (i j : ℕ) (n : ℤ) : Idx →₀ R := Finsupp.single (i, j, n) 1

/-- The linear map with prescribed values on the symbols. -/
def op (f : ℕ → ℕ → ℤ → Idx →₀ R) : Module.End R (Idx →₀ R) :=
  Finsupp.linearCombination R fun x : Idx => f x.1 x.2.1 x.2.2

@[simp] theorem op_e (f : ℕ → ℕ → ℤ → Idx →₀ R) (i j : ℕ) (n : ℤ) : op f (e R i j n) = f i j n := by
  simp [op, e, Finsupp.linearCombination_single]

theorem end_ext {f g : Module.End R (Idx →₀ R)} (h : ∀ i j n, f (e R i j n) = g (e R i j n)) :
    f = g :=
  Finsupp.lhom_ext' fun x => LinearMap.ext_ring (h x.1 x.2.1 x.2.2)

/-- Left multiplication by `F`. -/
def aF : Module.End R (Idx →₀ R) := op fun i j n => e R (i + 1) j n
/-- Left multiplication by `K`. -/
def aK : Module.End R (Idx →₀ R) := op fun i j n => qq q (j - i) • e R i j (n + 1)
/-- Left multiplication by `K⁻¹`. -/
def aKi : Module.End R (Idx →₀ R) := op fun i j n => qq q (i - j) • e R i j (n - 1)
/-- The terms of lower degree in the left multiplication by `E`. -/
def low (i j : ℕ) (n : ℤ) : Idx →₀ R :=
  c • ((geo q (-1) i * qq q j) • e R (i - 1) j (n + 1) - (geo q 1 i * qq q (-j)) • e R (i - 1) j (n - 1))
/-- Left multiplication by `E`. -/
def aE : Module.End R (Idx →₀ R) := op fun i j n => e R i (j + 1) n + low q c i j n

@[simp] theorem low_zero (j : ℕ) (n : ℤ) : low q c 0 j n = 0 := by simp [low]

@[simp] theorem aF_e (i j : ℕ) (n : ℤ) : aF (e R i j n) = e R (i + 1) j n := op_e _ _ _ _
@[simp] theorem aK_e (i j : ℕ) (n : ℤ) : aK q (e R i j n) = qq q (j - i) • e R i j (n + 1) := op_e _ _ _ _
@[simp] theorem aKi_e (i j : ℕ) (n : ℤ) : aKi q (e R i j n) = qq q (i - j) • e R i j (n - 1) := op_e _ _ _ _
@[simp] theorem aE_e (i j : ℕ) (n : ℤ) : aE q c (e R i j n) = e R i (j + 1) n + low q c i j n := op_e _ _ _ _

theorem rel_KKi : aK q * aKi q = 1 := end_ext fun i j n => by
  rw [Module.End.mul_apply, aKi_e, map_smul, aK_e, smul_smul, ← qq_add, sub_add_cancel]
  simp

theorem rel_KiK : aKi q * aK q = 1 := end_ext fun i j n => by
  rw [Module.End.mul_apply, aK_e, map_smul, aKi_e, smul_smul, ← qq_add, add_sub_cancel_right]
  simp

theorem rel_KF : aK q * aF = q2i q • (aF * aK q) := end_ext fun i j n => by
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, aF_e, aK_e, aK_e, map_smul,
    aF_e, smul_smul, ← qq_neg_one, ← qq_add]
  congr 2; push_cast; ring

theorem rel_KE : aK q * aE q c = q2 q • (aE q c * aK q) := end_ext fun i j n => by
  rw [LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply, aE_e, aK_e, map_add, aK_e,
    map_smul, aE_e, smul_add, smul_add, smul_smul, ← qq_one, ← qq_add]
  congr 1
  · congr 2; push_cast; ring
  · cases i with
    | zero => simp
    | succ i =>
      simp only [low, map_smul, map_sub, aK_e, Nat.add_sub_cancel, smul_sub, smul_smul]
      rw [show n + 1 - 1 = n - 1 + 1 by ring,
        show ((j : ℤ) - i) = 1 + (j - (i + 1 : ℕ)) by push_cast; ring, qq_add]
      congr 2 <;> ring

theorem rel_EF : aE q c * aF = aF * aE q c + c • (aK q - aKi q) := end_ext fun i j n => by
  rw [LinearMap.add_apply, LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply,
    Module.End.mul_apply, aF_e, aE_e, aE_e, map_add, aF_e, aK_e, aKi_e, add_assoc]
  congr 1
  have h1 : qq q (-1 * (i : ℤ)) * qq q j = qq q (j - i) := by rw [← qq_add]; congr 1; ring
  have h2 : qq q (1 * (i : ℤ)) * qq q (-j) = qq q (i - j) := by rw [← qq_add]; congr 1; ring
  cases i with
  | zero =>
    simp only [low_zero, map_zero, zero_add]
    simp [low, geo_succ]
  | succ i =>
    simp only [low, map_smul, map_sub, aF_e, Nat.add_sub_cancel]
    rw [geo_succ q (-1) (i + 1), geo_succ q 1 (i + 1), add_mul, add_mul, h1, h2, ← smul_add]
    module

/-- The action of `U` on the free module on the symbols. -/
def rep : Uq q c →ₐ[R] Module.End R (Idx →₀ R) :=
  lift q c (aE q c) aF (aK q) (aKi q) (rel_KKi q) (rel_KiK q) (rel_KE q c) (rel_KF q) (rel_EF q c)

@[simp] theorem rep_E : rep q c (E q c) = aE q c := by simp [rep]
@[simp] theorem rep_F : rep q c (F q c) = aF := by simp [rep]
@[simp] theorem rep_K : rep q c (K q c) = aK q := by simp [rep]
@[simp] theorem rep_Kinv : rep q c (Kinv q c) = aKi q := by simp [rep]

theorem rep_Kz (m : ℤ) (i j : ℕ) (n : ℤ) :
    rep q c (Kz q c m) (e R i j n) = qq q (m * (j - i)) • e R i j (n + m) := by
  induction m using Int.induction_on with
  | zero => simp [Kz]
  | succ m ih =>
    rw [← K_mul_Kz, map_mul, Module.End.mul_apply, ih, map_smul, rep_K, aK_e, smul_smul, ← qq_add]
    congr 2 <;> ring
  | pred m ih =>
    rw [← Kinv_mul_Kz, map_mul, Module.End.mul_apply, ih, map_smul, rep_Kinv, aKi_e, smul_smul,
      ← qq_add]
    congr 2 <;> ring

/-- The monomial `F^i E^j Kⁿ`. -/
def mon (x : Idx) : Uq q c := F q c ^ x.1 * E q c ^ x.2.1 * Kz q c x.2.2

/-- The coordinates of an element of `U`. -/
def coord : Uq q c →ₗ[R] Idx →₀ R := LinearMap.applyₗ (e R 0 0 0) ∘ₗ (rep q c).toLinearMap

theorem coord_apply (u : Uq q c) : coord q c u = rep q c u (e R 0 0 0) := rfl

theorem coord_mul (u v : Uq q c) : coord q c (u * v) = rep q c u (coord q c v) := by
  rw [coord_apply, map_mul]; rfl

theorem rep_F_pow (k i j : ℕ) (n : ℤ) : rep q c (F q c ^ k) (e R i j n) = e R (i + k) j n := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ', map_mul, Module.End.mul_apply, ih, rep_F, aF_e]; rfl

theorem rep_E_pow (k j : ℕ) (n : ℤ) : rep q c (E q c ^ k) (e R 0 j n) = e R 0 (j + k) n := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ', map_mul, Module.End.mul_apply, ih, rep_E, aE_e, low_zero, add_zero]; rfl

theorem coord_mon (x : Idx) : coord q c (mon q c x) = Finsupp.single x 1 := by
  obtain ⟨i, j, n⟩ := x
  rw [mon, mul_assoc, coord_mul, coord_mul, coord_apply, rep_Kz, map_smul, rep_E_pow, map_smul,
    rep_F_pow]
  simp

theorem independent : LinearIndependent R (mon q c) := by
  refine LinearIndependent.of_comp (coord q c) ?_
  have : (coord q c : Uq q c → Idx →₀ R) ∘ mon q c = Finsupp.basisSingleOne (R := R) := by
    funext x; simp [coord_mon]
  rw [this]
  exact Finsupp.basisSingleOne.linearIndependent

theorem Kz_mul_E_pow (n : ℤ) (j : ℕ) :
    ∃ r : R, Kz q c n * E q c ^ j = r • (E q c ^ j * Kz q c n) := by
  obtain ⟨s, hs⟩ := E_Kz q c (-n)
  have h1 : Kz q c n * Kz q c (-n) = 1 := by
    rw [Kz, Kz, ← Units.val_mul, ← zpow_add]; simp
  have h2 : Kz q c (-n) * Kz q c n = 1 := by
    rw [Kz, Kz, ← Units.val_mul, ← zpow_add]; simp
  have h : Kz q c n * E q c = s • (E q c * Kz q c n) := by
    calc Kz q c n * E q c = Kz q c n * (E q c * Kz q c (-n)) * Kz q c n := by
          rw [mul_assoc, mul_assoc, h2, mul_one]
      _ = s • (E q c * Kz q c n) := by
          rw [hs, mul_smul_comm, ← mul_assoc, h1, one_mul, smul_mul_assoc]
  induction j with
  | zero => exact ⟨1, by simp⟩
  | succ j ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨r * s, ?_⟩
    rw [pow_succ, ← mul_assoc, hr, smul_mul_assoc, mul_assoc, h, mul_smul_comm, smul_smul, mul_assoc]

theorem spans : Submodule.span R (Set.range (mon q c)) = ⊤ := by
  rw [eq_top_iff, ← mono_span q c, Submodule.span_le]
  rintro _ ⟨⟨a, n, b⟩, rfl⟩
  obtain ⟨r, hr⟩ := Kz_mul_E_pow q c n b
  change F q c ^ a * Kz q c n * E q c ^ b ∈ _
  rw [mul_assoc, hr, mul_smul_comm, ← mul_assoc]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨(a, b, n), rfl⟩)

/-- **The PBW basis over every commutative ring**: the monomials `F^i E^j Kⁿ`, for every unit `q`
and every `c`. -/
def basis : Module.Basis Idx R (Uq q c) :=
  Module.Basis.mk (independent q c) (spans q c).ge

@[simp] theorem basis_apply (x : Idx) : basis q c x = mon q c x := Module.Basis.mk_apply _ _ x

theorem coord_eq (u : Uq q c) : coord q c u = (basis q c).repr u := by
  have : coord q c = (basis q c).repr.toLinearMap := (basis q c).ext fun x => by
    rw [basis_apply, coord_mon, LinearEquiv.coe_coe, ← basis_apply, Module.Basis.repr_self]
  rw [this]; rfl

theorem coord_injective : Function.Injective (coord q c) := fun u v h =>
  (basis q c).repr.injective (by rwa [← coord_eq, ← coord_eq])

/-! ### The filtration -/

/-- The degree of `F^i E^j Kⁿ` is `i + j`. -/
def deg (x : Idx) : ℕ := x.1 + x.2.1

/-- The span of the monomials of degree less than `d`. -/
def below (d : ℕ) : Submodule R (Uq q c) := Submodule.span R (mon q c '' {x | deg x < d})

theorem mon_mem {x : Idx} {d : ℕ} (h : deg x < d) : mon q c x ∈ below q c d :=
  Submodule.subset_span ⟨x, h, rfl⟩

theorem below_mono {d d' : ℕ} (h : d ≤ d') : below q c d ≤ below q c d' :=
  Submodule.span_mono (Set.image_mono fun _ hx => lt_of_lt_of_le hx h)

theorem coord_below {d : ℕ} {u : Uq q c} (hu : u ∈ below q c d) {x : Idx} (hx : d ≤ deg x) :
    coord q c u x = 0 := by
  induction hu using Submodule.span_induction with
  | mem u hu =>
    obtain ⟨y, hy, rfl⟩ := hu
    rw [coord_mon, Finsupp.single_apply_eq_zero]
    rintro rfl
    exact absurd hx (not_le.2 hy)
  | zero => simp
  | add u v _ _ hu hv => rw [map_add, Finsupp.add_apply, hu, hv, add_zero]
  | smul r u _ hu => rw [map_smul, Finsupp.smul_apply, hu, smul_zero]

/-- Left multiplication by `y` raises the degree by at most `k` if it does so on monomials. -/
theorem mul_below {y : Uq q c} {k : ℕ} (h : ∀ x, y * mon q c x ∈ below q c (deg x + k + 1)) {d : ℕ}
    {u : Uq q c} (hu : u ∈ below q c d) : y * u ∈ below q c (d + k) := by
  induction hu using Submodule.span_induction with
  | mem u hu =>
    obtain ⟨x, hx, rfl⟩ := hu
    exact below_mono q c (by have : deg x < d := hx; omega) (h x)
  | zero => simp
  | add u v _ _ hu hv => rw [mul_add]; exact add_mem hu hv
  | smul r u _ hu => rw [mul_smul_comm]; exact Submodule.smul_mem _ _ hu

theorem F_pow_mul_mon (k i j : ℕ) (n : ℤ) :
    F q c ^ k * mon q c (i, j, n) = mon q c (i + k, j, n) :=
  coord_injective q c (by rw [coord_mul, coord_mon, coord_mon, rep_F_pow])

theorem Kz_mul_mon (m : ℤ) (i j : ℕ) (n : ℤ) :
    Kz q c m * mon q c (i, j, n) = qq q (m * (j - i)) • mon q c (i, j, n + m) :=
  coord_injective q c (by rw [coord_mul, coord_mon, map_smul, coord_mon, rep_Kz])

theorem E_mul_mon (i j : ℕ) (n : ℤ) :
    E q c * mon q c (i, j, n) - mon q c (i, j + 1, n) ∈ below q c (i + j) := by
  cases i with
  | zero =>
    have : E q c * mon q c (0, j, n) = mon q c (0, j + 1, n) :=
      coord_injective q c (by rw [coord_mul, coord_mon, coord_mon, rep_E, aE_e, low_zero, add_zero])
    rw [this, sub_self]
    exact zero_mem _
  | succ i =>
    have : E q c * mon q c (i + 1, j, n) - mon q c (i + 1, j + 1, n) =
        c • ((geo q (-1) (i + 1) * qq q j) • mon q c (i, j, n + 1) -
          (geo q 1 (i + 1) * qq q (-j)) • mon q c (i, j, n - 1)) :=
      coord_injective q c (by
        rw [map_sub, coord_mul, coord_mon, coord_mon, rep_E, aE_e, map_smul, map_sub, map_smul,
          map_smul, coord_mon, coord_mon, low, add_sub_cancel_left, Nat.add_sub_cancel])
    rw [this]
    refine Submodule.smul_mem _ _ (sub_mem (Submodule.smul_mem _ _ (mon_mem q c ?_))
      (Submodule.smul_mem _ _ (mon_mem q c ?_))) <;> simp [deg]

theorem E_below {d : ℕ} {u : Uq q c} (hu : u ∈ below q c d) : E q c * u ∈ below q c (d + 1) :=
  mul_below q c (fun x => by
    obtain ⟨i, j, n⟩ := x
    have := add_mem (below_mono q c (show i + j ≤ deg (i, j, n) + 1 + 1 by simp only [deg]; omega)
      (E_mul_mon q c i j n)) (mon_mem q c (x := (i, j + 1, n)) (d := deg (i, j, n) + 1 + 1)
        (by simp [deg]; omega))
    simpa using this) hu

theorem E_pow_mul_mon (k i j : ℕ) (n : ℤ) :
    E q c ^ k * mon q c (i, j, n) - mon q c (i, j + k, n) ∈ below q c (i + j + k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h := add_mem (E_below q c ih) (below_mono q c (show i + (j + k) ≤ i + j + k + 1 by omega)
      (E_mul_mon q c i (j + k) n))
    rw [mul_sub, ← mul_assoc, ← pow_succ'] at h
    simpa [add_assoc] using h

theorem F_pow_below (k : ℕ) {d : ℕ} {u : Uq q c} (hu : u ∈ below q c d) :
    F q c ^ k * u ∈ below q c (d + k) :=
  mul_below q c (fun x => by
    obtain ⟨i, j, n⟩ := x
    rw [F_pow_mul_mon]
    exact mon_mem q c (by simp [deg]; omega)) hu

/-- **The product of two monomials**: a power of `q²` times the monomial with added exponents, up to
terms of lower degree. -/
theorem mon_mul (i j : ℕ) (n : ℤ) (i' j' : ℕ) (n' : ℤ) :
    mon q c (i, j, n) * mon q c (i', j', n') -
      qq q (n * (j' - i')) • mon q c (i + i', j + j', n + n') ∈ below q c (i + j + (i' + j')) := by
  have h : mon q c (i, j, n) * mon q c (i', j', n') =
      qq q (n * (j' - i')) • (F q c ^ i * (E q c ^ j * mon q c (i', j', n' + n))) := by
    rw [mon, mul_assoc, Kz_mul_mon, mul_smul_comm, mul_assoc]
  have h1 := F_pow_below q c i (E_pow_mul_mon q c j i' j' (n' + n))
  rw [mul_sub, F_pow_mul_mon] at h1
  rw [h, add_comm i i', add_comm j j', add_comm n n']
  have h2 := Submodule.smul_mem _ (qq q (n * (j' - i')))
    (below_mono q c (show i' + j' + j + i ≤ i + j + (i' + j') by omega) h1)
  have e : ∀ (r : R) (x y : Uq q c), r • (x - y) = r • x - r • y := fun r x y => smul_sub r x y
  rwa [e] at h2

/-- **The graded algebra is commutative exactly when `q² = 1`.** -/
theorem graded_commutative_iff :
    (∀ x y : Idx, mon q c x * mon q c y - mon q c y * mon q c x ∈ below q c (deg x + deg y)) ↔
      (q : R) ^ 2 = 1 := by
  constructor
  · intro h
    have h1 := h (0, 0, 1) (0, 1, 0)
    have a1 := mon_mul q c 0 0 1 0 1 0
    have a2 := mon_mul q c 0 1 0 0 0 1
    have h2 : (qq q 1 - 1) • mon q c (0, 1, 1) ∈ below q c 1 := by
      have := sub_mem (add_mem h1 (below_mono q c (by simp [deg]) a2))
        (below_mono q c (by simp [deg]) a1)
      convert this using 1
      · simp [deg]
      simp only [Nat.cast_zero, Nat.cast_one, sub_zero, mul_one, zero_add, add_zero, zero_mul, qq_zero,
        one_smul]
      rw [sub_smul (qq q 1) (1 : R) (mon q c (0, 1, 1)), one_smul]
      abel
    have h3 := coord_below q c h2 (x := (0, 1, 1)) (by simp [deg])
    rw [map_smul, coord_mon, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one,
      qq_one, sub_eq_zero] at h3
    simpa [q2] using h3
  · rintro h ⟨i, j, n⟩ ⟨i', j', n'⟩
    have hq : ∀ m, qq q m = 1 := fun m => by
      have : q ^ 2 = 1 := Units.ext (by simpa using h)
      rw [qq, zpow_mul, show (q ^ (2 : ℤ) : Rˣ) = q ^ 2 from zpow_natCast q 2, this, one_zpow]; rfl
    have a1 := mon_mul q c i j n i' j' n'
    have a2 := mon_mul q c i' j' n' i j n
    rw [hq, one_smul] at a1 a2
    rw [add_comm i' i, add_comm j' j, add_comm n' n, add_comm (i' + j')] at a2
    have := sub_mem a1 a2
    rwa [sub_sub_sub_cancel_right] at this

end

end QOU.UqSl2.EveryRing
