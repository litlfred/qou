import MathlibExt.UqSl2CompleteReducibility

/-!
# Weight strings of `U_q(sl₂)`-modules over a commutative ring

Let `R` be a commutative ring and `q ∈ Rˣ` such that `qⁿ − q⁻ⁿ` is a unit for every `n ≥ 1`
(`GenericUnits q`; over a field: `q` is not a root of unity). For a module `M` with `e` and `f`
nilpotent, and a vector `x` of weight `q^λ`, `λ ∈ ℤ`:

* `sub_f_mem_ker_e`: if `λ ≥ 0`, there is `y` of weight `q^{λ+2}` with `e (x − f y) = 0`;
* `eq_f_of_neg`: if `λ < 0`, there is `y` of weight `q^{λ+2}` with `x = f y`.

So weight vectors are reached from highest-weight vectors by `f`. The proof solves
`((q − q⁻¹)² f e + c) y = z` by induction on the `e`-nilpotency of `z` (`exists_solve`); the
scalars `c` that occur are products `(q^{j+1} − q^{−j−1})(q^{μ+j} − q^{−μ−j})`, which are units.

* `hwMapR`: for `e w = 0`, `k w = qⁿ w`, the module map `V_{1,n} → M`, `v_l ↦ f^l w / [l]!`
  (`hwMapR_intertwines`), over a commutative ring.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VI–VII
-/

namespace UqSl2Mod

variable {R : Type*} [CommRing R] {q : Rˣ} {M : Type*} [AddCommGroup M] [Module R M]

local notation "p" => ((q⁻¹ : Rˣ) : R)

variable (q) in
/-- `qⁿ − q⁻ⁿ` is a unit for every `n ≥ 1`. -/
def GenericUnits : Prop := ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - p ^ n)

variable (q) in
/-- `q^a` for `a ∈ ℤ`, as an element of `R`. -/
def qz (a : ℤ) : R := ((q ^ a : Rˣ) : R)

lemma qz_add (a b : ℤ) : qz q (a + b) = qz q a * qz q b := by
  simp only [qz, zpow_add, Units.val_mul]

lemma qz_natCast (n : ℕ) : qz q n = (q : R) ^ n := by simp [qz]

lemma qz_neg_natCast (n : ℕ) : qz q (-n) = p ^ n := by
  rw [qz, zpow_neg, zpow_natCast, ← inv_pow, Units.val_pow_eq_pow_val]

lemma qz_zero : qz q 0 = 1 := by simp [qz]

lemma qz_mul_neg (a : ℤ) : qz q a * qz q (-a) = 1 := by rw [← qz_add, add_neg_cancel, qz_zero]

/-- `q^a − q^b` is a unit for `a ≠ b` of the same parity. -/
lemma GenericUnits.sub (hU : GenericUnits q) {a b : ℤ} (hab : a ≠ b) (h2 : (2 : ℤ) ∣ a - b) :
    IsUnit (qz q a - qz q b) := by
  have key : ∀ {a b : ℤ}, b < a → (2 : ℤ) ∣ a - b → IsUnit (qz q a - qz q b) := by
    intro a b hlt ⟨c, hc⟩
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (show 0 ≤ c by omega)
    have h1 : qz q a - qz q b = qz q (b + n) * ((q : R) ^ n - p ^ n) := by
      rw [mul_sub, ← qz_natCast, ← qz_neg_natCast, ← qz_add, ← qz_add]
      congr 2 <;> omega
    rw [h1]
    exact (Units.isUnit _).mul (hU n (by omega))
  rcases lt_or_gt_of_ne hab with h | h
  · rw [← neg_sub]
    exact (key h (by rw [← neg_sub]; exact (dvd_neg).mpr h2)).neg
  · exact key h h2

namespace QRep

variable (ρ : QRep q M)

/-- `x` has weight `q^a`. -/
def Wt (a : ℤ) (x : M) : Prop := ρ.k x = qz q a • x

variable {ρ}

lemma Wt.kinv {a : ℤ} {x : M} (h : ρ.Wt a x) : ρ.kinv x = qz q (-a) • x := by
  have h1 := congrArg (fun y => qz q (-a) • ρ.kinv y) h
  simp only [kinv_k_apply, map_smul, smul_smul] at h1
  rw [mul_comm (qz q (-a)), qz_mul_neg, one_smul] at h1
  exact h1.symm

lemma Wt.symm {a : ℤ} {x : M} (h : ρ.Wt a x) : ρ.symm.Wt (-a) x := h.kinv

lemma Wt.of_symm {a : ℤ} {x : M} (h : ρ.symm.Wt a x) : ρ.Wt (-a) x := Wt.kinv (ρ := ρ.symm) h

lemma Wt.smul {a : ℤ} {x : M} (h : ρ.Wt a x) (c : R) : ρ.Wt a (c • x) := by
  rw [Wt, map_smul, h, smul_comm]

lemma Wt.add {a : ℤ} {x y : M} (h : ρ.Wt a x) (h' : ρ.Wt a y) : ρ.Wt a (x + y) := by
  rw [Wt, map_add, h, h', smul_add]

lemma Wt.sub {a : ℤ} {x y : M} (h : ρ.Wt a x) (h' : ρ.Wt a y) : ρ.Wt a (x - y) := by
  rw [Wt, map_sub, h, h', smul_sub]

lemma Wt.e {a : ℤ} {x : M} (h : ρ.Wt a x) : ρ.Wt (a + 2) (ρ.e x) := by
  have h1 : ρ.k (ρ.e x) = (q : R) ^ 2 • ρ.e (ρ.k x) := LinearMap.congr_fun ρ.ke x
  rw [Wt, h1, h, map_smul, smul_smul, add_comm, qz_add]
  congr 1

lemma Wt.f {a : ℤ} {x : M} (h : ρ.Wt a x) : ρ.Wt (a - 2) (ρ.f x) := by
  have h1 := (h.symm.e).of_symm
  rwa [show -(-a + 2) = a - 2 by ring] at h1

/-- `(q − q⁻¹)² (e f − f e) x = (q − q⁻¹)(q^a − q^{−a}) x` in weight `a`. -/
lemma Wt.ef {a : ℤ} {x : M} (h : ρ.Wt a x) :
    ((q : R) - p) ^ 2 • ρ.e (ρ.f x) = ((q : R) - p) ^ 2 • ρ.f (ρ.e x) +
      (((q : R) - p) * (qz q a - qz q (-a))) • x := by
  have h1 := congrArg (fun y => ((q : R) - p) • y) (ρ.ef_apply x)
  simp only [h.kinv, show ρ.k x = _ from h] at h1
  linear_combination (norm := module) h1

/-- The scalars `(q^{j+1} − q^{−j−1})(q^{μ+j} − q^{−μ−j})`. -/
def solveC (q : Rˣ) (μ : ℤ) (j : ℕ) : R :=
  (qz q (j + 1) - qz q (-(j + 1))) * (qz q (μ + j) - qz q (-(μ + j)))

lemma solveC_succ (μ : ℤ) (j : ℕ) :
    solveC q μ (j + 1) = solveC q μ j +
      ((q : R) - p) * (qz q (μ + 2 * (j + 1)) - qz q (-(μ + 2 * (j + 1)))) := by
  have h1 : (q : R) = qz q 1 := by simp [qz]
  have h2 : p = qz q (-1) := by simp [qz]
  rw [h1, h2, solveC, solveC]
  simp only [sub_mul, mul_sub, ← qz_add]
  push_cast
  ring_nf

lemma isUnit_solveC (hU : GenericUnits q) {μ : ℤ} (hμ : 0 < μ) (j : ℕ) :
    IsUnit (solveC q μ j) :=
  (hU.sub (by omega) ⟨j + 1, by ring⟩).mul (hU.sub (by omega) ⟨μ + j, by ring⟩)

/-- **The string equation**: for `μ ≥ 1` and `z` of weight `μ + 2j`, killed by a power of `e`,
`(q − q⁻¹)² f e y + c_j y = z` has a solution of the same weight. -/
lemma exists_solve (hU : GenericUnits q) {μ : ℤ} (hμ : 0 < μ) (r : ℕ) :
    ∀ (j : ℕ) (z : M), ρ.Wt (μ + 2 * j) z → (ρ.e ^ r) z = 0 →
      ∃ y, ρ.Wt (μ + 2 * j) y ∧
        ((q : R) - p) ^ 2 • ρ.f (ρ.e y) + solveC q μ j • y = z := by
  induction r with
  | zero =>
    intro j z _ h0
    rw [show z = 0 by simpa using h0]
    exact ⟨0, by simp [Wt], by simp⟩
  | succ r ih =>
    intro j z hz h0
    have hez : ρ.Wt (μ + 2 * (j + 1 : ℕ)) (ρ.e z) := by
      have := hz.e
      rwa [show μ + 2 * (j : ℤ) + 2 = μ + 2 * ((j + 1 : ℕ) : ℤ) by push_cast; ring] at this
    obtain ⟨y', hy', hy''⟩ := ih (j + 1) (((q : R) - p) ^ 2 • ρ.e z) (hez.smul _) (by
      rw [map_smul, ← Module.End.mul_apply, ← pow_succ, h0, smul_zero])
    obtain ⟨u, hu⟩ := isUnit_solveC hU hμ j
    have hfy : ρ.Wt (μ + 2 * j) (ρ.f y') := by
      have := hy'.f
      rwa [show μ + 2 * ((j + 1 : ℕ) : ℤ) - 2 = μ + 2 * j by push_cast; ring] at this
    refine ⟨((u⁻¹ : Rˣ) : R) • (z - ρ.f y'), (hz.sub hfy).smul _, ?_⟩
    have hef := hy'.ef
    have h3 := congrArg ρ.f hy''
    rw [solveC_succ] at h3
    simp only [map_add, map_smul] at h3
    have h4 := congrArg ρ.f hef
    simp only [map_add, map_smul] at h4
    push_cast at h4
    have huu : ((u⁻¹ : Rˣ) : R) * solveC q μ j = 1 := by rw [← hu, Units.inv_mul]
    simp only [map_smul, map_sub]
    linear_combination (norm := module)
      (-((u⁻¹ : Rˣ) : R)) • h3 - ((u⁻¹ : Rˣ) : R) • h4 + huu • z

/-- **Weights `λ ≥ 0`**: subtracting a vector `f y`, a weight vector becomes highest-weight. -/
theorem sub_f_mem_ker_e (hU : GenericUnits q) (he : IsNilpotent ρ.e) {a : ℤ} (ha : 0 ≤ a) {x : M}
    (hx : ρ.Wt a x) : ∃ y, ρ.Wt (a + 2) y ∧ ρ.e (x - ρ.f y) = 0 := by
  obtain ⟨r, hr⟩ := he
  have h0 : ρ.Wt (a + 2 + 2 * (0 : ℕ)) (((q : R) - p) ^ 2 • ρ.e x) := by
    simpa using (hx.e).smul (((q : R) - p) ^ 2)
  obtain ⟨y, hy, h1⟩ := exists_solve hU (show 0 < a + 2 by omega) r 0 _ h0 (by rw [hr]; rfl)
  have hy' : ρ.Wt (a + 2) y := by simpa using hy
  refine ⟨y, hy', ?_⟩
  have hu : IsUnit (((q : R) - p) ^ 2) := by simpa using (hU 1 one_pos).pow 2
  refine hu.smul_left_cancel.mp ?_
  have h2 := hy'.ef
  have hc : solveC q (a + 2) 0 = ((q : R) - p) * (qz q (a + 2) - qz q (-(a + 2))) := by
    simp [solveC, qz]
  rw [hc] at h1
  rw [map_sub, smul_sub, h2, h1, sub_self, smul_zero]

/-- **Weights `λ < 0`**: every weight vector is `f y`. -/
theorem eq_f_of_neg (hU : GenericUnits q) (hf : IsNilpotent ρ.f) {a : ℤ} (ha : a < 0) {x : M}
    (hx : ρ.Wt a x) : ∃ y, ρ.Wt (a + 2) y ∧ x = ρ.f y := by
  obtain ⟨r, hr⟩ := hf
  have h0 : ρ.symm.Wt (-a + 2 * (0 : ℕ)) x := by simpa using hx.symm
  obtain ⟨y, hy, h1⟩ := exists_solve (ρ := ρ.symm) hU (show 0 < -a by omega) r 0 x h0
    (by change (ρ.f ^ r) x = 0; rw [hr]; rfl)
  have hy' : ρ.Wt a y := by simpa using hy.of_symm
  refine ⟨((q : R) - p) ^ 2 • ρ.e y, (hy'.e).smul _, ?_⟩
  have h2 := hy'.ef
  have hc : solveC q (-a) 0 = -(((q : R) - p) * (qz q a - qz q (-a))) := by
    rw [show (q : R) = qz q 1 by simp [qz], show p = qz q (-1) by simp [qz]]
    simp only [solveC, Nat.cast_zero, zero_add, add_zero, neg_neg]
    ring
  rw [hc] at h1
  change ((q : R) - p) ^ 2 • ρ.e (ρ.f y) + _ = x at h1
  rw [map_smul, ← h1, h2, neg_smul, add_neg_cancel_right]

/-! ### The module map generated by a highest-weight vector -/

lemma isUnit_sub_inv (hU : GenericUnits q) : IsUnit ((q : R) - p) := by simpa using hU 1 one_pos

lemma isUnit_qInt (hU : GenericUnits q) {n : ℕ} (hn : 0 < n) : IsUnit (qInt q n) := by
  have h := sub_mul_qInt q n
  exact isUnit_of_mul_isUnit_right (h ▸ hU n hn)

lemma isUnit_qFact (hU : GenericUnits q) (n : ℕ) : IsUnit (qFact q n) := by
  induction n with
  | zero => simp [qFact]
  | succ n ih => rw [qFact]; first
    | exact ih.mul (isUnit_qInt hU (by omega))
    | exact (isUnit_qInt hU (by omega)).mul ih

/-- A highest-weight vector of weight `q^a`, `a < 0`, is `0` when `f` is nilpotent. -/
lemma eq_zero_of_neg (hU : GenericUnits q) (hf : IsNilpotent ρ.f) {a : ℤ} (ha : a < 0) {x : M}
    (hx : ρ.Wt a x) (he : ρ.e x = 0) : x = 0 := by
  obtain ⟨r, hr⟩ := hf
  have h1 := ρ.e_pow_f_pow r x he
  rw [hr, LinearMap.zero_apply, map_zero, smul_zero, ρ.kPoly_eigen hx hx.kinv, smul_smul,
    eq_comm] at h1
  have hc : ∀ r, IsUnit (kPolyC q (qz q a) (qz q (-a)) r) := by
    intro r
    induction r with
    | zero => simp [kPolyC]
    | succ r ih =>
      refine ih.mul ?_
      rw [← qz_neg_natCast, ← qz_natCast, ← qz_add, ← qz_add]
      exact hU.sub (by omega) ⟨-r + a, by ring⟩
  exact ((isUnit_qFact hU r).mul (hc r)).smul_left_cancel.mp (h1.trans (smul_zero _).symm)

lemma e_f_pow_succ_wt {w : M} {n : ℕ} (he : ρ.e w = 0) (hk : ρ.Wt n w) (l : ℕ) :
    ((q : R) - p) • ρ.e ((ρ.f ^ (l + 1)) w) =
      (qInt q (l + 1) * (p ^ l * (q : R) ^ n - (q : R) ^ l * p ^ n)) • (ρ.f ^ l) w := by
  rw [ρ.e_f_pow_succ w he l, ρ.kOp_eigen hk hk.kinv, map_smul, smul_smul, qz_natCast,
    qz_neg_natCast]

lemma Wt.f_pow {a : ℤ} {x : M} (h : ρ.Wt a x) (l : ℕ) : ρ.Wt (a - 2 * l) ((ρ.f ^ l) x) := by
  induction l with
  | zero => simpa using h
  | succ l ih =>
    rw [pow_succ', Module.End.mul_apply]
    have := ih.f
    rwa [show a - 2 * (l : ℤ) - 2 = a - 2 * ((l + 1 : ℕ) : ℤ) by push_cast; ring] at this

theorem f_pow_succ_eq_zero_of_units (hU : GenericUnits q) (hf : IsNilpotent ρ.f) {w : M} {n : ℕ}
    (he : ρ.e w = 0) (hk : ρ.Wt n w) : (ρ.f ^ (n + 1)) w = 0 := by
  refine eq_zero_of_neg hU hf (a := n - 2 * (n + 1 : ℕ)) (by push_cast; omega) (hk.f_pow _) ?_
  refine (isUnit_sub_inv hU).smul_left_cancel.mp ?_
  rw [e_f_pow_succ_wt he hk, mul_comm (p ^ n), sub_self, mul_zero, zero_smul, smul_zero]

variable (ρ) in
/-- `v_l ↦ f^l w / [l]!`, the map `V_{1,n} → M` generated by `w`, over a commutative ring. -/
noncomputable def hwMapR (w : M) (n : ℕ) : (Fin (n + 1) → R) →ₗ[R] M :=
  Fintype.linearCombination R fun l : Fin (n + 1) => Ring.inverse (qFact q l.val) • (ρ.f ^ l.val) w

lemma hwMapR_single (w : M) (n : ℕ) (l : Fin (n + 1)) :
    ρ.hwMapR w n (Pi.single l 1) = Ring.inverse (qFact q l.val) • (ρ.f ^ l.val) w := by
  simp [hwMapR, Fintype.linearCombination_apply_single]

/-- A highest-weight vector `w` of weight `qⁿ` generates a map of modules `V_{1,n} → M`. -/
theorem hwMapR_intertwines (hU : GenericUnits q) (hf : IsNilpotent ρ.f) {w : M} {n : ℕ}
    (he : ρ.e w = 0) (hk : ρ.Wt n w) :
    QIntertwines (V q n (one_mul 1)) ρ (ρ.hwMapR w n) := by
  have hf0 := f_pow_succ_eq_zero_of_units hU hf he hk
  have hfac : ∀ j, qInt q (j + 1) * Ring.inverse (qFact q (j + 1)) = Ring.inverse (qFact q j) := by
    intro j
    have h1 := Ring.mul_inverse_cancel _ (isUnit_qFact hU (j + 1))
    have h2 := Ring.inverse_mul_cancel _ (isUnit_qFact hU j)
    rw [qFact] at h1 ⊢
    linear_combination Ring.inverse (qFact q j) * h1 -
      qInt q (j + 1) * Ring.inverse (qInt q (j + 1) * qFact q j) * h2
  refine ⟨?_, ?_, ?_⟩ <;> refine (Pi.basisFun R (Fin (n + 1))).ext fun i => ?_ <;>
    simp only [Pi.basisFun_apply, LinearMap.comp_apply]
  · change ρ.hwMapR w n (eV q 1 n _) = _
    rw [eV_single]
    obtain ⟨i, hin⟩ := i
    split_ifs with hi
    · obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by simp at hi; omega⟩
      rw [map_smul, hwMapR_single, hwMapR_single, map_smul]
      simp only [Nat.add_sub_cancel]
      obtain ⟨m, rfl⟩ : ∃ m, n = j + 1 + m := ⟨n - (j + 1), by omega⟩
      have hm : j + 1 + m - (j + 1) + 1 = m + 1 := by omega
      have hpq : p ^ j * (q : R) ^ j = 1 := by rw [← mul_pow, q.inv_mul, one_pow]
      have hc : p ^ j * (q : R) ^ (j + 1 + m) - (q : R) ^ j * p ^ (j + 1 + m) =
          ((q : R) - p) * qInt q (m + 1) := by
        rw [sub_mul_qInt, show j + 1 + m = j + (m + 1) by omega, pow_add, pow_add]
        linear_combination ((q : R) ^ (m + 1) - p ^ (m + 1)) * hpq
      have hE := e_f_pow_succ_wt he hk j
      rw [hc] at hE
      refine (isUnit_sub_inv hU).smul_left_cancel.mp ?_
      rw [smul_comm _ (Ring.inverse (qFact q (j + 1))), hE, hm, ← hfac j]
      module
    · have : i = 0 := by simp at hi; omega
      subst this
      simp [hwMapR_single, he]
  · change ρ.hwMapR w n (fV q n _) = _
    rw [fV_single]
    split_ifs with hi
    · rw [map_smul, hwMapR_single, hwMapR_single, map_smul, smul_smul, ← Module.End.mul_apply,
        ← pow_succ', hfac]
    · have : i.val = n := by omega
      rw [map_zero, hwMapR_single, map_smul, ← Module.End.mul_apply, ← pow_succ', this, hf0,
        smul_zero]
  · change ρ.hwMapR w n (kV q 1 n _) = _
    rw [kV_single, map_smul, hwMapR_single, map_smul, show ρ.k _ = _ from hk.f_pow _,
      smul_comm]
    congr 2
    obtain ⟨i, hin⟩ := i
    rw [one_mul, ← qz_neg_natCast, ← qz_natCast, ← qz_add]
    congr 1
    push_cast [show i ≤ n by omega]; ring

end QRep

end UqSl2Mod
