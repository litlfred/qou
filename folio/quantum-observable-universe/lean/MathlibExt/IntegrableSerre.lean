import MathlibExt.StableSubmodule
import MathlibExt.QuantumCasimir.SerreRadical

/-!
# The quantum Serre elements commute with the opposite operators

Let `M` be an integrable module, let `i ≠ j` and `n = 1 - ⟨h i, α j⟩ ≥ 1`. The Serre element

  `s = Σ_r (-1)^r [n choose r] (F i)^(n-r) (F j) (F i)^r`

commutes with all `E k` (`serre_comm`), provided that `E k F l = F l E k` for `k ≠ l`. So it maps a
vector that is killed by all `E k` to such a vector. The same holds with `E` and `F` exchanged
(`swap`).

-- Ref: [lusztig1993introduction] G. Lusztig, Introduction to Quantum Groups, Prop. 1.4.3
-/

set_option autoImplicit false

namespace QuantumStrings.Integrable

open UqSl2Mod QuantumWeight Finset Sl2

variable {R M I Λ : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup Λ]
  {q : Rˣ} {d : I → ℕ} {α : I → Λ} {h : I → Λ →+ ℤ} {V : Λ → Submodule R M} {E F : I → M →ₗ[R] M}

/-- Exchange of `E` and `F`. -/
theorem swap (H : Integrable q d α h V E F) : Integrable q d α h (fun μ => V (-μ)) F E where
  cartan := H.cartan
  unit := H.unit
  E_mem {i μ x} hx := by rw [neg_add, ← sub_eq_add_neg]; exact H.F_mem hx
  F_mem {i μ x} hx := by rw [neg_sub, sub_eq_add_neg, add_comm]; exact H.E_mem hx
  E_F {i μ x} hx := by
    rw [H.E_F hx, map_neg, qIntZ_neg', neg_smul, neg_add_cancel_right]
  E_nil := H.F_nil
  F_nil := H.E_nil

theorem F_pow_wt (H : Integrable q d α h V E F) (i : I) {μ : Λ} {x : M} (hx : x ∈ V μ) (n : ℕ) :
    (F i ^ n) x ∈ V (μ - n • α i) := H.F_pow_mem i hx n

/-- `E Fⁿ⁺¹ = Fⁿ⁺¹ E + [n+1][h-n] Fⁿ`. -/
theorem E_pow (H : Integrable q d α h V E F) (i : I) {μ : Λ} {x : M} (hx : x ∈ V μ) (n : ℕ) :
    E i ((F i ^ (n + 1)) x) = (F i ^ (n + 1)) (E i x) +
      (qInt (q ^ d i) (n + 1) * qIntZ (q ^ d i) (h i μ - n)) • (F i ^ n) x := by
  induction n with
  | zero =>
    rw [pow_one, H.E_F hx]
    simp [qInt]
  | succ n ih =>
    have h1 := H.F_pow_mem i hx (n + 1)
    have h2 := bracket (q ^ d i) n (h i μ)
    have hF : ∀ m y, (F i ^ (m + 1)) y = F i ((F i ^ m) y) := fun m y => by rw [pow_succ']; rfl
    rw [hF (n + 1) x, H.E_F h1, ih, map_add, map_smul, ← hF (n + 1), ← hF n, add_assoc,
      ← add_smul, map_sub, map_nsmul, H.cartan]
    congr 2
    rw [show h i μ - (n + 1) • (2 : ℤ) = h i μ - 2 * n - 2 by
      rw [nsmul_eq_mul]; push_cast; ring, h2]
    congr 2; push_cast; ring

/-- The alternating sum with the inverse powers. -/
theorem alt_sum_inv (p : Rˣ) (n : ℕ) :
    ∑ r ∈ range (n + 2), (-1) ^ r * qBinom p (n + 1) r * ((p⁻¹ : Rˣ) : R) ^ (n * r) = 0 := by
  have h1 := alt_sum_qBinom p n
  rw [← sum_range_reflect] at h1
  have h2 : ∀ r ∈ range (n + 2), (-1 : R) ^ r * qBinom p (n + 1) r * ((p⁻¹ : Rˣ) : R) ^ (n * r) =
      (-1) ^ (n + 1) * ((p⁻¹ : Rˣ) : R) ^ (n * (n + 1)) * ((-1) ^ (n + 2 - 1 - r) *
        qBinom p (n + 1) (n + 2 - 1 - r) * (p : R) ^ (n * (n + 2 - 1 - r))) := fun r hr => by
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hr))
    rw [show n + 2 - 1 - r = m by omega, qBinom_symm p (n + 1) r m hm.symm, hm]
    have h3 : ((p⁻¹ : Rˣ) : R) ^ (n * (r + m)) * (p : R) ^ (n * m) = ((p⁻¹ : Rˣ) : R) ^ (n * r) :=
        by
      rw [mul_add, pow_add, mul_assoc, ← mul_pow, Units.inv_mul, one_pow, mul_one]
    have h4 : (-1 : R) ^ (r + m) * (-1) ^ m = (-1) ^ r := by
      rw [pow_add, mul_assoc, ← mul_pow]; simp
    rw [← h3, ← h4]; ring
  rw [sum_congr rfl h2, ← mul_sum, h1, mul_zero]

/-- The hypotheses for the Serre relation of `i` and `j`. -/
structure IsPair (q : Rˣ) (d : I → ℕ) (α : I → Λ) (h : I → Λ →+ ℤ) (i j : I) (n : ℕ) : Prop where
  ne : i ≠ j
  entry : h i (α j) = -n
  symm : d j * h j (α i) = d i * h i (α j)
  unit : ∀ k, IsUnit (((q ^ d k : Rˣ) : R) - ((q ^ d k)⁻¹ : Rˣ))

theorem serre_apply (p : Rˣ) (n : ℕ) (f g : M →ₗ[R] M) (x : M) :
    serre p n f g x = ∑ r ∈ range (n + 1), ((-1) ^ r * qBinom p n r) • (f ^ (n - r)) (g
        ((f ^ r) x)) := by
  rw [serre, LinearMap.sum_apply]
  exact sum_congr rfl fun r _ => by rw [LinearMap.smul_apply]; rfl

theorem pow_comm {f g : M →ₗ[R] M} (hfg : ∀ x, g (f x) = f (g x)) (n : ℕ) (x : M) :
    g ((f ^ n) x) = (f ^ n) (g x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [pow_succ', Module.End.mul_apply, hfg, ih, Module.End.mul_apply]

/-- **The Serre element commutes with all `E k`.** -/
theorem serre_comm (H : Integrable q d α h V E F)
    (hEF : ∀ k l, k ≠ l → ∀ x, E k (F l x) = F l (E k x)) {i j : I} {n : ℕ}
    (hp : IsPair q d α h i j n) (k : I) {μ : Λ} {x : M} (hx : x ∈ V μ) :
    E k (serre (q ^ d i) (n + 1) (F i) (F j) x) = serre (q ^ d i) (n + 1) (F i) (F j) (E k x) := by
  set p := q ^ d i with hpdef
  set c : ℕ → R := fun r => (-1) ^ r * qBinom p (n + 1) r with hc
  rw [serre_apply, serre_apply, map_sum]
  simp only [map_smul]
  by_cases hki : k = i
  · subst hki
    have h1 : ∀ r ∈ range (n + 1 + 1), c r • E k ((F k ^ (n + 1 - r)) (F j ((F k ^ r) x))) =
        c r • (F k ^ (n + 1 - r)) (F j ((F k ^ r) (E k x))) +
          ((if r < n + 1 then (c r * (qInt p (n + 1 - r) * qIntZ p (h k μ - r))) •
            (F k ^ (n - r)) (F j ((F k ^ r) x)) else 0) +
          if 0 < r then (c r * (qInt p r * qIntZ p (h k μ - (r - 1 : ℕ)))) •
            (F k ^ (n + 1 - r)) (F j ((F k ^ (r - 1)) x)) else 0) := by
      intro r hr
      have hr := Nat.lt_succ_iff.1 (mem_range.1 hr)
      -- `E` passes the last powers
      have h2 : E k (F j ((F k ^ r) x)) = F j ((F k ^ r) (E k x)) + if 0 < r then
          (qInt p r * qIntZ p (h k μ - (r - 1 : ℕ))) • F j ((F k ^ (r - 1)) x) else 0 := by
        rw [hEF k j hp.ne]
        rcases r with _ | r
        · simp
        · rw [H.E_pow k hx, map_add, map_smul, if_pos r.succ_pos, Nat.add_sub_cancel]
      have h3 : F j ((F k ^ r) x) ∈ V (μ - r • α k - α j) := H.F_mem (H.F_pow_mem k hx r)
      have h4 : E k ((F k ^ (n + 1 - r)) (F j ((F k ^ r) x))) =
          (F k ^ (n + 1 - r)) (E k (F j ((F k ^ r) x))) + if r < n + 1 then
            (qInt p (n + 1 - r) * qIntZ p (h k μ - r)) • (F k ^ (n - r)) (F j ((F k ^ r) x))
              else 0 := by
        rcases hr.lt_or_eq with hr | rfl
        · obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 hr)
          rw [show n + 1 - r = m + 1 by omega, show n - r = m by omega, H.E_pow k h3, if_pos hr,
            map_sub, map_sub, map_nsmul, H.cartan, hp.entry,
            show h k μ - r • (2 : ℤ) - -(n : ℤ) - m = h k μ - r by
              rw [nsmul_eq_mul, hm]; push_cast; ring]
        · simp
      rw [h4, h2, map_add]
      split_ifs <;> simp only [map_smul, map_zero, smul_add, smul_smul, add_zero, zero_add]
      · abel
    rw [sum_congr rfl h1, sum_add_distrib, sum_add_distrib]
    refine add_eq_left.2 ?_
    rw [sum_range_succ, sum_range_succ' _ (n + 1)]
    simp only [lt_irrefl, if_false, add_zero]
    rw [← sum_add_distrib]
    refine sum_eq_zero ?_
    intro r hr
    have hr := mem_range.1 hr
    rw [if_pos hr, if_pos r.succ_pos, Nat.add_sub_cancel, show n + 1 - (r + 1) = n - r by omega,
      ← add_smul]
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 hr)
    have h5 : qBinom p (n + 1) r * qInt p (n + 1 - r) = qBinom p (n + 1) (r + 1) * qInt p
        (r + 1) := by
      refine (hp.unit k).mul_left_cancel ?_
      have g1 := qBinom_ratio p (n + 1) r (m + 1) (by omega)
      have g2 := sub_mul_qInt p (m + 1)
      have g3 := sub_mul_qInt p (r + 1)
      rw [show r + (m + 1) = n + 1 by omega] at g1
      rw [show n + 1 - r = m + 1 by omega]
      linear_combination qBinom p (n + 1) r * g2 - qBinom p (n + 1) (r + 1) * g3 - g1
    rw [show c r * (qInt p (n + 1 - r) * qIntZ p (h k μ - r)) +
      c (r + 1) * (qInt p (r + 1) * qIntZ p (h k μ - r)) = 0 by
        rw [hc]; linear_combination ((-1) ^ r * qIntZ p (h k μ - r)) * h5, zero_smul]
  have hFi : ∀ m y, E k ((F i ^ m) y) = (F i ^ m) (E k y) := fun m y =>
    pow_comm (fun x => hEF k i hki x) m y
  by_cases hkj : k = j
  · subst hkj
    have h1 : ∀ r ∈ range (n + 1 + 1), c r • E k ((F i ^ (n + 1 - r)) (F k ((F i ^ r) x))) =
        c r • (F i ^ (n + 1 - r)) (F k ((F i ^ r) (E k x))) +
          (c r * qIntZ (q ^ d k) (h k μ - r * h k (α i))) • (F i ^ (n + 1)) x := by
      intro r hr
      have hr := Nat.lt_succ_iff.1 (mem_range.1 hr)
      rw [hFi, H.E_F (H.F_pow_mem i hx r), hFi, map_add, smul_add, map_smul, smul_smul, map_sub,
        map_nsmul, nsmul_eq_mul, ← Module.End.mul_apply (F i ^ (n + 1 - r)) (F i ^ r), ← pow_add,
        Nat.sub_add_cancel hr]
    rw [sum_congr rfl h1, sum_add_distrib, ← sum_smul]
    suffices h2 : ∑ r ∈ range (n + 1 + 1), c r * qIntZ (q ^ d k) (h k μ - r * h k (α i)) = 0 by
      rw [h2, zero_smul, add_zero]
    refine (hp.unit k).mul_right_eq_zero.1 ?_
    have key : ∀ r : ℕ, (q ^ d k) ^ ((r : ℤ) * h k (α i)) = p⁻¹ ^ (n * r) := fun r => by
      rw [hpdef, ← zpow_natCast q (d k), ← zpow_natCast q (d i), ← zpow_mul, ← zpow_neg,
        ← zpow_natCast, ← zpow_mul]
      congr 1
      have := hp.symm
      rw [hp.entry] at this
      push_cast
      linear_combination (r : ℤ) * this
    have h3 : ∀ r ∈ range (n + 1 + 1), (((q ^ d k : Rˣ) : R) - ((q ^ d k)⁻¹ : Rˣ)) *
        (c r * qIntZ (q ^ d k) (h k μ - r * h k (α i))) =
        (((q ^ d k) ^ h k μ : Rˣ) : R) * (c r * (p : R) ^ (n * r)) -
          (((q ^ d k) ^ (-h k μ) : Rˣ) : R) * (c r * ((p⁻¹ : Rˣ) : R) ^ (n * r)) := fun r _ => by
      rw [mul_left_comm, sub_mul_qIntZ, neg_sub, zpow_sub, zpow_sub, key, zpow_neg]
      rw [show (p⁻¹ ^ (n * r))⁻¹ = p ^ (n * r) by rw [inv_pow, inv_inv]]
      simp only [Units.val_mul, Units.val_pow_eq_pow_val]
      ring
    rw [mul_sum, sum_congr rfl h3, sum_sub_distrib, ← mul_sum, ← mul_sum, alt_sum_qBinom,
      alt_sum_inv, mul_zero, mul_zero, sub_zero]
  · refine sum_congr rfl fun r _ => ?_
    rw [hFi, hEF k j hkj, hFi]

theorem serre_comm' [DecidableEq Λ] (H : Integrable q d α h V E F) (hV : DirectSum.IsInternal V)
    (hEF : ∀ k l, k ≠ l → ∀ x, E k (F l x) = F l (E k x)) {i j : I} {n : ℕ}
    (hp : IsPair q d α h i j n) (k : I) (x : M) :
    E k (serre (q ^ d i) (n + 1) (F i) (F j) x) = serre (q ^ d i) (n + 1) (F i) (F j) (E k x) :=
  LinearMap.congr_fun (eq_on_weights hV (f := E k ∘ₗ serre (q ^ d i) (n + 1) (F i) (F j))
    (g := serre (q ^ d i) (n + 1) (F i) (F j) ∘ₗ E k) fun _ _ hx => H.serre_comm hEF hp k hx) x

end QuantumStrings.Integrable
