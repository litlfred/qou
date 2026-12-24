import BraidKnotOctonion.TypeBMarkov.Expectation

/-!
# The Markov trace with one parameter `y`

`tau z y n : H_n → R` is the composition of the conditional expectations.

* `tau_mul_comm`: it is a trace.
* `tau_incl`, `tau_mul_gen`: it is compatible with `H_n → H_{n+1}`, and has the Markov property.
* `tau_theta`: `tau (h θ_n) = y tau h` for `θ_n = g_n … g₁ t g₁⁻¹ … g_n⁻¹`. So the value at the
  product `θ_0 θ_1 … θ_{k-1}` is `y^k`.

This is the trace of Lambropoulou. The base is any commutative ring.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, Section 4 (the trace with y_k = y^k).
-/

set_option autoImplicit false

namespace TypeBMarkov

variable {R : Type*} [CommRing R] {P : Params R}

/-- The inclusion of `H_n` in `H_{n+1}`. -/
abbrev up (P : Params R) (n : ℕ) : H P {i | i < n} →ₐ[R] H P {i | i < n + 1} :=
  incl P (Nat.le_succ n)

/-- The last generator commutes with `H_n`, two steps below. -/
theorem last_comm (m : ℕ) (x : H P {i | i < m}) :
    gen P {i | i < m + 2} (m + 1) * up P (m + 1) (up P m x) =
      up P (m + 1) (up P m x) * gen P {i | i < m + 2} (m + 1) := by
  induction x using induction_left with
  | h1 => simp
  | ha x y hx hy => rw [map_add, map_add, mul_add, add_mul, hx, hy]
  | hr r x hx => rw [map_smul, map_smul, mul_smul_comm, smul_mul_assoc, hx]
  | hg i hi x hx =>
    have hi : i < m := hi
    have := (gen_isFamily P {i | i < m + 2}).comm i (m + 1) (by omega) (by change i < m + 2; omega)
      (by change m + 1 < m + 2; omega)
    rw [map_mul, map_mul, incl_gen _ hi, incl_gen _ (by omega), ← mul_assoc, ← this, mul_assoc, hx,
      mul_assoc]

/-- The Jucys–Murphy element of `H_{n+1}`. -/
def jm (P : Params R) (n : ℕ) : H P {i | i < n + 1} := word (gen P {i | i < n + 1}) n (2 * n + 1)

theorem up_jm (n : ℕ) : up P (n + 1) (jm P n) = word (gen P {i | i < n + 2}) n (2 * n + 1) := by
  rw [jm, map_word]
  exact word_congr le_rfl fun i hi => incl_gen _ (by omega)

theorem jm_succ (n : ℕ) : jm P (n + 1) =
    gen P {i | i < n + 2} (n + 1) * up P (n + 1) (jm P n) * gen P {i | i < n + 2} (n + 1) := by
  rw [up_jm, jm, word_top_succ]

theorem jm_comm (n : ℕ) (x : H P {i | i < n}) : jm P n * up P n x = up P n x * jm P n := by
  induction x using induction_left with
  | h1 => simp
  | ha x y hx hy => rw [map_add, mul_add, add_mul, hx, hy]
  | hr r x hx => rw [map_smul, mul_smul_comm, smul_mul_assoc, hx]
  | hg i hi x hx =>
    have hi : i < n := hi
    have := (gen_isFamily P {i | i < n + 1}).mul_word_high (n := n)
      (fun i hi => Nat.lt_succ_of_le hi) (i := i) (j := 2 * n + 1) (by omega) le_rfl
    rw [map_mul, incl_gen _ hi, ← mul_assoc, jm, ← this, mul_assoc, ← jm, hx, mul_assoc]

theorem gen_sq (m : ℕ) : gen P {i | i < m + 2} (m + 1) * gen P {i | i < m + 2} (m + 1) =
    P.a • gen P {i | i < m + 2} (m + 1) + (P.b : R) • 1 :=
  (gen_isFamily P {i | i < m + 2}).quad (m + 1) (by change m + 1 < m + 2; omega)

variable (z y : R)

/-- The expectation of `J`. -/
theorem expect_jm (n : ℕ) : expect P z y n (jm P n) = top P z y (gen P {i | i < n}) n :=
  expect_top z y n

/-- **The expectation of `g x g`**, for `x` in `H_{m+1}` and `g = g_{m+1}`. -/
theorem expect_conj (m : ℕ) (x : H P {i | i < m + 1}) :
    expect P z y (m + 1) (gen P {i | i < m + 2} (m + 1) * up P (m + 1) x *
      gen P {i | i < m + 2} (m + 1)) =
        (P.b : R) • up P m (expect P z y m x) + (P.a * z) • x := by
  set g := gen P {i | i < m + 2} (m + 1) with hg
  have hE : expect P z y (m + 1) g = z • 1 := expect_gen z y (by omega)
  have hEr : ∀ h x, expect P z y (m + 1) (h * up P (m + 1) x) = expect P z y (m + 1) h * x :=
    expect_mul_incl z y (m + 1)
  have hEl : ∀ x h, expect P z y (m + 1) (up P (m + 1) x * h) = x * expect P z y (m + 1) h :=
    expect_incl_mul z y (m + 1)
  induction x using induction_top with
  | ha x x' hx hx' =>
    rw [map_add, mul_add, add_mul, map_add, hx, hx', map_add, map_add]
    module
  | h1 x =>
    rw [last_comm, mul_assoc, gen_sq, mul_add, mul_smul_comm, mul_smul_comm, mul_one, map_add,
      map_smul, map_smul, hEl, hE, expect_incl, expect_incl, mul_smul_comm, mul_one]
    module
  | h2 hm x x' =>
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    set G := gen P {i | i < m + 1 + 1} (m + 1) with hG
    have hu : up P (m + 1 + 1) G = gen P {i | i < m + 1 + 2} (m + 1) := incl_gen _ (by omega)
    have hb : g * up P (m + 1 + 1) G * g = up P (m + 1 + 1) G * g * up P (m + 1 + 1) G := by
      rw [hu]
      exact ((gen_isFamily P {i | i < m + 1 + 2}).braid m (by change m + 1 < m + 1 + 2; omega)
        (by change m + 2 < m + 1 + 2; omega)).symm
    have e1 : g * up P (m + 1 + 1) (up P (m + 1) x * G * up P (m + 1) x') * g =
        up P (m + 1 + 1) (up P (m + 1) x * G) * g * up P (m + 1 + 1) (G * up P (m + 1) x') := by
      simp only [map_mul]
      calc _ = (g * up P (m + 1 + 1) (up P (m + 1) x)) * up P (m + 1 + 1) G *
            (up P (m + 1 + 1) (up P (m + 1) x') * g) := by simp only [mul_assoc]
        _ = up P (m + 1 + 1) (up P (m + 1) x) * (g * up P (m + 1 + 1) G * g) *
            up P (m + 1 + 1) (up P (m + 1) x') := by
          rw [last_comm, ← last_comm (m + 1) x']
          simp only [mul_assoc, hg]
        _ = _ := by
          rw [hb]
          simp only [mul_assoc]
    have hz : expect P z y (m + 1) G = z • 1 := expect_gen z y (by omega)
    have hq : ∀ v, G * (G * v) = P.a • (G * v) + (P.b : R) • v := fun v => by
      rw [← mul_assoc, hG, gen_sq, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul]
    rw [e1, hEr, hEl, hE, expect_mul_incl, expect_incl_mul, hz]
    simp only [map_mul, mul_smul_comm, smul_mul_assoc, mul_one, map_smul, mul_assoc, hq, mul_add]
    module
  | h3 x =>
    have e1 : g * up P (m + 1) (word (gen P {i | i < m + 1}) m (2 * m + 1) * up P m x) * g =
        jm P (m + 1) * up P (m + 1) (up P m x) := by
      rw [map_mul, ← mul_assoc, mul_assoc _ _ g, ← last_comm, ← mul_assoc]
      exact congrArg (· * _) (jm_succ m).symm
    rw [e1, hEr, expect_jm, expect_mul_incl]
    change _ = (P.b : R) • up P m (expect P z y m (jm P m) * x) + _
    rw [expect_jm, top, map_mul, map_top, add_mul, smul_mul_assoc, smul_mul_assoc]
    congr 3
    exact top_congr fun _ hi => (incl_gen _ hi).symm

/-- `H_0` is the ring of scalars. -/
theorem scalar (x : H P {i | i < 0}) : ∃ r : R, x = r • 1 := by
  induction x using induction_left with
  | h1 => exact ⟨1, (one_smul _ _).symm⟩
  | ha x y hx hy =>
    obtain ⟨r, rfl⟩ := hx
    obtain ⟨r', rfl⟩ := hy
    exact ⟨r + r', (add_smul _ _ _).symm⟩
  | hr r x hx =>
    obtain ⟨r', rfl⟩ := hx
    exact ⟨r * r', smul_smul _ _ _⟩
  | hg i hi => exact absurd hi (Nat.not_lt_zero i)

theorem zero_isFamily : IsFamily P {i | i < 0} (0 : ℕ → R) :=
  ⟨fun i hi => absurd hi (Nat.not_lt_zero i), fun _ hi => absurd hi (Nat.not_lt_zero _),
    fun hi => absurd hi (Nat.not_lt_zero _), fun i _ _ hi => absurd hi (Nat.not_lt_zero i)⟩

variable (P) in
/-- **The trace**, by composition of the expectations. -/
def tau : (n : ℕ) → H P {i | i < n} →ₗ[R] R
  | 0 => (lift zero_isFamily fun _ _ => rfl).toLinearMap
  | n + 1 => (tau n).comp (expect P z y n)

theorem tau_succ (n : ℕ) (x : H P {i | i < n + 1}) :
    tau P z y (n + 1) x = tau P z y n (expect P z y n x) := rfl

theorem tau_one (n : ℕ) : tau P z y n 1 = 1 := by
  induction n with
  | zero => exact map_one (lift zero_isFamily fun _ _ => rfl)
  | succ n ih => rw [tau_succ, expect_one, ih]

theorem tau_incl (n : ℕ) (x : H P {i | i < n}) : tau P z y (n + 1) (up P n x) = tau P z y n x := by
  rw [tau_succ, expect_incl]

/-- The Markov property. -/
theorem tau_mul_gen {n : ℕ} (hn : 1 ≤ n) (x : H P {i | i < n}) :
    tau P z y (n + 1) (up P n x * gen P {i | i < n + 1} n) = z * tau P z y n x := by
  rw [tau_succ, expect_incl_mul, expect_gen z y hn, mul_smul_comm, mul_one, map_smul, smul_eq_mul]

/-- **`tau` is a trace.** -/
theorem tau_mul_comm (n : ℕ) (x x' : H P {i | i < n}) :
    tau P z y n (x * x') = tau P z y n (x' * x) := by
  induction n with
  | zero =>
    obtain ⟨r, rfl⟩ := scalar x
    rw [smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  | succ n ih =>
    -- it is enough to consider the generators
    suffices h : ∀ i < n + 1, ∀ x, tau P z y (n + 1) (x * gen P {i | i < n + 1} i) =
        tau P z y (n + 1) (gen P {i | i < n + 1} i * x) by
      induction x' using induction_left generalizing x with
      | h1 => rw [mul_one, one_mul]
      | ha u v hu hv => rw [mul_add, add_mul, map_add, map_add, hu, hv]
      | hr r u hu => rw [mul_smul_comm, smul_mul_assoc, map_smul, map_smul, hu]
      | hg i hi u hu => rw [← mul_assoc, hu, ← mul_assoc, h i hi, mul_assoc]
    intro i hi x
    by_cases hin : i < n
    · rw [← incl_gen (Nat.le_succ n) hin, tau_succ, tau_succ, expect_mul_incl, expect_incl_mul, ih]
    obtain rfl : i = n := by omega
    -- elements of `H_n`
    have case1 : ∀ x, tau P z y (i + 1) (up P i x * gen P {j | j < i + 1} i) =
        tau P z y (i + 1) (gen P {j | j < i + 1} i * up P i x) := by
      intro x
      rw [tau_succ, tau_succ, expect_mul_incl, expect_incl_mul, ih]
    cases i with
    | zero =>
      induction x using induction_top with
      | ha u v hu hv => rw [add_mul, mul_add, map_add, map_add, hu, hv]
      | h1 x => exact case1 x
      | h2 h => omega
      | h3 x =>
        obtain ⟨r, rfl⟩ := scalar x
        have : word (gen P {j | j < 0 + 1}) 0 (2 * 0 + 1) = gen P {j | j < 0 + 1} 0 := by
          simp [word]
        rw [this, map_smul, map_one, mul_smul_comm, mul_one, smul_mul_assoc, mul_smul_comm]
    | succ m =>
      set g := gen P {j | j < m + 1 + 1} (m + 1) with hg
      have hq : g * g = P.a • g + (P.b : R) • 1 := gen_sq m
      have hl : ∀ x, g * up P (m + 1) (up P m x) = up P (m + 1) (up P m x) * g := last_comm m
      -- the trace of a product with an element of `H_m`
      have pull : ∀ (u : H P {j | j < m}) (v : H P {j | j < m + 1}),
          tau P z y (m + 1) (up P m u * v) = tau P z y m (u * expect P z y m v) := fun u v => by
        rw [tau_succ, expect_incl_mul]
      induction x using induction_top with
      | ha u v hu hv => rw [add_mul, mul_add, map_add, map_add, hu, hv]
      | h1 x => exact case1 x
      | h2 _ x x' =>
        have e1 : tau P z y (m + 1 + 1) (up P (m + 1) x * g * up P (m + 1) x' * g) =
            tau P z y (m + 1) (x * ((P.b : R) • up P m (expect P z y m x') + (P.a * z) • x')) := by
          rw [mul_assoc, mul_assoc, ← mul_assoc g, tau_succ, expect_incl_mul, expect_conj]
        have e2 : tau P z y (m + 1 + 1) (g * (up P (m + 1) x * g * up P (m + 1) x')) =
            tau P z y (m + 1) (((P.b : R) • up P m (expect P z y m x) + (P.a * z) • x) * x') := by
          rw [← mul_assoc, ← mul_assoc, tau_succ, expect_mul_incl, expect_conj]
        have e3 : tau P z y (m + 1) (x * up P m (expect P z y m x')) =
            tau P z y (m + 1) (up P m (expect P z y m x) * x') := by
          rw [ih, pull, pull, ← tau_incl z y m, ← tau_incl z y m, map_mul (up P m),
            map_mul (up P m), ih]
        rw [e1, e2, mul_add, add_mul, map_add, map_add, mul_smul_comm, mul_smul_comm,
          smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, map_smul, e3]
      | h3 x =>
        change tau P z y (m + 1 + 1) (jm P (m + 1) * up P (m + 1) x * g) =
          tau P z y (m + 1 + 1) (g * (jm P (m + 1) * up P (m + 1) x))
        have hJ : jm P (m + 1) = g * up P (m + 1) (jm P m) * g := jm_succ m
        induction x using induction_top with
        | ha u v hu hv => rw [map_add, mul_add, add_mul, mul_add, map_add, map_add, hu, hv]
        | h1 x =>
          have e1 : jm P (m + 1) * up P (m + 1) (up P m x) * g =
              P.a • (g * up P (m + 1) (jm P m * up P m x) * g) +
                (P.b : R) • (g * up P (m + 1) (jm P m * up P m x)) := by
            rw [hJ, mul_assoc, ← hl, map_mul]
            calc _ = g * up P (m + 1) (jm P m) * (g * g) * up P (m + 1) (up P m x) := by
                  simp only [mul_assoc]
              _ = P.a • (g * up P (m + 1) (jm P m) * (g * up P (m + 1) (up P m x))) +
                  (P.b : R) • (g * up P (m + 1) (jm P m) * up P (m + 1) (up P m x)) := by
                rw [hq, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, mul_smul_comm, mul_one,
                  smul_mul_assoc, mul_assoc]
              _ = _ := by rw [hl]; simp only [mul_assoc]
          have e2 : g * (jm P (m + 1) * up P (m + 1) (up P m x)) =
              P.a • (g * up P (m + 1) (jm P m * up P m x) * g) +
                (P.b : R) • (up P (m + 1) (jm P m * up P m x) * g) := by
            rw [hJ, map_mul]
            calc _ = (g * g) * up P (m + 1) (jm P m) * (g * up P (m + 1) (up P m x)) := by
                  simp only [mul_assoc]
              _ = _ := by
                rw [hq, hl]
                simp only [add_mul, smul_mul_assoc, one_mul, mul_assoc]
          rw [e1, e2, map_add, map_add, map_smul, map_smul, map_smul, case1]
        | h2 hm x x' =>
          obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
          set G := gen P {i | i < m + 1 + 1} (m + 1) with hG
          have hu : up P (m + 1 + 1) G = gen P {i | i < m + 1 + 2} (m + 1) := incl_gen _ (by omega)
          have hb : g * up P (m + 1 + 1) G * g = up P (m + 1 + 1) G * g * up P (m + 1 + 1) G := by
            rw [hu]
            exact ((gen_isFamily P {i | i < m + 1 + 2}).braid m
              (by change m + 1 < m + 1 + 2; omega) (by change m + 2 < m + 1 + 2; omega)).symm
          have hGG : G * G = P.a • G + (P.b : R) • 1 := gen_sq m
          have hz : expect P z y (m + 1) G = z • 1 := expect_gen z y (by omega)
          set w := expect P z y (m + 1) (jm P (m + 1) * G) with hw
          set e := expect P z y (m + 1) (jm P (m + 1)) with he
          have f1 : expect P z y (m + 1 + 1) (jm P (m + 1 + 1) * up P (m + 1 + 1) G * g) =
              ((P.b : R) • up P (m + 1) w + (P.a * z) • (jm P (m + 1) * G)) * G := by
            have : jm P (m + 1 + 1) * up P (m + 1 + 1) G * g =
                g * up P (m + 1 + 1) (jm P (m + 1) * G) * g * up P (m + 1 + 1) G := by
              rw [hJ, map_mul]
              calc _ = g * up P (m + 1 + 1) (jm P (m + 1)) * (g * up P (m + 1 + 1) G * g) := by
                    simp only [mul_assoc]
                _ = _ := by rw [hb]; simp only [mul_assoc]
            rw [this, expect_mul_incl, expect_conj]
          have f2 : expect P z y (m + 1 + 1) (g * jm P (m + 1 + 1) * up P (m + 1 + 1) G) =
              (P.a • ((P.b : R) • up P (m + 1) e + (P.a * z) • jm P (m + 1)) +
                (P.b * z) • jm P (m + 1)) * G := by
            have : g * jm P (m + 1 + 1) = P.a • (g * up P (m + 1 + 1) (jm P (m + 1)) * g) +
                (P.b : R) • (up P (m + 1 + 1) (jm P (m + 1)) * g) := by
              rw [hJ]
              calc _ = (g * g) * up P (m + 1 + 1) (jm P (m + 1)) * g := by simp only [mul_assoc]
                _ = _ := by rw [hq]; simp only [add_mul, smul_mul_assoc, one_mul]
            rw [expect_mul_incl, this, map_add, map_smul, map_smul, expect_conj, expect_incl_mul,
              expect_gen z y (by omega), mul_smul_comm, mul_one, smul_smul]
          -- both sides as traces on `H_{m+1}`
          have c1 : tau P z y (m + 1 + 1 + 1) (jm P (m + 1 + 1) *
              up P (m + 1 + 1) (up P (m + 1) x * G * up P (m + 1) x') * g) =
                tau P z y (m + 1 + 1) (up P (m + 1) (x' * x) * (((P.b : R) • up P (m + 1) w +
                  (P.a * z) • (jm P (m + 1) * G)) * G)) := by
            have : jm P (m + 1 + 1) * up P (m + 1 + 1) (up P (m + 1) x * G * up P (m + 1) x') * g =
                up P (m + 1 + 1) (up P (m + 1) x) * (jm P (m + 1 + 1) * up P (m + 1 + 1) G * g) *
                  up P (m + 1 + 1) (up P (m + 1) x') := by
              simp only [map_mul]
              calc _ = (jm P (m + 1 + 1) * up P (m + 1 + 1) (up P (m + 1) x)) *
                    up P (m + 1 + 1) G * (up P (m + 1 + 1) (up P (m + 1) x') * g) := by
                    simp only [mul_assoc]
                _ = _ := by rw [jm_comm, ← hl]; simp only [mul_assoc]
            rw [this, tau_succ, expect_mul_incl, expect_incl_mul, f1, ih, ← mul_assoc, ← map_mul]
          have c2 : tau P z y (m + 1 + 1 + 1) (g * (jm P (m + 1 + 1) *
              up P (m + 1 + 1) (up P (m + 1) x * G * up P (m + 1) x'))) =
                tau P z y (m + 1 + 1) (up P (m + 1) (x' * x) * ((P.a • ((P.b : R) •
                  up P (m + 1) e + (P.a * z) • jm P (m + 1)) + (P.b * z) • jm P (m + 1)) * G)) := by
            have : g * (jm P (m + 1 + 1) *
                up P (m + 1 + 1) (up P (m + 1) x * G * up P (m + 1) x')) =
                up P (m + 1 + 1) (up P (m + 1) x) * (g * jm P (m + 1 + 1) * up P (m + 1 + 1) G) *
                  up P (m + 1 + 1) (up P (m + 1) x') := by
              simp only [map_mul]
              calc _ = g * (jm P (m + 1 + 1) * up P (m + 1 + 1) (up P (m + 1) x)) *
                    up P (m + 1 + 1) G * up P (m + 1 + 1) (up P (m + 1) x') := by
                    simp only [mul_assoc]
                _ = (g * up P (m + 1 + 1) (up P (m + 1) x)) * jm P (m + 1 + 1) *
                    up P (m + 1 + 1) G * up P (m + 1 + 1) (up P (m + 1) x') := by
                    rw [jm_comm]; simp only [mul_assoc]
                _ = _ := by rw [hl]; simp only [mul_assoc]
            rw [this, tau_succ, expect_mul_incl, expect_incl_mul, f2, ih, ← mul_assoc, ← map_mul]
          have p1 : ∀ v, tau P z y (m + 1 + 1) (up P (m + 1) (x' * x) * (up P (m + 1) v * G)) =
              z * tau P z y (m + 1) (x' * x * v) := fun v => by
            rw [pull, expect_incl_mul, hz, mul_smul_comm, mul_one, mul_smul_comm, map_smul,
              smul_eq_mul]
          have p2 : tau P z y (m + 1 + 1) (up P (m + 1) (x' * x) * (jm P (m + 1) * G)) =
              tau P z y (m + 1) (x' * x * w) := pull _ _
          have p3 : tau P z y (m + 1 + 1) (up P (m + 1) (x' * x) * jm P (m + 1)) =
              tau P z y (m + 1) (x' * x * e) := pull _ _
          have p4 : jm P (m + 1) * G * G =
              P.a • (jm P (m + 1) * G) + (P.b : R) • jm P (m + 1) := by
            rw [mul_assoc, hGG, mul_add, mul_smul_comm, mul_smul_comm, mul_one]
          rw [c1, c2]
          simp only [add_mul, smul_mul_assoc, p4, mul_add, mul_smul_comm, map_add, map_smul, p1, p2,
            p3, smul_eq_mul, smul_add]
          ring
        | h3 x =>
          have hc := jm_comm (P := P) (m + 1) (jm P m)
          have e1 : jm P (m + 1) * up P (m + 1) (jm P m) * g =
              g * (jm P (m + 1) * up P (m + 1) (jm P m)) := by
            calc _ = g * (up P (m + 1) (jm P m) * (g * up P (m + 1) (jm P m) * g)) := by
                  nth_rewrite 1 [hJ]
                  simp only [mul_assoc]
              _ = _ := by rw [← hJ, ← hc]
          congr 1
          change jm P (m + 1) * up P (m + 1) (jm P m * up P m x) * g =
            g * (jm P (m + 1) * up P (m + 1) (jm P m * up P m x))
          rw [map_mul]
          calc _ = jm P (m + 1) * up P (m + 1) (jm P m) * (up P (m + 1) (up P m x) * g) := by
                simp only [mul_assoc]
            _ = jm P (m + 1) * up P (m + 1) (jm P m) * g * up P (m + 1) (up P m x) := by
                rw [← hl]
                simp only [mul_assoc]
            _ = _ := by rw [e1]; simp only [mul_assoc]

/-! ### The elements `θ_n` -/

section Theta

variable {A : Type*} [Ring A] [Algebra R A]

/-- The inverse of `s i`, for `i ≥ 1`. -/
def inv (P : Params R) (s : ℕ → A) (i : ℕ) : A := ((P.b⁻¹ : Rˣ) : R) • (s i - P.a • 1)

/-- **The elements `θ_n = g_n … g₁ t g₁⁻¹ … g_n⁻¹`**, written `t_n'` in the source. -/
def theta (P : Params R) (s : ℕ → A) : ℕ → A
  | 0 => s 0
  | n + 1 => s (n + 1) * theta P s n * inv P s (n + 1)

theorem map_inv {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B) (s : ℕ → A) (i : ℕ) :
    f (inv P s i) = inv P (fun i => f (s i)) i := by
  rw [inv, inv, map_smul, map_sub, map_smul, map_one]

theorem map_theta {B : Type*} [Ring B] [Algebra R B] (f : A →ₐ[R] B) (s : ℕ → A) (n : ℕ) :
    f (theta P s n) = theta P (fun i => f (s i)) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [theta, theta, map_mul, map_mul, ih, map_inv]

theorem theta_congr {s s' : ℕ → A} {n : ℕ} (h : ∀ i ≤ n, s i = s' i) :
    theta P s n = theta P s' n := by
  induction n with
  | zero => exact h 0 le_rfl
  | succ n ih => rw [theta, theta, ih fun i hi => h i (by omega), h _ le_rfl, inv, inv, h _ le_rfl]

theorem IsFamily.mul_inv {S : Set ℕ} {s : ℕ → A} (hs : IsFamily P S s) {i : ℕ} (hi : i + 1 ∈ S) :
    s (i + 1) * inv P s (i + 1) = 1 ∧ inv P s (i + 1) * s (i + 1) = 1 := by
  have hq : s (i + 1) * s (i + 1) = P.a • s (i + 1) + (P.b : R) • 1 := hs.quad _ hi
  constructor
  · rw [inv, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, hq, add_sub_cancel_left, smul_smul,
      Units.inv_mul, one_smul]
  · rw [inv, smul_mul_assoc, sub_mul, smul_mul_assoc, one_mul, hq, add_sub_cancel_left, smul_smul,
      Units.inv_mul, one_smul]

end Theta

theorem expect_theta (n : ℕ) : expect P z y n (theta P (gen P {i | i < n + 1}) n) = y • 1 := by
  induction n with
  | zero =>
    have h := expect_top (P := P) z y 0
    rwa [show word (gen P {i | i < 0 + 1}) 0 (2 * 0 + 1) = gen P {i | i < 0 + 1} 0 by
      simp [word]] at h
  | succ m ih =>
    have h1 : theta P (gen P {i | i < m + 1 + 1}) m =
        up P (m + 1) (theta P (gen P {i | i < m + 1}) m) := by
      rw [map_theta]
      exact theta_congr fun i hi => (incl_gen _ (by omega)).symm
    rw [theta, h1, inv, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, map_smul, map_sub, map_smul,
      expect_conj, expect_mul_incl, expect_gen z y (by omega), ih, smul_mul_assoc, one_mul,
      map_smul, map_one]
    have h2 : ((P.b⁻¹ : Rˣ) : R) * P.b = 1 := Units.inv_mul _
    rw [smul_smul P.a, add_sub_cancel_right, smul_smul, h2, one_smul]

theorem tau_theta (n : ℕ) (x : H P {i | i < n}) :
    tau P z y (n + 1) (up P n x * theta P (gen P {i | i < n + 1}) n) = y * tau P z y n x := by
  rw [tau_succ, expect_incl_mul, expect_theta, mul_smul_comm, mul_one, map_smul, smul_eq_mul]

end TypeBMarkov
