import BraidKnotOctonion.HookContentTelescope
import BraidKnotOctonion.AddableCellIndexing
import HeckeTemperleyLieb.PlancherelWeightBar
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution

/-!
# The hook identity for adding one box, for every Young diagram

Let `[h] = 1 + Q + ⋯ + Q^{h−1}` and `H(μ) = ∏_{x ∈ μ} [hook x]`. For every Young diagram `μ`,
with `s = (i, j)` running over the cells that can be added to `μ`,

`∑_s Q^i · H(μ) / H(μ + s) = 1`  and  `∑_s Q^j · H(μ) / H(μ + s) = 1`.

With the denominators cleared, both hold in every commutative ring with no hypothesis
(`sum_row_cleared`, `sum_col_cleared`). The quotient form needs only that the quantum integers
`[h]`, `1 ≤ h ≤ |μ| + 1`, are units (`sum_row`, `sum_col`), so `Q = 1` is included: there it says
`∑_s H(μ) / H(μ + s) = 1` for the ordinary hook products, over a ring containing `ℚ`.

In the balanced quantum integers `[k] = Σ u^i v^{k−1−i}` with `u v = 1`, the first identity becomes
`∑_s v^{j−i} · H(μ) / H(μ + s) = 1` (`sum_balanced`), where `j − i` is the content of the new box.

The proof reads both identities off the branching rule of the Wenzl weights at the levels
`X = Q^r`. After cancelling the factors of `μ`, that rule says `A − Q^r B = 1 − Q^r`, where `A`
and `B` are the two sums above. Two values of `r` give `B = 1` and `A = 1` in the field of
fractions of `ℤ[Q, X]`. The cleared forms are identities of polynomials in `Q`, so they hold in
every commutative ring.

-- Ref: [macdonald1995] Ch. I, §3 (principal specialisation of the Pieri rule)
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HookProductAddBox

open QOU.QBeta.WenzlWeight QOU.Mathlib QOU.SchurWeyl.HookContentTelescope Polynomial Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The hook product `H(μ) = ∏_{x ∈ μ} [hook x]`, with `[h] = 1 + Q + ⋯ + Q^{h−1}`. -/
noncomputable def hookProd (Q : R) (μ : YoungDiagram) : R := ∏ x ∈ μ.cells, levelBracket (hook μ x) Q

theorem map_levelBracket {S : Type*} [CommRing S] (f : R →+* S) (r : ℕ) (Q : R) :
    f (levelBracket r Q) = levelBracket r (f Q) := by
  simp [levelBracket]

theorem map_hookProd {S : Type*} [CommRing S] (f : R →+* S) (Q : R) (μ : YoungDiagram) :
    f (hookProd Q μ) = hookProd (f Q) μ := by
  simp [hookProd, map_levelBracket]

/-- `∏ (1 − Q^h) = (1 − Q)^{|μ|} · H(μ)`. -/
theorem prod_one_sub_pow_hook (Q : R) (μ : YoungDiagram) :
    ∏ x ∈ μ.cells, (1 - Q ^ hook μ x) = (1 - Q) ^ μ.cells.card * hookProd Q μ := by
  rw [hookProd, ← prod_const, ← prod_mul_distrib]
  exact prod_congr rfl fun x _ => one_sub_pow_eq_mul_levelBracket _ _

/-- A sum of quotients is `1` exactly in the cleared form. -/
theorem sum_mul_inverse {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → R) (h : R) (b : ι → R)
    (hb : ∀ s, IsUnit (b s))
    (e : ∑ s, a s * h * ∏ t ∈ univ.erase s, b t = ∏ t, b t) :
    ∑ s, a s * (h * Ring.inverse (b s)) = 1 := by
  have hu : IsUnit (∏ t, b t) := (IsUnit.prod_univ_iff).2 hb
  refine hu.mul_right_cancel ?_
  rw [one_mul, sum_mul]
  refine Eq.trans (sum_congr rfl fun s _ => ?_) e
  rw [← mul_prod_erase univ b (mem_univ s)]
  linear_combination (a s * h * ∏ t ∈ univ.erase s, b t) * Ring.inverse_mul_cancel _ (hb s)

end Ring

section Universal

local notation "F" => FractionRing ℤ[X][X]

theorem levelBracket_ne_zero {Q : F} (hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1) {r : ℕ} (hr : r ≠ 0) :
    levelBracket r Q ≠ 0 := by
  intro h
  have := one_sub_pow_eq_mul_levelBracket r Q
  rw [h, mul_zero, sub_eq_zero] at this
  exact hgen r (by exact_mod_cast hr) (by rw [zpow_natCast]; exact this.symm)

theorem hookProd_ne_zero {Q : F} (hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1) (μ : YoungDiagram) :
    hookProd Q μ ≠ 0 :=
  prod_ne_zero_iff.2 fun _ hx =>
    levelBracket_ne_zero hgen (Nat.one_le_iff_ne_zero.1 (one_le_hook hx))

/-- The level-`r` specialisation with its hook product collected. -/
theorem schurPrincipal_eq {Q : F} (hQ : Q ≠ 0) (r : ℕ) (μ : YoungDiagram) :
    schurPrincipal r Q μ = (∏ x ∈ μ.cells, (Q ^ x.1 - Q ^ r * Q ^ x.2)) /
      ((1 - Q) ^ μ.cells.card * hookProd Q μ) := by
  rw [← hookContent_pow hQ, hookContent, prod_mul_distrib, ← prod_one_sub_pow_hook,
    div_eq_mul_inv, ← prod_inv_distrib]
  simp only [Ring.inverse_eq_inv']

/-- The branching rule at level `r`, with the factors of `μ` cancelled. -/
theorem level_identity {Q : F} (hQ0 : Q ≠ 0) (hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1)
    (μ : YoungDiagram) {r : ℕ} (hr0 : r ≠ 0) (hr : μ.colLen 0 ≤ r) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
      (Q ^ s.1.1 - Q ^ r * Q ^ s.1.2) * (hookProd Q μ / hookProd Q (addCell μ s.1 s.2)) =
        1 - Q ^ r := by
  have hQ1 : 1 - Q ≠ 0 := sub_ne_zero.2 (Ne.symm (by simpa using hgen 1 one_ne_zero))
  have hbr := levelBracket_ne_zero hgen hr0
  have hH := hookProd_ne_zero hgen μ
  have hN : ∏ x ∈ μ.cells, (Q ^ x.1 - Q ^ r * Q ^ x.2) ≠ 0 := by
    refine prod_ne_zero_iff.2 fun x hx h => ?_
    have hx' : (x.1, x.2) ∈ μ := (YoungDiagram.mem_cells x).1 hx
    have h1 : x.1 < μ.colLen 0 :=
      YoungDiagram.mem_iff_lt_colLen.1 (μ.up_left_mem le_rfl (Nat.zero_le _) hx')
    refine hgen ((r + x.2 : ℕ) - (x.1 : ℤ)) (by omega) ?_
    rw [zpow_sub₀ hQ0, zpow_natCast, zpow_natCast, pow_add]
    exact (div_eq_one_iff_eq (pow_ne_zero _ hQ0)).2 (sub_eq_zero.1 h).symm
  have hgenU : ∀ n : ℕ, 0 < n → IsUnit (1 - Q ^ n) := fun n hn =>
    (sub_ne_zero.mpr (Ne.symm (by simpa [zpow_natCast] using hgen (n : ℤ) (by exact_mod_cast hn.ne')))).isUnit
  have key := sum_addable_wenzlWeight Q hQ0.isUnit hgenU hbr.isUnit hr
  have hterm : ∀ s : {s : ℕ × ℕ // IsAddableCell μ s},
      wenzlWeight r Q (addCellOrSelf μ s.1) = wenzlWeight r Q μ / (1 - Q ^ r) *
        ((Q ^ s.1.1 - Q ^ r * Q ^ s.1.2) *
          (hookProd Q μ / hookProd Q (addCell μ s.1 s.2))) := by
    intro s
    have hs : s.1 ∉ μ.cells := fun h => s.2.1 ((YoungDiagram.mem_cells _).1 h)
    have hH' := hookProd_ne_zero hgen (addCell μ s.1 s.2)
    rw [addCellOrSelf_of s.2, wenzlWeight, wenzlWeight]
    simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
    rw [schurPrincipal_eq hQ0,
      schurPrincipal_eq hQ0, QOU.Mathlib.card_addCell, one_sub_pow_eq_mul_levelBracket,
      show (addCell μ s.1 s.2).cells = insert s.1 μ.cells from rfl, prod_insert hs, pow_succ (1 - Q), pow_succ (levelBracket r Q)]
    have hp := pow_ne_zero #μ.cells hQ1
    have hb := pow_ne_zero #μ.cells hbr
    rw [div_div, div_div, div_div, ← mul_div_assoc _ (hookProd Q μ), div_mul_div_comm,
      div_eq_div_iff (mul_ne_zero (mul_ne_zero (mul_ne_zero hp hQ1) hH') (mul_ne_zero hb hbr))
        (mul_ne_zero (mul_ne_zero (mul_ne_zero hp hH) (mul_ne_zero hb (mul_ne_zero hQ1 hbr))) hH')]
    ring
  have hw : wenzlWeight r Q μ ≠ 0 := by
    rw [wenzlWeight, Ring.inverse_eq_inv', ← div_eq_mul_inv, schurPrincipal_eq hQ0]
    exact div_ne_zero (div_ne_zero hN (mul_ne_zero (pow_ne_zero _ hQ1) hH)) (pow_ne_zero _ hbr)
  have h1r : 1 - Q ^ r ≠ 0 := by
    rw [one_sub_pow_eq_mul_levelBracket]
    exact mul_ne_zero hQ1 hbr
  simp only [hterm] at key
  rw [← mul_sum, div_mul_eq_mul_div, div_eq_iff h1r] at key
  exact mul_left_cancel₀ hw key

/-- Both sums are `1` in the fraction field. -/
theorem sums_eq_one {Q : F} (hQ0 : Q ≠ 0) (hgen : ∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1)
    (μ : YoungDiagram) :
    (∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
        Q ^ s.1.1 * (hookProd Q μ / hookProd Q (addCell μ s.1 s.2)) = 1) ∧
      ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
        Q ^ s.1.2 * (hookProd Q μ / hookProd Q (addCell μ s.1 s.2)) = 1 := by
  have h1 := level_identity hQ0 hgen μ (r := μ.colLen 0 + 1) (by omega) (by omega)
  have h2 := level_identity hQ0 hgen μ (r := μ.colLen 0 + 2) (by omega) (by omega)
  simp only [sub_mul, sum_sub_distrib, mul_assoc, ← mul_sum] at h1 h2
  have hQ1 : Q - 1 ≠ 0 := sub_ne_zero.2 (by simpa using hgen 1 one_ne_zero)
  have hB : ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
      Q ^ s.1.2 * (hookProd Q μ / hookProd Q (addCell μ s.1 s.2)) = 1 := by
    refine mul_left_cancel₀ (mul_ne_zero (pow_ne_zero (μ.colLen 0 + 1) hQ0) hQ1) ?_
    linear_combination h1 - h2
  refine ⟨?_, hB⟩
  rw [hB] at h1
  linear_combination h1

theorem cleared_of_sum {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → F) (h : F) (b : ι → F)
    (hb : ∀ s, b s ≠ 0) (e : ∑ s, a s * (h / b s) = 1) :
    ∑ s, a s * h * ∏ t ∈ univ.erase s, b t = ∏ t, b t := by
  rw [← one_mul (∏ t, b t), ← e, sum_mul]
  refine sum_congr rfl fun s _ => ?_
  rw [← mul_prod_erase univ b (mem_univ s)]
  rw [mul_assoc (a s), ← mul_assoc (a s * (h / b s)), mul_assoc (a s) (h / b s), div_mul_cancel₀ h (hb s),
    mul_assoc]

end Universal

/-! ## The identities in every commutative ring -/

section Cleared

variable {R : Type*} [CommRing R]

/-- An identity between polynomials in `Q` that holds in the fraction field holds in every
commutative ring. -/
theorem of_fraction (P : ℤ[X])
    (h : algebraMap ℤ[X][X] (FractionRing ℤ[X][X]) (C P) = 0) (Q : R) :
    P.eval₂ (Int.castRingHom R) Q = 0 := by
  have h0 : C P = 0 :=
    (map_eq_zero_iff _ (IsFractionRing.injective ℤ[X][X] (FractionRing ℤ[X][X]))).1 h
  rw [C_eq_zero.1 h0, eval₂_zero]

theorem generic_ne_zero : algebraMap ℤ[X][X] (FractionRing ℤ[X][X]) (C X) ≠ 0 := by
  rw [Ne, map_eq_zero_iff _ (IsFractionRing.injective _ _), C_eq_zero]
  exact X_ne_zero

theorem generic_zpow_ne_one (k : ℤ) (hk : k ≠ 0) :
    algebraMap ℤ[X][X] (FractionRing ℤ[X][X]) (C X) ^ k ≠ 1 := by
  have hnat : ∀ h : ℕ, h ≠ 0 →
      algebraMap ℤ[X][X] (FractionRing ℤ[X][X]) (C X) ^ h ≠ 1 := by
    intro h hh e
    rw [← map_pow, ← map_one (algebraMap ℤ[X][X] (FractionRing ℤ[X][X]))] at e
    exact X_pow_ne_one hh (IsFractionRing.injective _ _ e)
  intro e
  rcases Int.natAbs_eq k with h | h
  · rw [h, zpow_natCast] at e
    exact hnat _ (by omega) e
  · rw [h, zpow_neg, zpow_natCast, inv_eq_one] at e
    exact hnat _ (by omega) e

theorem cleared (μ : YoungDiagram) [DecidableEq {s : ℕ × ℕ // IsAddableCell μ s}]
    (e : {s : ℕ × ℕ // IsAddableCell μ s} → ℕ)
    (he : ∀ Q : FractionRing ℤ[X][X], Q ≠ 0 → (∀ k : ℤ, k ≠ 0 → Q ^ k ≠ 1) →
      ∑ s, Q ^ e s * (hookProd Q μ / hookProd Q (addCell μ s.1 s.2)) = 1) (Q : R) :
    ∑ s, Q ^ e s * hookProd Q μ * ∏ t ∈ univ.erase s, hookProd Q (addCell μ t.1 t.2) =
      ∏ t : {s : ℕ × ℕ // IsAddableCell μ s}, hookProd Q (addCell μ t.1 t.2) := by
  let P : ℤ[X] := ∑ s, X ^ e s * hookProd X μ *
      ∏ t ∈ univ.erase s, hookProd X (addCell μ t.1 t.2) -
        ∏ t : {s : ℕ × ℕ // IsAddableCell μ s}, hookProd X (addCell μ t.1 t.2)
  have hF := cleared_of_sum _ _ _
    (fun s : {s : ℕ × ℕ // IsAddableCell μ s} =>
      hookProd_ne_zero generic_zpow_ne_one (addCell μ s.1 s.2))
    (he _ generic_ne_zero generic_zpow_ne_one)
  have h := of_fraction P (by
    rw [← RingHom.comp_apply]
    simp only [P, map_sub, map_sum, map_mul, map_pow, map_prod, map_hookProd]
    exact sub_eq_zero.2 hF) Q
  rw [← coe_eval₂RingHom] at h
  simp only [P, map_sub, map_sum, map_mul, map_pow, map_prod, map_hookProd, coe_eval₂RingHom,
    eval₂_X] at h
  exact sub_eq_zero.1 h

/-- **Adding one box, weighted by its row, with denominators cleared.** No hypothesis on `Q`. -/
theorem sum_row_cleared (Q : R) (μ : YoungDiagram)
    [DecidableEq {s : ℕ × ℕ // IsAddableCell μ s}] :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s}, Q ^ s.1.1 * hookProd Q μ *
        ∏ t ∈ univ.erase s, hookProd Q (addCell μ t.1 t.2) =
      ∏ t : {s : ℕ × ℕ // IsAddableCell μ s}, hookProd Q (addCell μ t.1 t.2) :=
  cleared μ (fun s => s.1.1) (fun _ h0 hg => (sums_eq_one h0 hg μ).1) Q

/-- **Adding one box, weighted by its column, with denominators cleared.** -/
theorem sum_col_cleared (Q : R) (μ : YoungDiagram)
    [DecidableEq {s : ℕ × ℕ // IsAddableCell μ s}] :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s}, Q ^ s.1.2 * hookProd Q μ *
        ∏ t ∈ univ.erase s, hookProd Q (addCell μ t.1 t.2) =
      ∏ t : {s : ℕ × ℕ // IsAddableCell μ s}, hookProd Q (addCell μ t.1 t.2) :=
  cleared μ (fun s => s.1.2) (fun _ h0 hg => (sums_eq_one h0 hg μ).2) Q

theorem isUnit_hookProd {Q : R} {n : ℕ}
    (hQ : ∀ h : ℕ, 1 ≤ h → h ≤ n → IsUnit (levelBracket h Q)) {μ : YoungDiagram}
    (hμ : μ.cells.card ≤ n) : IsUnit (hookProd Q μ) :=
  (IsUnit.prod_iff).2 fun _ hx => hQ _ (one_le_hook hx) ((hook_le_card hx).trans hμ)

/-- **The hook identity for adding one box**: `∑_s Q^i · H(μ) / H(μ + s) = 1`, where `i` is the row
of the new box, for every `μ` and every `Q` for which `[1], …, [|μ| + 1]` are units. -/
theorem sum_row {Q : R} (μ : YoungDiagram)
    (hQ : ∀ h : ℕ, 1 ≤ h → h ≤ μ.cells.card + 1 → IsUnit (levelBracket h Q)) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
      Q ^ s.1.1 * (hookProd Q μ * Ring.inverse (hookProd Q (addCell μ s.1 s.2))) = 1 := by
  haveI : DecidableEq {s : ℕ × ℕ // IsAddableCell μ s} := Subtype.instDecidableEq
  exact sum_mul_inverse _ _ _
    (fun s => isUnit_hookProd hQ (QOU.Mathlib.card_addCell μ s.1 s.2).le) (sum_row_cleared Q μ)

/-- The transposed identity: `∑_s Q^j · H(μ) / H(μ + s) = 1`, where `j` is the column of the new
box. -/
theorem sum_col {Q : R} (μ : YoungDiagram)
    (hQ : ∀ h : ℕ, 1 ≤ h → h ≤ μ.cells.card + 1 → IsUnit (levelBracket h Q)) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
      Q ^ s.1.2 * (hookProd Q μ * Ring.inverse (hookProd Q (addCell μ s.1 s.2))) = 1 := by
  haveI : DecidableEq {s : ℕ × ℕ // IsAddableCell μ s} := Subtype.instDecidableEq
  exact sum_mul_inverse _ _ _
    (fun s => isUnit_hookProd hQ (QOU.Mathlib.card_addCell μ s.1 s.2).le) (sum_col_cleared Q μ)

end Cleared

/-! ## Balanced quantum integers -/

section Balanced

variable {R : Type*} [CommRing R]

/-- `[k] = v^{k−1} (1 + u² + ⋯ + u^{2(k−1)})` when `u v = 1`. -/
theorem qInt_eq {u v : R} (huv : u * v = 1) (k : ℕ) :
    PlancherelWeightBar.qInt u v k = v ^ (k - 1) * levelBracket k (u ^ 2) := by
  rw [PlancherelWeightBar.qInt, levelBracket, mul_sum]
  refine sum_congr rfl fun i hi => ?_
  have hi' := mem_range.1 hi
  obtain ⟨m, hm⟩ : ∃ m, k - 1 = m + i := ⟨k - 1 - i, by omega⟩
  rw [hm, Nat.add_sub_cancel, ← pow_mul, two_mul, pow_add, pow_add]
  have : v ^ i * u ^ i = 1 := by rw [← mul_pow, mul_comm v, huv, one_pow]
  linear_combination -(v ^ m * u ^ i) * this

/-- The balanced hook product is a power of `v` times the hook product at `Q = u²`. -/
theorem balanced_hookProd {u v : R} (huv : u * v = 1) (μ : YoungDiagram) :
    PlancherelWeightBar.hookProd u v μ =
      v ^ (∑ x ∈ μ.cells, (x.1 + x.2)) * hookProd (u ^ 2) μ := by
  have hsum : ∑ x ∈ μ.cells, (hookLength μ x - 1) = ∑ x ∈ μ.cells, (x.1 + x.2) := by
    have h1 : ∑ x ∈ μ.cells, (hookLength μ x - 1) + ∑ _x ∈ μ.cells, 1 =
        ∑ x ∈ μ.cells, hookLength μ x := by
      rw [← sum_add_distrib]
      refine sum_congr rfl fun x hx => ?_
      have := one_le_hook hx
      rw [← hookLength_eq_hook hx] at this
      omega
    have := _root_.QOU.SchurWeyl.WindowInvolution.sum_hookLength μ
    simp only [sum_add_distrib, sum_const, smul_eq_mul, mul_one] at h1 this ⊢
    omega
  rw [PlancherelWeightBar.hookProd, hookProd, ← hsum, ← prod_pow_eq_pow_sum, ← prod_mul_distrib]
  refine prod_congr rfl fun x hx => ?_
  rw [qInt_eq huv, hookLength_eq_hook hx]

/-- **The hook identity for adding one box, in balanced quantum integers.** With `u v = 1`, `H` the
balanced hook product and `s = (i, j)` the new box, `∑_s u^i v^j · H(μ) / H(μ + s) = 1`; the
exponent of `v` is the content `j − i`. -/
theorem sum_balanced {u v : R} (huv : u * v = 1) (μ : YoungDiagram)
    (hQ : ∀ h : ℕ, 1 ≤ h → h ≤ μ.cells.card + 1 → IsUnit (PlancherelWeightBar.qInt u v h)) :
    ∑ s : {s : ℕ × ℕ // IsAddableCell μ s},
      u ^ s.1.1 * v ^ s.1.2 * (PlancherelWeightBar.hookProd u v μ *
        Ring.inverse (PlancherelWeightBar.hookProd u v (addCell μ s.1 s.2))) = 1 := by
  have hv : IsUnit v := IsUnit.of_mul_eq_one (a := v) u (by rw [mul_comm, huv])
  have hQ' : ∀ h : ℕ, 1 ≤ h → h ≤ μ.cells.card + 1 → IsUnit (levelBracket h (u ^ 2)) := by
    intro h h1 h2
    have := hQ h h1 h2
    rw [qInt_eq huv] at this
    exact isUnit_of_mul_isUnit_right this
  rw [← sum_row μ hQ']
  refine sum_congr rfl fun s _ => ?_
  have hs : s.1 ∉ μ.cells := fun h => s.2.1 ((YoungDiagram.mem_cells _).1 h)
  rw [balanced_hookProd huv, balanced_hookProd huv,
    show ∑ x ∈ (addCell μ s.1 s.2).cells, (x.1 + x.2) =
      s.1.1 + s.1.2 + ∑ x ∈ μ.cells, (x.1 + x.2) from sum_insert hs]
  set e := ∑ x ∈ μ.cells, (x.1 + x.2)
  set H := hookProd (u ^ 2) (addCell μ s.1 s.2)
  have hH : IsUnit H := isUnit_hookProd hQ' (QOU.Mathlib.card_addCell μ s.1 s.2).le
  have hinv : Ring.inverse (v ^ (s.1.1 + s.1.2 + e) * H) =
      u ^ (s.1.1 + s.1.2 + e) * Ring.inverse H := by
    refine (hv.pow (s.1.1 + s.1.2 + e) |>.mul hH).mul_left_cancel ?_
    rw [Ring.mul_inverse_cancel _ ((hv.pow _).mul hH)]
    have : v ^ (s.1.1 + s.1.2 + e) * u ^ (s.1.1 + s.1.2 + e) = 1 := by
      rw [← mul_pow, mul_comm v, huv, one_pow]
    linear_combination -this - v ^ (s.1.1 + s.1.2 + e) * u ^ (s.1.1 + s.1.2 + e) *
      Ring.mul_inverse_cancel _ hH
  rw [hinv, ← pow_mul, two_mul, pow_add, pow_add, pow_add]
  have h1 : u ^ e * v ^ e = 1 := by rw [← mul_pow, huv, one_pow]
  have h2 : u ^ s.1.2 * v ^ s.1.2 = 1 := by rw [← mul_pow, huv, one_pow]
  linear_combination u ^ s.1.1 * u ^ s.1.1 * hookProd (u ^ 2) μ * Ring.inverse H *
    (u ^ e * v ^ e * h2 + h1)

end Balanced

end QOU.SchurWeyl.HookProductAddBox
