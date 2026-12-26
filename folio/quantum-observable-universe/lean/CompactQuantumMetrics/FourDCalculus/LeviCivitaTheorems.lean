import CompactQuantumMetrics.FourDCalculus.Strict
import CompactQuantumMetrics.FourDCalculus.SymmetricSolution

set_option autoImplicit false

/-!
# Levi-Civita connections of the four-dimensional calculus

`g` is any central bi-invariant metric that no non-zero scalar kills. Among the bicovariant
bimodule connections:

* `no_strict_leviCivita`: none is torsion-free and strictly compatible with `g`;
* `hs_leviCivita_iff`: exactly one is torsion-free and satisfies the condition of Heckenberger and
  Schmüdgen, if `2` is not a zero divisor and divides `[2]_q`;
* `bm_leviCivita_iff`: exactly one is torsion-free and satisfies the condition of Bhowmick and
  Mukhopadhyay, if `q² + q⁻²` divides `q³ + q⁻³`;
* `hs_ne_bm`: these two connections are different.
-/

namespace QOU.FourDCalculus

variable {R : Type*} [CommRing R] {q : Rˣ}

local notation "p" => ((q⁻¹ : Rˣ) : R)

/-- A central metric that no non-zero scalar kills is a regular multiple of `capcap`. -/
theorem metric_regular (hq : Generic q) {g : (V × V → R) →ₗ[R] R} (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) :
    ∃ c : R, (∀ x, c * x = 0 → x = 0) ∧ g = c • capcap q := by
  obtain ⟨c, rfl⟩ := (metric_iff hq g).1 hg
  refine ⟨c, fun x hx => hf x ?_, rfl⟩
  rw [smul_smul, mul_comm, hx, zero_smul]

section Scale
variable {c : R} (hc : ∀ x, c * x = 0 → x = 0)
include hc

theorem strict_scale (nab : (V → R) →ₗ[R] (V × V → R)) (S : (V × V → R) →ₗ[R] (V × V → R)) :
    Strict (c • capcap q) nab S ↔ Strict (capcap q) nab S := by
  refine forall_congr' fun v => forall_congr' fun w => forall_congr' fun y => ?_
  simp only [LinearMap.smul_apply, smul_eq_mul, ← mul_add]
  exact ⟨hc _, fun h => by rw [h, mul_zero]⟩

theorem hs_scale (nab : (V → R) →ₗ[R] (V × V → R)) :
    HS q (c • capcap q) nab ↔ HS q (capcap q) nab := by
  refine forall_congr' fun v => forall_congr' fun w => forall_congr' fun y => ?_
  simp only [LinearMap.smul_apply, smul_eq_mul, ← mul_add]
  exact ⟨hc _, fun h => by rw [h, mul_zero]⟩

theorem bm_scale (nab : (V → R) →ₗ[R] (V × V → R)) :
    BM q (c • capcap q) nab ↔ BM q (capcap q) nab := by
  refine forall_congr' fun t => forall_congr' fun _ => forall_congr' fun y => ?_
  simp only [LinearMap.smul_apply, smul_eq_mul]
  exact ⟨hc _, fun h => by rw [h, mul_zero]⟩

end Scale

theorem Generic.sq_sub_two (hq : Generic q) {x : R} (h : ((q : R) ^ 2 + p ^ 2) * x = 0) :
    x = 0 := by
  have h1 : (q : R) * p = 1 := q.mul_inv
  refine (mem_nonZeroDivisors_iff_right.mp (hq 8 (by norm_num))) x ?_
  have h2 : ((q : R) ^ 4 + 1) * x = 0 := by
    linear_combination (q : R) ^ 2 * h - x * (q * p + 1) * h1
  linear_combination ((q : R) ^ 4 - 1) * h2

variable {g : (V × V → R) →ₗ[R] R}

/-- **No strict Levi-Civita connection.** For generic `q` with `[2]_q² + 2` not a zero divisor, no
bicovariant bimodule connection is torsion-free and strictly compatible with a central metric. -/
theorem no_strict_leviCivita [Nontrivial R] (hq : Generic q)
    (h2 : ∀ x : R, ((q + p) ^ 2 + 2) * x = 0 → x = 0) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) :
    ¬ ∃ nab S, IsConn q nab S ∧ TorsionFree q nab ∧ Strict g nab S := by
  rintro ⟨nab, S, hn, ht, hs⟩
  obtain ⟨c, hc, rfl⟩ := metric_regular hq hg hf
  obtain ⟨A, B, C, D, rfl, rfl⟩ := (conn_iff hq nab S).1 hn
  have h : (q : R) * p = 1 := q.mul_inv
  have e := strict_poly q ((strict_scale hc _ _).1 hs) ht
  have e1 : ((q + p) ^ 2 + 2 : R) * (((q + p) ^ 2 - 2) * ((q + p) ^ 2 - 4)) = 0 :=
    hq.two (hq.two (by linear_combination e))
  have e2 : ((q : R) ^ 2 + p ^ 2) * ((q - p) * ((q - p) * 1)) = 0 := by
    have := h2 _ e1; grind
  exact one_ne_zero (hq.sub (hq.sub (hq.sq_sub_two e2)))

/-- **The Heckenberger–Schmüdgen Levi-Civita connections**, solved exactly. -/
theorem hs_leviCivita_iff (hq : Generic q) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) (nab : (V → R) →ₗ[R] (V × V → R))
    (S : (V × V → R) →ₗ[R] (V × V → R)) :
    (IsConn q nab S ∧ TorsionFree q nab ∧ HS q g nab) ↔
      ∃ B : R, 2 * B = q + p ∧ S = tau q ((q + p) * B - 1) B B (3 - (q + p) * B) ∧
        nab = conn q S := by
  obtain ⟨c, hc, rfl⟩ := metric_regular hq hg hf
  rw [hs_scale hc]
  constructor
  · rintro ⟨hn, ht, hs⟩
    obtain ⟨A, B, C, D, rfl, rfl⟩ := (conn_iff hq nab S).1 hn
    obtain ⟨rfl, rfl⟩ := (torsion_iff A B C D).1 ht
    obtain ⟨h1, h2⟩ := (hs_iff q _ _ _ _).1 hs
    refine ⟨B, by linear_combination h2, ?_, rfl⟩
    rw [show D = 3 - (q + p) * B by linear_combination h1]
  · rintro ⟨B, hB, rfl, rfl⟩
    exact ⟨conn_isConn (tau_hom q _ _ _ _), (torsion_iff _ _ _ _).2 ⟨rfl, rfl⟩,
      (hs_iff q _ _ _ _).2 ⟨by ring, by linear_combination hB⟩⟩

/-- If `2` is not a zero divisor, there is at most one Heckenberger–Schmüdgen Levi-Civita
connection, and there is one exactly when `2` divides `[2]_q`. -/
theorem hs_leviCivita_existsUnique (hq : Generic q) (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (hg : IsMetric q g) (hf : ∀ a : R, a • g = 0 → a = 0) :
    (∃! nS : ((V → R) →ₗ[R] (V × V → R)) × ((V × V → R) →ₗ[R] (V × V → R)),
      IsConn q nS.1 nS.2 ∧ TorsionFree q nS.1 ∧ HS q g nS.1) ↔ (2 : R) ∣ q + p := by
  simp only [hs_leviCivita_iff hq hg hf]
  constructor
  · rintro ⟨_, ⟨B, hB, -⟩, -⟩; exact ⟨B, hB.symm⟩
  · rintro ⟨B, hB⟩
    refine ⟨(conn q (tau q ((q + p) * B - 1) B B (3 - (q + p) * B)),
      tau q ((q + p) * B - 1) B B (3 - (q + p) * B)), ⟨B, hB.symm, rfl, rfl⟩, ?_⟩
    rintro ⟨nab, S⟩ ⟨B', hB', hS, hn⟩
    obtain rfl : B' = B := sub_eq_zero.1 (h2 _ (by linear_combination hB' + hB))
    simp only at hS hn
    subst hS; subst hn; rfl

/-- **The Bhowmick–Mukhopadhyay Levi-Civita connections**, solved exactly. -/
theorem bm_leviCivita_iff (hq : Generic q) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) (nab : (V → R) →ₗ[R] (V × V → R))
    (S : (V × V → R) →ₗ[R] (V × V → R)) :
    (IsConn q nab S ∧ TorsionFree q nab ∧ BM q g nab) ↔
      ∃ B : R, (q ^ 2 + p ^ 2) * B = q ^ 3 + p ^ 3 ∧
        S = tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2) ∧ nab = conn q S := by
  obtain ⟨c, hc, rfl⟩ := metric_regular hq hg hf
  rw [bm_scale hc]
  constructor
  · rintro ⟨hn, ht, hs⟩
    obtain ⟨A, B, C, D, rfl, rfl⟩ := (conn_iff hq nab S).1 hn
    obtain ⟨rfl, rfl⟩ := (torsion_iff A B C D).1 ht
    obtain ⟨h1, rfl⟩ := bm_eq2 q hs hq
    exact ⟨B, h1, rfl, rfl⟩
  · rintro ⟨B, hB, rfl, rfl⟩
    exact ⟨conn_isConn (tau_hom q _ _ _ _), (torsion_iff _ _ _ _).2 ⟨rfl, rfl⟩, bm_of hq hB⟩

/-- There is at most one Bhowmick–Mukhopadhyay Levi-Civita connection, and there is one exactly
when `q² + q⁻²` divides `q³ + q⁻³`. -/
theorem bm_leviCivita_existsUnique (hq : Generic q)
    (hg : IsMetric q g) (hf : ∀ a : R, a • g = 0 → a = 0) :
    (∃! nS : ((V → R) →ₗ[R] (V × V → R)) × ((V × V → R) →ₗ[R] (V × V → R)),
      IsConn q nS.1 nS.2 ∧ TorsionFree q nS.1 ∧ BM q g nS.1) ↔
      ((q : R) ^ 2 + p ^ 2) ∣ q ^ 3 + p ^ 3 := by
  simp only [bm_leviCivita_iff hq hg hf]
  constructor
  · rintro ⟨_, ⟨B, hB, -⟩, -⟩; exact ⟨B, hB.symm⟩
  · rintro ⟨B, hB⟩
    refine ⟨(conn q (tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2)),
      tau q ((q + p) * B - 1) B B (1 - (q - p) ^ 2)), ⟨B, hB.symm, rfl, rfl⟩, ?_⟩
    rintro ⟨nab, S⟩ ⟨B', hB', hS, hn⟩
    obtain rfl : B' = B := sub_eq_zero.1 (hq.sq_sub_two (by linear_combination hB' + hB))
    simp only at hS hn
    subst hS; subst hn; rfl

/-- **The two conditions select different connections**: no torsion-free bicovariant bimodule
connection satisfies both. -/
theorem hs_ne_bm [Nontrivial R] (hq : Generic q) (hg : IsMetric q g)
    (hf : ∀ a : R, a • g = 0 → a = 0) :
    ¬ ∃ nab S, IsConn q nab S ∧ TorsionFree q nab ∧ HS q g nab ∧ BM q g nab := by
  rintro ⟨nab, S, hn, ht, hs, hb⟩
  obtain ⟨c, hc, rfl⟩ := metric_regular hq hg hf
  rw [hs_scale hc] at hs
  rw [bm_scale hc] at hb
  obtain ⟨A, B, C, D, rfl, rfl⟩ := (conn_iff hq nab S).1 hn
  obtain ⟨rfl, rfl⟩ := (torsion_iff A B C D).1 ht
  obtain ⟨-, h2⟩ := (hs_iff q _ _ _ _).1 hs
  obtain ⟨h1, -⟩ := bm_eq2 q hb hq
  have h : (q : R) * p = 1 := q.mul_inv
  have e : ((q : R) + p) * ((q - p) * ((q - p) * 1)) = 0 := by grind
  exact one_ne_zero (hq.sub (hq.sub (hq.two e)))

end QOU.FourDCalculus
