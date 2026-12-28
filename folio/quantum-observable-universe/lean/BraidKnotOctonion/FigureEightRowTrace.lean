import BraidKnotOctonion.TensorTemperleyLieb
import MathlibExt.TemperleyLiebTwoTwoIdempotent
import HeckeTemperleyLieb.TLRootOfUnityHH2

/-!
# The quantum trace of the central idempotent of the cell `(2,2)` on four strands

`R` is a commutative ring, `q` a unit, `δ = q + q⁻¹`, and `TL_4(δ)` is the Temperley–Lieb algebra with the generators
`u₁, u₂, u₃`. It acts on `V^{⊗4}`, `V = R²`, by `tlRep`, and the quantum trace is `tr_q(x) = tr(K^{⊗4} x)` with
`K = diag(q⁻¹, q)`.

* The products `c₁₁ = u₁u₃`, `c₁₂ = u₁u₃u₂`, `c₂₁ = u₂u₁u₃`, `c₂₂ = u₂u₁u₃u₂` span a two-sided ideal `cell`, and
  `c_{ij} c_{kl} = G_{jk} c_{il}` with `G = δ²` on the diagonal and `δ` off it.
* If `δ (δ² - 1)` is a unit, `e = cellIdem` lies in the ideal, is its unit, and is central. It is the only unit of the ideal.
* `tr_q` is cyclic, `tr_q(1) = δ⁴`, `tr_q(c_{ij}) = G_{ij}`, and `tr_q(e) = 2`. So the `c_{ij}` are linearly independent.

-- Ref: [jones1987], [graham-lehrer1996]
-/

set_option autoImplicit false

namespace QOU.BraidKnot.FigureEightRow

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix QOU.IwahoriHecke.TensorMarkovModel
open QOU.IwahoriHecke.TensorTemperleyLieb QOU.MathlibExt.TemperleyLieb MathlibExt.TLTwoTwo

universe u

variable {R : Type u} [CommRing R]

section Algebra

variable (δ : R)

/-- The generators `u₁, u₂, u₃` of `TL_4(δ)`, numbered from `0`. -/
noncomputable def gen (i : Fin 3) : TLFin R δ 3 := e R δ (adjFin (n := 3)) i

theorem gen_rels : Rels δ (gen δ 0) (gen δ 1) (gen δ 2) where
  sq₁ := by rw [gen, e_sq, ← Algebra.smul_def]
  sq₂ := by rw [gen, e_sq, ← Algebra.smul_def]
  sq₃ := by rw [gen, e_sq, ← Algebra.smul_def]
  r₁₂ := e_adjacent (by decide)
  r₂₁ := e_adjacent (by decide)
  r₂₃ := e_adjacent (by decide)
  r₃₂ := e_adjacent (by decide)
  comm := e_farCommute (by decide)

/-- The half-diagram on the left: `1` for two arcs side by side, `u₂` for nested arcs. -/
noncomputable def side (i : Fin 2) : TLFin R δ 3 := if i = 0 then 1 else gen δ 1

/-- The diagram without through strands with the patterns `i` and `j`. -/
noncomputable def c (i j : Fin 2) : TLFin R δ 3 := side δ i * (gen δ 0 * gen δ 2) * side δ j

/-- The number of loops, as a power of `δ`: two if the patterns agree, one if not. -/
def gram (i j : Fin 2) : R := if i = j then δ * δ else δ

theorem mid (i j : Fin 2) :
    gen δ 0 * gen δ 2 * (side δ i * side δ j) * (gen δ 0 * gen δ 2) = gram δ i j • (gen δ 0 * gen δ 2) := by
  have h := gen_rels δ
  fin_cases i <;> fin_cases j
  · simpa [side, gram] using h.p_sq
  · simpa [side, gram] using h.p_mid
  · simpa [side, gram] using h.p_mid
  · have e1 : gen δ 0 * gen δ 2 * (gen δ 1 * gen δ 1) * (gen δ 0 * gen δ 2)
        = δ • (gen δ 0 * gen δ 2 * gen δ 1 * (gen δ 0 * gen δ 2)) := by
      rw [h.sq₂, mul_smul_comm, smul_mul_assoc]
    simpa [side, gram, h.p_mid, smul_smul] using e1

theorem c_mul (i j k l : Fin 2) : c δ i j * c δ k l = gram δ j k • c δ i l := by
  have e1 : c δ i j * c δ k l
      = side δ i * (gen δ 0 * gen δ 2 * (side δ j * side δ k) * (gen δ 0 * gen δ 2)) * side δ l := by
    simp only [c, mul_assoc]
  rw [e1, mid, mul_smul_comm, smul_mul_assoc]; rfl

theorem gen_mul_c (a : Fin 3) (i j : Fin 2) :
    ∃ (r : R) (k : Fin 2), gen δ a * c δ i j = r • c δ k j := by
  have h := gen_rels δ
  have key : ∃ (r : R) (k : Fin 2), gen δ a * (side δ i * (gen δ 0 * gen δ 2)) = r • (side δ k * (gen δ 0 * gen δ 2)) := by
    fin_cases a <;> fin_cases i
    · exact ⟨δ, 0, by simpa [side] using h.u₁_p⟩
    · exact ⟨1, 0, by simpa [side, mul_assoc] using h.u₁_u₂_p⟩
    · exact ⟨1, 1, by simp [side]⟩
    · exact ⟨δ, 1, by
        have : gen δ 1 * (gen δ 1 * (gen δ 0 * gen δ 2)) = δ • (gen δ 1 * (gen δ 0 * gen δ 2)) := by
          rw [← mul_assoc, h.sq₂, smul_mul_assoc]
        simpa [side] using this⟩
    · exact ⟨δ, 0, by simpa [side] using h.u₃_p⟩
    · exact ⟨1, 0, by simpa [side, mul_assoc] using h.u₃_u₂_p⟩
  obtain ⟨r, k, hk⟩ := key
  exact ⟨r, k, by rw [c, ← mul_assoc, hk, smul_mul_assoc]; rfl⟩

theorem c_mul_gen (a : Fin 3) (i j : Fin 2) :
    ∃ (r : R) (k : Fin 2), c δ i j * gen δ a = r • c δ i k := by
  have h := gen_rels δ
  have key : ∃ (r : R) (k : Fin 2), gen δ 0 * gen δ 2 * side δ j * gen δ a = r • (gen δ 0 * gen δ 2 * side δ k) := by
    fin_cases a <;> fin_cases j
    · exact ⟨δ, 0, by simpa [side] using h.p_u₁⟩
    · exact ⟨1, 0, by simpa [side] using h.p_u₂_u₁⟩
    · exact ⟨1, 1, by simp [side]⟩
    · exact ⟨δ, 1, by
        have : gen δ 0 * gen δ 2 * gen δ 1 * gen δ 1 = δ • (gen δ 0 * gen δ 2 * gen δ 1) := by
          rw [mul_assoc, h.sq₂, mul_smul_comm]
        simpa [side] using this⟩
    · exact ⟨δ, 0, by simpa [side] using h.p_u₃⟩
    · exact ⟨1, 0, by simpa [side] using h.p_u₂_u₃⟩
  obtain ⟨r, k, hk⟩ := key
  exact ⟨r, k, by
    have e1 : c δ i j * gen δ a = side δ i * (gen δ 0 * gen δ 2 * side δ j * gen δ a) := by simp only [c, mul_assoc]
    rw [e1, hk, mul_smul_comm]; simp only [c, mul_assoc]⟩

/-- The span of the diagrams without through strands. -/
noncomputable def cell : Submodule R (TLFin R δ 3) := Submodule.span R (Set.range fun p : Fin 2 × Fin 2 => c δ p.1 p.2)

theorem c_mem (i j : Fin 2) : c δ i j ∈ cell δ := Submodule.subset_span ⟨(i, j), rfl⟩

theorem mul_mem_cell (x : TLFin R δ 3) {y : TLFin R δ 3} (hy : y ∈ cell δ) : x * y ∈ cell δ ∧ y * x ∈ cell δ := by
  induction x using QOU.HeckeTemperleyLieb.TLRootOfUnityHH2.tl_induction δ generalizing y with
  | h0 r =>
    rw [← Algebra.commutes r y, ← Algebra.smul_def]
    exact ⟨Submodule.smul_mem _ _ hy, Submodule.smul_mem _ _ hy⟩
  | h1 a =>
    induction hy using Submodule.span_induction with
    | mem z hz =>
      obtain ⟨p, rfl⟩ := hz
      obtain ⟨r, k, h1⟩ := gen_mul_c δ a p.1 p.2
      obtain ⟨s, l, h2⟩ := c_mul_gen δ a p.1 p.2
      exact ⟨by rw [show e R δ adjFin a * c δ p.1 p.2 = _ from h1]; exact Submodule.smul_mem _ _ (c_mem δ _ _),
        by rw [show c δ p.1 p.2 * e R δ adjFin a = _ from h2]; exact Submodule.smul_mem _ _ (c_mem δ _ _)⟩
    | zero => simp
    | add z w _ _ hz hw =>
      rw [mul_add, add_mul]; exact ⟨add_mem hz.1 hw.1, add_mem hz.2 hw.2⟩
    | smul r z _ hz =>
      rw [mul_smul_comm, smul_mul_assoc]
      exact ⟨Submodule.smul_mem _ _ hz.1, Submodule.smul_mem _ _ hz.2⟩
  | hmul a b ha hb =>
    exact ⟨by rw [mul_assoc]; exact (ha (hb hy).1).1, by rw [← mul_assoc]; exact (hb (ha hy).2).2⟩
  | hadd a b ha hb =>
    rw [add_mul, mul_add]; exact ⟨add_mem (ha hy).1 (hb hy).1, add_mem (ha hy).2 (hb hy).2⟩

/-- `e = (δ (c₁₁ + c₂₂) - (c₁₂ + c₂₁)) / (δ (δ² - 1))`. -/
noncomputable def cellIdem : TLFin R δ 3 :=
  Ring.inverse (δ * (δ * δ - 1)) • (δ • (c δ 0 0 + c δ 1 1) - (c δ 0 1 + c δ 1 0))

theorem cellIdem_mem : cellIdem δ ∈ cell δ :=
  Submodule.smul_mem _ _ (sub_mem (Submodule.smul_mem _ _ (add_mem (c_mem δ _ _) (c_mem δ _ _)))
    (add_mem (c_mem δ _ _) (c_mem δ _ _)))

variable {δ}

theorem cellIdem_c (hδ : IsUnit (δ * (δ * δ - 1))) (i j : Fin 2) :
    cellIdem δ * c δ i j = c δ i j ∧ c δ i j * cellIdem δ = c δ i j := by
  have hd := Ring.inverse_mul_cancel _ hδ
  have he : cellIdem δ = Ring.inverse (δ * (δ * δ - 1)) • (δ • (c δ 0 0 + c δ 1 1) - (c δ 0 1 + c δ 1 0)) := rfl
  rw [he]
  generalize Ring.inverse (δ * (δ * δ - 1)) = d at hd ⊢
  constructor <;> fin_cases i <;> fin_cases j <;>
    simp only [smul_mul_assoc, mul_smul_comm, sub_mul, mul_sub, add_mul, mul_add, c_mul, gram,
      Fin.zero_eta, Fin.mk_one, if_true, zero_ne_one, one_ne_zero, Fin.isValue, reduceIte] <;>
    match_scalars <;> first | linear_combination hd | ring

theorem cellIdem_mul (hδ : IsUnit (δ * (δ * δ - 1))) {x : TLFin R δ 3} (hx : x ∈ cell δ) :
    cellIdem δ * x = x ∧ x * cellIdem δ = x := by
  induction hx using Submodule.span_induction with
  | mem z hz => obtain ⟨p, rfl⟩ := hz; exact cellIdem_c hδ p.1 p.2
  | zero => simp
  | add z w _ _ hz hw => rw [mul_add, add_mul, hz.1, hz.2, hw.1, hw.2]; exact ⟨rfl, rfl⟩
  | smul r z _ hz => rw [mul_smul_comm, smul_mul_assoc, hz.1, hz.2]; exact ⟨rfl, rfl⟩

theorem cellIdem_comm (hδ : IsUnit (δ * (δ * δ - 1))) (x : TLFin R δ 3) : x * cellIdem δ = cellIdem δ * x := by
  have h := mul_mem_cell δ x (cellIdem_mem δ)
  calc x * cellIdem δ = cellIdem δ * (x * cellIdem δ) := (cellIdem_mul hδ h.1).1.symm
    _ = cellIdem δ * x * cellIdem δ := (mul_assoc _ _ _).symm
    _ = cellIdem δ * x := (cellIdem_mul hδ h.2).2

end Algebra

section Trace

variable {q : R} (hq : IsUnit q)

theorem rep_gen (i : Fin 3) : tlRep hq 3 (gen _ i) = q • 1 - S q 3 i := by
  rw [S_eq_q_sub_tlRep hq i, gen, sub_sub_cancel]

theorem rep_mem (x : TLFin R (q + Ring.inverse q) 3) : tlRep hq 3 x ∈ A q 3 := by
  induction x using QOU.HeckeTemperleyLieb.TLRootOfUnityHH2.tl_induction (q + Ring.inverse q) with
  | h0 r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | h1 i =>
    rw [show e R _ adjFin i = gen _ i from rfl, rep_gen]
    exact sub_mem (Subalgebra.smul_mem _ (one_mem _) _) (S_mem q 3 i)
  | hmul a b ha hb => rw [map_mul]; exact mul_mem ha hb
  | hadd a b ha hb => rw [map_add]; exact add_mem ha hb

/-- The action of `TL_4(δ)` on `V^{⊗4}`, with values in the operators that commute with `K^{⊗4}`. -/
noncomputable def rep : TLFin R (q + Ring.inverse q) 3 →ₐ[R] A q 3 := (tlRep hq 3).codRestrict (A q 3) (rep_mem hq)

theorem rep_gen' (i : Fin 3) : rep hq (gen _ i) = q • 1 - sA q 3 i := Subtype.ext (rep_gen hq i)

/-- The quantum trace on `V^{⊗4}`: `δ⁴` times the normalised trace `tau`. By `qTr_eq` it is `tr(K^{⊗4} x)`. -/
noncomputable def qTr : TLFin R (q + Ring.inverse q) 3 →ₗ[R] R :=
  (q + Ring.inverse q) ^ 4 • (tau q 3 ∘ₗ (rep hq).toLinearMap)

theorem qTr_apply (x : TLFin R (q + Ring.inverse q) 3) :
    qTr hq x = (q + Ring.inverse q) ^ 4 * tau q 3 (rep hq x) := rfl

/-- `tr_q(x) = tr(K^{⊗4} x)`, where `K^{⊗4} = q⁻⁴ W` and `W` has the weights `1, q²` at each site. -/
theorem qTr_eq (hq1 : IsUnit (q ^ 2 + 1)) (x : TLFin R (q + Ring.inverse q) 3) :
    qTr hq x = Ring.inverse q ^ 4 * (W q 4 * tlRep hq 3 x).trace := by
  rw [qTr_apply, tau_apply]
  have hqi := Ring.mul_inverse_cancel q hq
  have h2 := Ring.mul_inverse_cancel _ (hq1.pow 4)
  have h3 : q + Ring.inverse q = Ring.inverse q * (q ^ 2 + 1) := by linear_combination (-q) * hqi
  rw [show (rep hq x : _) = tlRep hq 3 x from rfl]
  have h4 : (q + Ring.inverse q) ^ 4 = Ring.inverse q ^ 4 * (q ^ 2 + 1) ^ 4 := by rw [h3, mul_pow]
  linear_combination Ring.inverse ((q ^ 2 + 1) ^ 4) * (W q 4 * tlRep hq 3 x).trace * h4
    + Ring.inverse q ^ 4 * (W q 4 * tlRep hq 3 x).trace * h2

theorem qTr_cyc (x y : TLFin R (q + Ring.inverse q) 3) : qTr hq (x * y) = qTr hq (y * x) := by
  rw [qTr_apply, qTr_apply, map_mul (rep hq), map_mul (rep hq), tau_cyc]

/-- The Markov step: a generator with a larger number than all others contributes `q / (q² + 1)`. -/
theorem qTr_step (hq1 : IsUnit (q ^ 2 + 1)) (k : Fin 3) {x : TLFin R (q + Ring.inverse q) 3}
    (hx : rep hq x ∈ Algebra.adjoin R (sA q 3 '' Set.Iio (k : ℕ))) :
    (q ^ 2 + 1) * qTr hq (x * gen _ k) = q * qTr hq x := by
  have h := tau_markov hq hq1 3 k k.2 _ hx
  have hz : (q ^ 2 + 1) * zD q = q ^ 3 := by
    rw [zD, mul_left_comm, Ring.mul_inverse_cancel _ hq1, mul_one]
  have h1 : rep hq x * (q • 1 - sA q 3 k) = q • rep hq x - rep hq x * sA q 3 k := by
    rw [mul_sub, Algebra.mul_smul_comm, mul_one]
  rw [qTr_apply, qTr_apply, map_mul (rep hq), rep_gen', h1, map_sub, map_smul, h, smul_eq_mul]
  linear_combination (-((q + Ring.inverse q) ^ 4 * tau q 3 (rep hq x))) * hz

theorem S_adj {i k : Fin 3} (h : i < k) : rep hq (gen _ i) ∈ Algebra.adjoin R (sA q 3 '' Set.Iio (k : ℕ)) := by
  rw [rep_gen']
  exact sub_mem (Subalgebra.smul_mem _ (one_mem _) _) (Algebra.subset_adjoin ⟨i, h, rfl⟩)

theorem qTr_values (hq1 : IsUnit (q ^ 2 + 1)) :
    qTr hq 1 = (q + Ring.inverse q) ^ 4 ∧
    ∀ i j, qTr hq (c _ i j) = gram (q + Ring.inverse q) i j := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hδ : q * (q + Ring.inverse q) = q ^ 2 + 1 := by linear_combination hqi
  have t1 : qTr hq 1 = (q + Ring.inverse q) ^ 4 := by
    rw [qTr_apply, map_one, tau_one hq1, mul_one]
  have hcan : ∀ a b : R, (q ^ 2 + 1) * a = (q ^ 2 + 1) * b → a = b := fun a b h => hq1.mul_left_cancel h
  have hone : ∀ k : Fin 3, rep hq 1 ∈ Algebra.adjoin R (sA q 3 '' Set.Iio (k : ℕ)) := fun k => by
    rw [map_one]; exact one_mem _
  have s0 : qTr hq (gen _ 0) = (q + Ring.inverse q) ^ 3 := by
    apply hcan
    have := qTr_step hq hq1 0 (hone 0)
    rw [one_mul, t1] at this
    rw [this, ← hδ]; ring
  have s02 : qTr hq (gen _ 0 * gen _ 2) = (q + Ring.inverse q) ^ 2 := by
    apply hcan
    rw [qTr_step hq hq1 2 (S_adj hq (by decide)), s0, ← hδ]; ring
  have s01 : qTr hq (gen _ 0 * gen _ 1) = (q + Ring.inverse q) ^ 2 := by
    apply hcan
    rw [qTr_step hq hq1 1 (S_adj hq (by decide)), s0, ← hδ]; ring
  have s102 : qTr hq (gen _ 1 * gen _ 0 * gen _ 2) = q + Ring.inverse q := by
    apply hcan
    rw [qTr_step hq hq1 2 (by rw [map_mul]; exact mul_mem (S_adj hq (by decide)) (S_adj hq (by decide))),
      qTr_cyc, s01, ← hδ]; ring
  have h := gen_rels (q + Ring.inverse q)
  refine ⟨t1, fun i j => ?_⟩
  fin_cases i <;> fin_cases j
  · simp [c, side, gram, s02, sq]
  · simp only [c, side, gram]
    rw [qTr_cyc]; simpa [mul_assoc] using s102
  · simp [c, side, gram, ← mul_assoc, s102]
  · have e1 : qTr hq (gen _ 1 * (gen _ 0 * gen _ 2) * gen _ 1) = (q + Ring.inverse q) * qTr hq (gen _ 1 * gen _ 0 * gen _ 2) := by
      rw [qTr_cyc, ← mul_assoc, ← mul_assoc, h.sq₂, smul_mul_assoc, smul_mul_assoc, map_smul, smul_eq_mul]
    simp [c, side, gram, e1, s102]

theorem qTr_cellIdem (hq1 : IsUnit (q ^ 2 + 1)) (hδ : IsUnit ((q + Ring.inverse q) * ((q + Ring.inverse q) * (q + Ring.inverse q) - 1))) :
    qTr hq (cellIdem _) = 2 := by
  have hv := (qTr_values hq hq1).2
  simp only [cellIdem, map_smul, map_sub, map_add, hv, gram, smul_eq_mul, if_true, zero_ne_one, one_ne_zero, if_false]
  linear_combination 2 * Ring.inverse_mul_cancel _ hδ

/-- **The cell `(2,2)` on four strands, every item, over a commutative ring.** Let `q` and `δ(δ² - 1)` be units, `δ = q + q⁻¹`. -/
theorem cell_two_two_every_item (hδ : IsUnit ((q + Ring.inverse q) * ((q + Ring.inverse q) * (q + Ring.inverse q) - 1))) :
    (∀ i j k l, c (q + Ring.inverse q) i j * c _ k l = gram (q + Ring.inverse q) j k • c _ i l) ∧
    (∀ x, ∀ y ∈ cell (q + Ring.inverse q), x * y ∈ cell _ ∧ y * x ∈ cell _) ∧
    (cellIdem (q + Ring.inverse q) ∈ cell _ ∧ ∀ y ∈ cell (q + Ring.inverse q), cellIdem _ * y = y ∧ y * cellIdem _ = y) ∧
    (∀ f ∈ cell (q + Ring.inverse q), (∀ y ∈ cell (q + Ring.inverse q), f * y = y) → f = cellIdem _) ∧
    (∀ x : TLFin R (q + Ring.inverse q) 3, x * cellIdem _ = cellIdem _ * x) ∧
    (∀ x, qTr hq x = Ring.inverse q ^ 4 * (W q 4 * tlRep hq 3 x).trace) ∧
    (∀ x y, qTr hq (x * y) = qTr hq (y * x)) ∧
    qTr hq 1 = (q + Ring.inverse q) ^ 4 ∧
    (∀ i j, qTr hq (c _ i j) = gram (q + Ring.inverse q) i j) ∧
    LinearIndependent R (fun p : Fin 2 × Fin 2 => c (q + Ring.inverse q) p.1 p.2) ∧
    qTr hq (cellIdem _) = 2 ∧ ∀ z : R, qTr hq (cellIdem _ * algebraMap R _ z) = 2 * z := by
  have hqi := Ring.mul_inverse_cancel q hq
  have hq1 : IsUnit (q ^ 2 + 1) := by
    have h1 := hq.mul (isUnit_of_mul_isUnit_left hδ)
    rwa [mul_add, hqi, ← sq] at h1
  have hd := Ring.inverse_mul_cancel _ hδ
  refine ⟨c_mul _, fun x y hy => mul_mem_cell _ x hy, ⟨cellIdem_mem _, fun y hy => cellIdem_mul hδ hy⟩,
    fun f hf h => ?_, cellIdem_comm hδ, qTr_eq hq hq1, qTr_cyc hq, (qTr_values hq hq1).1, (qTr_values hq hq1).2, ?_,
    qTr_cellIdem hq hq1 hδ, fun z => ?_⟩
  · rw [← h _ (cellIdem_mem _), (cellIdem_mul hδ hf).2]
  · rw [Fintype.linearIndependent_iff]
    intro g hg
    -- the trace form against `c` has the invertible values `G_{jk} G_{li}`
    have hv := (qTr_values hq hq1).2
    have key : ∀ k l : Fin 2, ∑ p : Fin 2 × Fin 2, g p * (gram (q + Ring.inverse q) p.2 k * gram (q + Ring.inverse q) p.1 l) = 0 := by
      intro k l
      have h1 := congrArg (fun x => qTr hq (x * c _ k l)) hg
      simpa only [Finset.sum_mul, map_sum, smul_mul_assoc, c_mul, map_smul, hv, zero_mul, map_zero, smul_eq_mul] using h1
    set δ := q + Ring.inverse q
    have hδ1 : IsUnit (δ ^ 2 * (δ * δ - 1) ^ 2) := by
      have := hδ.pow 2; rwa [mul_pow] at this
    have k00 := key 0 0
    have k01 := key 0 1
    have k10 := key 1 0
    have k11 := key 1 1
    simp only [Fintype.sum_prod_type, Fin.sum_univ_two, gram, if_true, zero_ne_one, one_ne_zero, if_false] at k00 k01 k10 k11
    have fin : ∀ a, δ ^ 2 * (δ * δ - 1) ^ 2 * a = 0 → a = 0 := fun a h => (hδ1.mul_right_eq_zero).1 h
    rintro ⟨i, j⟩
    apply fin
    fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one]
    · linear_combination δ ^ 2 * k00 - δ * k01 - δ * k10 + k11
    · linear_combination δ ^ 2 * k10 - δ * k00 - δ * k11 + k01
    · linear_combination δ ^ 2 * k01 - δ * k00 - δ * k11 + k10
    · linear_combination δ ^ 2 * k11 - δ * k01 - δ * k10 + k00
  · rw [← Algebra.commutes, ← Algebra.smul_def, map_smul, qTr_cellIdem hq hq1 hδ, smul_eq_mul, mul_comm]

end Trace

end QOU.BraidKnot.FigureEightRow
