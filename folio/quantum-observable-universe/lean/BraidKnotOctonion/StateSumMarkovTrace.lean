import BraidKnotOctonion.MassTraceMarkovClass
import MathlibExt.LinkDiagramClosure
import MathlibExt.LinkDiagramSl2

set_option autoImplicit false

/-!
# The vertex-model state sum of a braid closure is the Markov trace

Two constructions of the Jones polynomial live in the corpus and were never connected.

* **The Markov trace** (`MassTraceMarkovClass`): the framing-corrected quantum trace
  `Tr(K^{⊗(m+1)} · hol ℓs)` of the R-matrix product of a braid word, a function on Markov classes
  of braids (`massClass`).
* **The vertex model** (`LinkDiagramSl2`): the quantum `sl₂` state sum on link-diagram codes, a sum
  over all labellings of the edges by the two weight vectors of the product of crossing tensors
  and turn weights. Its writhe-normalised value is invariant under Reidemeister moves
  (`normValue_eq`), and `LinkDiagramClosure.value_braidClosure` already writes its value on a braid
  closure as a weighted trace of level matrices.

This file proves they agree over any commutative ring `R` with an invertible parameter `q : Rˣ`:
the level matrix of each letter is the R-matrix transport of that letter after relabelling
`true ↦ 0`, `false ↦ 1` (`levelMat_sl2Model`), so the vertex-model value of the closure of `ℓs` is
`q^{-(m+1)} · Tr(K^{⊗(m+1)} · hol ℓs)` with `K = diag(1, q²)` (`value_sl2Model_braidClosure`).
Hence the Markov-trace invariant of the braid class of `ℓs` is the vertex-model partition function
of its closure diagram, with explicit scalars (`massClass_eq_value_braidClosure`). This is the
identity `(state sum) = (vertex-model Z) = (Markov trace)` of Jones (1985) and Turaev (1988), in
the form these two files state it.

## Scope

The Potts-model reading of the same number (Baxter's duality between the Temperley–Lieb transfer
matrix of the `Q`-state Potts model and the six-vertex model) is not formalised here; the
Temperley–Lieb state-sum expansion of the trace side is `massClass_wordBraid_eq_tlStateSum`.

## Base ring (§7c)

Both `LinkDiagramSl2` and this file work over any commutative ring `R` with an invertible parameter
`q : Rˣ` (and `wi : R` witnessing `(1 + q²) * wi = 1` where `massClass` divides by `1 + q²`). No
field, no square root, no order.

-- Ref: [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links", Invent. Math. 92
-- Ref: [kauffman1987] Kauffman, "State models and the Jones polynomial", Topology 26 (1987)
-/

namespace QOU.Knot.StateSumMarkovTrace

open PLDiagram QOU.Torsion.MassTraceMarkov QOU.Torsion.MassTraceMarkovClass
open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.QuantumTrace QOU.MathlibExt.SkeinRelation
open QOU.IwahoriHecke.JonesNormalisation QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.RMatrix

variable {R : Type*} [CommRing R] (q : Rˣ)

/-! ## Relabelling the two weight vectors -/

/-- The relabelling of the vertex model's labels onto the R-matrix basis: `true ↦ 0`,
`false ↦ 1`. -/
def lab : Bool ≃ Fin 2 where
  toFun b := if b then 0 else 1
  invFun i := i = 0
  left_inv b := by cases b <;> rfl
  right_inv i := by fin_cases i <;> rfl

@[simp] theorem lab_true : lab true = 0 := rfl
@[simp] theorem lab_false : lab false = 1 := rfl

/-- Relabelling of whole states. -/
def labState (n : ℕ) : (Fin n → Bool) ≃ (Fin n → Fin 2) := Equiv.arrowCongr (Equiv.refl _) lab

@[simp] theorem labState_apply {n : ℕ} (a : Fin n → Bool) (p : Fin n) :
    labState n a p = lab (a p) := rfl

/-! ## The two-site tensors -/

/-- The positive crossing tensor of the vertex model is Jimbo's `Ř` after relabelling. -/
theorem sl2R_eq_rCheck (a₀ a₁ c₀ c₁ : Bool) :
    sl2R q c₀ c₁ a₀ a₁ = rCheck (q : R) (↑q⁻¹ : R) (lab a₀, lab a₁) (lab c₀, lab c₁) := by
  cases a₀ <;> cases a₁ <;> cases c₀ <;> cases c₁ <;> simp [sl2R, rCheck_apply, lab]

/-- The negative crossing tensor is `Ř − (q − q⁻¹)` after relabelling. -/
theorem sl2Rinv_eq_rCheck (a₀ a₁ c₀ c₁ : Bool) :
    sl2Rinv q c₀ c₁ a₀ a₁ = rCheck (q : R) (↑q⁻¹ : R) (lab a₀, lab a₁) (lab c₀, lab c₁)
      - if a₀ = c₀ ∧ a₁ = c₁ then (q : R) - (↑q⁻¹ : R) else 0 := by
  cases a₀ <;> cases a₁ <;> cases c₀ <;> cases c₁ <;> simp [sl2Rinv, rCheck_apply, lab]

/-! ## Level matrices are transports -/

/-- **The level matrix of a letter is its R-matrix transport**, read in the relabelled basis. -/
theorem levelMat_sl2Model {m : ℕ} (x : Fin m × Bool) (a c : Fin (m + 1) → Bool) :
    levelMat (sl2Model q) x a c =
      transport (q : R) (↑q⁻¹ : R) x (labState _ a) (labState _ c) := by
  have hoff : (∀ p, p ≠ x.1.castSucc → p ≠ x.1.succ → a p = c p) ↔
      (∀ p, p ≠ x.1.castSucc → p ≠ x.1.succ → lab (a p) = lab (c p)) := by
    simp only [EmbeddingLike.apply_eq_iff_eq]
  obtain ⟨i, b⟩ := x
  dsimp only at hoff
  cases b
  · -- negative crossing
    simp only [levelMat, Matrix.of_apply, transport, negCrossing, strandBraid, braidAt,
      Bool.false_eq_true, if_false, Matrix.sub_apply, Matrix.algebraMap_matrix_apply,
      embedPair_apply, labState_apply, sl2Model]
    rw [sl2Rinv_eq_rCheck]
    by_cases h : ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p
    · simp only [if_pos h]
      refine Eq.trans ?_ (congrArg (· - _) (if_pos (hoff.mp h))).symm
      have hac : (labState (m + 1) a = labState (m + 1) c) ↔
          (a i.castSucc = c i.castSucc ∧ a i.succ = c i.succ) := by
        rw [(labState (m + 1)).injective.eq_iff]
        constructor
        · rintro rfl; exact ⟨rfl, rfl⟩
        · rintro ⟨h1, h2⟩
          funext p
          by_cases p1 : p = i.castSucc
          · subst p1; exact h1
          by_cases p2 : p = i.succ
          · subst p2; exact h2
          exact h p p1 p2
      by_cases hc : a i.castSucc = c i.castSucc ∧ a i.succ = c i.succ
      · rw [if_pos hc, if_pos (hac.mpr hc), Algebra.algebraMap_self, RingHom.id_apply]
      · rw [if_neg hc, if_neg (fun e => hc (hac.mp e))]
    · simp only [if_neg h]
      refine Eq.trans ?_ (congrArg (· - _) (if_neg (fun h' => h (hoff.mpr h')))).symm
      have hne : ¬ (labState (m + 1) a = labState (m + 1) c) := by
        intro e
        apply h
        intro p _ _
        have := congrFun e p
        simpa using this
      rw [if_neg hne, sub_zero]
  · -- positive crossing
    simp only [levelMat, Matrix.of_apply, transport, strandBraid, braidAt, if_true,
      embedPair_apply, labState_apply, sl2Model]
    rw [sl2R_eq_rCheck]
    by_cases h : ∀ p, p ≠ i.castSucc → p ≠ i.succ → a p = c p
    · rw [if_pos h]; exact (if_pos (hoff.mp h)).symm
    · rw [if_neg h]; exact (if_neg (fun h' => h (hoff.mpr h'))).symm

/-- **The level-matrix product of a word is its holonomy**, read in the relabelled basis. -/
theorem prod_levelMat_sl2Model {m : ℕ} (ℓs : List (Fin m × Bool)) :
    (ℓs.map (levelMat (sl2Model q))).prod
      = (hol (q : R) (↑q⁻¹ : R) ℓs).submatrix (labState (m + 1)) (labState (m + 1)) := by
  induction ℓs with
  | nil => simp [Matrix.submatrix_one_equiv]
  | cons x ℓs ih =>
    have hx : levelMat (sl2Model q) x
        = (transport (q : R) (↑q⁻¹ : R) x).submatrix (labState (m + 1)) (labState (m + 1)) := by
      ext a c
      rw [levelMat_sl2Model, Matrix.submatrix_apply]
    rw [List.map_cons, List.prod_cons, ih, hx, hol_cons, Matrix.submatrix_mul_equiv]

/-! ## The value of a braid closure -/

/-- The site weight `K = diag(1, q²)` of the Markov trace. -/
def wq : Fin 2 → R := ![1, (q : R) ^ 2]

@[simp] theorem wq_zero : wq q 0 = 1 := rfl
@[simp] theorem wq_one : wq q 1 = (q : R) ^ 2 := rfl

/-- One turn of an edge is `q⁻¹` times the Markov-trace site weight of its relabelled label. -/
theorem K_sl2Model (x : Bool) :
    (((sl2Model q).K x : Rˣ) : R) = (↑q⁻¹ : R) * wq q (lab x) := by
  cases x
  · have h : (↑q⁻¹ : R) * (q : R) ^ 2 = (q : R) := by
      rw [pow_two, ← mul_assoc, Units.inv_mul q, one_mul]
    simp [sl2Model, wq, lab, h]
  · simp [sl2Model, wq, lab]

/-- **The vertex-model value of a braid closure is the Markov quantum trace**:
`value (closure ℓs) = q^{-(m+1)} · Tr(K^{⊗(m+1)} · hol ℓs)`. -/
theorem value_sl2Model_braidClosure {m : ℕ} (ℓs : List (Fin m × Bool)) :
    value (sl2Model q) (braidClosure ℓs)
      = (↑q⁻¹ : R) ^ (m + 1) * Matrix.trace (siteWeight (wq q) * hol (q : R) (↑q⁻¹ : R) ℓs) := by
  rw [value_braidClosure, prod_levelMat_sl2Model]
  simp only [Matrix.submatrix_apply, K_sl2Model, Finset.prod_mul_distrib, Finset.prod_const,
    Finset.card_univ, Fintype.card_fin]
  rw [Matrix.trace, Finset.mul_sum, ← (labState (m + 1)).sum_comp]
  refine Finset.sum_congr rfl fun a _ => ?_
  simp only [siteWeight, Matrix.diagonal_mul, Matrix.diag_apply, labState_apply]
  ring

/-! ## The Markov-trace invariant is the vertex-model partition function -/

/-- **The Markov-trace invariant of a braid class is the vertex-model state sum of the closure
diagram.** For the word `ℓs` on `m + 1` strands,
`massClass [β_ℓs] = A^{m+1} · B^{writhe ℓs} · wi^{m+1} · q^{m+1} · value(sl₂ model)(closure ℓs)`. -/
theorem massClass_eq_value_braidClosure (wi : R)
    (hw : (1 + (q : R) ^ 2) * wi = 1) {m : ℕ} (ℓs : List (Fin m × Bool)) :
    massClass (q : R) (↑q⁻¹ : R) wi (Units.mul_inv q) (wq q) hw (wq_zero q) (wq_one q)
        (QOU.MathlibExt.MarkovMoves.classOf artinTower ⟨m, wordBraid ℓs⟩)
      = ((strandFactor (q : R) (↑q⁻¹ : R) wi (Units.mul_inv q) hw ^ (m + 1) : Rˣ) : R)
          * ((writheFactor (q : R) (↑q⁻¹ : R) (Units.mul_inv q) ^ signedLength ℓs : Rˣ) : R)
          * (wi ^ (m + 1) * ((q : R) ^ (m + 1) * value (sl2Model q) (braidClosure ℓs))) := by
  rw [massClass_wordBraid, value_sl2Model_braidClosure, ← mul_assoc ((q : R) ^ (m + 1)),
    ← mul_pow, Units.mul_inv q, one_pow, one_mul]

/-- **Markov-equivalent words have closures with equal normalised vertex-model values**, up to the
explicit strand and writhe factors: the vertex-model side inherits Markov invariance from the trace
side. -/
theorem value_braidClosure_eq_of_markovEquiv (wi : R)
    (hw : (1 + (q : R) ^ 2) * wi = 1) {m m' : ℕ} (ℓs : List (Fin m × Bool))
    (ℓs' : List (Fin m' × Bool))
    (h : QOU.MathlibExt.MarkovMoves.MarkovEquiv artinTower ⟨m, wordBraid ℓs⟩ ⟨m', wordBraid ℓs'⟩) :
    ((strandFactor (q : R) (↑q⁻¹ : R) wi (Units.mul_inv q) hw ^ (m + 1) : Rˣ) : R)
          * ((writheFactor (q : R) (↑q⁻¹ : R) (Units.mul_inv q) ^ signedLength ℓs : Rˣ) : R)
          * (wi ^ (m + 1) * ((q : R) ^ (m + 1) * value (sl2Model q) (braidClosure ℓs)))
      = ((strandFactor (q : R) (↑q⁻¹ : R) wi (Units.mul_inv q) hw ^ (m' + 1) : Rˣ) : R)
          * ((writheFactor (q : R) (↑q⁻¹ : R) (Units.mul_inv q) ^ signedLength ℓs' : Rˣ) : R)
          * (wi ^ (m' + 1) * ((q : R) ^ (m' + 1) * value (sl2Model q) (braidClosure ℓs'))) := by
  rw [← massClass_eq_value_braidClosure q wi hw,
    ← massClass_eq_value_braidClosure q wi hw,
    QOU.MathlibExt.MarkovMoves.classOf_eq_iff.mpr h]

/-- **Non-vacuity.** On one strand the closure of the empty word is a circle with one turn; the
identity gives its value as `q⁻¹ · (1 + q²) = q + q⁻¹`, the quantum dimension of `V`, as the
vertex model computes directly (`sl2Model_value_circle`). -/
theorem value_braidClosure_nil :
    value (sl2Model q) (braidClosure ([] : List (Fin 0 × Bool))) = (q : R) + (↑q⁻¹ : R) := by
  rw [value_sl2Model_braidClosure, hol_nil, mul_one, Matrix.trace,
    ← (Equiv.funUnique (Fin 1) (Fin 2)).symm.sum_comp]
  have h : (↑q⁻¹ : R) * (q : R) ^ 2 = (q : R) := by
    rw [pow_two, ← mul_assoc, Units.inv_mul q, one_mul]
  simp [siteWeight, wq, Fin.sum_univ_two]
  rw [mul_add, h, mul_one, add_comm]

end QOU.Knot.StateSumMarkovTrace
