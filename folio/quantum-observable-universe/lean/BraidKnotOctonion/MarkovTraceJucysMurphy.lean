import HeckeTemperleyLieb.OcneanuTraceAnyRing
import BraidKnotOctonion.HeckeSeparable

/-!
# The Markov trace is the symmetrising trace twisted by a Jucys–Murphy product

Let `R` be a commutative ring, `q` a unit and `z ∈ R`. Write `τ` for the symmetrising trace of
`H_{n+1}(R, q)` (the coefficient of `T_1`), `tr_z` for the Markov trace with parameter `z`, and
`L̃_0 = 0`, `L̃_{k+1} = σ_k + σ_k L̃_k σ_k` for the Jucys–Murphy elements. Then

  `tr_z(x) = τ(x · ∏_{k=0}^{n} (1 + z L̃_k))`   (`tr_eq_symTrace_mul_jmFactor`).

At `q = 1` the product is `Σ_w z^{n+1-c(w)} w` with `c(w)` the number of cycles (Jucys), and the
formula reads `tr_z(w) = z^{n+1-c(w)}`.

**Proof.** Let `E : H_{m+2} → H_{m+1}` be the conditional expectation at `z = 0`, so `τ = τ ∘ E`, and
let `σ` be the top generator.

1. `L̃_{m+1}` commutes with `H_{m+1}` (`jmTop_commute`), by the braid relation.
2. `E(L̃_{m+1}) = 0` (`condExp_jmTop`) and `E(σ L̃_{m+1}) = 1` (`condExp_top_mul_jmTop`), by induction
   and the quadratic relation.
3. `H_{m+2}` is spanned by the elements `a` and `a σ b` with `a, b ∈ H_{m+1}`. By 1 and 2 both sides
   take the same value on these: `tr_z(a)` and `z tr_z(ab)`.

## Base ring (§7c)

`[CommRing R]` with `q · qi = 1`. No other hypothesis; `z` is any element.

-- Ref: [tolmachov-zhylinskyi2025] (traces represented by products over Jucys–Murphy elements, types
--   A, B and D, at generic parameter); [jones1987] §5 (the trace).
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovTraceJucysMurphy

open QOU.SchurWeyl QOU.SchurWeyl.Hecke QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset
open QOU.SchurWeyl.OcneanuExpectationHecke QOU.SchurWeyl.OcneanuTraceAnyRing
open QOU.SchurWeyl.HeckeSeparable

variable {R : Type*} [CommRing R] (q qi z : R)

/-- The inclusion `H_{n+1} → H_{n+2}` carries `L̃_k` to `L̃_k`. -/
theorem heckeIncl_jm (n : ℕ) : ∀ k ≤ n, heckeIncl R q qi n (jm q qi n k) = jm q qi (n + 1) k
  | 0, _ => map_zero _
  | k + 1, h => by
    have hk : k < n := h
    simp only [jm, dif_pos hk, dif_pos (Nat.lt_succ_of_lt hk), map_add, map_mul, heckeIncl_σ,
      heckeIncl_jm n k hk.le]
    rfl

/-- `L̃_{m+1} ∈ H_{m+2}`, the last Jucys–Murphy element. -/
noncomputable abbrev jmTop (m : ℕ) : Hecke R q qi (m + 1) := jm q qi (m + 1) (m + 1)

theorem jmTop_eq (m : ℕ) :
    jmTop q qi m = top q qi m + top q qi m * heckeIncl R q qi m (jm q qi m m) * top q qi m := by
  rw [heckeIncl_jm q qi m m le_rfl]
  simp only [jmTop, jm, dif_pos (Nat.lt_succ_self m)]
  rfl

variable {q qi}

/-- **`L̃_{m+1}` commutes with `H_{m+1}`.** -/
theorem jmTop_commute (hqi : q * qi = 1) :
    ∀ (m : ℕ) (a : Hecke R q qi m), Commute (jmTop q qi m) (heckeIncl R q qi m a)
  | 0, a => by
    obtain ⟨c, rfl⟩ := eq_smul_one_zero q qi a
    rw [map_smul, map_one]
    exact (Commute.one_right _).smul_right c
  | m + 1, a => by
    induction a using incl_sandwich_induction q qi with
    | h0 => rw [map_zero]; exact Commute.zero_right _
    | hadd x y hx hy => rw [map_add]; exact hx.add_right hy
    | hsmul c x hx => rw [map_smul]; exact hx.smul_right c
    | hincl b => exact far b
    | hsand b c =>
      rw [map_mul, map_mul]
      exact ((far b).mul_right near).mul_right (far c)
where
  far {m : ℕ} (b : Hecke R q qi m) :
      Commute (jmTop q qi (m + 1)) (heckeIncl R q qi (m + 1) (heckeIncl R q qi m b)) := by
    have h1 : Commute (top q qi (m + 1)) (heckeIncl R q qi (m + 1) (heckeIncl R q qi m b)) :=
      (top_comm_incl_incl q qi m b).symm
    have h2 := (jmTop_commute hqi m b).map (heckeIncl R q qi (m + 1))
    rw [jmTop_eq q qi (m + 1)]
    exact h1.add_left ((h1.mul_left h2).mul_left h1)
  near {m : ℕ} :
      Commute (jmTop q qi (m + 1)) (heckeIncl R q qi (m + 1) (top q qi m)) := by
    have hb := top_braid q qi m
    have hs := top_sq q qi (m + 1)
    have hs' := congrArg (heckeIncl R q qi (m + 1)) (top_sq q qi m)
    have hc : Commute (top q qi (m + 1)) (heckeIncl R q qi (m + 1) (heckeIncl R q qi m (jm q qi m m))) :=
      (top_comm_incl_incl q qi m _).symm
    rw [hqi, one_smul] at hs hs'
    rw [map_add, map_smul, map_mul, map_one] at hs'
    rw [jmTop_eq q qi (m + 1), show jm q qi (m + 1) (m + 1) = _ from jmTop_eq q qi m]
    simp only [map_add, map_mul]
    set S := top q qi (m + 1)
    set P := heckeIncl R q qi (m + 1) (top q qi m)
    set L := heckeIncl R q qi (m + 1) (heckeIncl R q qi m (jm q qi m m))
    have h1 : (S + S * P * S) * P = P * (S + S * P * S) := by
      calc (S + S * P * S) * P = S * P + S * (P * S * P) := by noncomm_ring
        _ = S * P + S * S * (P * S) := by rw [← hb]; noncomm_ring
        _ = (S * P * S) * S + P * S := by rw [mul_assoc (S * P) S S, hs]; noncomm_ring
        _ = P * S + (P * S * P) * S := by rw [hb]; exact add_comm _ _
        _ = P * (S + S * P * S) := by noncomm_ring
    have h2 : (S * (P * L * P) * S) * P = P * (S * (P * L * P) * S) := by
      calc (S * (P * L * P) * S) * P = S * P * L * (P * S * P) := by noncomm_ring
        _ = S * P * (L * S) * P * S := by rw [← hb]; noncomm_ring
        _ = (S * P * S) * L * P * S := by rw [← hc.eq]; noncomm_ring
        _ = P * (S * (P * L * P) * S) := by rw [hb]; noncomm_ring
    change (S + S * (P + P * L * P) * S) * P = P * (S + S * (P + P * L * P) * S)
    calc (S + S * (P + P * L * P) * S) * P
        = (S + S * P * S) * P + (S * (P * L * P) * S) * P := by noncomm_ring
      _ = P * (S + S * P * S) + P * (S * (P * L * P) * S) := by rw [h1, h2]
      _ = _ := by noncomm_ring

/-- **`E(σ ι(L̃_m) σ) = 0` and `E(L̃_{m+1}) = 0`** at `z = 0`. -/
theorem condExp_jmTop_aux (hqi : q * qi = 1) :
    ∀ m : ℕ, Φ q qi 0 m (jm q qi m m) = 0 ∧ condExp q qi 0 m (jmTop q qi m) = 0
  | 0 => by
    have h : Φ q qi (0 : R) 0 (jm q qi 0 0) = 0 := by
      rw [Φ, jm, map_zero, mul_zero, zero_mul, map_zero]
    exact ⟨h, step 0 h⟩
  | m + 1 => by
    have h : Φ q qi (0 : R) (m + 1) (jm q qi (m + 1) (m + 1)) = 0 := by
      rw [Φ_zero, (condExp_jmTop_aux hqi m).2, map_zero]
    exact ⟨h, step (m + 1) h⟩
where
  step (m : ℕ) (h : Φ q qi (0 : R) m (jm q qi m m) = 0) :
      condExp q qi 0 m (jmTop q qi m) = 0 := by
    have h1 := condExp_incl_mul_top q qi (0 : R) m 1
    rw [map_one, one_mul, zero_smul] at h1
    rw [jmTop_eq, map_add, h1, zero_add]
    exact h
  Φ_zero {m : ℕ} (u : Hecke R q qi (m + 1)) :
      Φ q qi (0 : R) (m + 1) u = heckeIncl R q qi m (condExp q qi 0 m u) := by
    induction u using incl_sandwich_induction q qi with
    | h0 => rw [Φ, map_zero, mul_zero, zero_mul, map_zero, map_zero, map_zero]
    | hadd x y hx hy => rw [Φ_add, hx, hy, map_add, map_add]
    | hsmul c x hx => rw [Φ_smul, hx, map_smul, map_smul]
    | hincl a => rw [Φ_incl, condExp_incl, hqi, mul_zero, zero_add, one_smul]
    | hsand a b => rw [Φ_sand, condExp_sandwich', zero_smul, zero_smul, map_zero]

theorem condExp_jmTop (hqi : q * qi = 1) (m : ℕ) : condExp q qi 0 m (jmTop q qi m) = 0 :=
  (condExp_jmTop_aux hqi m).2

/-- `E(σ L̃_{m+1}) = 1` at `z = 0`. -/
theorem condExp_top_mul_jmTop (hqi : q * qi = 1) (m : ℕ) :
    condExp q qi 0 m (top q qi m * jmTop q qi m) = 1 := by
  have h1 := condExp_incl_mul_top q qi (0 : R) m 1
  rw [map_one, one_mul, zero_smul] at h1
  have h2 := (condExp_jmTop_aux (R := R) hqi m).1
  rw [Φ] at h2
  have h3 : top q qi m * jmTop q qi m
      = (q - qi) • top q qi m + 1 + (q - qi) • (top q qi m * heckeIncl R q qi m (jm q qi m m) * top q qi m)
        + heckeIncl R q qi m (jm q qi m m) * top q qi m := by
    rw [jmTop_eq, mul_add, ← mul_assoc, ← mul_assoc, top_sq, hqi, one_smul, add_mul, add_mul, one_mul,
      smul_mul_assoc, smul_mul_assoc, ← add_assoc]
  rw [h3, map_add, map_add, map_add, map_smul, map_smul, h1, h2, condExp_incl_mul_top, smul_zero,
    zero_smul, add_zero, add_zero, zero_add, ← map_one (heckeIncl R q qi m), condExp_incl]

variable (q qi)

/-- `∏_{k=0}^{n} (1 + z L̃_k)`, in increasing order of `k`. -/
noncomputable def jmFactor (n : ℕ) : Hecke R q qi n :=
  ((List.range (n + 1)).map fun k => 1 + z • jm q qi n k).prod

theorem jmFactor_zero : jmFactor q qi z 0 = 1 := by
  simp [jmFactor, jm]

theorem jmFactor_succ (m : ℕ) :
    jmFactor q qi z (m + 1) = heckeIncl R q qi m (jmFactor q qi z m) * (1 + z • jmTop q qi m) := by
  rw [jmFactor, List.range_succ, List.map_append, List.prod_append, List.map_singleton,
    List.prod_singleton, jmFactor, map_list_prod, List.map_map]
  congr 2
  refine List.map_congr_left fun k hk => ?_
  rw [Function.comp_apply, map_add, map_one, map_smul,
    heckeIncl_jm q qi m k (Nat.lt_succ_iff.1 (List.mem_range.1 hk))]

variable {q qi}

/-- The symmetrising trace is the composite of the expectations at `z = 0`. -/
theorem symTrace_eq (n : ℕ) (x : Hecke R q qi n) : symTrace q qi n x = tr q qi 0 n x := by
  rw [← MarkovTraceFamily.tr_eq_symTrace q qi (ocneanuTraceFamily q qi 0) n]
  rfl

/-- **The Markov trace is the symmetrising trace twisted by the Jucys–Murphy product**, over any
commutative ring with `q` a unit and for every `z`. -/
theorem tr_eq_symTrace_mul_jmFactor (hqi : q * qi = 1) :
    ∀ (n : ℕ) (x : Hecke R q qi n), tr q qi z n x = symTrace q qi n (x * jmFactor q qi z n)
  | 0, x => by rw [jmFactor_zero, mul_one]; rfl
  | m + 1, x => by
    have ih := tr_eq_symTrace_mul_jmFactor hqi m
    set P := jmFactor q qi z m with hP
    have hE1 : condExp q qi 0 m (1 + z • jmTop q qi m) = 1 := by
      rw [map_add, map_smul, condExp_jmTop hqi, smul_zero, add_zero, ← map_one (heckeIncl R q qi m),
        condExp_incl]
    have hE2 : condExp q qi 0 m (top q qi m * (1 + z • jmTop q qi m)) = z • 1 := by
      have h1 := condExp_incl_mul_top q qi (0 : R) m 1
      rw [map_one, one_mul, zero_smul] at h1
      rw [mul_add, mul_one, mul_smul_comm, map_add, map_smul, condExp_top_mul_jmTop hqi, h1, zero_add]
    have hcomm : ∀ a, Commute (1 + z • jmTop q qi m) (heckeIncl R q qi m a) := fun a =>
      (Commute.one_left _).add_left ((jmTop_commute hqi m a).smul_left z)
    rw [jmFactor_succ, ← hP]
    induction x using incl_sandwich_induction q qi with
    | h0 => rw [map_zero, zero_mul, map_zero]
    | hadd x y hx hy => rw [map_add, hx, hy, add_mul, map_add]
    | hsmul c x hx => rw [map_smul, hx, smul_mul_assoc, map_smul]
    | hincl a =>
      rw [tr_incl, ih, ← mul_assoc, ← map_mul, symTrace_eq (m + 1), tr_succ, condExp_incl_mul, hE1,
        mul_one, symTrace_eq]
    | hsand a b =>
      have h : heckeIncl R q qi m a * top q qi m * heckeIncl R q qi m b
            * (heckeIncl R q qi m P * (1 + z • jmTop q qi m))
          = heckeIncl R q qi m a * ((top q qi m * (1 + z • jmTop q qi m)) * heckeIncl R q qi m (b * P)) := by
        rw [mul_assoc (top q qi m), (hcomm (b * P)).eq, map_mul]
        simp only [mul_assoc]
      rw [tr_sandwich, ih, h, symTrace_eq (m + 1), tr_succ, condExp_incl_mul, condExp_mul_incl, hE2,
        smul_mul_assoc, one_mul, mul_smul_comm, map_smul, smul_eq_mul, symTrace_eq, mul_assoc]

end QOU.SchurWeyl.MarkovTraceJucysMurphy
