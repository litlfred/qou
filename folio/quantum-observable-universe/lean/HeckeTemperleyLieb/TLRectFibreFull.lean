import HeckeTemperleyLieb.TLRectFibreComodule

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Fullness of the Temperley–Lieb fibre functor (milestone M8, second part)

`TLRectFibreComodule.lean` shows that every Temperley–Lieb diagram `d : n → m` acts on
`(K²)^{⊗n} → (K²)^{⊗m}` by an `O(SU_p(2))`-comodule map `ρ(d)`, `p = q⁻¹`. This file proves the
converse, the first fundamental theorem of invariant theory for `U_q(sl₂)` (quantum Schur–Weyl
duality in its Temperley–Lieb form): **every comodule map is a `K`-linear combination of the
`ρ(d)`**, over any commutative ring `K` in which `q` and the quantum integers `[1], …, [n + m]` are
units. No field, no division, no domain hypothesis.

## Why it holds, in four steps

1. **Points of the quantum group give equations.** A comodule map for the generating matrix
   `((α, β), (γ, δ))` of `O(SU_p(2))` stays one after any `K`-algebra map `O(SU_p(2)) → B`
   (`isComod_map`). Two such maps into `End(K²)` exist (`upPt`, `loPt`): `β ↦ E₀₁`,
   `γ ↦ 0`, `α, δ` diagonal (the "upper point"), and its mirror. Only the order of the products
   matters there, and it is kept (`tpow_sn` peels off the last factor on the right). The
   `(0,1)` entry of the coaction at the upper point is a *raising* equation on an invariant
   vector `y` (`eSum y = 0`), the `(1,0)` entry at the lower point a *lowering* equation
   (`inv_eqs`).
2. **A vector killed by every cap is zero** (`eq_zero_of_inv`). If `ρ(Uᵢ) y = 0` for all `i`, then
   `y(⋯10⋯) = q · y(⋯01⋯)` (`capRel_of_rhoU`), so `y` is fixed by its values on the sorted words
   `0^a 1^b` (`eq_zero_of_capRel`, bubble sort). The lowering equation kills `y(0^N)`. The raising
   equation at `0^{a+1} 1^{b−1}` equals `p^{b−1} (1 + q² + ⋯ + q^{2a}) · y(0^a 1^b)`
   (`eSum_zo`): a quantum integer, a unit by hypothesis. This is the only place where genericity
   of `q` enters (the argument, not necessarily the theorem, needs it).
3. **Invariants** (`inv_full`). For an invariant `y` on `N = n + 1` strands, the Jones–Wenzl
   projector gives `Y = ρ(p_n) y`, invariant and killed by every cap (`Uᵢ p_n = 0`), hence `0`
   by step 2. So `y = ρ(1 − p_n) y`, and `1 − p_n` is in the span of the `a Uᵢ b`. Every `Uᵢ` is a
   cap followed by a cup through `N − 2` strands (`U_factor`), so `ρ(a Uᵢ b) y` is
   `ρ(a) ρ(cup)` applied to an invariant on `N − 2` strands: induction.
4. **Bending** (`rhoM_full`). A comodule map `n + 1 → m` is bent into one `n → m + 1` with a cup,
   and recovered with a cap: the zigzag identity comes from `∑_b X[a,b] E[b,c] = δ_{ac}` (cup
   tensor against cap form, `zigzag`).

The quantum-integer hypothesis is stated as `IsUnit (qint δ (k + 1))` for the Chebyshev numbers
of the corpus (the hypothesis of the Jones–Wenzl projectors); at `δ = −(q + q⁻¹)` they are the
signed quantum integers, `[j+1]_δ q^j = (−1)^j (1 + q² + ⋯ + q^{2j})` (`qint_mul_pow`).

## Main statements

* `rhoM_full` — every `O(SU_p(2))`-comodule map `F : (K²)^{⊗n} → (K²)^{⊗m}` is `ρ(f)` for a
  morphism `f : n → m` of `TLCat K δ`; `mem_span_rho` — `F` is in the `K`-span of the `ρ(d)`;
  `isComod_iff_exists` — the two directions together.
* `inv_full` — the invariant case `n = 0`.
* `eq_zero_of_inv` — the key lemma; `capRel_of_rhoU`, `inv_eqs` — where its hypotheses come from.
* `qint_mul_pow`, `isUnit_qs`, `isUnit_qint_of_qs` — Chebyshev numbers versus quantum integers.
* Non-vacuity: over `ℚ` at `q = 2` every `[k]` is a unit (`isUnit_qint_two`), and the theorem
  applies (closing examples).

## Not proved here

* That the diagrams `ρ(d)` are linearly independent over a general ring (over a domain this is
  `rhoF_faithful` of M7), so `Hom_comod` is free with the Catalan basis only where both apply.
* Fullness for the coend `Coend (fundData p)` and for the corpus `coaction` of
  `MathlibExt/TannakaFibreFunctor.lean`: the statement here is for the matrix `oqMatrix p` of
  `O(SU_p(2))` only (the coend is isomorphic to it by `coendEquiv`, not used here).
* A comodule category as a Mathlib category and `rhoF` as a fully faithful functor into it.
* Milestones M9 and M10.

-- Ref: [lehrer-zhang] G. I. Lehrer, R. B. Zhang, *Strongly multiplicity free modules for Lie
-- algebras and quantum groups*, J. Algebra 306 (2006) (the first fundamental theorem for
-- `U_q(sl₂)`); [frenkel-khovanov1997] I. Frenkel, M. Khovanov, *Canonical bases in tensor products
-- and graphical calculus for U_q(sl₂)*, Duke Math. J. 87 (1997).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open Coproduct

universe u

variable {K : Type u} [CommRing K]

/-! ## Pulling the comodule property back along a point of the quantum group -/

/-- **A point carries comodule maps to comodule maps.** If `φ : A → B` is a `K`-algebra map, a
comodule map for `M` is one for `φ(M)` (entrywise): apply `φ` to the intertwining equations, using
that `φ` is multiplicative on the ordered products `tpow` (no entries are reordered). -/
theorem isComod_map {A B : Type*} [Ring A] [Algebra K A] [Ring B] [Algebra K B] (φ : A →ₐ[K] B)
    {M : Fin 2 → Fin 2 → A} {n m : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) : IsComod B (fun a b => φ (M a b)) F := by
  rw [isComod_iff] at *
  intro w w'
  have := congrArg φ (hF w w')
  simp only [map_sum, map_smul, map_tpow] at this
  exact this

section Points

open QOU.AlgebraicSubstrate

variable (p : Kˣ)

/-- The upper point: `α ↦ diag(1, p⁻¹)`, `β ↦ E₀₁`, `γ ↦ 0`, `δ ↦ diag(1, p)`, as endomorphisms
of `K²` given on the basis `e₀, e₁`. -/
noncomputable def upA : Module.End K (Fin 2 → K) := ofCoeff ![![1, 0], ![0, ((p⁻¹ : Kˣ) : K)]]
noncomputable def upB : Module.End K (Fin 2 → K) := ofCoeff ![![0, 1], ![0, 0]]
noncomputable def upD : Module.End K (Fin 2 → K) := ofCoeff ![![1, 0], ![0, (p : K)]]

set_option hygiene false in
/-- Close an identity between endomorphisms of `K²` given on the basis. -/
macro "end2_ext" : tactic => `(tactic|
  (refine ext_coeff fun i j => ?_
   fin_cases i <;> fin_cases j <;>
     simp [upA, upB, upD, loA, loG, loD, coeff_mul, Fin.sum_univ_two]))

/-- The lower point: `α ↦ diag(p⁻¹, 1)`, `β ↦ 0`, `γ ↦ E₁₀`, `δ ↦ diag(p, 1)`. -/
noncomputable def loA : Module.End K (Fin 2 → K) := ofCoeff ![![((p⁻¹ : Kˣ) : K), 0], ![0, 1]]
noncomputable def loG : Module.End K (Fin 2 → K) := ofCoeff ![![0, 0], ![1, 0]]
noncomputable def loD : Module.End K (Fin 2 → K) := ofCoeff ![![(p : K), 0], ![0, 1]]

theorem upQuad : OqSU2.IsOqSU2Quadruple (R := K) p (upA p) upB 0 (upD p) where
  ab := by end2_ext
  ag := by simp
  bd := by end2_ext
  gd := by simp
  bg := by simp
  det_left := by end2_ext
  det_right := by end2_ext

theorem loQuad : OqSU2.IsOqSU2Quadruple (R := K) p (loA p) 0 loG (loD p) where
  ab := by simp
  ag := by end2_ext
  bd := by simp
  gd := by end2_ext
  bg := by simp
  det_left := by end2_ext
  det_right := by end2_ext

/-- The upper point as a `K`-algebra map `O(SU_p(2)) → End(K²)`. -/
noncomputable def upPt : OqSU2 K p →ₐ[K] Module.End K (Fin 2 → K) :=
  OqSU2.liftQuadruple p _ _ _ _ (upQuad p)

/-- The lower point as a `K`-algebra map `O(SU_p(2)) → End(K²)`. -/
noncomputable def loPt : OqSU2 K p →ₐ[K] Module.End K (Fin 2 → K) :=
  OqSU2.liftQuadruple p _ _ _ _ (loQuad p)

/-- The generating matrix at the upper point: its entries are endomorphisms of `K²`. -/
noncomputable abbrev Mup : Fin 2 → Fin 2 → Module.End K (Fin 2 → K) :=
  fun a b => upPt p (oqMatrix p a b)

/-- The generating matrix at the lower point. -/
noncomputable abbrev Mlo : Fin 2 → Fin 2 → Module.End K (Fin 2 → K) :=
  fun a b => loPt p (oqMatrix p a b)

theorem Mup_apply (a b : Fin 2) :
    Mup p a b = ![![upA p, upB], ![0, upD p]] a b := by
  fin_cases a <;> fin_cases b <;>
    simp [Mup, oqMatrix, upPt, OqSU2.liftQuadruple_alpha, OqSU2.liftQuadruple_beta,
      OqSU2.liftQuadruple_gamma, OqSU2.liftQuadruple_delta]

theorem Mlo_apply (a b : Fin 2) :
    Mlo p a b = ![![loA p, 0], ![loG, loD p]] a b := by
  fin_cases a <;> fin_cases b <;>
    simp [Mlo, oqMatrix, loPt, OqSU2.liftQuadruple_alpha, OqSU2.liftQuadruple_beta,
      OqSU2.liftQuadruple_gamma, OqSU2.liftQuadruple_delta]

end Points

/-! ## Entries of the two points -/

section Entries

variable (p : Kˣ)

/-- The diagonal weight of a letter: `p⁻¹` for `0`, `p` for `1`. -/
noncomputable def kap (a : Fin 2) : K := if a = 0 then ((p⁻¹ : Kˣ) : K) else (p : K)

theorem Mup00 (a b : Fin 2) : coeff (Mup p a b) 0 0 = if a = b then 1 else 0 := by
  rw [Mup_apply]; fin_cases a <;> fin_cases b <;> simp [upA, upB, upD]

theorem Mup10 (a b : Fin 2) : coeff (Mup p a b) 1 0 = 0 := by
  rw [Mup_apply]; fin_cases a <;> fin_cases b <;> simp [upA, upB, upD]

theorem Mup01 (a b : Fin 2) : coeff (Mup p a b) 0 1 = if a = 0 ∧ b = 1 then 1 else 0 := by
  rw [Mup_apply]; fin_cases a <;> fin_cases b <;> simp [upA, upB, upD]

theorem Mup11 (a b : Fin 2) : coeff (Mup p a b) 1 1 = if a = b then kap p a else 0 := by
  rw [Mup_apply]; fin_cases a <;> fin_cases b <;> simp [upA, upB, upD, kap]

theorem Mlo11 (a b : Fin 2) : coeff (Mlo p a b) 1 1 = if a = b then 1 else 0 := by
  rw [Mlo_apply]; fin_cases a <;> fin_cases b <;> simp [loA, loG, loD]

theorem Mlo01 (a b : Fin 2) : coeff (Mlo p a b) 0 1 = 0 := by
  rw [Mlo_apply]; fin_cases a <;> fin_cases b <;> simp [loA, loG, loD]

theorem Mlo10 (a b : Fin 2) : coeff (Mlo p a b) 1 0 = if a = 1 ∧ b = 0 then 1 else 0 := by
  rw [Mlo_apply]; fin_cases a <;> fin_cases b <;> simp [loA, loG, loD]

theorem Mlo00 (a b : Fin 2) : coeff (Mlo p a b) 0 0 = if a = b then kap p a else 0 := by
  rw [Mlo_apply]; fin_cases a <;> fin_cases b <;> simp [loA, loG, loD, kap]

/-- At the upper point every tensor-power coefficient is upper triangular with `(0,0)` entry the
Kronecker delta: the diagonal `(0,0)` entries of `α, δ` are `1`, and `β, γ` have none. -/
theorem tpowUp (n : ℕ) (u v : Fin n → Fin 2) :
    coeff (tpow (Mup p) n u v) 0 0 = (if u = v then 1 else 0) ∧
      coeff (tpow (Mup p) n u v) 1 0 = 0 := by
  induction n with
  | zero => simp [Subsingleton.elim u v]
  | succ n ih =>
    obtain ⟨u0, a, rfl⟩ := exists_sn u
    obtain ⟨v0, b, rfl⟩ := exists_sn v
    rw [tpow_sn]
    simp only [coeff_mul, Fin.sum_univ_two, (ih u0 v0).1, (ih u0 v0).2, Mup00, Mup10,
      sn_inj]
    constructor
    · by_cases h1 : u0 = v0 <;> by_cases h2 : a = b <;> simp [h1, h2]
    · simp

/-- At the lower point every coefficient is lower triangular with `(1,1)` entry the delta. -/
theorem tpowLo (n : ℕ) (u v : Fin n → Fin 2) :
    coeff (tpow (Mlo p) n u v) 1 1 = (if u = v then 1 else 0) ∧
      coeff (tpow (Mlo p) n u v) 0 1 = 0 := by
  induction n with
  | zero => simp [Subsingleton.elim u v]
  | succ n ih =>
    obtain ⟨u0, a, rfl⟩ := exists_sn u
    obtain ⟨v0, b, rfl⟩ := exists_sn v
    rw [tpow_sn]
    simp only [coeff_mul, Fin.sum_univ_two, (ih u0 v0).1, (ih u0 v0).2, Mlo11, Mlo01,
      sn_inj]
    constructor
    · by_cases h1 : u0 = v0 <;> by_cases h2 : a = b <;> simp [h1, h2]
    · simp

end Entries

/-! ## The raising and lowering equations -/

section Raising

variable (p : Kˣ)

/-- The raising contraction `(E y)(w) = ∑_v y(v) · (M_up^{⊗n})_{w v}[0, 1]`: the `(0,1)` entry of the
coaction at the upper point. Only the words `v` that turn one letter `0` of `w` into `1` contribute. -/
noncomputable def eSum (n : ℕ) (y : (Fin n → Fin 2) → K) (w : Fin n → Fin 2) : K :=
  ∑ v, y v * coeff (tpow (Mup p) n w v) 0 1

/-- The lowering contraction, the `(1,0)` entry at the lower point. -/
noncomputable def fSum (n : ℕ) (y : (Fin n → Fin 2) → K) (w : Fin n → Fin 2) : K :=
  ∑ v, y v * coeff (tpow (Mlo p) n w v) 1 0

theorem eSum_zero (y : (Fin 0 → Fin 2) → K) (w : Fin 0 → Fin 2) : eSum p 0 y w = 0 := by
  simp [eSum]

theorem fSum_zero (y : (Fin 0 → Fin 2) → K) (w : Fin 0 → Fin 2) : fSum p 0 y w = 0 := by
  simp [fSum]

/-- **The raising recursion on the last letter.** -/
theorem eSum_sn {n : ℕ} (y : (Fin (n + 1) → Fin 2) → K) (u : Fin n → Fin 2) (c : Fin 2) :
    eSum p (n + 1) y (sn u c) =
      (if c = 0 then y (sn u 1) else 0) + kap p c * eSum p n (fun v => y (sn v c)) u := by
  unfold eSum
  rw [sum_sn]
  simp only [tpow_sn, coeff_mul, Fin.sum_univ_two, (tpowUp p n _ _).1, Mup01, Mup11]
  rw [Finset.mul_sum]
  fin_cases c
  · simp [Finset.sum_add_distrib, mul_comm, mul_left_comm, add_comm]
  · simp [mul_comm, mul_left_comm]

/-- **The lowering recursion on the last letter.** -/
theorem fSum_sn {n : ℕ} (y : (Fin (n + 1) → Fin 2) → K) (u : Fin n → Fin 2) (c : Fin 2) :
    fSum p (n + 1) y (sn u c) =
      (if c = 1 then y (sn u 0) else 0) + kap p c * fSum p n (fun v => y (sn v c)) u := by
  unfold fSum
  rw [sum_sn]
  simp only [tpow_sn, coeff_mul, Fin.sum_univ_two, (tpowLo p n _ _).1, Mlo10, Mlo00]
  rw [Finset.mul_sum]
  fin_cases c
  · simp [mul_comm, mul_left_comm]
  · simp [Finset.sum_add_distrib, mul_comm, mul_left_comm, add_comm]

end Raising

/-! ## The invariance equations of an invariant vector -/

section Invariants

variable {p : Kˣ}

/-- The empty word. -/
abbrev w0 : Fin 0 → Fin 2 := ![]

/-- **An invariant vector satisfies the raising and the lowering equations.** For an
`O(SU_p(2))`-comodule map `F : (K²)^{⊗0} = K → (K²)^{⊗N}` (an invariant vector `y = F(1)`), the
coaction equation `∑_v y_v · M^{⊗N}_{w v} = y_w · 1`, pushed to the upper and lower points, has
`(0,1)` and `(1,0)` entries `eSum y w = 0` and `fSum y w = 0`. -/
theorem inv_eqs {N : ℕ} {F : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin N → Fin 2) → K)}
    (hF : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F) :
    (∀ w, eSum p N (fun v => coeff F v w0) w = 0) ∧ (∀ w, fSum p N (fun v => coeff F v w0) w = 0) := by
  have hu := isComod_map (upPt p) hF
  have hl := isComod_map (loPt p) hF
  rw [isComod_iff] at hu hl
  constructor
  · intro w
    have h := congrArg (fun G => coeff G 0 1) (hu w w0)
    simp only [coeff_sum, coeff_smul, tpow_zero, coeff_one] at h
    rw [eSum]
    refine h.symm.trans ?_
    simp
  · intro w
    have h := congrArg (fun G => coeff G 1 0) (hl w w0)
    simp only [coeff_sum, coeff_smul, tpow_zero, coeff_one] at h
    rw [fSum]
    refine h.symm.trans ?_
    simp

end Invariants

/-! ## Vectors killed by every cap are zero -/

section KeyLemma

/-- The **cap relations**: `y(⋯ 1 0 ⋯) = q · y(⋯ 0 1 ⋯)` at every pair of adjacent positions. This is
what `ρ(Uᵢ) y = 0` says for every `i` (`capRel_of_rhoU`): the vector is `q`-symmetric. -/
def CapRel (q : K) (n : ℕ) (y : (Fin n → Fin 2) → K) : Prop :=
  ∀ (x : Fin n → Fin 2) (i : ℕ), i + 1 < n → y (xupd x i 1 0) = q * y (xupd x i 0 1)

theorem xupd_sn {n : ℕ} (x : Fin n → Fin 2) (c : Fin 2) {i : ℕ} (hi : i + 1 < n) (a b : Fin 2) :
    xupd (sn x c) i a b = sn (xupd x i a b) c := by
  funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp only [xupd, sn, Fin.snoc_last, Fin.val_last]
    rw [if_neg (by omega), if_neg (by omega)]
  · simp only [xupd, sn, Fin.snoc_castSucc, Fin.coe_castSucc]

theorem xupd_last {n : ℕ} (x : Fin n → Fin 2) (a b a' b' : Fin 2) :
    xupd (sn (sn x a) b) n a' b' = sn (sn x a') b' := by
  funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp [xupd, sn, Fin.snoc_last, Fin.val_last]
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp [xupd, sn, Fin.snoc_last, Fin.val_last, Fin.snoc_castSucc, Fin.coe_castSucc]
    · simp only [xupd, sn, Fin.snoc_castSucc, Fin.coe_castSucc]
      rw [if_neg (by omega), if_neg (by omega)]

variable {q : K}

theorem capRel_snoc {n : ℕ} {y : (Fin (n + 1) → Fin 2) → K} (h : CapRel q (n + 1) y) (c : Fin 2) :
    CapRel q n (fun v => y (sn v c)) := fun x i hi => by
  simp only
  rw [← xupd_sn x c hi, ← xupd_sn x c hi]
  exact h _ i (by omega)

theorem capRel_last {n : ℕ} {y : (Fin (n + 2) → Fin 2) → K} (h : CapRel q (n + 2) y)
    (x : Fin n → Fin 2) : y (sn (sn x 1) 0) = q * y (sn (sn x 0) 1) := by
  have := h (sn (sn x 0) 0) n (by omega)
  rwa [xupd_last, xupd_last] at this

/-- The sorted word `0^a 1^(n−a)`. -/
def zoN (n a : ℕ) : Fin n → Fin 2 := fun i => if i.val < a then 0 else 1

theorem zoN_one {n a : ℕ} (h : a ≤ n) : sn (zoN n a) 1 = zoN (n + 1) a := by
  funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp only [zoN, sn, Fin.snoc_last, Fin.val_last]; rw [if_neg (by omega)]
  · simp only [zoN, sn, Fin.snoc_castSucc, Fin.coe_castSucc]

theorem zoN_zero (n : ℕ) : sn (zoN n n) 0 = zoN (n + 1) (n + 1) := by
  funext j
  refine Fin.lastCases ?_ (fun j => ?_) j
  · simp only [zoN, sn, Fin.snoc_last, Fin.val_last]; rw [if_pos (by omega)]
  · simp only [zoN, sn, Fin.snoc_castSucc, Fin.coe_castSucc]
    rw [if_pos j.isLt, if_pos (by omega)]

/-- **Bubble sort.** A vector with the cap relations that vanishes on every sorted word
`0^a 1^b` vanishes: peel the last letter; a word ending in `1` reduces to a shorter sorted
question, and a word ending in `10` is `q` times the same word ending in `01`. -/
theorem eq_zero_of_capRel : ∀ (n : ℕ) (y : (Fin n → Fin 2) → K), CapRel q n y →
    (∀ a ≤ n, y (zoN n a) = 0) → ∀ w, y w = 0 := by
  intro n
  induction n with
  | zero =>
    intro y _ hz w
    rw [Subsingleton.elim w (zoN 0 0)]
    exact hz 0 le_rfl
  | succ n ih =>
    intro y hc hz
    have h1 : ∀ u, y (sn u 1) = 0 := ih (fun v => y (sn v 1)) (capRel_snoc hc 1)
      (fun a ha => by (try simp only); rw [zoN_one ha]; exact hz a (by omega))
    have h0 : ∀ u, y (sn u 0) = 0 := by
      refine ih (fun v => y (sn v 0)) (capRel_snoc hc 0) (fun a ha => ?_)
      (try simp only)
      rcases ha.lt_or_eq with ha | rfl
      · obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
        rw [← zoN_one (show a ≤ m by omega), capRel_last hc, h1, mul_zero]
      · rw [zoN_zero]; exact hz _ le_rfl
    intro w
    obtain ⟨u, c, rfl⟩ := exists_sn w
    fin_cases c
    · exact h0 u
    · exact h1 u

/-- The quantum integer in its unsymmetrised form, `1 + q² + ⋯ + q^{2(m−1)}`. -/
def qs (q : K) (m : ℕ) : K := ∑ i ∈ Finset.range m, q ^ (2 * i)

theorem qs_succ (m : ℕ) : qs q (m + 1) = 1 + q ^ 2 * qs q m := by
  unfold qs
  rw [Finset.sum_range_succ', Finset.mul_sum, add_comm]
  congr 1
  · simp
  · refine Finset.sum_congr rfl fun i _ => ?_
    ring

variable {p : Kˣ}

/-- **The raising equation at `0^{m+1}` is a quantum integer.** For a vector with the cap relations,
the raising contraction at the word of zeros is `[m+1]` (unsymmetrised) times the value at
`0^m 1`: every word with a single `1` is a `q`-power times `0^m 1`, and the weights of the upper
point add these powers up. -/
theorem eSum_zeros (hpq : ((p⁻¹ : Kˣ) : K) = q) : ∀ (m : ℕ) (g : (Fin (m + 1) → Fin 2) → K),
    CapRel q (m + 1) g → eSum p (m + 1) g (zoN (m + 1) (m + 1)) = qs q (m + 1) * g (zoN (m + 1) m) := by
  intro m
  induction m with
  | zero =>
    intro g _
    rw [← zoN_zero 0, eSum_sn, if_pos rfl, eSum_zero, zoN_one (le_refl 0)]
    simp [qs]
  | succ m ih =>
    intro g hg
    rw [← zoN_zero (m + 1), eSum_sn, if_pos rfl, ih _ (capRel_snoc hg 0)]
    rw [← zoN_one (le_refl m), capRel_last hg, zoN_zero, zoN_one (le_refl (m + 1)),
      qs_succ (m + 1)]
    simp only [kap, if_true, hpq]
    ring

/-- **Peeling trailing ones.** At `0^{a+1} 1^b` the raising contraction is `p^b [a+1]` times the
value at `0^a 1^{b+1}`. -/
theorem eSum_zo (hpq : ((p⁻¹ : Kˣ) : K) = q) : ∀ (b a : ℕ) (g : (Fin (a + 1 + b) → Fin 2) → K),
    CapRel q (a + 1 + b) g →
      eSum p (a + 1 + b) g (zoN (a + 1 + b) (a + 1)) = (p : K) ^ b * qs q (a + 1) * g (zoN (a + 1 + b) a) := by
  intro b
  induction b with
  | zero =>
    intro a g hg
    rw [eSum_zeros hpq a g hg, pow_zero, one_mul]
  | succ b ih =>
    intro a g hg
    have hg' : CapRel q (a + 1 + b + 1) g := hg
    show eSum p (a + 1 + b + 1) g (zoN (a + 1 + b + 1) (a + 1)) =
      (p : K) ^ (b + 1) * qs q (a + 1) * g (zoN (a + 1 + b + 1) a)
    rw [← zoN_one (show a + 1 ≤ a + 1 + b by omega), eSum_sn, if_neg (by decide), zero_add,
      ih a _ (capRel_snoc hg' 1)]
    rw [zoN_one (show a ≤ a + 1 + b by omega)]
    simp only [kap, if_neg (show (1 : Fin 2) ≠ 0 by decide)]
    ring

theorem fSum_zeros : ∀ (n : ℕ) (g : (Fin n → Fin 2) → K), fSum p n g (zoN n n) = 0 := by
  intro n
  induction n with
  | zero => intro g; exact fSum_zero p g _
  | succ n ih =>
    intro g
    rw [← zoN_zero n, fSum_sn, if_neg (by decide), ih, mul_zero, zero_add]

/-- The sorted words with at least one `1` are killed by the raising equations. -/
theorem zo_vanish (hpq : ((p⁻¹ : Kˣ) : K) = q) (N : ℕ) (y : (Fin N → Fin 2) → K)
    (hs : ∀ k < N, IsUnit (qs q (k + 1))) (hc : CapRel q N y) (hE : ∀ w, eSum p N y w = 0)
    (a : ℕ) (ha : a < N) : y (zoN N a) = 0 := by
  obtain ⟨b, rfl⟩ : ∃ b, N = a + 1 + b := ⟨N - (a + 1), by omega⟩
  have h := eSum_zo hpq b a y hc
  rw [hE] at h
  have hu : IsUnit ((p : K) ^ b * qs q (a + 1)) := (p.isUnit.pow b).mul (hs a ha)
  exact (hu.mul_right_eq_zero).mp h.symm

/-- **Key lemma.** A vector on `n + 1` letters with the cap relations, the raising equations and
the lowering equations is zero, when `1 + q² + ⋯ + q^{2k}` is a unit for `k ≤ n`. The lowering
equation at `1 0^n` kills the value at `0^{n+1}`; the raising equation at `0^{a+1} 1^b` kills
the value at `0^a 1^{b+1}` (a quantum integer times it); bubble sort does the rest. -/
theorem eq_zero_of_inv (hpq : ((p⁻¹ : Kˣ) : K) = q) {n : ℕ} (y : (Fin (n + 1) → Fin 2) → K)
    (hs : ∀ k ≤ n, IsUnit (qs q (k + 1))) (hc : CapRel q (n + 1) y)
    (hE : ∀ w, eSum p (n + 1) y w = 0) (hF : ∀ w, fSum p (n + 1) y w = 0) : ∀ w, y w = 0 := by
  refine eq_zero_of_capRel (n + 1) y hc fun a ha => ?_
  rcases ha.lt_or_eq with ha | rfl
  · exact zo_vanish hpq (n + 1) y (fun k hk => hs k (by omega)) hc hE a ha
  · have h := hF (sn (zoN n n) 1)
    rw [fSum_sn, if_pos rfl, fSum_zeros, mul_zero, add_zero, zoN_zero] at h
    exact h

end KeyLemma

/-! ## From `ρ(Uᵢ) y = 0` to the cap relations -/

section CapRelU

theorem capE00 (q : K) : capE q 0 0 = 0 := by simp [capE]
theorem capE01 (q : K) : capE q 0 1 = 1 := by simp [capE]
theorem capE10 (q : K) : capE q 1 0 = -Ring.inverse q := by simp [capE]
theorem capE11 (q : K) : capE q 1 1 = 0 := by simp [capE]
theorem cupX01 (q : K) : cupX q 0 1 = -q := by simp [cupX]

theorem xupd_xupd {N : ℕ} (x : Fin N → Fin 2) (i : ℕ) (a b a' b' : Fin 2) :
    xupd (xupd x i a b) i a' b' = xupd x i a' b' := by
  funext j; simp only [xupd]; split_ifs <;> rfl

theorem wordAt_xupd_i {N : ℕ} (x : Fin N → Fin 2) {i : ℕ} (hi : i + 1 < N) (a b : Fin 2) :
    wordAt (xupd x i a b) i = a ∧ wordAt (xupd x i a b) (i + 1) = b := by
  rw [wordAt_xupd x i a b hi]; unfold upd; simp

variable {q : K}

/-- **`ρ(Uᵢ) y = 0` gives the cap relation at `i`.** Read the entry of `ρ(Uᵢ) y` at a word with
`0 1` at `i, i+1`: it is `X[0,1] · (y(⋯01⋯) − q⁻¹ y(⋯10⋯))`, and `X[0,1] = −q` is a unit. -/
theorem capRel_of_rhoU (hq : IsUnit q) {N : ℕ}
    (Y : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin N → Fin 2) → K))
    (h : ∀ i (hi : i + 1 < N), rhoL q (TLRect.U N i hi) ∘ₗ Y = 0) :
    CapRel q N (fun v => coeff Y v w0) := by
  intro x i hi
  have e := congrArg (fun G => coeff G (xupd x i 0 1) w0) (h i hi)
  simp only [coeff_comp, coeff_rhoL, coeff_zero] at e
  simp_rw [rho_Ugen q hi, mul_ite, mul_one, mul_zero, ite_mul, zero_mul] at e
  have hc : ∀ y : Fin N → Fin 2, (∀ p ∈ offI N i, wordAt y p = wordAt (xupd x i 0 1) p) ↔
      (∀ p ∈ offI N i, wordAt (xupd x i 0 1) p = wordAt y p) :=
    fun y => ⟨fun h p hp => (h p hp).symm, fun h p hp => (h p hp).symm⟩
  simp only [hc] at e
  rw [sum_agree hi (xupd x i 0 1)
    (fun y => capE q (wordAt y i) (wordAt y (i + 1)) *
      cupX q (wordAt (xupd x i 0 1) i) (wordAt (xupd x i 0 1) (i + 1)) * coeff Y y w0)] at e
  simp only [xupd_xupd, (wordAt_xupd_i _ hi _ _).1, (wordAt_xupd_i _ hi _ _).2,
    Fin.sum_univ_two, capE00, capE01, capE10, capE11, cupX01] at e
  simp only
  have hinv : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel q hq
  linear_combination e - (coeff Y (xupd x i 1 0) w0) * hinv

end CapRelU

/-! ## Chebyshev numbers and quantum integers -/

section QInt

variable {q : K}

/-- **The Chebyshev numbers at `δ = −(q + q⁻¹)` are signed quantum integers**:
`[j+1]_δ · q^j = (−1)^j (1 + q² + ⋯ + q^{2j})`. Two-step induction on the recursion
`[k+2] = δ[k+1] − [k]`, using only `q⁻¹ q = 1`. -/
theorem qint_mul_pow (hq : IsUnit q) {δ : K} (hδ : δ = -(q + Ring.inverse q)) (j : ℕ) :
    qint δ (j + 1) * q ^ j = (-1) ^ j * qs q (j + 1) := by
  have hr : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel q hq
  have key : ∀ j, qint δ (j + 1) * q ^ j = (-1) ^ j * qs q (j + 1) ∧
      qint δ (j + 2) * q ^ (j + 1) = (-1) ^ (j + 1) * qs q (j + 2) := by
    intro j
    induction j with
    | zero =>
      refine ⟨by simp [qs], ?_⟩
      rw [qint_two, qs_succ, qs_succ]
      simp only [qs, Finset.range_zero, Finset.sum_empty]
      linear_combination (-1 : K) * hr + q * hδ
    | succ j ih =>
      obtain ⟨hB, hA⟩ := ih
      refine ⟨hA, ?_⟩
      show qint δ (j + 1 + 2) * q ^ (j + 2) = (-1) ^ (j + 2) * qs q (j + 1 + 2)
      rw [qint_add_two, show j + 1 + 1 = j + 2 from rfl]
      have e3 : qs q (j + 1 + 2) = 1 + q ^ 2 * qs q (j + 2) := qs_succ (j + 2)
      have e2 : qs q (j + 2) = 1 + q ^ 2 * qs q (j + 1) := qs_succ (j + 1)
      linear_combination (qint δ (j + 2) * q ^ (j + 2)) * hδ + (-q ^ 2 - Ring.inverse q * q) * hA + (-q ^ 2) * hB +
        (-1) ^ j * qs q (j + 2) * hr + (-(-1) ^ j) * e3 + (-1) ^ j * e2
  exact (key j).1

theorem isUnit_qs (hq : IsUnit q) {δ : K} (hδ : δ = -(q + Ring.inverse q)) {j : ℕ}
    (h : IsUnit (qint δ (j + 1))) : IsUnit (qs q (j + 1)) := by
  have h2 : IsUnit ((-1 : K) ^ j * qs q (j + 1)) := by
    rw [← qint_mul_pow hq hδ j]; exact h.mul (hq.pow j)
  exact (IsUnit.mul_iff.mp h2).2

theorem isUnit_qint_of_qs (hq : IsUnit q) {δ : K} (hδ : δ = -(q + Ring.inverse q)) {j : ℕ}
    (h : IsUnit (qs q (j + 1))) : IsUnit (qint δ (j + 1)) := by
  have h2 : IsUnit (qint δ (j + 1) * q ^ j) := by
    rw [qint_mul_pow hq hδ j]; exact ((isUnit_neg_one (α := K)).pow j).mul h
  exact (IsUnit.mul_iff.mp h2).1

end QInt

/-! ## `Uᵢ` factors through `N − 2` strands -/

section Factor

variable {δ : K}

theorem U_factor_aux : ∀ (k i : ℕ), ∃ (c : obj δ (i + 2 + k) ⟶ obj δ (i + k))
    (u : obj δ (i + k) ⟶ obj δ (i + 2 + k)), c ≫ u = dg (TLRect.U (i + 2 + k) i (by omega)) := by
  intro k
  induction k with
  | zero =>
    intro i
    refine ⟨dg (TLRect.Cap i), dg (TLRect.Cup i), ?_⟩
    have := dg_comp (δ := δ) (Cap_comp_Cup (N := i))
    rw [pow_zero, one_smul] at this
    exact this
  | succ k ih =>
    intro i
    obtain ⟨c, u, h⟩ := ih i
    refine ⟨addMap δ c, addMap δ u, ?_⟩
    rw [← addMap_comp, h, addMap_dg]
    exact congrArg _ (addD_U _)

/-- **`Uᵢ` is a cap followed by a cup**: `Uᵢ = c ≫ u` through `N − 2` strands. -/
theorem U_factor (N i : ℕ) (hi : i + 1 < N) : ∃ (c : obj δ N ⟶ obj δ (N - 2))
    (u : obj δ (N - 2) ⟶ obj δ N), c ≫ u = dg (TLRect.U N i hi) := by
  obtain ⟨k, rfl⟩ : ∃ k, N = i + 2 + k := ⟨N - (i + 2), by omega⟩
  have e : i + 2 + k - 2 = i + k := by omega
  rw [e]
  exact U_factor_aux k i

end Factor

/-! ## Fullness on invariant vectors -/

section Invariant

variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {p : Kˣ}
  (hp : (p : K) = Ring.inverse q)

include hq hp in
theorem pinv_eq : ((p⁻¹ : Kˣ) : K) = q :=
  Units.inv_eq_of_mul_eq_one_right (by rw [hp]; exact Ring.inverse_mul_cancel q hq)

include hq hδ hp in
/-- Every morphism of `TLCat` is an `O(SU_p(2))`-comodule map (M8, first part). -/
theorem isComod_rhoM' {X Y : TLCat K δ} (f : X ⟶ Y) :
    IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) (rhoM q f) :=
  isComod_rhoM_of_intertwines hq hδ hp (oqMatrix_intertwines p) f

private theorem end_zero_asHom' {C : Type*} [Category C] [Preadditive C] {X : C} :
    (0 : End X).asHom = 0 := rfl

include hq hδ in
theorem rhoM_toEnd_mul (n : ℕ) (x y : TLFin K δ n) :
    rhoM q (toEnd δ n (x * y)).asHom = rhoM q (toEnd δ n x).asHom ∘ₗ rhoM q (toEnd δ n y).asHom := by
  rw [toEnd_mul, rhoM_comp hq hδ]

include hq hδ hp in
/-- **Fullness on invariants (first fundamental theorem, invariant form).** Let `q` be a unit,
`δ = −(q + q⁻¹)`, `p = q⁻¹`, and let the Chebyshev numbers `[1], …, [N]` be units. Every
`O(SU_p(2))`-invariant vector of `(K²)^{⊗N}` (a comodule map `K → (K²)^{⊗N}`) is `ρ(f)` for a
morphism `f : 0 → N` of `TLCat K δ`, i.e. a `K`-combination of the cup diagrams.

Proof, by strong induction on `N`. Put `Y = ρ(p_n) y`, with `p_n` the Jones–Wenzl projector on
`N = n + 1` strands. `Y` is invariant and `ρ(Uᵢ) Y = ρ(Uᵢ p_n) y = 0`, so `Y` has the cap relations
(`capRel_of_rhoU`); the key lemma `eq_zero_of_inv` makes it `0`. Hence `y = ρ(1 − p_n) y`, and
`1 − p_n` lies in the span of the `a Uᵢ b`. Each `ρ(a Uᵢ b) y = ρ(a) ρ(u) (ρ(c) ρ(b) y)` with
`Uᵢ = c ≫ u` through `N − 2` strands (`U_factor`), and `ρ(c) ρ(b) y` is an invariant on `N − 2`
strands, a combination of cup diagrams by induction. -/
theorem inv_full : ∀ N : ℕ, (∀ k < N, IsUnit (qint δ (k + 1))) →
    ∀ F : ((Fin 0 → Fin 2) → K) →ₗ[K] ((Fin N → Fin 2) → K),
      IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F →
        ∃ f : obj δ 0 ⟶ obj δ N, rhoM q f = F := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
  intro hg F hF
  cases N with
  | zero =>
    refine ⟨coeff F w0 w0 • 𝟙 (obj δ 0), ?_⟩
    rw [rhoM_smul, rhoM_id]
    refine ext_coeff fun x y => ?_
    rw [Subsingleton.elim x w0, Subsingleton.elim y w0]
    simp
  | succ n =>
    have spec := jw_spec_of_isUnit δ n (fun k hk => hg k (by omega))
    have hY : IsComod _ (oqMatrix p) (rhoM q (toEnd δ n (jw δ n)).asHom ∘ₗ F) :=
      isComod_mul hF (isComod_rhoM' hq hδ hp _)
    have hU : ∀ i (hi : i + 1 < n + 1),
        rhoL q (TLRect.U (n + 1) i hi) ∘ₗ (rhoM q (toEnd δ n (jw δ n)).asHom ∘ₗ F) = 0 := by
      intro i hi
      have e1 : rhoL q (TLRect.U (n + 1) i hi) =
          rhoM q (toEnd δ n (e K δ adjFin ⟨i, by omega⟩)).asHom := by
        rw [toEnd_e, rhoM_dg]
      rw [e1, ← LinearMap.comp_assoc, ← rhoM_toEnd_mul hq hδ, spec.2.1, map_zero, end_zero_asHom', rhoM_zero,
        LinearMap.zero_comp]
    have hcap := capRel_of_rhoU hq _ hU
    obtain ⟨hE, hF'⟩ := inv_eqs hY
    have hs : ∀ k ≤ n, IsUnit (qs q (k + 1)) := fun k hk => isUnit_qs hq hδ (hg k (by omega))
    have hY0 := eq_zero_of_inv (pinv_eq hq hp) _ hs hcap hE hF'
    have hY0' : rhoM q (toEnd δ n (jw δ n)).asHom ∘ₗ F = 0 := by
      refine ext_coeff fun v w => ?_
      rw [Subsingleton.elim w w0, coeff_zero]; exact hY0 v
    have hideal : ∀ x ∈ genIdeal K δ adjFin, ∃ f : obj δ 0 ⟶ obj δ (n + 1),
        rhoM q f = rhoM q (toEnd δ n x).asHom ∘ₗ F := by
      intro x hx
      induction hx using Submodule.span_induction with
      | mem z hz =>
        obtain ⟨a, b, i, rfl⟩ := hz
        obtain ⟨c, u, hcu⟩ := U_factor (δ := δ) (n + 1) i.val (by omega)
        have hG : IsComod _ (oqMatrix p) (rhoM q c ∘ₗ (rhoM q (toEnd δ n b).asHom ∘ₗ F)) :=
          isComod_mul (isComod_mul hF (isComod_rhoM' hq hδ hp _)) (isComod_rhoM' hq hδ hp c)
        obtain ⟨g, hg'⟩ := ih (n + 1 - 2) (by omega) (fun k hk => hg k (by omega)) _ hG
        refine ⟨g ≫ u ≫ (toEnd δ n a).asHom, ?_⟩
        have hgen : rhoM q (gen δ n i).asHom = rhoM q u ∘ₗ rhoM q c := by
          rw [← rhoM_comp hq hδ, hcu]
        rw [rhoM_comp hq hδ, rhoM_comp hq hδ, hg', rhoM_toEnd_mul hq hδ, rhoM_toEnd_mul hq hδ,
          toEnd_e, hgen]
        simp only [LinearMap.comp_assoc]
      | zero => exact ⟨0, by rw [rhoM_zero, map_zero, end_zero_asHom', rhoM_zero, LinearMap.zero_comp]⟩
      | add x y _ _ hx hy =>
        obtain ⟨f1, h1⟩ := hx
        obtain ⟨f2, h2⟩ := hy
        exact ⟨f1 + f2, by rw [rhoM_add, h1, h2, map_add, toEnd_add_asHom, rhoM_add, LinearMap.add_comp]⟩
      | smul r x _ hx =>
        obtain ⟨f1, h1⟩ := hx
        exact ⟨r • f1, by rw [rhoM_smul, h1, map_smul, End.smul_asHom, rhoM_smul, LinearMap.smul_comp]⟩
    obtain ⟨f, hf⟩ := hideal _ spec.2.2.2.1
    refine ⟨f, ?_⟩
    have hsum : rhoM q (toEnd δ n (1 - jw δ n)).asHom + rhoM q (toEnd δ n (jw δ n)).asHom = LinearMap.id := by
      rw [← rhoM_add, ← toEnd_add_asHom, ← map_add (toEnd δ n), sub_add_cancel, toEnd_one, rhoM_id]
    rw [hf, eq_sub_of_add_eq hsum, LinearMap.sub_comp, hY0', sub_zero, LinearMap.id_comp]

end Invariant

/-! ## Bending: `Hom(n + 1, m) → Hom(n, m + 1)` -/

section Bend

/-- The coefficients of `F ⊗ 1 = addR F` on words split as `u a`. -/
theorem addR_sn {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (u : Fin m → Fin 2) (v : Fin n → Fin 2) (a b : Fin 2) :
    coeff (addR F) (sn u a) (sn v b) = coeff F u v * if b = a then 1 else 0 := by
  simp [coeff_addR]

variable {q : K}

/-- The bent map `(F ⊗ 1) ∘ (1ₙ ⊗ ∪)` on words: the last input of `F` is fed through the cup. -/
theorem bend_apply (hq : IsUnit q) {n m : ℕ}
    (F : ((Fin (n + 1) → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (u : Fin m → Fin 2) (c : Fin 2) (x : Fin n → Fin 2) :
    coeff (addR F ∘ₗ rhoL q (TLRect.Cup n)) (sn u c) x = ∑ a, coeff F u (sn x a) * cupX q a c := by
  rw [coeff_comp, sum_sn, sum_sn]
  simp only [addR_sn, coeff_rhoL, rho_Cup_sn q hq]
  simp [Fin.sum_univ_two]

/-- **The zigzag identity.** Bending the last input strand to the output and back gives `F`:
`(1ₘ ⊗ ∩) ∘ ((F ⊗ 1) ∘ (1ₙ ⊗ ∪) ⊗ 1) = F`. On words this is the identity
`∑_b X[a, b] E[b, c] = δ_{a c}` between the cup tensor and the cap form
(`X = ((0, −q), (1, 0))`, `E = ((0, 1), (−q⁻¹, 0))`). -/
theorem zigzag (hq : IsUnit q) {n m : ℕ}
    (F : ((Fin (n + 1) → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    rhoL q (TLRect.Cap m) ∘ₗ addR (addR F ∘ₗ rhoL q (TLRect.Cup n)) = F := by
  refine ext_coeff fun u y => ?_
  obtain ⟨x, c, rfl⟩ := exists_sn y
  rw [coeff_comp, sum_sn, sum_sn]
  simp only [coeff_rhoL, rho_Cap_sn, addR_sn, bend_apply hq]
  have hr : Ring.inverse q * q = 1 := Ring.inverse_mul_cancel q hq
  fin_cases c
  · simp [Fin.sum_univ_two, capE, cupX]
    linear_combination coeff F u (sn x 0) * hr
  · simp [Fin.sum_univ_two, capE, cupX]

end Bend

/-! ## Fullness -/

section Full

variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {p : Kˣ}
  (hp : (p : K) = Ring.inverse q)

include hq hδ hp in
/-- **Fullness of the fibre functor (quantum Schur–Weyl duality for `U_q(sl₂)`, first fundamental
theorem).** Let `q` be a unit of the commutative ring `K`, `δ = −(q + q⁻¹)`, `p = q⁻¹`, and let the
Chebyshev numbers `[1], …, [n + m]` be units (at `δ = −(q + q⁻¹)` these are, up to sign and a power
of `q`, the quantum integers `1 + q² + ⋯`, `qint_mul_pow`). Then every `K`-linear map
`F : (K²)^{⊗n} → (K²)^{⊗m}` that is an `O(SU_p(2))`-comodule map is `ρ(f)` for a morphism
`f : n → m` of `TLCat K δ`.

Proof: induction on `n`. For `n = 0` this is `inv_full`. For `n + 1`, bend the last input to
the output, `F' = (F ⊗ 1) ∘ (1 ⊗ ∪) : n → m + 1`, still a comodule map; by induction `F' = ρ(f')`;
and `F = (1 ⊗ ∩) ∘ (F' ⊗ 1) = ρ((f' ⊔ |) ≫ ∩)` by the zigzag identity. -/
theorem rhoM_full : ∀ n m : ℕ, (∀ k < n + m, IsUnit (qint δ (k + 1))) →
    ∀ F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K),
      IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F →
        ∃ f : obj δ n ⟶ obj δ m, rhoM q f = F := by
  intro n
  induction n with
  | zero =>
    intro m hg F hF
    exact inv_full hq hδ hp m (fun k hk => hg k (by omega)) F hF
  | succ n ih =>
    intro m hg F hF
    have hB : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p)
        (addR F ∘ₗ rhoL q (TLRect.Cup n)) :=
      isComod_mul (isComod_rho_oqSU2 hq hp _) (isComod_addStrand hF)
    obtain ⟨f', hf'⟩ := ih (m + 1) (fun k hk => hg k (by omega)) _ hB
    refine ⟨addMap δ f' ≫ dg (TLRect.Cap m), ?_⟩
    have h1 : rhoM q (addMap δ f') = addR (addR F ∘ₗ rhoL q (TLRect.Cup n)) := by
      rw [← hf']
      exact rhoM_addStrand q f'
    rw [rhoM_comp hq hδ, rhoM_dg, h1, zigzag hq]

include hq hδ hp in
/-- **Fullness, span form.** Under the hypotheses of `rhoM_full`, every `O(SU_p(2))`-comodule map
`(K²)^{⊗n} → (K²)^{⊗m}` is a `K`-linear combination of the linear maps `ρ(d)` of the Temperley–Lieb
diagrams `d : n → m`. -/
theorem mem_span_rho (n m : ℕ) (hg : ∀ k < n + m, IsUnit (qint δ (k + 1)))
    (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (hF : IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F) :
    F ∈ Submodule.span K (Set.range (rhoL q : TLDiagram n m → _)) := by
  obtain ⟨f, rfl⟩ := rhoM_full hq hδ hp n m hg F hF
  exact Submodule.sum_mem _ fun d _ => Submodule.smul_mem _ _ (Submodule.subset_span ⟨d, rfl⟩)

include hq hδ hp in
/-- **Fullness, iff form.** A linear map is an `O(SU_p(2))`-comodule map exactly when it is `ρ` of a
morphism of `TLCat K δ` (one direction is M8, the other `rhoM_full`). -/
theorem isComod_iff_exists (n m : ℕ) (hg : ∀ k < n + m, IsUnit (qint δ (k + 1)))
    (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) F ↔
      ∃ f : obj δ n ⟶ obj δ m, rhoM q f = F :=
  ⟨rhoM_full hq hδ hp n m hg F, fun ⟨f, hf⟩ => hf ▸ isComod_rhoM' hq hδ hp f⟩

end Full

/-! ## Non-vacuity -/

/-- Over `ℚ` at `q = 2` every quantum integer `1 + 4 + ⋯ + 4^k` is positive, hence a unit, and so
is every Chebyshev number `[k + 1]` at `δ = −(2 + 1/2)`. -/
theorem isUnit_qint_two (k : ℕ) : IsUnit (qint (-((2 : ℚ) + Ring.inverse 2)) (k + 1)) := by
  refine isUnit_qint_of_qs (q := (2 : ℚ)) (by norm_num) rfl ?_
  refine isUnit_iff_ne_zero.mpr (ne_of_gt ?_)
  unfold qs
  exact Finset.sum_pos (fun i _ => by positivity) ⟨0, by simp⟩

/-- Fullness at `q = 2` over `ℚ`: every `O(SU_{1/2}(2))`-comodule map
`(ℚ²)^{⊗n} → (ℚ²)^{⊗m}` is a combination of Temperley–Lieb diagrams. -/
example (n m : ℕ) (F : ((Fin n → Fin 2) → ℚ) →ₗ[ℚ] ((Fin m → Fin 2) → ℚ))
    (hF : IsComod (QOU.AlgebraicSubstrate.OqSU2 ℚ (Units.mk0 (Ring.inverse 2) (by norm_num)))
      (oqMatrix _) F) :
    F ∈ Submodule.span ℚ (Set.range (rhoL (2 : ℚ) : TLDiagram n m → _)) :=
  mem_span_rho (q := (2 : ℚ)) (by norm_num) rfl rfl n m (fun k _ => isUnit_qint_two k) F hF

/-- The hypothesis is met: at `q = 2` the cup `0 → 2` is an invariant, and fullness returns a
morphism of `TLCat` whose `ρ` is it. -/
example : ∃ f : obj (-((2 : ℚ) + Ring.inverse 2)) 0 ⟶ obj _ 2,
    rhoM (2 : ℚ) f = rhoL (2 : ℚ) (TLRect.Cup 0) :=
  rhoM_full (q := (2 : ℚ)) (by norm_num) rfl (p := Units.mk0 (Ring.inverse 2) (by norm_num)) rfl
    0 2 (fun k _ => isUnit_qint_two k) _ (isComod_rho_oqSU2 (by norm_num) rfl _)

end QOU.HeckeTemperleyLieb.TLRectFibre
