import QOU.EightfoldWay.MurphyOctetQDeformedGmo

/-!
# Operator GMO for the flavour orders with `s` between `u` and `d` (Stage `T2`, `[CommRing R]`)

Companion of `MurphyOctetQDeformedGmo.lean`, which treats the flavour order `u < d < s`.
Here the order is `u < s < d` (tag `USD`) or `d < s < u` (tag `DSU`), and also `s < u < d`
(tag `SUD`, where `u`, `d` are adjacent and isospin is a simple root). In the first two `u` and `d` are
not adjacent, and isospin is the root `sl₂` of `U_q(sl₃)` for the non-simple root joining
them: `E_θ = E₁E₂ − q⁻¹E₂E₁`, `F_θ = F₂F₁ − qF₁F₂` (Lusztig's root vectors, Jantzen,
*Lectures on Quantum Groups* ch. 8), acting on `V^{⊗3}` through the `U_q(sl₃)` coproduct.
Their restrictions to the weight blocks are the tables `isoE*` (`uds → uus`, cleared by `q`)
and `isoF*` (`uus → uds`, cleared by `q²`); the theorems `isoE*_intertwines_*` and
`isoF*_intertwines_*` check they commute with the braiding. The octet projector comes from
the Hecke sums (`octetProj6*_hecke`); `Λ` and `Σ⁰` are cut out by the Casimir of that root
`sl₂` (`singlet6* = q²(q²+1) − F E`, `triplet6* = F E`).

Masses are `tr(Q M)/tr(Q)` cleared by the common factor `2 q⁶ (q² + 1)(q⁴ + q² + 1)`;
`M` is the weighted Jucys–Murphy operator, forward (`σ`) or reversed (`σ⁻¹`).

## Main results (isospin-symmetric weights `w_u = w_d = a`, `w_s = a + δ`)
* `sigma0_minus_lambda*`: the closed forms of `Σ⁰ − Λ`; `lambda_order_of_orientation`:
  for `1 < q`, `0 < δ`, in both middle orders, forward puts `Λ` above `Σ⁰` and reversed puts
  `Σ⁰` above `Λ` (as in the order `u < d < s`, `lambda_above_sigma0`).
* `gmoUSD`, `gmoRevUSD`, `gmoDSU`, `gmoRevDSU`: the closed forms of the GMO combination.
* `gmo_lock_fails_USD`: in the order `u < s < d` the statement "GMO > 0 ↔ Λ above Σ⁰"
  (`gmo_sign_iff_lambda_above_sigma0`, proved there for `u < d < s`) is false in both
  orientations; `gmo_lock_fails_SUD`: the same in `s < u < d`. `gmo_lock_DSU_rev`: in `d < s < u`, reversed, GMO < 0 and `Σ⁰` above `Λ`.

No measured value enters. Probe and preregistration:
`computations/eightfold_way/gmo_middle_orders_root_sl2_probe.py`,
`computations/eightfold_way/PREREGISTRATION_gmo_middle_orders.md`; audit
`docs/audits/2026-12-19-gmo-middle-orders.md`.
-/

namespace QOU.EightfoldWay.MurphyOctetMiddleOrders

open QOU.EightfoldWay.MurphyOctetQDeformedGmo

/-- Evaluates table entries: unfolds the given definitions and reduces every `match` on the value
of a `Fin` literal. -/
local macro "tab_eval" "[" ls:Lean.Parser.Tactic.simpLemma,* "]" : tactic =>
  `(tactic| simp only [$ls,*, Fin.coe_ofNat_eq_mod, Nat.reduceMod, Fin.zero_eta, Fin.mk_one,
    Fin.reduceFinMk, Fin.isValue, Fin.val_zero, Fin.val_one, Nat.reduceEqDiff,
    Fin.reduceEq, zero_ne_one, one_ne_zero, if_true, if_false])

section Generic

variable {R : Type*} [CommRing R]

/-- Unrolled `(3 × 6) * (6 × 6)`. -/
def mul366 (A : Tab 3 6 R) (B : Tab 6 6 R) : Tab 3 6 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j + A i 3 * B 3 j + A i 4 * B 4 j + A i 5 * B 5 j

/-- Unrolled `(3 × 3) * (3 × 6)`. -/
def mul336 (A : Tab 3 3 R) (B : Tab 3 6 R) : Tab 3 6 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

/-- Unrolled `(6 × 6) * (6 × 3)`. -/
def mul663 (A : Tab 6 6 R) (B : Tab 6 3 R) : Tab 6 3 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j + A i 3 * B 3 j + A i 4 * B 4 j + A i 5 * B 5 j

/-- Unrolled `(6 × 3) * (3 × 3)`. -/
def mul633 (A : Tab 6 3 R) (B : Tab 3 3 R) : Tab 6 3 R := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j

/-- `heckeNorm(q)`-cleared octet projector `heckeNorm · 1 − Σ q^ℓ T_w − q⁶ Σ (−q⁻¹)^ℓ T_w`
on a 6-state block, from the cleared generators `s1 = qσ₁`, `s2 = qσ₂`. -/
def heckeFull6 (q : R) (s1 s2 : Tab 6 6 R) : Tab 6 6 R :=
  subTab (subTab (smulTab (heckeNorm q) id6)
      (addTab (addTab (addTab id6 (addTab s1 s2)) (addTab (mul6 s1 s2) (mul6 s2 s1)))
        (mul6 (mul6 s1 s2) s1)))
    (subTab (addTab (smulTab (q ^ 6) id6) (smulTab (q ^ 2) (addTab (mul6 s1 s2) (mul6 s2 s1))))
      (addTab (smulTab (q ^ 4) (addTab s1 s2)) (mul6 (mul6 s1 s2) s1)))

/-- The same on a 3-state block. -/
def heckeFull3 (q : R) (s1 s2 : Tab 3 3 R) : Tab 3 3 R :=
  subTab (subTab (smulTab (heckeNorm q) id3)
      (addTab (addTab (addTab id3 (addTab s1 s2)) (addTab (mul3 s1 s2) (mul3 s2 s1)))
        (mul3 (mul3 s1 s2) s1)))
    (subTab (addTab (smulTab (q ^ 6) id3) (smulTab (q ^ 2) (addTab (mul3 s1 s2) (mul3 s2 s1))))
      (addTab (smulTab (q ^ 4) (addTab s1 s2)) (mul3 (mul3 s1 s2) s1)))

/-- Cleared reversed generator `q σ⁻¹ = q σ − (q² − 1)` on a 6-state block. -/
def inv6 (q : R) (s : Tab 6 6 R) : Tab 6 6 R := subTab s (smulTab (q ^ 2 - 1) id6)

/-- Cleared reversed generator on a 3-state block. -/
def inv3 (q : R) (s : Tab 3 3 R) : Tab 3 3 R := subTab s (smulTab (q ^ 2 - 1) id3)

/-- Cleared (`q⁴ ×`) weighted Murphy operator `Σ_k D_k L_k` on the `uds` block
(`uds, usd, dus, dsu, sud, sdu`) from cleared generators. -/
def murphy6Of (q : R) (s1 s2 : Tab 6 6 R) (wu wd ws : R) : Tab 6 6 R :=
  addTab
    (addTab (smulTab (q ^ 4) (diag6 wu wu wd wd ws ws))
      (smulTab (q ^ 2) (mul6 (diag6 wd ws wu ws wu wd) (mul6 s1 s1))))
    (mul6 (diag6 ws wd ws wu wd wu) (mul6 (mul6 s2 (mul6 s1 s1)) s2))

/-- Cleared (`q⁴ ×`) weighted Murphy operator on an `{a, a, b}` block (`aab, aba, baa`). -/
def murphy3Of (q : R) (s1 s2 : Tab 3 3 R) (A B : R) : Tab 3 3 R :=
  addTab
    (addTab (smulTab (q ^ 4) (diag3 A A B))
      (smulTab (q ^ 2) (mul3 (diag3 A B A) (mul3 s1 s1))))
    (mul3 (diag3 B A A) (mul3 (mul3 s2 (mul3 s1 s1)) s2))


/-! ## Order tag `USD` -/

/-- `q σ₁` on `uds` (order USD). -/
def blk6S1USD (q : R) : Tab 6 6 R :=
  mk6 (0, 0, q, 0, 0, 0)
      (0, 0, 0, 0, q, 0)
      (q, 0, q ^ 2 - 1, 0, 0, 0)
      (0, 0, 0, q ^ 2 - 1, 0, q)
      (0, q, 0, 0, q ^ 2 - 1, 0)
      (0, 0, 0, q, 0, 0)

/-- `q σ₂` on `uds` (order USD). -/
def blk6S2USD (q : R) : Tab 6 6 R :=
  mk6 (q ^ 2 - 1, q, 0, 0, 0, 0)
      (q, 0, 0, 0, 0, 0)
      (0, 0, 0, q, 0, 0)
      (0, 0, q, q ^ 2 - 1, 0, 0)
      (0, 0, 0, 0, 0, q)
      (0, 0, 0, 0, q, q ^ 2 - 1)

/-- `q σ₁` on `uus` (`uus, usu, suu`, order USD). -/
def uusS1USD (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

/-- `q σ₂` on `uus` (order USD). -/
def uusS2USD (q : R) : Tab 3 3 R :=
  mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

/-- Root-`sl₂` raising operator `q · Δ(E_θ) : uds → uus` (order USD). -/
def isoEUSD (q : R) : Tab 3 6 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q
  | 0, 2 => q ^ 2
  | 1, 0 => q ^ 2 - 1
  | 1, 1 => q
  | 1, 3 => q ^ 2
  | 2, 2 => q ^ 2 - 1
  | 2, 3 => q ^ 3 - q
  | 2, 4 => q
  | 2, 5 => q ^ 2
  | _, _ => 0

/-- Root-`sl₂` lowering operator `q² · Δ(F_θ) : uus → uds` (order USD). -/
def isoFUSD (q : R) : Tab 6 3 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q
  | 1, 0 => -q ^ 2 + 1
  | 1, 1 => q
  | 2, 0 => q ^ 2
  | 3, 1 => q ^ 2
  | 4, 0 => -q ^ 3 + q
  | 4, 2 => q
  | 5, 1 => -q ^ 3 + q
  | 5, 2 => q ^ 2
  | _, _ => 0

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `uds` (order USD). -/
def octetProj6USD (q : R) : Tab 6 6 R :=
  mk6 (q ^ 4 + 1, q ^ 3 - q, 0, -q ^ 2, -q ^ 2, 0)
      (q ^ 3 - q, 2*q ^ 2, -q ^ 2, 0, q ^ 3 - q, -q ^ 2)
      (0, -q ^ 2, q ^ 4 + 1, -q ^ 3 + q, 0, -q ^ 2)
      (-q ^ 2, 0, -q ^ 3 + q, 2*q ^ 2, -q ^ 2, -q ^ 3 + q)
      (-q ^ 2, q ^ 3 - q, 0, -q ^ 2, q ^ 4 + 1, 0)
      (0, -q ^ 2, -q ^ 2, -q ^ 3 + q, 0, q ^ 4 + 1)

def singlet6USD (q : R) : Tab 6 6 R :=
  subTab (smulTab (q ^ 2 * (q ^ 2 + 1)) id6) (mul636 (isoFUSD q) (isoEUSD q))

def triplet6USD (q : R) : Tab 6 6 R := mul636 (isoFUSD q) (isoEUSD q)

private lemma blk6S12USD_eq (q : R) :
    mul6 (blk6S1USD q) (blk6S2USD q) =
      mk6 (0, 0, 0, q ^ 2, 0, 0)
      (0, 0, 0, 0, 0, q ^ 2)
      (q ^ 3 - q, q ^ 2, 0, q ^ 3 - q, 0, 0)
      (0, 0, q ^ 3 - q, q ^ 4 - 2*q ^ 2 + 1, q ^ 2, q ^ 3 - q)
      (q ^ 2, 0, 0, 0, 0, q ^ 3 - q)
      (0, 0, q ^ 2, q ^ 3 - q, 0, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma blk6S21USD_eq (q : R) :
    mul6 (blk6S2USD q) (blk6S1USD q) =
      mk6 (0, 0, q ^ 3 - q, 0, q ^ 2, 0)
      (0, 0, q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 3 - q, 0, q ^ 2)
      (q ^ 2, 0, q ^ 3 - q, q ^ 4 - 2*q ^ 2 + 1, 0, q ^ 3 - q)
      (0, 0, 0, q ^ 2, 0, 0)
      (0, q ^ 2, 0, q ^ 3 - q, q ^ 3 - q, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1USD, blk6S2USD, mk6] <;> ring

/-- The braid relation on the block, in left-bracketed form. -/
theorem braid6USD (q : R) :
    mul6 (mul6 (blk6S1USD q) (blk6S2USD q)) (blk6S1USD q) =
      mul6 (mul6 (blk6S2USD q) (blk6S1USD q)) (blk6S2USD q) := by
  rw [blk6S12USD_eq, blk6S21USD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma blk6S121USD_eq (q : R) :
    mul6 (mul6 (blk6S1USD q) (blk6S2USD q)) (blk6S1USD q) =
      mk6 (0, 0, 0, q ^ 4 - q ^ 2, 0, q ^ 3)
      (0, 0, 0, q ^ 3, 0, 0)
      (0, 0, q ^ 4 - q ^ 2, q ^ 5 - 2*q ^ 3 + q, q ^ 3, q ^ 4 - q ^ 2)
      (q ^ 4 - q ^ 2, q ^ 3, q ^ 5 - 2*q ^ 3 + q, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, q ^ 4 - q ^ 2, q ^ 5 - 2*q ^ 3 + q)
      (0, 0, q ^ 3, q ^ 4 - q ^ 2, 0, 0)
      (q ^ 3, 0, q ^ 4 - q ^ 2, q ^ 5 - 2*q ^ 3 + q, 0, q ^ 4 - q ^ 2) := by
  rw [blk6S12USD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1USD, blk6S2USD, mk6] <;> ring

theorem octetProj6USD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj6USD q) = heckeFull6 q (blk6S1USD q) (blk6S2USD q) := by
  unfold heckeFull6
  rw [blk6S121USD_eq, blk6S12USD_eq, blk6S21USD_eq]
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj6USD, heckeNorm, blk6S1USD, blk6S2USD, mk6, id6, addTab, subTab] <;> ring

theorem octetProj6USD_idem (q : R) :
    mul6 (octetProj6USD q) (octetProj6USD q) = smulTab (q ^ 4 + q ^ 2 + 1) (octetProj6USD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, octetProj6USD, mk6] <;> ring

theorem octetProj6USD_comm_s1 (q : R) :
    mul6 (octetProj6USD q) (blk6S1USD q) = mul6 (blk6S1USD q) (octetProj6USD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6USD, blk6S1USD, mk6] <;> ring

theorem isoEUSD_intertwines_s1 (q : R) :
    mul366 (isoEUSD q) (blk6S1USD q) = mul336 (uusS1USD q) (isoEUSD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoEUSD, blk6S1USD, uusS1USD, mk6, mk3] <;> ring

theorem isoFUSD_intertwines_s1 (q : R) :
    mul663 (blk6S1USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS1USD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFUSD, blk6S1USD, uusS1USD, mk6, mk3] <;> ring

theorem octetProj6USD_comm_s2 (q : R) :
    mul6 (octetProj6USD q) (blk6S2USD q) = mul6 (blk6S2USD q) (octetProj6USD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6USD, blk6S2USD, mk6] <;> ring

theorem isoEUSD_intertwines_s2 (q : R) :
    mul366 (isoEUSD q) (blk6S2USD q) = mul336 (uusS2USD q) (isoEUSD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoEUSD, blk6S2USD, uusS2USD, mk6, mk3] <;> ring

theorem isoFUSD_intertwines_s2 (q : R) :
    mul663 (blk6S2USD q) (isoFUSD q) = mul633 (isoFUSD q) (uusS2USD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFUSD, blk6S2USD, uusS2USD, mk6, mk3] <;> ring

set_option maxHeartbeats 800000 in
private lemma octetSing6USD_eq (q : R) :
    mul6 (octetProj6USD q) (singlet6USD q) =
      mk6 (q ^ 8 + q ^ 4, q ^ 7, -q ^ 7 - q ^ 3, -q ^ 4, -q ^ 6, q ^ 5)
      (q ^ 7, q ^ 6 + q ^ 4, q ^ 8 - q ^ 6 - q ^ 2, -q ^ 7 - q ^ 3, q ^ 7, -q ^ 6)
      (-q ^ 7 - q ^ 3, -q ^ 6, q ^ 6 + q ^ 2, q ^ 3, q ^ 5, -q ^ 4)
      (-q ^ 8 - q ^ 4 + q ^ 2, -q ^ 7 - q ^ 3, q ^ 3, q ^ 6 + q ^ 4, -q ^ 4, q ^ 3)
      (q ^ 8 - q ^ 6 - q ^ 2, q ^ 7, q ^ 9 - q ^ 7 + q ^ 5 - q ^ 3 + q, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 8 + q ^ 4, -q ^ 7 - q ^ 3)
      (q ^ 9 - q ^ 7 + q ^ 5 - q ^ 3 + q, q ^ 8 - q ^ 6 - q ^ 2, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 3, -q ^ 7 - q ^ 3, q ^ 6 + q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6USD, singlet6USD, subTab, smulTab, id6, mul636, isoFUSD, isoEUSD, mk6] <;> ring

theorem octetSing6USD_idem (q : R) :
    mul6 (mul6 (octetProj6USD q) (singlet6USD q)) (mul6 (octetProj6USD q) (singlet6USD q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6USD q) (singlet6USD q)) := by
  rw [octetSing6USD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

set_option maxHeartbeats 800000 in
private lemma octetTrip6USD_eq (q : R) :
    mul6 (octetProj6USD q) (triplet6USD q) =
      mk6 (q ^ 6 + q ^ 2, -q ^ 3, q ^ 7 + q ^ 3, -q ^ 6, -q ^ 4, -q ^ 5)
      (-q ^ 3, q ^ 6 + q ^ 4, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 7 + q ^ 3, -q ^ 3, -q ^ 4)
      (q ^ 7 + q ^ 3, -q ^ 4, q ^ 8 + q ^ 4, -q ^ 7, -q ^ 5, -q ^ 6)
      (q ^ 8 - q ^ 6 - q ^ 2, q ^ 7 + q ^ 3, -q ^ 7, q ^ 6 + q ^ 4, -q ^ 6, -q ^ 7)
      (-q ^ 8 - q ^ 4 + q ^ 2, -q ^ 3, -q ^ 9 + q ^ 7 - q ^ 5 + q ^ 3 - q, q ^ 8 - q ^ 6 - q ^ 2, q ^ 6 + q ^ 2, q ^ 7 + q ^ 3)
      (-q ^ 9 + q ^ 7 - q ^ 5 + q ^ 3 - q, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 8 - q ^ 6 - q ^ 2, -q ^ 7, q ^ 7 + q ^ 3, q ^ 8 + q ^ 4) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6USD, triplet6USD, subTab, smulTab, id6, mul636, isoFUSD, isoEUSD, mk6] <;> ring

theorem octetTrip6USD_idem (q : R) :
    mul6 (mul6 (octetProj6USD q) (triplet6USD q)) (mul6 (octetProj6USD q) (triplet6USD q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6USD q) (triplet6USD q)) := by
  rw [octetTrip6USD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

private lemma m11USD_eq (q : R) :
    mul6 (blk6S1USD q) (blk6S1USD q) =
      mk6 (q ^ 2, 0, q ^ 3 - q, 0, 0, 0)
      (0, q ^ 2, 0, 0, q ^ 3 - q, 0)
      (q ^ 3 - q, 0, q ^ 4 - q ^ 2 + 1, 0, 0, 0)
      (0, 0, 0, q ^ 4 - q ^ 2 + 1, 0, q ^ 3 - q)
      (0, q ^ 3 - q, 0, 0, q ^ 4 - q ^ 2 + 1, 0)
      (0, 0, 0, q ^ 3 - q, 0, q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma m211USD_eq (q : R) :
    mul6 (blk6S2USD q) (mul6 (blk6S1USD q) (blk6S1USD q)) =
      mk6 (q ^ 4 - q ^ 2, q ^ 3, q ^ 5 - 2*q ^ 3 + q, 0, q ^ 4 - q ^ 2, 0)
      (q ^ 3, 0, q ^ 4 - q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 5 - q ^ 3 + q, 0, q ^ 4 - q ^ 2)
      (q ^ 4 - q ^ 2, 0, q ^ 5 - q ^ 3 + q, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, 0, q ^ 5 - 2*q ^ 3 + q)
      (0, 0, 0, q ^ 4 - q ^ 2, 0, q ^ 3)
      (0, q ^ 4 - q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, q ^ 5 - q ^ 3 + q, q ^ 4 - q ^ 2) := by
  rw [m11USD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma mL3USD_eq (q : R) :
    mul6 (mul6 (blk6S2USD q) (mul6 (blk6S1USD q) (blk6S1USD q))) (blk6S2USD q) =
      mk6 (q ^ 6 - q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, q ^ 5 - q ^ 3)
      (q ^ 5 - q ^ 3, q ^ 4, 0, q ^ 5 - q ^ 3, 0, 0)
      (0, 0, q ^ 6 - q ^ 4 + q ^ 2, q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, q ^ 5 - q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q)
      (0, 0, q ^ 5 - q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 4, q ^ 5 - q ^ 3)
      (q ^ 5 - q ^ 3, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q, q ^ 5 - q ^ 3, 2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2) := by
  rw [m211USD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

/-- Cleared `Lambda` mass (order USD). -/
def massLambdaUSD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6USD q) (singlet6USD q)) (murphy6Of q (blk6S1USD q) (blk6S2USD q) wu wd ws))

theorem massLambdaUSD_eq (q wu wd ws : R) :
    massLambdaUSD q wu wd ws = q ^ 14*ws + q ^ 14*wu + 4*q ^ 12*ws + 2*q ^ 12*wu + 6*q ^ 10*wd + 2*q ^ 10*ws + 2*q ^ 10*wu + 3*q ^ 8*wd + 4*q ^ 8*ws + 3*q ^ 8*wu + 3*q ^ 6*wd + q ^ 6*ws + 2*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massLambdaUSD murphy6Of
  rw [octetSing6USD_eq, mL3USD_eq, m11USD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order USD). -/
def massSigma0USD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6USD q) (triplet6USD q)) (murphy6Of q (blk6S1USD q) (blk6S2USD q) wu wd ws))

theorem massSigma0USD_eq (q wu wd ws : R) :
    massSigma0USD q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*wd + q ^ 12*ws + 2*q ^ 12*wu + 3*q ^ 10*wd + 4*q ^ 10*ws + 3*q ^ 10*wu + 6*q ^ 8*wd + 2*q ^ 8*ws + 2*q ^ 8*wu + 4*q ^ 6*ws + 2*q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massSigma0USD murphy6Of
  rw [octetTrip6USD_eq, mL3USD_eq, m11USD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def s1NUSD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

def s2NUSD (q : R) : Tab 3 3 R := mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

def octetProj3NUSD (q : R) : Tab 3 3 R := mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2) (-q, q ^ 4 + 1, -q ^ 3) (-q ^ 2, -q ^ 3, q ^ 2 + 1)

theorem octetProj3NUSD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3NUSD q) = heckeFull3 q (s1NUSD q) (s2NUSD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3NUSD, heckeNorm, s1NUSD, s2NUSD, mk3, id3, addTab, subTab, mul3] <;> ring

def massNUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NUSD q) (murphy3Of q (s1NUSD q) (s2NUSD q) wu wd))

theorem massNUSD_eq (q wu wd ws : R) :
    massNUSD q wu wd ws = 2*q ^ 14*wu + 6*q ^ 12*wu + 3*q ^ 10*wd + 7*q ^ 10*wu + 6*q ^ 8*wd + 4*q ^ 8*wu + 3*q ^ 6*wd + 3*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massNUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NUSD, s1NUSD, s2NUSD]
  ring

def s1SigUSD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

def s2SigUSD (q : R) : Tab 3 3 R := mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

def octetProj3SigUSD (q : R) : Tab 3 3 R := mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2) (-q, q ^ 4 + 1, -q ^ 3) (-q ^ 2, -q ^ 3, q ^ 2 + 1)

theorem octetProj3SigUSD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3SigUSD q) = heckeFull3 q (s1SigUSD q) (s2SigUSD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3SigUSD, heckeNorm, s1SigUSD, s2SigUSD, mk3, id3, addTab, subTab, mul3] <;> ring

def massSigUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigUSD q) (murphy3Of q (s1SigUSD q) (s2SigUSD q) wu ws))

theorem massSigUSD_eq (q wu wd ws : R) :
    massSigUSD q wu wd ws = 2*q ^ 14*wu + 6*q ^ 12*wu + 3*q ^ 10*ws + 7*q ^ 10*wu + 6*q ^ 8*ws + 4*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massSigUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigUSD, s1SigUSD, s2SigUSD]
  ring

def s1XiUSD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

def s2XiUSD (q : R) : Tab 3 3 R := mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

def octetProj3XiUSD (q : R) : Tab 3 3 R := mk3 (q ^ 2 + 1, -q ^ 3, -q ^ 2) (-q ^ 3, q ^ 4 + 1, -q) (-q ^ 2, -q, q ^ 4 + q ^ 2)

theorem octetProj3XiUSD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3XiUSD q) = heckeFull3 q (s1XiUSD q) (s2XiUSD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3XiUSD, heckeNorm, s1XiUSD, s2XiUSD, mk3, id3, addTab, subTab, mul3] <;> ring

def massXiUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiUSD q) (murphy3Of q (s1XiUSD q) (s2XiUSD q) ws wu))

theorem massXiUSD_eq (q wu wd ws : R) :
    massXiUSD q wu wd ws = q ^ 14*ws + q ^ 14*wu + 5*q ^ 12*ws + q ^ 12*wu + 8*q ^ 10*ws + 2*q ^ 10*wu + 7*q ^ 8*ws + 3*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massXiUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiUSD, s1XiUSD, s2XiUSD]
  ring

theorem xi_minus_nUSD (q a δ : R) :
    massXiUSD q a a (a + δ) - massNUSD q a a (a + δ) =
      q ^ 6*δ*(q ^ 2 + 1)*(q ^ 2 + 3)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1) := by
  simp only [massNUSD_eq, massXiUSD_eq, massLambdaUSD_eq, massSigUSD_eq, massSigma0USD_eq]
  ring

theorem gmoUSD (q a δ : R) :
    2 * (massNUSD q a a (a + δ) + massXiUSD q a a (a + δ)) - 3 * massLambdaUSD q a a (a + δ) - massSigUSD q a a (a + δ) =
      -q ^ 8*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 4) := by
  simp only [massNUSD_eq, massXiUSD_eq, massLambdaUSD_eq, massSigUSD_eq, massSigma0USD_eq]
  ring

theorem sigma0_minus_lambdaUSD (q a δ : R) :
    massSigma0USD q a a (a + δ) - massLambdaUSD q a a (a + δ) =
      -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1) := by
  simp only [massNUSD_eq, massXiUSD_eq, massLambdaUSD_eq, massSigUSD_eq, massSigma0USD_eq]
  ring

private lemma m11RevUSD_eq (q : R) :
    mul6 (inv6 q (blk6S1USD q)) (inv6 q (blk6S1USD q)) =
      mk6 (q ^ 4 - q ^ 2 + 1, 0, -q ^ 3 + q, 0, 0, 0)
      (0, q ^ 4 - q ^ 2 + 1, 0, 0, -q ^ 3 + q, 0)
      (-q ^ 3 + q, 0, q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 2, 0, -q ^ 3 + q)
      (0, -q ^ 3 + q, 0, 0, q ^ 2, 0)
      (0, 0, 0, -q ^ 3 + q, 0, q ^ 4 - q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma m211RevUSD_eq (q : R) :
    mul6 (inv6 q (blk6S2USD q)) (mul6 (inv6 q (blk6S1USD q)) (inv6 q (blk6S1USD q))) =
      mk6 (0, q ^ 5 - q ^ 3 + q, 0, 0, -q ^ 4 + q ^ 2, 0)
      (q ^ 5 - q ^ 3 + q, -q ^ 6 + 2*q ^ 4 - 2*q ^ 2 + 1, -q ^ 4 + q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, 0)
      (q ^ 5 - 2*q ^ 3 + q, 0, -q ^ 4 + q ^ 2, q ^ 3, 0, -q ^ 4 + q ^ 2)
      (-q ^ 4 + q ^ 2, 0, q ^ 3, 0, 0, 0)
      (0, q ^ 5 - 2*q ^ 3 + q, 0, -q ^ 4 + q ^ 2, -q ^ 4 + q ^ 2, q ^ 5 - q ^ 3 + q)
      (0, -q ^ 4 + q ^ 2, 0, 0, q ^ 3, 0) := by
  rw [m11RevUSD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

private lemma mL3RevUSD_eq (q : R) :
    mul6 (mul6 (inv6 q (blk6S2USD q)) (mul6 (inv6 q (blk6S1USD q)) (inv6 q (blk6S1USD q)))) (inv6 q (blk6S2USD q)) =
      mk6 (q ^ 6 - q ^ 4 + q ^ 2, -q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q, 0, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3)
      (-q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (0, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 6 - q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, 0)
      (0, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, q ^ 4, 0, 0)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q, -q ^ 5 + q ^ 3, 0, 2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2, -q ^ 5 + q ^ 3)
      (-q ^ 5 + q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, 0, -q ^ 5 + q ^ 3, q ^ 4) := by
  rw [m211RevUSD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1USD, blk6S2USD, mk6] <;> ring

/-- Cleared `Lambda` mass (order USD, reversed). -/
def massLambdaRevUSD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6USD q) (singlet6USD q)) (murphy6Of q (inv6 q (blk6S1USD q)) (inv6 q (blk6S2USD q)) wu wd ws))

theorem massLambdaRevUSD_eq (q wu wd ws : R) :
    massLambdaRevUSD q wu wd ws = 2*q ^ 14*wd + 2*q ^ 12*wd + q ^ 12*ws + 3*q ^ 12*wu + 3*q ^ 10*wd + 4*q ^ 10*ws + 3*q ^ 10*wu + 2*q ^ 8*wd + 2*q ^ 8*ws + 6*q ^ 8*wu + 2*q ^ 6*wd + 4*q ^ 6*ws + q ^ 4*wd + q ^ 4*ws := by
  unfold massLambdaRevUSD murphy6Of
  rw [octetSing6USD_eq, mL3RevUSD_eq, m11RevUSD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order USD, reversed). -/
def massSigma0RevUSD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6USD q) (triplet6USD q)) (murphy6Of q (inv6 q (blk6S1USD q)) (inv6 q (blk6S2USD q)) wu wd ws))

theorem massSigma0RevUSD_eq (q wu wd ws : R) :
    massSigma0RevUSD q wu wd ws = q ^ 14*wd + q ^ 14*ws + 2*q ^ 12*wd + 4*q ^ 12*ws + 2*q ^ 10*wd + 2*q ^ 10*ws + 6*q ^ 10*wu + 3*q ^ 8*wd + 4*q ^ 8*ws + 3*q ^ 8*wu + 2*q ^ 6*wd + q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*wd := by
  unfold massSigma0RevUSD murphy6Of
  rw [octetTrip6USD_eq, mL3RevUSD_eq, m11RevUSD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def massNRevUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NUSD q) (murphy3Of q (inv3 q (s1NUSD q)) (inv3 q (s2NUSD q)) wu wd))

theorem massNRevUSD_eq (q wu wd ws : R) :
    massNRevUSD q wu wd ws = 2*q ^ 14*wd + 3*q ^ 12*wd + 3*q ^ 12*wu + 3*q ^ 10*wd + 7*q ^ 10*wu + 2*q ^ 8*wd + 8*q ^ 8*wu + q ^ 6*wd + 5*q ^ 6*wu + q ^ 4*wd + q ^ 4*wu := by
  unfold massNRevUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NUSD, s1NUSD, s2NUSD]
  ring

def massSigRevUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigUSD q) (murphy3Of q (inv3 q (s1SigUSD q)) (inv3 q (s2SigUSD q)) wu ws))

theorem massSigRevUSD_eq (q wu wd ws : R) :
    massSigRevUSD q wu wd ws = 2*q ^ 14*ws + 3*q ^ 12*ws + 3*q ^ 12*wu + 3*q ^ 10*ws + 7*q ^ 10*wu + 2*q ^ 8*ws + 8*q ^ 8*wu + q ^ 6*ws + 5*q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massSigRevUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigUSD, s1SigUSD, s2SigUSD]
  ring

def massXiRevUSD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiUSD q) (murphy3Of q (inv3 q (s1XiUSD q)) (inv3 q (s2XiUSD q)) ws wu))

theorem massXiRevUSD_eq (q wu wd ws : R) :
    massXiRevUSD q wu wd ws = 2*q ^ 14*ws + 3*q ^ 12*ws + 3*q ^ 12*wu + 4*q ^ 10*ws + 6*q ^ 10*wu + 7*q ^ 8*ws + 3*q ^ 8*wu + 6*q ^ 6*ws + 2*q ^ 4*ws := by
  unfold massXiRevUSD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiUSD, s1XiUSD, s2XiUSD]
  ring

theorem xi_minus_nRevUSD (q a δ : R) :
    massXiRevUSD q a a (a + δ) - massNRevUSD q a a (a + δ) =
      q ^ 4*δ*(q ^ 2 + 1)*(2*q ^ 8 + q ^ 6 + 3*q ^ 4 + 4*q ^ 2 + 2) := by
  simp only [massNRevUSD_eq, massXiRevUSD_eq, massLambdaRevUSD_eq, massSigRevUSD_eq, massSigma0RevUSD_eq]
  ring

theorem gmoRevUSD (q a δ : R) :
    2 * (massNRevUSD q a a (a + δ) + massXiRevUSD q a a (a + δ)) - 3 * massLambdaRevUSD q a a (a + δ) - massSigRevUSD q a a (a + δ) =
      q ^ 6*δ*(q - 1) ^ 2*(q + 1) ^ 2*(2*q ^ 4 + 4*q ^ 2 - 1) := by
  simp only [massNRevUSD_eq, massXiRevUSD_eq, massLambdaRevUSD_eq, massSigRevUSD_eq, massSigma0RevUSD_eq]
  ring

theorem sigma0_minus_lambdaRevUSD (q a δ : R) :
    massSigma0RevUSD q a a (a + δ) - massLambdaRevUSD q a a (a + δ) =
      q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1) := by
  simp only [massNRevUSD_eq, massXiRevUSD_eq, massLambdaRevUSD_eq, massSigRevUSD_eq, massSigma0RevUSD_eq]
  ring


/-! ## Order tag `DSU` -/

/-- `q σ₁` on `uds` (order DSU). -/
def blk6S1DSU (q : R) : Tab 6 6 R :=
  mk6 (q ^ 2 - 1, 0, q, 0, 0, 0)
      (0, q ^ 2 - 1, 0, 0, q, 0)
      (q, 0, 0, 0, 0, 0)
      (0, 0, 0, 0, 0, q)
      (0, q, 0, 0, 0, 0)
      (0, 0, 0, q, 0, q ^ 2 - 1)

/-- `q σ₂` on `uds` (order DSU). -/
def blk6S2DSU (q : R) : Tab 6 6 R :=
  mk6 (0, q, 0, 0, 0, 0)
      (q, q ^ 2 - 1, 0, 0, 0, 0)
      (0, 0, q ^ 2 - 1, q, 0, 0)
      (0, 0, q, 0, 0, 0)
      (0, 0, 0, 0, q ^ 2 - 1, q)
      (0, 0, 0, 0, q, 0)

/-- `q σ₁` on `uus` (`uus, usu, suu`, order DSU). -/
def uusS1DSU (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

/-- `q σ₂` on `uus` (order DSU). -/
def uusS2DSU (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

/-- Root-`sl₂` raising operator `q · Δ(E_θ) : uds → uus` (order DSU). -/
def isoEDSU (q : R) : Tab 3 6 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q ^ 2
  | 0, 2 => q
  | 1, 0 => -q ^ 3 + q
  | 1, 1 => q ^ 2
  | 1, 3 => q
  | 2, 2 => -q ^ 3 + q
  | 2, 3 => -q ^ 2 + 1
  | 2, 4 => q ^ 2
  | 2, 5 => q
  | _, _ => 0

/-- Root-`sl₂` lowering operator `q² · Δ(F_θ) : uus → uds` (order DSU). -/
def isoFDSU (q : R) : Tab 6 3 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q ^ 2
  | 1, 0 => q ^ 3 - q
  | 1, 1 => q ^ 2
  | 2, 0 => q
  | 3, 1 => q
  | 4, 0 => q ^ 2 - 1
  | 4, 2 => q ^ 2
  | 5, 1 => q ^ 2 - 1
  | 5, 2 => q
  | _, _ => 0

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `uds` (order DSU). -/
def octetProj6DSU (q : R) : Tab 6 6 R :=
  mk6 (q ^ 4 + 1, -q ^ 3 + q, 0, -q ^ 2, -q ^ 2, 0)
      (-q ^ 3 + q, 2*q ^ 2, -q ^ 2, 0, -q ^ 3 + q, -q ^ 2)
      (0, -q ^ 2, q ^ 4 + 1, q ^ 3 - q, 0, -q ^ 2)
      (-q ^ 2, 0, q ^ 3 - q, 2*q ^ 2, -q ^ 2, q ^ 3 - q)
      (-q ^ 2, -q ^ 3 + q, 0, -q ^ 2, q ^ 4 + 1, 0)
      (0, -q ^ 2, -q ^ 2, q ^ 3 - q, 0, q ^ 4 + 1)

def singlet6DSU (q : R) : Tab 6 6 R :=
  subTab (smulTab (q ^ 2 * (q ^ 2 + 1)) id6) (mul636 (isoFDSU q) (isoEDSU q))

def triplet6DSU (q : R) : Tab 6 6 R := mul636 (isoFDSU q) (isoEDSU q)

private lemma blk6S12DSU_eq (q : R) :
    mul6 (blk6S1DSU q) (blk6S2DSU q) =
      mk6 (0, q ^ 3 - q, q ^ 3 - q, q ^ 2, 0, 0)
      (q ^ 3 - q, q ^ 4 - 2*q ^ 2 + 1, 0, 0, q ^ 3 - q, q ^ 2)
      (0, q ^ 2, 0, 0, 0, 0)
      (0, 0, 0, 0, q ^ 2, 0)
      (q ^ 2, q ^ 3 - q, 0, 0, 0, 0)
      (0, 0, q ^ 2, 0, q ^ 3 - q, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma blk6S21DSU_eq (q : R) :
    mul6 (blk6S2DSU q) (blk6S1DSU q) =
      mk6 (0, q ^ 3 - q, 0, 0, q ^ 2, 0)
      (q ^ 3 - q, q ^ 4 - 2*q ^ 2 + 1, q ^ 2, 0, q ^ 3 - q, 0)
      (q ^ 3 - q, 0, 0, 0, 0, q ^ 2)
      (q ^ 2, 0, 0, 0, 0, 0)
      (0, q ^ 3 - q, 0, q ^ 2, 0, q ^ 3 - q)
      (0, q ^ 2, 0, 0, 0, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

/-- The braid relation on the block, in left-bracketed form. -/
theorem braid6DSU (q : R) :
    mul6 (mul6 (blk6S1DSU q) (blk6S2DSU q)) (blk6S1DSU q) =
      mul6 (mul6 (blk6S2DSU q) (blk6S1DSU q)) (blk6S2DSU q) := by
  rw [blk6S12DSU_eq, blk6S21DSU_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma blk6S121DSU_eq (q : R) :
    mul6 (mul6 (blk6S1DSU q) (blk6S2DSU q)) (blk6S1DSU q) =
      mk6 (q ^ 4 - q ^ 2, q ^ 5 - 2*q ^ 3 + q, 0, 0, q ^ 4 - q ^ 2, q ^ 3)
      (q ^ 5 - 2*q ^ 3 + q, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, q ^ 4 - q ^ 2, q ^ 3, q ^ 5 - 2*q ^ 3 + q, q ^ 4 - q ^ 2)
      (0, q ^ 4 - q ^ 2, 0, 0, q ^ 3, 0)
      (0, q ^ 3, 0, 0, 0, 0)
      (q ^ 4 - q ^ 2, q ^ 5 - 2*q ^ 3 + q, q ^ 3, 0, q ^ 4 - q ^ 2, 0)
      (q ^ 3, q ^ 4 - q ^ 2, 0, 0, 0, 0) := by
  rw [blk6S12DSU_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

theorem octetProj6DSU_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj6DSU q) = heckeFull6 q (blk6S1DSU q) (blk6S2DSU q) := by
  unfold heckeFull6
  rw [blk6S121DSU_eq, blk6S12DSU_eq, blk6S21DSU_eq]
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj6DSU, heckeNorm, blk6S1DSU, blk6S2DSU, mk6, id6, addTab, subTab] <;> ring

theorem octetProj6DSU_idem (q : R) :
    mul6 (octetProj6DSU q) (octetProj6DSU q) = smulTab (q ^ 4 + q ^ 2 + 1) (octetProj6DSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, octetProj6DSU, mk6] <;> ring

theorem octetProj6DSU_comm_s1 (q : R) :
    mul6 (octetProj6DSU q) (blk6S1DSU q) = mul6 (blk6S1DSU q) (octetProj6DSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6DSU, blk6S1DSU, mk6] <;> ring

theorem isoEDSU_intertwines_s1 (q : R) :
    mul366 (isoEDSU q) (blk6S1DSU q) = mul336 (uusS1DSU q) (isoEDSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoEDSU, blk6S1DSU, uusS1DSU, mk6, mk3] <;> ring

theorem isoFDSU_intertwines_s1 (q : R) :
    mul663 (blk6S1DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS1DSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFDSU, blk6S1DSU, uusS1DSU, mk6, mk3] <;> ring

theorem octetProj6DSU_comm_s2 (q : R) :
    mul6 (octetProj6DSU q) (blk6S2DSU q) = mul6 (blk6S2DSU q) (octetProj6DSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6DSU, blk6S2DSU, mk6] <;> ring

theorem isoEDSU_intertwines_s2 (q : R) :
    mul366 (isoEDSU q) (blk6S2DSU q) = mul336 (uusS2DSU q) (isoEDSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoEDSU, blk6S2DSU, uusS2DSU, mk6, mk3] <;> ring

theorem isoFDSU_intertwines_s2 (q : R) :
    mul663 (blk6S2DSU q) (isoFDSU q) = mul633 (isoFDSU q) (uusS2DSU q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFDSU, blk6S2DSU, uusS2DSU, mk6, mk3] <;> ring

set_option maxHeartbeats 800000 in
private lemma octetSing6DSU_eq (q : R) :
    mul6 (octetProj6DSU q) (singlet6DSU q) =
      mk6 (q ^ 6 + q ^ 2, q ^ 3, -q ^ 7 - q ^ 3, -q ^ 6, -q ^ 4, q ^ 5)
      (q ^ 3, q ^ 6 + q ^ 4, -q ^ 8 - q ^ 4 + q ^ 2, -q ^ 7 - q ^ 3, q ^ 3, -q ^ 4)
      (-q ^ 7 - q ^ 3, -q ^ 4, q ^ 8 + q ^ 4, q ^ 7, q ^ 5, -q ^ 6)
      (q ^ 8 - q ^ 6 - q ^ 2, -q ^ 7 - q ^ 3, q ^ 7, q ^ 6 + q ^ 4, -q ^ 6, q ^ 7)
      (-q ^ 8 - q ^ 4 + q ^ 2, q ^ 3, q ^ 9 - q ^ 7 + q ^ 5 - q ^ 3 + q, q ^ 8 - q ^ 6 - q ^ 2, q ^ 6 + q ^ 2, -q ^ 7 - q ^ 3)
      (q ^ 9 - q ^ 7 + q ^ 5 - q ^ 3 + q, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 8 - q ^ 6 - q ^ 2, q ^ 7, -q ^ 7 - q ^ 3, q ^ 8 + q ^ 4) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6DSU, singlet6DSU, subTab, smulTab, id6, mul636, isoFDSU, isoEDSU, mk6] <;> ring

theorem octetSing6DSU_idem (q : R) :
    mul6 (mul6 (octetProj6DSU q) (singlet6DSU q)) (mul6 (octetProj6DSU q) (singlet6DSU q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6DSU q) (singlet6DSU q)) := by
  rw [octetSing6DSU_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

set_option maxHeartbeats 800000 in
private lemma octetTrip6DSU_eq (q : R) :
    mul6 (octetProj6DSU q) (triplet6DSU q) =
      mk6 (q ^ 8 + q ^ 4, -q ^ 7, q ^ 7 + q ^ 3, -q ^ 4, -q ^ 6, -q ^ 5)
      (-q ^ 7, q ^ 6 + q ^ 4, q ^ 8 - q ^ 6 - q ^ 2, q ^ 7 + q ^ 3, -q ^ 7, -q ^ 6)
      (q ^ 7 + q ^ 3, -q ^ 6, q ^ 6 + q ^ 2, -q ^ 3, -q ^ 5, -q ^ 4)
      (-q ^ 8 - q ^ 4 + q ^ 2, q ^ 7 + q ^ 3, -q ^ 3, q ^ 6 + q ^ 4, -q ^ 4, -q ^ 3)
      (q ^ 8 - q ^ 6 - q ^ 2, -q ^ 7, -q ^ 9 + q ^ 7 - q ^ 5 + q ^ 3 - q, -q ^ 8 - q ^ 4 + q ^ 2, q ^ 8 + q ^ 4, q ^ 7 + q ^ 3)
      (-q ^ 9 + q ^ 7 - q ^ 5 + q ^ 3 - q, q ^ 8 - q ^ 6 - q ^ 2, -q ^ 8 - q ^ 4 + q ^ 2, -q ^ 3, q ^ 7 + q ^ 3, q ^ 6 + q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6DSU, triplet6DSU, subTab, smulTab, id6, mul636, isoFDSU, isoEDSU, mk6] <;> ring

theorem octetTrip6DSU_idem (q : R) :
    mul6 (mul6 (octetProj6DSU q) (triplet6DSU q)) (mul6 (octetProj6DSU q) (triplet6DSU q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6DSU q) (triplet6DSU q)) := by
  rw [octetTrip6DSU_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

private lemma m11DSU_eq (q : R) :
    mul6 (blk6S1DSU q) (blk6S1DSU q) =
      mk6 (q ^ 4 - q ^ 2 + 1, 0, q ^ 3 - q, 0, 0, 0)
      (0, q ^ 4 - q ^ 2 + 1, 0, 0, q ^ 3 - q, 0)
      (q ^ 3 - q, 0, q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 2, 0, q ^ 3 - q)
      (0, q ^ 3 - q, 0, 0, q ^ 2, 0)
      (0, 0, 0, q ^ 3 - q, 0, q ^ 4 - q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma m211DSU_eq (q : R) :
    mul6 (blk6S2DSU q) (mul6 (blk6S1DSU q) (blk6S1DSU q)) =
      mk6 (0, q ^ 5 - q ^ 3 + q, 0, 0, q ^ 4 - q ^ 2, 0)
      (q ^ 5 - q ^ 3 + q, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, q ^ 4 - q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, 0)
      (q ^ 5 - 2*q ^ 3 + q, 0, q ^ 4 - q ^ 2, q ^ 3, 0, q ^ 4 - q ^ 2)
      (q ^ 4 - q ^ 2, 0, q ^ 3, 0, 0, 0)
      (0, q ^ 5 - 2*q ^ 3 + q, 0, q ^ 4 - q ^ 2, q ^ 4 - q ^ 2, q ^ 5 - q ^ 3 + q)
      (0, q ^ 4 - q ^ 2, 0, 0, q ^ 3, 0) := by
  rw [m11DSU_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma mL3DSU_eq (q : R) :
    mul6 (mul6 (blk6S2DSU q) (mul6 (blk6S1DSU q) (blk6S1DSU q))) (blk6S2DSU q) =
      mk6 (q ^ 6 - q ^ 4 + q ^ 2, q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, 0, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 5 - q ^ 3)
      (q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (0, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 6 - q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, q ^ 5 - q ^ 3, 0)
      (0, q ^ 5 - q ^ 3, q ^ 5 - q ^ 3, q ^ 4, 0, 0)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q, q ^ 5 - q ^ 3, 0, 2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2, q ^ 5 - q ^ 3)
      (q ^ 5 - q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, 0, q ^ 5 - q ^ 3, q ^ 4) := by
  rw [m211DSU_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

/-- Cleared `Lambda` mass (order DSU). -/
def massLambdaDSU (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6DSU q) (singlet6DSU q)) (murphy6Of q (blk6S1DSU q) (blk6S2DSU q) wu wd ws))

theorem massLambdaDSU_eq (q wu wd ws : R) :
    massLambdaDSU q wu wd ws = q ^ 14*wd + q ^ 14*ws + 2*q ^ 12*wd + 4*q ^ 12*ws + 2*q ^ 10*wd + 2*q ^ 10*ws + 6*q ^ 10*wu + 3*q ^ 8*wd + 4*q ^ 8*ws + 3*q ^ 8*wu + 2*q ^ 6*wd + q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*wd := by
  unfold massLambdaDSU murphy6Of
  rw [octetSing6DSU_eq, mL3DSU_eq, m11DSU_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order DSU). -/
def massSigma0DSU (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6DSU q) (triplet6DSU q)) (murphy6Of q (blk6S1DSU q) (blk6S2DSU q) wu wd ws))

theorem massSigma0DSU_eq (q wu wd ws : R) :
    massSigma0DSU q wu wd ws = 2*q ^ 14*wd + 2*q ^ 12*wd + q ^ 12*ws + 3*q ^ 12*wu + 3*q ^ 10*wd + 4*q ^ 10*ws + 3*q ^ 10*wu + 2*q ^ 8*wd + 2*q ^ 8*ws + 6*q ^ 8*wu + 2*q ^ 6*wd + 4*q ^ 6*ws + q ^ 4*wd + q ^ 4*ws := by
  unfold massSigma0DSU murphy6Of
  rw [octetTrip6DSU_eq, mL3DSU_eq, m11DSU_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def s1NDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

def s2NDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

def octetProj3NDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2 + 1, -q ^ 3, -q ^ 2) (-q ^ 3, q ^ 4 + 1, -q) (-q ^ 2, -q, q ^ 4 + q ^ 2)

theorem octetProj3NDSU_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3NDSU q) = heckeFull3 q (s1NDSU q) (s2NDSU q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3NDSU, heckeNorm, s1NDSU, s2NDSU, mk3, id3, addTab, subTab, mul3] <;> ring

def massNDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NDSU q) (murphy3Of q (s1NDSU q) (s2NDSU q) wu wd))

theorem massNDSU_eq (q wu wd ws : R) :
    massNDSU q wu wd ws = q ^ 14*wd + q ^ 14*wu + q ^ 12*wd + 5*q ^ 12*wu + 2*q ^ 10*wd + 8*q ^ 10*wu + 3*q ^ 8*wd + 7*q ^ 8*wu + 3*q ^ 6*wd + 3*q ^ 6*wu + 2*q ^ 4*wd := by
  unfold massNDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NDSU, s1NDSU, s2NDSU]
  ring

def s1SigDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

def s2SigDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

def octetProj3SigDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2 + 1, -q ^ 3, -q ^ 2) (-q ^ 3, q ^ 4 + 1, -q) (-q ^ 2, -q, q ^ 4 + q ^ 2)

theorem octetProj3SigDSU_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3SigDSU q) = heckeFull3 q (s1SigDSU q) (s2SigDSU q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3SigDSU, heckeNorm, s1SigDSU, s2SigDSU, mk3, id3, addTab, subTab, mul3] <;> ring

def massSigDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigDSU q) (murphy3Of q (s1SigDSU q) (s2SigDSU q) wu ws))

theorem massSigDSU_eq (q wu wd ws : R) :
    massSigDSU q wu wd ws = q ^ 14*ws + q ^ 14*wu + q ^ 12*ws + 5*q ^ 12*wu + 2*q ^ 10*ws + 8*q ^ 10*wu + 3*q ^ 8*ws + 7*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*ws := by
  unfold massSigDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigDSU, s1SigDSU, s2SigDSU]
  ring

def s1XiDSU (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

def s2XiDSU (q : R) : Tab 3 3 R := mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

def octetProj3XiDSU (q : R) : Tab 3 3 R := mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2) (-q, q ^ 4 + 1, -q ^ 3) (-q ^ 2, -q ^ 3, q ^ 2 + 1)

theorem octetProj3XiDSU_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3XiDSU q) = heckeFull3 q (s1XiDSU q) (s2XiDSU q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3XiDSU, heckeNorm, s1XiDSU, s2XiDSU, mk3, id3, addTab, subTab, mul3] <;> ring

def massXiDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiDSU q) (murphy3Of q (s1XiDSU q) (s2XiDSU q) ws wu))

theorem massXiDSU_eq (q wu wd ws : R) :
    massXiDSU q wu wd ws = 2*q ^ 14*ws + 6*q ^ 12*ws + 7*q ^ 10*ws + 3*q ^ 10*wu + 4*q ^ 8*ws + 6*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*ws := by
  unfold massXiDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiDSU, s1XiDSU, s2XiDSU]
  ring

theorem xi_minus_nDSU (q a δ : R) :
    massXiDSU q a a (a + δ) - massNDSU q a a (a + δ) =
      q ^ 4*δ*(q ^ 2 + 1)*(2*q ^ 8 + 4*q ^ 6 + 3*q ^ 4 + q ^ 2 + 2) := by
  simp only [massNDSU_eq, massXiDSU_eq, massLambdaDSU_eq, massSigDSU_eq, massSigma0DSU_eq]
  ring

theorem gmoDSU (q a δ : R) :
    2 * (massNDSU q a a (a + δ) + massXiDSU q a a (a + δ)) - 3 * massLambdaDSU q a a (a + δ) - massSigDSU q a a (a + δ) =
      -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 4 - 4*q ^ 2 - 2) := by
  simp only [massNDSU_eq, massXiDSU_eq, massLambdaDSU_eq, massSigDSU_eq, massSigma0DSU_eq]
  ring

theorem sigma0_minus_lambdaDSU (q a δ : R) :
    massSigma0DSU q a a (a + δ) - massLambdaDSU q a a (a + δ) =
      -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1) := by
  simp only [massNDSU_eq, massXiDSU_eq, massLambdaDSU_eq, massSigDSU_eq, massSigma0DSU_eq]
  ring

private lemma m11RevDSU_eq (q : R) :
    mul6 (inv6 q (blk6S1DSU q)) (inv6 q (blk6S1DSU q)) =
      mk6 (q ^ 2, 0, -q ^ 3 + q, 0, 0, 0)
      (0, q ^ 2, 0, 0, -q ^ 3 + q, 0)
      (-q ^ 3 + q, 0, q ^ 4 - q ^ 2 + 1, 0, 0, 0)
      (0, 0, 0, q ^ 4 - q ^ 2 + 1, 0, -q ^ 3 + q)
      (0, -q ^ 3 + q, 0, 0, q ^ 4 - q ^ 2 + 1, 0)
      (0, 0, 0, -q ^ 3 + q, 0, q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma m211RevDSU_eq (q : R) :
    mul6 (inv6 q (blk6S2DSU q)) (mul6 (inv6 q (blk6S1DSU q)) (inv6 q (blk6S1DSU q))) =
      mk6 (-q ^ 4 + q ^ 2, q ^ 3, q ^ 5 - 2*q ^ 3 + q, 0, -q ^ 4 + q ^ 2, 0)
      (q ^ 3, 0, -q ^ 4 + q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 5 - q ^ 3 + q, 0, -q ^ 4 + q ^ 2)
      (-q ^ 4 + q ^ 2, 0, q ^ 5 - q ^ 3 + q, -q ^ 6 + 2*q ^ 4 - 2*q ^ 2 + 1, 0, q ^ 5 - 2*q ^ 3 + q)
      (0, 0, 0, -q ^ 4 + q ^ 2, 0, q ^ 3)
      (0, -q ^ 4 + q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, q ^ 5 - q ^ 3 + q, -q ^ 4 + q ^ 2) := by
  rw [m11RevDSU_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

private lemma mL3RevDSU_eq (q : R) :
    mul6 (mul6 (inv6 q (blk6S2DSU q)) (mul6 (inv6 q (blk6S1DSU q)) (inv6 q (blk6S1DSU q)))) (inv6 q (blk6S2DSU q)) =
      mk6 (q ^ 6 - q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, -q ^ 5 + q ^ 3)
      (-q ^ 5 + q ^ 3, q ^ 4, 0, -q ^ 5 + q ^ 3, 0, 0)
      (0, 0, q ^ 6 - q ^ 4 + q ^ 2, -q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q, -q ^ 5 + q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3, -q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q)
      (0, 0, -q ^ 5 + q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 4, -q ^ 5 + q ^ 3)
      (-q ^ 5 + q ^ 3, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q, -q ^ 5 + q ^ 3, 2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2) := by
  rw [m211RevDSU_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1DSU, blk6S2DSU, mk6] <;> ring

/-- Cleared `Lambda` mass (order DSU, reversed). -/
def massLambdaRevDSU (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6DSU q) (singlet6DSU q)) (murphy6Of q (inv6 q (blk6S1DSU q)) (inv6 q (blk6S2DSU q)) wu wd ws))

theorem massLambdaRevDSU_eq (q wu wd ws : R) :
    massLambdaRevDSU q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*wd + q ^ 12*ws + 2*q ^ 12*wu + 3*q ^ 10*wd + 4*q ^ 10*ws + 3*q ^ 10*wu + 6*q ^ 8*wd + 2*q ^ 8*ws + 2*q ^ 8*wu + 4*q ^ 6*ws + 2*q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massLambdaRevDSU murphy6Of
  rw [octetSing6DSU_eq, mL3RevDSU_eq, m11RevDSU_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order DSU, reversed). -/
def massSigma0RevDSU (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6DSU q) (triplet6DSU q)) (murphy6Of q (inv6 q (blk6S1DSU q)) (inv6 q (blk6S2DSU q)) wu wd ws))

theorem massSigma0RevDSU_eq (q wu wd ws : R) :
    massSigma0RevDSU q wu wd ws = q ^ 14*ws + q ^ 14*wu + 4*q ^ 12*ws + 2*q ^ 12*wu + 6*q ^ 10*wd + 2*q ^ 10*ws + 2*q ^ 10*wu + 3*q ^ 8*wd + 4*q ^ 8*ws + 3*q ^ 8*wu + 3*q ^ 6*wd + q ^ 6*ws + 2*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massSigma0RevDSU murphy6Of
  rw [octetTrip6DSU_eq, mL3RevDSU_eq, m11RevDSU_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def massNRevDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NDSU q) (murphy3Of q (inv3 q (s1NDSU q)) (inv3 q (s2NDSU q)) wu wd))

theorem massNRevDSU_eq (q wu wd ws : R) :
    massNRevDSU q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*wd + 3*q ^ 12*wu + 6*q ^ 10*wd + 4*q ^ 10*wu + 3*q ^ 8*wd + 7*q ^ 8*wu + 6*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massNRevDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NDSU, s1NDSU, s2NDSU]
  ring

def massSigRevDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigDSU q) (murphy3Of q (inv3 q (s1SigDSU q)) (inv3 q (s2SigDSU q)) wu ws))

theorem massSigRevDSU_eq (q wu wd ws : R) :
    massSigRevDSU q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*ws + 3*q ^ 12*wu + 6*q ^ 10*ws + 4*q ^ 10*wu + 3*q ^ 8*ws + 7*q ^ 8*wu + 6*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massSigRevDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigDSU, s1SigDSU, s2SigDSU]
  ring

def massXiRevDSU (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiDSU q) (murphy3Of q (inv3 q (s1XiDSU q)) (inv3 q (s2XiDSU q)) ws wu))

theorem massXiRevDSU_eq (q wu wd ws : R) :
    massXiRevDSU q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*ws + 3*q ^ 12*wu + 7*q ^ 10*ws + 3*q ^ 10*wu + 8*q ^ 8*ws + 2*q ^ 8*wu + 5*q ^ 6*ws + q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massXiRevDSU murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiDSU, s1XiDSU, s2XiDSU]
  ring

theorem xi_minus_nRevDSU (q a δ : R) :
    massXiRevDSU q a a (a + δ) - massNRevDSU q a a (a + δ) =
      q ^ 4*δ*(q ^ 2 + 1)*(3*q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1) := by
  simp only [massNRevDSU_eq, massXiRevDSU_eq, massLambdaRevDSU_eq, massSigRevDSU_eq, massSigma0RevDSU_eq]
  ring

theorem gmoRevDSU (q a δ : R) :
    2 * (massNRevDSU q a a (a + δ) + massXiRevDSU q a a (a + δ)) - 3 * massLambdaRevDSU q a a (a + δ) - massSigRevDSU q a a (a + δ) =
      -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(4*q ^ 2 + 1) := by
  simp only [massNRevDSU_eq, massXiRevDSU_eq, massLambdaRevDSU_eq, massSigRevDSU_eq, massSigma0RevDSU_eq]
  ring

theorem sigma0_minus_lambdaRevDSU (q a δ : R) :
    massSigma0RevDSU q a a (a + δ) - massLambdaRevDSU q a a (a + δ) =
      q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 4 + 1)*(q ^ 4 + 4*q ^ 2 + 1) := by
  simp only [massNRevDSU_eq, massXiRevDSU_eq, massLambdaRevDSU_eq, massSigRevDSU_eq, massSigma0RevDSU_eq]
  ring

/-! ## Order tag `SUD` -/

/-- `q σ₁` on `uds` (order SUD). -/
def blk6S1SUD (q : R) : Tab 6 6 R :=
  mk6 (0, 0, q, 0, 0, 0)
      (0, q ^ 2 - 1, 0, 0, q, 0)
      (q, 0, q ^ 2 - 1, 0, 0, 0)
      (0, 0, 0, q ^ 2 - 1, 0, q)
      (0, q, 0, 0, 0, 0)
      (0, 0, 0, q, 0, 0)

/-- `q σ₂` on `uds` (order SUD). -/
def blk6S2SUD (q : R) : Tab 6 6 R :=
  mk6 (q ^ 2 - 1, q, 0, 0, 0, 0)
      (q, 0, 0, 0, 0, 0)
      (0, 0, q ^ 2 - 1, q, 0, 0)
      (0, 0, q, 0, 0, 0)
      (0, 0, 0, 0, 0, q)
      (0, 0, 0, 0, q, q ^ 2 - 1)

/-- `q σ₁` on `uus` (`uus, usu, suu`, order SUD). -/
def uusS1SUD (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

/-- `q σ₂` on `uus` (order SUD). -/
def uusS2SUD (q : R) : Tab 3 3 R :=
  mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

/-- Root-`sl₂` raising operator `q · Δ(E_θ) : uds → uus` (order SUD). -/
def isoESUD (q : R) : Tab 3 6 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q
  | 0, 2 => q ^ 2
  | 1, 1 => q
  | 1, 3 => q ^ 2
  | 2, 4 => q
  | 2, 5 => q ^ 2
  | _, _ => 0

/-- Root-`sl₂` lowering operator `q² · Δ(F_θ) : uus → uds` (order SUD). -/
def isoFSUD (q : R) : Tab 6 3 R :=
  fun i j =>
  match i.val, j.val with
  | 0, 0 => q
  | 1, 1 => q
  | 2, 0 => q ^ 2
  | 3, 1 => q ^ 2
  | 4, 2 => q
  | 5, 2 => q ^ 2
  | _, _ => 0

/-- Reduced (`(q⁴ + q² + 1) ×`) octet projector on `uds` (order SUD). -/
def octetProj6SUD (q : R) : Tab 6 6 R :=
  mk6 (q ^ 4 + 1, 0, -q ^ 3 + q, -q ^ 2, -q ^ 2, 0)
      (0, q ^ 4 + 1, -q ^ 2, 0, q ^ 3 - q, -q ^ 2)
      (-q ^ 3 + q, -q ^ 2, 2*q ^ 2, -q ^ 3 + q, 0, -q ^ 2)
      (-q ^ 2, 0, -q ^ 3 + q, q ^ 4 + 1, -q ^ 2, 0)
      (-q ^ 2, q ^ 3 - q, 0, -q ^ 2, 2*q ^ 2, q ^ 3 - q)
      (0, -q ^ 2, -q ^ 2, 0, q ^ 3 - q, q ^ 4 + 1)

def singlet6SUD (q : R) : Tab 6 6 R :=
  subTab (smulTab (q ^ 2 * (q ^ 2 + 1)) id6) (mul636 (isoFSUD q) (isoESUD q))

def triplet6SUD (q : R) : Tab 6 6 R := mul636 (isoFSUD q) (isoESUD q)

private lemma blk6S12SUD_eq (q : R) :
    mul6 (blk6S1SUD q) (blk6S2SUD q) =
      mk6 (0, 0, q ^ 3 - q, q ^ 2, 0, 0)
      (q ^ 3 - q, 0, 0, 0, 0, q ^ 2)
      (q ^ 3 - q, q ^ 2, q ^ 4 - 2*q ^ 2 + 1, q ^ 3 - q, 0, 0)
      (0, 0, q ^ 3 - q, 0, q ^ 2, q ^ 3 - q)
      (q ^ 2, 0, 0, 0, 0, 0)
      (0, 0, q ^ 2, 0, 0, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma blk6S21SUD_eq (q : R) :
    mul6 (blk6S2SUD q) (blk6S1SUD q) =
      mk6 (0, q ^ 3 - q, q ^ 3 - q, 0, q ^ 2, 0)
      (0, 0, q ^ 2, 0, 0, 0)
      (q ^ 3 - q, 0, q ^ 4 - 2*q ^ 2 + 1, q ^ 3 - q, 0, q ^ 2)
      (q ^ 2, 0, q ^ 3 - q, 0, 0, 0)
      (0, 0, 0, q ^ 2, 0, 0)
      (0, q ^ 2, 0, q ^ 3 - q, 0, 0) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

/-- The braid relation on the block, in left-bracketed form. -/
theorem braid6SUD (q : R) :
    mul6 (mul6 (blk6S1SUD q) (blk6S2SUD q)) (blk6S1SUD q) =
      mul6 (mul6 (blk6S2SUD q) (blk6S1SUD q)) (blk6S2SUD q) := by
  rw [blk6S12SUD_eq, blk6S21SUD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma blk6S121SUD_eq (q : R) :
    mul6 (mul6 (blk6S1SUD q) (blk6S2SUD q)) (blk6S1SUD q) =
      mk6 (q ^ 4 - q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, q ^ 4 - q ^ 2, 0, q ^ 3)
      (0, 0, q ^ 4 - q ^ 2, q ^ 3, 0, 0)
      (q ^ 5 - 2*q ^ 3 + q, q ^ 4 - q ^ 2, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, q ^ 5 - 2*q ^ 3 + q, q ^ 3, q ^ 4 - q ^ 2)
      (q ^ 4 - q ^ 2, q ^ 3, q ^ 5 - 2*q ^ 3 + q, q ^ 4 - q ^ 2, 0, 0)
      (0, 0, q ^ 3, 0, 0, 0)
      (q ^ 3, 0, q ^ 4 - q ^ 2, 0, 0, 0) := by
  rw [blk6S12SUD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

theorem octetProj6SUD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj6SUD q) = heckeFull6 q (blk6S1SUD q) (blk6S2SUD q) := by
  unfold heckeFull6
  rw [blk6S121SUD_eq, blk6S12SUD_eq, blk6S21SUD_eq]
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj6SUD, heckeNorm, blk6S1SUD, blk6S2SUD, mk6, id6, addTab, subTab] <;> ring

theorem octetProj6SUD_idem (q : R) :
    mul6 (octetProj6SUD q) (octetProj6SUD q) = smulTab (q ^ 4 + q ^ 2 + 1) (octetProj6SUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, octetProj6SUD, mk6] <;> ring

theorem octetProj6SUD_comm_s1 (q : R) :
    mul6 (octetProj6SUD q) (blk6S1SUD q) = mul6 (blk6S1SUD q) (octetProj6SUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6SUD, blk6S1SUD, mk6] <;> ring

theorem isoESUD_intertwines_s1 (q : R) :
    mul366 (isoESUD q) (blk6S1SUD q) = mul336 (uusS1SUD q) (isoESUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoESUD, blk6S1SUD, uusS1SUD, mk6, mk3] <;> ring

theorem isoFSUD_intertwines_s1 (q : R) :
    mul663 (blk6S1SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS1SUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFSUD, blk6S1SUD, uusS1SUD, mk6, mk3] <;> ring

theorem octetProj6SUD_comm_s2 (q : R) :
    mul6 (octetProj6SUD q) (blk6S2SUD q) = mul6 (blk6S2SUD q) (octetProj6SUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6SUD, blk6S2SUD, mk6] <;> ring

theorem isoESUD_intertwines_s2 (q : R) :
    mul366 (isoESUD q) (blk6S2SUD q) = mul336 (uusS2SUD q) (isoESUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul366, mul336, isoESUD, blk6S2SUD, uusS2SUD, mk6, mk3] <;> ring

theorem isoFSUD_intertwines_s2 (q : R) :
    mul663 (blk6S2SUD q) (isoFSUD q) = mul633 (isoFSUD q) (uusS2SUD q) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul663, mul633, isoFSUD, blk6S2SUD, uusS2SUD, mk6, mk3] <;> ring

private lemma octetSing6SUD_eq (q : R) :
    mul6 (octetProj6SUD q) (singlet6SUD q) =
      mk6 (q ^ 8 + q ^ 6, q ^ 5, -q ^ 7 - q ^ 5, -q ^ 4, -q ^ 6, q ^ 5)
      (q ^ 5, q ^ 8 + q ^ 4, -q ^ 4, -q ^ 7 - q ^ 3, q ^ 7, -q ^ 6)
      (-q ^ 7 - q ^ 5, -q ^ 4, q ^ 6 + q ^ 4, q ^ 3, q ^ 5, -q ^ 4)
      (-q ^ 4, -q ^ 7 - q ^ 3, q ^ 3, q ^ 6 + q ^ 2, -q ^ 6, q ^ 5)
      (-q ^ 6, q ^ 7, q ^ 5, -q ^ 6, q ^ 6 + q ^ 4, -q ^ 5 - q ^ 3)
      (q ^ 5, -q ^ 6, -q ^ 4, q ^ 5, -q ^ 5 - q ^ 3, q ^ 4 + q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6SUD, singlet6SUD, subTab, smulTab, id6, mul636, isoFSUD, isoESUD, mk6] <;> ring

theorem octetSing6SUD_idem (q : R) :
    mul6 (mul6 (octetProj6SUD q) (singlet6SUD q)) (mul6 (octetProj6SUD q) (singlet6SUD q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6SUD q) (singlet6SUD q)) := by
  rw [octetSing6SUD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

private lemma octetTrip6SUD_eq (q : R) :
    mul6 (octetProj6SUD q) (triplet6SUD q) =
      mk6 (q ^ 4 + q ^ 2, -q ^ 5, q ^ 5 + q ^ 3, -q ^ 6, -q ^ 4, -q ^ 5)
      (-q ^ 5, q ^ 6 + q ^ 2, -q ^ 6, q ^ 7 + q ^ 3, -q ^ 3, -q ^ 4)
      (q ^ 5 + q ^ 3, -q ^ 6, q ^ 6 + q ^ 4, -q ^ 7, -q ^ 5, -q ^ 6)
      (-q ^ 6, q ^ 7 + q ^ 3, -q ^ 7, q ^ 8 + q ^ 4, -q ^ 4, -q ^ 5)
      (-q ^ 4, -q ^ 3, -q ^ 5, -q ^ 4, q ^ 6 + q ^ 4, q ^ 7 + q ^ 5)
      (-q ^ 5, -q ^ 4, -q ^ 6, -q ^ 5, q ^ 7 + q ^ 5, q ^ 8 + q ^ 6) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, octetProj6SUD, triplet6SUD, subTab, smulTab, id6, mul636, isoFSUD, isoESUD, mk6] <;> ring

theorem octetTrip6SUD_idem (q : R) :
    mul6 (mul6 (octetProj6SUD q) (triplet6SUD q)) (mul6 (octetProj6SUD q) (triplet6SUD q)) =
      smulTab (q ^ 2*(q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) (mul6 (octetProj6SUD q) (triplet6SUD q)) := by
  rw [octetTrip6SUD_eq]
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, smulTab, mk6] <;> ring

private lemma m11SUD_eq (q : R) :
    mul6 (blk6S1SUD q) (blk6S1SUD q) =
      mk6 (q ^ 2, 0, q ^ 3 - q, 0, 0, 0)
      (0, q ^ 4 - q ^ 2 + 1, 0, 0, q ^ 3 - q, 0)
      (q ^ 3 - q, 0, q ^ 4 - q ^ 2 + 1, 0, 0, 0)
      (0, 0, 0, q ^ 4 - q ^ 2 + 1, 0, q ^ 3 - q)
      (0, q ^ 3 - q, 0, 0, q ^ 2, 0)
      (0, 0, 0, q ^ 3 - q, 0, q ^ 2) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma m211SUD_eq (q : R) :
    mul6 (blk6S2SUD q) (mul6 (blk6S1SUD q) (blk6S1SUD q)) =
      mk6 (q ^ 4 - q ^ 2, q ^ 5 - q ^ 3 + q, q ^ 5 - 2*q ^ 3 + q, 0, q ^ 4 - q ^ 2, 0)
      (q ^ 3, 0, q ^ 4 - q ^ 2, 0, 0, 0)
      (q ^ 5 - 2*q ^ 3 + q, 0, q ^ 6 - 2*q ^ 4 + 2*q ^ 2 - 1, q ^ 5 - q ^ 3 + q, 0, q ^ 4 - q ^ 2)
      (q ^ 4 - q ^ 2, 0, q ^ 5 - q ^ 3 + q, 0, 0, 0)
      (0, 0, 0, q ^ 4 - q ^ 2, 0, q ^ 3)
      (0, q ^ 4 - q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, q ^ 3, q ^ 4 - q ^ 2) := by
  rw [m11SUD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma mL3SUD_eq (q : R) :
    mul6 (mul6 (blk6S2SUD q) (mul6 (blk6S1SUD q) (blk6S1SUD q))) (blk6S2SUD q) =
      mk6 (2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2, q ^ 5 - q ^ 3, q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, q ^ 5 - q ^ 3)
      (q ^ 5 - q ^ 3, q ^ 4, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, 0, 0)
      (q ^ 7 - 3*q ^ 5 + 3*q ^ 3 - q, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, q ^ 5 - q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 5 - q ^ 3, q ^ 7 - 2*q ^ 5 + 2*q ^ 3 - q, q ^ 6 - q ^ 4 + q ^ 2, 0, 0)
      (0, 0, q ^ 5 - q ^ 3, 0, q ^ 4, q ^ 5 - q ^ 3)
      (q ^ 5 - q ^ 3, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, q ^ 5 - q ^ 3, q ^ 6 - q ^ 4 + q ^ 2) := by
  rw [m211SUD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

/-- Cleared `Lambda` mass (order SUD). -/
def massLambdaSUD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6SUD q) (singlet6SUD q)) (murphy6Of q (blk6S1SUD q) (blk6S2SUD q) wu wd ws))

theorem massLambdaSUD_eq (q wu wd ws : R) :
    massLambdaSUD q wu wd ws = 2*q ^ 14*ws + 3*q ^ 12*ws + 3*q ^ 12*wu + 6*q ^ 10*wd + 3*q ^ 10*ws + q ^ 10*wu + 3*q ^ 8*wd + 2*q ^ 8*ws + 5*q ^ 8*wu + 3*q ^ 6*wd + q ^ 6*ws + 2*q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massLambdaSUD murphy6Of
  rw [octetSing6SUD_eq, mL3SUD_eq, m11SUD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order SUD). -/
def massSigma0SUD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6SUD q) (triplet6SUD q)) (murphy6Of q (blk6S1SUD q) (blk6S2SUD q) wu wd ws))

theorem massSigma0SUD_eq (q wu wd ws : R) :
    massSigma0SUD q wu wd ws = q ^ 14*ws + q ^ 14*wu + 3*q ^ 12*wd + q ^ 12*ws + 2*q ^ 12*wu + 3*q ^ 10*wd + 2*q ^ 10*ws + 5*q ^ 10*wu + 6*q ^ 8*wd + 3*q ^ 8*ws + q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*ws := by
  unfold massSigma0SUD murphy6Of
  rw [octetTrip6SUD_eq, mL3SUD_eq, m11SUD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def s1NSUD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

def s2NSUD (q : R) : Tab 3 3 R := mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

def octetProj3NSUD (q : R) : Tab 3 3 R := mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2) (-q, q ^ 4 + 1, -q ^ 3) (-q ^ 2, -q ^ 3, q ^ 2 + 1)

theorem octetProj3NSUD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3NSUD q) = heckeFull3 q (s1NSUD q) (s2NSUD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3NSUD, heckeNorm, s1NSUD, s2NSUD, mk3, id3, addTab, subTab, mul3] <;> ring

def massNSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NSUD q) (murphy3Of q (s1NSUD q) (s2NSUD q) wu wd))

theorem massNSUD_eq (q wu wd ws : R) :
    massNSUD q wu wd ws = 2*q ^ 14*wu + 6*q ^ 12*wu + 3*q ^ 10*wd + 7*q ^ 10*wu + 6*q ^ 8*wd + 4*q ^ 8*wu + 3*q ^ 6*wd + 3*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massNSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NSUD, s1NSUD, s2NSUD]
  ring

def s1SigSUD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, q ^ 2 - 1, q) (0, q, 0)

def s2SigSUD (q : R) : Tab 3 3 R := mk3 (q ^ 2 - 1, q, 0) (q, 0, 0) (0, 0, q ^ 2)

def octetProj3SigSUD (q : R) : Tab 3 3 R := mk3 (q ^ 2 + 1, -q ^ 3, -q ^ 2) (-q ^ 3, q ^ 4 + 1, -q) (-q ^ 2, -q, q ^ 4 + q ^ 2)

theorem octetProj3SigSUD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3SigSUD q) = heckeFull3 q (s1SigSUD q) (s2SigSUD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3SigSUD, heckeNorm, s1SigSUD, s2SigSUD, mk3, id3, addTab, subTab, mul3] <;> ring

def massSigSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigSUD q) (murphy3Of q (s1SigSUD q) (s2SigSUD q) wu ws))

theorem massSigSUD_eq (q wu wd ws : R) :
    massSigSUD q wu wd ws = q ^ 14*ws + q ^ 14*wu + q ^ 12*ws + 5*q ^ 12*wu + 2*q ^ 10*ws + 8*q ^ 10*wu + 3*q ^ 8*ws + 7*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*ws := by
  unfold massSigSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigSUD, s1SigSUD, s2SigSUD]
  ring

def s1XiSUD (q : R) : Tab 3 3 R := mk3 (q ^ 2, 0, 0) (0, 0, q) (0, q, q ^ 2 - 1)

def s2XiSUD (q : R) : Tab 3 3 R := mk3 (0, q, 0) (q, q ^ 2 - 1, 0) (0, 0, q ^ 2)

def octetProj3XiSUD (q : R) : Tab 3 3 R := mk3 (q ^ 4 + q ^ 2, -q, -q ^ 2) (-q, q ^ 4 + 1, -q ^ 3) (-q ^ 2, -q ^ 3, q ^ 2 + 1)

theorem octetProj3XiSUD_hecke (q : R) :
    smulTab (q ^ 2 + 1) (octetProj3XiSUD q) = heckeFull3 q (s1XiSUD q) (s2XiSUD q) := by
  unfold heckeFull3
  funext i j; fin_cases i <;> fin_cases j <;>
    tab_eval [smulTab, octetProj3XiSUD, heckeNorm, s1XiSUD, s2XiSUD, mk3, id3, addTab, subTab, mul3] <;> ring

def massXiSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiSUD q) (murphy3Of q (s1XiSUD q) (s2XiSUD q) ws wu))

theorem massXiSUD_eq (q wu wd ws : R) :
    massXiSUD q wu wd ws = 2*q ^ 14*ws + 6*q ^ 12*ws + 7*q ^ 10*ws + 3*q ^ 10*wu + 4*q ^ 8*ws + 6*q ^ 8*wu + 3*q ^ 6*ws + 3*q ^ 6*wu + 2*q ^ 4*ws := by
  unfold massXiSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiSUD, s1XiSUD, s2XiSUD]
  ring

theorem xi_minus_nSUD (q a δ : R) :
    massXiSUD q a a (a + δ) - massNSUD q a a (a + δ) =
      q ^ 4*δ*(q ^ 2 + 1)*(2*q ^ 8 + 4*q ^ 6 + 3*q ^ 4 + q ^ 2 + 2) := by
  simp only [massNSUD_eq, massXiSUD_eq, massLambdaSUD_eq, massSigSUD_eq, massSigma0SUD_eq]
  ring

theorem gmoSUD (q a δ : R) :
    2 * (massNSUD q a a (a + δ) + massXiSUD q a a (a + δ)) - 3 * massLambdaSUD q a a (a + δ) - massSigSUD q a a (a + δ) =
      -q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 1)*(3*q ^ 4 + q ^ 2 + 1) := by
  simp only [massNSUD_eq, massXiSUD_eq, massLambdaSUD_eq, massSigSUD_eq, massSigma0SUD_eq]
  ring

theorem sigma0_minus_lambdaSUD (q a δ : R) :
    massSigma0SUD q a a (a + δ) - massLambdaSUD q a a (a + δ) =
      -q ^ 4*δ*(q - 1)*(q + 1)*(q ^ 2 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1) := by
  simp only [massNSUD_eq, massXiSUD_eq, massLambdaSUD_eq, massSigSUD_eq, massSigma0SUD_eq]
  ring

private lemma m11RevSUD_eq (q : R) :
    mul6 (inv6 q (blk6S1SUD q)) (inv6 q (blk6S1SUD q)) =
      mk6 (q ^ 4 - q ^ 2 + 1, 0, -q ^ 3 + q, 0, 0, 0)
      (0, q ^ 2, 0, 0, -q ^ 3 + q, 0)
      (-q ^ 3 + q, 0, q ^ 2, 0, 0, 0)
      (0, 0, 0, q ^ 2, 0, -q ^ 3 + q)
      (0, -q ^ 3 + q, 0, 0, q ^ 4 - q ^ 2 + 1, 0)
      (0, 0, 0, -q ^ 3 + q, 0, q ^ 4 - q ^ 2 + 1) := by
  funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma m211RevSUD_eq (q : R) :
    mul6 (inv6 q (blk6S2SUD q)) (mul6 (inv6 q (blk6S1SUD q)) (inv6 q (blk6S1SUD q))) =
      mk6 (0, q ^ 3, 0, 0, -q ^ 4 + q ^ 2, 0)
      (q ^ 5 - q ^ 3 + q, -q ^ 4 + q ^ 2, -q ^ 4 + q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q, 0)
      (0, 0, 0, q ^ 3, 0, -q ^ 4 + q ^ 2)
      (-q ^ 4 + q ^ 2, 0, q ^ 3, -q ^ 4 + q ^ 2, 0, q ^ 5 - 2*q ^ 3 + q)
      (0, q ^ 5 - 2*q ^ 3 + q, 0, -q ^ 4 + q ^ 2, -q ^ 6 + 2*q ^ 4 - 2*q ^ 2 + 1, q ^ 5 - q ^ 3 + q)
      (0, -q ^ 4 + q ^ 2, 0, 0, q ^ 5 - q ^ 3 + q, 0) := by
  rw [m11RevSUD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

private lemma mL3RevSUD_eq (q : R) :
    mul6 (mul6 (inv6 q (blk6S2SUD q)) (mul6 (inv6 q (blk6S1SUD q)) (inv6 q (blk6S1SUD q)))) (inv6 q (blk6S2SUD q)) =
      mk6 (q ^ 4, -q ^ 5 + q ^ 3, 0, 0, q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 5 + q ^ 3)
      (-q ^ 5 + q ^ 3, 2*q ^ 6 - 3*q ^ 4 + 2*q ^ 2, 0, -q ^ 5 + q ^ 3, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q, q ^ 6 - 2*q ^ 4 + q ^ 2)
      (0, 0, q ^ 4, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, 0)
      (0, -q ^ 5 + q ^ 3, -q ^ 5 + q ^ 3, q ^ 6 - q ^ 4 + q ^ 2, q ^ 6 - 2*q ^ 4 + q ^ 2, 0)
      (q ^ 6 - 2*q ^ 4 + q ^ 2, -q ^ 7 + 3*q ^ 5 - 3*q ^ 3 + q, -q ^ 5 + q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, q ^ 8 - 2*q ^ 6 + 3*q ^ 4 - 2*q ^ 2 + 1, -q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q)
      (-q ^ 5 + q ^ 3, q ^ 6 - 2*q ^ 4 + q ^ 2, 0, 0, -q ^ 7 + 2*q ^ 5 - 2*q ^ 3 + q, q ^ 6 - q ^ 4 + q ^ 2) := by
  rw [m211RevSUD_eq]; funext i j; fin_cases i <;> fin_cases j <;> tab_eval [mul6, inv6, subTab, smulTab, id6, blk6S1SUD, blk6S2SUD, mk6] <;> ring

/-- Cleared `Lambda` mass (order SUD, reversed). -/
def massLambdaRevSUD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6SUD q) (singlet6SUD q)) (murphy6Of q (inv6 q (blk6S1SUD q)) (inv6 q (blk6S2SUD q)) wu wd ws))

theorem massLambdaRevSUD_eq (q wu wd ws : R) :
    massLambdaRevSUD q wu wd ws = 2*q ^ 14*wd + 2*q ^ 12*wd + 4*q ^ 12*wu + 3*q ^ 10*wd + 3*q ^ 10*ws + 4*q ^ 10*wu + 2*q ^ 8*wd + 6*q ^ 8*ws + 2*q ^ 8*wu + 2*q ^ 6*wd + 3*q ^ 6*ws + q ^ 6*wu + q ^ 4*wd + q ^ 4*wu := by
  unfold massLambdaRevSUD murphy6Of
  rw [octetSing6SUD_eq, mL3RevSUD_eq, m11RevSUD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

/-- Cleared `Sigma0` mass (order SUD, reversed). -/
def massSigma0RevSUD (q wu wd ws : R) : R :=
  trace6 (mul6 (mul6 (octetProj6SUD q) (triplet6SUD q)) (murphy6Of q (inv6 q (blk6S1SUD q)) (inv6 q (blk6S2SUD q)) wu wd ws))

theorem massSigma0RevSUD_eq (q wu wd ws : R) :
    massSigma0RevSUD q wu wd ws = q ^ 14*wd + q ^ 14*wu + 2*q ^ 12*wd + 3*q ^ 12*ws + q ^ 12*wu + 2*q ^ 10*wd + 6*q ^ 10*ws + 2*q ^ 10*wu + 3*q ^ 8*wd + 3*q ^ 8*ws + 4*q ^ 8*wu + 2*q ^ 6*wd + 4*q ^ 6*wu + 2*q ^ 4*wd := by
  unfold massSigma0RevSUD murphy6Of
  rw [octetTrip6SUD_eq, mL3RevSUD_eq, m11RevSUD_eq]
  tab_eval [trace6, mul6, mk6, addTab, smulTab, diag6]
  ring

def massNRevSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3NSUD q) (murphy3Of q (inv3 q (s1NSUD q)) (inv3 q (s2NSUD q)) wu wd))

theorem massNRevSUD_eq (q wu wd ws : R) :
    massNRevSUD q wu wd ws = 2*q ^ 14*wd + 3*q ^ 12*wd + 3*q ^ 12*wu + 3*q ^ 10*wd + 7*q ^ 10*wu + 2*q ^ 8*wd + 8*q ^ 8*wu + q ^ 6*wd + 5*q ^ 6*wu + q ^ 4*wd + q ^ 4*wu := by
  unfold massNRevSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3NSUD, s1NSUD, s2NSUD]
  ring

def massSigRevSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3SigSUD q) (murphy3Of q (inv3 q (s1SigSUD q)) (inv3 q (s2SigSUD q)) wu ws))

theorem massSigRevSUD_eq (q wu wd ws : R) :
    massSigRevSUD q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*ws + 3*q ^ 12*wu + 6*q ^ 10*ws + 4*q ^ 10*wu + 3*q ^ 8*ws + 7*q ^ 8*wu + 6*q ^ 6*wu + 2*q ^ 4*wu := by
  unfold massSigRevSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3SigSUD, s1SigSUD, s2SigSUD]
  ring

def massXiRevSUD (q wu wd ws : R) : R :=
  q ^ 2 * (q ^ 2 + 1) * trace3 (mul3 (octetProj3XiSUD q) (murphy3Of q (inv3 q (s1XiSUD q)) (inv3 q (s2XiSUD q)) ws wu))

theorem massXiRevSUD_eq (q wu wd ws : R) :
    massXiRevSUD q wu wd ws = 2*q ^ 14*wu + 3*q ^ 12*ws + 3*q ^ 12*wu + 7*q ^ 10*ws + 3*q ^ 10*wu + 8*q ^ 8*ws + 2*q ^ 8*wu + 5*q ^ 6*ws + q ^ 6*wu + q ^ 4*ws + q ^ 4*wu := by
  unfold massXiRevSUD murphy3Of
  tab_eval [trace3, mul3, mk3, addTab, smulTab, subTab, diag3, id3, inv3, octetProj3XiSUD, s1XiSUD, s2XiSUD]
  ring

theorem xi_minus_nRevSUD (q a δ : R) :
    massXiRevSUD q a a (a + δ) - massNRevSUD q a a (a + δ) =
      q ^ 4*δ*(q ^ 2 + 1)*(3*q ^ 2 + 1)*(q ^ 2 - q + 1)*(q ^ 2 + q + 1) := by
  simp only [massNRevSUD_eq, massXiRevSUD_eq, massLambdaRevSUD_eq, massSigRevSUD_eq, massSigma0RevSUD_eq]
  ring

theorem gmoRevSUD (q a δ : R) :
    2 * (massNRevSUD q a a (a + δ) + massXiRevSUD q a a (a + δ)) - 3 * massLambdaRevSUD q a a (a + δ) - massSigRevSUD q a a (a + δ) =
      q ^ 4*δ*(q - 1) ^ 2*(q + 1) ^ 2*(q ^ 2 + 1)*(3*q ^ 2 + 2) := by
  simp only [massNRevSUD_eq, massXiRevSUD_eq, massLambdaRevSUD_eq, massSigRevSUD_eq, massSigma0RevSUD_eq]
  ring

theorem sigma0_minus_lambdaRevSUD (q a δ : R) :
    massSigma0RevSUD q a a (a + δ) - massLambdaRevSUD q a a (a + δ) =
      3*q ^ 6*δ*(q - 1)*(q + 1)*(q ^ 2 + 1) ^ 2 := by
  simp only [massNRevSUD_eq, massXiRevSUD_eq, massLambdaRevSUD_eq, massSigRevSUD_eq, massSigma0RevSUD_eq]
  ring

end Generic

/-! ## Signs over strictly ordered commutative rings -/

section OrderedCommRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_core (q δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    0 < q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 1) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2m1 : 0 < q ^ 2 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  positivity

/-- **Orientation alone fixes the order of `Λ` and `Σ⁰`** in both middle flavour orders:
for `1 < q`, `0 < δ`, the forward operator puts `Λ` above `Σ⁰` and the reversed operator puts
`Σ⁰` above `Λ`, in the order `u < s < d` and in the order `d < s < u`. -/
theorem lambda_order_of_orientation (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    massSigma0USD q a a (a + δ) < massLambdaUSD q a a (a + δ) ∧
      massLambdaRevUSD q a a (a + δ) < massSigma0RevUSD q a a (a + δ) ∧
      massSigma0DSU q a a (a + δ) < massLambdaDSU q a a (a + δ) ∧
      massLambdaRevDSU q a a (a + δ) < massSigma0RevDSU q a a (a + δ) := by
  have hp := pos_core q δ hq hδ
  have h1 := sigma0_minus_lambdaUSD q a δ
  have h2 := sigma0_minus_lambdaRevUSD q a δ
  have h3 := sigma0_minus_lambdaDSU q a δ
  have h4 := sigma0_minus_lambdaRevDSU q a δ
  have e1 : massSigma0USD q a a (a + δ) - massLambdaUSD q a a (a + δ) =
      -(q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 1)) := by rw [h1]; ring
  have e2 : massSigma0RevUSD q a a (a + δ) - massLambdaRevUSD q a a (a + δ) =
      q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 1) := by rw [h2]; ring
  have e3 : massSigma0DSU q a a (a + δ) - massLambdaDSU q a a (a + δ) =
      -(q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 1)) := by rw [h3]; ring
  have e4 : massSigma0RevDSU q a a (a + δ) - massLambdaRevDSU q a a (a + δ) =
      q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 4 + 1) * (q ^ 4 + 4 * q ^ 2 + 1) := by rw [h4]; ring
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

/-- In the order `u < s < d` the statement "GMO > 0 exactly when `Λ` is above `Σ⁰`", which
`gmo_sign_iff_lambda_above_sigma0` proves for the order `u < d < s`, is false in both
orientations: forward gives GMO < 0 with `Λ` above `Σ⁰`, reversed gives GMO > 0 with `Σ⁰`
above `Λ`. -/
theorem gmo_lock_fails_USD (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    ¬ (0 < 2 * (massNUSD q a a (a + δ) + massXiUSD q a a (a + δ)) -
          3 * massLambdaUSD q a a (a + δ) - massSigUSD q a a (a + δ) ↔
        massSigma0USD q a a (a + δ) < massLambdaUSD q a a (a + δ)) ∧
    ¬ (0 < 2 * (massNRevUSD q a a (a + δ) + massXiRevUSD q a a (a + δ)) -
          3 * massLambdaRevUSD q a a (a + δ) - massSigRevUSD q a a (a + δ) ↔
        massSigma0RevUSD q a a (a + δ) < massLambdaRevUSD q a a (a + δ)) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2m1 : 0 < q ^ 2 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hord := lambda_order_of_orientation q a δ hq hδ
  have g1 : 2 * (massNUSD q a a (a + δ) + massXiUSD q a a (a + δ)) -
        3 * massLambdaUSD q a a (a + δ) - massSigUSD q a a (a + δ) =
      -(q ^ 8 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 4)) := by rw [gmoUSD]; ring
  have g2 : 2 * (massNRevUSD q a a (a + δ) + massXiRevUSD q a a (a + δ)) -
        3 * massLambdaRevUSD q a a (a + δ) - massSigRevUSD q a a (a + δ) =
      q ^ 6 * δ * (q ^ 2 - 1) ^ 2 * (2 * q ^ 4 + 4 * q ^ 2 - 1) := by rw [gmoRevUSD]; ring
  have p1 : 0 < q ^ 8 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 4) := by positivity
  have hc : 0 < 2 * q ^ 4 + 4 * q ^ 2 - 1 := by nlinarith
  have p2 : 0 < q ^ 6 * δ * (q ^ 2 - 1) ^ 2 * (2 * q ^ 4 + 4 * q ^ 2 - 1) := by positivity
  refine ⟨?_, ?_⟩
  · rw [g1]
    intro h
    have := h.mpr hord.1
    linarith
  · rw [g2]
    intro h
    have := h.mp p2
    linarith [hord.2.1]

/-- In the order `d < s < u`, reversed, GMO < 0 and `Σ⁰` is above `Λ`; so there the two signs
stay locked, as in `u < d < s`. -/
theorem gmo_lock_DSU_rev (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    2 * (massNRevDSU q a a (a + δ) + massXiRevDSU q a a (a + δ)) -
        3 * massLambdaRevDSU q a a (a + δ) - massSigRevDSU q a a (a + δ) < 0 ∧
      massLambdaRevDSU q a a (a + δ) < massSigma0RevDSU q a a (a + δ) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2m1 : 0 < q ^ 2 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have g : 2 * (massNRevDSU q a a (a + δ) + massXiRevDSU q a a (a + δ)) -
        3 * massLambdaRevDSU q a a (a + δ) - massSigRevDSU q a a (a + δ) =
      -(q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (4 * q ^ 2 + 1)) := by rw [gmoRevDSU]; ring
  have p : 0 < q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (4 * q ^ 2 + 1) := by positivity
  exact ⟨by rw [g]; linarith, (lambda_order_of_orientation q a δ hq hδ).2.2.2⟩

/-- In the order `s < u < d` (isospin a simple root) the orientation also fixes the order of
`Λ` and `Σ⁰`, and the lock "GMO > 0 ↔ `Λ` above `Σ⁰`" is false in both orientations:
forward gives GMO < 0 with `Λ` above `Σ⁰`, reversed gives GMO > 0 with `Σ⁰` above `Λ`. -/
theorem gmo_lock_fails_SUD (q a δ : R) (hq : 1 < q) (hδ : 0 < δ) :
    massSigma0SUD q a a (a + δ) < massLambdaSUD q a a (a + δ) ∧
    massLambdaRevSUD q a a (a + δ) < massSigma0RevSUD q a a (a + δ) ∧
    2 * (massNSUD q a a (a + δ) + massXiSUD q a a (a + δ)) -
        3 * massLambdaSUD q a a (a + δ) - massSigSUD q a a (a + δ) < 0 ∧
    0 < 2 * (massNRevSUD q a a (a + δ) + massXiRevSUD q a a (a + δ)) -
        3 * massLambdaRevSUD q a a (a + δ) - massSigRevSUD q a a (a + δ) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2m1 : 0 < q ^ 2 - 1 := sub_pos.mpr (one_lt_pow₀ hq (by norm_num))
  have e1 : massSigma0SUD q a a (a + δ) - massLambdaSUD q a a (a + δ) =
      -(q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1)) := by
    rw [sigma0_minus_lambdaSUD]; ring
  have e2 : massSigma0RevSUD q a a (a + δ) - massLambdaRevSUD q a a (a + δ) =
      3 * q ^ 6 * δ * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 := by
    rw [sigma0_minus_lambdaRevSUD]; ring
  have g1 : 2 * (massNSUD q a a (a + δ) + massXiSUD q a a (a + δ)) -
        3 * massLambdaSUD q a a (a + δ) - massSigSUD q a a (a + δ) =
      -(q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (3 * q ^ 4 + q ^ 2 + 1)) := by
    rw [gmoSUD]; ring
  have g2 : 2 * (massNRevSUD q a a (a + δ) + massXiRevSUD q a a (a + δ)) -
        3 * massLambdaRevSUD q a a (a + δ) - massSigRevSUD q a a (a + δ) =
      q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (3 * q ^ 2 + 2) := by
    rw [gmoRevSUD]; ring
  have p1 : 0 < q ^ 4 * δ * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) := by positivity
  have p2 : 0 < 3 * q ^ 6 * δ * (q ^ 2 - 1) * (q ^ 2 + 1) ^ 2 := by positivity
  have p3 : 0 < q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (3 * q ^ 4 + q ^ 2 + 1) := by
    positivity
  have p4 : 0 < q ^ 4 * δ * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (3 * q ^ 2 + 2) := by positivity
  refine ⟨?_, ?_, ?_, ?_⟩ <;> linarith

end OrderedCommRing

end QOU.EightfoldWay.MurphyOctetMiddleOrders
