import QOU.PreTranscription.T2FureyDivisionAlgebraBreaking
import Mathlib.Tactic.NoncommRing

/-!
# `QOU.PreTranscription.T2FureyNestedEmbeddings` — Furey, *Standard Model symmetries and the nested embeddings of ℝ ⊂ ℂ ⊂ ℍ ⊂ 𝕆* (arXiv 2607.18450), algebraic part

Ring-first; `2` regular where stated.  Monomial models `oL, oR, qL, qR, cI, cK` from
`T2FureyDivisionAlgebraBreaking` (tables checked against the records there).

* `LO_free`: the 64 products `L_S = L_{e_{s₁}}⋯L_{e_{s_k}}`, `S ⊆ {1..6}`, are independent: `L_𝕆 = End_ℝ(𝕆) ≅ Cl(0,6)`
  (with `R_𝕆 ⊆ L_𝕆 ⊆ R_𝕆` from `T2FureyDivisionAlgebras.two_R_e*`, `two_L_e*`).
* `BH_free`: the 16 products `L_a R_b` are independent: `B_ℍ = L_ℍ ⊗ R_ℍ = End_ℝ(ℍ)`.
* Centralizers (§5, §6): `BO_centralizer_L7` (`64 → 32`, `M₄(ℂ)`), `BO_centralizer_L7R7` (`32 → 20`,
  `M₃(ℂ) ⊕ ℂ`), `BH_centralizer_L3` (`16 → 8`, `M₂(ℂ)`), `BH_centralizer_L3R3` (`8 → 4`, `ℂ ⊕ ℂ`): `Δ_SM → Δ_LE`.
* `P_traces`, `condI_*`, `condII_*`: conditions (I), (II) and the forms
  `Y = ⅓P_{𝕆₂} + ½P_ℍ + P_ℂ`, `Q = ⅓P_{𝕆₂} + P_{ℍ₂} + P_ℂ` (`Σ (1/n) 𝕀_n`), `Y₀ = Y − ⅜𝕀`.
* `lie_jordan`: the four product rules of `m(a,b) = ab + ba†` (eq. (LJ)) in any ring with anti-involution.
* `endRC_cl20`: `End_ℝ(ℂ) ≅ Cl(2,0)`.
-/

namespace QOU.PreTranscription.T2FureyNestedEmbeddings

open QOU.PreTranscription.T2FureyMonomialOperators
open QOU.PreTranscription.T2FureyDivisionAlgebras
open QOU.PreTranscription.T2FureyDivisionAlgebraBreaking
open Combo


/-- The 64 monomials `L_S` (`S ⊆ {1,…,6}`, increasing products), as combinations. -/
def LSfam (k : Fin 64) : Combo 3 := ([[(1, Mono.one)],
  [(1, (oL (ob 1)))],
  [(1, (oL (ob 2)))],
  [(1, (oL (ob 3)))],
  [(1, (oL (ob 4)))],
  [(1, (oL (ob 5)))],
  [(1, (oL (ob 6)))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 2))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 4)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 4)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 5)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 3)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))))]] : List (Combo 3)).getD k.val []

set_option maxRecDepth 100000 in
theorem LS_orth : orthB LSfam (fun _ => 8) = true := by decide +kernel

/-- `L_𝕆 = End_ℝ(𝕆)`: the 64 Clifford monomials are linearly independent (`2` regular), so they form a
basis of the 64-dimensional `End(R^8)` over a field. -/
theorem LO_free {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0) (c : Fin 64 → R) :
    (∀ v d, ∑ k, c k * act (LSfam k) v d = 0) ↔ ∀ k, c k = 0 :=
  diag_criterion LSfam (fun _ => 8) (orth_of_B LS_orth)
    (fun _ => by have := pow_two_regular h2 3; norm_num at this ⊢; exact this) c

/-- `B_ℍ`: the 16 products `L_a R_b`. -/
def BHfam (k : Fin 16) : Combo 2 := ([[(1, Mono.comp (qL 0) (qR 0))], [(1, Mono.comp (qL 0) (qR 1))], [(1, Mono.comp (qL 0) (qR 2))], [(1, Mono.comp (qL 0) (qR 3))], [(1, Mono.comp (qL 1) (qR 0))], [(1, Mono.comp (qL 1) (qR 1))], [(1, Mono.comp (qL 1) (qR 2))], [(1, Mono.comp (qL 1) (qR 3))], [(1, Mono.comp (qL 2) (qR 0))], [(1, Mono.comp (qL 2) (qR 1))], [(1, Mono.comp (qL 2) (qR 2))], [(1, Mono.comp (qL 2) (qR 3))], [(1, Mono.comp (qL 3) (qR 0))], [(1, Mono.comp (qL 3) (qR 1))], [(1, Mono.comp (qL 3) (qR 2))], [(1, Mono.comp (qL 3) (qR 3))]] : List (Combo 2)).getD k.val []

set_option maxRecDepth 100000 in
theorem BH_orth : orthB BHfam (fun _ => 4) = true := by decide +kernel

theorem BH_free {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0) (c : Fin 16 → R) :
    (∀ v d, ∑ k, c k * act (BHfam k) v d = 0) ↔ ∀ k, c k = 0 :=
  diag_criterion BHfam (fun _ => 4) (orth_of_B BH_orth)
    (fun _ => by have := pow_two_regular h2 2; norm_num at this ⊢; exact this) c


/-! ### BO_L7 -/
def BO_L7_A : Combo 3 := [(1, Mono.one)]
def BO_L7_B : Combo 3 := [(1, oL (ob 7))]
def BO_L7_C : Combo 3 := [(1, oL (ob 7))]
def BO_L7_D : Combo 3 := [(1, Mono.one)]
def BO_L7_N (i : Fin 32) : Combo 3 := ([[(1, Mono.one)],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 2))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 3)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 4)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 4)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 5)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))))]] : List (Combo 3)).getD i.val []
def BO_L7_Cf (j : Fin 32) : Combo 3 := ([[(1, (oL (ob 1)))],
  [(1, (oL (ob 2)))],
  [(1, (oL (ob 3)))],
  [(1, (oL (ob 4)))],
  [(1, (oL (ob 5)))],
  [(1, (oL (ob 6)))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 3)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))))]] : List (Combo 3)).getD j.val []
def BO_L7_exp (j : Fin 32) : ℕ := ([5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem BO_L7_ker_B : (List.finRange 32).all (fun i =>
    isZeroB (sandwich BO_L7_A BO_L7_B BO_L7_C BO_L7_D (BO_L7_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem BO_L7_orth_B : orthB (fun j => sandwich BO_L7_A BO_L7_B BO_L7_C BO_L7_D (BO_L7_Cf j))
    (fun j => 2 ^ BO_L7_exp j) = true := by decide +kernel

/-- `C_{B_𝕆}(L_{e₇})`: the even Clifford monomials (32): `M₄(ℂ)`. -/
theorem BO_L7_centralizer {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 32 → R) (b : Fin 32 → R) :
    (∀ v d, act BO_L7_A (fun e => opOf BO_L7_N a (act BO_L7_B v) e + opOf BO_L7_Cf b (act BO_L7_B v) e) d -
        act BO_L7_C (fun e => opOf BO_L7_N a (act BO_L7_D v) e + opOf BO_L7_Cf b (act BO_L7_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted BO_L7_A BO_L7_B BO_L7_C BO_L7_D BO_L7_N BO_L7_Cf (fun j => 2 ^ BO_L7_exp j) ?_
    (orth_of_B BO_L7_orth_B) ?_ a b
  · intro i
    have h := BO_L7_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (BO_L7_exp j) x hx


/-! ### BO_L7R7 -/
def BO_L7R7_A : Combo 3 := [(1, Mono.one)]
def BO_L7R7_B : Combo 3 := [(1, oR (ob 7))]
def BO_L7R7_C : Combo 3 := [(1, oR (ob 7))]
def BO_L7R7_D : Combo 3 := [(1, Mono.one)]
def BO_L7R7_N (i : Fin 20) : Combo 3 := ([[(1, Mono.one)],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 6)))), (1, (Mono.comp (oL (ob 2)) (oL (ob 3))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 6))))],
  [(-1, (Mono.comp (oL (ob 1)) (oL (ob 5)))), (1, (Mono.comp (oL (ob 3)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 4)))), (1, (Mono.comp (oL (ob 3)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 2)))), (1, (Mono.comp (oL (ob 3)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 4)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 5)))), (1, (Mono.comp (oL (ob 4)) (oL (ob 6))))],
  [(-1, (Mono.comp (oL (ob 2)) (oL (ob 4)))), (1, (Mono.comp (oL (ob 5)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))), (1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))), (1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))), (1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))), (1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))), (1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))), (1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))))]] : List (Combo 3)).getD i.val []
def BO_L7R7_Cf (j : Fin 12) : Combo 3 := ([[(1, (Mono.comp (oL (ob 1)) (oL (ob 6)))), (-1, (Mono.comp (oL (ob 2)) (oL (ob 3))))],
  [(-1, (Mono.comp (oL (ob 1)) (oL (ob 5)))), (-1, (Mono.comp (oL (ob 3)) (oL (ob 4))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 4)))), (-1, (Mono.comp (oL (ob 3)) (oL (ob 5))))],
  [(1, (Mono.comp (oL (ob 1)) (oL (ob 2)))), (-1, (Mono.comp (oL (ob 3)) (oL (ob 6))))],
  [(1, (Mono.comp (oL (ob 2)) (oL (ob 5)))), (-1, (Mono.comp (oL (ob 4)) (oL (ob 6))))],
  [(-1, (Mono.comp (oL (ob 2)) (oL (ob 4)))), (-1, (Mono.comp (oL (ob 5)) (oL (ob 6))))],
  [(-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 5)))))), (-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (oL (ob 4)))))), (-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))), (-1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 5))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 5)) (oL (ob 6)))))), (-1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (oL (ob 6))))))],
  [(-1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 6)))))), (-1, (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))],
  [(1, (Mono.comp (oL (ob 1)) (Mono.comp (oL (ob 2)) (Mono.comp (oL (ob 4)) (oL (ob 5)))))), (-1, (Mono.comp (oL (ob 3)) (Mono.comp (oL (ob 4)) (Mono.comp (oL (ob 5)) (oL (ob 6))))))]] : List (Combo 3)).getD j.val []
def BO_L7R7_exp (j : Fin 12) : ℕ := ([6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem BO_L7R7_ker_B : (List.finRange 20).all (fun i =>
    isZeroB (sandwich BO_L7R7_A BO_L7R7_B BO_L7R7_C BO_L7R7_D (BO_L7R7_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem BO_L7R7_orth_B : orthB (fun j => sandwich BO_L7R7_A BO_L7R7_B BO_L7R7_C BO_L7R7_D (BO_L7R7_Cf j))
    (fun j => 2 ^ BO_L7R7_exp j) = true := by decide +kernel

/-- `C_{B_𝕆}(L_{e₇}, R_{e₇})` inside the even part: 20 generators (`M₃(ℂ) ⊕ ℂ`), the 12 combinations `Cf` are excluded. -/
theorem BO_L7R7_centralizer {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 20 → R) (b : Fin 12 → R) :
    (∀ v d, act BO_L7R7_A (fun e => opOf BO_L7R7_N a (act BO_L7R7_B v) e + opOf BO_L7R7_Cf b (act BO_L7R7_B v) e) d -
        act BO_L7R7_C (fun e => opOf BO_L7R7_N a (act BO_L7R7_D v) e + opOf BO_L7R7_Cf b (act BO_L7R7_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted BO_L7R7_A BO_L7R7_B BO_L7R7_C BO_L7R7_D BO_L7R7_N BO_L7R7_Cf (fun j => 2 ^ BO_L7R7_exp j) ?_
    (orth_of_B BO_L7R7_orth_B) ?_ a b
  · intro i
    have h := BO_L7R7_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (BO_L7R7_exp j) x hx


/-! ### BH_L3 -/
def BH_L3_A : Combo 2 := [(1, Mono.one)]
def BH_L3_B : Combo 2 := [(1, qL 3)]
def BH_L3_C : Combo 2 := [(1, qL 3)]
def BH_L3_D : Combo 2 := [(1, Mono.one)]
def BH_L3_N (i : Fin 8) : Combo 2 := ([[(1, Mono.comp (qL 0) (qR 0))],
  [(1, Mono.comp (qL 0) (qR 1))],
  [(1, Mono.comp (qL 0) (qR 2))],
  [(1, Mono.comp (qL 0) (qR 3))],
  [(1, Mono.comp (qL 3) (qR 0))],
  [(1, Mono.comp (qL 3) (qR 1))],
  [(1, Mono.comp (qL 3) (qR 2))],
  [(1, Mono.comp (qL 3) (qR 3))]] : List (Combo 2)).getD i.val []
def BH_L3_Cf (j : Fin 8) : Combo 2 := ([[(1, Mono.comp (qL 1) (qR 0))],
  [(1, Mono.comp (qL 1) (qR 1))],
  [(1, Mono.comp (qL 1) (qR 2))],
  [(1, Mono.comp (qL 1) (qR 3))],
  [(1, Mono.comp (qL 2) (qR 0))],
  [(1, Mono.comp (qL 2) (qR 1))],
  [(1, Mono.comp (qL 2) (qR 2))],
  [(1, Mono.comp (qL 2) (qR 3))]] : List (Combo 2)).getD j.val []
def BH_L3_exp (j : Fin 8) : ℕ := ([4, 4, 4, 4, 4, 4, 4, 4] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem BH_L3_ker_B : (List.finRange 8).all (fun i =>
    isZeroB (sandwich BH_L3_A BH_L3_B BH_L3_C BH_L3_D (BH_L3_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem BH_L3_orth_B : orthB (fun j => sandwich BH_L3_A BH_L3_B BH_L3_C BH_L3_D (BH_L3_Cf j))
    (fun j => 2 ^ BH_L3_exp j) = true := by decide +kernel

/-- `C_{B_ℍ}(L_{ε₃})`: `L_a R_b` with `a ∈ {0,3}` (8): `M₂(ℂ)` (pre-Higgs `Δ_SM`). -/
theorem BH_L3_centralizer {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 8 → R) (b : Fin 8 → R) :
    (∀ v d, act BH_L3_A (fun e => opOf BH_L3_N a (act BH_L3_B v) e + opOf BH_L3_Cf b (act BH_L3_B v) e) d -
        act BH_L3_C (fun e => opOf BH_L3_N a (act BH_L3_D v) e + opOf BH_L3_Cf b (act BH_L3_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted BH_L3_A BH_L3_B BH_L3_C BH_L3_D BH_L3_N BH_L3_Cf (fun j => 2 ^ BH_L3_exp j) ?_
    (orth_of_B BH_L3_orth_B) ?_ a b
  · intro i
    have h := BH_L3_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (BH_L3_exp j) x hx


/-! ### BH_L3R3 -/
def BH_L3R3_A : Combo 2 := [(1, Mono.one)]
def BH_L3R3_B : Combo 2 := [(1, qR 3)]
def BH_L3R3_C : Combo 2 := [(1, qR 3)]
def BH_L3R3_D : Combo 2 := [(1, Mono.one)]
def BH_L3R3_N (i : Fin 4) : Combo 2 := ([[(1, Mono.comp (qL 0) (qR 0))],
  [(1, Mono.comp (qL 0) (qR 3))],
  [(1, Mono.comp (qL 3) (qR 0))],
  [(1, Mono.comp (qL 3) (qR 3))]] : List (Combo 2)).getD i.val []
def BH_L3R3_Cf (j : Fin 4) : Combo 2 := ([[(1, Mono.comp (qL 0) (qR 1))],
  [(1, Mono.comp (qL 0) (qR 2))],
  [(1, Mono.comp (qL 3) (qR 1))],
  [(1, Mono.comp (qL 3) (qR 2))]] : List (Combo 2)).getD j.val []
def BH_L3R3_exp (j : Fin 4) : ℕ := ([4, 4, 4, 4] : List ℕ).getD j.val 0

set_option maxRecDepth 100000 in
theorem BH_L3R3_ker_B : (List.finRange 4).all (fun i =>
    isZeroB (sandwich BH_L3R3_A BH_L3R3_B BH_L3R3_C BH_L3R3_D (BH_L3R3_N i))) = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem BH_L3R3_orth_B : orthB (fun j => sandwich BH_L3R3_A BH_L3R3_B BH_L3R3_C BH_L3R3_D (BH_L3R3_Cf j))
    (fun j => 2 ^ BH_L3R3_exp j) = true := by decide +kernel

/-- **EWSB** (§6): inside `C(L_{ε₃})`, commuting also with `R_{ε₃}` leaves `L_a R_b`, `a, b ∈ {0,3}` (4): `ℂ ⊗ ℂ ≅ ℂ ⊕ ℂ` (post-Higgs `Δ_LE`). -/
theorem BH_L3R3_centralizer {R : Type*} [CommRing R] (h2 : ∀ x : R, 2 * x = 0 → x = 0)
    (a : Fin 4 → R) (b : Fin 4 → R) :
    (∀ v d, act BH_L3R3_A (fun e => opOf BH_L3R3_N a (act BH_L3R3_B v) e + opOf BH_L3R3_Cf b (act BH_L3R3_B v) e) d -
        act BH_L3R3_C (fun e => opOf BH_L3R3_N a (act BH_L3R3_D v) e + opOf BH_L3R3_Cf b (act BH_L3R3_D v) e) d = 0) ↔
      ∀ j, b j = 0 := by
  refine stage_adapted BH_L3R3_A BH_L3R3_B BH_L3R3_C BH_L3R3_D BH_L3R3_N BH_L3R3_Cf (fun j => 2 ^ BH_L3R3_exp j) ?_
    (orth_of_B BH_L3R3_orth_B) ?_ a b
  · intro i
    have h := BH_L3R3_ker_B
    simp only [List.all_eq_true, List.mem_finRange, true_implies] at h
    exact isZero_of_B (h i)
  · intro j x hx
    exact pow_two_regular h2 (BH_L3R3_exp j) x hx


/-! ## Projectors, traces, conditions (I) and (II), `Y` and `Q` -/

/-- Real traces: `tr(L_{e₇}R_{e₇}) = 4` on `𝕆`, so `tr(2P_{𝕆₁}) = 4`, `tr(2P_{𝕆₂}) = 12`;
`tr(L_{ε₃}R_{ε₃}) = 0` on `ℍ`, so `tr(2P_{ℍ₁}) = tr(2P_{ℍ₂}) = 4`; `tr 1_ℍ = 4`, `tr 1_ℂ = 2`. -/
theorem P_traces :
    trB [(1, (Mono.one : Mono 3)), (-1, Mono.comp (oL (ob 7)) (oR (ob 7)))] = 4 ∧
    trB [(1, (Mono.one : Mono 3)), (1, Mono.comp (oL (ob 7)) (oR (ob 7)))] = 12 ∧
    trB [(1, (Mono.one : Mono 2)), (-1, Mono.comp (qL 3) (qR 3))] = 4 ∧
    trB [(1, (Mono.one : Mono 2)), (1, Mono.comp (qL 3) (qR 3))] = 4 ∧
    trB [(1, (Mono.one : Mono 2))] = 4 ∧ trB [(1, (Mono.one : Mono 1))] = 2 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Traces of `J² · (2P)` for the complex structures `J_𝕆 = L_{e₇}`, `J_ℍ = L_{ε₃}`, `J_ℂ = i`
(condition (II) is linear in these). -/
theorem J_traces :
    trB (comp [(1, oL (ob 7))] (comp [(1, oL (ob 7))]
      [(1, (Mono.one : Mono 3)), (-1, Mono.comp (oL (ob 7)) (oR (ob 7)))])) = -4 ∧
    trB (comp [(1, oL (ob 7))] (comp [(1, oL (ob 7))]
      [(1, (Mono.one : Mono 3)), (1, Mono.comp (oL (ob 7)) (oR (ob 7)))])) = -12 ∧
    trB (comp [(1, qL 3)] (comp [(1, qL 3)] [(2, (Mono.one : Mono 2))])) = -8 ∧
    trB (comp [(1, qL 3)] (comp [(1, qL 3)]
      [(1, (Mono.one : Mono 2)), (1, Mono.comp (qL 3) (qR 3))])) = -4 ∧
    trB (comp [(1, cI)] (comp [(1, cI)] [(2, (Mono.one : Mono 1))])) = -4 := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

variable {R : Type*} [CommRing R]

/-- Condition (I), octonion part: `(1 − L_{e₇}R_{e₇}) x = 2(x₀ + x₇e₇)` and `(1 + L_{e₇}R_{e₇}) e₇ = 0`;
hence `ℓ(e₇) = 0` for `ℓ = J(α₁·2P_{𝕆₁} + α₂·2P_{𝕆₂})` forces `2α₁ = 0`. -/
theorem condI_O (x : Oct R) :
    x - Oct.e7 * (x * Oct.e7) = ⟨x.x0 + x.x0, 0, 0, 0, 0, 0, 0, x.x7 + x.x7⟩ ∧
    Oct.e7 + Oct.e7 * (Oct.e7 * Oct.e7) = (⟨0, 0, 0, 0, 0, 0, 0, 0⟩ : Oct R) := by
  constructor <;> ext <;> simp [Oct.mul_def, Oct.sub_def, Oct.add_def, Oct.e7] <;> ring

/-- Condition (I), quaternion part (`Q`): `(1 − L_{ε₃}R_{ε₃}) x = 2(x₀ + x₃ε₃)`, `(1 + L_{ε₃}R_{ε₃}) ε₃ = 0`. -/
theorem condI_H (x : Quat R) :
    x - Quat.ε3 * (x * Quat.ε3) = ⟨x.x0 + x.x0, 0, 0, x.x3 + x.x3⟩ ∧
    Quat.ε3 + Quat.ε3 * (Quat.ε3 * Quat.ε3) = (⟨0, 0, 0, 0⟩ : Quat R) := by
  constructor <;> ext <;> simp [Quat.mul_def, Quat.sub_def, Quat.add_def, Quat.ε3] <;> ring

/-- Condition (II) for `Y` (with `α₁ = 0`, traces from `J_traces`, `4` regular):
`12α₂ = 8β = 4γ ⇔ 3α₂ = 2β = γ`; solutions are `(α₂, β, γ) = γ(⅓, ½, 1)`, i.e. `6α₂ = 2γ`, `6β = 3γ`. -/
theorem condII_Y (h4 : ∀ x : R, 4 * x = 0 → x = 0) (a2 b g : R) :
    (12 * a2 = 8 * b ∧ 8 * b = 4 * g) ↔ (3 * a2 = 2 * b ∧ 2 * b = g) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨sub_eq_zero.mp (h4 _ (by linear_combination h1)), sub_eq_zero.mp (h4 _ (by linear_combination h2))⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination 4 * h1, by linear_combination 4 * h2⟩

theorem condII_Y_solution (a2 b g : R) (h : 3 * a2 = 2 * b ∧ 2 * b = g) :
    6 * a2 = 2 * g ∧ 6 * b = 3 * g := by
  obtain ⟨h1, h2⟩ := h
  exact ⟨by linear_combination 2 * h1 + 2 * h2, by linear_combination 3 * h2⟩

/-- Condition (II) for `Q` (`α₁ = β₁ = 0`; `tr(J_ℍ² 2P_{ℍ₂}) = −4`): `12α₂ = 4β₂ = 4γ ⇔ 3α₂ = β₂ = γ`. -/
theorem condII_Q (h4 : ∀ x : R, 4 * x = 0 → x = 0) (a2 b2 g : R) :
    (12 * a2 = 4 * b2 ∧ 4 * b2 = 4 * g) ↔ (3 * a2 = b2 ∧ b2 = g) := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨sub_eq_zero.mp (h4 _ (by linear_combination h1)), sub_eq_zero.mp (h4 _ (by linear_combination h2))⟩
  · rintro ⟨h1, h2⟩; exact ⟨by linear_combination 4 * h1, by linear_combination 4 * h2⟩

/-- **`Σ (1/n) 𝕀_{n×n}`** (Observation (c)): with complex ranks `n = tr_ℝ(P)/2` = `3` (`P_{𝕆₂}`), `2` (`P_ℍ`),
`1` (`P_ℂ`), `1` (`P_{ℍ₂}`), the coefficients of `6Y = 2P_{𝕆₂} + 3P_ℍ + 6P_ℂ` and
`6Q = 2P_{𝕆₂} + 6P_{ℍ₂} + 6P_ℂ` satisfy `coeff · n = 6` (each block has complex trace 1).
Traceless forms: `tr_ℝ(6Y) = tr_ℝ(6Q) = 36` on the `16`-dimensional `𝕍`, so `Y₀ = Y − ⅜𝕀`, `Q₀ = Q − ⅜𝕀`
(`8 · 36 = 18 · 16`). -/
theorem sum_one_over_n :
    (2 * 3 = 6 ∧ 3 * 2 = 6 ∧ 6 * 1 = 6) ∧ (2 * 3 = 6 ∧ 6 * 1 = 6 ∧ 6 * 1 = 6) ∧
    (2 * 6 + 3 * 4 + 6 * 2 = 36) ∧ (2 * 6 + 6 * 2 + 6 * 2 = 36) ∧ (8 * 36 = 18 * 16) ∧
    (8 + 4 + 2 + 1 = 15) ∧ (15 + 1 = 16) := by decide

/-- Real dimensions: `Δ_SM = ℂ ⊕ M₃(ℂ) ⊕ M₂(ℂ) ⊕ ℂ ⊕ ℝ` (31), `Δ_LE` (27); Lie parts
`u(1) ⊕ u(3) ⊕ u(2) ⊕ u(1)` (15) and `u(1) ⊕ u(3) ⊕ u(1)³` (13); `g_SM` (12) and `g_LE` (9) after (I), (II). -/
theorem delta_dims :
    2 + 18 + 8 + 2 + 1 = 31 ∧ 2 + 18 + 2 + 2 + 2 + 1 = 27 ∧ 1 + 9 + 4 + 1 = 15 ∧
    1 + 9 + 1 + 1 + 1 = 13 ∧ 8 + 3 + 1 = 12 ∧ 8 + 1 = 9 := by decide

/-- **Lie–Jordan splitting** (eq. (LJ)): in any ring with an anti-involution `†`, `m(a,b) = ab + ba†`
restricts to `{h,h'}`, `[u,u']`, `{h,u}`, `[u,h]` on hermitian `h, h'` and anti-hermitian `u, u'`; the
anticommutator of hermitians is hermitian and the commutator of anti-hermitians anti-hermitian. -/
theorem lie_jordan {A : Type*} [Ring A] (st : A → A) (hmul : ∀ a b, st (a * b) = st b * st a)
    (hadd : ∀ a b, st (a + b) = st a + st b) (hneg : ∀ a, st (-a) = -st a)
    (h h' u u' : A) (hh : st h = h) (hh' : st h' = h') (hu : st u = -u) (hu' : st u' = -u') :
    (h * h' + h' * st h = h * h' + h' * h) ∧ (u * u' + u' * st u = u * u' - u' * u) ∧
    (h * u + u * st h = h * u + u * h) ∧ (u * h + h * st u = u * h - h * u) ∧
    st (h * h' + h' * h) = h * h' + h' * h ∧ st (u * u' - u' * u) = -(u * u' - u' * u) := by
  have hsub : ∀ a b, st (a - b) = st a - st b := by
    intro a b; rw [sub_eq_add_neg, hadd, hneg, ← sub_eq_add_neg]
  refine ⟨by rw [hh], by rw [hu]; noncomm_ring, by rw [hh], by rw [hu]; noncomm_ring, ?_, ?_⟩
  · rw [hadd, hmul, hmul, hh, hh']; abel
  · rw [hsub, hmul, hmul, hu, hu']; noncomm_ring

/-- `End_ℝ(ℂ) ≅ Cl(2,0)` (eq. (endRC)): complex conjugation `K` and `iK` square to `+1` and anticommute. -/
theorem endRC_cl20 :
    Mono.comp cK cK = Mono.one ∧ Mono.comp (Mono.comp cI cK) (Mono.comp cI cK) = Mono.one ∧
    Mono.comp cK (Mono.comp cI cK) = Mono.neg (Mono.comp (Mono.comp cI cK) cK) := by
  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel

end QOU.PreTranscription.T2FureyNestedEmbeddings
