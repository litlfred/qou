import QOU.PreTranscription.T2FureyDivisionAlgebraBreaking
set_option linter.unusedSimpArgs false

/-!
# `QOU.PreTranscription.T2FureyTrioCharges` — charge spectra on `ℍ ⊗ 𝕆` (Furey–Hughes, arXiv 2409.17948)

Ring-first.  `ℍ ⊗ 𝕆 ≅ R^32` (bits 0–1: `ℍ`, bits 2–4: `𝕆`, same bit labels as
`T2FureyDivisionAlgebraBreaking`).  Operators: `a = L_{e₇}`, `b = L_{ε₃}`, `c = R_{e₇}`, `d = R_{ε₃}`
(`abcd_spec`).  The complex structure is `J = −a` (`a² = −1`), and `σ = ab`, `τ = ac`, `ρ = ad` are
three commuting involutions (`involutions`).

For each of the six charge operators `6·δ` (hypercharge `Y` and electric charge `Q` on the
three triality representations `V` (vector), `P` (spinor), `M` (co-spinor)), the integer combination
`op` of `a, b, c, d` satisfies `a·op = S` with `S` a combination of `1, σ, τ, ρ` (`*_rel`); hence on the
joint eigenprojector `Π(ε) = (1+ε₁σ)(1+ε₂τ)(1+ε₃ρ)` the operator `−J·op = a·op` acts by the integer
`λ(ε)` (`*_eigen`).  Traces of `Π(ε)` (`Pi3_trace`: `48` or `16`, i.e. real rank `6` or `2`) and the
values (`spectrum_table`) give the charge spectra in units of `1/6`:
`V_Y: −5/6 (12), −1/2 (4), 1/6 (12), 1/2 (4)`; `P_Y: −1/3, −1, 2/3, 0`; `M_Y: 1/6, 1/2`.
-/

namespace QOU.PreTranscription.T2FureyTrioCharges

open QOU.PreTranscription.T2FureyMonomialOperators
open QOU.PreTranscription.T2FureyDivisionAlgebraBreaking
open Combo

def liftO5 (M : Mono 3) : Mono 5 :=
  ⟨⟨4 * M.mask.val, by have := M.mask.isLt; simp only [Nat.reducePow] at *; omega⟩,
    fun b => M.sgn ⟨b.val / 4, by have := b.isLt; simp only [Nat.reducePow] at *; omega⟩⟩
def liftH5 (M : Mono 2) : Mono 5 :=
  ⟨⟨M.mask.val, by have := M.mask.isLt; simp only [Nat.reducePow] at *; omega⟩,
    fun b => M.sgn ⟨b.val % 4, by simp only [Nat.reducePow]; omega⟩⟩

def ha : Mono 5 := ⟨20, fun b => (4294901760 : ℕ).testBit b.val⟩
def hb : Mono 5 := ⟨3, fun b => (3435973836 : ℕ).testBit b.val⟩
def hc : Mono 5 := ⟨20, fun b => (15794160 : ℕ).testBit b.val⟩
def hd : Mono 5 := ⟨3, fun b => (2863311530 : ℕ).testBit b.val⟩
def sg : Mono 5 := ⟨23, fun b => (859032780 : ℕ).testBit b.val⟩
def ta : Mono 5 := ⟨0, fun b => (15728655 : ℕ).testBit b.val⟩
def rh : Mono 5 := ⟨23, fun b => (1431677610 : ℕ).testBit b.val⟩

set_option maxRecDepth 100000 in
/-- The literals are `L_{e₇}`, `L_{ε₃}`, `R_{e₇}`, `R_{ε₃}` on `ℍ ⊗ 𝕆` and `σ = ab`, `τ = ac`, `ρ = ad`. -/
theorem abcd_spec :
    ha = liftO5 (oL (ob 7)) ∧ hb = liftH5 (qL 3) ∧ hc = liftO5 (oR (ob 7)) ∧ hd = liftH5 (qR 3) ∧
    sg = Mono.comp ha hb ∧ ta = Mono.comp ha hc ∧ rh = Mono.comp ha hd := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> decide +kernel

set_option maxRecDepth 100000 in
/-- `a² = b² = c² = d² = −1`, `a,b,c,d` pairwise commute, so `σ, τ, ρ` are commuting involutions. -/
theorem involutions :
    (∀ s ∈ [ha, hb, hc, hd], Mono.comp s s = Mono.neg Mono.one) ∧
    (∀ s ∈ [ha, hb, hc, hd], ∀ t ∈ [ha, hb, hc, hd], Mono.comp s t = Mono.comp t s) ∧
    (∀ s ∈ [sg, ta, rh], Mono.comp s s = Mono.one) ∧
    (∀ s ∈ [sg, ta, rh], ∀ t ∈ [sg, ta, rh], Mono.comp s t = Mono.comp t s) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> decide +kernel

/-- Joint eigenprojector `Π(ε) = (1+ε₁σ)(1+ε₂τ)(1+ε₃ρ)`. -/
def Pi3 (e1 e2 e3 : ℤ) : Combo 5 := proj [(sg, e1), (ta, e2), (rh, e3)]

theorem str_eig {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) :
    (∀ d, Mono.act sg (act (Pi3 e1 e2 e3) v) d = (e1 : R) * act (Pi3 e1 e2 e3) v d) ∧
    (∀ d, Mono.act ta (act (Pi3 e1 e2 e3) v) d = (e2 : R) * act (Pi3 e1 e2 e3) v d) ∧
    (∀ d, Mono.act rh (act (Pi3 e1 e2 e3) v) d = (e3 : R) * act (Pi3 e1 e2 e3) v d) := by
  obtain ⟨-, -, hsq, hcomm⟩ := involutions
  have hc : ∀ s ∈ [sg, ta, rh], ∀ p ∈ [(sg, e1), (ta, e2), (rh, e3)],
      Mono.comp s p.1 = Mono.comp p.1 s := by
    intro s hs p hp
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
    rcases hp with rfl | rfl | rfl <;> exact hcomm s hs _ (by simp)
  have E : ∀ (s : Mono 5) (e : ℤ), s ∈ [sg, ta, rh] → e * e = 1 →
      (s, e) ∈ [(sg, e1), (ta, e2), (rh, e3)] →
      ∀ d, Mono.act s (act (Pi3 e1 e2 e3) v) d = (e : R) * act (Pi3 e1 e2 e3) v d :=
    fun s e hs he hm d => act_proj_eigen s e he (hsq s hs) _ hm (hc s hs) v d
  exact ⟨E sg e1 (by simp) h1 (by simp), E ta e2 (by simp) h2 (by simp),
    E rh e3 (by simp) h3 (by simp)⟩

/-- The eight sign patterns `(ε₁, ε₂, ε₃)`. -/
def signs3 : List (ℤ × ℤ × ℤ) :=
  [(1, 1, 1), (1, 1, -1), (1, -1, 1), (1, -1, -1), (-1, 1, 1), (-1, 1, -1), (-1, -1, 1), (-1, -1, -1)]

set_option maxRecDepth 100000 in
/-- `tr Π(ε) ∈ {48, 16}`; with `Π(ε)² = 8Π(ε)` this is real rank `6` (`ε₂ = +1`) or `2` (`ε₂ = −1`). -/
theorem Pi3_trace : signs3.map (fun e => trB (Pi3 e.1 e.2.1 e.2.2)) = [48, 48, 16, 16, 48, 48, 16, 16] := by
  decide +kernel

/-- `6δ` for `V_Y`: `op_VY = [(1, ha), (-3, hb), (-1, hc)]` (combination of `a,b,c,d`). -/
def opVY : Combo 5 := [(1, ha), (-3, hb), (-1, hc)]

set_option maxRecDepth 100000 in
theorem VY_rel : isZeroB (sub (comp [(1, ha)] opVY) [(-1, Mono.one), (-3, sg), (-1, ta)]) = true := by decide +kernel

theorem VY_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opVY) (act (Pi3 e1 e2 e3) v) d =
      ((-1 + -3 * e1 + -1 * e2 + 0 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B VY_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem VY_spectrum : signs3.map (fun e => -1 + -3 * e.1 + -1 * e.2.1 + 0 * e.2.2) =
    [-5, -5, -3, -3, 1, 1, 3, 3] := by decide

/-- `6δ` for `P_Y`: `op_PY = [(1, ha), (-3, hb), (2, hc)]` (combination of `a,b,c,d`). -/
def opPY : Combo 5 := [(1, ha), (-3, hb), (2, hc)]

set_option maxRecDepth 100000 in
theorem PY_rel : isZeroB (sub (comp [(1, ha)] opPY) [(-1, Mono.one), (-3, sg), (2, ta)]) = true := by decide +kernel

theorem PY_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opPY) (act (Pi3 e1 e2 e3) v) d =
      ((-1 + -3 * e1 + 2 * e2 + 0 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B PY_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem PY_spectrum : signs3.map (fun e => -1 + -3 * e.1 + 2 * e.2.1 + 0 * e.2.2) =
    [-2, -2, -6, -6, 4, 4, 0, 0] := by decide

/-- `6δ` for `M_Y`: `op_MY = [(-2, ha), (-1, hc)]` (combination of `a,b,c,d`). -/
def opMY : Combo 5 := [(-2, ha), (-1, hc)]

set_option maxRecDepth 100000 in
theorem MY_rel : isZeroB (sub (comp [(1, ha)] opMY) [(2, Mono.one), (-1, ta)]) = true := by decide +kernel

theorem MY_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opMY) (act (Pi3 e1 e2 e3) v) d =
      ((2 + 0 * e1 + -1 * e2 + 0 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B MY_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem MY_spectrum : signs3.map (fun e => 2 + 0 * e.1 + -1 * e.2.1 + 0 * e.2.2) =
    [1, 1, 3, 3, 1, 1, 3, 3] := by decide

/-- `6δ` for `V_Q`: `op_VQ = [(1, ha), (-3, hb), (-1, hc), (3, hd)]` (combination of `a,b,c,d`). -/
def opVQ : Combo 5 := [(1, ha), (-3, hb), (-1, hc), (3, hd)]

set_option maxRecDepth 100000 in
theorem VQ_rel : isZeroB (sub (comp [(1, ha)] opVQ) [(-1, Mono.one), (-3, sg), (-1, ta), (3, rh)]) = true := by decide +kernel

theorem VQ_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opVQ) (act (Pi3 e1 e2 e3) v) d =
      ((-1 + -3 * e1 + -1 * e2 + 3 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B VQ_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem VQ_spectrum : signs3.map (fun e => -1 + -3 * e.1 + -1 * e.2.1 + 3 * e.2.2) =
    [-2, -8, 0, -6, 4, -2, 6, 0] := by decide

/-- `6δ` for `P_Q`: `op_PQ = [(1, ha), (-3, hb), (2, hc)]` (combination of `a,b,c,d`). -/
def opPQ : Combo 5 := [(1, ha), (-3, hb), (2, hc)]

set_option maxRecDepth 100000 in
theorem PQ_rel : isZeroB (sub (comp [(1, ha)] opPQ) [(-1, Mono.one), (-3, sg), (2, ta)]) = true := by decide +kernel

theorem PQ_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opPQ) (act (Pi3 e1 e2 e3) v) d =
      ((-1 + -3 * e1 + 2 * e2 + 0 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B PQ_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem PQ_spectrum : signs3.map (fun e => -1 + -3 * e.1 + 2 * e.2.1 + 0 * e.2.2) =
    [-2, -2, -6, -6, 4, 4, 0, 0] := by decide

/-- `6δ` for `M_Q`: `op_MQ = [(-2, ha), (-1, hc), (3, hd)]` (combination of `a,b,c,d`). -/
def opMQ : Combo 5 := [(-2, ha), (-1, hc), (3, hd)]

set_option maxRecDepth 100000 in
theorem MQ_rel : isZeroB (sub (comp [(1, ha)] opMQ) [(2, Mono.one), (-1, ta), (3, rh)]) = true := by decide +kernel

theorem MQ_eigen {R : Type*} [CommRing R] (e1 e2 e3 : ℤ) (h1 : e1 * e1 = 1) (h2 : e2 * e2 = 1)
    (h3 : e3 * e3 = 1) (v : Fin (2 ^ 5) → R) (d : Fin (2 ^ 5)) :
    act (comp [(1, ha)] opMQ) (act (Pi3 e1 e2 e3) v) d =
      ((2 + 0 * e1 + -1 * e2 + 3 * e3 : ℤ) : R) * act (Pi3 e1 e2 e3) v d := by
  obtain ⟨k1, k2, k3⟩ := str_eig e1 e2 e3 h1 h2 h3 v
  rw [act_eq_of_isZero_sub (isZero_of_B MQ_rel)]
  simp only [act_cons, act_nil, Mono.act_one, k1 d, k2 d, k3 d]
  push_cast; ring

theorem MQ_spectrum : signs3.map (fun e => 2 + 0 * e.1 + -1 * e.2.1 + 3 * e.2.2) =
    [4, -2, 6, 0, 4, -2, 6, 0] := by decide

end QOU.PreTranscription.T2FureyTrioCharges
