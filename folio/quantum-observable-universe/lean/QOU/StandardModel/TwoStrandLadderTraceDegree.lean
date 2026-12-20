import Mathlib.Algebra.Polynomial.Monic
import Mathlib.Algebra.Polynomial.Degree.Operations

/-!
# The two-strand ladder: the trace degree equals the crossing count, for every length

Companion to `CrossingEnergyTraceDegree.lean`, which checks `d = p + m` on finitely many words.
Here the whole two-strand family `σ₀^m`, `m ≥ 1` (the meson `σ₀²`, the lepton ladder `σ₀^{2g}` of
N5, and the ruled electron `σ₀²`), is done for every `m`.

In `H₂` with `T² = zT + 1`, every power is `T^m = A_m + B_m T` with `A_m, B_m ∈ ℤ[z]`
(`powT_eq`), where `B₀ = 0`, `B₁ = 1`, `B_{m+2} = B_m + z B_{m+1}` and `A_{m+1} = B_m`. The
Ocneanu trace is `F(1) = δ = (a − a⁻¹)/z`, `F(T) = a`, so

  `z · F(T^{k+1}) = (a − a⁻¹) B_k + a z B_{k+1}`.

`zTrace_natDegree` proves this has `z`-degree exactly `k + 1` with leading coefficient `a`, over
any nontrivial commutative ring of coefficients in which `a` is a unit, and for any value of the
`a`-coefficient `c` standing for `a − a⁻¹`. Hence `max deg_z F(T^m) = m − 1`; the HOMFLY polynomial
is `a^{−m} F`, a unit multiple, so `max deg_z P = m − 1` and `d = (m − 1) + (2 − 1) = m = p + m`.
No measured input; the coefficient ring is generic.
-/

namespace QOU.StandardModel.TwoStrandLadderTraceDegree

open Polynomial

/-- `B₀ = 0`, `B₁ = 1`, `B_{m+2} = B_m + z B_{m+1}`. -/
noncomputable def B : ℕ → ℤ[X]
  | 0 => 0
  | 1 => 1
  | m + 2 => B m + X * B (m + 1)

/-- Right multiplication by `T` on `A + B T ∈ H₂`, using `T² = zT + 1`. -/
noncomputable def mulT (x : ℤ[X] × ℤ[X]) : ℤ[X] × ℤ[X] := (x.2, x.1 + X * x.2)

/-- `T^{m+1} = B_m + B_{m+1} T`. -/
theorem powT_eq (m : ℕ) : mulT^[m + 1] (1, 0) = (B m, B (m + 1)) := by
  induction m with
  | zero => simp [mulT, B]
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    simp [mulT, B]

/-- `B_{k+1}` is monic of degree `k`. -/
theorem B_monic (k : ℕ) : (B (k + 1)).Monic ∧ (B (k + 1)).natDegree = k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [B]
    | 1, _ =>
      refine ⟨?_, ?_⟩ <;> simp [B, monic_X]
    | k + 2, ih =>
      obtain ⟨h1m, h1d⟩ := ih (k + 1) (by omega)
      obtain ⟨h0m, h0d⟩ := ih k (by omega)
      have hne : B (k + 2) ≠ 0 := h1m.ne_zero
      have hXd : (X * B (k + 2)).natDegree = k + 2 := by
        rw [natDegree_X_mul hne, h1d]
      have hlt : (B (k + 1)).natDegree < (X * B (k + 2)).natDegree := by omega
      have hXm : (X * B (k + 2)).Monic := monic_X.mul h1m
      show (B (k + 1) + X * B (k + 2)).Monic ∧ (B (k + 1) + X * B (k + 2)).natDegree = k + 2
      refine ⟨hXm.add_of_right ?_, ?_⟩
      · exact degree_lt_degree hlt
      · rw [natDegree_add_eq_right_of_natDegree_lt hlt, hXd]

/-- `z · F(T^{k+1}) = c · B_k + a z B_{k+1}` as a polynomial in `z` over `S`. -/
noncomputable def zTrace {S : Type*} [CommRing S] (a c : S) (k : ℕ) : S[X] :=
  C c * (B k).map (Int.castRingHom S) + C a * (X * (B (k + 1)).map (Int.castRingHom S))

/-- `zTrace a c k` has `z`-degree `k + 1` and leading coefficient `a`,
for `a` a unit and any `c` (in the HOMFLY normalisation `c = a − a⁻¹`). -/
theorem zTrace_natDegree {S : Type*} [CommRing S] [Nontrivial S] {a : S} (ha : IsUnit a)
    (c : S) (k : ℕ) :
    (zTrace a c k).natDegree = k + 1 ∧ (zTrace a c k).leadingCoeff = a := by
  unfold zTrace
  obtain ⟨hm, hd⟩ := B_monic k
  have hmS : ((B (k + 1)).map (Int.castRingHom S)).Monic := hm.map _
  have hdS : ((B (k + 1)).map (Int.castRingHom S)).natDegree = k := by
    rw [hm.natDegree_map, hd]
  have hXm : (X * (B (k + 1)).map (Int.castRingHom S)).Monic := monic_X.mul hmS
  have hXd : (X * (B (k + 1)).map (Int.castRingHom S)).natDegree = k + 1 := by
    rw [natDegree_X_mul hmS.ne_zero, hdS]
  have hRd : (C a * (X * (B (k + 1)).map (Int.castRingHom S))).natDegree = k + 1 := by
    rw [natDegree_C_mul_of_isUnit ha, hXd]
  have hLd : (C c * (B k).map (Int.castRingHom S)).natDegree < k + 1 := by
    have h1 : (C c * (B k).map (Int.castRingHom S)).natDegree ≤
        ((B k).map (Int.castRingHom S)).natDegree := natDegree_C_mul_le _ _
    have h2 : ((B k).map (Int.castRingHom S)).natDegree ≤ (B k).natDegree := natDegree_map_le
    have h3 : (B k).natDegree < k + 1 := by
      cases k with
      | zero => simp [B]
      | succ j => rw [(B_monic j).2]; omega
    omega
  have hlt : (C c * (B k).map (Int.castRingHom S)).natDegree <
      (C a * (X * (B (k + 1)).map (Int.castRingHom S))).natDegree := by omega
  refine ⟨?_, ?_⟩
  · rw [natDegree_add_eq_right_of_natDegree_lt hlt, hRd]
  · rw [leadingCoeff_add_of_degree_lt (degree_lt_degree hlt), leadingCoeff_C_mul_of_isUnit ha,
      hXm.leadingCoeff, mul_one]

end QOU.StandardModel.TwoStrandLadderTraceDegree
