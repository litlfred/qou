/-
R-TL step (5): Jones–Wenzl idempotents in an abstract Temperley–Lieb algebra.

Owner front (2026-12-01): *"prove R-TL as a theorem"*. Coordinator F20; pre-registration
`computations/probes/mtower/rtl_step5_jones_wenzl_preregistration.md`.

Setting: a 𝕜-algebra A with elements e : ℕ → A (generators e 1, e 2, …; e 0 unused) satisfying
the TL relations (`TLRel`): eᵢ² = δ eᵢ, eᵢ eᵢ₊₁ eᵢ = eᵢ, eᵢ₊₁ eᵢ eᵢ₊₁ = eᵢ₊₁, and eᵢ eⱼ = eⱼ eᵢ for
|i − j| ≥ 2. Chebyshev numbers Δ₀ = 1, Δ₁ = δ, Δₖ₊₂ = δ Δₖ₊₁ − Δₖ; for δ = −[2]_q,
Δₖ = (−1)^k [k+1]_q. Genericity: Δⱼ ≠ 0 for j ≤ N.

Wenzl's recursion: p₀ = p₁ = 1 and p_{k+2} = p_{k+1} − (Δ_k/Δ_{k+1}) p_{k+1} e_{k+1} p_{k+1}.

Proved (sorry-free, standard axioms), for every k with k ≤ N:
* `p_comm`: p_k commutes with e_j for j ≥ k + 1. This needs no genericity.
* `jw` (all facts at index k + 1):
  - (A) p_{k+1}² = p_{k+1};
  - (B) eᵢ p_{k+1} = 0 = p_{k+1} eᵢ for 1 ≤ i ≤ k;
  - (D) e_{k+1} p_{k+1} e_{k+1} = (Δ_{k+1}/Δ_k) p_k e_{k+1};
  - (E) p_k p_{k+1} = p_{k+1} = p_{k+1} p_k.

* `Δ_qint`: at δ = −(q + q⁻¹), Δₖ(q − q⁻¹) = (−1)^k (q^{k+1} − q^{−(k+1)}), i.e. Δₖ = (−1)^k[k+1]_q.
* `jw_of_one_lt`: for real q > 1 every Δₖ ≠ 0 (`Δ_ne_zero_of_one_lt`), so JW holds at every index.

The library ρ (`HeckeTemperleyLieb.RTL.Rho`) instantiates this once step 2b gives the TL
relations for ρ(Uᵢ), with A = matrices and eᵢ = ρ(Uᵢ).
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic

namespace RTL

namespace JW

variable {𝕜 A : Type*} [Field 𝕜] [Ring A] [Algebra 𝕜 A]

/-- The Temperley–Lieb relations on generators e 1, e 2, …. -/
structure TLRel (δ : 𝕜) (e : ℕ → A) : Prop where
  sq : ∀ i, e i * e i = δ • e i
  up : ∀ i, e i * e (i + 1) * e i = e i
  down : ∀ i, e (i + 1) * e i * e (i + 1) = e (i + 1)
  far : ∀ i j, i + 2 ≤ j → e i * e j = e j * e i

/-- Chebyshev numbers: Δ₀ = 1, Δ₁ = δ, Δₖ₊₂ = δΔₖ₊₁ − Δₖ. -/
def Δ (δ : 𝕜) : ℕ → 𝕜
  | 0 => 1
  | 1 => δ
  | k + 2 => δ * Δ δ (k + 1) - Δ δ k

/-- Wenzl's recursion. -/
def p (δ : 𝕜) (e : ℕ → A) : ℕ → A
  | 0 => 1
  | 1 => 1
  | k + 2 => p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) • (p δ e (k + 1) * e (k + 1) * p δ e (k + 1))

variable {δ : 𝕜} {e : ℕ → A}

/-- **C.** p_k commutes with e_j for j ≥ k + 1. -/
theorem p_comm (h : TLRel δ e) : ∀ k j, k + 1 ≤ j → p δ e k * e j = e j * p δ e k := by
  have key : ∀ k, (∀ j, k + 1 ≤ j → p δ e k * e j = e j * p δ e k) ∧
      (∀ j, k + 2 ≤ j → p δ e (k + 1) * e j = e j * p δ e (k + 1)) := by
    intro k
    induction k with
    | zero => exact ⟨fun j _ => by simp [p], fun j _ => by simp [p]⟩
    | succ k ih =>
      refine ⟨ih.2, fun j hj => ?_⟩
      have h1 : p δ e (k + 1) * e j = e j * p δ e (k + 1) := ih.2 j (by omega)
      have h2 : e (k + 1) * e j = e j * e (k + 1) := h.far _ _ (by omega)
      show (p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) • (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)))
          * e j = e j * (p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) •
            (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)))
      rw [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm]
      congr 2
      calc p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e j
          = p δ e (k + 1) * e (k + 1) * (p δ e (k + 1) * e j) := by simp only [mul_assoc]
        _ = p δ e (k + 1) * (e (k + 1) * e j) * p δ e (k + 1) := by rw [h1]; simp only [mul_assoc]
        _ = (p δ e (k + 1) * e j) * e (k + 1) * p δ e (k + 1) := by rw [h2]; simp only [mul_assoc]
        _ = e j * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := by rw [h1]; simp only [mul_assoc]
  exact fun k j hj => (key k).1 j hj

/-- The JW facts at index k + 1. -/
structure JWAt (δ : 𝕜) (e : ℕ → A) (k : ℕ) : Prop where
  idem : p δ e (k + 1) * p δ e (k + 1) = p δ e (k + 1)
  kill : ∀ i, 1 ≤ i → i ≤ k → e i * p δ e (k + 1) = 0 ∧ p δ e (k + 1) * e i = 0
  sand : e (k + 1) * p δ e (k + 1) * e (k + 1) = (Δ δ (k + 1) / Δ δ k) • (p δ e k * e (k + 1))
  absL : p δ e k * p δ e (k + 1) = p δ e (k + 1)
  absR : p δ e (k + 1) * p δ e k = p δ e (k + 1)

theorem jw_zero (h : TLRel δ e) : JWAt δ e 0 where
  idem := by simp [p]
  kill := fun i h1 h2 => by omega
  sand := by simp [p, Δ, h.sq]
  absL := by simp [p]
  absR := by simp [p]

theorem p_succ_succ (k : ℕ) : p δ e (k + 2) =
    p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) • (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := rfl

/-- **The induction step.** JW at k + 1 ⇒ JW at k + 2, given Δₖ, Δₖ₊₁ ≠ 0. -/
theorem jw_succ (h : TLRel δ e) (k : ℕ) (h0 : Δ δ k ≠ 0) (h1 : Δ δ (k + 1) ≠ 0)
    (ih : JWAt δ e k) : JWAt δ e (k + 1) := by
  -- P = p_{k+1}, Q = p_k, e1 = e_{k+1}, e2 = e_{k+2}, c = Δ_k/Δ_{k+1}, r = Δ_{k+1}/Δ_k
  have hrec : p δ e (k + 2) = p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) •
      (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) := rfl
  have cQ : p δ e k * e (k + 1) = e (k + 1) * p δ e k := p_comm h k (k + 1) le_rfl
  have cP : p δ e (k + 1) * e (k + 2) = e (k + 2) * p δ e (k + 1) := p_comm h (k + 1) (k + 2) le_rfl
  have hcd : (Δ δ k / Δ δ (k + 1)) * (Δ δ (k + 1) / Δ δ k) = 1 := by field_simp
  -- e1 P e1 P = r • (e1 P) and P e1 P e1 = r • (P e1)
  have sandL : e (k + 1) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1)) =
      (Δ δ (k + 1) / Δ δ k) • (e (k + 1) * p δ e (k + 1)) := by
    calc e (k + 1) * (p δ e (k + 1) * e (k + 1) * p δ e (k + 1))
        = (e (k + 1) * p δ e (k + 1) * e (k + 1)) * p δ e (k + 1) := by simp only [mul_assoc]
      _ = (Δ δ (k + 1) / Δ δ k) • (p δ e k * e (k + 1) * p δ e (k + 1)) := by
          rw [ih.sand, smul_mul_assoc]
      _ = (Δ δ (k + 1) / Δ δ k) • (e (k + 1) * (p δ e k * p δ e (k + 1))) := by
          rw [cQ, mul_assoc]
      _ = (Δ δ (k + 1) / Δ δ k) • (e (k + 1) * p δ e (k + 1)) := by rw [ih.absL]
  have sandR : p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e (k + 1) =
      (Δ δ (k + 1) / Δ δ k) • (p δ e (k + 1) * e (k + 1)) := by
    calc p δ e (k + 1) * e (k + 1) * p δ e (k + 1) * e (k + 1)
        = p δ e (k + 1) * (e (k + 1) * p δ e (k + 1) * e (k + 1)) := by simp only [mul_assoc]
      _ = (Δ δ (k + 1) / Δ δ k) • (p δ e (k + 1) * p δ e k * e (k + 1)) := by
          rw [ih.sand, mul_smul_comm, mul_assoc]
      _ = (Δ δ (k + 1) / Δ δ k) • (p δ e (k + 1) * e (k + 1)) := by rw [ih.absR]
  have killL : e (k + 1) * p δ e (k + 2) = 0 := by
    rw [hrec, mul_sub, mul_smul_comm, sandL, smul_smul, hcd, one_smul, sub_self]
  have killR : p δ e (k + 2) * e (k + 1) = 0 := by
    rw [hrec, sub_mul, smul_mul_assoc, sandR, smul_smul, hcd, one_smul, sub_self]
  have absR' : p δ e (k + 2) * p δ e (k + 1) = p δ e (k + 2) := by
    rw [hrec, sub_mul, smul_mul_assoc, ih.idem, mul_assoc (p δ e (k + 1) * e (k + 1)), ih.idem]
  have absL' : p δ e (k + 1) * p δ e (k + 2) = p δ e (k + 2) := by
    rw [hrec, mul_sub, mul_smul_comm, ih.idem, ← mul_assoc, ← mul_assoc, ih.idem]
  refine ⟨?_, ?_, ?_, absL', absR'⟩
  · -- idempotent
    calc p δ e (k + 2) * p δ e (k + 2)
        = p δ e (k + 2) * p δ e (k + 1) - (Δ δ k / Δ δ (k + 1)) •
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
  · -- sandwich
    have hd : e (k + 2) * e (k + 1) * e (k + 2) = e (k + 2) := h.down (k + 1)
    have hs : e (k + 2) * e (k + 2) = δ • e (k + 2) := h.sq (k + 2)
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
      (Δ δ (k + 2) / Δ δ (k + 1)) • (p δ e (k + 1) * e (k + 2))
    rw [hrec, mul_sub, sub_mul, mul_smul_comm, smul_mul_assoc, d1, d2, ← sub_smul]
    congr 1
    show δ - Δ δ k / Δ δ (k + 1) = (δ * Δ δ (k + 1) - Δ δ k) / Δ δ (k + 1)
    field_simp

/-- **Jones–Wenzl.** If Δⱼ ≠ 0 for j ≤ N, then the JW facts hold at every index k + 1 ≤ N + 1. -/
theorem jw (h : TLRel δ e) (N : ℕ) (hΔ : ∀ j ≤ N, Δ δ j ≠ 0) : ∀ k ≤ N, JWAt δ e k := by
  intro k
  induction k with
  | zero => intro _; exact jw_zero h
  | succ k ih =>
    intro hk
    exact jw_succ h k (hΔ k (by omega)) (hΔ (k + 1) hk) (ih (by omega))

/-- At δ = −(q + q⁻¹): Δₖ·(q − q⁻¹) = (−1)^k (q^{k+1} − q^{−(k+1)}), i.e. Δₖ = (−1)^k [k+1]_q. -/
theorem Δ_qint (q : 𝕜) (hq : q ≠ 0) : ∀ k, Δ (-(q + q⁻¹)) k * (q - q⁻¹) =
    (-1) ^ k * (q ^ (k + 1) - (q ^ (k + 1))⁻¹) := by
  have key : ∀ k, (Δ (-(q + q⁻¹)) k * (q - q⁻¹) = (-1) ^ k * (q ^ (k + 1) - (q ^ (k + 1))⁻¹)) ∧
      (Δ (-(q + q⁻¹)) (k + 1) * (q - q⁻¹) =
        (-1) ^ (k + 1) * (q ^ (k + 2) - (q ^ (k + 2))⁻¹)) := by
    intro k
    induction k with
    | zero =>
      refine ⟨by simp [Δ], ?_⟩
      simp only [Δ]; field_simp; ring
    | succ k ih =>
      refine ⟨ih.2, ?_⟩
      show (-(q + q⁻¹) * Δ (-(q + q⁻¹)) (k + 1) - Δ (-(q + q⁻¹)) k) * (q - q⁻¹) = _
      have e1 := ih.1
      have e2 := ih.2
      rw [sub_mul, mul_assoc, e2, e1]
      field_simp
      ring
  exact fun k => (key k).1

/-- For real q > 1 every Δₖ is nonzero, so `jw` holds at every index with no further hypothesis. -/
theorem Δ_ne_zero_of_one_lt (q : ℝ) (hq : 1 < q) (k : ℕ) : Δ (-(q + q⁻¹)) k ≠ 0 := by
  intro h0
  have h := Δ_qint q (by positivity) k
  rw [h0, zero_mul] at h
  have hqk : 1 < q ^ (k + 1) := one_lt_pow₀ hq (by omega)
  have : (q ^ (k + 1))⁻¹ < q ^ (k + 1) := by
    have := inv_lt_one_of_one_lt₀ hqk; linarith
  have hne : q ^ (k + 1) - (q ^ (k + 1))⁻¹ ≠ 0 := by linarith
  exact hne (by
    rcases neg_one_pow_eq_or ℝ k with hs | hs <;> rw [hs] at h <;> linarith)

/-- **Jones–Wenzl at real q > 1, all k.** -/
theorem jw_of_one_lt {A : Type*} [Ring A] [Algebra ℝ A] {e : ℕ → A} (q : ℝ) (hq : 1 < q)
    (h : TLRel (-(q + q⁻¹)) e) (k : ℕ) : JWAt (-(q + q⁻¹)) e k :=
  jw h k (fun j _ => Δ_ne_zero_of_one_lt q hq j) k le_rfl

end JW

end RTL
