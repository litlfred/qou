import QOU.Observations.SternBrocotLawvereCuts
import MathlibExt.QRationals

/-!
# Stern–Brocot words: every item of the page

`stern_brocot_every_item` states all items of `prop:stern-brocot-lawvere-cuts`: the matrix identities,
that every positive rational number has exactly one word, the deformed rational numbers and their
limits at irrational numbers, and the located cut of an infinite word.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals.SternBrocotLawvereCuts

open QOU.Core.SternBrocotCut QOU.Core.LawvereCut QOU.Core.StagedSurrealLawvereCut
open MathlibExt.QRationals

universe u v

section

variable {R : Type*} [CommRing R] (q : R)

/-- The product of `R_q` (`true`) and `L_q` (`false`) along a word. -/
def wordProd (w : List Bool) := (w.map fun s => bif s then matRq q else matLq q).prod

theorem wordProd_true (w : List Bool) (i j : Fin 2) : wordProd q (true :: w) i j =
    matRq q i 0 * wordProd q w 0 j + matRq q i 1 * wordProd q w 1 j :=
  (Fin.sum_univ_two fun k => matRq q i k * wordProd q w k j) ▸ rfl

theorem wordProd_false (w : List Bool) (i j : Fin 2) : wordProd q (false :: w) i j =
    matLq q i 0 * wordProd q w 0 j + matLq q i 1 * wordProd q w 1 j :=
  (Fin.sum_univ_two fun k => matLq q i k * wordProd q w k j) ▸ rfl

/-- The pair of a word is the product of its matrices applied to the column `(1, 1)`. -/
theorem wordProd_apply_one : ∀ w : List Bool,
    qpair q w = (wordProd q w 0 0 + wordProd q w 0 1, wordProd q w 1 0 + wordProd q w 1 1)
  | [] => by
    change ((1 : R), (1 : R)) = ((1 : R) + 0, (0 : R) + 1)
    rw [add_zero, zero_add]
  | true :: w => by
    rw [qpair, wordProd_apply_one w]
    simp only [wordProd_true]
    change _ = (q * _ + 1 * _ + (q * _ + 1 * _), 0 * _ + 1 * _ + (0 * _ + 1 * _))
    ext <;> ring
  | false :: w => by
    rw [qpair, wordProd_apply_one w]
    simp only [wordProd_false]
    change _ = (q * _ + 0 * _ + (q * _ + 0 * _), q * _ + 1 * _ + (q * _ + 1 * _))
    ext <;> ring

end

/-- Conway's sum of `1/3 = {0 | 1/2}` with itself has the options `1/3` and `5/6`. The rational number of least denominator between
them is `1/2`, and it is not `2/3`. -/
theorem genetic_sum_third :
    (1 / 3 : ℚ) = (0 + 1) / (1 + 2) ∧ (0 : ℚ) + 1 / 3 = 1 / 3 ∧ (1 / 2 : ℚ) + 1 / 3 = 5 / 6 ∧ (1 / 3 : ℚ) < 1 / 2 ∧ (1 / 2 : ℚ) < 5 / 6 ∧
    (∀ r : ℚ, 1 / 3 < r → r < 5 / 6 → 2 ≤ r.den ∧ (r.den = 2 → r = 1 / 2)) ∧ (1 / 2 : ℚ) ≠ 1 / 3 + 1 / 3 := by
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, fun r h1 h2 => ?_, by norm_num⟩
  have hd := r.den_pos
  have hr : r * r.den = r.num := Rat.mul_den_eq_num r
  refine ⟨not_lt.1 fun h => ?_, fun h => ?_⟩
  · have h3 : r.den = 1 := by omega
    rw [h3, Nat.cast_one, mul_one] at hr
    rw [hr] at h1 h2
    have h4 : (0 : ℤ) < r.num := by exact_mod_cast (by linarith : (0 : ℚ) < r.num)
    have h5 : r.num < 1 := by exact_mod_cast (by linarith : (r.num : ℚ) < 1)
    omega
  · rw [h] at hr
    push_cast at hr
    have h4 : (0 : ℤ) < r.num := by exact_mod_cast (by linarith : (0 : ℚ) < r.num)
    have h5 : r.num < 2 := by exact_mod_cast (by linarith : (r.num : ℚ) < 2)
    have h6 : r.num = 1 := by omega
    rw [h6] at hr
    push_cast at hr
    linarith

/-- **`prop:stern-brocot-lawvere-cuts`**, every item. A word is a list of letters `R` (`true`) and
`L` (`false`); `qpair q w` is the product of the matrices `R_q`, `L_q` of its letters applied to
`(1, 1)`, `pair w` the same for `q = 1` over the natural numbers, and `series R w` the quotient of
`qpair` as a power series in `q`. -/
theorem stern_brocot_every_item {R : Type u} [CommRing R] (q : R) :
    (matR (R := R) * matLinv * matR = matLinv * matR * matLinv ∧
      (Nontrivial R → matR (R := R) * matL ≠ matL * matR)) ∧
    (matJ (R := R) * matJ = 1 ∧ matJ (R := R) * matL * matJ = matR) ∧
    (matRq q * matLqAdj q * matRq q = matLqAdj q * matRq q * matLqAdj q ∧
      matLq q * matLqAdj q = q • 1) ∧
    ((∀ w, qpair q w = (wordProd q w 0 0 + wordProd q w 0 1, wordProd q w 1 0 + wordProd q w 1 1)) ∧
      (∀ w, 0 < (pair w).1 ∧ 0 < (pair w).2 ∧ Nat.Coprime (pair w).1 (pair w).2) ∧
      ∀ m n : ℕ, 0 < m → 0 < n → ∃! w, (pair w).1 * n = m * (pair w).2) ∧
    ((∀ w, PowerSeries.constantCoeff (qpair (PowerSeries.X : PowerSeries R) w).2 = 1 ∧
        series R w * (qpair PowerSeries.X w).2 = (qpair PowerSeries.X w).1) ∧
      (∀ u v w : List Bool, u <+: v → u <+: w →
        PowerSeries.X ^ u.length ∣ series R v - series R w) ∧
      ∀ {K : Type v} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (x y : K), 0 < x → 0 < y →
        (∀ m n : ℕ, (n : K) * x = m * y → m = 0 ∧ n = 0) →
        ∃! f : PowerSeries R, ∀ N : ℕ, ∃ a b c d : ℕ,
          ((a : K) * y < b * x ∧ (d : K) * x < c * y) ∧
          ∀ w, a * (pair w).2 < (pair w).1 * b → (pair w).1 * d < c * (pair w).2 →
            PowerSeries.X ^ N ∣ series R w - f) ∧
    (∀ (w : ℕ → Bool) (N : ℕ),
      (nodeAt w N).a * (nodeAt w N).d = (nodeAt w N).b * (nodeAt w N).c + 1 ∧
      (nodeAt w N).lo ≤ (nodeAt w (N + 1)).lo ∧
      (nodeAt w (N + 1)).hi ≤ (nodeAt w N).hi ∧
      (nodeAt w N).hi - (nodeAt w N).lo = 1 / (((nodeAt w N).c : ℚ) * (nodeAt w N).d) ∧
      (nodeAt w N).hi - (nodeAt w N).lo ≤ 1 / ((N : ℚ) + 1)) ∧
    (∀ w : ℕ → Bool, (limitCut w).Located) ∧
    -- Conway's sum does not preserve the addition of rational numbers
    ((1 / 3 : ℚ) = (0 + 1) / (1 + 2) ∧ (0 : ℚ) + 1 / 3 = 1 / 3 ∧ (1 / 2 : ℚ) + 1 / 3 = 5 / 6 ∧ (1 / 3 : ℚ) < 1 / 2 ∧ (1 / 2 : ℚ) < 5 / 6 ∧
      (∀ r : ℚ, 1 / 3 < r → r < 5 / 6 → 2 ≤ r.den ∧ (r.den = 2 → r = 1 / 2)) ∧ (1 / 2 : ℚ) ≠ 1 / 3 + 1 / 3) := by
  obtain ⟨h1, h2, h3⟩ := stern_brocot_lawvere_cuts.{u}
  obtain ⟨a1, a2, a3, a4, a5, a6⟩ := h1 q
  refine ⟨⟨a1, a2⟩, ⟨a3, a4⟩, ⟨a5, a6⟩, ⟨wordProd_apply_one q,
      fun w => ⟨(pair_pos w).1, (pair_pos w).2, pair_coprime w⟩, fun m n hm hn =>
        existsUnique_word hm hn⟩,
    ⟨fun w => ⟨constCoeff_qpair_snd w, series_mul w⟩, fun u v w hv hw => dvd_series_sub hv hw,
      fun {K} _ _ _ x y hx hy h => ?_⟩, h2, h3, genetic_sum_third⟩
  obtain ⟨f, hf, hu⟩ := existsUnique_series R hx hy h
  refine ⟨f, fun N => ?_, fun g hg => hu g fun N => ?_⟩
  · obtain ⟨p, r, h1, h2⟩ := hf N
    exact ⟨p.1, p.2, r.1, r.2, h1, fun w e1 e2 => h2 w ⟨e1, e2⟩⟩
  · obtain ⟨a, b, c, d, h1, h2⟩ := hg N
    exact ⟨(a, b), (c, d), h1, fun w e => h2 w e.1 e.2⟩

end QOU.AppendixSurreals.SternBrocotLawvereCuts
