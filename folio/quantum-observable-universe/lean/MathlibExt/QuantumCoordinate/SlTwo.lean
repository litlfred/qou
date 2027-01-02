import MathlibExt.QuantumStrings
import MathlibExt.PBWCrystal.DividedPower
import MathlibExt.QuantumCasimir.SerreRadical
import Mathlib.Algebra.DirectSum.Module
import Mathlib.LinearAlgebra.Eigenspace.Basic

/-!
# Lusztig's operator `T` on integrable modules of quantum `sl₂`

An integrable module (`IntSl2 q V`) is a `K`-module with operators `E`, `F`, `k = l⁻¹` that satisfy the relations of quantum `sl₂`, with `E` and `F`
locally nilpotent and `k` diagonal with eigenvalues `q^n`. The rank may be infinite.

* `T`: Lusztig's operator `T''_{1}`, which is `∑_j (−q)^j F^{(j)} E^{(j−n)}` on weight `n`;
* `T_string`: its value on `F^{(k)} p` for a highest weight vector `p`; `T_mem`: it maps weight `n` to weight `−n`;
* `T_E`, `T_F`, `T_k`: `T E = −F k T`, `T F = −k⁻¹ E T`, `T k = k⁻¹ T`; `T_surjective`; `T_natural`: `T` commutes with maps of modules.

*Idea.* Every vector is a sum of vectors `F^{(k)} p` with `E p = 0` (`ind_string`). On such a string `T` is computed by one alternating sum of
`q`-binomial coefficients (`sum_string`), and the relations with `E`, `F`, `k` follow.

*Ring.* `K` is a commutative ring and `q` a unit of `K` such that `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units (`Gen q`). No
field and no analysis are used.

-- Ref: [lusztig1993] Lusztig, *Introduction to quantum groups*, 5.2.1–5.2.3
-/

set_option autoImplicit false

namespace MathlibExt.QuantumCoordinate

open QuantumWeight QuantumWeight.QWt QuantumWeight.PBWCrystal UqSl2Mod QuantumStrings Finset

variable {K : Type*} [CommRing K]

/-- The conditions on `q`: `q − q⁻¹` and the quantum integers `[n]`, `n ≥ 1`, are units. -/
structure Gen (q : Kˣ) : Prop where
  sub : IsUnit ((q : K) - ((q⁻¹ : Kˣ) : K))
  int : ∀ n : ℕ, IsUnit (qInt q (n + 1))

/-- `q^n`, `n ∈ ℤ`, in the ring. -/
def pz (q : Kˣ) (n : ℤ) : K := ((q ^ n : Kˣ) : K)

theorem pz_add (q : Kˣ) (m n : ℤ) : pz q (m + n) = pz q m * pz q n := by simp [pz, zpow_add]
@[simp] theorem pz_zero (q : Kˣ) : pz q 0 = 1 := by simp [pz]
theorem pz_mul_neg (q : Kˣ) (n : ℤ) : pz q n * pz q (-n) = 1 := by rw [← pz_add]; simp
theorem pz_neg_mul (q : Kˣ) (n : ℤ) : pz q (-n) * pz q n = 1 := by rw [← pz_add]; simp
theorem pz_nat (q : Kˣ) (n : ℕ) : pz q n = (q : K) ^ n := by simp [pz]
theorem pz_neg_nat (q : Kˣ) (n : ℕ) : pz q (-n) = ((q⁻¹ : Kˣ) : K) ^ n := by simp [pz]
theorem pz_one (q : Kˣ) : pz q 1 = q := by simp [pz]
theorem pz_neg_one (q : Kˣ) : pz q (-1) = ((q⁻¹ : Kˣ) : K) := by simp [pz]

namespace Gen

variable {q : Kˣ} (G : Gen q)
include G

theorem units : Sl2.Units' q := fun n hn => by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'; exact G.int m

theorem intz {m : ℤ} (hm : m ≠ 0) : IsUnit (qIntZ q m) := G.units.int hm

/-- `q^m − q^n` is a unit for `m ≠ n`. -/
theorem sub_pz {m n : ℤ} (h : m ≠ n) : IsUnit (pz q m - pz q n) := by
  have h1 := G.sub.mul (G.intz (sub_ne_zero.2 h))
  rw [sub_mul_qIntZ] at h1
  have h2 : pz q (m - n) - pz q (-(m - n)) = (pz q (-n) * (1 + pz q (-(m - n)))) * (pz q m - pz q n) := by
    have e1 : pz q m = pz q (m - n) * pz q n := by rw [← pz_add]; congr 1; ring
    have e2 := pz_neg_mul q (m - n)
    have e3 := pz_neg_mul q n
    rw [e1]
    linear_combination (-(pz q (m - n) + pz q (-(m - n)) * pz q (m - n) - 1 - pz q (-(m - n)))) * e3 - e2
  exact isUnit_of_mul_isUnit_right (h2 ▸ h1)

end Gen

/-- An integrable module of quantum `sl₂`: `E`, `F` are locally nilpotent, and the module is spanned by weight vectors. -/
structure IntSl2 (q : Kˣ) (V : Type*) [AddCommGroup V] [Module K V] where
  E : Module.End K V
  F : Module.End K V
  k : Module.End K V
  l : Module.End K V
  kl : k * l = 1
  lk : l * k = 1
  kE : k * E = pz q 2 • (E * k)
  kF : k * F = pz q (-2) • (F * k)
  EF : ((q : K) - ((q⁻¹ : Kˣ) : K)) • (E * F - F * E) = k - l
  span : ∀ x : V, x ∈ ⨆ n : ℤ, Module.End.eigenspace k (pz q n)
  nilE : ∀ x : V, ∃ N, (E ^ N) x = 0
  nilF : ∀ x : V, ∃ N, (F ^ N) x = 0

namespace IntSl2

variable {q : Kˣ} {V : Type*} [AddCommGroup V] [Module K V] (S : IntSl2 q V)

/-- Vectors of weight `n`. -/
def W (n : ℤ) : Submodule K V := Module.End.eigenspace S.k (pz q n)

variable {S} in
theorem mem_W {n : ℤ} {x : V} : x ∈ S.W n ↔ S.k x = pz q n • x := Module.End.mem_eigenspace_iff

theorem k_apply {n : ℤ} {x : V} (h : x ∈ S.W n) : S.k x = pz q n • x := mem_W.1 h

theorem l_apply {n : ℤ} {x : V} (h : x ∈ S.W n) : S.l x = pz q (-n) • x := by
  have h1 : S.l (S.k x) = x := by rw [← Module.End.mul_apply, S.lk]; rfl
  rw [S.k_apply h, map_smul] at h1
  calc S.l x = (pz q (-n) * pz q n) • S.l x := by rw [pz_neg_mul, one_smul]
    _ = _ := by rw [mul_smul, h1]

theorem E_mem {n : ℤ} {x : V} (h : x ∈ S.W n) : S.E x ∈ S.W (n + 2) := by
  have h1 := LinearMap.congr_fun S.kE x
  rw [mem_W]
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply h, map_smul, smul_smul] at h1
  rw [h1, ← pz_add, add_comm]

theorem F_mem {n : ℤ} {x : V} (h : x ∈ S.W n) : S.F x ∈ S.W (n - 2) := by
  have h1 := LinearMap.congr_fun S.kF x
  rw [mem_W]
  simp only [Module.End.mul_apply, LinearMap.smul_apply, S.k_apply h, map_smul, smul_smul] at h1
  rw [h1, ← pz_add, neg_add_eq_sub]

variable {S} in
@[elab_as_elim]
theorem ind {P : V → Prop} (x : V) (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y)) (hw : ∀ n, ∀ x ∈ S.W n, P x) : P x :=
  Submodule.iSup_induction (motive := P) (fun n => S.W n) (S.span x) hw h0 ha

/-- Two linear maps that agree on weight vectors are equal. -/
theorem hom_ext {V' : Type*} [AddCommGroup V'] [Module K V'] {f g : V →ₗ[K] V'} (h : ∀ n, ∀ x ∈ S.W n, f x = g x) : f = g :=
  LinearMap.ext fun x => ind (S := S) x (by simp) (fun x y hx hy => by simp [hx, hy]) h

variable (G : Gen q)
include G

theorem E_F {n : ℤ} {x : V} (h : x ∈ S.W n) : S.E (S.F x) = S.F (S.E x) + qIntZ q n • x := by
  have h1 := LinearMap.congr_fun S.EF x
  simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.mul_apply, S.k_apply h, S.l_apply h, ← sub_smul] at h1
  have h2 : ((q : K) - ((q⁻¹ : Kˣ) : K)) • (S.E (S.F x) - S.F (S.E x) - qIntZ q n • x) = 0 := by
    rw [smul_sub, h1, smul_smul, sub_mul_qIntZ]; exact sub_self _
  rw [G.sub.smul_eq_zero, sub_sub, sub_eq_zero] at h2
  exact h2

/-- The underlying structure of `QuantumStrings`. -/
def str : Sl2 q V := ⟨S.E, S.F, S.W, S.E_mem, S.F_mem, S.E_F G⟩

/-- A polynomial in `k` that kills a given sum of vectors of weights `≠ i` and acts by a unit on weight `i`. -/
theorem exists_kill (i : ℤ) {z : V} (hz : z ∈ ⨆ j : {j : ℤ // j ≠ i}, S.W j) :
    ∃ f ∈ Algebra.adjoin K {S.k}, f z = 0 ∧ ∃ u : K, IsUnit u ∧ ∀ y ∈ S.W i, f y = u • y := by
  refine Submodule.iSup_induction (motive := fun z => ∃ f ∈ Algebra.adjoin K {S.k}, f z = 0 ∧
    ∃ u : K, IsUnit u ∧ ∀ y ∈ S.W i, f y = u • y) _ hz ?_ ⟨1, one_mem _, rfl, 1, isUnit_one, fun y _ => (one_smul _ _).symm⟩ ?_
  · rintro ⟨j, hj⟩ x hx
    refine ⟨S.k - algebraMap K _ (pz q j), sub_mem (Algebra.subset_adjoin rfl) (Subalgebra.algebraMap_mem _ _), ?_,
      pz q i - pz q j, G.sub_pz hj.symm, fun y hy => ?_⟩
    · rw [LinearMap.sub_apply, S.k_apply hx, Module.algebraMap_end_apply, sub_self]
    · rw [LinearMap.sub_apply, S.k_apply hy, Module.algebraMap_end_apply, sub_smul]
  · rintro x y ⟨f, hf, hfx, u, hu, hfu⟩ ⟨g, hg, hgx, v, hv, hgv⟩
    have hc : f * g = g * f := by
      have := Algebra.commute_of_mem_adjoin_singleton_of_commute hg ((Commute.refl S.k).symm)
      exact (Algebra.commute_of_mem_adjoin_singleton_of_commute hf this.symm).symm.eq
    refine ⟨f * g, mul_mem hf hg, ?_, u * v, hu.mul hv, fun y hy => ?_⟩
    · rw [map_add, Module.End.mul_apply f g y, hgx, map_zero, add_zero, hc, Module.End.mul_apply, hfx, map_zero]
    · rw [Module.End.mul_apply, hgv y hy, map_smul, hfu y hy, smul_smul, mul_comm]

theorem internal : DirectSum.IsInternal S.W := by
  refine DirectSum.isInternal_submodule_of_iSupIndep_of_iSup_eq_top ?_ (eq_top_iff.2 fun x _ => S.span x)
  intro i
  rw [Submodule.disjoint_def]
  intro x hx hx'
  rw [iSup_subtype'] at hx'
  obtain ⟨f, -, h0, u, hu, h⟩ := S.exists_kill G i hx'
  exact hu.smul_eq_zero.1 ((h x hx).symm.trans h0)

/-- The linear map with given values on weight vectors. -/
noncomputable def glue {V' : Type*} [AddCommGroup V'] [Module K V'] (f : ℤ → V →ₗ[K] V') : V →ₗ[K] V' :=
  (DirectSum.toModule K ℤ V' fun n => (f n).comp (S.W n).subtype).comp
    (LinearEquiv.ofBijective (DirectSum.coeLinearMap S.W) (S.internal G)).symm.toLinearMap

theorem glue_apply {V' : Type*} [AddCommGroup V'] [Module K V'] (f : ℤ → V →ₗ[K] V') {n : ℤ} {x : V} (hx : x ∈ S.W n) :
    S.glue G f x = f n x := by
  have : (LinearEquiv.ofBijective (DirectSum.coeLinearMap S.W) (S.internal G)).symm x
      = DirectSum.lof K ℤ (fun n => S.W n) n ⟨x, hx⟩ := by
    rw [LinearEquiv.symm_apply_eq]; exact (DirectSum.coeLinearMap_of S.W n ⟨x, hx⟩).symm
  simp [glue, this]

end IntSl2

/-! ### Divided powers -/

section Numbers

variable (q : Kˣ)

theorem qFac_mul (a b : ℕ) : qFac q a * qFac q b * qBinom q (a + b) a = qFac q (a + b) := by
  induction h : a + b generalizing a b with
  | zero => obtain ⟨rfl, rfl⟩ : a = 0 ∧ b = 0 := by omega
            simp [qFac, qBinom]
  | succ n ih =>
    rcases a with _ | a
    · obtain rfl : b = n + 1 := by omega
      simp [qFac, qBinom_zero]
    rcases b with _ | b
    · obtain rfl : a = n := by omega
      rw [qBinom_symm q (a + 1) (a + 1) 0 (by omega), qBinom_zero]; simp [qFac]
    obtain rfl : n = a + (b + 1) := by omega
    have h1 := ih a (b + 1) rfl
    have h2 := ih (a + 1) b (by omega)
    have h3 : qFac q (a + (b + 1) + 1) = ((q : K) ^ (a + 1) * qInt q (b + 1) + ((q⁻¹ : Kˣ) : K) ^ (b + 1) * qInt q (a + 1))
        * qFac q (a + (b + 1)) := by
      rw [← qInt_add, show b + 1 + (a + 1) = a + (b + 1) + 1 by omega]; rfl
    rw [qBinom_pascal, h3]
    rw [show qFac q (a + 1) = qInt q (a + 1) * qFac q a from rfl] at h2 ⊢
    rw [show qFac q (b + 1) = qInt q (b + 1) * qFac q b from rfl] at h1 ⊢
    linear_combination (q : K) ^ (a + 1) * qInt q (b + 1) * h2 + ((q⁻¹ : Kˣ) : K) ^ (b + 1) * qInt q (a + 1) * h1

/-- `∑_j (−q)^j [M choose j] [k+j choose M] = (−1)^M q^{M(k+1)}`. -/
theorem sum_string (M k : ℕ) : ∑ j ∈ range (M + 1), (-(q : K)) ^ j * (qBinom q M j * qBinom q (k + j) M) =
    (-1) ^ M * (q : K) ^ (M * (k + 1)) := by
  induction M with
  | zero => simp [qBinom_zero]
  | succ M ih =>
    have hp : ∀ j ≤ M, qBinom q (M + 1) (j + 1) = ((q⁻¹ : Kˣ) : K) ^ (j + 1) * qBinom q M (j + 1) + (q : K) ^ (M - j) * qBinom q M j := by
      intro j hj
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hj
      rw [Nat.add_sub_cancel_left]; exact qBinom_pascal' q j m
    have hq : ∀ j : ℕ, (q : K) ^ j * ((q⁻¹ : Kˣ) : K) ^ j = 1 := fun j => by rw [← mul_pow, qp, one_pow]
    -- split `[M+1 choose j]`
    have h1 : ∑ j ∈ range (M + 1 + 1), (-(q : K)) ^ j * (qBinom q (M + 1) j * qBinom q (k + j) (M + 1)) =
        ∑ j ∈ range (M + 1), (-1) ^ j * qBinom q M j * qBinom q (k + j) (M + 1) -
          ∑ j ∈ range (M + 1), (-1) ^ j * (q : K) ^ (M + 1) * qBinom q M j * qBinom q (k + j + 1) (M + 1) := by
      rw [sum_range_succ', sum_range_succ' (fun j => (-1) ^ j * qBinom q M j * qBinom q (k + j) (M + 1)),
        show ∑ j ∈ range M, (-1) ^ (j + 1) * qBinom q M (j + 1) * qBinom q (k + (j + 1)) (M + 1)
          = ∑ j ∈ range (M + 1), (-1) ^ (j + 1) * qBinom q M (j + 1) * qBinom q (k + (j + 1)) (M + 1) by
          rw [sum_range_succ, qBinom_eq_zero q (Nat.lt_succ_self M)]; ring, add_sub_right_comm, ← sum_sub_distrib]
      congr 1
      · refine sum_congr rfl fun j hj => ?_
        have hj : j ≤ M := by rw [mem_range] at hj; omega
        have e : (q : K) ^ (j + 1) * (q : K) ^ (M - j) = (q : K) ^ (M + 1) := by rw [← pow_add]; congr 1; omega
        rw [hp j hj, neg_pow]
        rw [show k + (j + 1) = k + j + 1 by ring]
        linear_combination (-1) ^ (j + 1) * qBinom q (k + j + 1) (M + 1) * qBinom q M (j + 1) * hq (j + 1) +
          (-1) ^ (j + 1) * qBinom q (k + j + 1) (M + 1) * qBinom q M j * e
      · simp [qBinom_zero]
    rw [h1, ← sum_sub_distrib]
    calc _ = ∑ j ∈ range (M + 1), -(q : K) ^ (k + 1) * ((-(q : K)) ^ j * (qBinom q M j * qBinom q (k + j) M)) := by
          refine sum_congr rfl fun j _ => ?_
          rcases Nat.lt_or_ge (k + j) M with h | h
          · rw [qBinom_eq_zero q h, qBinom_eq_zero q (by omega : k + j < M + 1), qBinom_eq_zero q (by omega : k + j + 1 < M + 1)]
            ring
          · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le h
            have e : (q : K) ^ (M + 1) * (q : K) ^ m = (q : K) ^ (k + 1) * (q : K) ^ j := by
              rw [← pow_add, ← pow_add]; congr 1; omega
            rw [hm, qBinom_pascal', neg_pow]
            linear_combination -(-1) ^ j * qBinom q M j * qBinom q (M + m) (M + 1) * hq (M + 1) -
              (-1) ^ j * qBinom q M j * qBinom q (M + m) M * e
      _ = _ := by rw [← mul_sum, ih]; ring

end Numbers

section Powers

variable {q : Kˣ} (G : Gen q) {A : Type*} [Ring A] [Algebra K A]
include G

theorem Gen.dp_mul (x : A) (a b : ℕ) : dp q x a * dp q x b = qBinom q (a + b) a • dp q x (a + b) := by
  have h := qFac_mul q a b
  have ha := Ring.inverse_mul_cancel _ (isUnit_qFac G.int a)
  have hb := Ring.inverse_mul_cancel _ (isUnit_qFac G.int b)
  have hc := Ring.inverse_mul_cancel _ (isUnit_qFac G.int (a + b))
  rw [dp, dp, dp, smul_mul_smul_comm, ← pow_add, smul_smul]
  congr 1
  linear_combination (-Ring.inverse (qFac q a) * Ring.inverse (qFac q b)) * hc +
    (qBinom q (a + b) a * Ring.inverse (qFac q (a + b))) * (qFac q b * Ring.inverse (qFac q b)) * ha
    + (qBinom q (a + b) a * Ring.inverse (qFac q (a + b))) * hb
    - Ring.inverse (qFac q a) * Ring.inverse (qFac q b) * Ring.inverse (qFac q (a + b)) * h

theorem Gen.dp_eq_zero {x : A} {n m : ℕ} (h : dp q x n = 0) (hm : n ≤ m) : dp q x m = 0 := by
  have h1 : x ^ n = 0 := (isUnit_qFac G.int n).ringInverse.smul_eq_zero.1 h
  rw [dp, pow_eq_zero_of_le hm h1, smul_zero]

end Powers

namespace IntSl2

variable {q : Kˣ} {V : Type*} [AddCommGroup V] [Module K V] (S : IntSl2 q V)

/-- Exchange of `E` and `F`. -/
def swap : IntSl2 q V where
  E := S.F
  F := S.E
  k := S.l
  l := S.k
  kl := S.lk
  lk := S.kl
  kE := hom_ext S fun n x hx => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.F_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
    congr 2; ring
  kF := hom_ext S fun n x hx => by
    simp only [Module.End.mul_apply, LinearMap.smul_apply, S.l_apply (S.E_mem hx), S.l_apply hx, map_smul, smul_smul, ← pz_add]
    congr 2; ring
  EF := by rw [← neg_sub S.k S.l, ← S.EF, ← smul_neg, neg_sub]
  span x := by
    refine ind (S := S) x (zero_mem _) (fun x y hx hy => add_mem hx hy) fun n x hx => ?_
    exact Submodule.mem_iSup_of_mem (-n) (Module.End.mem_eigenspace_iff.2 (S.l_apply hx))
  nilE := S.nilF
  nilF := S.nilE

theorem mem_swap {n : ℤ} {x : V} (h : x ∈ S.W n) : x ∈ S.swap.W (-n) := mem_W.2 (S.l_apply h)

/-- A map given by a locally finite sum. -/
noncomputable def lsum {V' : Type*} [AddCommGroup V'] [Module K V'] (g : ℕ → V →ₗ[K] V')
    (h : ∀ x, ∃ N, ∀ j, N ≤ j → g j x = 0) : V →ₗ[K] V' where
  toFun x := ∑ᶠ j, g j x
  map_add' x y := by
    have hf : ∀ x, (Function.support fun j => g j x).Finite := fun x => by
      obtain ⟨N, hN⟩ := h x
      refine (finite_toSet (range N)).subset fun j hj => ?_
      by_contra hc
      exact hj (hN j (by simpa using hc))
    simp only [map_add]; exact finsum_add_distrib (hf x) (hf y)
  map_smul' c x := by
    have hf : (Function.support fun j => g j x).Finite := by
      obtain ⟨N, hN⟩ := h x
      refine (finite_toSet (range N)).subset fun j hj => ?_
      by_contra hc
      exact hj (hN j (by simpa using hc))
    simp only [map_smul, RingHom.id_apply]; exact (smul_finsum' c hf).symm

theorem lsum_apply {V' : Type*} [AddCommGroup V'] [Module K V'] (g : ℕ → V →ₗ[K] V')
    (h : ∀ x, ∃ N, ∀ j, N ≤ j → g j x = 0) {x : V} {N : ℕ} (hN : ∀ j, N ≤ j → g j x = 0) :
    lsum g h x = ∑ j ∈ range N, g j x :=
  finsum_eq_sum_of_support_subset _ fun j hj => by
    by_contra hc
    exact hj (hN j (by simpa using hc))

/-- `E^{(i)}` for `i ∈ ℤ`, zero for `i < 0`. -/
noncomputable def eZ (i : ℤ) : Module.End K V := if 0 ≤ i then dp q S.E i.toNat else 0

theorem eZ_nat (i : ℕ) : S.eZ i = dp q S.E i := by simp [eZ]
theorem eZ_neg {i : ℤ} (h : i < 0) : S.eZ i = 0 := if_neg (by omega)

section Gen
variable (G : Gen q)
include G

theorem dp_apply_eq_zero {f : Module.End K V} {x : V} {n m : ℕ} (h : dp q f n x = 0) (hm : n ≤ m) : dp q f m x = 0 := by
  have h1 : (f ^ n) x = 0 := (isUnit_qFac G.int n).ringInverse.smul_eq_zero.1 h
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hm
  rw [dp, pow_add, LinearMap.smul_apply, Module.End.mul_apply, h1, map_zero, smul_zero]

theorem dp_apply_one {f : Module.End K V} {x : V} (h : f x = 0) {n : ℕ} (hn : n ≠ 0) : dp q f n x = 0 :=
  dp_apply_eq_zero G (n := 1) (by simp [dp, h]) (by omega)

omit G in
theorem dp_nil {f : Module.End K V} (h : ∀ x, ∃ N, (f ^ N) x = 0) (x : V) : ∃ N, ∀ j, N ≤ j → dp q f j x = 0 := by
  obtain ⟨N, hN⟩ := h x
  refine ⟨N, fun j hj => ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hj
  rw [dp, pow_add, LinearMap.smul_apply, Module.End.mul_apply, hN, map_zero, smul_zero]

omit G in
theorem Tn_nil (n : ℤ) (x : V) : ∃ N, ∀ j : ℕ, N ≤ j → ((-(q : K)) ^ j • (dp q S.F j * S.eZ (j - n))) x = 0 := by
  obtain ⟨N, hN⟩ := dp_nil (q := q) S.nilE x
  refine ⟨N + n.toNat, fun j hj => ?_⟩
  obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - n = i := ⟨((j : ℤ) - n).toNat, by omega⟩
  rw [hi, eZ_nat, LinearMap.smul_apply, Module.End.mul_apply, hN i (by omega), map_zero, smul_zero]

/-- **Lusztig's operator** `T = T''_{i,1}`: on weight `n` it is `∑_j (−q)^j F^{(j)} E^{(j−n)}`. -/
noncomputable def T : Module.End K V :=
  S.glue G fun n => lsum (fun j : ℕ => (-(q : K)) ^ j • (dp q S.F j * S.eZ (j - n))) (S.Tn_nil n)

theorem T_apply {n : ℤ} {x : V} (hx : x ∈ S.W n) {N : ℕ} (hN : ∀ j : ℕ, N ≤ j → S.eZ (j - n) x = 0 ∨ dp q S.F j (S.eZ (j - n) x) = 0) :
    S.T G x = ∑ j ∈ range N, (-(q : K)) ^ j • dp q S.F j (S.eZ (j - n) x) := by
  rw [T, S.glue_apply G _ hx, lsum_apply _ _ (N := N)]
  · rfl
  · intro j hj
    rw [LinearMap.smul_apply, Module.End.mul_apply]
    rcases hN j hj with h | h
    · rw [h, map_zero, smul_zero]
    · rw [h, smul_zero]

/-- `T` commutes with maps of modules. -/
theorem T_natural {V' : Type*} [AddCommGroup V'] [Module K V'] (S' : IntSl2 q V') (φ : V →ₗ[K] V')
    (hE : ∀ x, φ (S.E x) = S'.E (φ x)) (hF : ∀ x, φ (S.F x) = S'.F (φ x)) (hk : ∀ x, φ (S.k x) = S'.k (φ x)) (x : V) :
    φ (S.T G x) = S'.T G (φ x) := by
  have hp : ∀ (f : Module.End K V) (f' : Module.End K V'), (∀ x, φ (f x) = f' (φ x)) → ∀ n x, φ (dp q f n x) = dp q f' n (φ x) := by
    intro f f' h n x
    have : ∀ n x, φ ((f ^ n) x) = (f' ^ n) (φ x) := by
      intro n
      induction n with
      | zero => intro x; rfl
      | succ n ih => intro x; rw [pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply, ih, h]
    simp [dp, this]
  refine ind (S := S) x (by simp) (fun x y hx hy => by simp [hx, hy]) fun n x hx => ?_
  have hx' : φ x ∈ S'.W n := by rw [mem_W, ← hk, S.k_apply hx, map_smul]
  have he : ∀ i : ℤ, φ (S.eZ i x) = S'.eZ i (φ x) := fun i => by
    unfold eZ; split_ifs
    · exact hp _ _ hE _ _
    · simp
  obtain ⟨N, hN⟩ := dp_nil (q := q) S.nilE x
  have h0 : ∀ j : ℕ, N + n.toNat ≤ j → S.eZ (j - n) x = 0 := fun j hj => by
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - n = i := ⟨((j : ℤ) - n).toNat, by omega⟩
    rw [hi, eZ_nat, hN i (by omega)]
  rw [S.T_apply G hx (N := N + n.toNat) fun j hj => Or.inl (h0 j hj),
    S'.T_apply G hx' (N := N + n.toNat) fun j hj => Or.inl (by rw [← he, h0 j hj, map_zero]), map_sum]
  exact sum_congr rfl fun j _ => by rw [map_smul, hp _ _ hF, he]

/-! ### `T` on strings -/

theorem F_dp (m : ℕ) (x : V) : S.F (dp q S.F m x) = qInt q (m + 1) • dp q S.F (m + 1) x :=
  (LinearMap.congr_fun (qInt_smul_dp G.int S.F m) x).symm

theorem E_dp (m : ℕ) (x : V) : S.E (dp q S.E m x) = qInt q (m + 1) • dp q S.E (m + 1) x :=
  (LinearMap.congr_fun (qInt_smul_dp G.int S.E m) x).symm

theorem E_dp_F {N : ℤ} {p : V} (hp : p ∈ S.W N) (h : S.E p = 0) (m : ℕ) :
    S.E (dp q S.F (m + 1) p) = qIntZ q (N - m) • dp q S.F m p := by
  have h1 := (S.str G).E_F_pow hp h m
  change S.E ((S.F ^ (m + 1)) p) = _ • (S.F ^ m) p at h1
  rw [dp, dp, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, h1, smul_smul, smul_smul]
  congr 1
  have h2 := Ring.inverse_mul_cancel _ (isUnit_qFac G.int m)
  have h3 := Ring.inverse_mul_cancel _ (isUnit_qFac G.int (m + 1))
  rw [show qFac q (m + 1) = qInt q (m + 1) * qFac q m from rfl] at h3 ⊢
  linear_combination (-qIntZ q (N - m) * Ring.inverse (qInt q (m + 1) * qFac q m) * qInt q (m + 1)) * h2 +
    qIntZ q (N - m) * Ring.inverse (qFac q m) * h3

omit G in
theorem dp_F_mem {n : ℤ} {x : V} (h : x ∈ S.W n) (m : ℕ) : dp q S.F m x ∈ S.W (n - 2 * m) := by
  refine Submodule.smul_mem _ _ ?_
  induction m with
  | zero => simpa using h
  | succ m ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := S.F_mem ih
    rwa [show n - 2 * (m : ℤ) - 2 = n - 2 * ((m + 1 : ℕ) : ℤ) by push_cast; ring] at this

omit G in
theorem dp_E_mem {n : ℤ} {x : V} (h : x ∈ S.W n) (m : ℕ) : dp q S.E m x ∈ S.W (n + 2 * m) := by
  refine Submodule.smul_mem _ _ ?_
  induction m with
  | zero => simpa using h
  | succ m ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := S.E_mem ih
    rwa [show n + 2 * (m : ℤ) + 2 = n + 2 * ((m + 1 : ℕ) : ℤ) by push_cast; ring] at this

omit S in
theorem qInt_mul_qBinom (M i : ℕ) : qInt q (i + 1) * qBinom q (M + (i + 1)) (i + 1) = qInt q (M + 1) * qBinom q (M + 1 + i) i := by
  have h1 := qFac_mul q (i + 1) M
  have h2 := qFac_mul q i (M + 1)
  rw [show i + 1 + M = M + (i + 1) by omega, show qFac q (i + 1) = qInt q (i + 1) * qFac q i from rfl] at h1
  rw [show i + (M + 1) = M + (i + 1) by omega, show qFac q (M + 1) = qInt q (M + 1) * qFac q M from rfl] at h2
  rw [show M + 1 + i = M + (i + 1) by omega]
  refine ((isUnit_qFac G.int i).mul (isUnit_qFac G.int M)).mul_left_cancel ?_
  linear_combination h1 - h2

/-- `E^{(i)} F^{(b+i)} p = [M+i choose i] F^{(b)} p` for `p` of weight `M + b + i` with `E p = 0`. -/
theorem dp_E_dp_F {p : V} (h : S.E p = 0) (i : ℕ) : ∀ (b M : ℕ), p ∈ S.W ((M + b + i : ℕ) : ℤ) →
    dp q S.E i (dp q S.F (b + i) p) = qBinom q (M + i) i • dp q S.F b p := by
  induction i with
  | zero => intro b M _; simp [qBinom_zero]
  | succ i ih =>
    intro b M hp
    refine (G.int i).smul_left_cancel.1 ?_
    have h1 := LinearMap.congr_fun (qInt_smul_dp G.int S.E i) (dp q S.F (b + (i + 1)) p)
    rw [← dp_mul_self, Module.End.mul_apply, LinearMap.smul_apply, ← add_assoc, S.E_dp_F G hp h, map_smul,
      ih b (M + 1) (by rwa [show M + 1 + b + i = M + b + (i + 1) by omega]),
      show ((M + b + (i + 1) : ℕ) : ℤ) - ((b + i : ℕ) : ℤ) = ((M + 1 : ℕ) : ℤ) by push_cast; ring, qIntZ_natCast, smul_smul] at h1
    rw [← add_assoc, h1, smul_smul, qInt_mul_qBinom G]

/-- `E^{(i)} F^{(k)} p = 0` for `i > k`. -/
theorem dp_E_dp_F_zero {p : V} (h : S.E p = 0) {i k M : ℕ} (hp : p ∈ S.W ((M + k : ℕ) : ℤ)) (hi : k < i) :
    dp q S.E i (dp q S.F k p) = 0 := by
  have h1 := S.dp_E_dp_F G h k 0 M (by simpa using hp)
  obtain ⟨c, hc⟩ : ∃ c, i = c + k := ⟨i - k, by omega⟩
  have h2 := LinearMap.congr_fun (G.dp_mul S.E c k) (dp q S.F k p)
  rw [zero_add] at h1
  rw [Module.End.mul_apply, h1, dp_zero, map_smul, Module.End.one_apply, dp_apply_one G h (by omega), smul_zero] at h2
  have h3 := qFac_mul q c k
  have h4 : IsUnit (qBinom q (c + k) c) := isUnit_of_mul_isUnit_right (h3 ▸ isUnit_qFac G.int (c + k))
  rw [hc]; exact h4.smul_eq_zero.1 h2.symm

theorem dp_F_dp_F (a b : ℕ) (x : V) : dp q S.F a (dp q S.F b x) = qBinom q (a + b) a • dp q S.F (a + b) x :=
  LinearMap.congr_fun (G.dp_mul S.F a b) x

/-- `F^{(n)} p = 0` for `n` larger than the weight of `p`. -/
theorem dp_F_eq_zero {N : ℤ} {p : V} (hp : p ∈ S.W N) (h : S.E p = 0) {n : ℕ} (hn : N < n) : dp q S.F n p = 0 := by
  obtain ⟨k, hk⟩ := S.nilF p
  have := (S.str G).F_pow_eq_zero G.units.regular hp h hk hn
  change (S.F ^ n) p = 0 at this
  rw [dp, LinearMap.smul_apply, this, smul_zero]

/-- **`T` on a string**: `T F^{(k)} p = (−1)^M q^{M(k+1)} F^{(M)} p` for `p` of weight `M + k` with `E p = 0`. -/
theorem T_string {p : V} (h : S.E p = 0) (k M : ℕ) (hp : p ∈ S.W ((M + k : ℕ) : ℤ)) :
    S.T G (dp q S.F k p) = ((-1) ^ M * (q : K) ^ (M * (k + 1))) • dp q S.F M p := by
  have hw := S.dp_F_mem hp k
  rw [show ((M + k : ℕ) : ℤ) - 2 * k = M - k by push_cast; ring] at hw
  have key : ∀ j : ℕ, dp q S.F j (S.eZ (j - ((M : ℤ) - k)) (dp q S.F k p)) =
      if j ≤ M then (qBinom q M j * qBinom q (k + j) M) • dp q S.F M p else 0 := by
    intro j
    rcases lt_or_ge ((j : ℤ) - (M - k)) 0 with hj | hj
    · rw [S.eZ_neg hj, LinearMap.zero_apply, map_zero, qBinom_eq_zero q (by omega : k + j < M)]; simp
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - (M - k) = i := ⟨_, (Int.toNat_of_nonneg hj).symm⟩
    rw [hi, eZ_nat]
    split_ifs with hjM
    · obtain ⟨b, rfl⟩ : ∃ b, k = b + i := ⟨k - i, by omega⟩
      rw [S.dp_E_dp_F G h i b M (by rwa [add_assoc]), map_smul, S.dp_F_dp_F G, smul_smul,
        show j + b = M by omega, show b + i + j = M + i by omega, qBinom_symm q (M + i) i M (by omega), mul_comm]
    · rw [S.dp_E_dp_F_zero G h hp (by omega), map_zero]
  rw [S.T_apply G hw (N := M + 1) fun j hj => Or.inr (by rw [key, if_neg (by omega)]), ← sum_string, sum_smul]
  refine sum_congr rfl fun j hj => ?_
  rw [key, if_pos (by rw [mem_range] at hj; omega), smul_smul]

/-- A weight vector is a sum of vectors `F^{(k)} p` of the same weight with `E p = 0`. -/
theorem ind_string_wt {P : V → Prop} {m : ℤ} {x : V} (hx : x ∈ S.W m) (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y))
    (hs : ∀ (k M : ℕ) (p : V), (M : ℤ) - k = m → p ∈ S.W ((M + k : ℕ) : ℤ) → S.E p = 0 → P (dp q S.F k p)) : P x := by
  obtain ⟨u, hu⟩ := Sl2.strings_exist (S := S.str G) G.units hx S.nilE S.nilF
  rw [← hu.sum, Finsupp.sum]
  refine sum_induction _ P ha h0 fun n _ => ?_
  rcases lt_or_ge ((n : ℤ) + m) 0 with hn | hn
  · rw [hu.zero n hn, map_zero]; exact h0
  obtain ⟨M, hM⟩ : ∃ M : ℕ, (n : ℤ) + m = M := ⟨_, (Int.toNat_of_nonneg hn).symm⟩
  have h1 := hs n M (qFac q n • u n) (by omega) (Submodule.smul_mem _ _ (by
    have := hu.mem n; rwa [show m + 2 * (n : ℤ) = ((M + n : ℕ) : ℤ) by push_cast; omega] at this))
    (by rw [map_smul]; exact (congrArg _ (hu.highest n)).trans (smul_zero _))
  rwa [map_smul, dp, LinearMap.smul_apply, smul_smul, Ring.mul_inverse_cancel _ (isUnit_qFac G.int n), one_smul] at h1

/-- Every vector is a sum of vectors `F^{(k)} p` with `E p = 0`. -/
@[elab_as_elim]
theorem ind_string {P : V → Prop} (x : V) (h0 : P 0) (ha : ∀ x y, P x → P y → P (x + y))
    (hs : ∀ (k M : ℕ) (p : V), p ∈ S.W ((M + k : ℕ) : ℤ) → S.E p = 0 → P (dp q S.F k p)) : P x :=
  ind (S := S) x h0 ha fun _ _ hx => S.ind_string_wt G hx h0 ha fun k M p _ => hs k M p

end Gen

section Gen
variable (G : Gen q)
include G

theorem T_high {n : ℕ} {p : V} (hp : p ∈ S.W n) (h : S.E p = 0) : S.T G p = (-(q : K)) ^ n • dp q S.F n p := by
  have := S.T_string G h 0 n (by simpa using hp)
  rw [dp_zero, Module.End.one_apply] at this
  rw [this, neg_pow (q : K) n, zero_add, mul_one]

theorem T_mem {n : ℤ} {x : V} (hx : x ∈ S.W n) : S.T G x ∈ S.W (-n) := by
  obtain ⟨N, hN⟩ := dp_nil (q := q) S.nilE x
  rw [S.T_apply G hx (N := N + n.toNat) fun j hj => Or.inl ?_]
  · refine Submodule.sum_mem _ fun j _ => Submodule.smul_mem _ _ ?_
    rcases lt_or_ge ((j : ℤ) - n) 0 with hj | hj
    · rw [S.eZ_neg hj, LinearMap.zero_apply, map_zero]; exact zero_mem _
    obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - n = i := ⟨_, (Int.toNat_of_nonneg hj).symm⟩
    have := S.dp_F_mem (S.dp_E_mem hx i) j
    rwa [hi, eZ_nat, show -n = n + 2 * i - 2 * j by omega]
  · obtain ⟨i, hi⟩ : ∃ i : ℕ, (j : ℤ) - n = i := ⟨((j : ℤ) - n).toNat, by omega⟩
    rw [hi, eZ_nat, hN i (by omega)]

theorem T_k (x : V) : S.T G (S.k x) = S.l (S.T G x) := by
  refine ind (S := S) x (by simp) (fun x y hx hy => by simp [hx, hy]) fun n x hx => ?_
  rw [S.k_apply hx, map_smul, S.l_apply (S.T_mem G hx), neg_neg]

theorem T_l (x : V) : S.T G (S.l x) = S.k (S.T G x) := by
  refine ind (S := S) x (by simp) (fun x y hx hy => by simp [hx, hy]) fun n x hx => ?_
  rw [S.l_apply hx, map_smul, S.k_apply (S.T_mem G hx)]

/-- `T F = −K⁻¹ E T`. -/
theorem T_F (x : V) : S.T G (S.F x) = -S.l (S.E (S.T G x)) := by
  refine ind_string (S := S) G x (by simp) (fun x y hx hy => by simp only [map_add, hx, hy, neg_add]) fun k M p hp h => ?_
  rw [S.F_dp G, map_smul, S.T_string G h k M hp]
  rcases M with _ | M
  · rw [S.dp_F_eq_zero G hp h (by push_cast; omega), map_zero, smul_zero, dp_zero, map_smul, Module.End.one_apply, h]; simp
  · have h2 : dp q S.F M p ∈ S.W (((M + 1 + k : ℕ) : ℤ) - 2 * M) := S.dp_F_mem hp M
    rw [S.T_string G h (k + 1) M (by rwa [show M + (k + 1) = M + 1 + k by ring]), map_smul, S.E_dp_F G hp h, map_smul, map_smul,
      S.l_apply h2, show ((M + 1 + k : ℕ) : ℤ) - M = ((k + 1 : ℕ) : ℤ) by push_cast; ring, qIntZ_natCast, smul_smul, smul_smul, smul_smul,
      ← neg_smul]
    congr 1
    have h3 : (q : K) ^ ((M + 1) * (k + 1)) * pz q (-(((M + 1 + k : ℕ) : ℤ) - 2 * M)) = (q : K) ^ (M * (k + 1 + 1)) := by
      rw [← pz_nat, ← pz_nat, ← pz_add]; congr 1; push_cast; ring
    linear_combination -(-1) ^ M * qInt q (k + 1) * h3

/-- `T E = −F K T`. -/
theorem T_E (x : V) : S.T G (S.E x) = -S.F (S.k (S.T G x)) := by
  refine ind_string (S := S) G x (by simp) (fun x y hx hy => by simp only [map_add, hx, hy, neg_add]) fun k M p hp h => ?_
  rw [S.T_string G h k M hp, map_smul, map_smul, S.k_apply (S.dp_F_mem hp M), map_smul, S.F_dp G]
  rcases k with _ | k
  · rw [dp_zero, Module.End.one_apply, h, S.dp_F_eq_zero G hp h (by push_cast; omega)]; simp
  · rw [S.E_dp_F G hp h, show ((M + (k + 1) : ℕ) : ℤ) - k = ((M + 1 : ℕ) : ℤ) by push_cast; ring, qIntZ_natCast, map_smul,
      S.T_string G h k (M + 1) (by rwa [show M + 1 + k = M + (k + 1) by ring]), smul_smul, smul_smul, smul_smul, ← neg_smul]
    congr 1
    have h3 : (q : K) ^ (M * (k + 1 + 1)) * pz q (((M + (k + 1) : ℕ) : ℤ) - 2 * M) = (q : K) ^ ((M + 1) * (k + 1)) := by
      rw [← pz_nat, ← pz_nat, ← pz_add]; congr 1; push_cast; ring
    linear_combination -(-1) ^ (M + 1) * qInt q (M + 1) * h3

/-- `T` is onto. -/
theorem T_surjective : Function.Surjective (S.T G) := by
  intro x
  refine ind_string (S := S) G (P := fun x => ∃ y, S.T G y = x) x ⟨0, map_zero _⟩ ?_ fun k M p hp h => ?_
  · rintro _ _ ⟨a, rfl⟩ ⟨b, rfl⟩; exact ⟨a + b, map_add _ _ _⟩
  · have h1 := S.T_string G h M k (by rwa [add_comm])
    refine ⟨((-1) ^ k * ((q⁻¹ : Kˣ) : K) ^ (k * (M + 1))) • dp q S.F M p, ?_⟩
    rw [map_smul, h1, smul_smul]
    have h2 : ((-1 : K) ^ k) * (-1) ^ k = 1 := by rw [← mul_pow]; simp
    have h3 : ((q⁻¹ : Kˣ) : K) ^ (k * (M + 1)) * (q : K) ^ (k * (M + 1)) = 1 := by rw [← mul_pow, pq, one_pow]
    rw [show (-1 : K) ^ k * ((q⁻¹ : Kˣ) : K) ^ (k * (M + 1)) * ((-1) ^ k * (q : K) ^ (k * (M + 1))) = 1 by
      linear_combination (((q⁻¹ : Kˣ) : K) ^ (k * (M + 1)) * (q : K) ^ (k * (M + 1))) * h2 + h3, one_smul]

/-- `T` on a vector killed by `F`, of weight `−a`. -/
theorem T_low {a : ℕ} {x : V} (hx : x ∈ S.W (-a)) (h : S.F x = 0) : S.T G x = dp q S.E a x := by
  have h0 : ∀ i : ℕ, a < i → dp q S.E i x = 0 := fun i hi => by
    obtain ⟨k, hk⟩ := S.nilE x
    have := (S.str G).swap.F_pow_eq_zero G.units.regular (m := a) hx h hk (n := i) (by exact_mod_cast hi)
    change (S.E ^ i) x = 0 at this
    rw [dp, LinearMap.smul_apply, this, smul_zero]
  have e : ∀ j : ℕ, S.eZ (j - (-a : ℤ)) x = dp q S.E (j + a) x := fun j => by
    rw [show (j : ℤ) - -a = ((j + a : ℕ) : ℤ) by push_cast; ring, eZ_nat]
  rw [S.T_apply G hx (N := 1) fun j hj => Or.inl (by rw [e, h0 _ (by omega)]), sum_range_one, e]
  simp

end Gen

end IntSl2

end MathlibExt.QuantumCoordinate
