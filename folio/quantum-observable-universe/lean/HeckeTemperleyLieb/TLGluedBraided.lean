import HeckeTemperleyLieb.TLGluedMonoidal
import HeckeTemperleyLieb.TLGluedTwist
import MathlibExt.Ribbon

set_option autoImplicit false

/-!
# The braiding on the glued Temperley–Lieb category

The glued category `GObj T hε` has objects `[a]` (`a+1` strands) and tensor
`[a] ⊗ [b] = [a+b+1]`. The candidate braiding is the cable crossing `σ_{a,b}`
(`TLCableBraiding.C`), with `δ = A² + A⁻²`.

**The unscaled crossing is not natural.** A strand pushed through a cup or a cap
next to a cable of `c+1` strands picks up the sign `(-1)^(c+1)`
(`crossings_cupcap`, `HH_mul_zig`, `E_mul_HH`, `C1_mul_E`, `zag_mul_C1`). So the
braiding is rescaled to

  `β_{[a],[b]} = ι^((a+1)(b+1)) · σ_{a,b}`,  with `ι² = -1`,

and every theorem below carries the hypothesis `hι : ι ^ 2 = -1`. The base field
must therefore contain a square root of `-1`. This is the usual sign twist of the
Kauffman-bracket category at `δ = A² + A⁻²` (compare [kauffman1987], [turaev1994]).

Main results: `βG` (the braiding on `GObj`) and `βG_nat` (naturality in both
slots, for every glued morphism), proved by generator induction
(`TLGluedAssoc.glued_induction`).

-- Ref: [kauffman1987] https://doi.org/10.1016/0040-9383(87)90009-7
-- Ref: [turaev1994] https://doi.org/10.1515/9783110435221
-- Ref: [leitner2026] Ch. braids-and-knots (glued Temperley–Lieb category)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag

/-! ## A cable passing a cup or a cap picks up a sign -/

section Passing

variable {K : Type*} [Field K] {δ A : K} {N : ℕ}
variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)

include hA hδ in
/-- The four ways two adjacent crossings meet a cup or cap on the same two strands. -/
theorem crossings_cupcap {i : ℕ} (h : i + 1 < N) :
    X δ A N i * X δ A N (i + 1) * (E δ N i * E δ N (i + 1)) = -E δ N (i + 1) ∧
    E δ N (i + 1) * (X δ A N i * X δ A N (i + 1)) = -(E δ N (i + 1) * E δ N i) ∧
    X δ A N (i + 1) * X δ A N i * E δ N (i + 1) = -(E δ N i * E δ N (i + 1)) ∧
    E δ N i * (X δ A N (i + 1) * X δ A N i) = -(E δ N i * E δ N (i + 1)) := by
  rw [X_eq (by omega : i < N), X_eq h]
  rw [E_of_lt (by omega : i < N), E_of_lt h]
  set a := e K δ adjFin (⟨i, by omega⟩ : Fin N)
  set b := e K δ adjFin (⟨i + 1, h⟩ : Fin N)
  have haa : a * a = δ • a := e_sq' δ _
  have hbb : b * b = δ • b := e_sq' δ _
  have hbab : b * a * b = b := e_adjacent_fin (Or.inr rfl)
  have haba : a * b * a = a := e_adjacent_fin (Or.inl rfl)
  have e := Ring.mul_inverse_cancel _ hA
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
  · simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul,
      ← mul_assoc, haa, hbb, hbab, haba, smul_sub]
    match_scalars <;> (try simp only [hδ]) <;>
      (have hA0 := hA.ne_zero; simp only [Ring.inverse_eq_inv']; field_simp; try ring)


/-- Two consecutive strands past a block, split off at the top. -/
theorem HH_split (s m : ℕ) :
    H δ A N s (m + 1) * H δ A N (s + 1) (m + 1) =
      X δ A N (s + m + 1) * X δ A N (s + m + 1 + 1) * (H δ A N s m * H δ A N (s + 1) m) := by
  have hc : Commute (H δ A N s m) (X δ A N (s + 1 + m + 1)) := H_comm_X s m (by omega)
  simp only [H]
  rw [mul_assoc, ← mul_assoc (H δ A N s m), hc.eq]
  rw [show s + 1 + m + 1 = s + m + 1 + 1 by omega]
  simp only [mul_assoc]

theorem E_adj_down {i : ℕ} (h : i + 1 < N) :
    E δ N (i + 1) * E δ N i * E δ N (i + 1) = E δ N (i + 1) := gen_adj_down h

include hA hδ in
/-- **(L1) Two strands crossing over a cup**: `H s m · H (s+1) m · zig s (m+2) = (−1)^{m+1} e_{s+m+1}`. -/
theorem HH_mul_zig (s : ℕ) : ∀ m, s + m + 1 < N →
    H δ A N s m * H δ A N (s + 1) m * zig δ N s (m + 1 + 1) =
      (-1 : K) ^ (m + 1) • E δ N (s + m + 1)
  | 0, hN => by
    simp only [H, zig, Nat.add_zero, one_mul, gen_eq_E, ← mul_assoc]
    rw [mul_assoc _ (E δ N s), (crossings_cupcap hA hδ (i := s) (by omega)).1]
    simp
  | m + 1, hN => by
    rw [HH_split, zig_succ, ← mul_assoc, mul_assoc _ (H δ A N s m * _), HH_mul_zig s m (by omega),
      mul_smul_comm, smul_mul_assoc, gen_eq_E, show s + (m + 1 + 1) = s + m + 1 + 1 by omega,
      mul_assoc, (crossings_cupcap hA hδ (i := s + m + 1) (by omega)).1, pow_succ,
      show s + (m + 1) + 1 = s + m + 1 + 1 by omega]
    simp [pow_succ]

include hA hδ in
/-- **(L2) Two strands crossing under a cap**: `e_{s+m+1} · H s m · H (s+1) m = (−1)^{m+1} zag s (m+2)`. -/
theorem E_mul_HH (s : ℕ) : ∀ m, s + m + 1 < N →
    E δ N (s + m + 1) * (H δ A N s m * H δ A N (s + 1) m) =
      (-1 : K) ^ (m + 1) • zag δ N s (m + 1 + 1)
  | 0, hN => by
    simp only [H, zag, Nat.add_zero, mul_one, gen_eq_E]
    rw [(crossings_cupcap hA hδ (i := s) (by omega)).2.1]
    simp
  | m + 1, hN => by
    rw [HH_split, show s + (m + 1) + 1 = s + m + 1 + 1 by omega, ← mul_assoc,
      (crossings_cupcap hA hδ (i := s + m + 1) (by omega)).2.1, neg_mul, mul_assoc,
      E_mul_HH s m (by omega), zag_succ N s (m + 1 + 1), gen_eq_E, show s + (m + 1 + 1) = s + m + 1 + 1 by omega,
      pow_succ]
    simp [pow_succ]

include hA hδ in
/-- **(L3) A cable crossing over a cup**: `C s n 1 · e_{s+n+1} = (−1)^{n+1} zig s (n+2)`. -/
theorem C1_mul_E (s : ℕ) : ∀ n, s + n + 1 < N →
    C δ A N s n 1 * E δ N (s + n + 1) = (-1 : K) ^ (n + 1) • zig δ N s (n + 1 + 1)
  | 0, hN => by
    simp only [C, H, zig, Nat.add_zero, one_mul, gen_eq_E]
    rw [(crossings_cupcap hA hδ (i := s) (by omega)).2.2.1]
    simp
  | n + 1, hN => by
    have hH : H δ A N (s + n + 1) 1 = X δ A N (s + n + 1 + 1) * X δ A N (s + n + 1) := by
      simp [H]
    simp only [C]
    rw [hH, mul_assoc, show s + (n + 1) + 1 = s + n + 1 + 1 by omega,
      (crossings_cupcap hA hδ (i := s + n + 1) (by omega)).2.2.1, mul_neg, ← mul_assoc,
      C1_mul_E s n (by omega), zig_succ N s (n + 1 + 1), gen_eq_E, show s + (n + 1 + 1) = s + n + 1 + 1 by omega,
      pow_succ]
    simp [pow_succ]

include hA hδ in
/-- **(L4) A cap over a cable crossing**: `zag s (n+2) · C s n 1 = (−1)^{n+1} e_{s+n+1}`. -/
theorem zag_mul_C1 (s : ℕ) : ∀ n, s + n + 1 < N →
    zag δ N s (n + 1 + 1) * C δ A N s n 1 = (-1 : K) ^ (n + 1) • E δ N (s + n + 1)
  | 0, hN => by
    have hH : H δ A N s 1 = X δ A N (s + 1) * X δ A N s := by simp [H]
    simp only [C, zag, Nat.add_zero, mul_one, gen_eq_E, hH]
    rw [mul_assoc, (crossings_cupcap hA hδ (i := s) (by omega)).2.2.2, mul_neg, ← mul_assoc,
      E_adj_down (by omega)]
    simp
  | n + 1, hN => by
    have hH : H δ A N (s + n + 1) 1 = X δ A N (s + n + 1 + 1) * X δ A N (s + n + 1) := by
      simp [H]
    simp only [C]
    rw [zag_succ, mul_assoc, ← mul_assoc (zag δ N s (n + 1 + 1)), zag_mul_C1 s n (by omega), hH,
      gen_eq_E, show s + (n + 1 + 1) = s + n + 1 + 1 by omega,
      show s + (n + 1) + 1 = s + n + 1 + 1 by omega, smul_mul_assoc, mul_smul_comm,
      (crossings_cupcap hA hδ (i := s + n + 1) (by omega)).2.2.2, mul_neg, ← mul_assoc,
      E_adj_down (by omega), pow_succ]
    simp [pow_succ]

end Passing


/-! ## The cable crossing passing cups and caps, at the level of the algebra -/

section Elements

open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap

variable {K : Type*} [Field K] {δ A : K}
variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)

theorem iota_shift (hι : ι ^ 2 = -1) (k c : ℕ) :
    ι ^ ((k + 1 + 1) * (c + 1)) * (-1 : K) ^ (c + 1) = ι ^ (k * (c + 1)) := by
  rw [show (k + 1 + 1) * (c + 1) = k * (c + 1) + 2 * (c + 1) by ring, pow_add, pow_mul ι 2, hι,
    mul_assoc, ← mul_pow]
  simp

theorem capEmb_C (M c : ℕ) (r : K) :
    capEmb δ (M + c + 1) (r • C δ A (M + c + 1) 0 M c) =
      (δ⁻¹ * r) • (C δ A (M + c + 1 + 1 + 1) 0 M c * E δ _ (M + c + 1 + 1)) := by
  rw [capEmb, map_smul, map_smul, incl_incl_eq_pl, pl_C 0 _ _ 0 c M (by omega), smul_mul_assoc,
    smul_smul, Nat.zero_add]
  congr 2
  exact (E_of_lt (by omega)).symm

theorem E_idx {N i j : ℕ} (h : i = j) : E δ N i = E δ N j := by subst h; rfl

theorem recast_E {N N' : ℕ} (h : N = N') (i : ℕ) : recast δ h (E δ N i) = E δ N' i := by
  subst h; rfl

include hA hδ hι in
/-- **A cup in the first slot passes under the braiding.** -/
theorem cup_first_el (hδ0 : δ ≠ 0) (M c : ℕ) :
    (ι ^ ((M + 1 + 1 + 1) * (c + 1)) • C δ A (M + 1 + 1 + c + 1) 0 (M + 1 + 1) c) *
        (tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ c) *
          (δ⁻¹ • zig δ (M + 1 + 1 + c + 1) (M + 1) (c + 2))) =
      recast δ (by omega) (tens δ (1 : TLFin K δ c) (P δ M (M + 1 + 1)) * recast δ (by omega)
        (capEmb δ (M + c + 1) (ι ^ ((M + 1) * (c + 1)) • C δ A (M + c + 1) 0 M c))) := by
  have hC : C δ A (M + 1 + 1 + c + 1) 0 (M + 1 + 1) c =
      C δ A (M + 1 + 1 + c + 1) 0 M c *
        (H δ A _ (M + 1) c * H δ A _ (M + 1 + 1) c) := by
    rw [C_hex_left 0 M c 1]; simp [C]
  have hL := HH_mul_zig (N := M + 1 + 1 + c + 1) hA hδ (M + 1) c (by omega)
  rw [cup_mul_zig, smul_mul_smul_comm, hC, mul_assoc, show c + 2 = c + 1 + 1 from rfl, hL,
    mul_smul_comm, smul_smul, tens_one_P_two, capEmb_C]
  simp only [gen_eq_E, map_smul, map_mul, recast_C, recast_E, smul_mul_smul_comm]
  rw [E_idx (show c + 1 + (M + 1) = M + c + 1 + 1 by omega),
    E_idx (show M + 1 + c + 1 = M + c + 1 + 1 by omega),
    ← mul_assoc (E δ (M + 1 + 1 + c + 1) (M + c + 1 + 1)),
    ← (C_comm_E (N := M + 1 + 1 + c + 1) (δ := δ) (A := A) 0 M c (j := M + c + 1 + 1)
      (by omega)).eq, mul_assoc (C δ A (M + 1 + 1 + c + 1) 0 M c), ← gen_eq_E, gen_sq (by omega),
    mul_smul_comm, smul_smul]
  congr 1
  rw [← iota_shift hι (M + 1) c]
  field_simp

theorem iota_shift' (hι : ι ^ 2 = -1) (k c : ℕ) :
    ι ^ ((c + 1) * (k + 1 + 1)) * (-1 : K) ^ (c + 1) = ι ^ ((c + 1) * k) := by
  rw [mul_comm (c + 1), mul_comm (c + 1), iota_shift hι]

include hA hδ hι in
/-- **A cap in the first slot passes under the braiding.** -/
theorem cap_first_el (hδ0 : δ ≠ 0) (M c : ℕ) :
    recast δ (by omega) (capEmb δ (M + c + 1) (ι ^ ((M + 1) * (c + 1)) • C δ A (M + c + 1) 0 M c)) *
        ((δ⁻¹ • zag δ (M + 1 + 1 + c + 1) (M + 1) (c + 2)) *
          tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ c)) =
      recast δ (by omega) (tens δ (1 : TLFin K δ c) (P δ M (M + 1 + 1))) *
        (ι ^ ((M + 1 + 1 + 1) * (c + 1)) • C δ A (M + 1 + 1 + c + 1) 0 (M + 1 + 1) c) := by
  have hC : C δ A (M + 1 + 1 + c + 1) 0 (M + 1 + 1) c =
      C δ A (M + 1 + 1 + c + 1) 0 M c *
        (H δ A _ (M + 1) c * H δ A _ (M + 1 + 1) c) := by
    rw [C_hex_left 0 M c 1]; simp [C]
  have hL := E_mul_HH (N := M + 1 + 1 + c + 1) hA hδ (M + 1) c (by omega)
  rw [zag_mul_cap, tens_one_P_two, capEmb_C, hC]
  simp only [gen_eq_E, map_smul, map_mul, recast_C, recast_E, smul_mul_smul_comm]
  rw [E_idx (show c + 1 + (M + 1) = M + 1 + c + 1 by omega),
    E_idx (show M + c + 1 + 1 = M + 1 + c + 1 by omega),
    ← mul_assoc (E δ (M + 1 + 1 + c + 1) (M + 1 + c + 1)),
    ← (C_comm_E (N := M + 1 + 1 + c + 1) (δ := δ) (A := A) 0 M c (j := M + 1 + c + 1)
      (by omega)).eq]
  simp only [mul_assoc, hL]
  rw [show c + 2 = c + 1 + 1 from rfl,
    ← gen_eq_E, show M + 1 + c + 1 = M + 1 + (c + 1) by omega, gen_mul_zag (by omega),
    mul_smul_comm, mul_smul_comm, smul_smul, smul_smul]
  congr 1
  rw [← iota_shift hι (M + 1) c]
  field_simp

include hA hδ hι in
/-- **A cup in the second slot passes under the braiding.** -/
theorem cup_second_el (hδ0 : δ ≠ 0) (a M : ℕ) :
    (ι ^ ((a + 1) * (M + 1 + 1 + 1)) • C δ A (a + (M + 1 + 1) + 1) 0 a (M + 1 + 1)) *
        tens δ (1 : TLFin K δ a) (P δ M (M + 1 + 1)) =
      recast δ (by omega) (tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ a) *
          (δ⁻¹ • zig δ (M + 1 + 1 + a + 1) (M + 1) (a + 2))) *
        recast δ (by omega)
          (capEmb δ (a + M + 1) (ι ^ ((a + 1) * (M + 1)) • C δ A (a + M + 1) 0 a M)) := by
  have hC : C δ A (a + (M + 1 + 1) + 1) 0 a (M + 1 + 1) =
      C δ A (a + (M + 1 + 1) + 1) (M + 1) a 1 * C δ A (a + (M + 1 + 1) + 1) 0 a M := by
    rw [C_hex_right 0 M 1 a, Nat.zero_add]
  have hL := C1_mul_E (N := a + (M + 1 + 1) + 1) hA hδ (M + 1) a (by omega)
  rw [cup_mul_zig, tens_one_P_two, capEmb_C, hC]
  simp only [gen_eq_E, map_smul, map_mul, recast_C, recast_E, smul_mul_smul_comm, recast_zig]
  rw [E_idx (show a + 1 + (M + 1) = M + 1 + a + 1 by omega),
    E_idx (show a + M + 1 + 1 = M + 1 + a + 1 by omega),
    mul_assoc (C δ A _ (M + 1) a 1),
    (C_comm_E (N := a + (M + 1 + 1) + 1) (δ := δ) (A := A) 0 a M (j := M + 1 + a + 1)
      (by omega)).eq, ← mul_assoc, hL, show a + 2 = a + 1 + 1 from rfl,
    E_idx (show M + 1 + a + 1 = M + 1 + (a + 1) by omega), ← gen_eq_E]
  simp only [← mul_assoc]
  rw [zig_mul_gen (by omega), smul_mul_assoc, smul_mul_assoc, smul_smul, smul_smul]
  congr 1
  rw [← iota_shift' hι (M + 1) a]
  field_simp

include hA hδ hι in
/-- **A cap in the second slot passes under the braiding.** -/
theorem cap_second_el (hδ0 : δ ≠ 0) (a M : ℕ) :
    recast δ (by omega)
        (capEmb δ (a + M + 1) (ι ^ ((a + 1) * (M + 1)) • C δ A (a + M + 1) 0 a M)) *
        tens δ (1 : TLFin K δ a) (P δ M (M + 1 + 1)) =
      recast δ (by omega) ((δ⁻¹ • zag δ (M + 1 + 1 + a + 1) (M + 1) (a + 2)) *
          tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ a)) *
        (ι ^ ((a + 1) * (M + 1 + 1 + 1)) • C δ A (a + (M + 1 + 1) + 1) 0 a (M + 1 + 1)) := by
  have hC : C δ A (a + (M + 1 + 1) + 1) 0 a (M + 1 + 1) =
      C δ A (a + (M + 1 + 1) + 1) (M + 1) a 1 * C δ A (a + (M + 1 + 1) + 1) 0 a M := by
    rw [C_hex_right 0 M 1 a, Nat.zero_add]
  have hL := zag_mul_C1 (N := a + (M + 1 + 1) + 1) hA hδ (M + 1) a (by omega)
  rw [zag_mul_cap, tens_one_P_two, capEmb_C, hC]
  simp only [gen_eq_E, map_smul, map_mul, recast_C, recast_E, smul_mul_smul_comm, recast_zag]
  rw [E_idx (show a + 1 + (M + 1) = M + 1 + a + 1 by omega),
    E_idx (show a + M + 1 + 1 = M + 1 + a + 1 by omega),
    ← mul_assoc (zag δ _ (M + 1) (a + 2)), show a + 2 = a + 1 + 1 from rfl, hL,
    mul_assoc (C δ A _ 0 a M), ← gen_eq_E, gen_sq (by omega), mul_smul_comm, gen_eq_E,
    smul_smul, smul_mul_assoc, ← (C_comm_E (N := a + (M + 1 + 1) + 1) (δ := δ) (A := A) 0 a M
      (j := M + 1 + a + 1) (by omega)).eq, smul_smul]
  congr 1
  rw [← iota_shift' hι (M + 1) a]
  field_simp

end Elements

/-! ## The braiding on the glued category -/

section Glued

open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular

variable {K : Type*} [Field K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

variable (T) in
/-- The scaled cable crossing `ι^{(n+1)(m+1)} · σ_{n,m}` on the quotient. -/
noncomputable def brQ (A ι : K) (n m : ℕ) : Q T (n + m + 1) :=
  ((ι ^ ((n + 1) * (m + 1)) • C δ A (n + m + 1) 0 n m : TLFin K δ (n + m + 1)) : Q T (n + m + 1))

theorem mem_top' {N b : ℕ} (h : b = N) (φ : Q T N) : φ ∈ HomSp T N N b := by
  subst h; exact mem_top _ φ

theorem recastQ_mem {N N' a b : ℕ} (h : N = N') {φ : Q T N} (hφ : φ ∈ HomSp T N a b) :
    recastQ T h φ ∈ HomSp T N' a b := by
  subst h; exact hφ

theorem gl_level {N : ℕ} (N' : ℕ) {a b : ℕ} (h : N = N') (ha : a ≤ N) (pa : a % 2 = N % 2)
    (hb : b ≤ N) (pb : b % 2 = N % 2) (φ : Q T N) (hφ : φ ∈ HomSp T N a b) :
    gl T hε N ha pa hb pb φ hφ =
      gl T hε N' (by omega) (by omega) (by omega) (by omega) (recastQ T h φ) (recastQ_mem h hφ) := by
  subst h; rfl

variable (hε) in
/-- **The braiding on the glued category**: the scaled cable crossing
`ι^{(a+1)(b+1)} σ_{a,b} : [a] ⊗ [b] ⟶ [b] ⊗ [a]`. -/
noncomputable def βG (A ι : K) (X Y : GObj T hε) : tensObj X Y ⟶ tensObj Y X :=
  gl T hε (X.a + Y.a + 1) (a := X.a + Y.a + 1) (b := Y.a + X.a + 1) le_rfl rfl (by omega)
    (by omega) (brQ T A ι X.a Y.a) (mem_top' (by omega) _)

variable {A : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)

include hA hδ hι in
theorem nat1_cup (M c : ℕ) :
    tensHom (gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega) le_rfl rfl
      (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _)) (𝟙 (GObj.mk c)) ≫
        βG hε A ι (GObj.mk (M + 1 + 1)) (GObj.mk c) =
      βG hε A ι (GObj.mk M) (GObj.mk c) ≫
        tensHom (𝟙 (GObj.mk c)) (gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega)
          (by omega) le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _)) := by
  rw [← gl_id c, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_lift (M + c + 1), gl_level (c + (M + 1 + 1) + 1) (show M + c + 1 + 1 + 1 = _ by omega),
    gl_comp, gl_comp, gl_level (M + 1 + 1 + c + 1) (show c + (M + 1 + 1) + 1 = _ by omega)]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_cup T hε rfl, tensLvl_base T _ (PQ_mem_up (hε := hε) M _), PQ, tensQ_one_coe, brQ,
    brQ, capQ_coe, recastQ_coe]
  simp only [← RingCon.coe_mul, recastQ_coe]
  exact congrArg _ (cup_first_el hA hδ hι (left_ne_zero_of_mul_eq_one hε) M c)

theorem brQ_eq (A ι : K) (n m : ℕ) : brQ T A ι n m = ι ^ ((n + 1) * (m + 1)) • crossQ A T n m := by
  rw [brQ, coe_smul']; rfl

include hA hδ hι in
theorem nat1_cap (M c : ℕ) :
    tensHom (gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl (by omega) (by omega)
      (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _)) (𝟙 (GObj.mk c)) ≫
        βG hε A ι (GObj.mk M) (GObj.mk c) =
      βG hε A ι (GObj.mk (M + 1 + 1)) (GObj.mk c) ≫
        tensHom (𝟙 (GObj.mk c)) (gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl
          (by omega) (by omega) (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _)) := by
  rw [← gl_id c, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_lift (M + c + 1), gl_level (M + 1 + 1 + c + 1) (show M + c + 1 + 1 + 1 = _ by omega),
    gl_level (M + 1 + 1 + c + 1) (show c + (M + 1 + 1) + 1 = _ by omega), gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_cap T hε rfl, tensLvl_base T _ (PQ_mem_down (hε := hε) M _), PQ, tensQ_one_coe, brQ,
    brQ, capQ_coe, recastQ_coe, recastQ_coe]
  simp only [← RingCon.coe_mul]
  exact congrArg _ (cap_first_el hA hδ hι (left_ne_zero_of_mul_eq_one hε) M c)

include hA hδ hι in
theorem nat2_cup (a M : ℕ) :
    tensHom (𝟙 (GObj.mk a)) (gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega) (by omega)
      le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _)) ≫
        βG hε A ι (GObj.mk a) (GObj.mk (M + 1 + 1)) =
      βG hε A ι (GObj.mk a) (GObj.mk M) ≫
        tensHom (gl T hε (M + 1 + 1) (a := M) (b := M + 1 + 1) (by omega)
          (by omega) le_rfl rfl (PQ T M (M + 1 + 1)) (PQ_mem_up (hε := hε) M _)) (𝟙 (GObj.mk a)) := by
  rw [← gl_id a, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_lift (a + M + 1), gl_level (a + (M + 1 + 1) + 1) (show a + M + 1 + 1 + 1 = _ by omega),
    gl_level (a + (M + 1 + 1) + 1) (show M + 1 + 1 + a + 1 = _ by omega), gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_cup T hε rfl, tensLvl_base T _ (PQ_mem_up (hε := hε) M _), PQ, tensQ_one_coe, brQ,
    brQ, capQ_coe, recastQ_coe, recastQ_coe]
  simp only [← RingCon.coe_mul]
  exact congrArg _ (cup_second_el hA hδ hι (left_ne_zero_of_mul_eq_one hε) a M)

include hA hδ hι in
theorem nat2_cap (a M : ℕ) :
    tensHom (𝟙 (GObj.mk a)) (gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl (by omega)
      (by omega) (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _)) ≫
        βG hε A ι (GObj.mk a) (GObj.mk M) =
      βG hε A ι (GObj.mk a) (GObj.mk (M + 1 + 1)) ≫
        tensHom (gl T hε (M + 1 + 1) (a := M + 1 + 1) (b := M) le_rfl rfl (by omega) (by omega)
          (PQ T M (M + 1 + 1)) (PQ_mem_down (hε := hε) M _)) (𝟙 (GObj.mk a)) := by
  rw [← gl_id a, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_lift (a + M + 1), gl_level (a + (M + 1 + 1) + 1) (show a + M + 1 + 1 + 1 = _ by omega),
    gl_level (a + (M + 1 + 1) + 1) (show M + 1 + 1 + a + 1 = _ by omega), gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_cap T hε rfl, tensLvl_base T _ (PQ_mem_down (hε := hε) M _), PQ, tensQ_one_coe, brQ,
    brQ, capQ_coe, recastQ_coe, recastQ_coe]
  simp only [← RingCon.coe_mul]
  exact congrArg _ (cap_second_el hA hδ hι (left_ne_zero_of_mul_eq_one hε) a M)

include hA hδ in
theorem nat1_base (N c : ℕ) (φ : Q T N) :
    tensHom (gl T hε N le_rfl rfl le_rfl rfl φ (mem_top N φ)) (𝟙 (GObj.mk c)) ≫
        βG hε A ι (GObj.mk N) (GObj.mk c) =
      βG hε A ι (GObj.mk N) (GObj.mk c) ≫
        tensHom (𝟙 (GObj.mk c)) (gl T hε N le_rfl rfl le_rfl rfl φ (mem_top N φ)) := by
  rw [← gl_id c, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_level (N + c + 1) (show c + N + 1 = _ by omega), gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_base T _ (one_mem_HomSp T c), tensLvl_base T _ (mem_top N φ), brQ_eq, smul_mul_assoc,
    mul_smul_comm, crossQ_mul_tensQ hA hδ]

include hA hδ in
theorem nat2_base (a N : ℕ) (ψ : Q T N) :
    tensHom (𝟙 (GObj.mk a)) (gl T hε N le_rfl rfl le_rfl rfl ψ (mem_top N ψ)) ≫
        βG hε A ι (GObj.mk a) (GObj.mk N) =
      βG hε A ι (GObj.mk a) (GObj.mk N) ≫
        tensHom (gl T hε N le_rfl rfl le_rfl rfl ψ (mem_top N ψ)) (𝟙 (GObj.mk a)) := by
  rw [← gl_id a, tensHom_gl, tensHom_gl]
  unfold βG
  rw [gl_level (a + N + 1) (show N + a + 1 = _ by omega), gl_comp, gl_comp]
  refine gl_congr _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_base T _ (mem_top N ψ), tensLvl_base T _ (one_mem_HomSp T a), brQ_eq, smul_mul_assoc,
    mul_smul_comm, crossQ_mul_tensQ hA hδ]


include hA hδ hι in
/-- **Naturality of the braiding in the first slot**, for every glued morphism. -/
theorem βG_nat1 {X X' : GObj T hε} (f : X ⟶ X') (Y : GObj T hε) :
    tensHom f (𝟙 Y) ≫ βG hε A ι X' Y = βG hε A ι X Y ≫ tensHom (𝟙 Y) f := by
  revert Y
  refine glued_induction (P := fun {X X'} (f : X ⟶ X') => ∀ Y : GObj T hε,
      tensHom f (𝟙 Y) ≫ βG hε A ι X' Y = βG hε A ι X Y ≫ tensHom (𝟙 Y) f)
    (fun X Y => by rw [tensHom_id, tensHom_id, Category.id_comp, Category.comp_id])
    (fun Y => by rw [tensHom_zero_left, tensHom_zero_right, Limits.zero_comp, Limits.comp_zero])
    (fun {X Y Z} {f g} h1 h2 W => by
      rw [← Category.comp_id (𝟙 W), tensHom_comp, tensHom_comp, Category.assoc, h2,
        ← Category.assoc, h1, Category.assoc])
    (fun M ⟨c⟩ => nat1_cup hA hδ hι M c) (fun M ⟨c⟩ => nat1_cap hA hδ hι M c)
    (fun N φ ⟨c⟩ => nat1_base hA hδ N c φ) f

include hA hδ hι in
/-- **Naturality of the braiding in the second slot**, for every glued morphism. -/
theorem βG_nat2 (X : GObj T hε) {Y Y' : GObj T hε} (g : Y ⟶ Y') :
    tensHom (𝟙 X) g ≫ βG hε A ι X Y' = βG hε A ι X Y ≫ tensHom g (𝟙 X) := by
  revert X
  refine glued_induction (P := fun {Y Y'} (g : Y ⟶ Y') => ∀ X : GObj T hε,
      tensHom (𝟙 X) g ≫ βG hε A ι X Y' = βG hε A ι X Y ≫ tensHom g (𝟙 X))
    (fun Y X => by rw [tensHom_id, tensHom_id, Category.id_comp, Category.comp_id])
    (fun X => by rw [tensHom_zero_left, tensHom_zero_right, Limits.zero_comp, Limits.comp_zero])
    (fun {X Y Z} {f g} h1 h2 W => by
      rw [← Category.comp_id (𝟙 W), tensHom_comp, tensHom_comp, Category.assoc, h2,
        ← Category.assoc, h1, Category.assoc])
    (fun M ⟨a⟩ => nat2_cup hA hδ hι a M) (fun M ⟨a⟩ => nat2_cap hA hδ hι a M)
    (fun N ψ ⟨a⟩ => nat2_base hA hδ a N ψ) g

include hA hδ hι in
/-- **Naturality of the braiding** in both slots. -/
theorem βG_nat {X X' Y Y' : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y') :
    tensHom f g ≫ βG hε A ι X' Y' = βG hε A ι X Y ≫ tensHom g f := by
  have e1 : tensHom f g = tensHom f (𝟙 Y) ≫ tensHom (𝟙 X') g := by
    rw [← tensHom_comp, Category.id_comp, Category.comp_id]
  have e2 : tensHom g f = tensHom (𝟙 Y) f ≫ tensHom g (𝟙 X') := by
    rw [← tensHom_comp, Category.id_comp, Category.comp_id]
  rw [e1, e2, Category.assoc, βG_nat2 hA hδ hι, ← Category.assoc, βG_nat1 hA hδ hι,
    Category.assoc]
end Glued

end QOU.HeckeTemperleyLieb.TLGluedBraided
