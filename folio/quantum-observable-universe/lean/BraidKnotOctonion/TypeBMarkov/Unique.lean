import BraidKnotOctonion.TypeBMarkov.Union

/-!
# A Markov trace is determined by `z` and the values `y₁, y₂, …`

Let `D` be the difference of two Markov traces with the same data. By induction on `n`, `D` is `0`
on `H_n`. Suppose this is true for `n`. Write `Π(j, m) = θ_j θ_{j+1} … θ_{j+m-1}`.

* `shift`: a unit that commutes with `H_j` conjugates `Π(j, m)` to `Π(j+1, m)`. So for `j + m = n`
  and `h ∈ H_j`, `D (h Π(j+1, m)) = D (h Π(j, m)) = 0`. In the same way
  `D (h g_j Π(j+1, m)) = z D (h Π(j, m)) = 0`. The source has the same step.
* `cyclic`: `D (a b Π(j, m)) = D (b a Π(j, m))` for `a, b ∈ H_j` and `j + m = n + 1`. The
  commutator of `b` and `θ_j` is in `H_j + H_j g_j H_j`, where the first point applies.
* `vanish`: `D (a Π(j, m)) = 0` for `a ∈ H_j` and `j + m = n + 1`, by induction on `j`. For
  `j = 0` it is the condition on the values. The step uses
  `H_{j+1} = H_j + H_j g_j H_j + H_j θ_j`. For `j = n + 1` it says that `D` is `0` on `H_{n+1}`.

-- Ref: [geck-lambropoulou-2004] arXiv:math/0405508, Theorem 4.3 (uniqueness).
-/

set_option autoImplicit false

namespace TypeBMarkov

variable {R : Type*} [CommRing R] (P : Params R)

/-- All the generators. -/
abbrev g (i : ℕ) : H P Set.univ := gen P Set.univ i

/-- The image of `H_n` in the union. -/
abbrev B (n : ℕ) : Subalgebra R (H P Set.univ) := (emb P n).range

theorem g_isFamily : IsFamily P Set.univ (g P) := gen_isFamily P Set.univ

/-- The generator `g_{k+1}`, as a unit. -/
def G (k : ℕ) : (H P Set.univ)ˣ :=
  ⟨g P (k + 1), inv P (g P) (k + 1), ((g_isFamily P).mul_inv (Set.mem_univ _)).1,
    ((g_isFamily P).mul_inv (Set.mem_univ _)).2⟩

variable {P}

theorem B_mono {n m : ℕ} (h : n ≤ m) : B P n ≤ B P m := by
  rintro _ ⟨x, rfl⟩
  exact ⟨incl P h x, emb_incl h x⟩

theorem g_mem {i n : ℕ} (h : i < n) : g P i ∈ B P n := ⟨gen P _ i, emb_gen h⟩

theorem G_mem {k n : ℕ} (h : k + 1 < n) : (G P k : H P Set.univ) ∈ B P n := g_mem h

theorem G_inv_mem {k n : ℕ} (h : k + 1 < n) : ((G P k)⁻¹ : (H P Set.univ)ˣ).1 ∈ B P n :=
  (B P n).smul_mem ((B P n).sub_mem (g_mem h) ((B P n).smul_mem (B P n).one_mem _)) _

theorem theta_mem {i n : ℕ} (h : i < n) : theta P (g P) i ∈ B P n := by
  induction i with
  | zero => exact g_mem h
  | succ i ih => exact mul_mem (mul_mem (G_mem h) (ih (by omega))) (G_inv_mem h)

theorem prodTheta_mem {j m n : ℕ} (h : j + m ≤ n) : prodTheta P (g P) j m ∈ B P n := by
  induction m generalizing j with
  | zero => exact one_mem _
  | succ m ih =>
    rw [prodTheta_succ]
    exact mul_mem (theta_mem (by omega)) (ih (by omega))

/-- A generator commutes with `H_n` if its index is larger than `n`. -/
theorem G_comm {k n : ℕ} (h : n ≤ k) {x : H P Set.univ} (hx : x ∈ B P n) :
    Commute (G P k : H P Set.univ) x := by
  obtain ⟨x, rfl⟩ := hx
  change Commute _ (emb P n x)
  induction x using induction_left with
  | h1 => rw [map_one]; exact Commute.one_right _
  | ha x y hx hy => rw [map_add]; exact hx.add_right hy
  | hr r x hx => rw [map_smul]; exact hx.smul_right r
  | hg i hi x hx =>
    have hi : i < n := hi
    rw [map_mul, emb_gen hi]
    exact Commute.mul_right ((g_isFamily P).commute (.inr (by omega)) (Set.mem_univ _)
      (Set.mem_univ _)) hx

theorem theta_succ (i : ℕ) : theta P (g P) (i + 1) =
    (G P i : H P Set.univ) * theta P (g P) i * ((G P i)⁻¹ : (H P Set.univ)ˣ) := rfl

theorem G_braid (k : ℕ) : G P k * (G P (k + 1) * G P k) = G P (k + 1) * G P k * G P (k + 1) := by
  rw [← mul_assoc]
  exact Units.ext ((g_isFamily P).braid k (Set.mem_univ _) (Set.mem_univ _))

/-- `g_k` commutes with `θ_i` for `1 ≤ k < i`. -/
theorem G_comm_theta {k i : ℕ} (h : k + 1 < i) :
    Commute (G P k : H P Set.univ) (theta P (g P) i) := by
  induction i with
  | zero => omega
  | succ i ih =>
    by_cases hk : k + 1 < i
    · have h1 : Commute (G P k : H P Set.univ) (G P i) :=
        (g_isFamily P).commute (.inl (by omega)) (Set.mem_univ _) (Set.mem_univ _)
      rw [theta_succ]
      exact (h1.mul_right (ih hk)).mul_right h1.units_inv_right
    · obtain rfl : i = k + 1 := by omega
      have h1 : theta P (g P) (k + 1 + 1) = ((G P (k + 1) * G P k : (H P Set.univ)ˣ) : H P Set.univ)
          * theta P (g P) k * ((G P (k + 1) * G P k)⁻¹ : (H P Set.univ)ˣ) := by
        rw [theta_succ, theta_succ, mul_inv_rev, Units.val_mul, Units.val_mul]
        simp only [mul_assoc]
      have h2 : G P (k + 1) * (G P (k + 1) * G P k)⁻¹ = (G P (k + 1) * G P k)⁻¹ * G P k := by
        rw [eq_inv_mul_iff_mul_eq, ← mul_assoc, ← G_braid, mul_inv_cancel_right]
      have h3 : Commute (G P (k + 1) : H P Set.univ) (theta P (g P) k) :=
        G_comm (n := k + 1) le_rfl (theta_mem (Nat.lt_succ_self k))
      rw [h1]
      set u := G P (k + 1) * G P k with hu
      change (G P k : H P Set.univ) * _ = _
      calc _ = ((G P k * u : (H P Set.univ)ˣ) : H P Set.univ) * theta P (g P) k *
            (u⁻¹ : (H P Set.univ)ˣ) := by
              rw [Units.val_mul (G P k) u]; simp only [mul_assoc]
        _ = (u : H P Set.univ) * (G P (k + 1) * theta P (g P) k) * (u⁻¹ : (H P Set.univ)ˣ) := by
          rw [hu, G_braid, ← hu, Units.val_mul]; simp only [mul_assoc]
        _ = (u : H P Set.univ) * theta P (g P) k *
            ((G P (k + 1) * u⁻¹ : (H P Set.univ)ˣ) : H P Set.univ) := by
          rw [h3.eq, Units.val_mul (G P (k + 1)) u⁻¹]; simp only [mul_assoc]
        _ = _ := by rw [h2, Units.val_mul u⁻¹ (G P k)]; simp only [mul_assoc]

theorem G_comm_prodTheta {k j : ℕ} (h : k + 1 < j) (m : ℕ) :
    Commute (G P k : H P Set.univ) (prodTheta P (g P) j m) := by
  induction m generalizing j with
  | zero => exact Commute.one_right _
  | succ m ih =>
    rw [prodTheta_succ]
    exact (G_comm_theta h).mul_right (ih (by omega))

/-! ### The shift -/

variable (P) in
/-- The product `g_{j+1} g_{j+2} … g_{j+m}`. -/
def U : ℕ → ℕ → (H P Set.univ)ˣ
  | _, 0 => 1
  | j, m + 1 => G P j * U (j + 1) m

theorem U_comm (j m : ℕ) {x : H P Set.univ} (hx : x ∈ B P j) :
    Commute (U P j m : H P Set.univ) x := by
  induction m generalizing j with
  | zero => exact Commute.one_left _
  | succ m ih =>
    rw [U, Units.val_mul]
    exact (G_comm le_rfl hx).mul_left (ih (j + 1) (B_mono (Nat.le_succ j) hx))

/-- **Conjugation by `g_{j+1} … g_{j+m}` moves the product by one.** -/
theorem shift (j m : ℕ) : (U P j m : H P Set.univ) * prodTheta P (g P) j m *
    ((U P j m)⁻¹ : (H P Set.univ)ˣ) = prodTheta P (g P) (j + 1) m := by
  induction m generalizing j with
  | zero => rw [prodTheta_zero, prodTheta_zero, mul_one, Units.mul_inv]
  | succ m ih =>
    have h1 := U_comm (P := P) (j + 1) m (theta_mem (Nat.lt_succ_self j))
    have h2 := G_comm_prodTheta (P := P) (k := j) (j := j + 1 + 1) (by omega) m
    rw [prodTheta_succ, prodTheta_succ, U, mul_inv_rev, Units.val_mul, Units.val_mul]
    calc _ = (G P j : H P Set.univ) * ((U P (j + 1) m : H P Set.univ) * theta P (g P) j) *
          prodTheta P (g P) (j + 1) m * ((U P (j + 1) m)⁻¹ : (H P Set.univ)ˣ) *
          ((G P j)⁻¹ : (H P Set.univ)ˣ) := by simp only [mul_assoc]
      _ = (G P j : H P Set.univ) * theta P (g P) j * ((U P (j + 1) m : H P Set.univ) *
          prodTheta P (g P) (j + 1) m * ((U P (j + 1) m)⁻¹ : (H P Set.univ)ˣ)) *
          ((G P j)⁻¹ : (H P Set.univ)ˣ) := by rw [h1.eq]; simp only [mul_assoc]
      _ = _ := by
        rw [ih, theta_succ, mul_assoc _ (prodTheta P _ _ _), ← h2.units_inv_left.eq]
        simp only [mul_assoc]

/-- The same element conjugates `g_j` to a conjugate of the last generator. -/
theorem shift_gen (j m : ℕ) : ∃ v : (H P Set.univ)ˣ, (v : H P Set.univ) ∈ B P (j + m + 1) ∧
    ((v⁻¹ : (H P Set.univ)ˣ) : H P Set.univ) ∈ B P (j + m + 1) ∧
      (U P (j + 1) m)⁻¹ * G P j * U P (j + 1) m = v * G P (j + m) * v⁻¹ := by
  induction m generalizing j with
  | zero => exact ⟨1, one_mem _, by rw [inv_one]; exact one_mem _, by simp [U]⟩
  | succ m ih =>
    obtain ⟨v, h1, h2, h3⟩ := ih (j + 1)
    have hc : U P (j + 1 + 1) m * G P j = G P j * U P (j + 1 + 1) m :=
      Units.ext (U_comm (P := P) (j + 1 + 1) m (G_mem (Nat.lt_succ_self _)))
    have hb : (G P (j + 1))⁻¹ * G P j * G P (j + 1) = G P j * G P (j + 1) * (G P j)⁻¹ := by
      rw [eq_mul_inv_iff_mul_eq, mul_assoc, mul_assoc, inv_mul_eq_iff_eq_mul, G_braid, mul_assoc]
    rw [show j + 1 + m = j + (m + 1) by omega] at h1 h2 h3
    refine ⟨G P j * v, ?_, ?_, ?_⟩
    · rw [Units.val_mul]
      exact mul_mem (G_mem (by omega)) h1
    · rw [mul_inv_rev, Units.val_mul]
      exact mul_mem h2 (G_inv_mem (by omega))
    · set V := U P (j + 1 + 1) m with hV
      calc _ = V⁻¹ * ((G P (j + 1))⁻¹ * G P j * G P (j + 1)) * V := by
            rw [U, mul_inv_rev]; simp only [mul_assoc, hV]
        _ = (V⁻¹ * G P j) * G P (j + 1) * ((G P j)⁻¹ * V) := by rw [hb]; simp only [mul_assoc]
        _ = (G P j * V⁻¹) * G P (j + 1) * (V * (G P j)⁻¹) := by
          rw [show V⁻¹ * G P j = G P j * V⁻¹ by
              rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, hc, mul_inv_cancel_right],
            show (G P j)⁻¹ * V = V * (G P j)⁻¹ by
              rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← hc, mul_inv_cancel_right]]
        _ = G P j * (V⁻¹ * G P (j + 1) * V) * (G P j)⁻¹ := by simp only [mul_assoc]
        _ = _ := by rw [h3, mul_inv_rev]; simp only [mul_assoc]

/-! ### The decomposition of `H_{j+1}` -/

variable (P) in
/-- The submodule `H_j + H_j g_j H_j`; the second term is absent for `j = 0`. -/
def M (j : ℕ) : Submodule R (H P Set.univ) :=
  Submodule.span R ({x | x ∈ B P j} ∪
    {x | 1 ≤ j ∧ ∃ h ∈ B P j, ∃ h' ∈ B P j, x = h * g P j * h'})

theorem mem_M {j : ℕ} {x : H P Set.univ} (hx : x ∈ B P j) : x ∈ M P j :=
  Submodule.subset_span (.inl hx)

theorem mem_M' {j : ℕ} (hj : 1 ≤ j) {h h' : H P Set.univ} (hh : h ∈ B P j) (hh' : h' ∈ B P j) :
    h * g P j * h' ∈ M P j :=
  Submodule.subset_span (.inr ⟨hj, h, hh, h', hh', rfl⟩)

theorem mul_mem_M {j : ℕ} {a x : H P Set.univ} (ha : a ∈ B P j) (hx : x ∈ M P j) :
    a * x ∈ M P j := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨hj, h, hh, h', hh', rfl⟩
    · exact mem_M (mul_mem ha hx)
    · rw [← mul_assoc, ← mul_assoc]
      exact mem_M' hj (mul_mem ha hh) hh'
  | zero => rw [mul_zero]; exact zero_mem _
  | add x y _ _ hx hy => rw [mul_add]; exact add_mem hx hy
  | smul r x _ hx => rw [mul_smul_comm]; exact Submodule.smul_mem _ r hx

theorem mem_M_mul {j : ℕ} {a x : H P Set.univ} (ha : a ∈ B P j) (hx : x ∈ M P j) :
    x * a ∈ M P j := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨hj, h, hh, h', hh', rfl⟩
    · exact mem_M (mul_mem hx ha)
    · rw [mul_assoc]
      exact mem_M' hj hh (mul_mem hh' ha)
  | zero => rw [zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [add_mul]; exact add_mem hx hy
  | smul r x _ hx => rw [smul_mul_assoc]; exact Submodule.smul_mem _ r hx

/-- `g_{j+1} (H_j + H_j g_j H_j) g_{j+1}` is in `H_{j+1} + H_{j+1} g_{j+1} H_{j+1}`. -/
theorem conj_mem_M {j : ℕ} {x : H P Set.univ} (hx : x ∈ M P j) :
    g P (j + 1) * x * g P (j + 1) ∈ M P (j + 1) := by
  have hg : ∀ {h}, h ∈ B P j → g P (j + 1) * h = h * g P (j + 1) := fun hh =>
    G_comm (k := j) le_rfl hh
  induction hx using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨hj, h, hh, h', hh', rfl⟩
    · have hx' := B_mono (Nat.le_succ j) hx
      rw [hg hx, mul_assoc, (g_isFamily P).quad _ (Set.mem_univ _), mul_add, mul_smul_comm,
        mul_smul_comm, mul_one]
      refine add_mem (Submodule.smul_mem _ _ ?_) (Submodule.smul_mem _ _ (mem_M hx'))
      have := mem_M' (Nat.succ_pos j) hx' (one_mem _)
      rwa [mul_one] at this
    · obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      have e : g P (j + 1 + 1) * (h * g P (j + 1) * h') * g P (j + 1 + 1) =
          (h * g P (j + 1)) * g P (j + 1 + 1) * (g P (j + 1) * h') := by
        calc _ = (g P (j + 1 + 1) * h) * g P (j + 1) * (h' * g P (j + 1 + 1)) := by
              simp only [mul_assoc]
          _ = h * (g P (j + 1 + 1) * g P (j + 1) * g P (j + 1 + 1)) * h' := by
            rw [hg hh, ← hg hh']; simp only [mul_assoc]
          _ = _ := by
            rw [← (g_isFamily P).braid j (Set.mem_univ _) (Set.mem_univ _)]
            simp only [mul_assoc]
      rw [e]
      have hm : g P (j + 1) ∈ B P (j + 1 + 1) := g_mem (Nat.lt_succ_self _)
      exact mem_M' (Nat.succ_pos _) (mul_mem (B_mono (Nat.le_succ _) hh) hm)
        (mul_mem hm (B_mono (Nat.le_succ _) hh'))
  | zero => rw [mul_zero, zero_mul]; exact zero_mem _
  | add x y _ _ hx hy => rw [mul_add, add_mul]; exact add_mem hx hy
  | smul r x _ hx => rw [mul_smul_comm, smul_mul_assoc]; exact Submodule.smul_mem _ r hx

variable (P) in
/-- The Jucys–Murphy element `g_j … g₁ t g₁ … g_j`. -/
def W (j : ℕ) : H P Set.univ := word (g P) j (2 * j + 1)

theorem W_eq (j : ℕ) : W P j = emb P (j + 1) (jm P j) := by
  rw [jm, map_word]
  exact word_congr le_rfl fun i hi => (emb_gen (by omega)).symm

theorem W_comm {j : ℕ} {x : H P Set.univ} (hx : x ∈ B P j) : W P j * x = x * W P j := by
  obtain ⟨x, rfl⟩ := hx
  change _ * emb P j x = emb P j x * _
  rw [W_eq, ← emb_incl (Nat.le_succ j), ← map_mul, ← map_mul, jm_comm]

/-- `θ_j` is a unit multiple of the Jucys–Murphy element, up to `H_j + H_j g_j H_j`. -/
theorem theta_eq (j : ℕ) : ∃ β : Rˣ, ∃ m ∈ M P j, theta P (g P) j = (β : R) • W P j + m := by
  induction j with
  | zero => exact ⟨1, 0, zero_mem _, by simp [W, word, theta]⟩
  | succ j ih =>
    obtain ⟨β, m, hm, h⟩ := ih
    refine ⟨P.b⁻¹ * β, ((P.b⁻¹ : Rˣ) : R) • (g P (j + 1) * m * g P (j + 1) -
      P.a • (1 * g P (j + 1) * theta P (g P) j)), ?_, ?_⟩
    · exact Submodule.smul_mem _ _ (sub_mem (conj_mem_M hm) (Submodule.smul_mem _ _
        (mem_M' (Nat.succ_pos j) (one_mem _) (theta_mem (Nat.lt_succ_self j)))))
    · have h1 : W P (j + 1) = g P (j + 1) * W P j * g P (j + 1) := word_top_succ _ j
      have h2 : g P (j + 1) * theta P (g P) j * g P (j + 1) =
          (β : R) • W P (j + 1) + g P (j + 1) * m * g P (j + 1) := by
        rw [h1, h, mul_add, add_mul, mul_smul_comm, smul_mul_assoc]
      rw [theta, inv, mul_smul_comm, mul_sub, mul_smul_comm, mul_one, h2, one_mul, Units.val_mul]
      module

/-- **`H_{j+1} = H_j + H_j g_j H_j + H_j θ_j`.** -/
theorem decompose {j : ℕ} {x : H P Set.univ} (hx : x ∈ B P (j + 1)) :
    ∃ m ∈ M P j, ∃ h ∈ B P j, x = m + h * theta P (g P) j := by
  obtain ⟨x, rfl⟩ := hx
  change ∃ m ∈ M P j, ∃ h ∈ B P j, emb P (j + 1) x = _
  induction x using induction_top with
  | ha x y hx hy =>
    obtain ⟨m, hm, h, hh, e⟩ := hx
    obtain ⟨m', hm', h', hh', e'⟩ := hy
    exact ⟨m + m', add_mem hm hm', h + h', add_mem hh hh', by rw [map_add, e, e', add_mul]; abel⟩
  | h1 x => exact ⟨emb P j x, mem_M ⟨x, rfl⟩, 0, zero_mem _, by rw [emb_incl, zero_mul, add_zero]⟩
  | h2 hj x x' =>
    refine ⟨emb P j x * g P j * emb P j x', mem_M' hj ⟨x, rfl⟩ ⟨x', rfl⟩, 0, zero_mem _, ?_⟩
    rw [map_mul, map_mul, emb_incl, emb_incl, emb_gen (Nat.lt_succ_self j), zero_mul, add_zero]
  | h3 x =>
    obtain ⟨β, m, hm, e⟩ := theta_eq (P := P) j
    have hx : emb P j x ∈ B P j := ⟨x, rfl⟩
    refine ⟨-(((β⁻¹ : Rˣ) : R) • (emb P j x * m)), neg_mem (Submodule.smul_mem _ _
      (mul_mem_M hx hm)), ((β⁻¹ : Rˣ) : R) • emb P j x, (B P j).smul_mem hx _, ?_⟩
    have h1 : emb P (j + 1) (word (gen P {i | i < j + 1}) j (2 * j + 1)) = W P j := (W_eq j).symm
    rw [map_mul, emb_incl, h1, W_comm hx, e, smul_mul_assoc, mul_add, mul_smul_comm, smul_add,
      smul_smul, Units.inv_mul, one_smul]
    abel

/-- The commutator of `θ_j` with `H_j` is in `H_j + H_j g_j H_j`. -/
theorem commutator_mem {j : ℕ} {b : H P Set.univ} (hb : b ∈ B P j) :
    b * theta P (g P) j - theta P (g P) j * b ∈ M P j := by
  obtain ⟨β, m, hm, e⟩ := theta_eq (P := P) j
  have : b * theta P (g P) j - theta P (g P) j * b = b * m - m * b := by
    rw [e, mul_add, add_mul, mul_smul_comm, smul_mul_assoc, W_comm hb]
    abel
  rw [this]
  exact sub_mem (mul_mem_M hb hm) (mem_M_mul hb hm)

/-! ### The induction -/

section Difference

variable {D : H P Set.univ →ₗ[R] R} (hc : ∀ x x', D (x * x') = D (x' * x)) {z : R}
  (hz : ∀ n, 1 ≤ n → ∀ x ∈ B P n, D (x * g P n) = z * D x)
include hc

theorem D_conj (u : (H P Set.univ)ˣ) {h : H P Set.univ}
    (x : H P Set.univ) : D (h * (u * x * (u⁻¹ : (H P Set.univ)ˣ))) =
      D ((u⁻¹ : (H P Set.univ)ˣ) * h * u * x) := by
  rw [← mul_assoc, hc]
  simp only [mul_assoc]

theorem shift_zero {n j m : ℕ} (h0 : ∀ x ∈ B P n, D x = 0) (hn : j + m = n) {h : H P Set.univ}
    (hh : h ∈ B P j) : D (h * prodTheta P (g P) (j + 1) m) = 0 := by
  have h1 : ((U P j m)⁻¹ : (H P Set.univ)ˣ) * h * (U P j m : H P Set.univ) = h := by
    rw [(U_comm j m hh).units_inv_left.eq, mul_assoc, Units.inv_mul, mul_one]
  rw [← shift, D_conj hc, h1]
  exact h0 _ (mul_mem (B_mono (by omega) hh) (prodTheta_mem hn.le))

include hz

theorem shift_gen_zero {n j m : ℕ} (h0 : ∀ x ∈ B P n, D x = 0) (hn : j + 1 + m = n)
    {h : H P Set.univ} (hh : h ∈ B P (j + 1)) :
    D (h * g P (j + 1) * prodTheta P (g P) (j + 1 + 1) m) = 0 := by
  obtain ⟨v, h1, h2, h3⟩ := shift_gen (P := P) j m
  rw [show j + m + 1 = n by omega] at h1 h2
  have h4 : (G P (j + m) : H P Set.univ) = g P n := congrArg (g P) (by omega)
  have h5 : ((U P (j + 1) m)⁻¹ : (H P Set.univ)ˣ) * (h * g P (j + 1)) *
      (U P (j + 1) m : H P Set.univ) = h * (v * g P n * (v⁻¹ : (H P Set.univ)ˣ)) := by
    have h6 := congrArg (Units.val) h3
    simp only [Units.val_mul, h4] at h6
    rw [← h6, ← mul_assoc, (U_comm (j + 1) m hh).units_inv_left.eq]
    simp only [mul_assoc]
    rfl
  have h7 : prodTheta P (g P) (j + 1) m ∈ B P n := prodTheta_mem hn.le
  rw [← shift, D_conj hc, h5]
  have h8 : D (h * (v * g P n * (v⁻¹ : (H P Set.univ)ˣ)) * prodTheta P (g P) (j + 1) m) =
      D ((v⁻¹ : (H P Set.univ)ˣ) * prodTheta P (g P) (j + 1) m * (h * v) * g P n) := by
    rw [mul_assoc _ (h * (v : H P Set.univ)), hc (_ * _) (h * v * g P n)]
    congr 1
    simp only [mul_assoc]
  have h9 := mul_mem (mul_mem h2 h7) (mul_mem (B_mono (by omega) hh) h1)
  rw [h8, hz n (by omega) _ h9, h0 _ h9, mul_zero]

/-- `D` is `0` on the products of `H_j + H_j g_j H_j` with `Π(j+1, m)`. -/
theorem zero_on_M {n j m : ℕ} (h0 : ∀ x ∈ B P n, D x = 0) (hn : j + m = n)
    (hcyc : ∀ a ∈ B P (j + 1), ∀ b ∈ B P (j + 1),
      D (a * b * prodTheta P (g P) (j + 1) m) = D (b * a * prodTheta P (g P) (j + 1) m))
    {x : H P Set.univ} (hx : x ∈ M P j) : D (x * prodTheta P (g P) (j + 1) m) = 0 := by
  induction hx using Submodule.span_induction with
  | mem x hx =>
    rcases hx with hx | ⟨hj, h, hh, h', hh', rfl⟩
    · exact shift_zero hc h0 hn hx
    · obtain ⟨j, rfl⟩ : ∃ k, j = k + 1 := ⟨j - 1, by omega⟩
      have hle := B_mono (P := P) (Nat.le_succ (j + 1))
      rw [hcyc _ (mul_mem (hle hh) (g_mem (Nat.lt_succ_self _))) _ (hle hh'), ← mul_assoc]
      exact shift_gen_zero hc hz h0 hn (mul_mem hh' hh)
  | zero => rw [zero_mul, map_zero]
  | add x y _ _ hx hy => rw [add_mul, map_add, hx, hy, add_zero]
  | smul r x _ hx => rw [smul_mul_assoc, map_smul, hx, smul_zero]

theorem cyclic {n : ℕ} (h0 : ∀ x ∈ B P n, D x = 0) (m : ℕ) {j : ℕ} (hn : j + m = n + 1) :
    ∀ a ∈ B P j, ∀ b ∈ B P j,
      D (a * b * prodTheta P (g P) j m) = D (b * a * prodTheta P (g P) j m) := by
  induction m generalizing j with
  | zero =>
    intro a _ b _
    rw [prodTheta_zero, mul_one, mul_one, hc]
  | succ m ih =>
    intro a ha b hb
    have hle := B_mono (P := P) (Nat.le_succ j)
    have h1 := ih (j := j + 1) (by omega)
    have h2 := zero_on_M hc hz h0 (by omega) h1 (mul_mem_M ha (commutator_mem hb))
    have h3 := h1 _ (mul_mem (hle ha) (theta_mem (Nat.lt_succ_self j))) _ (hle hb)
    rw [mul_sub, sub_mul, map_sub, sub_eq_zero] at h2
    rw [prodTheta_succ]
    simp only [mul_assoc] at h2 h3 ⊢
    rw [h2, h3]

theorem vanish (hθ : ∀ k, D (prodTheta P (g P) 0 k) = 0) {n : ℕ} (h0 : ∀ x ∈ B P n, D x = 0)
    (j : ℕ) {m : ℕ} (hn : j + m = n + 1) : ∀ a ∈ B P j, D (a * prodTheta P (g P) j m) = 0 := by
  induction j generalizing m with
  | zero =>
    rintro _ ⟨a, rfl⟩
    obtain ⟨r, rfl⟩ := scalar a
    change D (emb P 0 (r • 1) * _) = 0
    rw [map_smul, map_one, smul_mul_assoc, one_mul, map_smul, hθ, smul_zero]
  | succ j ih =>
    intro a ha
    obtain ⟨x, hx, h, hh, rfl⟩ := decompose ha
    have h1 := ih (m := m + 1) (by omega) h hh
    rw [prodTheta_succ, ← mul_assoc] at h1
    rw [add_mul, map_add, h1, add_zero]
    exact zero_on_M hc hz h0 (by omega) (cyclic hc hz h0 m hn) hx

theorem D_eq_zero (hθ : ∀ k, D (prodTheta P (g P) 0 k) = 0) : D = 0 := by
  have h : ∀ n, ∀ x ∈ B P n, D x = 0 := by
    intro n
    induction n with
    | zero =>
      rintro _ ⟨a, rfl⟩
      obtain ⟨r, rfl⟩ := scalar a
      have h1 := hθ 0
      rw [prodTheta_zero] at h1
      change D (emb P 0 (r • 1)) = 0
      rw [map_smul, map_one, map_smul, h1, smul_zero]
    | succ n ih =>
      intro x hx
      have := vanish hc hz hθ ih (n + 1) (m := 0) rfl x hx
      rwa [prodTheta_zero, mul_one] at this
  refine LinearMap.ext fun x => ?_
  obtain ⟨n, x, rfl⟩ := exists_emb x
  exact h n _ ⟨x, rfl⟩

end Difference

/-- **Uniqueness**: a Markov trace is determined by `z` and the values at `θ_0 θ_1 … θ_{k-1}`. -/
theorem IsMarkovTrace.ext {z : R} {τ τ' : H P Set.univ →ₗ[R] R} (h : IsMarkovTrace z τ)
    (h' : IsMarkovTrace z τ') (hθ : ∀ k, 1 ≤ k →
      τ (prodTheta P (gen P Set.univ) 0 k) = τ' (prodTheta P (gen P Set.univ) 0 k)) : τ = τ' := by
  rw [← sub_eq_zero]
  refine D_eq_zero (z := z) (fun x x' => ?_) (fun n hn x hx => ?_) fun k => ?_
  · rw [LinearMap.sub_apply, LinearMap.sub_apply, h.mul_comm, h'.mul_comm]
  · rw [B, range_emb] at hx
    rw [LinearMap.sub_apply, LinearMap.sub_apply, h.markov n hn x hx, h'.markov n hn x hx, mul_sub]
  · rw [LinearMap.sub_apply, sub_eq_zero]
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · rw [prodTheta_zero, h.one, h'.one]
    · exact hθ k hk

variable (P) in
/-- **All the Markov traces on the Hecke algebras of type `B`** (Geck–Lambropoulou, Theorem 4.3).
For each `z` and each sequence `y₁, y₂, …` there is exactly one Markov trace `τ` with parameter `z`
on the union of the algebras `H_n` such that `τ (t_0' t_1' … t_{k-1}') = y_k` for all `k ≥ 1`. Here
`t_i' = g_i … g₁ t g₁⁻¹ … g_i⁻¹`.

The quadratic relations are `g_i² = a g_i + b` with `b` a unit, and `t² = c t + d` with any `c` and
`d`. The source has `b = q`, `a = q - 1`, `d = Q`, `c = Q - 1` with `q` and `Q` units. The base is
any commutative ring, as in the source.

Cited result: arxiv-math-0405508v1#theorem:4.3 -/
theorem geck_lambropoulou_theorem_4_3 (z : R) (y : ℕ → R) : ∃! τ : H P Set.univ →ₗ[R] R,
    IsMarkovTrace z τ ∧ ∀ k, 1 ≤ k → τ (prodTheta P (gen P Set.univ) 0 k) = y k := by
  obtain ⟨τ, h1, h2⟩ := exists_markovTrace (P := P) z y
  exact ⟨τ, ⟨h1, h2⟩, fun τ' h => h.1.ext h1 fun k hk => by rw [h.2 k hk, h2 k hk]⟩

end TypeBMarkov
