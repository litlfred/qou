import BraidKnotOctonion.QuantumSl2IrrepEnd
import QOU.LiftingDescent.UqSl2Bialgebra
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix

/-!
# The PBW basis of `U_q(sl₂)`, and separation by the modules `V_{m+1}`

`R` is a commutative ring, `q ∈ Rˣ`, and `U = Uq q c` is `U_q(sl₂)` with
`E F = F E + c (K − K⁻¹)`.

* `mono_span`: the monomials `F^a Kⁿ E^b` (`a, b ∈ ℕ`, `n ∈ ℤ`) span `U`, for all `q` and `c`.
* `separates`: let `c (q − q⁻¹) = 1`, and let `N` be an `R`-module on which every `q^k − 1`,
  `k ≥ 1`, acts injectively. An element of `U ⊗ N` that is zero in `End(V_{m+1}) ⊗ N` for every
  `m` is zero.
* `pbwBasis`: if no `q^k − 1`, `k ≥ 1`, is a zero divisor in `R`, the monomials are a basis of `U`.
* `separates_two`, `separates_three`: under the same hypothesis the modules separate the elements
  of `U ⊗ U` and `U ⊗ U ⊗ U`.

The proof of `separates`. Let `x = Σ F^a Kⁿ E^b ⊗ g(a, n, b)` be zero on all `V_{m+1}`, and let `b`
be the least third index with some `g(a, n, b) ≠ 0`. On the weight vector `v_b` every monomial with
a larger third index is zero, and `F^a Kⁿ E^b v_b = [a]! [m][m−1]⋯[m−b+1] q^{mn} v_a`. The
coordinate at `v_a` gives `Σ_n (qⁿ)^m g(a, n, b) = 0` for every large `m`, and a Vandermonde
elimination gives `g(a, n, b) = 0`.

The hypothesis on `q^k − 1` cannot be dropped: if `q^k = 1` then `K^k − 1` is zero on every
`V_{m+1}`.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Prop. VI.1.4 (PBW basis)
-/

namespace QOU.UqSl2

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg
open scoped TensorProduct

noncomputable section

variable {R : Type*} [CommRing R] (q : Rˣ) (c : R)

/-! ### The monomials span -/

/-- `K` as a unit. -/
def KU : (Uq q c)ˣ := ⟨K q c, Kinv q c, K_Kinv q c, Kinv_K q c⟩

/-- `Kⁿ`, `n ∈ ℤ`. -/
def Kz (n : ℤ) : Uq q c := ((KU q c ^ n : (Uq q c)ˣ) : Uq q c)

lemma K_mul_Kz (n : ℤ) : K q c * Kz q c n = Kz q c (n + 1) := by
  rw [Kz, Kz, add_comm, zpow_add, zpow_one]; rfl

lemma Kinv_mul_Kz (n : ℤ) : Kinv q c * Kz q c n = Kz q c (n - 1) := by
  rw [Kz, Kz, sub_eq_neg_add, zpow_add, zpow_neg_one]; rfl

/-- The monomial `F^a Kⁿ E^b`. -/
def mono (i : ℕ × ℤ × ℕ) : Uq q c := F q c ^ i.1 * Kz q c i.2.1 * E q c ^ i.2.2

lemma Kinv_F : Kinv q c * F q c = q2 q • (F q c * Kinv q c) := by
  have h : Kinv q c * (K q c * F q c) * Kinv q c = q2i q • (Kinv q c * F q c) := by
    rw [K_F, mul_smul_comm, smul_mul_assoc, mul_assoc, mul_assoc, K_Kinv, mul_one]
  rw [← mul_assoc, Kinv_K, one_mul] at h
  rw [h, smul_smul, q2_mul_q2i, one_smul]

lemma E_Kz (n : ℤ) : ∃ r : R, E q c * Kz q c n = r • (Kz q c n * E q c) := by
  have hK : E q c * K q c = q2i q • (K q c * E q c) := by
    rw [K_E, smul_smul, q2i_mul_q2, one_smul]
  have hz : ∀ n, Kz q c (n + 1) = Kz q c n * K q c := fun n => by
    rw [Kz, Kz, zpow_add, zpow_one]; rfl
  have hz' : ∀ n, Kz q c (n - 1) = Kz q c n * Kinv q c := fun n => by
    rw [Kz, Kz, sub_eq_add_neg, zpow_add, zpow_neg_one]; rfl
  induction n using Int.induction_on with
  | zero => exact ⟨1, by simp [Kz]⟩
  | succ n ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨r * q2i q, ?_⟩
    rw [hz, ← mul_assoc, hr, smul_mul_assoc, mul_assoc, hK, mul_smul_comm, smul_smul, mul_assoc]
  | pred n ih =>
    obtain ⟨r, hr⟩ := ih
    refine ⟨r * q2 q, ?_⟩
    rw [hz', ← mul_assoc, hr, smul_mul_assoc, mul_assoc, E_Kinv, mul_smul_comm, smul_smul,
      mul_assoc]

/-- The span of the monomials. -/
def W : Submodule R (Uq q c) := Submodule.span R (Set.range (mono q c))

lemma mono_mem (a : ℕ) (n : ℤ) (b : ℕ) : F q c ^ a * Kz q c n * E q c ^ b ∈ W q c :=
  Submodule.subset_span ⟨(a, n, b), rfl⟩

lemma mul_mem_of {x : Uq q c}
    (h : ∀ a n b, x * (F q c ^ a * Kz q c n * E q c ^ b) ∈ W q c) {y : Uq q c} (hy : y ∈ W q c) :
    x * y ∈ W q c := by
  induction hy using Submodule.span_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact h _ _ _
  | zero => rw [mul_zero]; exact zero_mem _
  | add y z _ _ hy hz => rw [mul_add]; exact add_mem hy hz
  | smul r y _ hy => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hy

lemma F_mul_mem {y : Uq q c} (hy : y ∈ W q c) : F q c * y ∈ W q c :=
  mul_mem_of q c (fun a n b => by
    rw [← mul_assoc, ← mul_assoc, ← pow_succ']; exact mono_mem q c _ _ _) hy

lemma K_mul_mem {y : Uq q c} (hy : y ∈ W q c) : K q c * y ∈ W q c :=
  mul_mem_of q c (fun a n b => by
    induction a with
    | zero => rw [pow_zero, one_mul, ← mul_assoc, K_mul_Kz]; simpa using mono_mem q c 0 (n + 1) b
    | succ a ih =>
      rw [pow_succ', ← mul_assoc, ← mul_assoc, ← mul_assoc, K_F]
      simp only [smul_mul_assoc]
      refine Submodule.smul_mem _ _ ?_
      have := F_mul_mem q c ih
      simpa only [mul_assoc] using this) hy

lemma Kinv_mul_mem {y : Uq q c} (hy : y ∈ W q c) : Kinv q c * y ∈ W q c :=
  mul_mem_of q c (fun a n b => by
    induction a with
    | zero =>
      rw [pow_zero, one_mul, ← mul_assoc, Kinv_mul_Kz]; simpa using mono_mem q c 0 (n - 1) b
    | succ a ih =>
      rw [pow_succ', ← mul_assoc, ← mul_assoc, ← mul_assoc, Kinv_F]
      simp only [smul_mul_assoc]
      refine Submodule.smul_mem _ _ ?_
      have := F_mul_mem q c ih
      simpa only [mul_assoc] using this) hy

lemma E_mul_mem {y : Uq q c} (hy : y ∈ W q c) : E q c * y ∈ W q c :=
  mul_mem_of q c (fun a n b => by
    induction a with
    | zero =>
      obtain ⟨r, hr⟩ := E_Kz q c n
      rw [pow_zero, one_mul, ← mul_assoc, hr, smul_mul_assoc, mul_assoc, ← pow_succ']
      exact Submodule.smul_mem _ _ (by simpa using mono_mem q c 0 n (b + 1))
    | succ a ih =>
      have e : E q c * (F q c ^ (a + 1) * Kz q c n * E q c ^ b) =
          F q c * (E q c * (F q c ^ a * Kz q c n * E q c ^ b)) +
            c • (K q c * (F q c ^ a * Kz q c n * E q c ^ b) -
              Kinv q c * (F q c ^ a * Kz q c n * E q c ^ b)) := by
        rw [pow_succ', ← sub_mul, ← smul_mul_assoc, ← mul_assoc (F q c) (E q c), ← add_mul, ← E_F]
        simp only [mul_assoc]
      rw [e]
      exact add_mem (F_mul_mem q c ih) (Submodule.smul_mem _ _
        (sub_mem (K_mul_mem q c (mono_mem q c _ _ _)) (Kinv_mul_mem q c (mono_mem q c _ _ _))))) hy

/-- **The monomials `F^a Kⁿ E^b` span `U_q(sl₂)`**, for every `q` and `c`. -/
theorem mono_span : Submodule.span R (Set.range (mono q c)) = ⊤ := by
  refine eq_top_iff.mpr fun x hx0 => ?_
  clear hx0
  have hx : ∀ y ∈ W q c, x * y ∈ W q c := by
    obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel q c) x
    induction x using FreeAlgebra.induction with
    | grade0 r => intro y hy; rw [AlgHom.commutes, ← Algebra.smul_def]; exact Submodule.smul_mem _ _ hy
    | grade1 g =>
      intro y hy
      cases g
      · exact E_mul_mem q c hy
      · exact F_mul_mem q c hy
      · exact K_mul_mem q c hy
      · exact Kinv_mul_mem q c hy
    | mul a b ha hb => intro y hy; rw [map_mul, mul_assoc]; exact ha _ (hb _ hy)
    | add a b ha hb => intro y hy; rw [map_add, add_mul]; exact add_mem (ha _ hy) (hb _ hy)
  have h1 : (1 : Uq q c) ∈ W q c := by simpa [Kz] using mono_mem q c 0 0 0
  simpa using hx 1 h1

/-! ### Representations of the algebra -/

variable {q c}

/-- Representation data in an algebra `A` is an algebra map `U → A`, when `c (q − q⁻¹) = 1`. -/
def ofRepIn {a ai : R} (ha : (q : R) = a) (hai : ((q⁻¹ : Rˣ) : R) = ai) (hc : c * (a - ai) = 1)
    {A : Type*} [Ring A] [Algebra R A] (ρ : RepIn a ai A) : Uq q c →ₐ[R] A :=
  lift q c ρ.E ρ.F ρ.Kp ρ.Km ρ.Kp_Km ρ.Km_Kp
    (by
      have h : q2 q = a ^ 2 := by rw [q2, Units.val_pow_eq_pow_val, ha]
      rw [h, ← smul_mul_assoc, ← ρ.KE, mul_assoc, ρ.Km_Kp, mul_one])
    (by
      have h : q2i q = ai ^ 2 := by rw [q2i, ← inv_pow, Units.val_pow_eq_pow_val, hai]
      rw [h, ρ.Kp_F])
    (by rw [← ρ.EF, smul_smul, hc, one_smul]; abel)

section
variable {a ai : R} (ha : (q : R) = a) (hai : ((q⁻¹ : Rˣ) : R) = ai) (hc : c * (a - ai) = 1)
    {A : Type*} [Ring A] [Algebra R A] (ρ : RepIn a ai A)
@[simp] lemma ofRepIn_E : ofRepIn ha hai hc ρ (E q c) = ρ.E := by simp [ofRepIn]
@[simp] lemma ofRepIn_F : ofRepIn ha hai hc ρ (F q c) = ρ.F := by simp [ofRepIn]
@[simp] lemma ofRepIn_K : ofRepIn ha hai hc ρ (K q c) = ρ.Kp := by simp [ofRepIn]
@[simp] lemma ofRepIn_Kinv : ofRepIn ha hai hc ρ (Kinv q c) = ρ.Km := by simp [ofRepIn]
end

variable (hc : c * ((q : R) - ((q⁻¹ : Rˣ) : R)) = 1)

/-- The action of `U` on `V_{m+1}`. -/
def act (m : ℕ) : Uq q c →ₐ[R] Module.End R (V R m) := ofRepIn rfl rfl hc (irrepEnd q.mul_inv m)

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- The product `[m][m−1]⋯[m−b+1]`. -/
def fallQ (q : Rˣ) (m : ℕ) : ℕ → R
  | 0 => 1
  | b + 1 => qintOf (q : R) ((q⁻¹ : Rˣ) : R) (m - b) * fallQ q m b

lemma E_pow_vb (m : ℕ) : ∀ b (hb : b < m + 1),
    (irrepE (q : R) p m ^ b) (vb m ⟨b, hb⟩) = fallQ q m b • vb m ⟨0, by omega⟩ := by
  intro b
  induction b with
  | zero => intro _; simp [fallQ]
  | succ b ih =>
    intro hb
    rw [pow_succ, Module.End.mul_apply, irrepE_vb_succ, map_smul, ih, smul_smul]; rfl

lemma F_pow_vb (m : ℕ) : ∀ a (ha : a < m + 1),
    (irrepF (q : R) p m ^ a) (vb m ⟨0, by omega⟩) = qfactOf (q : R) p a • vb m ⟨a, ha⟩ := by
  intro a
  induction a with
  | zero => intro _; simp [qfactOf]
  | succ a ih =>
    intro ha
    rw [pow_succ', Module.End.mul_apply, ih (by omega), map_smul, irrepF_vb,
      dif_pos (show a < m by omega), smul_smul, qfactOf_succ]

lemma act_Kz_vb (m : ℕ) (n : ℤ) :
    act hc m (Kz q c n) (vb m ⟨0, by omega⟩) = ((q ^ n : Rˣ) : R) ^ m • vb m ⟨0, by omega⟩ := by
  have hz : ∀ n, Kz q c (n + 1) = K q c * Kz q c n := fun n => (K_mul_Kz q c n).symm
  have hz' : ∀ n, Kz q c (n - 1) = Kinv q c * Kz q c n := fun n => (Kinv_mul_Kz q c n).symm
  have hK : act hc m (K q c) (vb m ⟨0, by omega⟩) = (q : R) ^ m • vb m ⟨0, by omega⟩ := by
    rw [act, ofRepIn_K]; exact (irrepKp_vb m _).trans (by simp)
  have hKi : act hc m (Kinv q c) (vb m ⟨0, by omega⟩) = p ^ m • vb m ⟨0, by omega⟩ := by
    rw [act, ofRepIn_Kinv]; exact (irrepKm_vb m _).trans (by simp)
  induction n using Int.induction_on with
  | zero => simp [Kz]
  | succ n ih =>
    rw [hz, map_mul, Module.End.mul_apply, ih, map_smul, hK, smul_smul, zpow_add, zpow_one,
      Units.val_mul, mul_pow]
  | pred n ih =>
    rw [hz', map_mul, Module.End.mul_apply, ih, map_smul, hKi, smul_smul, sub_eq_add_neg, zpow_add,
      zpow_neg_one, Units.val_mul, mul_pow]

/-- The matrix coefficient `u ↦` coordinate of `u v_b` at `v_a`. -/
def coeffAt (m : ℕ) (a b : Fin (m + 1)) : Module.End R (V R m) →ₗ[R] R :=
  LinearMap.proj a ∘ₗ LinearMap.applyₗ (vb m b)

lemma coeffAt_mono_gt (m : ℕ) (a b : Fin (m + 1)) (i : ℕ × ℤ × ℕ) (h : (b : ℕ) < i.2.2) :
    coeffAt m a b (act hc m (mono q c i)) = 0 := by
  have h0 : act hc m (E q c) = irrepE (q : R) p m := by rw [act, ofRepIn_E]; rfl
  change (act hc m (mono q c i)) (vb m b) a = 0
  rw [mono, map_mul, map_pow, h0, Module.End.mul_apply, irrepE_pow_vb m _ b h, map_zero]; rfl

lemma coeffAt_mono_eq (m : ℕ) (a b : Fin (m + 1)) (a' : ℕ) (n : ℤ) :
    coeffAt m a b (act hc m (mono q c (a', n, b))) =
      if a' = a then qfactOf (q : R) p a * (fallQ q m b * ((q ^ n : Rˣ) : R) ^ m) else 0 := by
  have h0 : act hc m (E q c) = irrepE (q : R) p m := by rw [act, ofRepIn_E]; rfl
  have h1 : act hc m (F q c) = irrepF (q : R) p m := by rw [act, ofRepIn_F]; rfl
  change (act hc m (mono q c (a', n, b))) (vb m b) a = _
  rw [mono, map_mul, map_mul, map_pow, map_pow, h0, h1, Module.End.mul_apply, Module.End.mul_apply,
    show vb m b = vb m ⟨b, b.2⟩ from rfl, E_pow_vb, map_smul, act_Kz_vb, smul_smul, map_smul]
  by_cases ha' : a' < m + 1
  · rw [F_pow_vb m a' ha', smul_smul, Pi.smul_apply, vb, Pi.single_apply]
    by_cases h : a' = a
    · subst h; rw [if_pos rfl, if_pos rfl, smul_eq_mul, mul_one, mul_comm]
    · rw [if_neg (fun h' => h (by rw [h'])), if_neg h, smul_zero]
  · rw [irrepF_pow_vb m a' _ (by simp; omega), smul_zero, if_neg (by have := a.2; omega)]; rfl

/-! ### Elimination -/

variable {N : Type*} [AddCommGroup N] [Module R N]

omit [CommRing R] in
/-- **Vandermonde elimination in a module.** If `t_i` and `t_i − t_j` (`i ≠ j`) act injectively and
`Σ t_i^m f_i = 0` for every `m ≥ M`, then every `f_i` is zero. -/
lemma vandermonde_elim {R : Type*} [CommRing R] {N : Type*} [AddCommGroup N] [Module R N]
    {ι : Type*} [DecidableEq ι] (T : Finset ι) (t : ι → R) (M : ℕ)
    (h0 : ∀ i, IsSMulRegular N (t i)) (ht : ∀ i j, i ≠ j → IsSMulRegular N (t i - t j)) :
    ∀ f : ι → N, (∀ m, M ≤ m → ∑ i ∈ T, t i ^ m • f i = 0) → ∀ i ∈ T, f i = 0 := by
  induction T using Finset.induction_on with
  | empty => intro _ _ i hi; exact absurd hi (Finset.notMem_empty i)
  | insert j T hj ih =>
    intro f hf
    have h1 : ∀ i ∈ T, f i = 0 := by
      intro i hi
      have h2 := ih (fun i => (t i - t j) • f i) (fun m hm => by
        have h3 := hf (m + 1) (by omega)
        have h4 := congrArg (t j • ·) (hf m hm)
        rw [Finset.sum_insert hj] at h3 h4
        simp only [smul_add, smul_zero, Finset.smul_sum] at h4
        have h5 := (congrArg₂ (· - ·) h3 h4).trans (sub_zero 0)
        rw [smul_smul, ← pow_succ', add_sub_add_left_eq_sub, ← Finset.sum_sub_distrib] at h5
        rw [← h5]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [smul_smul, smul_smul, ← sub_smul]; congr 1; ring) i hi
      exact (ht i j (by rintro rfl; exact hj hi)) (h2.trans (smul_zero _).symm)
    intro i hi
    rcases Finset.mem_insert.mp hi with rfl | hi
    · have h2 := hf M le_rfl
      rw [Finset.sum_insert hj, Finset.sum_eq_zero fun k hk => by rw [h1 k hk, smul_zero],
        add_zero] at h2
      exact ((h0 i).pow M) (h2.trans (smul_zero _).symm)
    · exact h1 i hi

/-- Every `q^k − 1`, `k ≥ 1`, acts injectively on `N`. -/
def GenericOn (q : Rˣ) (N : Type*) [AddCommGroup N] [Module R N] : Prop :=
  ∀ k : ℕ, 0 < k → IsSMulRegular N ((q : R) ^ k - 1)

lemma isSMulRegular_unit (u : Rˣ) : IsSMulRegular N (u : R) := fun x y h => by
  have := congrArg (((u⁻¹ : Rˣ) : R) • ·) (show (u : R) • x = (u : R) • y from h)
  simpa [smul_smul] using this

lemma GenericOn.zpow_sub (hq : GenericOn q N) {m n : ℤ} (h : m ≠ n) :
    IsSMulRegular N (((q ^ m : Rˣ) : R) - ((q ^ n : Rˣ) : R)) := by
  have key : ∀ {m n : ℤ}, n < m → IsSMulRegular N (((q ^ m : Rˣ) : R) - ((q ^ n : Rˣ) : R)) := by
    intro m n h
    obtain ⟨k, hk⟩ := Int.eq_ofNat_of_zero_le (sub_nonneg.mpr h.le)
    have e : ((q ^ m : Rˣ) : R) - ((q ^ n : Rˣ) : R) = ((q ^ n : Rˣ) : R) * ((q : R) ^ k - 1) := by
      rw [show m = n + (k : ℤ) by omega, zpow_add, zpow_natCast, Units.val_mul,
        Units.val_pow_eq_pow_val]; ring
    rw [e]
    exact (isSMulRegular_unit _).mul (hq k (by omega))
  rcases lt_or_gt_of_ne h with h | h
  · have := key h
    rw [← neg_sub]
    exact fun x y hxy => this (by simpa only [neg_smul, neg_inj] using hxy)
  · exact key h

lemma GenericOn.qint (hq : GenericOn q N) {k : ℕ} (hk : 0 < k) :
    IsSMulRegular N (qintOf (q : R) p k) := by
  refine IsSMulRegular.of_mul (a := (q : R) - p) ?_
  rw [mul_comm, qintOf_mul_sub]
  have := hq.zpow_sub (m := (k : ℤ)) (n := -(k : ℤ)) (by omega)
  rwa [zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val] at this

lemma GenericOn.qfact (hq : GenericOn q N) (n : ℕ) : IsSMulRegular N (qfactOf (q : R) p n) := by
  induction n with
  | zero => exact IsSMulRegular.one (R := R) N
  | succ n ih => rw [qfactOf_succ]; exact ih.mul (hq.qint (by omega))

lemma GenericOn.fall (hq : GenericOn q N) {m : ℕ} : ∀ b ≤ m, IsSMulRegular N (fallQ q m b) := by
  intro b
  induction b with
  | zero => intro _; exact IsSMulRegular.one (R := R) N
  | succ b ih => intro hb; exact (hq.qint (by omega)).mul (ih (by omega))

/-- Coefficients `g(a, n, b) ∈ N` all of whose matrix coefficients vanish are zero. -/
lemma coeff_eq_zero (hq : GenericOn q N) (g : (ℕ × ℤ × ℕ) →₀ N)
    (h : ∀ m a b, g.sum (fun i ν => coeffAt m a b (act hc m (mono q c i)) • ν) = 0) : g = 0 := by
  have main : ∀ b a n, g (a, n, b) = 0 := by
    intro b
    induction b using Nat.strong_induction_on with
    | _ b ih =>
    intro a n
    by_contra hne
    set T : Finset ℤ := g.support.image fun i => i.2.1
    have hn : n ∈ T := Finset.mem_image.mpr ⟨(a, n, b), Finsupp.mem_support_iff.mpr hne, rfl⟩
    refine hne (vandermonde_elim T (fun n => ((q ^ n : Rˣ) : R)) (max a b)
      (fun _ => isSMulRegular_unit _) (fun i j hij => hq.zpow_sub hij) (fun n => g (a, n, b))
      (fun m hm => ?_) n hn)
    have ham : a < m + 1 := by have := le_max_left a b; omega
    have hbm : b < m + 1 := by have := le_max_right a b; omega
    refine ((hq.qfact a).mul (hq.fall b (m := m) (by omega))) ?_
    change _ • _ = _ • _
    rw [smul_zero, Finset.smul_sum, ← h m ⟨a, ham⟩ ⟨b, hbm⟩, Finsupp.sum]
    have hinj : Set.InjOn (fun n : ℤ => ((a, n, b) : ℕ × ℤ × ℕ)) (T : Set ℤ) :=
      fun x _ y _ hxy => by simpa using hxy
    have e1 : ∑ n ∈ T, (qfactOf (q : R) p a * fallQ q m b) • ((q ^ n : Rˣ) : R) ^ m • g (a, n, b) =
        ∑ i ∈ T.image fun n : ℤ => ((a, n, b) : ℕ × ℤ × ℕ),
          coeffAt m ⟨a, ham⟩ ⟨b, hbm⟩ (act hc m (mono q c i)) • g i := by
      rw [Finset.sum_image hinj]
      refine Finset.sum_congr rfl fun n _ => ?_
      rw [coeffAt_mono_eq hc m ⟨a, ham⟩ ⟨b, hbm⟩ a n, if_pos rfl, smul_smul, mul_assoc]
    rw [e1]
    set A := T.image fun n : ℤ => ((a, n, b) : ℕ × ℤ × ℕ)
    refine (Finset.sum_subset (Finset.subset_union_right (s₁ := g.support)) ?_).trans
      (Finset.sum_subset (Finset.subset_union_left (s₂ := A)) ?_).symm
    · rintro ⟨a', n', b'⟩ hi hiA
      have hi' : (a', n', b') ∈ g.support := (Finset.mem_union.mp hi).resolve_right hiA
      rcases lt_trichotomy b' b with hb | rfl | hb
      · rw [ih b' hb a' n', smul_zero]
      · rw [coeffAt_mono_eq hc m ⟨a, ham⟩ ⟨b', hbm⟩ a' n', if_neg, zero_smul]
        rintro rfl
        exact hiA (Finset.mem_image.mpr ⟨n', Finset.mem_image.mpr ⟨(a', n', b'), hi', rfl⟩, rfl⟩)
      · rw [coeffAt_mono_gt hc m ⟨a, ham⟩ ⟨b, hbm⟩ (a', n', b') hb, zero_smul]
    · intro i _ hi
      rw [Finsupp.notMem_support_iff.mp hi, smul_zero]
  exact Finsupp.ext fun i => main _ _ _

variable (q c) in
/-- Every element of `U ⊗ N` is a sum `Σ F^a Kⁿ E^b ⊗ g(a, n, b)`. -/
lemma exists_coeff (x : Uq q c ⊗[R] N) :
    ∃ g : (ℕ × ℤ × ℕ) →₀ N, x = g.sum fun i ν => mono q c i ⊗ₜ[R] ν := by
  induction x with
  | zero => exact ⟨0, by simp⟩
  | add x y hx hy =>
    obtain ⟨g, rfl⟩ := hx
    obtain ⟨g', rfl⟩ := hy
    exact ⟨g + g', (Finsupp.sum_add_index' (fun _ => TensorProduct.tmul_zero _ _)
      (fun _ _ _ => TensorProduct.tmul_add _ _ _)).symm⟩
  | tmul u ν =>
    have hu : u ∈ Submodule.span R (Set.range (mono q c)) := by rw [mono_span]; trivial
    obtain ⟨r, rfl⟩ := (Finsupp.mem_span_range_iff_exists_finsupp).mp hu
    refine ⟨r.mapRange (· • ν) (zero_smul _ _), ?_⟩
    rw [Finsupp.sum_mapRange_index (fun _ => TensorProduct.tmul_zero _ _), Finsupp.sum,
      TensorProduct.sum_tmul]
    exact Finset.sum_congr rfl fun i _ => TensorProduct.smul_tmul _ _ _

/-! ### Separation -/

/-- **The modules `V_{m+1}` separate the elements of `U ⊗ N`** when every `q^k − 1`, `k ≥ 1`, acts
injectively on `N`. -/
theorem separates (hq : GenericOn q N) (x : Uq q c ⊗[R] N)
    (h : ∀ m, (act hc m).toLinearMap.rTensor N x = 0) : x = 0 := by
  obtain ⟨g, rfl⟩ := exists_coeff q c x
  rw [coeff_eq_zero hc hq g fun m a b => ?_, Finsupp.sum_zero_index]
  have h1 := congrArg (fun y => TensorProduct.lid R N ((coeffAt m a b).rTensor N y)) (h m)
  simpa [Finsupp.sum] using h1

/-- A free module inherits the hypothesis from the ring. -/
lemma GenericOn.of_free (hq : GenericOn q R) (N : Type*) [AddCommGroup N] [Module R N]
    [Module.Free R N] : GenericOn q N := fun k hk x y hxy => by
  let b := Module.Free.chooseBasis R N
  refine b.repr.injective (Finsupp.ext fun i => hq k hk ?_)
  have := congrArg (fun z => b.repr z i) hxy
  simpa using this

include hc in
/-- **The PBW basis**: the monomials `F^a Kⁿ E^b` are linearly independent when no `q^k − 1`,
`k ≥ 1`, is a zero divisor. -/
theorem mono_linearIndependent (hq : GenericOn q R) : LinearIndependent R (mono q c) := by
  rw [linearIndependent_iff]
  intro g hg
  refine coeff_eq_zero hc hq g fun m a b => ?_
  have h1 := congrArg (fun y => coeffAt m a b (act hc m y)) hg
  simpa [Finsupp.linearCombination_apply, Finsupp.sum, mul_comm] using h1

/-- The basis `F^a Kⁿ E^b` of `U_q(sl₂)`. -/
def pbwBasis (hq : GenericOn q R) : Module.Basis (ℕ × ℤ × ℕ) R (Uq q c) :=
  Module.Basis.mk (mono_linearIndependent hc hq) (mono_span q c).ge

lemma pbwBasis_apply (hq : GenericOn q R) (i : ℕ × ℤ × ℕ) : pbwBasis hc hq i = mono q c i :=
  Module.Basis.mk_apply _ _ i

/-- **The modules `V_{m+1}` separate the elements of `U_q(sl₂)`.** -/
theorem separates_one (hq : GenericOn q R) (x : Uq q c) (h : ∀ m, act hc m x = 0) : x = 0 := by
  have h1 : x ⊗ₜ[R] (1 : R) = 0 := separates hc hq _ fun m => by
    rw [LinearMap.rTensor_tmul, AlgHom.toLinearMap_apply, h, TensorProduct.zero_tmul]
  simpa using congrArg (TensorProduct.rid R _) h1

/-- The modules `V_{m+1}` separate the elements of `P ⊗ U`, for `P` free. -/
theorem separates_left (hq : GenericOn q R) {P : Type*} [AddCommGroup P] [Module R P]
    [Module.Free R P] (x : P ⊗[R] Uq q c) (h : ∀ m, (act hc m).toLinearMap.lTensor P x = 0) :
    x = 0 := by
  refine (TensorProduct.comm R P (Uq q c)).injective ?_
  rw [map_zero]
  refine separates hc (hq.of_free P) _ fun m => ?_
  have h1 := LinearMap.congr_fun (LinearMap.comm_comp_lTensor_comp_comm_eq (Q := P)
    (act hc m).toLinearMap) (TensorProduct.comm R P (Uq q c) x)
  rw [← h1]
  change TensorProduct.comm R P _ ((act hc m).toLinearMap.lTensor P
    ((TensorProduct.comm R P (Uq q c)).symm (TensorProduct.comm R P (Uq q c) x))) = 0
  rw [LinearEquiv.symm_apply_apply, h m, map_zero]

/-- **Separation for `U ⊗ U`**: an element that is zero on all `V_{m+1} ⊗ V_{m'+1}` is zero. -/
theorem separates_two (hq : GenericOn q R) (x : Uq q c ⊗[R] Uq q c)
    (h : ∀ m m', Algebra.TensorProduct.map (act hc m) (act hc m') x = 0) : x = 0 := by
  haveI : Module.Free R (Uq q c) := Module.Free.of_basis (pbwBasis hc hq)
  refine separates hc (hq.of_free _) x fun m => separates_left hc hq _ fun m' => ?_
  rw [← LinearMap.comp_apply, LinearMap.lTensor_comp_rTensor]
  exact h m m'

/-- Separation for `(U ⊗ U) ⊗ P`, for `P` free. -/
theorem separates_two_left (hq : GenericOn q R) {P : Type*} [AddCommGroup P] [Module R P]
    [Module.Free R P] (x : (Uq q c ⊗[R] Uq q c) ⊗[R] P)
    (h : ∀ m m', (TensorProduct.map (act hc m).toLinearMap (act hc m').toLinearMap).rTensor P x = 0) :
    x = 0 := by
  haveI : Module.Free R (Uq q c) := Module.Free.of_basis (pbwBasis hc hq)
  let e := TensorProduct.assoc R (Uq q c) (Uq q c) P
  refine e.map_eq_zero_iff.mp (separates hc (hq.of_free (Uq q c ⊗[R] P)) (e x) fun m => ?_)
  let e' := TensorProduct.leftComm R (Module.End R (V R m)) (Uq q c) P
  refine e'.map_eq_zero_iff.mp
    (separates hc (hq.of_free (Module.End R (V R m) ⊗[R] P)) _ fun m' => ?_)
  have key : (act hc m').toLinearMap.rTensor (Module.End R (V R m) ⊗[R] P) ∘ₗ
      e'.toLinearMap ∘ₗ (act hc m).toLinearMap.rTensor (Uq q c ⊗[R] P) ∘ₗ e.toLinearMap =
      (TensorProduct.leftComm R (Module.End R (V R m)) (Module.End R (V R m')) P).toLinearMap ∘ₗ
        (TensorProduct.assoc R (Module.End R (V R m)) (Module.End R (V R m')) P).toLinearMap ∘ₗ
        (TensorProduct.map (act hc m).toLinearMap (act hc m').toLinearMap).rTensor P :=
    TensorProduct.ext_threefold fun x y z => rfl
  refine (LinearMap.congr_fun key x).trans ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h, LinearMap.map_zero, LinearMap.map_zero]

/-- **Separation for `(U ⊗ U) ⊗ U`.** -/
theorem separates_three (hq : GenericOn q R) (x : (Uq q c ⊗[R] Uq q c) ⊗[R] Uq q c)
    (h : ∀ m m' m'', Algebra.TensorProduct.map
      (Algebra.TensorProduct.map (act hc m) (act hc m')) (act hc m'') x = 0) : x = 0 := by
  haveI : Module.Free R (Uq q c) := Module.Free.of_basis (pbwBasis hc hq)
  refine separates_left hc hq (P := Uq q c ⊗[R] Uq q c) x fun m'' =>
    separates_two_left hc hq _ fun m m' => ?_
  rw [← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor]
  exact h m m' m''

lemma add_neg_one_smul {M : Type*} [AddCommMonoid M] [Module R M] (y : M) :
    y + (-1 : R) • y = 0 := by
  nth_rewrite 1 [← one_smul R y]
  rw [← add_smul, add_neg_cancel, zero_smul]

/-- A linear map with zero kernel is injective; stated for additive monoids, since over a ring
`−y = (−1) • y`. -/
lemma injective_of_ker {M M' : Type*} [AddCommMonoid M] [Module R M] [AddCommMonoid M']
    [Module R M'] (f : M →ₗ[R] M') (h : ∀ x, f x = 0 → x = 0) : Function.Injective f := by
  intro x y hxy
  have h1 := h (x + (-1 : R) • y) (by rw [map_add, map_smul, hxy, add_neg_one_smul])
  calc x = x + (y + (-1 : R) • y) := by rw [add_neg_one_smul, add_zero]
    _ = (x + (-1 : R) • y) + y := by abel
    _ = y := by rw [h1, zero_add]

end

end QOU.UqSl2
