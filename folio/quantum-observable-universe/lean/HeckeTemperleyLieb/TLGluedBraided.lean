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

Main results:
* `βG`, `βGi`: the braiding on `GObj` and its inverse.
* `βG_nat`: naturality in both slots for every glued morphism, by generator
  induction (`TLGluedAssoc.glued_induction`).
* `hexF`, `hexR`: the two hexagons on `GObj`.
* `braidedCategory`: Mathlib `BraidedCategory` on the idempotent completion
  `TLGluedMonoidal.TLMonObj`.

-- Ref: [kauffman1987] https://doi.org/10.1016/0040-9383(87)90009-7
-- Ref: [turaev1994] https://doi.org/10.1515/9783110435221
-- Ref: [leitner2026] Ch. braids-and-knots (glued Temperley–Lieb category)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCableBraiding QOU.HeckeTemperleyLieb.TLZigzag

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

/-! ## A cable passing a cup or a cap picks up a sign -/

section Passing

variable {K : Type*} [CommRing K] {δ A : K} {N : ℕ}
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
      (first | linear_combination (-(A ^ 2 + Ring.inverse A ^ 2)) * e | linear_combination (-1 : K) * e)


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

variable {K : Type*} [CommRing K] {δ A : K}
variable (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) {ι : K} (hι : ι ^ 2 = -1)

theorem iota_shift (hι : ι ^ 2 = -1) (k c : ℕ) :
    ι ^ ((k + 1 + 1) * (c + 1)) * (-1 : K) ^ (c + 1) = ι ^ (k * (c + 1)) := by
  rw [show (k + 1 + 1) * (c + 1) = k * (c + 1) + 2 * (c + 1) by ring, pow_add, pow_mul ι 2, hι,
    mul_assoc, ← mul_pow]
  simp

theorem capEmb_C (M c : ℕ) (r : K) :
    capEmb δ (M + c + 1) (r • C δ A (M + c + 1) 0 M c) =
      (Ring.inverse δ * r) • (C δ A (M + c + 1 + 1 + 1) 0 M c * E δ _ (M + c + 1 + 1)) := by
  rw [capEmb, map_smul, map_smul, incl_incl_eq_pl, pl_C 0 _ _ 0 c M (by omega), smul_mul_assoc,
    smul_smul, Nat.zero_add]
  congr 2
  exact (E_of_lt (by omega)).symm

theorem E_idx {N i j : ℕ} (h : i = j) : E δ N i = E δ N j := by subst h; rfl

theorem recast_E {N N' : ℕ} (h : N = N') (i : ℕ) : recast δ h (E δ N i) = E δ N' i := by
  subst h; rfl

include hA hδ hι in
/-- **A cup in the first slot passes under the braiding.** -/
theorem cup_first_el (M c : ℕ) :
    (ι ^ ((M + 1 + 1 + 1) * (c + 1)) • C δ A (M + 1 + 1 + c + 1) 0 (M + 1 + 1) c) *
        (tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ c) *
          (Ring.inverse δ • zig δ (M + 1 + 1 + c + 1) (M + 1) (c + 2))) =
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
  linear_combination (-(ι ^ ((M + 1 + 1 + 1) * (c + 1)) * (-1 : K) ^ (c + 1))) * inverse_mul_inverse_mul_self δ

theorem iota_shift' (hι : ι ^ 2 = -1) (k c : ℕ) :
    ι ^ ((c + 1) * (k + 1 + 1)) * (-1 : K) ^ (c + 1) = ι ^ ((c + 1) * k) := by
  rw [mul_comm (c + 1), mul_comm (c + 1), iota_shift hι]

include hA hδ hι in
/-- **A cap in the first slot passes under the braiding.** -/
theorem cap_first_el (M c : ℕ) :
    recast δ (by omega) (capEmb δ (M + c + 1) (ι ^ ((M + 1) * (c + 1)) • C δ A (M + c + 1) 0 M c)) *
        ((Ring.inverse δ • zag δ (M + 1 + 1 + c + 1) (M + 1) (c + 2)) *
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
  linear_combination (ι ^ ((M + 1 + 1 + 1) * (c + 1)) * (-1 : K) ^ (c + 1)) * inverse_mul_inverse_mul_self δ

include hA hδ hι in
/-- **A cup in the second slot passes under the braiding.** -/
theorem cup_second_el (a M : ℕ) :
    (ι ^ ((a + 1) * (M + 1 + 1 + 1)) • C δ A (a + (M + 1 + 1) + 1) 0 a (M + 1 + 1)) *
        tens δ (1 : TLFin K δ a) (P δ M (M + 1 + 1)) =
      recast δ (by omega) (tens δ (P δ M (M + 1 + 1)) (1 : TLFin K δ a) *
          (Ring.inverse δ • zig δ (M + 1 + 1 + a + 1) (M + 1) (a + 2))) *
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
  linear_combination (-(ι ^ ((a + 1) * (M + 1 + 1 + 1)) * (-1 : K) ^ (a + 1))) * inverse_mul_inverse_mul_self δ

include hA hδ hι in
/-- **A cap in the second slot passes under the braiding.** -/
theorem cap_second_el (a M : ℕ) :
    recast δ (by omega)
        (capEmb δ (a + M + 1) (ι ^ ((a + 1) * (M + 1)) • C δ A (a + M + 1) 0 a M)) *
        tens δ (1 : TLFin K δ a) (P δ M (M + 1 + 1)) =
      recast δ (by omega) ((Ring.inverse δ • zag δ (M + 1 + 1 + a + 1) (M + 1) (a + 2)) *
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
  linear_combination (ι ^ ((a + 1) * (M + 1 + 1 + 1)) * (-1 : K) ^ (a + 1)) * inverse_mul_inverse_mul_self δ

end Elements

/-! ## The braiding on the glued category -/

section Glued

open QOU.HeckeTemperleyLieb.TLRectHom QOU.HeckeTemperleyLieb.TLQuotientTensor
open QOU.HeckeTemperleyLieb.TLQuotientBraiding QOU.HeckeTemperleyLieb.TLGluedAssoc
open QOU.HeckeTemperleyLieb.TLSlideIso QOU.HeckeTemperleyLieb.TLCupCap
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLNegligible QOU.HeckeTemperleyLieb.TLQuotientModular

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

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
  exact congrArg _ (cup_first_el hA hδ hι M c)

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
  exact congrArg _ (cap_first_el hA hδ hι M c)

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
  exact congrArg _ (cup_second_el hA hδ hι a M)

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
  exact congrArg _ (cap_second_el hA hδ hι a M)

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

/-! ### Hexagons -/

theorem eqToHom_gl {X Y : GObj T hε} (h : X = Y) :
    eqToHom h = gl T hε Y.a (a := X.a) (b := Y.a) (congrArg GObj.a h).le
      (congrArg (· % 2) (congrArg GObj.a h)) le_rfl rfl 1
      (by rw [congrArg GObj.a h]; exact mem_top _ 1) := by
  subst h
  rw [eqToHom_refl]
  exact (gl_id X.a).symm

theorem tensLvl_base' {n a a' b b' m : ℕ} (h : a = n) (h' : a' = n) (φ : Q T n) {ψ : Q T m}
    (hψ : ψ ∈ HomSp T m b b') : tensLvl T a b a' b' φ ψ = tensQ T φ ψ := by
  subst h h'
  exact tensLvl_base T φ hψ

theorem hexF_el (a b c : ℕ) (h : a + (b + c + 1) + 1 = b + (a + c + 1) + 1)
    (h' : a + b + 1 + c + 1 = b + (a + c + 1) + 1) :
    recast δ h (ι ^ ((a + 1) * (b + c + 1 + 1)) • C δ A (a + (b + c + 1) + 1) 0 a (b + c + 1)) =
      tens δ (1 : TLFin K δ b) (ι ^ ((a + 1) * (c + 1)) • C δ A (a + c + 1) 0 a c) *
        recast δ h' (tens δ (ι ^ ((a + 1) * (b + 1)) • C δ A (a + b + 1) 0 a b)
          (1 : TLFin K δ c)) := by
  rw [tens_one_left, tens_one_right]
  simp only [map_smul]
  rw [pl_C _ _ _ _ _ _ (by omega), pl_C _ _ _ _ _ _ (by omega), recast_C, recast_C,
    smul_mul_smul_comm, C_hex_right 0 b c a, ← pow_add]
  congr 1
  · congr 1; ring
  · simp

theorem recastQ_one {N N' : ℕ} (h : N = N') : recastQ T h (1 : Q T N) = 1 := by
  subst h; rfl

theorem recastQ_trans {N N' N'' : ℕ} (h : N = N') (h' : N' = N'') (φ : Q T N) :
    recastQ T h' (recastQ T h φ) = recastQ T (h.trans h') φ := by
  subst h h'; rfl

theorem gl_comp' {N N' : ℕ} (h : N = N') {a b c : ℕ} (ha : a ≤ N) (pa : a % 2 = N % 2)
    (hb : b ≤ N) (pb : b % 2 = N % 2) (hb' : b ≤ N') (pb' : b % 2 = N' % 2) (hc : c ≤ N')
    (pc : c % 2 = N' % 2) (φ : Q T N) (hφ : φ ∈ HomSp T N a b) (ψ : Q T N')
    (hψ : ψ ∈ HomSp T N' b c) :
    gl T hε N ha pa hb pb φ hφ ≫ gl T hε N' hb' pb' hc pc ψ hψ =
      gl T hε N' (by omega) (by omega) hc pc (ψ * recastQ T h φ)
        (comp_mem T hε (recastQ_mem h hφ) hψ) := by
  subst h
  exact gl_comp N _ _ _ _ _ _ φ hφ ψ hψ

/-- **The first hexagon** on the glued category. -/
theorem hexF (X Y Z : GObj T hε) :
    eqToHom (tensObj_assoc X Y Z) ≫ βG hε A ι X (tensObj Y Z) ≫ eqToHom (tensObj_assoc Y Z X) =
      tensHom (βG hε A ι X Y) (𝟙 Z) ≫ eqToHom (tensObj_assoc Y X Z) ≫
        tensHom (𝟙 Y) (βG hε A ι X Z) := by
  obtain ⟨a⟩ := X
  obtain ⟨b⟩ := Y
  obtain ⟨c⟩ := Z
  rw [← gl_id c, ← gl_id b]
  unfold βG
  rw [tensHom_gl, tensHom_gl, eqToHom_gl, eqToHom_gl, eqToHom_gl]
  rw [gl_comp' (T := T) (hε := hε) (h := ?h1), gl_comp' (T := T) (hε := hε) (h := ?h2),
    gl_comp' (T := T) (hε := hε) (h := ?h3), gl_comp' (T := T) (hε := hε) (h := ?h4),
    gl_level (T := T) (hε := hε) (b + (a + c + 1) + 1) (h := ?h5)]
  rotate_left
  all_goals try (first | rfl | (dsimp only [tensObj]; omega))
  refine gl_congr (T := T) (hε := hε) _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_base' rfl (by omega) _ (one_mem_HomSp T c),
    tensLvl_base T (1 : Q T b) (mem_top' (by omega) _)]
  simp only [recastQ_one, one_mul, mul_one, recastQ_trans]
  rw [brQ, brQ, brQ, tensQ_one_coe, ← RingCon.coe_one, tensQ_coe, recastQ_coe, recastQ_coe,
    ← RingCon.coe_mul]
  exact congrArg _ (hexF_el a b c _ _)

theorem hexR_el (a b c : ℕ) (h : a + b + 1 + c + 1 = a + c + 1 + b + 1)
    (h' : a + (b + c + 1) + 1 = a + c + 1 + b + 1) :
    recast δ h (ι ^ ((a + b + 1 + 1) * (c + 1)) • C δ A (a + b + 1 + c + 1) 0 (a + b + 1) c) =
      tens δ (ι ^ ((a + 1) * (c + 1)) • C δ A (a + c + 1) 0 a c) (1 : TLFin K δ b) *
        recast δ h' (tens δ (1 : TLFin K δ a)
          (ι ^ ((b + 1) * (c + 1)) • C δ A (b + c + 1) 0 b c)) := by
  rw [tens_one_left, tens_one_right]
  simp only [map_smul]
  rw [pl_C _ _ _ _ _ _ (by omega), pl_C _ _ _ _ _ _ (by omega), recast_C, recast_C,
    smul_mul_smul_comm, C_hex_left 0 a c b, ← pow_add]
  congr 1
  · congr 1; ring
  · simp

/-- **The second hexagon** on the glued category. -/
theorem hexR (X Y Z : GObj T hε) :
    eqToHom (tensObj_assoc X Y Z).symm ≫ βG hε A ι (tensObj X Y) Z ≫
        eqToHom (tensObj_assoc Z X Y).symm =
      tensHom (𝟙 X) (βG hε A ι Y Z) ≫ eqToHom (tensObj_assoc X Z Y).symm ≫
        tensHom (βG hε A ι X Z) (𝟙 Y) := by
  obtain ⟨a⟩ := X
  obtain ⟨b⟩ := Y
  obtain ⟨c⟩ := Z
  rw [← gl_id a, ← gl_id b]
  unfold βG
  rw [tensHom_gl, tensHom_gl, eqToHom_gl, eqToHom_gl, eqToHom_gl]
  rw [gl_comp' (T := T) (hε := hε) (h := ?h1), gl_comp' (T := T) (hε := hε) (h := ?h2),
    gl_comp' (T := T) (hε := hε) (h := ?h3), gl_comp' (T := T) (hε := hε) (h := ?h4),
    gl_level (T := T) (hε := hε) (a + c + 1 + b + 1) (h := ?h5)]
  rotate_left
  all_goals try (first | rfl | (dsimp only [tensObj]; omega))
  refine gl_congr (T := T) (hε := hε) _ _ _ _ _ _ _ ?_
  dsimp only
  rw [tensLvl_base' rfl (by omega) _ (one_mem_HomSp T b),
    tensLvl_base T (1 : Q T a) (mem_top' (by omega) _)]
  simp only [recastQ_one, one_mul, mul_one, recastQ_trans]
  rw [brQ, brQ, brQ, tensQ_one_coe, ← RingCon.coe_one, tensQ_coe, recastQ_coe, recastQ_coe,
    ← RingCon.coe_mul]
  exact congrArg _ (hexR_el a b c _ _)

/-! ### The inverse braiding -/

theorem mem_top2 {N a b : ℕ} (ha : a = N) (hb : b = N) (φ : Q T N) : φ ∈ HomSp T N a b := by
  subst ha hb; exact mem_top _ φ

variable (hε) in
/-- The inverse braiding `ι^{-(a+1)(b+1)} σ_{a,b}⁻¹ : [b] ⊗ [a] ⟶ [a] ⊗ [b]`; since `ι² = -1`,
`ι⁻¹ = -ι`. -/
noncomputable def βGi (A ι : K) (X Y : GObj T hε) : tensObj Y X ⟶ tensObj X Y :=
  gl T hε (X.a + Y.a + 1) (a := Y.a + X.a + 1) (b := X.a + Y.a + 1) (by omega) (by omega) le_rfl
    rfl ((-ι) ^ ((X.a + 1) * (Y.a + 1)) • crossInvQ A T X.a Y.a)
    (mem_top2 (by omega) rfl _)

theorem iota_pow_mul_neg_pow (hι : ι ^ 2 = -1) (k : ℕ) : ι ^ k * (-ι) ^ k = 1 := by
  rw [← mul_pow, mul_neg, ← sq, hι, neg_neg, one_pow]

include hA hδ hι in
theorem βG_βGi (X Y : GObj T hε) : βG hε A ι X Y ≫ βGi hε A ι X Y = 𝟙 (tensObj X Y) := by
  obtain ⟨a⟩ := X
  obtain ⟨b⟩ := Y
  unfold βG βGi
  rw [gl_comp]
  refine (gl_congr _ _ _ _ _ _ (mem_top _ 1) ?_).trans (gl_id _)
  rw [brQ_eq, smul_mul_smul_comm, inv_mul_crossQ hA hδ, mul_comm,
    iota_pow_mul_neg_pow hι, one_smul]

include hA hδ hι in
theorem βGi_βG (X Y : GObj T hε) : βGi hε A ι X Y ≫ βG hε A ι X Y = 𝟙 (tensObj Y X) := by
  unfold βG βGi
  rw [gl_comp, gl_level (Y.a + X.a + 1) (by omega)]
  refine (gl_congr _ _ _ _ _ _ (mem_top _ 1) ?_).trans (gl_id _)
  rw [brQ_eq, smul_mul_smul_comm, crossQ_mul_inv hA hδ,
    iota_pow_mul_neg_pow hι, one_smul, recastQ_one]

include hA hδ hι in
theorem βGi_nat {X X' Y Y' : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y') :
    tensHom g f ≫ βGi hε A ι X' Y' = βGi hε A ι X Y ≫ tensHom f g := by
  have h := βG_nat hA hδ hι f g
  calc tensHom g f ≫ βGi hε A ι X' Y'
      = βGi hε A ι X Y ≫ (βG hε A ι X Y ≫ tensHom g f) ≫ βGi hε A ι X' Y' := by
        simp only [Category.assoc]
        rw [← Category.assoc (βGi hε A ι X Y), βGi_βG hA hδ hι, Category.id_comp]
    _ = βGi hε A ι X Y ≫ tensHom f g := by
        rw [← h, Category.assoc, βG_βGi hA hδ hι, Category.comp_id]

/-! ### Hexagons with idempotent corners -/

include hA hδ hι in
theorem βG_nat_assoc {X X' Y Y' W : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y')
    (k : tensObj Y' X' ⟶ W) :
    βG hε A ι X Y ≫ tensHom g f ≫ k = tensHom f g ≫ βG hε A ι X' Y' ≫ k := by
  rw [← Category.assoc, ← βG_nat hA hδ hι, Category.assoc]

theorem assoc_nat_assoc {X Y Z X' Y' Z' W : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z')
    (k : tensObj X' (tensObj Y' Z') ⟶ W) :
    eqToHom (tensObj_assoc X Y Z) ≫ tensHom f (tensHom g h) ≫ k =
      tensHom (tensHom f g) h ≫ eqToHom (tensObj_assoc X' Y' Z') ≫ k := by
  rw [← Category.assoc, ← assoc_nat f g h, Category.assoc]

theorem assoc_nat_symm {X Y Z X' Y' Z' : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z') :
    tensHom f (tensHom g h) ≫ eqToHom (tensObj_assoc X' Y' Z').symm =
      eqToHom (tensObj_assoc X Y Z).symm ≫ tensHom (tensHom f g) h := by
  have e := assoc_nat f g h
  calc tensHom f (tensHom g h) ≫ eqToHom (tensObj_assoc X' Y' Z').symm
      = eqToHom (tensObj_assoc X Y Z).symm ≫ (eqToHom (tensObj_assoc X Y Z) ≫
          tensHom f (tensHom g h)) ≫ eqToHom (tensObj_assoc X' Y' Z').symm := by
        simp only [Category.assoc, eqToHom_trans_assoc, eqToHom_refl, Category.id_comp]
    _ = eqToHom (tensObj_assoc X Y Z).symm ≫ tensHom (tensHom f g) h := by
        rw [← e]
        simp only [Category.assoc, eqToHom_trans, eqToHom_refl, Category.comp_id]

theorem assoc_nat_symm_assoc {X Y Z X' Y' Z' W : GObj T hε} (f : X ⟶ X') (g : Y ⟶ Y')
    (h : Z ⟶ Z') (k : tensObj (tensObj X' Y') Z' ⟶ W) :
    eqToHom (tensObj_assoc X Y Z).symm ≫ tensHom (tensHom f g) h ≫ k =
      tensHom f (tensHom g h) ≫ eqToHom (tensObj_assoc X' Y' Z').symm ≫ k := by
  rw [← Category.assoc, ← assoc_nat_symm f g h, Category.assoc]

theorem idem_assoc {X W : GObj T hε} {e : X ⟶ X} (he : e ≫ e = e) (k : X ⟶ W) :
    e ≫ e ≫ k = e ≫ k := by
  rw [← Category.assoc, he]

include hA hδ hι in
theorem hexF_corner {X Y Z : GObj T hε} (p : X ⟶ X) (q : Y ⟶ Y) (r : Z ⟶ Z) (hp : p ≫ p = p)
    (hq : q ≫ q = q) (hr : r ≫ r = r) :
    (tensHom (tensHom p q) r ≫ eqToHom (tensObj_assoc X Y Z)) ≫
        (tensHom p (tensHom q r) ≫ βG hε A ι X (tensObj Y Z)) ≫
          (tensHom (tensHom q r) p ≫ eqToHom (tensObj_assoc Y Z X)) =
      tensHom (tensHom p q ≫ βG hε A ι X Y) r ≫
        (tensHom (tensHom q p) r ≫ eqToHom (tensObj_assoc Y X Z)) ≫
          tensHom q (tensHom p r ≫ βG hε A ι X Z) := by
  have hI : tensHom (tensHom p q) r ≫ tensHom (tensHom p q) r = tensHom (tensHom p q) r := by
    rw [← tensHom_comp, ← tensHom_comp, hp, hq, hr]
  have hJ : tensHom p (tensHom q r) ≫ tensHom p (tensHom q r) = tensHom p (tensHom q r) := by
    rw [← tensHom_comp, ← tensHom_comp, hp, hq, hr]
  have h1 : tensHom (tensHom p q ≫ βG hε A ι X Y) r =
      tensHom (tensHom p q) r ≫ tensHom (βG hε A ι X Y) (𝟙 Z) := by
    rw [← tensHom_comp, Category.comp_id]
  have h2 : tensHom q (tensHom p r ≫ βG hε A ι X Z) =
      tensHom q (tensHom p r) ≫ tensHom (𝟙 Y) (βG hε A ι X Z) := by
    rw [← tensHom_comp, Category.comp_id]
  have h3 : ∀ {W} (k : tensObj (tensObj Y X) Z ⟶ W),
      tensHom (βG hε A ι X Y) (𝟙 Z) ≫ tensHom (tensHom q p) r ≫ k =
        tensHom (tensHom p q) r ≫ tensHom (βG hε A ι X Y) (𝟙 Z) ≫ k := by
    intro W k
    rw [← Category.assoc, ← Category.assoc, ← tensHom_comp, ← tensHom_comp,
      ← βG_nat hA hδ hι, Category.id_comp, Category.comp_id]
  simp only [Category.assoc]
  rw [h1, h2, βG_nat_assoc hA hδ hι, idem_assoc hJ, assoc_nat_assoc, idem_assoc hI]
  simp only [Category.assoc]
  rw [h3, assoc_nat_assoc, h3, idem_assoc hI, idem_assoc hI]
  congr 1
  exact hexF X Y Z

include hA hδ hι in
theorem hexR_corner {X Y Z : GObj T hε} (p : X ⟶ X) (q : Y ⟶ Y) (r : Z ⟶ Z) (hp : p ≫ p = p)
    (hq : q ≫ q = q) (hr : r ≫ r = r) :
    (tensHom p (tensHom q r) ≫ eqToHom (tensObj_assoc X Y Z).symm) ≫
        (tensHom (tensHom p q) r ≫ βG hε A ι (tensObj X Y) Z) ≫
          (tensHom r (tensHom p q) ≫ eqToHom (tensObj_assoc Z X Y).symm) =
      tensHom p (tensHom q r ≫ βG hε A ι Y Z) ≫
        (tensHom p (tensHom r q) ≫ eqToHom (tensObj_assoc X Z Y).symm) ≫
          tensHom (tensHom p r ≫ βG hε A ι X Z) q := by
  have hI : tensHom (tensHom p q) r ≫ tensHom (tensHom p q) r = tensHom (tensHom p q) r := by
    rw [← tensHom_comp, ← tensHom_comp, hp, hq, hr]
  have hJ : tensHom p (tensHom q r) ≫ tensHom p (tensHom q r) = tensHom p (tensHom q r) := by
    rw [← tensHom_comp, ← tensHom_comp, hp, hq, hr]
  have h1 : tensHom p (tensHom q r ≫ βG hε A ι Y Z) =
      tensHom p (tensHom q r) ≫ tensHom (𝟙 X) (βG hε A ι Y Z) := by
    rw [← tensHom_comp, Category.comp_id]
  have h2 : tensHom (tensHom p r ≫ βG hε A ι X Z) q =
      tensHom (tensHom p r) q ≫ tensHom (βG hε A ι X Z) (𝟙 Y) := by
    rw [← tensHom_comp, Category.comp_id]
  have h3 : ∀ {W} (k : tensObj X (tensObj Z Y) ⟶ W),
      tensHom (𝟙 X) (βG hε A ι Y Z) ≫ tensHom p (tensHom r q) ≫ k =
        tensHom p (tensHom q r) ≫ tensHom (𝟙 X) (βG hε A ι Y Z) ≫ k := by
    intro W k
    rw [← Category.assoc, ← Category.assoc, ← tensHom_comp, ← tensHom_comp,
      ← βG_nat hA hδ hι, Category.id_comp, Category.comp_id]
  simp only [Category.assoc]
  rw [h1, h2, βG_nat_assoc hA hδ hι, idem_assoc hI, assoc_nat_symm_assoc, idem_assoc hJ]
  simp only [Category.assoc]
  rw [h3, assoc_nat_symm_assoc, h3, idem_assoc hJ, idem_assoc hJ]
  congr 1
  exact hexR X Y Z

/-! ### The braiding on the idempotent completion -/

open QOU.HeckeTemperleyLieb.TLGluedMonoidal

include hA hδ hι in
theorem corner_βG (P Q : TLMonObj T hε) :
    tensHom P.p Q.p ≫ (tensHom P.p Q.p ≫ βG hε A ι P.X Q.X) ≫ tensHom Q.p P.p =
      tensHom P.p Q.p ≫ βG hε A ι P.X Q.X := by
  rw [Category.assoc, ← βG_nat hA hδ hι, ← Category.assoc, ← Category.assoc, ← tensHom_comp,
    ← tensHom_comp, P.idem, Q.idem, P.idem, Q.idem]

include hA hδ hι in
theorem corner_βGi (P Q : TLMonObj T hε) :
    tensHom Q.p P.p ≫ (tensHom Q.p P.p ≫ βGi hε A ι P.X Q.X) ≫ tensHom P.p Q.p =
      tensHom Q.p P.p ≫ βGi hε A ι P.X Q.X := by
  rw [Category.assoc, ← βGi_nat hA hδ hι, ← Category.assoc, ← Category.assoc, ← tensHom_comp,
    ← tensHom_comp, P.idem, Q.idem, P.idem, Q.idem]

/-- **The braiding** `P ⊗ Q ≅ Q ⊗ P` on the idempotent completion. -/
noncomputable def mBraid (P Q : TLMonObj T hε) : mTensObj P Q ≅ mTensObj Q P where
  hom := ⟨tensHom P.p Q.p ≫ βG hε A ι P.X Q.X, corner_βG hA hδ hι P Q⟩
  inv := ⟨tensHom Q.p P.p ≫ βGi hε A ι P.X Q.X, corner_βGi hA hδ hι P Q⟩
  hom_inv_id := TLMonHom.ext (by
    dsimp only [comp_f, id_f, mTensObj_p]
    rw [Category.assoc, ← Category.assoc (βG _ _ _ _ _), ← βG_nat hA hδ hι, Category.assoc,
      βG_βGi hA hδ hι, Category.comp_id, ← tensHom_comp, P.idem, Q.idem])
  inv_hom_id := TLMonHom.ext (by
    dsimp only [comp_f, id_f, mTensObj_p]
    rw [Category.assoc, ← Category.assoc (βGi _ _ _ _ _), ← βGi_nat hA hδ hι, Category.assoc,
      βGi_βG hA hδ hι, Category.comp_id, ← tensHom_comp, P.idem, Q.idem])

@[simp] theorem mBraid_hom_f (P Q : TLMonObj T hε) :
    (mBraid hA hδ hι P Q).hom.f = tensHom P.p Q.p ≫ βG hε A ι P.X Q.X := rfl

/-- **The braided monoidal structure** on the idempotent-completed glued Temperley–Lieb category,
for `δ = A² + A⁻²` and a chosen square root `ι` of `-1` in the base field. -/
noncomputable def braidedCategory : BraidedCategory (TLMonObj T hε) where
  braiding := mBraid hA hδ hι
  braiding_naturality_right X {Y Z} f := TLMonHom.ext (by
    show tensHom X.p f.f ≫ (tensHom X.p Z.p ≫ βG hε A ι X.X Z.X) =
      (tensHom X.p Y.p ≫ βG hε A ι X.X Y.X) ≫ tensHom f.f X.p
    rw [← Category.assoc, ← tensHom_comp, X.idem, f.comm_right, Category.assoc,
      ← βG_nat hA hδ hι, ← Category.assoc, ← tensHom_comp, X.idem, f.comm_left])
  braiding_naturality_left {X Y} f Z := TLMonHom.ext (by
    show tensHom f.f Z.p ≫ (tensHom Y.p Z.p ≫ βG hε A ι Y.X Z.X) =
      (tensHom X.p Z.p ≫ βG hε A ι X.X Z.X) ≫ tensHom Z.p f.f
    rw [← Category.assoc, ← tensHom_comp, Z.idem, f.comm_right, Category.assoc,
      ← βG_nat hA hδ hι, ← Category.assoc, ← tensHom_comp, Z.idem, f.comm_left])
  hexagon_forward X Y Z := TLMonHom.ext (by
    show (tensHom (tensHom X.p Y.p) Z.p ≫ eqToHom (tensObj_assoc X.X Y.X Z.X)) ≫
        (tensHom X.p (tensHom Y.p Z.p) ≫ βG hε A ι X.X (tensObj Y.X Z.X)) ≫
          (tensHom (tensHom Y.p Z.p) X.p ≫ eqToHom (tensObj_assoc Y.X Z.X X.X)) =
      tensHom (tensHom X.p Y.p ≫ βG hε A ι X.X Y.X) Z.p ≫
        (tensHom (tensHom Y.p X.p) Z.p ≫ eqToHom (tensObj_assoc Y.X X.X Z.X)) ≫
          tensHom Y.p (tensHom X.p Z.p ≫ βG hε A ι X.X Z.X)
    exact hexF_corner hA hδ hι X.p Y.p Z.p X.idem Y.idem Z.idem)
  hexagon_reverse X Y Z := TLMonHom.ext (by
    show (tensHom X.p (tensHom Y.p Z.p) ≫ eqToHom (tensObj_assoc X.X Y.X Z.X).symm) ≫
        (tensHom (tensHom X.p Y.p) Z.p ≫ βG hε A ι (tensObj X.X Y.X) Z.X) ≫
          (tensHom Z.p (tensHom X.p Y.p) ≫ eqToHom (tensObj_assoc Z.X X.X Y.X).symm) =
      tensHom X.p (tensHom Y.p Z.p ≫ βG hε A ι Y.X Z.X) ≫
        (tensHom X.p (tensHom Z.p Y.p) ≫ eqToHom (tensObj_assoc X.X Z.X Y.X).symm) ≫
          tensHom (tensHom X.p Z.p ≫ βG hε A ι X.X Z.X) Y.p
    exact hexR_corner hA hδ hι X.p Y.p Z.p X.idem Y.idem Z.idem)
end Glued

end QOU.HeckeTemperleyLieb.TLGluedBraided
