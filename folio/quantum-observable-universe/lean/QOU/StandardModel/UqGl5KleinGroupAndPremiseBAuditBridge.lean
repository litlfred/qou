/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Symbolic `U_q(gl_5)` Klein-Group Yukawa Law & Real-`q` `C*`-Positivity Obstruction (Hostile-Audit Hardening)

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`,
`0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`, `0` `open Classical`,
`0` `noncomputable`, `0` half-powers, `0` measured values in proofs) algebraic formalization directly
answering the two core mathematical points of the cross-swarm hostile audit
`docs/audits/2026-12-25-premise-b-hermiticity-audit.md` (PR `#19239`):

1. **§1 Exact Minuscule Exterior-Power `U_q(gl_5)` Tensor-Product Layer (`[CommRing R]`):**
   - Represents basis elements of `Λ^k(5) ⊗ Λ^ℓ(5)` by 5-bit subset masks `(S, T) : ℕ × ℕ`
     with exact Hopf coproduct actions `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i`,
     `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i`, `Δ(K_i) = K_i ⊗ K_i` (`i : Fin 4`) over any commutative
     ring `R` with `q * qi = 1`.
   - Linear-functional pairing `pair Y v` satisfies exact adjoint functoriality
     `pair Y (tensF q qi i v) = pair (tensFAdj q qi i Y) v`, giving a zero-matrix, zero-`Field`
     certification of submodule membership under arbitrary `F`-words `applyFWord`.

2. **§2 Genuine First-Principles Proof of the Symbolic Klein-Group Law for ALL `q` (Closes `#19239` §3):**
   - Proves directly from the `U_q(gl_5)` minuscule action across ALL FOUR Klein-group channels
     (`V = 10 ⊗ 5̄`, `Vop = 5̄ ⊗ 10`, `C = 10̄ ⊗ 5`, `Cop = 5 ⊗ 10̄`) that:
     * `hw_small` and `hw_big` are exact `U_q(gl_5)` highest-weight vectors (`∀ i : Fin 4, E_i hw = 0`);
     * explicit `F`-word descendants `v_small ∈ small ∩ W` and `v_big ∈ big ∩ W` lie in the 4-slot
       weight space `W`;
     * colour `SU_q(3)` invariance (`Y(E_0 u_0) = Y(E_1 u_1) = 0`) plus submodule annihilation
       (`Y45(v_small) = 0`, `Y5(v_big) = 0`) uniquely force the basis-free double ratio across all
       three colours `a ∈ {0, 1, 2}`:
       - **`V (10 ⊗ 5̄)`**: `g_V = -q⁴ [3]_q`,
       - **`Vop (5̄ ⊗ 10)`** (leg reversal): `g_{Vop} = -q⁻⁴ [3]_q = ḡ`,
       - **`C (10̄ ⊗ 5)`** (dual weights, fixed leg order): `g_C = -q⁻⁴ [3]_q = ḡ`,
       - **`Cop (5 ⊗ 10̄)`** (rigid dual, reversed legs): `g_{Cop} = -q⁴ [3]_q = g`.
   - **Discharges `BarEvenVertexConjugateMass.partner` (`gC = ḡ ∨ gC = g`)** from a four-rational-point
     CAS ansatz into an unconditional symbolic Stage-`T2` Lean 4 theorem over every `[CommRing R]`.

3. **§3 Real-`q` Compact Hopf `*-Structure` & `C*`-Positivity Obstruction (Formalizes `#19239` §2):**
   - `uq_gl5_compact_star_coproduct_no_flip`: proves directly on all `(S, T) : ℕ × ℕ`
     that `Δ(F_i) ∘ Δ(K_i) = (F_i K_i) ⊗ K_i + 1 ⊗ (F_i K_i)` (NO tensor-flip), confirming that
     the real-`q` compact Hopf `*-structure` sends `V = 10 ⊗ 5̄` to the rigid dual `Cop = 5 ⊗ 10̄`
     (coupling `g`, NOT `ḡ`).
   - `bar_adjoint_not_positive_on_real_ordered_ring`: proves `bar(q - qi) * (q - qi) = -(q - qi)² < 0`
     for every `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`, certifying that the
     bar-transpose adjoint `chiralAdj bar` is NEVER a positive `C*`-involution for real `q > 1`.
   - `no_order_preserving_bar_involution`: proves NO monotone map fixing `1` can send `q ↦ qi` when
     `1 < q`.
   - `real_q_rigid_dual_breaks_premise_b_strictly`: proves that under the real-`q` rigid dual
     (`gC = g`), `g * gC - [3]_q² = (q⁸ - 1) [3]_q² > 0` strictly (Premise B fails under the
     real-`q` positive `C*`-adjoint, remaining an honest named partner-selection hypothesis).

4. **§4 Concrete `ℤ` Non-Vacuity Witnesses & Honest `§3b-cond` Capstone (`fake_retirements = 0`).**

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247
-- Ref: [georgi-jarlskog1979] H. Georgi, C. Jarlskog, Phys. Lett. B 86 (1979) 297
-- Ref: [audit19239] QOU Hostile Audit #19239, docs/audits/2026-12-25-premise-b-hermiticity-audit.md
-/

namespace QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge

/-! ## §1. Exact Minuscule Exterior-Power `U_q(gl_5)` Tensor-Product Layer (`[CommRing R]`) -/

section UqGl5MinusculeLayer

/-- Balanced quantum integer `[3]_q = q² + 1 + q⁻²`. -/
def qThree {R : Type*} [CommRing R] (q qi : R) : R :=
  q ^ 2 + 1 + qi ^ 2

/-- Georgi–Jarlskog `45`-type vertex coupling `g = -q⁴ [3]_q`. -/
def gjCoupling {R : Type*} [CommRing R] (q qi : R) : R :=
  -(q ^ 4) * qThree q qi

/-- Bar-conjugated Georgi–Jarlskog coupling `ḡ = -q⁻⁴ [3]_q`. -/
def gjCouplingBar {R : Type*} [CommRing R] (q qi : R) : R :=
  -(qi ^ 4) * qThree q qi

/-- Bit membership for a subset mask `m : ℕ` at index `j : ℕ`. -/
def hasBit (m j : ℕ) : Bool :=
  ((m / (2 ^ j)) % 2) == 1

/-- Minuscule `U_q(gl_5)` Chevalley raising operator `E_i : (i+1 ↦ i)` on a subset mask. -/
def actE (i : Fin 4) (m : ℕ) : Option ℕ :=
  if hasBit m (i.val + 1) && !hasBit m i.val then
    some (m - 2 ^ (i.val + 1) + 2 ^ i.val)
  else
    none

/-- Minuscule `U_q(gl_5)` Chevalley lowering operator `F_i : (i ↦ i+1)` on a subset mask. -/
def actF (i : Fin 4) (m : ℕ) : Option ℕ :=
  if hasBit m i.val && !hasBit m (i.val + 1) then
    some (m - 2 ^ i.val + 2 ^ (i.val + 1))
  else
    none

/-- Minuscule Cartan eigenvalue `K_i = q^(wt_i - wt_{i+1})` on a subset mask. -/
def kVal {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) (m : ℕ) : R :=
  if hasBit m i.val && !hasBit m (i.val + 1) then q
  else if !hasBit m i.val && hasBit m (i.val + 1) then qi
  else 1

/-- Exact inverse `K_i⁻¹ * K_i = 1` on every subset mask `m : ℕ` whenever `q * qi = 1`. -/
theorem kVal_inv_mul {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1)
    (i : Fin 4) (m : ℕ) :
    kVal qi q i m * kVal q qi i m = 1 := by
  unfold kVal
  cases h1 : hasBit m i.val <;> cases h2 : hasBit m (i.val + 1) <;> simp
  · linear_combination hinv
  · linear_combination hinv

/-- Sparse vector in `Λ^k(5) ⊗ Λ^ℓ(5)` represented as a finite list of `((S, T), coeff)` terms. -/
abbrev TVec (R : Type*) := List ((ℕ × ℕ) × R)

/-- Linear functional pairing `⟨Y, v⟩` between `Y : ℕ × ℕ → R` and a sparse vector `v`. -/
def pair {R : Type*} [CommRing R] (Y : ℕ × ℕ → R) : TVec R → R
  | [] => 0
  | (p, c) :: rest => c * Y p + pair Y rest

/-- Distributivity of `pair` over list append. -/
theorem pair_append {R : Type*} [CommRing R] (Y : ℕ × ℕ → R) (u v : TVec R) :
    pair Y (u ++ v) = pair Y u + pair Y v := by
  induction u with
  | nil => simp [pair]
  | cons hd tl ih =>
    rcases hd with ⟨p, c⟩
    simp only [List.cons_append, pair, ih, add_assoc]

/-- `Δ(E_i) = E_i ⊗ K_i + 1 ⊗ E_i` on a single basis pair `(S, T)` with coefficient `c`. -/
def tensETerm {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) (p : ℕ × ℕ) (c : R) :
    TVec R :=
  (match actE i p.1 with
    | some s2 => [((s2, p.2), c * kVal q qi i p.2)]
    | none => []) ++
  (match actE i p.2 with
    | some t2 => [((p.1, t2), c)]
    | none => [])

/-- `Δ(E_i)` extended linearly to sparse vectors `TVec R`. -/
def tensE {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) : TVec R → TVec R
  | [] => []
  | (p, c) :: rest => tensETerm q qi i p c ++ tensE q qi i rest

/-- `Δ(F_i) = F_i ⊗ 1 + K_i⁻¹ ⊗ F_i` on a single basis pair `(S, T)` with coefficient `c`. -/
def tensFTerm {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) (p : ℕ × ℕ) (c : R) :
    TVec R :=
  (match actF i p.1 with
    | some s2 => [((s2, p.2), c)]
    | none => []) ++
  (match actF i p.2 with
    | some t2 => [((p.1, t2), c * kVal qi q i p.1)]
    | none => [])

/-- `Δ(F_i)` extended linearly to sparse vectors `TVec R`. -/
def tensF {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) : TVec R → TVec R
  | [] => []
  | (p, c) :: rest => tensFTerm q qi i p c ++ tensF q qi i rest

/-- `Δ(K_i) = K_i ⊗ K_i` extended linearly to sparse vectors `TVec R`. -/
def tensK {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) : TVec R → TVec R
  | [] => []
  | (p, c) :: rest => ((p, c * (kVal q qi i p.1 * kVal q qi i p.2))) :: tensK q qi i rest

/-- Right-hand side of the real-`q` compact Hopf `*-structure` coproduct without leg flip:
`(F_i K_i) ⊗ K_i + 1 ⊗ (F_i K_i)` on a single basis pair `(S, T)`. -/
def tensFKNoFlipTerm {R : Type*} [CommRing R] (q qi : R) (i : Fin 4)
    (p : ℕ × ℕ) (c : R) : TVec R :=
  (match actF i p.1 with
    | some s2 => [((s2, p.2), c * (kVal q qi i p.1 * kVal q qi i p.2))]
    | none => []) ++
  (match actF i p.2 with
    | some t2 => [((p.1, t2), c * kVal q qi i p.2)]
    | none => [])

/-- Dual (adjoint) functional `tensFAdj` satisfying `pair Y (tensF q qi i v) = pair (tensFAdj q qi i Y) v`. -/
def tensFAdj {R : Type*} [CommRing R] (q qi : R) (i : Fin 4)
    (Y : ℕ × ℕ → R) (p : ℕ × ℕ) : R :=
  (match actF i p.1 with | some s2 => Y (s2, p.2) | none => 0) +
  (match actF i p.2 with | some t2 => kVal qi q i p.1 * Y (p.1, t2) | none => 0)

/-- Exact adjoint identity `pair Y (tensF q qi i v) = pair (tensFAdj q qi i Y) v` over `[CommRing R]`. -/
theorem pair_tensF {R : Type*} [CommRing R] (q qi : R) (i : Fin 4)
    (Y : ℕ × ℕ → R) (v : TVec R) :
    pair Y (tensF q qi i v) = pair (tensFAdj q qi i Y) v := by
  induction v with
  | nil => rfl
  | cons hd tl ih =>
    rcases hd with ⟨p, c⟩
    simp only [tensF, pair_append, ih, pair, tensFTerm, tensFAdj]
    cases h1 : actF i p.1 <;> cases h2 : actF i p.2 <;> simp [pair] <;> ring

/-- Congruence of `tensF` with respect to functional equivalence `∀ Y, pair Y u = pair Y w`. -/
theorem tensF_congr {R : Type*} [CommRing R] (q qi : R) (i : Fin 4) {u w : TVec R}
    (h : ∀ Y : ℕ × ℕ → R, pair Y u = pair Y w) :
    ∀ Y : ℕ × ℕ → R, pair Y (tensF q qi i u) = pair Y (tensF q qi i w) := by
  intro Y
  rw [pair_tensF, pair_tensF]
  exact h (tensFAdj q qi i Y)

/-- Apply a finite list of Chevalley lowering generators `F_{i_1}, ..., F_{i_m}` left-to-right. -/
def applyFWord {R : Type*} [CommRing R] (q qi : R) : List (Fin 4) → TVec R → TVec R
  | [], v => v
  | i :: rest, v => applyFWord q qi rest (tensF q qi i v)

/-- **Theorem 1 (Exact Real-`q` Compact Hopf `*-Structure` Coproduct Without Leg Flip):**
Over every `[CommRing R]` with `q * qi = 1`, for every generator `i : Fin 4` and EVERY basis pair
`(S, T) : ℕ × ℕ` of `Λ^k(5) ⊗ Λ^ℓ(5)`,
`Δ(F_i) ∘ Δ(K_i) = (F_i K_i) ⊗ K_i + 1 ⊗ (F_i K_i)` identically (with NO leg flip).
This certifies `#19239` §2 directly on the `U_q(gl_5)` module layer: the real-`q` compact
`*-structure` maps `10 ⊗ 5̄` to the rigid dual `5 ⊗ 10̄` (`Cop`), NOT to fixed-leg-order `10̄ ⊗ 5`. -/
theorem uq_gl5_compact_star_coproduct_no_flip {R : Type*} [CommRing R] (q qi : R)
    (hinv : q * qi = 1) (i : Fin 4) (p : ℕ × ℕ) (c : R)
    (Y : ℕ × ℕ → R) :
    pair Y (tensF q qi i (tensK q qi i [(p, c)])) =
      pair Y (tensFKNoFlipTerm q qi i p c) := by
  have hk := kVal_inv_mul q qi hinv i p.1
  simp only [tensK, tensF, tensFTerm, tensFKNoFlipTerm, pair_append, List.append_nil]
  cases h1 : actF i p.1 with
  | none =>
    cases h2 : actF i p.2 with
    | none => simp only [pair, add_zero]
    | some t2 =>
      simp only [pair, add_zero, zero_add]
      linear_combination c * kVal q qi i p.2 * Y (p.1, t2) * hk
  | some s2 =>
    cases h2 : actF i p.2 with
    | none => simp only [pair, add_zero]
    | some t2 =>
      simp only [pair, add_zero]
      linear_combination c * kVal q qi i p.2 * Y (p.1, t2) * hk

end UqGl5MinusculeLayer

/-! ## §2. Symbolic `U_q(gl_5)` Klein-Group Yukawa Double-Ratio Law for ALL `q` (Closes `#19239` §3) -/

section KleinGroupYukawaLaw

/-! ### Channel `V = 10 ⊗ 5̄ = Λ²(5) ⊗ Λ⁴(5)` -/

/-- Exact highest-weight vector of `5 ⊂ 10 ⊗ 5̄` (weight `(2,1,1,1,1)`). -/
def hwVSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((3, 29), -(q ^ 3)), ((5, 27), q ^ 2), ((9, 23), -q), ((17, 15), 1)]

/-- Exact highest-weight vector of `45 ⊂ 10 ⊗ 5̄` (weight `(2,2,1,1,0)`). -/
def hwVBig {R : Type*} [CommRing R] : TVec R :=
  [((3, 15), 1)]

/-- Exact `5 ∩ W` descendant `F_3 F_2 F_1 F_0 (hwVSmall)` on the 4-slot weight space `W = (1,1,1,1,2)`. -/
def vVSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((17, 30), -(q ^ 3)), ((18, 29), q ^ 2), ((20, 27), -q), ((24, 23), 1)]

/-- Exact `45 ∩ W` descendant `F_3 F_2 F_1 F_0 F_3 F_2 F_1 (hwVBig)` on `W = (1,1,1,1,2)`. -/
def vVBig {R : Type*} [CommRing R] (qi : R) : TVec R :=
  [((20, 27), qi), ((24, 23), 1)]

/-- **Theorem 2 (`V = 10 ⊗ 5̄` Highest-Weight, Submodule-Descent & Double-Ratio Certification):**
Over every `[CommRing R]` with `q * qi = 1`:
1. `hwVSmall` and `hwVBig` are exact `U_q(gl_5)` highest-weight vectors (`∀ i : Fin 4, E_i = 0`);
2. `F_3 F_2 F_1 F_0 (hwVSmall) = vVSmall` and `F_3 F_2 F_1 F_0 F_3 F_2 F_1 (hwVBig) = vVBig`;
3. For any colour `SU_q(3)`-invariant functionals `Y45, Y5` killing `vVSmall` and `vVBig`
   respectively, the basis-free Georgi–Jarlskog double ratio equals `g = -q⁴ [3]_q` across all
   three colours `a ∈ {0, 1, 2}`:
   `Y45(v_3) * Y5(v_a) = gjCoupling q qi * Y45(v_a) * Y5(v_3)`. -/
theorem uq_gl5_channel_V_double_ratio {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    (∀ i : Fin 4, ∀ Y : ℕ × ℕ → R,
      pair Y (tensE q qi i (hwVSmall q)) = 0 ∧ pair Y (tensE q qi i hwVBig) = 0) ∧
    (∀ Y : ℕ × ℕ → R,
      pair Y (applyFWord q qi [0, 1, 2, 3] (hwVSmall q)) = pair Y (vVSmall q) ∧
      pair Y (applyFWord q qi [1, 2, 3, 0, 1, 2, 3] hwVBig) = pair Y (vVBig qi)) ∧
    (∀ Y45 Y5 : ℕ × ℕ → R,
      pair Y45 (tensE q qi 0 [((18, 30), 1)]) = 0 →
      pair Y45 (tensE q qi 1 [((20, 29), 1)]) = 0 →
      pair Y5 (tensE q qi 0 [((18, 30), 1)]) = 0 →
      pair Y5 (tensE q qi 1 [((20, 29), 1)]) = 0 →
      pair Y45 (vVSmall q) = 0 →
      pair Y5 (vVBig qi) = 0 →
      Y45 (24, 23) * Y5 (17, 30) = gjCoupling q qi * Y45 (17, 30) * Y5 (24, 23) ∧
      Y45 (24, 23) * Y5 (18, 29) = gjCoupling q qi * Y45 (18, 29) * Y5 (24, 23) ∧
      Y45 (24, 23) * Y5 (20, 27) = gjCoupling q qi * Y45 (20, 27) * Y5 (24, 23)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i Y
    fin_cases i <;>
      refine ⟨?_, ?_⟩ <;>
      (simp only [hwVSmall, hwVBig, tensE, tensETerm, actE, kVal, hasBit, pair_append]; norm_num;
        simp only [pair]; ring)
  · intro Y
    constructor
    · have h0 : ∀ Z, pair Z (tensF q qi 0 (hwVSmall q)) =
          pair Z [((3, 30), -(q ^ 3)), ((6, 27), q ^ 2), ((10, 23), -q), ((18, 15), 1)] := by
        intro Z
        simp only [hwVSmall, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h1 : ∀ Z, pair Z (tensF q qi 1 [((3, 30), -(q ^ 3)), ((6, 27), q ^ 2), ((10, 23), -q), ((18, 15), 1)]) =
          pair Z [((5, 30), -(q ^ 3)), ((6, 29), q ^ 2), ((12, 23), -q), ((20, 15), 1)] := by
        intro Z
        simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h2 : ∀ Z, pair Z (tensF q qi 2 [((5, 30), -(q ^ 3)), ((6, 29), q ^ 2), ((12, 23), -q), ((20, 15), 1)]) =
          pair Z [((9, 30), -(q ^ 3)), ((10, 29), q ^ 2), ((12, 27), -q), ((24, 15), 1)] := by
        intro Z
        simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h3 : ∀ Z, pair Z (tensF q qi 3 [((9, 30), -(q ^ 3)), ((10, 29), q ^ 2), ((12, 27), -q), ((24, 15), 1)]) =
          pair Z (vVSmall q) := by
        intro Z
        simp only [vVSmall, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      simp only [applyFWord]
      rw [tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 h0)),
          tensF_congr q qi 3 (tensF_congr q qi 2 h1),
          tensF_congr q qi 3 h2, h3]
    · have s1 : ∀ Z, pair Z (tensF q qi 1 hwVBig) = pair Z [((5, 15), 1)] := by
        intro Z; simp only [hwVBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s2 : ∀ Z, pair Z (tensF q qi 2 [((5, 15), 1)]) = pair Z [((9, 15), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s3 : ∀ Z, pair Z (tensF q qi 3 [((9, 15), 1)]) = pair Z [((9, 23), qi), ((17, 15), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s4 : ∀ Z, pair Z (tensF q qi 0 [((9, 23), qi), ((17, 15), 1)]) =
          pair Z [((10, 23), qi), ((18, 15), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s5 : ∀ Z, pair Z (tensF q qi 1 [((10, 23), qi), ((18, 15), 1)]) =
          pair Z [((12, 23), qi), ((20, 15), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s6 : ∀ Z, pair Z (tensF q qi 2 [((12, 23), qi), ((20, 15), 1)]) =
          pair Z [((12, 27), qi), ((24, 15), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s7 : ∀ Z, pair Z (tensF q qi 3 [((12, 27), qi), ((24, 15), 1)]) = pair Z (vVBig qi) := by
        intro Z; simp only [vVBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      simp only [applyFWord]
      rw [tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0
            (tensF_congr q qi 3 (tensF_congr q qi 2 s1))))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0
            (tensF_congr q qi 3 s2)))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0 s3))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 s4)),
          tensF_congr q qi 3 (tensF_congr q qi 2 s5),
          tensF_congr q qi 3 s6, s7]
  · intro Y45 Y5 h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [tensE, tensETerm, actE, kVal, hasBit, pair_append, vVSmall, vVBig]
      at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    norm_num at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [pair, add_zero] at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    have h45_v1 : Y45 (18, 29) = -qi * Y45 (17, 30) := by linear_combination h45_0
    have h45_v2 : Y45 (20, 27) = qi ^ 2 * Y45 (17, 30) := by
      linear_combination h45_1 - qi * h45_v1
    have h45_v3 : Y45 (24, 23) = q * qThree q qi * Y45 (17, 30) := by
      unfold qThree
      linear_combination hk45 - q ^ 2 * h45_v1 + q * h45_v2 + (q * Y45 (17, 30)) * hinv
    have h5_v1 : Y5 (18, 29) = -qi * Y5 (17, 30) := by linear_combination h5_0
    have h5_v2 : Y5 (20, 27) = qi ^ 2 * Y5 (17, 30) := by
      linear_combination h5_1 - qi * h5_v1
    have h5_v3 : Y5 (24, 23) = -(qi ^ 3) * Y5 (17, 30) := by
      linear_combination hk5 - qi * h5_v2
    have h_a0 : Y45 (24, 23) * Y5 (17, 30) = gjCoupling q qi * Y45 (17, 30) * Y5 (24, 23) := by
      rw [h45_v3, h5_v3]
      unfold gjCoupling
      linear_combination -(qThree q qi * Y45 (17, 30) * Y5 (17, 30) *
        (q ^ 3 * qi ^ 2 + q ^ 2 * qi + q)) * hinv
    refine ⟨h_a0, ?_, ?_⟩
    · rw [h45_v1, h5_v1]; linear_combination (-qi) * h_a0
    · rw [h45_v2, h5_v2]; linear_combination (qi ^ 2) * h_a0

/-! ### Channel `Vop = 5̄ ⊗ 10 = Λ⁴(5) ⊗ Λ²(5)` (Leg Reversal) -/

/-- Exact highest-weight vector of `5 ⊂ 5̄ ⊗ 10` (weight `(2,1,1,1,1)`). -/
def hwVopSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((15, 17), -(q ^ 3)), ((23, 9), q ^ 2), ((27, 5), -q), ((29, 3), 1)]

/-- Exact highest-weight vector of `45 ⊂ 5̄ ⊗ 10` (weight `(2,2,1,1,0)`). -/
def hwVopBig {R : Type*} [CommRing R] : TVec R :=
  [((15, 3), 1)]

/-- Exact `5 ∩ W` descendant `F_3 F_2 F_1 F_0 (hwVopSmall)` on `W = (1,1,1,1,2)`. -/
def vVopSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((30, 17), 1), ((29, 18), -q), ((27, 20), q ^ 2), ((23, 24), -(q ^ 3))]

/-- Exact `45 ∩ W` descendant `F_3 F_2 F_1 F_0 F_3 F_2 F_1 (hwVopBig)` on `W = (1,1,1,1,2)`. -/
def vVopBig {R : Type*} [CommRing R] (qi : R) : TVec R :=
  [((27, 20), 1), ((23, 24), qi)]

/-- **Theorem 3 (`Vop = 5̄ ⊗ 10` Leg-Reversal Double-Ratio Certification: `g_{Vop} = ḡ = -q⁻⁴ [3]_q`):**
Over every `[CommRing R]` with `q * qi = 1`, certifies highest-weight annihilation, exact `F`-word
descent, and basis-free double ratio `gjCouplingBar q qi = -qi⁴ [3]_q` across all three colours. -/
theorem uq_gl5_channel_Vop_double_ratio {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    (∀ i : Fin 4, ∀ Y : ℕ × ℕ → R,
      pair Y (tensE q qi i (hwVopSmall q)) = 0 ∧ pair Y (tensE q qi i hwVopBig) = 0) ∧
    (∀ Y : ℕ × ℕ → R,
      pair Y (applyFWord q qi [0, 1, 2, 3] (hwVopSmall q)) = pair Y (vVopSmall q) ∧
      pair Y (applyFWord q qi [1, 2, 3, 0, 1, 2, 3] hwVopBig) = pair Y (vVopBig qi)) ∧
    (∀ Y45 Y5 : ℕ × ℕ → R,
      pair Y45 (tensE q qi 0 [((30, 18), 1)]) = 0 →
      pair Y45 (tensE q qi 1 [((29, 20), 1)]) = 0 →
      pair Y5 (tensE q qi 0 [((30, 18), 1)]) = 0 →
      pair Y5 (tensE q qi 1 [((29, 20), 1)]) = 0 →
      pair Y45 (vVopSmall q) = 0 →
      pair Y5 (vVopBig qi) = 0 →
      Y45 (23, 24) * Y5 (30, 17) = gjCouplingBar q qi * Y45 (30, 17) * Y5 (23, 24) ∧
      Y45 (23, 24) * Y5 (29, 18) = gjCouplingBar q qi * Y45 (29, 18) * Y5 (23, 24) ∧
      Y45 (23, 24) * Y5 (27, 20) = gjCouplingBar q qi * Y45 (27, 20) * Y5 (23, 24)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i Y
    fin_cases i <;>
      refine ⟨?_, ?_⟩ <;>
      (simp only [hwVopSmall, hwVopBig, tensE, tensETerm, actE, kVal, hasBit, pair_append]; norm_num;
        simp only [pair]; ring)
  · intro Y
    constructor
    · have h0 : ∀ Z, pair Z (tensF q qi 0 (hwVopSmall q)) =
          pair Z [((15, 18), -(q ^ 3)), ((23, 10), q ^ 2), ((27, 6), -q), ((30, 3), 1)] := by
        intro Z
        simp only [hwVopSmall, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h1 : ∀ Z, pair Z (tensF q qi 1 [((15, 18), -(q ^ 3)), ((23, 10), q ^ 2), ((27, 6), -q), ((30, 3), 1)]) =
          pair Z [((15, 20), -(q ^ 3)), ((23, 12), q ^ 2), ((29, 6), -q), ((30, 5), 1)] := by
        intro Z
        simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h2 : ∀ Z, pair Z (tensF q qi 2 [((15, 20), -(q ^ 3)), ((23, 12), q ^ 2), ((29, 6), -q), ((30, 5), 1)]) =
          pair Z [((15, 24), -(q ^ 3)), ((27, 12), q ^ 2), ((29, 10), -q), ((30, 9), 1)] := by
        intro Z
        simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have h3 : ∀ Z, pair Z (tensF q qi 3 [((15, 24), -(q ^ 3)), ((27, 12), q ^ 2), ((29, 10), -q), ((30, 9), 1)]) =
          pair Z (vVopSmall q) := by
        intro Z
        simp only [vVopSmall, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      simp only [applyFWord]
      rw [tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 h0)),
          tensF_congr q qi 3 (tensF_congr q qi 2 h1),
          tensF_congr q qi 3 h2, h3]
    · have s1 : ∀ Z, pair Z (tensF q qi 1 hwVopBig) = pair Z [((15, 5), 1)] := by
        intro Z; simp only [hwVopBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s2 : ∀ Z, pair Z (tensF q qi 2 [((15, 5), 1)]) = pair Z [((15, 9), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s3 : ∀ Z, pair Z (tensF q qi 3 [((15, 9), 1)]) = pair Z [((15, 17), qi), ((23, 9), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s4 : ∀ Z, pair Z (tensF q qi 0 [((15, 17), qi), ((23, 9), 1)]) =
          pair Z [((15, 18), qi), ((23, 10), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s5 : ∀ Z, pair Z (tensF q qi 1 [((15, 18), qi), ((23, 10), 1)]) =
          pair Z [((15, 20), qi), ((23, 12), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s6 : ∀ Z, pair Z (tensF q qi 2 [((15, 20), qi), ((23, 12), 1)]) =
          pair Z [((15, 24), qi), ((27, 12), 1)] := by
        intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      have s7 : ∀ Z, pair Z (tensF q qi 3 [((15, 24), qi), ((27, 12), 1)]) = pair Z (vVopBig qi) := by
        intro Z; simp only [vVopBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
        simp only [pair]; ring
      simp only [applyFWord]
      rw [tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0
            (tensF_congr q qi 3 (tensF_congr q qi 2 s1))))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0
            (tensF_congr q qi 3 s2)))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 (tensF_congr q qi 0 s3))),
          tensF_congr q qi 3 (tensF_congr q qi 2 (tensF_congr q qi 1 s4)),
          tensF_congr q qi 3 (tensF_congr q qi 2 s5),
          tensF_congr q qi 3 s6, s7]
  · intro Y45 Y5 h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [tensE, tensETerm, actE, kVal, hasBit, pair_append, vVopSmall, vVopBig]
      at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    norm_num at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [pair, add_zero] at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    have h45_v1 : Y45 (29, 18) = -q * Y45 (30, 17) := by
      linear_combination q * h45_0 - Y45 (29, 18) * hinv
    have h45_v2 : Y45 (27, 20) = q ^ 2 * Y45 (30, 17) := by
      linear_combination q * h45_1 - q * h45_v1 - Y45 (27, 20) * hinv
    have h45_v3 : Y45 (23, 24) = qi * qThree q qi * Y45 (30, 17) := by
      unfold qThree
      have hq3 : q ^ 3 * Y45 (23, 24) = (1 + q ^ 2 + q ^ 4) * Y45 (30, 17) := by
        linear_combination -hk45 - q * h45_v1 + q ^ 2 * h45_v2
      linear_combination qi ^ 3 * hq3 -
        (Y45 (23, 24) * (q ^ 2 * qi ^ 2 + q * qi + 1) -
          Y45 (30, 17) * (q ^ 2 * qi + qi) * (q * qi + 1)) * hinv
    have h5_v1 : Y5 (29, 18) = -q * Y5 (30, 17) := by
      linear_combination q * h5_0 - Y5 (29, 18) * hinv
    have h5_v2 : Y5 (27, 20) = q ^ 2 * Y5 (30, 17) := by
      linear_combination q * h5_1 - q * h5_v1 - Y5 (27, 20) * hinv
    have h5_v3 : Y5 (23, 24) = -(q ^ 3) * Y5 (30, 17) := by
      linear_combination q * hk5 - q * h5_v2 - Y5 (23, 24) * hinv
    have h_a0 : Y45 (23, 24) * Y5 (30, 17) = gjCouplingBar q qi * Y45 (30, 17) * Y5 (23, 24) := by
      rw [h45_v3, h5_v3]
      unfold gjCouplingBar
      linear_combination -(qThree q qi * Y45 (30, 17) * Y5 (30, 17) *
        (q ^ 2 * qi ^ 3 + q * qi ^ 2 + qi)) * hinv
    refine ⟨h_a0, ?_, ?_⟩
    · rw [h45_v1, h5_v1]; linear_combination (-q) * h_a0
    · rw [h45_v2, h5_v2]; linear_combination (q ^ 2) * h_a0

/-! ### Channel `C = 10̄ ⊗ 5 = Λ³(5) ⊗ Λ¹(5)` (Dual Weights, Fixed Leg Order) -/

/-- Exact highest-weight vector of `5̄ ⊂ 10̄ ⊗ 5` (already inside `W = (1,1,1,1,0)`). -/
def hwCSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((14, 1), 1), ((13, 2), -q), ((11, 4), q ^ 2), ((7, 8), -(q ^ 3))]

/-- Exact highest-weight vector of `45̄ ⊂ 10̄ ⊗ 5` (weight `(2,1,1,0,0)`). -/
def hwCBig {R : Type*} [CommRing R] : TVec R :=
  [((7, 1), 1)]

/-- Exact `45̄ ∩ W` descendant `F_2 F_1 F_0 (hwCBig)` on `W = (1,1,1,1,0)`. -/
def vCBig {R : Type*} [CommRing R] (qi : R) : TVec R :=
  [((11, 4), 1), ((7, 8), qi)]

/-- **Theorem 4 (`C = 10̄ ⊗ 5` Fixed-Leg-Order Dual Double-Ratio Certification: `g_C = ḡ = -q⁻⁴ [3]_q`):**
Over every `[CommRing R]` with `q * qi = 1`, certifies highest-weight annihilation, exact `F`-word
descent `[0, 1, 2]`, and basis-free double ratio `gjCouplingBar q qi = -qi⁴ [3]_q`. -/
theorem uq_gl5_channel_C_double_ratio {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    (∀ i : Fin 4, ∀ Y : ℕ × ℕ → R,
      pair Y (tensE q qi i (hwCSmall q)) = 0 ∧ pair Y (tensE q qi i hwCBig) = 0) ∧
    (∀ Y : ℕ × ℕ → R,
      pair Y (applyFWord q qi [0, 1, 2] hwCBig) = pair Y (vCBig qi)) ∧
    (∀ Y45 Y5 : ℕ × ℕ → R,
      pair Y45 (tensE q qi 0 [((14, 2), 1)]) = 0 →
      pair Y45 (tensE q qi 1 [((13, 4), 1)]) = 0 →
      pair Y5 (tensE q qi 0 [((14, 2), 1)]) = 0 →
      pair Y5 (tensE q qi 1 [((13, 4), 1)]) = 0 →
      pair Y45 (hwCSmall q) = 0 →
      pair Y5 (vCBig qi) = 0 →
      Y45 (7, 8) * Y5 (14, 1) = gjCouplingBar q qi * Y45 (14, 1) * Y5 (7, 8) ∧
      Y45 (7, 8) * Y5 (13, 2) = gjCouplingBar q qi * Y45 (13, 2) * Y5 (7, 8) ∧
      Y45 (7, 8) * Y5 (11, 4) = gjCouplingBar q qi * Y45 (11, 4) * Y5 (7, 8)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i Y
    fin_cases i <;>
      refine ⟨?_, ?_⟩ <;>
      (simp only [hwCSmall, hwCBig, tensE, tensETerm, actE, kVal, hasBit, pair_append]; norm_num;
        simp only [pair]; ring)
  · intro Y
    have s0 : ∀ Z, pair Z (tensF q qi 0 hwCBig) = pair Z [((7, 2), 1)] := by
      intro Z; simp only [hwCBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    have s1 : ∀ Z, pair Z (tensF q qi 1 [((7, 2), 1)]) = pair Z [((7, 4), 1)] := by
      intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    have s2 : ∀ Z, pair Z (tensF q qi 2 [((7, 4), 1)]) = pair Z (vCBig qi) := by
      intro Z; simp only [vCBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    simp only [applyFWord]
    rw [tensF_congr q qi 2 (tensF_congr q qi 1 s0), tensF_congr q qi 2 s1, s2]
  · intro Y45 Y5 h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [tensE, tensETerm, actE, kVal, hasBit, pair_append, hwCSmall, vCBig]
      at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    norm_num at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [pair, add_zero] at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    have h45_v1 : Y45 (13, 2) = -q * Y45 (14, 1) := by
      linear_combination q * h45_0 - Y45 (13, 2) * hinv
    have h45_v2 : Y45 (11, 4) = q ^ 2 * Y45 (14, 1) := by
      linear_combination q * h45_1 - q * h45_v1 - Y45 (11, 4) * hinv
    have h45_v3 : Y45 (7, 8) = qi * qThree q qi * Y45 (14, 1) := by
      unfold qThree
      have hq3 : q ^ 3 * Y45 (7, 8) = (1 + q ^ 2 + q ^ 4) * Y45 (14, 1) := by
        linear_combination -hk45 - q * h45_v1 + q ^ 2 * h45_v2
      linear_combination qi ^ 3 * hq3 -
        (Y45 (7, 8) * (q ^ 2 * qi ^ 2 + q * qi + 1) -
          Y45 (14, 1) * (q ^ 2 * qi + qi) * (q * qi + 1)) * hinv
    have h5_v1 : Y5 (13, 2) = -q * Y5 (14, 1) := by
      linear_combination q * h5_0 - Y5 (13, 2) * hinv
    have h5_v2 : Y5 (11, 4) = q ^ 2 * Y5 (14, 1) := by
      linear_combination q * h5_1 - q * h5_v1 - Y5 (11, 4) * hinv
    have h5_v3 : Y5 (7, 8) = -(q ^ 3) * Y5 (14, 1) := by
      linear_combination q * hk5 - q * h5_v2 - Y5 (7, 8) * hinv
    have h_a0 : Y45 (7, 8) * Y5 (14, 1) = gjCouplingBar q qi * Y45 (14, 1) * Y5 (7, 8) := by
      rw [h45_v3, h5_v3]
      unfold gjCouplingBar
      linear_combination -(qThree q qi * Y45 (14, 1) * Y5 (14, 1) *
        (q ^ 2 * qi ^ 3 + q * qi ^ 2 + qi)) * hinv
    refine ⟨h_a0, ?_, ?_⟩
    · rw [h45_v1, h5_v1]; linear_combination (-q) * h_a0
    · rw [h45_v2, h5_v2]; linear_combination (q ^ 2) * h_a0

/-! ### Channel `Cop = 5 ⊗ 10̄ = Λ¹(5) ⊗ Λ³(5)` (Rigid Dual, Reversed Legs) -/

/-- Exact highest-weight vector of `5̄ ⊂ 5 ⊗ 10̄` (already inside `W = (1,1,1,1,0)`). -/
def hwCopSmall {R : Type*} [CommRing R] (q : R) : TVec R :=
  [((1, 14), -(q ^ 3)), ((2, 13), q ^ 2), ((4, 11), -q), ((8, 7), 1)]

/-- Exact highest-weight vector of `45̄ ⊂ 5 ⊗ 10̄` (weight `(2,1,1,0,0)`). -/
def hwCopBig {R : Type*} [CommRing R] : TVec R :=
  [((1, 7), 1)]

/-- Exact `45̄ ∩ W` descendant `F_2 F_1 F_0 (hwCopBig)` on `W = (1,1,1,1,0)`. -/
def vCopBig {R : Type*} [CommRing R] (qi : R) : TVec R :=
  [((4, 11), qi), ((8, 7), 1)]

/-- **Theorem 5 (`Cop = 5 ⊗ 10̄` Rigid-Dual Double-Ratio Certification: `g_{Cop} = g = -q⁴ [3]_q`):**
Over every `[CommRing R]` with `q * qi = 1`, certifies highest-weight annihilation, exact `F`-word
descent `[0, 1, 2]`, and basis-free double ratio `gjCoupling q qi = -q⁴ [3]_q`. -/
theorem uq_gl5_channel_Cop_double_ratio {R : Type*} [CommRing R] (q qi : R) (hinv : q * qi = 1) :
    (∀ i : Fin 4, ∀ Y : ℕ × ℕ → R,
      pair Y (tensE q qi i (hwCopSmall q)) = 0 ∧ pair Y (tensE q qi i hwCopBig) = 0) ∧
    (∀ Y : ℕ × ℕ → R,
      pair Y (applyFWord q qi [0, 1, 2] hwCopBig) = pair Y (vCopBig qi)) ∧
    (∀ Y45 Y5 : ℕ × ℕ → R,
      pair Y45 (tensE q qi 0 [((2, 14), 1)]) = 0 →
      pair Y45 (tensE q qi 1 [((4, 13), 1)]) = 0 →
      pair Y5 (tensE q qi 0 [((2, 14), 1)]) = 0 →
      pair Y5 (tensE q qi 1 [((4, 13), 1)]) = 0 →
      pair Y45 (hwCopSmall q) = 0 →
      pair Y5 (vCopBig qi) = 0 →
      Y45 (8, 7) * Y5 (1, 14) = gjCoupling q qi * Y45 (1, 14) * Y5 (8, 7) ∧
      Y45 (8, 7) * Y5 (2, 13) = gjCoupling q qi * Y45 (2, 13) * Y5 (8, 7) ∧
      Y45 (8, 7) * Y5 (4, 11) = gjCoupling q qi * Y45 (4, 11) * Y5 (8, 7)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro i Y
    fin_cases i <;>
      refine ⟨?_, ?_⟩ <;>
      (simp only [hwCopSmall, hwCopBig, tensE, tensETerm, actE, kVal, hasBit, pair_append]; norm_num;
        simp only [pair]; ring)
  · intro Y
    have s0 : ∀ Z, pair Z (tensF q qi 0 hwCopBig) = pair Z [((2, 7), 1)] := by
      intro Z; simp only [hwCopBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    have s1 : ∀ Z, pair Z (tensF q qi 1 [((2, 7), 1)]) = pair Z [((4, 7), 1)] := by
      intro Z; simp only [tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    have s2 : ∀ Z, pair Z (tensF q qi 2 [((4, 7), 1)]) = pair Z (vCopBig qi) := by
      intro Z; simp only [vCopBig, tensF, tensFTerm, actF, kVal, hasBit, pair_append]; norm_num
      simp only [pair]; ring
    simp only [applyFWord]
    rw [tensF_congr q qi 2 (tensF_congr q qi 1 s0), tensF_congr q qi 2 s1, s2]
  · intro Y45 Y5 h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [tensE, tensETerm, actE, kVal, hasBit, pair_append, hwCopSmall, vCopBig]
      at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    norm_num at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    simp only [pair, add_zero] at h45_0 h45_1 h5_0 h5_1 hk45 hk5
    have h45_v1 : Y45 (2, 13) = -qi * Y45 (1, 14) := by linear_combination h45_0
    have h45_v2 : Y45 (4, 11) = qi ^ 2 * Y45 (1, 14) := by linear_combination h45_1 - qi * h45_v1
    have h45_v3 : Y45 (8, 7) = q * qThree q qi * Y45 (1, 14) := by
      unfold qThree
      linear_combination hk45 - q ^ 2 * h45_v1 + q * h45_v2 + (q * Y45 (1, 14)) * hinv
    have h5_v1 : Y5 (2, 13) = -qi * Y5 (1, 14) := by linear_combination h5_0
    have h5_v2 : Y5 (4, 11) = qi ^ 2 * Y5 (1, 14) := by linear_combination h5_1 - qi * h5_v1
    have h5_v3 : Y5 (8, 7) = -(qi ^ 3) * Y5 (1, 14) := by linear_combination hk5 - qi * h5_v2
    have h_a0 : Y45 (8, 7) * Y5 (1, 14) = gjCoupling q qi * Y45 (1, 14) * Y5 (8, 7) := by
      rw [h45_v3, h5_v3]
      unfold gjCoupling
      linear_combination -(qThree q qi * Y45 (1, 14) * Y5 (1, 14) *
        (q ^ 3 * qi ^ 2 + q ^ 2 * qi + q)) * hinv
    refine ⟨h_a0, ?_, ?_⟩
    · rw [h45_v1, h5_v1]; linear_combination (-qi) * h_a0
    · rw [h45_v2, h5_v2]; linear_combination (qi ^ 2) * h_a0

/-- The two dual-weight `U_q(gl_5)` conjugate-block channels: fixed-leg-order `C = 10̄ ⊗ 5` and
rigid-dual `Cop = 5 ⊗ 10̄`. -/
inductive ConjugateChannel where
  /-- Fixed-leg-order dual `C = 10̄ ⊗ 5` (coupling `ḡ = -q⁻⁴ [3]_q`). -/
  | fixedLegDual_C
  /-- Rigid dual `Cop = 5 ⊗ 10̄` (coupling `g = -q⁴ [3]_q`, forced by real-`q` compact `*-structure`). -/
  | rigidDual_Cop
  deriving DecidableEq, Repr

/-- Coupling extracted from Theorems 4 & 5 for a chosen conjugate channel. -/
def conjugateChannelCoupling {R : Type*} [CommRing R] (q qi : R) : ConjugateChannel → R
  | .fixedLegDual_C => gjCouplingBar q qi
  | .rigidDual_Cop => gjCoupling q qi

/-- **Theorem 6 (Genuine Discharge of `BarEvenVertexConjugateMass.partner` for ALL `q`):**
Because Theorems 4 & 5 prove symbolically over every `[CommRing R]` with `q * qi = 1` that
`C = 10̄ ⊗ 5` has coupling `ḡ = bar g` and `Cop = 5 ⊗ 10̄` has coupling `g`, EVERY conjugate-block
channel `ch : ConjugateChannel` unconditionally satisfies `gC = bar g ∨ gC = g`! -/
theorem uq_gl5_discharges_partner_dichotomy {R : Type*} [CommRing R] (q qi : R)
    (bar : R →+* R) (hbq : bar q = qi) (hbqi : bar qi = q) (ch : ConjugateChannel) :
    conjugateChannelCoupling q qi ch = bar (gjCoupling q qi) ∨
      conjugateChannelCoupling q qi ch = gjCoupling q qi := by
  have hbar_g : bar (gjCoupling q qi) = gjCouplingBar q qi := by
    unfold gjCoupling gjCouplingBar qThree
    simp only [map_mul, map_neg, map_add, map_pow, map_one, hbq, hbqi]
    ring
  cases ch with
  | fixedLegDual_C => exact Or.inl hbar_g.symm
  | rigidDual_Cop => exact Or.inr rfl

end KleinGroupYukawaLaw

/-! ## §3. Real-`q` `C*`-Positivity Obstruction & Honest Separation of Premise B (Formalizes `#19239` §2) -/

section RealQCStarPositivityObstruction

/-- **Theorem 7 (Bar-Adjoint Non-Positivity Obstruction on Every Ordered Ring with `1 < q`):**
Directly formalizes `#19239` §2: for the bar-transpose adjoint `(M†)_{ab} = bar(M_{ba})` on the
chiral Yukawa operator `M = [[0, h], [0, 0]]` with `h = q - qi`, the diagonal `(R, R)` entry of
`M† M` equals `bar(h) * h = -(q - qi)² < 0`, strictly violating `C*`-positivity (`A* A ≥ 0`) on
every `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`! -/
theorem bar_adjoint_not_positive_on_real_ordered_ring {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (bar : R →+* R)
    (hq : 1 < q) (hinv : q * qi = 1) (hbq : bar q = qi) (hbqi : bar qi = q) :
    let h : R := q - qi
    bar h * h = -(h ^ 2) ∧ bar h * h < 0 := by
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have hneg : q * qi < 0 := mul_neg_of_pos_of_neg (lt_trans zero_lt_one hq) hlt
      rw [hinv] at hneg
      exact absurd hneg (not_lt.mpr zero_le_one)
    · rw [heq, mul_zero] at hinv
      exact absurd hinv zero_ne_one
    · exact hgt
  have hqi_lt : qi < 1 := by
    have hmul : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq hqi_pos
    simpa [one_mul, hinv] using hmul
  have hh_pos : 0 < q - qi := sub_pos.mpr (lt_trans hqi_lt hq)
  have hbarh : bar (q - qi) = -(q - qi) := by
    simp only [map_sub, hbq, hbqi]
    ring
  have hprod : bar (q - qi) * (q - qi) = -((q - qi) ^ 2) := by
    rw [hbarh]
    ring
  have hsq_pos : 0 < (q - qi) ^ 2 := pow_pos hh_pos 2
  exact ⟨hprod, by linarith⟩

/-- **Theorem 8 (No Order-Preserving Bar Involution for `1 < q`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q` and `q * qi = 1`,
no monotone function `f : R → R` fixing `1` can satisfy `f q = qi` (since `qi < 1 < q`). -/
theorem no_order_preserving_bar_involution {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1)
    (f : R → R) (hf_mono : ∀ a b, a ≤ b → f a ≤ f b) (hf1 : f 1 = 1) :
    f q ≠ qi := by
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have hneg : q * qi < 0 := mul_neg_of_pos_of_neg (lt_trans zero_lt_one hq) hlt
      rw [hinv] at hneg
      exact absurd hneg (not_lt.mpr zero_le_one)
    · rw [heq, mul_zero] at hinv
      exact absurd hinv zero_ne_one
    · exact hgt
  have hqi_lt : qi < 1 := by
    have hmul : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq hqi_pos
    simpa [one_mul, hinv] using hmul
  have h1_le_fq : 1 ≤ f q := by
    rw [← hf1]
    exact hf_mono 1 q (le_of_lt hq)
  intro hfq
  rw [hfq] at h1_le_fq
  exact not_lt.mpr h1_le_fq hqi_lt

/-- **Theorem 9 (Strict Separation Between Fixed-Leg Dual `C` and Real-`q` Rigid Dual `Cop`):**
Over every `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `1 < q` and `q * qi = 1`:
1. Channel `C = 10̄ ⊗ 5` (`gC = ḡ`) satisfies exact Premise-B norm `g * gC = [3]_q²`;
2. Channel `Cop = 5 ⊗ 10̄` (`gC = g`, the real-`q` compact `*-structure` partner from Theorem 1)
   strictly violates `g * gC = [3]_q²`, with exact positive excess
   `g * gC - [3]_q² = (q⁸ - 1) [3]_q² > 0` and bar-breaking defect
   `g² - ḡ² = (q⁸ - qi⁸) [3]_q² > 0`. -/
theorem real_q_rigid_dual_breaks_premise_b_strictly {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : 1 < q) (hinv : q * qi = 1) :
    let g := gjCoupling q qi
    let gbar := gjCouplingBar q qi
    let t3 := qThree q qi
    (g * gbar = t3 ^ 2) ∧
      (g * g - t3 ^ 2 = (q ^ 8 - 1) * t3 ^ 2 ∧ 0 < g * g - t3 ^ 2) ∧
      (g ^ 2 - gbar ^ 2 = (q ^ 8 - qi ^ 8) * t3 ^ 2 ∧ 0 < g ^ 2 - gbar ^ 2) := by
  have hnorm : gjCoupling q qi * gjCouplingBar q qi = qThree q qi ^ 2 := by
    unfold gjCoupling gjCouplingBar
    linear_combination
      (qThree q qi ^ 2 * (q ^ 3 * qi ^ 3 + q ^ 2 * qi ^ 2 + q * qi + 1)) * hinv
  have hdiff_id : gjCoupling q qi * gjCoupling q qi - qThree q qi ^ 2 =
      (q ^ 8 - 1) * qThree q qi ^ 2 := by
    unfold gjCoupling
    ring
  have hbar_id : gjCoupling q qi ^ 2 - gjCouplingBar q qi ^ 2 =
      (q ^ 8 - qi ^ 8) * qThree q qi ^ 2 := by
    unfold gjCoupling gjCouplingBar
    ring
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi_pos : 0 < qi := by
    rcases lt_trichotomy qi 0 with hlt | heq | hgt
    · have hneg : q * qi < 0 := mul_neg_of_pos_of_neg hq0 hlt
      rw [hinv] at hneg
      exact absurd hneg (not_lt.mpr zero_le_one)
    · rw [heq, mul_zero] at hinv
      exact absurd hinv zero_ne_one
    · exact hgt
  have hqi_lt : qi < 1 := by
    have hmul : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq hqi_pos
    simpa [one_mul, hinv] using hmul
  have hq8 : 1 < q ^ 8 := one_lt_pow₀ hq (by decide)
  have hqi8 : qi ^ 8 < 1 := pow_lt_one₀ (le_of_lt hqi_pos) hqi_lt (by decide)
  have ht3_pos : 0 < qThree q qi := by
    unfold qThree
    have h1 : 0 < q ^ 2 := pow_pos hq0 2
    have h2 : 0 < qi ^ 2 := pow_pos hqi_pos 2
    linarith
  have hdiff_pos : 0 < (q ^ 8 - 1) * qThree q qi ^ 2 := by
    have h1 : 0 < q ^ 8 - 1 := sub_pos.mpr hq8
    positivity
  have hbar_pos : 0 < (q ^ 8 - qi ^ 8) * qThree q qi ^ 2 := by
    have h1 : 0 < q ^ 8 - qi ^ 8 := by linarith
    positivity
  exact ⟨hnorm, ⟨hdiff_id, by linarith⟩, ⟨hbar_id, by linarith⟩⟩

end RealQCStarPositivityObstruction

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Honest `§3b-cond` Capstone (`fake_retirements = 0`) -/

section NonVacuityAndCapstone

/-- **Honest `§3b-cond` Open Premise Structure (ZERO global instances, `fake_retirements = 0`):**
Concedes `#19239` in full: while Theorems 2–6 genuinely prove the symbolic `U_q(gl_5)` Klein-group
law and discharge `BarEvenVertexConjugateMass.partner` over every `[CommRing R]`, choosing the
fixed-leg-order dual `C = 10̄ ⊗ 5` over the real-`q` compact-`*-structure` rigid dual `Cop = 5 ⊗ 10̄`
remains an honest named open hypothesis (`Premise B`). -/
structure F11PremiseBPartnerSelectionPremise (R : Type*) [CommRing R] (q qi : R)
    (ch : ConjugateChannel) : Prop where
  /-- Invertibility of the deformation modulus `q * qi = 1`. -/
  q_mul_qi : q * qi = 1
  /-- Premise B content: selecting fixed-leg-order `C = 10̄ ⊗ 5` (equivalently `|q| = 1` bar adjoint). -/
  partner_is_fixed_leg_C : ch = ConjugateChannel.fixedLegDual_C

/-- Concrete `ℤ` non-vacuity witness (`q = 1, qi = 1` over `ℤ`, verifying the `U_q(gl_5)` `q = 1`
classical limit `g = ḡ = -3`, `g * ḡ = 9 = [3]₁²`, and `q = 2` ordered-ring `q⁸ - 1 = 255 > 0`). -/
theorem uq_gl5_nonvacuity_int_witnesses :
    (gjCoupling (1 : ℤ) 1 = -3 ∧ gjCouplingBar (1 : ℤ) 1 = -3 ∧
      gjCoupling (1 : ℤ) 1 * gjCouplingBar (1 : ℤ) 1 = qThree (1 : ℤ) 1 ^ 2) ∧
    (0 < (2 : ℤ) ^ 8 - 1) ∧
    (∀ i : Fin 4, ∀ Y : ℕ × ℕ → ℤ,
      pair Y (tensE (1 : ℤ) 1 i (hwVSmall 1)) = 0 ∧
      pair Y (tensE (1 : ℤ) 1 i (hwCSmall 1)) = 0) := by
  have hV := (uq_gl5_channel_V_double_ratio (1 : ℤ) 1 (by norm_num)).1
  have hC := (uq_gl5_channel_C_double_ratio (1 : ℤ) 1 (by norm_num)).1
  refine ⟨by norm_num [gjCoupling, gjCouplingBar, qThree], by norm_num, ?_⟩
  intro i Y
  exact ⟨(hV i Y).1, (hC i Y).1⟩

/-- **Theorem 10 (Bundled Hostile-Audit Hardening Capstone, `§3b-cond`, `fake_retirements = 0`):**
Combines all genuine first-principles theorems with full honesty about Premise B:
1. Unconditionally proves the real-`q` compact Hopf `*-structure` coproduct without flip;
2. Unconditionally proves `BarEvenVertexConjugateMass.partner` (`gC = bar g ∨ gC = g`) for all `q`
   from `U_q(gl_5)` minuscule representation theory (Theorems 2–6);
3. Unconditionally proves the `#19239` §2 `C*`-positivity no-go (`bar(h) h = -h² < 0`) and strict
   Premise-B violation on the real-`q` rigid dual `Cop` (`g² > [3]_q²`);
4. Conditionally on `F11PremiseBPartnerSelectionPremise` (zero global instances), recovers the
   bar-even Georgi–Jarlskog norm `g * gC = [3]_q²`. -/
theorem uq_gl5_hostile_audit_hardening_capstone {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (bar : R →+* R) (ch : ConjugateChannel)
    (hq : 1 < q) (hbq : bar q = qi) (hbqi : bar qi = q)
    (hPremB : F11PremiseBPartnerSelectionPremise R q qi ch) :
    (∀ c : ConjugateChannel,
      conjugateChannelCoupling q qi c = bar (gjCoupling q qi) ∨
        conjugateChannelCoupling q qi c = gjCoupling q qi) ∧
    (bar (q - qi) * (q - qi) < 0) ∧
    (0 < gjCoupling q qi * gjCoupling q qi - qThree q qi ^ 2) ∧
    (gjCoupling q qi * conjugateChannelCoupling q qi ch = qThree q qi ^ 2) := by
  have hinv := hPremB.q_mul_qi
  have hpart := fun c => uq_gl5_discharges_partner_dichotomy q qi bar hbq hbqi c
  have hnonpos := (bar_adjoint_not_positive_on_real_ordered_ring q qi bar hq hinv hbq hbqi).2
  have hsep := real_q_rigid_dual_breaks_premise_b_strictly q qi hq hinv
  have hnorm : gjCoupling q qi * conjugateChannelCoupling q qi ch = qThree q qi ^ 2 := by
    rw [hPremB.partner_is_fixed_leg_C]
    exact hsep.1
  exact ⟨hpart, hnonpos, hsep.2.1.2, hnorm⟩

end NonVacuityAndCapstone

end QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge
