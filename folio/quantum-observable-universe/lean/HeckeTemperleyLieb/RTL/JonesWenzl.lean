/-
R-TL step (5): Jones–Wenzl idempotents in an abstract Temperley–Lieb algebra.

Owner front (2026-12-01): *"prove R-TL as a theorem"*. Coordinator F20; pre-registration
`computations/probes/mtower/rtl_step5_jones_wenzl_preregistration.md`.

Setting: a 𝕜-algebra A with elements e : ℕ → A whose generators e 1, …, e M (n = M + 1 strands)
satisfy the TL relations (`TLRelUpTo δ e M`): eᵢ² = δ eᵢ, eᵢ eᵢ₊₁ eᵢ = eᵢ, eᵢ₊₁ eᵢ eᵢ₊₁ = eᵢ₊₁ and
eᵢ eⱼ = eⱼ eᵢ for |i − j| ≥ 2, all within 1..M. The proof never uses the `up` relation.
Chebyshev numbers: Δ₀ = 1, Δ₁ = δ, Δₖ₊₂ = δ Δₖ₊₁ − Δₖ; for δ = −[2]_q, Δₖ = (−1)^k [k+1]_q.
Genericity: Δⱼ ≠ 0 for j ≤ M.

Wenzl's recursion: p₀ = p₁ = 1 and p_{k+2} = p_{k+1} − (Δ_k/Δ_{k+1}) p_{k+1} e_{k+1} p_{k+1}.

Proved (sorry-free, standard axioms):
* `p_comm`: p_k commutes with e_j for k + 1 ≤ j ≤ M. No genericity is needed.
* `jw`: `JWCore` at every index k + 1 ≤ M + 1, so p_n on n = M + 1 strands is included:
  - p_{k+1}² = p_{k+1};
  - eᵢ p_{k+1} = 0 = p_{k+1} eᵢ for 1 ≤ i ≤ k;
  - p_k p_{k+1} = p_{k+1} = p_{k+1} p_k.
  `jw` also gives `JWSand` at every index k + 1 ≤ M: e_{k+1} p_{k+1} e_{k+1} = (Δ_{k+1}/Δ_k) p_k e_{k+1}.
* `Δ_qint`: at δ = −(q + q⁻¹), Δₖ(q − q⁻¹) = (−1)^k (q^{k+1} − q^{−(k+1)}), i.e. Δₖ = (−1)^k[k+1]_q.
* `jw_of_one_lt`: for real q > 1 every Δₖ ≠ 0 (`Δ_ne_zero_of_one_lt`), so JW holds with no
  further hypothesis.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic

namespace RTL

namespace JW

variable {𝕜 A : Type*} [CommRing 𝕜] [Ring A] [Algebra 𝕜 A]

/-- The Temperley–Lieb relations on generators e 1, …, e M (finitely many strands: M = n − 1).
Indices outside 1..M are never used. -/
structure TLRelUpTo (δ : 𝕜) (e : ℕ → A) (M : ℕ) : Prop where
  sq : ∀ i, 1 ≤ i → i ≤ M → e i * e i = δ • e i
  up : ∀ i, 1 ≤ i → i + 1 ≤ M → e i * e (i + 1) * e i = e i
  down : ∀ i, 1 ≤ i → i + 1 ≤ M → e (i + 1) * e i * e (i + 1) = e (i + 1)
  far : ∀ i j, 1 ≤ i → i + 2 ≤ j → j ≤ M → e i * e j = e j * e i

/-- Chebyshev numbers: Δ₀ = 1, Δ₁ = δ, Δₖ₊₂ = δΔₖ₊₁ − Δₖ. -/
def Δ (δ : 𝕜) : ℕ → 𝕜
  | 0 => 1
  | 1 => δ
  | k + 2 => δ * Δ δ (k + 1) - Δ δ k

/-- Wenzl's recursion, with `Δₖ₊₁⁻¹` the ring inverse (`Ring.inverse`; the recursion is meant
where the Chebyshev numbers are units). -/
noncomputable def p (δ : 𝕜) (e : ℕ → A) : ℕ → A
  | 0 => 1
  | 1 => 1
  | k + 2 => p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) • (p δ e (k + 1) * e (k + 1) * p δ e (k + 1))

variable {δ : 𝕜} {e : ℕ → A} {M : ℕ}

/-- **C.** p_k commutes with e_j for k + 1 ≤ j ≤ M. -/
theorem p_comm (h : TLRelUpTo δ e M) :
    ∀ k j, k + 1 ≤ j → j ≤ M → p δ e k * e j = e j * p δ e k := by
  have key : ∀ k, (∀ j, k + 1 ≤ j → j ≤ M → p δ e k * e j = e j * p δ e k) ∧
      (∀ j, k + 2 ≤ j → j ≤ M → p δ e (k + 1) * e j = e j * p δ e (k + 1)) := by
    intro k
    induction k with
    | zero => exact ⟨fun j _ _ => by simp [p], fun j _ _ => by simp [p]⟩
    | succ k ih =>
      refine ⟨ih.2, fun j hj hjM => ?_⟩
      have h1 : p δ e (k + 1) * e j = e j * p δ e (k + 1) := ih.2 j (by omega) hjM
      have h2 : e (k + 1) * e j = e j * e (k + 1) := h.far _ _ (by omega) (by omega) hjM
      show (p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) • (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)))
          * e j = e j * (p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) •
            (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)))
      rw [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
      congr 2
      calc p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e j
          = p δ e (k + 1) * e (k + 1) * (p δ e (k + 1) * e j) := by simp only [mul_assoc]
        _ = p δ e (k + 1) * (e (k + 1) * e j) * p δ e (k + 1) := by rw [h1]; simp only [mul_assoc]
        _ = (p δ e (k + 1) * e j) * e (k + 1) * p δ e (k + 1) := by rw [h2]; simp only [mul_assoc]
        _ = e j * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := by rw [h1]; simp only [mul_assoc]
  exact fun k j hj hjM => (key k).1 j hj hjM

/-- JW core facts at index k + 1 (they involve e only up to index k + 1). -/
structure JWCore (δ : 𝕜) (e : ℕ → A) (k : ℕ) : Prop where
  idem : p δ e (k + 1) * p δ e (k + 1) = p δ e (k + 1)
  kill : ∀ i, 1 ≤ i → i ≤ k → e i * p δ e (k + 1) = 0 ∧ p δ e (k + 1) * e i = 0
  absL : p δ e k * p δ e (k + 1) = p δ e (k + 1)
  absR : p δ e (k + 1) * p δ e k = p δ e (k + 1)

/-- The sandwich identity at index k + 1 (it involves e_{k+1}). -/
def JWSand (δ : 𝕜) (e : ℕ → A) (k : ℕ) : Prop :=
  e (k + 1) * p δ e (k + 1) * e (k + 1) = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (p δ e k * e (k + 1))

theorem jw_core_zero : JWCore δ e 0 where
  idem := by simp [p]
  kill := fun i h1 h2 => by omega
  absL := by simp [p]
  absR := by simp [p]

theorem jw_sand_zero (h : TLRelUpTo δ e M) (hM : 1 ≤ M) : JWSand δ e 0 := by
  simp [JWSand, p, Δ, h.sq 1 le_rfl hM]

/-- Core step: core and sandwich at k ⇒ core at k + 1 (uses e up to k + 1). -/
theorem jw_succ_core (h : TLRelUpTo δ e M) (k : ℕ) (hk : k + 1 ≤ M) (h0 : IsUnit (Δ δ k))
    (h1 : IsUnit (Δ δ (k + 1))) (ih : JWCore δ e k) (sd : JWSand δ e k) : JWCore δ e (k + 1) := by
  have hrec : p δ e (k + 2) = p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) •
      (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := rfl
  have cQ : p δ e k * e (k + 1) = e (k + 1) * p δ e k := p_comm h k (k + 1) le_rfl hk
  have hcd : (Δ δ k * Ring.inverse (Δ δ (k + 1))) * (Δ δ (k + 1) * Ring.inverse (Δ δ k)) = 1 := by
    have e0 := Ring.mul_inverse_cancel _ h0
    have e1 := Ring.mul_inverse_cancel _ h1
    linear_combination (Δ δ k * Ring.inverse (Δ δ k)) * e1 + e0
  have sandL : e (k + 1) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) =
      (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (e (k + 1) * p δ e (k + 1)) := by
    calc e (k + 1) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1))
        = (e (k + 1) * p δ e (k + 1) * e (k + 1)) * p δ e (k + 1) := by simp only [mul_assoc]
      _ = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (p δ e k * e (k + 1) * p δ e (k + 1)) := by
          rw [show e (k + 1) * p δ e (k + 1) * e (k + 1) = _ from sd, smul_mul_assoc]
      _ = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (e (k + 1) * (p δ e k * p δ e (k + 1))) := by
          rw [cQ, mul_assoc]
      _ = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (e (k + 1) * p δ e (k + 1)) := by rw [ih.absL]
  have sandR : p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e (k + 1) =
      (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (p δ e (k + 1) * e (k + 1)) := by
    calc p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e (k + 1)
        = p δ e (k + 1) * (e (k + 1) * p δ e (k + 1) * e (k + 1)) := by simp only [mul_assoc]
      _ = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (p δ e (k + 1) * p δ e k * e (k + 1)) := by
          rw [show e (k + 1) * p δ e (k + 1) * e (k + 1) = _ from sd, mul_smul_comm, mul_assoc]
      _ = (Δ δ (k + 1) * Ring.inverse (Δ δ k)) • (p δ e (k + 1) * e (k + 1)) := by rw [ih.absR]
  have killL : e (k + 1) * p δ e (k + 2) = 0 := by
    rw [hrec, mul_sub, mul_smul_comm, sandL, smul_smul, hcd, one_smul, sub_self]
  have killR : p δ e (k + 2) * e (k + 1) = 0 := by
    rw [hrec, sub_mul, smul_mul_assoc, sandR, smul_smul, hcd, one_smul, sub_self]
  have absR' : p δ e (k + 2) * p δ e (k + 1) = p δ e (k + 2) := by
    rw [hrec, sub_mul, smul_mul_assoc, ih.idem, mul_assoc (p δ e (k + 1) * e (k + 1)), ih.idem]
  have absL' : p δ e (k + 1) * p δ e (k + 2) = p δ e (k + 2) := by
    rw [hrec, mul_sub, mul_smul_comm, ih.idem, ← mul_assoc, ← mul_assoc, ih.idem]
  refine ⟨?_, ?_, absL', absR'⟩
  · calc p δ e (k + 2) * p δ e (k + 2)
        = p δ e (k + 2) * p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) •
            (p δ e (k + 2) * p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := by
          rw [congrArg (p δ e (k + 2) * ·) hrec, mul_sub, mul_smul_comm]; simp only [mul_assoc]
      _ = p δ e (k + 2) := by
          rw [absR', killR, zero_mul, smul_zero, sub_zero]
  · intro i hi1 hi2
    rcases Nat.lt_or_ge i (k + 1) with hlt | hge
    · obtain ⟨a, b⟩ := ih.kill i hi1 (by omega)
      constructor
      · rw [hrec, mul_sub, mul_smul_comm, ← mul_assoc, ← mul_assoc, a]; simp
      · rw [hrec, sub_mul, smul_mul_assoc, mul_assoc, b]; simp
    · have : i = k + 1 := by omega
      subst this
      exact ⟨killL, killR⟩

/-- Sandwich step: core at k ⇒ sandwich at k + 1 (uses e_{k+2}). -/
theorem jw_succ_sand (h : TLRelUpTo δ e M) (k : ℕ) (hk : k + 2 ≤ M) (h1 : IsUnit (Δ δ (k + 1)))
    (ih : JWCore δ e k) : JWSand δ e (k + 1) := by
  have hrec : p δ e (k + 2) = p δ e (k + 1) - (Δ δ k * Ring.inverse (Δ δ (k + 1))) •
      (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := rfl
  have cP : p δ e (k + 1) * e (k + 2) = e (k + 2) * p δ e (k + 1) :=
    p_comm h (k + 1) (k + 2) le_rfl hk
  have hd : e (k + 2) * e (k + 1) * e (k + 2) = e (k + 2) := h.down (k + 1) (by omega) hk
  have hs : e (k + 2) * e (k + 2) = δ • e (k + 2) := h.sq (k + 2) (by omega) hk
  have d1 : e (k + 2) * p δ e (k + 1) * e (k + 2) = δ • (p δ e (k + 1) * e (k + 2)) := by
    rw [← cP, mul_assoc, hs, mul_smul_comm]
  have d2 : e (k + 2) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) * e (k + 2) =
      p δ e (k + 1) * e (k + 2) := by
    calc e (k + 2) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) * e (k + 2)
        = (e (k + 2) * p δ e (k + 1)) * e (k + 1) * (p δ e (k + 1) * e (k + 2)) := by
          simp only [mul_assoc]
      _ = (p δ e (k + 1) * e (k + 2)) * e (k + 1) * (e (k + 2) * p δ e (k + 1)) := by rw [cP]
      _ = p δ e (k + 1) * (e (k + 2) * e (k + 1) * e (k + 2)) * p δ e (k + 1) := by
          simp only [mul_assoc]
      _ = p δ e (k + 1) * (p δ e (k + 1) * e (k + 2)) := by rw [hd, mul_assoc, cP]
      _ = p δ e (k + 1) * e (k + 2) := by rw [← mul_assoc, ih.idem]
  show e (k + 2) * p δ e (k + 2) * e (k + 2) =
    (Δ δ (k + 2) * Ring.inverse (Δ δ (k + 1))) • (p δ e (k + 1) * e (k + 2))
  rw [hrec, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, d1, d2, ← sub_smul]
  congr 1
  show δ - Δ δ k * Ring.inverse (Δ δ (k + 1)) =
    (δ * Δ δ (k + 1) - Δ δ k) * Ring.inverse (Δ δ (k + 1))
  have e1 := Ring.mul_inverse_cancel _ h1
  linear_combination -δ * e1

/-- **Jones–Wenzl.** With TL relations on e 1, …, e M and Δⱼ a unit for j ≤ M:
the core facts hold at every index k + 1 ≤ M + 1 (so p_{M+1} = p_n on n = M + 1 strands is a
JW idempotent), and the sandwich identity at every index k + 1 ≤ M. -/
theorem jw (h : TLRelUpTo δ e M) (hΔ : ∀ j ≤ M, IsUnit (Δ δ j)) :
    (∀ k ≤ M, JWCore δ e k) ∧ (∀ k, k + 1 ≤ M → JWSand δ e k) := by
  have both : ∀ k ≤ M, JWCore δ e k ∧ (k + 1 ≤ M → JWSand δ e k) := by
    intro k
    induction k with
    | zero => intro _; exact ⟨jw_core_zero, fun hM => jw_sand_zero h hM⟩
    | succ k ih =>
      intro hk
      obtain ⟨c, s⟩ := ih (by omega)
      refine ⟨jw_succ_core h k hk (hΔ k (by omega)) (hΔ (k + 1) hk) c (s hk), fun hk2 =>
        jw_succ_sand h k hk2 (hΔ (k + 1) hk) c⟩
  exact ⟨fun k hk => (both k hk).1, fun k hk => (both k (by omega)).2 hk⟩

/-- At δ = −(q + q⁻¹), q a unit: Δₖ·(q − q⁻¹) = (−1)^k (q^{k+1} − q^{−(k+1)}),
i.e. Δₖ = (−1)^k [k+1]_q. -/
theorem Δ_qint (q : 𝕜ˣ) : ∀ k, Δ (-((q : 𝕜) + ↑q⁻¹)) k * ((q : 𝕜) - ↑q⁻¹) =
    (-1) ^ k * ((q : 𝕜) ^ (k + 1) - (↑q⁻¹ : 𝕜) ^ (k + 1)) := by
  have hq : (q : 𝕜) * ↑q⁻¹ = 1 := q.mul_inv
  have key : ∀ k, (Δ (-((q : 𝕜) + ↑q⁻¹)) k * ((q : 𝕜) - ↑q⁻¹) =
        (-1) ^ k * ((q : 𝕜) ^ (k + 1) - (↑q⁻¹ : 𝕜) ^ (k + 1))) ∧
      (Δ (-((q : 𝕜) + ↑q⁻¹)) (k + 1) * ((q : 𝕜) - ↑q⁻¹) =
        (-1) ^ (k + 1) * ((q : 𝕜) ^ (k + 2) - (↑q⁻¹ : 𝕜) ^ (k + 2))) := by
    intro k
    induction k with
    | zero =>
      refine ⟨by simp [Δ], ?_⟩
      simp only [Δ]; ring
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      show (-((q : 𝕜) + ↑q⁻¹) * Δ (-((q : 𝕜) + ↑q⁻¹)) (k + 1) - Δ (-((q : 𝕜) + ↑q⁻¹)) k) *
        ((q : 𝕜) - ↑q⁻¹) = _
      have e1 := ih.1
      have e2 := ih.2
      rw [sub_mul, mul_assoc, e2, e1]
      first
      | linear_combination ((-1) ^ k * ((q : 𝕜) ^ (k + 1) - (↑q⁻¹ : 𝕜) ^ (k + 1))) * hq
      | linear_combination (-(-1) ^ k * ((q : 𝕜) ^ (k + 1) - (↑q⁻¹ : 𝕜) ^ (k + 1))) * hq
  exact fun k => (key k).1

/-- For real q > 1 every Δₖ is nonzero, so `jw` holds at every index with no further hypothesis. -/
theorem Δ_ne_zero_of_one_lt (q : ℝ) (hq : 1 < q) (k : ℕ) : Δ (-(q + q⁻¹)) k ≠ 0 := by
  intro h0
  have h := Δ_qint (Units.mk0 q (by positivity)) k
  simp only [Units.val_mk0, Units.val_inv_eq_inv_val, inv_pow] at h
  rw [h0, zero_mul] at h
  have hqk : 1 < q ^ (k + 1) := one_lt_pow₀ hq (by omega)
  have : (q ^ (k + 1))⁻¹ < q ^ (k + 1) := by
    have := inv_lt_one_of_one_lt₀ hqk; linarith
  have hne : q ^ (k + 1) - (q ^ (k + 1))⁻¹ ≠ 0 := by linarith
  exact hne (by
    rcases neg_one_pow_eq_or ℝ k with hs | hs <;> rw [hs] at h <;> linarith)

/-- **Jones–Wenzl at real q > 1.** With TL relations on e 1, …, e M at δ = −(q + q⁻¹), q > 1, all
the JW facts hold with no further hypothesis. -/
theorem jw_of_one_lt {A : Type*} [Ring A] [Algebra ℝ A] {e : ℕ → A} {M : ℕ} (q : ℝ) (hq : 1 < q)
    (h : TLRelUpTo (-(q + q⁻¹)) e M) :
    (∀ k ≤ M, JWCore (-(q + q⁻¹)) e k) ∧ (∀ k, k + 1 ≤ M → JWSand (-(q + q⁻¹)) e k) :=
  jw h (fun j _ => (Δ_ne_zero_of_one_lt q hq j).isUnit)

end JW

end RTL
