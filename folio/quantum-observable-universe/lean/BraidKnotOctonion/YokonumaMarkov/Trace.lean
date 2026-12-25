import BraidKnotOctonion.YokonumaMarkov.Expectation

/-!
# The trace on `Y_n`

`tau z x n : Y_n → R` is the composition of the conditional expectations. The main point is
`expect_conj`: for `v` in `Y_{m+1}` and `g = g_m` in `Y_{m+2}`,

`E (g v g) = b E v + c z ∑_{s < d} t_m ^ s v t_m ^ (d - s)`,

where `E v` on the right side is the expectation of `v` in `Y_m`. This is symmetric enough to
give `tau (x g) = tau (g x)`.

-- Ref: [chlouveraki2016-hdr] M. Chlouveraki, HDR (2016), Theorem 6.20.
-/

set_option autoImplicit false

namespace YokonumaMarkov

open Finset

variable {R : Type*} [CommRing R] {P : Params R}

/-! ### The linear maps on the group algebra -/

section Maps

variable (x : ℕ → R) (n : ℕ)

variable (P) in
/-- The map `T ^ k a ↦ u ^ k a`, with weights `x_k`. -/
noncomputable def weigh (u : Y P {i | i < n}) : Cyc P n →ₗ[R] Y P {i | i < n} where
  toFun b := ∑ k : ZMod P.d, x k.val • (u ^ k.val * b.coeff k)
  map_add' b b' := by
    rw [← sum_add_distrib]
    refine sum_congr rfl fun k _ => ?_
    rw [← smul_add, ← mul_add]
    rfl
  map_smul' r b := by
    rw [RingHom.id_apply, smul_sum]
    refine sum_congr rfl fun k _ => ?_
    change x k.val • (u ^ k.val * (r • b).coeff k) = r • (x k.val • (u ^ k.val * b.coeff k))
    rw [AddMonoidAlgebra.coeff_smul, Finsupp.smul_apply, mul_smul_comm, smul_comm]

theorem weigh_single (u a : Y P {i | i < n}) (k : ZMod P.d) :
    weigh P x n u (AddMonoidAlgebra.single k a) = x k.val • (u ^ k.val * a) := by
  change ∑ l : ZMod P.d, x l.val • (u ^ l.val * (Finsupp.single k a) l) = _
  rw [sum_eq_single k]
  · rw [Finsupp.single_eq_same]
  · intro l _ hl
    rw [Finsupp.single_eq_of_ne hl, mul_zero, smul_zero]
  · exact fun h => absurd (mem_univ k) h

theorem ι_apply (a : Y P {i | i < n}) : ι P n a = AddMonoidAlgebra.single 0 a := rfl

/-- The powers of `u` only depend on the exponent modulo `d`. -/
theorem pow_val {A : Type*} [Monoid A] {u : A} (hu : u ^ P.d = 1) (k : ℕ) :
    u ^ (k : ZMod P.d).val = u ^ k := by
  rw [ZMod.val_natCast]
  exact (pow_eq_pow_mod k hu).symm

/-- The data for the expectation. -/
theorem isVal (hx : ∀ k, x (k % P.d) = x k) :
    IsVal P n (ι P n) (T P n) x (weigh P x n 1) (weigh P 1 n (t P _ (n - 1))) where
  ext := isExt n
  ν_left a b := by
    induction b using AddMonoidAlgebra.induction_linear with
    | zero => rw [mul_zero, map_zero, mul_zero]
    | add b b' hb hb' => rw [mul_add, map_add, hb, hb', map_add, mul_add]
    | single k b => rw [ι_apply, AddMonoidAlgebra.single_mul_single, zero_add, weigh_single,
        weigh_single, one_pow, one_mul, one_mul, mul_smul_comm]
  ν_right b a := by
    induction b using AddMonoidAlgebra.induction_linear with
    | zero => rw [zero_mul, map_zero, zero_mul]
    | add b b' hb hb' => rw [add_mul, map_add, hb, hb', map_add, add_mul]
    | single k b => rw [ι_apply, AddMonoidAlgebra.single_mul_single, add_zero, weigh_single,
        weigh_single, smul_mul_assoc, mul_assoc]
  ν_pow k := by rw [T_pow, weigh_single, one_pow, one_mul, ZMod.val_natCast, hx]
  μ_one := by
    change weigh P 1 n _ (AddMonoidAlgebra.single 0 1) = 1
    rw [weigh_single, ZMod.val_zero, pow_zero, mul_one, Pi.one_apply, one_smul]
  μ_right b a := by
    induction b using AddMonoidAlgebra.induction_linear with
    | zero => rw [zero_mul, map_zero, zero_mul]
    | add b b' hb hb' => rw [add_mul, map_add, hb, hb', map_add, add_mul]
    | single k b => rw [ι_apply, AddMonoidAlgebra.single_mul_single, add_zero, weigh_single,
        weigh_single, smul_mul_assoc, mul_assoc]
  μ_T b hn := by
    have hu := (isFamily P {i | i < n}).pow (n - 1) (show n - 1 < n by omega)
    induction b using AddMonoidAlgebra.induction_linear with
    | zero => rw [mul_zero, map_zero, mul_zero]
    | add b b' hb hb' => rw [mul_add, map_add, hb, hb', map_add, mul_add]
    | single k b =>
      have hk : (1 + k : ZMod P.d) = ((1 + k.val : ℕ) : ZMod P.d) := by
        rw [Nat.cast_add, Nat.cast_one, ZMod.natCast_zmod_val]
      rw [T, AddMonoidAlgebra.single_mul_single, weigh_single, weigh_single, one_mul,
        Pi.one_apply, Pi.one_apply, one_smul, one_smul, hk, pow_val hu, pow_add, pow_one,
        mul_assoc]
  μ_left a b h := by
    induction b using AddMonoidAlgebra.induction_linear with
    | zero => rw [mul_zero, map_zero, mul_zero]
    | add b b' hb hb' => rw [mul_add, map_add, hb, hb', map_add, mul_add]
    | single k b => rw [ι_apply, AddMonoidAlgebra.single_mul_single, zero_add, weigh_single,
        weigh_single, Pi.one_apply, one_smul, one_smul, ← mul_assoc, ← mul_assoc,
        ((show Commute a _ from h).pow_right _).eq]

end Maps

/-! ### The structure of `Y_{n+1}` over `Y_n` -/

theorem up_t {n i : ℕ} (hi : i < n) :
    up P n (t P {i | i < n} i) = t P {i | i < n + 1} i := incl_t _ hi

theorem up_g {n i : ℕ} (hi : i + 1 < n) :
    up P n (g P {i | i < n} i) = g P {i | i < n + 1} i := incl_g _ hi

/-- `t_n` commutes with `Y_n`. -/
theorem t_comm (n : ℕ) (a : Y P {i | i < n}) :
    t P {i | i < n + 1} n * up P n a = up P n a * t P {i | i < n + 1} n := by
  have hs := isFamily P {i | i < n + 1}
  induction a using induction_left with
  | h1 => simp
  | ha a b ha hb => rw [map_add, mul_add, add_mul, ha, hb]
  | hr r a ha => rw [map_smul, mul_smul_comm, smul_mul_assoc, ha]
  | ht i hi a ha =>
    have hi : i < n := hi
    rw [map_mul, incl_t _ hi, ← mul_assoc,
      hs.tt n (show n < n + 1 by omega) i (show i < n + 1 by omega), mul_assoc, ha, mul_assoc]
  | hg i hi a ha =>
    have hi : i + 1 < n := hi
    rw [map_mul, incl_g _ hi, ← mul_assoc, hs.far i (show i + 1 < n + 1 by omega) n
      (show n < n + 1 by omega) (by omega) (by omega), mul_assoc, ha, mul_assoc]

theorem t_pow_comm (n k : ℕ) (a : Y P {i | i < n}) :
    t P {i | i < n + 1} n ^ k * up P n a = up P n a * t P {i | i < n + 1} n ^ k :=
  ((show Commute _ _ from t_comm n a).pow_left k).eq

/-- `g_m` commutes with `Y_m`. -/
theorem g_comm (m : ℕ) (a : Y P {i | i < m}) :
    g P {i | i < m + 2} m * up P (m + 1) (up P m a) =
      up P (m + 1) (up P m a) * g P {i | i < m + 2} m := by
  have hs := isFamily P {i | i < m + 2}
  induction a using induction_left with
  | h1 => simp
  | ha a b ha hb => rw [map_add, map_add, mul_add, add_mul, ha, hb]
  | hr r a ha => rw [map_smul, map_smul, mul_smul_comm, smul_mul_assoc, ha]
  | ht i hi a ha =>
    have hi : i < m := hi
    rw [map_mul, map_mul, incl_t _ hi, incl_t _ (by omega), ← mul_assoc,
      ← hs.far m (show m + 1 < m + 2 by omega) i (show i < m + 2 by omega) (by omega) (by omega),
      mul_assoc, ha, mul_assoc]
  | hg i hi a ha =>
    have hi : i + 1 < m := hi
    rw [map_mul, map_mul, incl_g _ hi, incl_g _ (by omega), ← mul_assoc,
      ← hs.comm i m (by omega) (show m + 1 < m + 2 by omega), mul_assoc, ha, mul_assoc]

/-- `g_m t_m ^ k = t_{m+1} ^ k g_m`. -/
theorem g_mul_pow (m k : ℕ) : g P {i | i < m + 2} m * up P (m + 1) (t P {i | i < m + 1} m ^ k) =
    t P {i | i < m + 2} (m + 1) ^ k * g P {i | i < m + 2} m := by
  have h := (isFamily P {i | i < m + 2}).tg' m (show m + 1 < m + 2 by omega)
  rw [map_pow, incl_t _ (Nat.lt_succ_self m)]
  exact (SemiconjBy.pow_right (show SemiconjBy (g P {i | i < m + 2} m) _ _ from h.symm) k).eq

/-- `t_m ^ k g_m = g_m t_{m+1} ^ k`. -/
theorem pow_mul_g (m k : ℕ) : up P (m + 1) (t P {i | i < m + 1} m ^ k) * g P {i | i < m + 2} m =
    g P {i | i < m + 2} m * t P {i | i < m + 2} (m + 1) ^ k := by
  have h := (isFamily P {i | i < m + 2}).tg m (show m + 1 < m + 2 by omega)
  rw [map_pow, incl_t _ (Nat.lt_succ_self m)]
  exact (SemiconjBy.pow_right (show SemiconjBy (g P {i | i < m + 2} m) _ _ from h.symm) k).eq.symm

/-- The square of the last braid generator. -/
theorem g_sq (m : ℕ) : g P {i | i < m + 2} m * g P {i | i < m + 2} m = P.b • 1 +
    P.c • ∑ s ∈ range P.d, up P (m + 1) (t P {i | i < m + 1} m ^ s) *
      g P {i | i < m + 2} m * up P (m + 1) (t P {i | i < m + 1} m ^ (P.d - s)) := by
  rw [(isFamily P {i | i < m + 2}).quad m (show m + 1 < m + 2 by omega), avg, sum_mul]
  congr 2
  refine sum_congr rfl fun s _ => ?_
  rw [mul_assoc, ← g_mul_pow, ← mul_assoc, map_pow, map_pow, incl_t _ (Nat.lt_succ_self m)]

theorem braid_last (m : ℕ) :
    g P {i | i < m + 3} (m + 1) * up P (m + 2) (g P {i | i < m + 2} m) * g P {i | i < m + 3} (m + 1)
      = up P (m + 2) (g P {i | i < m + 2} m) * g P {i | i < m + 3} (m + 1) *
        up P (m + 2) (g P {i | i < m + 2} m) := by
  rw [incl_g _ (by omega)]
  exact ((isFamily P {i | i < m + 3}).braid m (show m + 2 < m + 3 by omega)).symm

/-- The elements `a t_n ^ k` and `a g_{n-1} a'` of `Y_{n+1}`. -/
def Shape (n : ℕ) (u : Y P {i | i < n + 1}) : Prop :=
  (∃ a k, u = up P n a * t P {i | i < n + 1} n ^ k) ∨
    ∃ m, n = m + 1 ∧ ∃ a a', u = up P n a * g P {i | i < n + 1} m * up P n a'

/-- The sums of elements of the two shapes. -/
abbrev Sums (P : Params R) (n : ℕ) : AddSubmonoid (Y P {i | i < n + 1}) :=
  AddSubmonoid.closure {u | Shape n u}

theorem up_mul_mem {n : ℕ} (a : Y P {i | i < n}) {u : Y P {i | i < n + 1}} (hu : u ∈ Sums P n) :
    up P n a * u ∈ Sums P n := by
  induction hu using AddSubmonoid.closure_induction with
  | mem u hu =>
    refine AddSubmonoid.subset_closure ?_
    rcases hu with ⟨b, k, rfl⟩ | ⟨m, hm, b, b', rfl⟩
    · exact .inl ⟨a * b, k, by rw [map_mul, mul_assoc]⟩
    · exact .inr ⟨m, hm, a * b, b', by rw [map_mul]; simp only [mul_assoc]⟩
  | zero => rw [mul_zero]; exact zero_mem _
  | add u v _ _ hu hv => rw [mul_add]; exact add_mem hu hv

theorem t_mul_mem {n : ℕ} {u : Y P {i | i < n + 1}} (hu : u ∈ Sums P n) :
    t P {i | i < n + 1} n * u ∈ Sums P n := by
  induction hu using AddSubmonoid.closure_induction with
  | mem u hu =>
    refine AddSubmonoid.subset_closure ?_
    rcases hu with ⟨b, k, rfl⟩ | ⟨m, rfl, b, b', rfl⟩
    · exact .inl ⟨b, k + 1, by rw [← mul_assoc, t_comm, mul_assoc, ← pow_succ']⟩
    · refine .inr ⟨m, rfl, b, t P _ m * b', ?_⟩
      have h := g_mul_pow (P := P) m 1
      rw [pow_one, pow_one] at h
      rw [← mul_assoc, ← mul_assoc, t_comm, mul_assoc _ (t P _ (m + 1)), ← h, map_mul]
      simp only [mul_assoc]
  | zero => rw [mul_zero]; exact zero_mem _
  | add u v _ _ hu hv => rw [mul_add]; exact add_mem hu hv

/-- The product `g v g a'`, for a sum `v`. -/
theorem conj_mem {m : ℕ} (v : Y P {i | i < m + 1}) (hv : v ∈ Sums P m) (a' : Y P {i | i < m + 1}) :
    g P {i | i < m + 2} m * up P (m + 1) v * g P {i | i < m + 2} m * up P (m + 1) a' ∈
      Sums P (m + 1) := by
  induction hv using AddSubmonoid.closure_induction with
  | mem v hv =>
    rcases hv with ⟨b, k, rfl⟩ | ⟨l, rfl, b, b', rfl⟩
    · have e : g P {i | i < m + 2} m * up P (m + 1) (up P m b * t P {i | i < m + 1} m ^ k) *
          g P {i | i < m + 2} m * up P (m + 1) a' = up P (m + 1) (up P m b) *
            (t P {i | i < m + 2} (m + 1) ^ k *
              (g P {i | i < m + 2} m * g P {i | i < m + 2} m) * up P (m + 1) a') := by
        rw [map_mul, ← mul_assoc (g P _ m), g_comm,
          mul_assoc _ (g P _ m) (up P (m + 1) (t P _ m ^ k)), g_mul_pow]
        simp only [mul_assoc]
      rw [e, g_sq]
      refine up_mul_mem _ ?_
      rw [mul_add, add_mul, mul_smul_comm, mul_one, mul_smul_comm, smul_mul_assoc,
        smul_mul_assoc, mul_sum, sum_mul, smul_sum]
      refine add_mem (AddSubmonoid.subset_closure (.inl ⟨P.b • a', k, ?_⟩)) (sum_mem fun s _ =>
        AddSubmonoid.subset_closure (.inr ⟨m, rfl, P.c • t P _ m ^ s, t P _ m ^ k *
          t P _ m ^ (P.d - s) * a', ?_⟩))
      · rw [t_pow_comm, map_smul, smul_mul_assoc]
      · rw [← mul_assoc, ← mul_assoc, t_pow_comm, mul_assoc _ (_ ^ k), ← g_mul_pow, map_smul,
          smul_mul_assoc, smul_mul_assoc, map_mul, map_mul]
        simp only [mul_assoc]
    · refine AddSubmonoid.subset_closure (.inr ⟨l + 1, rfl, up P (l + 1) b * g P _ l,
        g P _ l * up P (l + 1) b' * a', ?_⟩)
      simp only [map_mul]
      calc _ = (g P {i | i < l + 3} (l + 1) * up P (l + 2) (up P (l + 1) b)) *
            up P (l + 2) (g P _ l) * (up P (l + 2) (up P (l + 1) b') * g P _ (l + 1)) *
              up P (l + 2) a' := by simp only [mul_assoc]
        _ = up P (l + 2) (up P (l + 1) b) * (g P {i | i < l + 3} (l + 1) *
            up P (l + 2) (g P _ l) * g P _ (l + 1)) * up P (l + 2) (up P (l + 1) b') *
              up P (l + 2) a' := by
          rw [g_comm, ← g_comm (l + 1) b']
          simp only [mul_assoc]
        _ = _ := by
          rw [braid_last]
          simp only [mul_assoc]
  | zero => rw [map_zero, mul_zero, zero_mul, zero_mul]; exact zero_mem _
  | add u v _ _ hu hv => rw [map_add, mul_add, add_mul, add_mul]; exact add_mem hu hv

theorem mem_sums (n : ℕ) (h : Y P {i | i < n + 1}) : h ∈ Sums P n := by
  -- it is enough to consider the last braid generator
  have key : ∀ n, (∀ m, n = m + 1 → ∀ u ∈ Sums P n, g P {i | i < n + 1} m * u ∈ Sums P n) →
      ∀ h, h ∈ Sums P n := by
    intro n hg h
    induction h using induction_left with
    | h1 => exact AddSubmonoid.subset_closure (.inl ⟨1, 0, by rw [map_one, pow_zero, one_mul]⟩)
    | ha u v hu hv => exact add_mem hu hv
    | hr r u hu =>
      have := up_mul_mem (r • 1) hu
      rwa [map_smul, map_one, smul_mul_assoc, one_mul] at this
    | ht i hi u hu =>
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.1 hi) with rfl | hi
      · exact t_mul_mem hu
      · rw [← up_t hi]
        exact up_mul_mem _ hu
    | hg i hi u hu =>
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.1 hi) with rfl | hi
      · exact hg i rfl u hu
      · rw [← up_g hi]
        exact up_mul_mem _ hu
  induction n with
  | zero => exact key 0 (fun m hm => absurd hm (by omega)) h
  | succ n ih =>
    refine key (n + 1) (fun m hm u hu => ?_) h
    obtain rfl : m = n := by omega
    induction hu using AddSubmonoid.closure_induction with
    | mem u hu =>
      rcases hu with ⟨b, k, rfl⟩ | ⟨l, hl, b, b', rfl⟩
      · refine AddSubmonoid.subset_closure (.inr ⟨m, rfl, t P _ m ^ k, b, ?_⟩)
        rw [← t_pow_comm, ← mul_assoc, pow_mul_g]
      · obtain rfl : l = m := by omega
        rw [← mul_assoc, ← mul_assoc]
        exact conj_mem b (ih b) b'
    | zero => rw [mul_zero]; exact zero_mem _
    | add u v _ _ hu hv => rw [mul_add]; exact add_mem hu hv

/-- **The structure of `Y_{n+1}` over `Y_n`:** the elements `a t_n ^ k` and `a g_{n-1} a'`
generate it as an additive group. -/
theorem induction_top {n : ℕ} {p : Y P {i | i < n + 1} → Prop}
    (ha : ∀ u v, p u → p v → p (u + v))
    (h1 : ∀ a k, p (up P n a * t P {i | i < n + 1} n ^ k))
    (h2 : ∀ m, n = m + 1 → ∀ a a', p (up P n a * g P {i | i < n + 1} m * up P n a'))
    (h : Y P {i | i < n + 1}) : p h := by
  induction mem_sums n h using AddSubmonoid.closure_induction with
  | mem u hu =>
    rcases hu with ⟨a, k, rfl⟩ | ⟨m, hm, a, a', rfl⟩
    · exact h1 a k
    · exact h2 m hm a a'
  | zero =>
    have := h1 0 0
    rwa [map_zero, zero_mul] at this
  | add u v _ _ hu hv => exact ha u v hu hv

/-! ### The expectation of `g v g` -/

variable (P) in
/-- The conditions on the values `x_k`: `x_0 = 1`, and `x_k` depends on `k` modulo `d`. -/
structure IsWeight (x : ℕ → R) : Prop where
  zero : x 0 = 1
  mod : ∀ k, x (k % P.d) = x k

variable {x : ℕ → R} (hx : IsWeight P x) (z : R)

/-- The conditional expectation. -/
noncomputable def E (n : ℕ) : Y P {i | i < n + 1} →ₗ[R] Y P {i | i < n} :=
  expect (isVal x n hx.mod) z

theorem E_up_mul (n : ℕ) (a : Y P {i | i < n}) (h : Y P {i | i < n + 1}) :
    E hx z n (up P n a * h) = a * E hx z n h := expect_incl_mul _ z a h

theorem E_mul_up (n : ℕ) (h : Y P {i | i < n + 1}) (a : Y P {i | i < n}) :
    E hx z n (h * up P n a) = E hx z n h * a := expect_mul_incl _ z h a

theorem E_pow (n k : ℕ) : E hx z n (t P {i | i < n + 1} n ^ k) = x k • 1 := expect_pow _ z k

theorem E_up (n : ℕ) (a : Y P {i | i < n}) : E hx z n (up P n a) = a :=
  expect_incl _ z hx.zero a

theorem E_g (m : ℕ) : E hx z (m + 1) (g P {i | i < m + 2} m) = z • 1 := expect_g _ z rfl

theorem E_conj (m : ℕ) (v : Y P {i | i < m + 1}) :
    E hx z (m + 1) (g P {i | i < m + 2} m * up P (m + 1) v * g P {i | i < m + 2} m) =
      P.b • up P m (E hx z m v) + (P.c * z) • ∑ s ∈ range P.d,
        t P {i | i < m + 1} m ^ s * v * t P {i | i < m + 1} m ^ (P.d - s) := by
  induction v using induction_top with
  | ha u v hu hv =>
    simp only [map_add, mul_add, add_mul, hu, hv, sum_add_distrib]
    module
  | h1 a k =>
    have e : g P {i | i < m + 2} m * up P (m + 1) (up P m a * t P {i | i < m + 1} m ^ k) *
        g P {i | i < m + 2} m = up P (m + 1) (up P m a) * (t P {i | i < m + 2} (m + 1) ^ k *
          (g P {i | i < m + 2} m * g P {i | i < m + 2} m)) := by
      rw [map_mul, ← mul_assoc (g P _ m), g_comm,
        mul_assoc _ (g P _ m) (up P (m + 1) (t P _ m ^ k)), g_mul_pow]
      simp only [mul_assoc]
    have e2 : ∀ s, E hx z (m + 1) (t P {i | i < m + 2} (m + 1) ^ k *
        (up P (m + 1) (t P {i | i < m + 1} m ^ s) * g P {i | i < m + 2} m *
          up P (m + 1) (t P {i | i < m + 1} m ^ (P.d - s)))) =
        z • (t P {i | i < m + 1} m ^ s * t P {i | i < m + 1} m ^ k *
          t P {i | i < m + 1} m ^ (P.d - s)) := by
      intro s
      rw [← mul_assoc, ← mul_assoc, t_pow_comm, mul_assoc _ (_ ^ k), ← g_mul_pow, E_mul_up,
        E_up_mul, E_mul_up, E_g, smul_mul_assoc, one_mul, mul_smul_comm, smul_mul_assoc]
    rw [e, E_up_mul, g_sq, mul_add, mul_smul_comm, mul_one, mul_smul_comm, mul_sum, map_add,
      map_smul, map_smul, map_sum, E_pow, E_up_mul, E_pow, sum_congr rfl fun s _ => e2 s,
      ← smul_sum, mul_add]
    have e3 : ∀ s ∈ range P.d, t P {i | i < m + 1} m ^ s * (up P m a * t P {i | i < m + 1} m ^ k) *
        t P {i | i < m + 1} m ^ (P.d - s) = up P m a * (t P {i | i < m + 1} m ^ s *
          t P {i | i < m + 1} m ^ k * t P {i | i < m + 1} m ^ (P.d - s)) := by
      intro s _
      rw [← mul_assoc, t_pow_comm]
      simp only [mul_assoc]
    rw [sum_congr rfl e3, ← mul_sum]
    simp only [mul_smul_comm, mul_one, map_smul, smul_smul]
  | h2 l hl a a' =>
    subst hl
    have hs := isFamily P {i | i < l + 2}
    have e : g P {i | i < l + 3} (l + 1) * up P (l + 2) (up P (l + 1) a * g P {i | i < l + 2} l *
        up P (l + 1) a') * g P {i | i < l + 3} (l + 1) =
          up P (l + 2) (up P (l + 1) a * g P {i | i < l + 2} l) * g P {i | i < l + 3} (l + 1) *
            up P (l + 2) (g P {i | i < l + 2} l * up P (l + 1) a') := by
      simp only [map_mul]
      calc _ = (g P {i | i < l + 3} (l + 1) * up P (l + 2) (up P (l + 1) a)) *
            up P (l + 2) (g P _ l) * (up P (l + 2) (up P (l + 1) a') * g P _ (l + 1)) := by
              simp only [mul_assoc]
        _ = up P (l + 2) (up P (l + 1) a) * (g P {i | i < l + 3} (l + 1) *
            up P (l + 2) (g P _ l) * g P _ (l + 1)) * up P (l + 2) (up P (l + 1) a') := by
          rw [g_comm, ← g_comm (l + 1) a']
          simp only [mul_assoc]
        _ = _ := by
          rw [braid_last]
          simp only [mul_assoc]
    have e3 : ∀ s ∈ range P.d, t P {i | i < l + 2} (l + 1) ^ s * (up P (l + 1) a *
        g P {i | i < l + 2} l * up P (l + 1) a') * t P {i | i < l + 2} (l + 1) ^ (P.d - s) =
          up P (l + 1) a * (t P {i | i < l + 2} (l + 1) ^ s * t P {i | i < l + 2} l ^ (P.d - s)) *
            (g P {i | i < l + 2} l * up P (l + 1) a') := by
      intro s _
      have h := pow_mul_g (P := P) l (P.d - s)
      rw [map_pow, incl_t _ (Nat.lt_succ_self l)] at h
      calc _ = (t P {i | i < l + 2} (l + 1) ^ s * up P (l + 1) a) * g P {i | i < l + 2} l *
            (up P (l + 1) a' * t P {i | i < l + 2} (l + 1) ^ (P.d - s)) := by simp only [mul_assoc]
        _ = up P (l + 1) a * t P {i | i < l + 2} (l + 1) ^ s * (g P {i | i < l + 2} l *
            t P {i | i < l + 2} (l + 1) ^ (P.d - s)) * up P (l + 1) a' := by
          rw [t_pow_comm, ← t_pow_comm (l + 1) (P.d - s) a']
          simp only [mul_assoc]
        _ = _ := by
          rw [← h]
          simp only [mul_assoc]
    rw [e, E_mul_up, E_up_mul, E_g, sum_congr rfl e3, ← sum_mul, ← mul_sum, ← avg,
      avg_comm (hs.tt _ (show l + 1 < l + 2 by omega) _ (show l < l + 2 by omega))
        (hs.pow _ (show l + 1 < l + 2 by omega)) (hs.pow _ (show l < l + 2 by omega)),
      E_mul_up, E_up_mul, E_g]
    simp only [mul_smul_comm, smul_mul_assoc, mul_one, map_smul, map_mul]
    have h := hs.mul_mul_self (show l + 1 < l + 2 by omega) (up P (l + 1) a')
    rw [mul_assoc (up P (l + 1) a), h, mul_add, mul_smul_comm, mul_smul_comm, mul_assoc]
    module

/-! ### The trace -/

/-- `Y_0` is the ring of scalars. -/
theorem scalar (a : Y P {i | i < 0}) : ∃ r : R, a = r • 1 := by
  induction a using induction_left with
  | h1 => exact ⟨1, (one_smul _ _).symm⟩
  | ha a b ha hb =>
    obtain ⟨r, rfl⟩ := ha
    obtain ⟨r', rfl⟩ := hb
    exact ⟨r + r', (add_smul _ _ _).symm⟩
  | hr r a ha =>
    obtain ⟨r', rfl⟩ := ha
    exact ⟨r * r', smul_smul _ _ _⟩
  | ht i hi => exact absurd hi (Nat.not_lt_zero i)
  | hg i hi => exact absurd hi (Nat.not_lt_zero _)

variable (P) in
/-- `Y_0` maps to the ring of scalars. -/
def counit : Y P {i | i < 0} →ₐ[R] R :=
  lift (t' := 0) (g' := 0)
    { pow _ hi := absurd hi (Nat.not_lt_zero _)
      tt _ hi := absurd hi (Nat.not_lt_zero _)
      tg _ hi := absurd hi (Nat.not_lt_zero _)
      tg' _ hi := absurd hi (Nat.not_lt_zero _)
      far _ hi := absurd hi (Nat.not_lt_zero _)
      quad _ hi := absurd hi (Nat.not_lt_zero _)
      braid _ hi := absurd hi (Nat.not_lt_zero _)
      comm _ _ _ hj := absurd hj (Nat.not_lt_zero _) } (fun _ _ => rfl) fun _ _ => rfl

/-- **The trace**, by composition of the expectations. -/
noncomputable def tau : (n : ℕ) → Y P {i | i < n} →ₗ[R] R
  | 0 => (counit P).toLinearMap
  | n + 1 => (tau n).comp (E hx z n)

theorem tau_succ (n : ℕ) (h : Y P {i | i < n + 1}) :
    tau hx z (n + 1) h = tau hx z n (E hx z n h) := rfl

theorem tau_up (n : ℕ) (a : Y P {i | i < n}) : tau hx z (n + 1) (up P n a) = tau hx z n a := by
  rw [tau_succ, E_up]

theorem tau_one (n : ℕ) : tau hx z n 1 = 1 := by
  induction n with
  | zero => exact map_one (counit P)
  | succ n ih => rw [← map_one (up P n), tau_up, ih]

/-- The Markov property. -/
theorem tau_mul_g (m : ℕ) (a : Y P {i | i < m + 1}) :
    tau hx z (m + 2) (up P (m + 1) a * g P {i | i < m + 2} m) = z * tau hx z (m + 1) a := by
  rw [tau_succ, E_up_mul, E_g, mul_smul_comm, mul_one, map_smul, smul_eq_mul]

/-- The value on the framings. -/
theorem tau_mul_pow (n k : ℕ) (a : Y P {i | i < n}) :
    tau hx z (n + 1) (up P n a * t P {i | i < n + 1} n ^ k) = x k * tau hx z n a := by
  rw [tau_succ, E_up_mul, E_pow, mul_smul_comm, mul_one, map_smul, smul_eq_mul]

/-- **`tau` is a trace.** -/
theorem tau_mul_comm (n : ℕ) (u v : Y P {i | i < n}) :
    tau hx z n (u * v) = tau hx z n (v * u) := by
  induction n with
  | zero =>
    obtain ⟨r, rfl⟩ := scalar u
    rw [smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  | succ n ih =>
    -- the elements of `Y_n`
    have old : ∀ a u, tau hx z (n + 1) (u * up P n a) = tau hx z (n + 1) (up P n a * u) := by
      intro a u
      rw [tau_succ, tau_succ, E_mul_up, E_up_mul, ih]
    -- the last framing generator
    have ht : ∀ u, tau hx z (n + 1) (u * t P {i | i < n + 1} n) =
        tau hx z (n + 1) (t P {i | i < n + 1} n * u) := by
      intro u
      induction u using induction_top with
      | ha u v hu hv => rw [add_mul, mul_add, map_add, map_add, hu, hv]
      | h1 a k => rw [← mul_assoc, t_comm, mul_assoc, mul_assoc, ← pow_succ, ← pow_succ']
      | h2 m hm a a' =>
        subst hm
        have h1 := g_mul_pow (P := P) m 1
        have h2 := pow_mul_g (P := P) m 1
        rw [pow_one, pow_one] at h1 h2
        have e1 : up P (m + 1) a * g P {i | i < m + 2} m * up P (m + 1) a' *
            t P {i | i < m + 2} (m + 1) = up P (m + 1) (a * t P _ m) * g P {i | i < m + 2} m *
              up P (m + 1) a' := by
          rw [mul_assoc, ← t_comm, map_mul, mul_assoc _ (up P (m + 1) (t P _ m)), h2]
          simp only [mul_assoc]
        have e2 : t P {i | i < m + 2} (m + 1) * (up P (m + 1) a * g P {i | i < m + 2} m *
            up P (m + 1) a') = up P (m + 1) a * g P {i | i < m + 2} m *
              up P (m + 1) (t P _ m * a') := by
          rw [← mul_assoc, ← mul_assoc, t_comm, mul_assoc _ (t P _ (m + 1)), ← h1, map_mul]
          simp only [mul_assoc]
        rw [e1, e2, tau_succ hx z (m + 1), tau_succ hx z (m + 1), E_mul_up, E_mul_up, E_up_mul,
          E_up_mul, E_g]
        simp only [mul_smul_comm, smul_mul_assoc, mul_one, mul_assoc]
    -- the last braid generator
    have hg : ∀ m, n = m + 1 → ∀ u, tau hx z (n + 1) (u * g P {i | i < n + 1} m) =
        tau hx z (n + 1) (g P {i | i < n + 1} m * u) := by
      intro m hm u
      subst hm
      induction u using induction_top with
      | ha u v hu hv => rw [add_mul, mul_add, map_add, map_add, hu, hv]
      | h1 a k =>
        rw [mul_assoc, ← g_mul_pow, ← t_pow_comm, ← mul_assoc (g P _ m), ← pow_mul_g, ← mul_assoc,
          tau_succ hx z (m + 1), tau_succ hx z (m + 1), E_mul_up, E_up_mul, E_mul_up, E_up_mul,
          E_g]
        simp only [mul_smul_comm, smul_mul_assoc, mul_one, map_smul]
        rw [ih]
      | h2 l hl a a' =>
        obtain rfl : l = m := by omega
        set τ := t P {i | i < l + 1} l with hτ
        have hd : τ ^ P.d = 1 := (isFamily P _).pow l (Nat.lt_succ_self l)
        have e1 : up P (l + 1) a * g P {i | i < l + 2} l * up P (l + 1) a' * g P _ l =
            up P (l + 1) a * (g P {i | i < l + 2} l * up P (l + 1) a' * g P _ l) := by
          simp only [mul_assoc]
        have e2 : g P {i | i < l + 2} l * (up P (l + 1) a * g P _ l * up P (l + 1) a') =
            g P {i | i < l + 2} l * up P (l + 1) a * g P _ l * up P (l + 1) a' := by
          simp only [mul_assoc]
        have e3 : tau hx z (l + 1) (a * up P l (E hx z l a')) =
            tau hx z (l + 1) (up P l (E hx z l a) * a') := by
          rw [tau_succ, tau_succ, E_mul_up, E_up_mul]
        have e4 : ∑ s ∈ range P.d, tau hx z (l + 1) (a * (τ ^ s * a' * τ ^ (P.d - s))) =
            ∑ s ∈ range P.d, tau hx z (l + 1) (τ ^ s * a * τ ^ (P.d - s) * a') := by
          rw [sum_flip (k := fun s => tau hx z (l + 1) (τ ^ s * a * τ ^ (P.d - s) * a'))
            (by simp only [hd, Nat.sub_self, pow_zero, Nat.sub_zero])]
          refine sum_congr rfl fun s hs => ?_
          rw [Nat.sub_sub_self (mem_range.1 hs).le, ← mul_assoc, ih, ← mul_assoc]
          simp only [mul_assoc]
        rw [e1, e2, tau_succ hx z (l + 1), tau_succ hx z (l + 1), E_up_mul, E_mul_up, E_conj,
          E_conj, mul_add, add_mul,
          map_add, map_add, mul_smul_comm, smul_mul_assoc, map_smul, map_smul, e3, mul_smul_comm,
          smul_mul_assoc, map_smul, map_smul, mul_sum, sum_mul, map_sum, map_sum, e4]
    induction v using induction_left generalizing u with
    | h1 => rw [mul_one, one_mul]
    | ha v w hv hw => rw [mul_add, add_mul, map_add, map_add, hv, hw]
    | hr r v hv => rw [mul_smul_comm, smul_mul_assoc, map_smul, map_smul, hv]
    | ht i hi v hv =>
      rw [← mul_assoc, hv, ← mul_assoc]
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.1 hi) with rfl | hi
      · rw [ht, mul_assoc]
      · rw [← up_t hi, old, mul_assoc]
    | hg i hi v hv =>
      rw [← mul_assoc, hv, ← mul_assoc]
      rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.1 hi) with rfl | hi
      · rw [hg i rfl, mul_assoc]
      · rw [← up_g hi, old, mul_assoc]

end YokonumaMarkov
