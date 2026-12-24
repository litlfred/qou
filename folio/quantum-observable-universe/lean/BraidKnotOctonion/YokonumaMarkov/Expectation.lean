import BraidKnotOctonion.YokonumaMarkov.Induced
import Mathlib.Data.ZMod.ValMinAbs

/-!
# The conditional expectation from `Y_{n+1}` to `Y_n`

`expect` is the linear form on the free module that sends `w_n T ^ k a` to `x_k a`, and
`w_p T ^ k a` to `z g_p … g_{n-2} t_{n-1} ^ k a` for `p < n`, applied to the orbit of the first
vector.

* `expect_incl_mul`, `expect_mul_incl`: it is linear over `Y_n` from the two sides;
* `expect_pow`: the value at `t_n ^ k` is `x_k`;
* `expect_g`: the value at `g_{n-1}` is `z`.

-- Ref: [chlouveraki2016-hdr] M. Chlouveraki, HDR (2016), Theorem 6.20.
-/

set_option autoImplicit false

namespace YokonumaMarkov

open Finset

variable {R : Type*} [CommRing R] {P : Params R} {A : Type*} [Ring A] [Algebra R A]

/-! ### The products `g_p g_{p+1} … g_{p+k-1}` -/

/-- The product `g_p g_{p+1} … g_{p+k-1}`. -/
def run (g' : ℕ → A) : ℕ → ℕ → A
  | _, 0 => 1
  | p, k + 1 => g' p * run g' (p + 1) k

section Run

variable {t' g' : ℕ → A} {n : ℕ} (hs : IsFamily P {i | i < n} t' g')
include hs

theorem run_t_last (p k : ℕ) (h : p + k < n) : run g' p k * t' (p + k) = t' p * run g' p k := by
  induction k generalizing p with
  | zero => rw [run, one_mul, mul_one, Nat.add_zero]
  | succ k ih =>
    rw [run, mul_assoc, show p + (k + 1) = p + 1 + k by omega, ih (p + 1) (by omega), ← mul_assoc,
      ← hs.tg p (show p + 1 < n by omega), mul_assoc]

theorem run_t_low {m : ℕ} (p k : ℕ) (h : p + k < n) (hm : m < p) :
    run g' p k * t' m = t' m * run g' p k := by
  induction k generalizing p with
  | zero => rw [run, one_mul, mul_one]
  | succ k ih =>
    rw [run, mul_assoc, ih (p + 1) (by omega) (by omega), ← mul_assoc,
      ← hs.far p (show p + 1 < n by omega) m (show m < n by omega) (by omega) (by omega), mul_assoc]

theorem run_t_mid {m : ℕ} (p k : ℕ) (h : p + k < n) (h1 : p ≤ m) (h2 : m < p + k) :
    run g' p k * t' m = t' (m + 1) * run g' p k := by
  induction k generalizing p with
  | zero => omega
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · rw [run, mul_assoc, run_t_low hs (p + 1) k (by omega) (by omega), ← mul_assoc,
        ← hs.tg' p (show p + 1 < n by omega), mul_assoc]
    · rw [run, mul_assoc, ih (p + 1) (by omega) (by omega) (by omega), ← mul_assoc,
        ← hs.far p (show p + 1 < n by omega) (m + 1) (show m + 1 < n by omega) (by omega)
          (by omega), mul_assoc]

theorem run_g_low {i : ℕ} (p k : ℕ) (h : p + k < n) (hi : i + 1 < p) :
    run g' p k * g' i = g' i * run g' p k := by
  induction k generalizing p with
  | zero => rw [run, one_mul, mul_one]
  | succ k ih =>
    rw [run, mul_assoc, ih (p + 1) (by omega) (by omega), ← mul_assoc,
      ← hs.comm i p (by omega) (show p + 1 < n by omega), mul_assoc]

theorem run_g_mid {i : ℕ} (p k : ℕ) (h : p + k < n) (h1 : p ≤ i) (h2 : i + 1 < p + k) :
    run g' p k * g' i = g' (i + 1) * run g' p k := by
  induction k generalizing p with
  | zero => omega
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le h1 with rfl | h1
    · obtain ⟨k, rfl⟩ : ∃ l, k = l + 1 := ⟨k - 1, by omega⟩
      rw [run, run, mul_assoc, mul_assoc, run_g_low hs (p + 1 + 1) k (by omega) (by omega),
        ← mul_assoc, ← mul_assoc, hs.braid p (show p + 2 < n by omega), mul_assoc, mul_assoc]
    · rw [run, mul_assoc, ih (p + 1) (by omega) (by omega) (by omega), ← mul_assoc,
        hs.comm p (i + 1) (by omega) (show i + 1 + 1 < n by omega), mul_assoc]

end Run

/-! ### The linear form -/

/-- The data for the linear form: a central extension `B` of `Y_n` by `T`, the map `ν` with
`T ^ k a ↦ x_k a`, and the map `μ` with `T ^ k a ↦ t_{n-1} ^ k a`. -/
structure IsVal {B : Type*} [Ring B] [Algebra R B] (P : Params R) (n : ℕ)
    (ι : Y P {i | i < n} →ₐ[R] B) (T : B) (x : ℕ → R) (ν μ : B →ₗ[R] Y P {i | i < n}) : Prop where
  ext : IsExt P n (fun i => ι (t P _ i)) (fun i => ι (g P _ i)) T
  ν_left : ∀ a b, ν (ι a * b) = a * ν b
  ν_right : ∀ b a, ν (b * ι a) = ν b * a
  ν_pow : ∀ k, ν (T ^ k) = x k • 1
  μ_one : μ 1 = 1
  μ_right : ∀ b a, μ (b * ι a) = μ b * a
  μ_T : ∀ b, 1 ≤ n → μ (T * b) = t P _ (n - 1) * μ b
  μ_left : ∀ a b, a * t P _ (n - 1) = t P _ (n - 1) * a → μ (ι a * b) = a * μ b

/-- A linear map and the sums `avg`. -/
theorem map_avg_mul {B : Type*} [Ring B] [Algebra R B] (φ : B →ₗ[R] A) {U V : B} {u v : A}
    (hu : ∀ b, φ (U * b) = u * φ b) (hv : ∀ b, φ (V * b) = v * φ b) (d : ℕ) (b : B) :
    φ (avg d U V * b) = avg d u v * φ b := by
  have hu' : ∀ k b, φ (U ^ k * b) = u ^ k * φ b := by
    intro k
    induction k with
    | zero => intro b; rw [pow_zero, pow_zero, one_mul, one_mul]
    | succ k ih => intro b; rw [pow_succ, mul_assoc, ih, hu, ← mul_assoc, ← pow_succ]
  have hv' : ∀ k b, φ (V ^ k * b) = v ^ k * φ b := by
    intro k
    induction k with
    | zero => intro b; rw [pow_zero, pow_zero, one_mul, one_mul]
    | succ k ih => intro b; rw [pow_succ, mul_assoc, ih, hv, ← mul_assoc, ← pow_succ]
  rw [avg, avg, sum_mul, sum_mul, map_sum]
  exact sum_congr rfl fun s _ => by rw [mul_assoc, hu', hv', mul_assoc]

section Form

variable {B : Type*} [Ring B] [Algebra R B] {n : ℕ} {ι : Y P {i | i < n} →ₐ[R] B} {T : B}
  {x : ℕ → R} {ν μ : B →ₗ[R] Y P {i | i < n}} (hv : IsVal P n ι T x ν μ) (z : R)

variable (ν μ) in
/-- The linear form on the coordinate `p`. -/
def lam (p : ℕ) : B →ₗ[R] Y P {i | i < n} :=
  if p = n then ν else z • (LinearMap.mulLeft R (run (g P _) p (n - 1 - p))).comp μ

theorem lam_n (b : B) : lam ν μ z n b = ν b := by rw [lam, if_pos rfl]

theorem lam_lt {p : ℕ} (hp : p < n) (b : B) :
    lam ν μ z p b = z • (run (g P _) p (n - 1 - p) * μ b) := by
  rw [lam, if_neg (by omega)]
  rfl

theorem lam_step {i : ℕ} (hi : i + 1 < n) (b : B) :
    lam ν μ z i b = g P _ i * lam ν μ z (i + 1) b := by
  rw [lam_lt z (by omega), lam_lt z hi, show n - 1 - i = n - 1 - (i + 1) + 1 by omega, run,
    mul_smul_comm, mul_assoc]

include hv

theorem lam_right (p : ℕ) (b : B) (a : Y P {i | i < n}) :
    lam ν μ z p (b * ι a) = lam ν μ z p b * a := by
  by_cases hp : p = n
  · rw [lam, if_pos hp, hv.ν_right]
  · rw [lam, if_neg hp]
    change z • (_ * μ (b * ι a)) = z • (_ * μ b) * a
    rw [hv.μ_right, smul_mul_assoc, mul_assoc]

/-- The form is linear for `t_m`. -/
theorem lam_diag {m p : ℕ} (hm : m < n) (hp : p ≤ n) (b : B) :
    lam ν μ z p (diag (fun i => ι (t P _ i)) T m p * b) = t P _ m * lam ν μ z p b := by
  have hs := isFamily P {i | i < n}
  have hl : ∀ m < n, ∀ b, μ (ι (t P _ m) * b) = t P _ m * μ b := fun m hm b =>
    hv.μ_left _ b (hs.tt m hm (n - 1) (show n - 1 < n by omega))
  rcases Nat.eq_or_lt_of_le hp with rfl | hp
  · rw [diag_lt _ _ hm, lam_n, lam_n, hv.ν_left]
  · rw [lam_lt z hp, lam_lt z hp, mul_smul_comm]
    congr 1
    rcases lt_trichotomy m p with h | rfl | h
    · rw [diag_lt _ _ h, hl m hm, ← mul_assoc, run_t_low hs _ _ (by omega) h, mul_assoc]
    · have := run_t_last hs m (n - 1 - m) (by omega)
      rw [show m + (n - 1 - m) = n - 1 by omega] at this
      rw [diag_eq, hv.μ_T _ (by omega), ← mul_assoc, this, mul_assoc]
    · have := run_t_mid hs (m := m - 1) p (n - 1 - p) (by omega) (by omega) (by omega)
      rw [Nat.sub_add_cancel (by omega)] at this
      rw [diag_gt _ _ h, hl _ (by omega), ← mul_assoc, this, mul_assoc]

/-- The form is linear for `g_i`. -/
theorem sum_lam_op {i : ℕ} (hi : i + 1 < n) (f : ℕ → B) :
    ∑ p ∈ range (n + 1), lam ν μ z p
        (op P (fun i => ι (t P _ i)) (fun i => ι (g P _ i)) T i f p) =
      g P _ i * ∑ p ∈ range (n + 1), lam ν μ z p (f p) := by
  have hs := isFamily P {i | i < n}
  rw [← sub_eq_zero, mul_sum, ← sum_sub_distrib,
    sum_eq_add i (i + 1) (Nat.succ_ne_self i).symm ?_ (fun h => ?_) (fun h => ?_)]
  · have h1 : lam ν μ z i (avg P.d T (ι (t P _ i)) * f i) =
        avg P.d (t P _ i) (t P _ (i + 1)) * lam ν μ z i (f i) := by
      refine map_avg_mul _ (fun b => ?_) (fun b => ?_) _ _
      · have := lam_diag hv z (m := i) (p := i) (by omega) (by omega) b
        rwa [diag_eq] at this
      · have := lam_diag hv z (m := i + 1) (p := i) hi (by omega) b
        rwa [diag_succ] at this
    rw [op_self, op_succ, map_add, map_smul, map_smul, h1, ← lam_step z hi, lam_step z hi (f i),
      hs.mul_mul_self hi]
    abel
  · intro p hp hpi
    have hp := mem_range.1 hp
    rw [sub_eq_zero]
    rcases position i p with h | h | h | h
    · rw [op_high _ _ _ _ h]
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.1 hp) with rfl | hp
      · rw [lam_n, lam_n, hv.ν_left]
      · rw [lam_lt z hp, lam_lt z hp, mul_smul_comm, hv.μ_left _ _
          (hs.far i hi (n - 1) (show n - 1 < n by omega) (by omega) (by omega)).symm, ← mul_assoc,
          run_g_low hs _ _ (by omega) h, mul_assoc]
    · exact absurd h hpi.2
    · exact absurd h hpi.1
    · have := run_g_mid hs (i := i - 1) p (n - 1 - p) (by omega) (by omega) (by omega)
      rw [Nat.sub_add_cancel (by omega)] at this
      rw [op_low _ _ _ _ h, lam_lt z (by omega), lam_lt z (by omega), mul_smul_comm, hv.μ_left _ _
        (hs.far (i - 1) (show i - 1 + 1 < n by omega) (n - 1) (show n - 1 < n by omega) (by omega)
          (by omega)).symm, ← mul_assoc, this, mul_assoc]
  · exact absurd (mem_range.2 (by omega)) h
  · exact absurd (mem_range.2 (by omega)) h

/-! ### The expectation -/

/-- The inclusion of `Y_n` in `Y_{n+1}`. -/
abbrev up (P : Params R) (n : ℕ) : Y P {i | i < n} →ₐ[R] Y P {i | i < n + 1} :=
  incl P fun _ hi => Nat.lt_succ_of_lt hi

/-- The vector with the coordinate `b` for `p = n`. -/
def vec (n : ℕ) (b : B) : Coord B n := fun p => if (p : ℕ) = n then b else 0

omit hv in
theorem ext_vec (b : B) {p : ℕ} (hp : p ≤ n) : ext (vec n b) p = if p = n then b else 0 := by
  rw [ext, dif_pos (by omega)]
  rfl

/-- **The conditional expectation** from `Y_{n+1}` to `Y_n`. -/
def expect : Y P {i | i < n + 1} →ₗ[R] Y P {i | i < n} where
  toFun h := ∑ p : Fin (n + 1), lam ν μ z p (action hv.ext h (vec n 1) p)
  map_add' h h' := by
    simp only [map_add, LinearMap.add_apply, Pi.add_apply, sum_add_distrib]
  map_smul' r h := by
    simp only [map_smul, LinearMap.smul_apply, Pi.smul_apply, smul_sum, RingHom.id_apply]

theorem expect_eq (h : Y P {i | i < n + 1}) : expect hv z h =
    ∑ p ∈ range (n + 1), lam ν μ z p (YokonumaMarkov.ext (action hv.ext h (vec n 1)) p) := by
  rw [← Fin.sum_univ_eq_sum_range
    (fun p => lam ν μ z p (YokonumaMarkov.ext (action hv.ext h (vec n 1)) p))]
  change ∑ p : Fin (n + 1), lam ν μ z p (action hv.ext h (vec n 1) p) = _
  exact sum_congr rfl fun p _ => by rw [ext_apply]

/-- `Y_n` acts on the vector `vec b` by the product. -/
theorem action_up (a : Y P {i | i < n}) (b : B) :
    action hv.ext (up P n a) (vec n b) = vec n (ι a * b) := by
  induction a using induction_left with
  | h1 => rw [map_one, map_one, map_one, one_mul]; rfl
  | ha a a' ha ha' =>
    rw [map_add, map_add, LinearMap.add_apply, ha, ha', map_add, add_mul]
    funext p
    simp only [Pi.add_apply, vec]
    split_ifs
    · rfl
    · exact add_zero _
  | hr r a ha =>
    rw [map_smul, map_smul, LinearMap.smul_apply, ha, map_smul, smul_mul_assoc]
    funext p
    simp only [Pi.smul_apply, vec]
    split_ifs
    · rfl
    · exact smul_zero _
  | ht i hi a ha =>
    have hi : i < n := hi
    rw [map_mul, map_mul, Module.End.mul_apply, ha, incl_t _ hi, action_t _ (by omega)]
    funext p
    change diag _ T i p * vec n (ι a * b) p = vec n _ p
    simp only [vec]
    split_ifs with h
    · rw [diag_lt _ _ (by omega), map_mul, mul_assoc]
    · exact mul_zero _
  | hg i hi a ha =>
    have hi : i + 1 < n := hi
    rw [map_mul, map_mul, Module.End.mul_apply, ha, incl_g _ hi, action_g _ (by omega)]
    funext p
    change op P (fun i => ι (t P _ i)) (fun i => ι (g P _ i)) T i
      (YokonumaMarkov.ext (vec n (ι a * b))) p = vec n _ p
    have hp := Nat.lt_succ_iff.1 p.2
    have h0 : ∀ q < n, YokonumaMarkov.ext (vec n (ι a * b)) q = 0 := fun q hq => by
      rw [ext_vec _ (by omega), if_neg (by omega)]
    simp only [vec]
    split_ifs with h
    · rw [op_high _ _ _ _ (by omega), h, ext_vec _ le_rfl, if_pos rfl, map_mul, mul_assoc]
    · have hp : (p : ℕ) < n := by omega
      rw [op, h0 _ hp, h0 i (by omega), h0 (i + 1) hi]
      simp

theorem expect_mul_incl (h : Y P {i | i < n + 1}) (a : Y P {i | i < n}) :
    expect hv z (h * up P n a) = expect hv z h * a := by
  have h1 : vec n (ι a * 1) = fun p => vec n (1 : B) p * ι a := by
    funext p
    simp only [vec]
    split_ifs
    · rw [mul_one, one_mul]
    · exact (zero_mul _).symm
  change ∑ p : Fin (n + 1), _ = (∑ p : Fin (n + 1), _) * a
  rw [map_mul, Module.End.mul_apply, action_up hv, h1, action_mul, sum_mul]
  exact sum_congr rfl fun p _ => lam_right hv z _ _ _

theorem expect_incl_mul (a : Y P {i | i < n}) (h : Y P {i | i < n + 1}) :
    expect hv z (up P n a * h) = a * expect hv z h := by
  induction a using induction_left with
  | h1 => rw [map_one, one_mul, one_mul]
  | ha a b ha hb => rw [map_add, add_mul, map_add, ha, hb, add_mul]
  | hr r a ha => rw [map_smul, smul_mul_assoc, map_smul, ha, smul_mul_assoc]
  | ht i hi a ha =>
    have hi : i < n := hi
    rw [map_mul (up P n), mul_assoc, mul_assoc, ← ha, incl_t _ hi, expect_eq, map_mul,
      Module.End.mul_apply, action_t _ (by omega), expect_eq, mul_sum]
    refine sum_congr rfl fun p hp => ?_
    have hp := Nat.lt_succ_iff.1 (mem_range.1 hp)
    rw [ext_actT _ _ hp, lam_diag hv z hi hp]
  | hg i hi a ha =>
    have hi : i + 1 < n := hi
    rw [map_mul (up P n), mul_assoc, mul_assoc, ← ha, incl_g _ hi, expect_eq, map_mul,
      Module.End.mul_apply, action_g _ (by omega), expect_eq, ← sum_lam_op hv z hi]
    refine sum_congr rfl fun p hp => ?_
    rw [ext_actG _ _ _ (Nat.lt_succ_iff.1 (mem_range.1 hp))]

/-- The value at the powers of the last framing generator. -/
theorem expect_pow (k : ℕ) : expect hv z (t P {i | i < n + 1} n ^ k) = x k • 1 := by
  have h1 : action hv.ext (t P {i | i < n + 1} n ^ k) (vec n 1) = vec n (T ^ k) := by
    induction k with
    | zero => rw [pow_zero, map_one, pow_zero]; rfl
    | succ k ih =>
      rw [pow_succ', map_mul, Module.End.mul_apply, ih, action_t _ (by omega)]
      funext p
      change diag _ T n p * vec n (T ^ k) p = vec n _ p
      simp only [vec]
      split_ifs with h
      · rw [h, diag_eq, pow_succ']
      · exact mul_zero _
  rw [expect_eq, h1, sum_eq_single n]
  · rw [ext_vec _ le_rfl, if_pos rfl, lam_n, hv.ν_pow]
  · intro p hp hpn
    rw [ext_vec _ (Nat.lt_succ_iff.1 (mem_range.1 hp)), if_neg hpn, map_zero]
  · exact fun h => absurd (mem_range.2 (by omega)) h

theorem expect_one (hx : x 0 = 1) : expect hv z 1 = 1 := by
  rw [← pow_zero (t P {i | i < n + 1} n), expect_pow, hx, one_smul]

theorem expect_incl (hx : x 0 = 1) (a : Y P {i | i < n}) : expect hv z (up P n a) = a := by
  rw [← mul_one (up P n a), expect_incl_mul, expect_one hv z hx, mul_one]

/-- The Markov property. -/
theorem expect_g {m : ℕ} (hm : n = m + 1) : expect hv z (g P {i | i < n + 1} m) = z • 1 := by
  have h0 : ∀ q < n, YokonumaMarkov.ext (vec n (1 : B)) q = 0 := fun q hq => by
    rw [ext_vec _ (by omega), if_neg (by omega)]
  rw [expect_eq, action_g _ (by omega), sum_eq_single m]
  · rw [ext_actG _ _ _ (by omega), op_self, h0 m (by omega), mul_zero, smul_zero, add_zero,
      ext_vec _ (by omega), if_pos hm.symm, lam_lt z (by omega), show n - 1 - m = 0 by omega, run,
      hv.μ_one, one_mul]
  · intro p hp hpm
    have hp := Nat.lt_succ_iff.1 (mem_range.1 hp)
    rw [ext_actG _ _ _ hp]
    rcases position m p with h | h | h | h
    · omega
    · rw [h, op_succ, h0 m (by omega), smul_zero, map_zero]
    · exact absurd h hpm
    · rw [op_low _ _ _ _ h, h0 p (by omega), mul_zero, map_zero]
  · exact fun h => absurd (mem_range.2 (by omega)) h

end Form

end YokonumaMarkov
