import CompactQuantumMetrics.DatumUniverse
import MathlibExt.DualQuasiBialgebra.FactorFunctor

/-!
# The strands of a datum are fundamental strands

A strand of a datum has degree `k ≥ 2` and units `q`, `r` with `r ^ k * q = 1`. Let `R` be a commutative ring that is not
zero, in which `q² - 1` and `q + q³ + ⋯ + q^(2k-1)` are no zero divisors, and, if `k ≥ 3`, neither is `1 + r q⁻¹`
(`StrandDatum.Regular`).

* `slFundamentalStrand`: the standard comodule of `O_q(SL_k)` satisfies N0, N1, N2, W2 and W3 of `def:fundamental-object`.
* `UniverseDatum.exists_fundamentalStrand`: so does the strand in the quantum universe of the datum, next to all the other
  strands and the lines. Its form has degree `k`, one turn is `r q^k`, and a crossing multiplies the volume form by
  `-(r q⁻¹)`. `exists_fundamentalStrand_model` states this for the model of the datum.
* `StrandDatum.Generic.regular`: over a domain the conditions follow from `StrandDatum.Generic`.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory DualQuasiBialgebra HopfTransmutation MathlibExt.Noether
open QOU.AlgebraicSubstrate.OqMat

universe u

/-- **The projection to a factor undoes the inclusion.** -/
theorem HopfTransmutation.RibbonHopf.proj_incl {R : Type u} [CommRing R] : ∀ {n : ℕ} (B : Fin n → RibbonHopf R)
    (j : Fin n) (a : (B j).H), proj B j (incl B j a) = a
  | 0, _, j, _ => j.elim0
  | n + 1, B, j, a => by
    induction j using Fin.cases with
    | zero =>
      refine (Comod.projL_tmul a (1 : (total fun j => B j.succ).H)).trans ?_
      rw [Bialgebra.counit_one, one_smul]
    | succ j =>
      refine (congrArg (proj (fun j => B j.succ) j) (Comod.projR_tmul (1 : (B 0).H) (incl (fun j => B j.succ) j a))).trans ?_
      rw [Bialgebra.counit_one, one_smul]
      exact proj_incl (fun j => B j.succ) j a

namespace QOU.QuantumUniverse

variable {R : Type u} [CommRing R]

/-- **The conditions on a strand** for the axioms N1, W2 and W3. -/
structure StrandDatum.Regular (s : StrandDatum R) : Prop where
  /-- `q² - 1` is no zero divisor. -/
  chiral : ∀ c : R, ((s.q : R) ^ 2 - 1) * c = 0 → c = 0
  /-- `q + q³ + ⋯ + q^(2k-1)` is no zero divisor. -/
  loop : ∀ c : R, c * ∑ j ∈ Finset.range s.k, (s.q : R) ^ (2 * j + 1) = 0 → c = 0
  /-- From degree three on, `1 + r q⁻¹` is no zero divisor. -/
  crossing : 2 < s.k → ∀ c : R, (1 + s.r * (s.q⁻¹ : Rˣ) : R) * c = 0 → c = 0

/-- **The standard comodule of `O_q(SL_k)` is a fundamental strand**, `k = i + 2`. -/
noncomputable def slFundamentalStrand [Nontrivial R] (i : ℕ) (q r : Rˣ) (hr : (r : R) ^ (i + 2) * q = 1)
    (hq : ∀ c : R, ((q : R) ^ 2 - 1) * c = 0 → c = 0)
    (hl : ∀ c : R, c * ∑ j ∈ Finset.range (i + 2), (q : R) ^ (2 * j + 1) = 0 → c = 0)
    (hc : 0 < i → ∀ c : R, (1 + r * (q⁻¹ : Rˣ) : R) * c = 0 → c = 0) :
    letI := slBraided q r hr
    letI := slBalanced q r hr
    FundamentalStrand (𝟭 (SLCat R q (i + 2))) (Comod.forget (ofBialgebra R (OqSL R q (i + 2)))) (strand R q (i + 2)) :=
  letI := slBraided q r hr
  letI := slBalanced q r hr
  { form := strandForm q i
    turn := r * q ^ (i + 2)
    crossing := -(r * (q⁻¹ : Rˣ) : R)
    noether := strand_noetherAxioms q i
    hidden := (strand_hiddenFree_iff q r hr (Nat.le_add_left 2 i) hq).2 hl
    antisymmetric := (strandForm_antisymmetric_iff i q r hr).2 hc
    chirality := fun h => strand_chirality q r hr (Nat.le_add_left 2 i)
      (fun e => one_ne_zero (hq 1 (by rw [e, sub_self, zero_mul])))
      ((Comod.forget (ofBialgebra R (OqSL R q (i + 2)))).map_injective (h.trans (CategoryTheory.Functor.map_id _ _).symm)) }

theorem formP_surjective (q : Rˣ) (i : ℕ) : Function.Surjective (formP R q i).lin := fun c =>
  have h : ∀ (V : Type u) [AddCommGroup V] [Module R V] (f : V →ₗ[R] R) (v : V), f v = 1 → f (c • v) = c :=
    fun _ _ _ f v hv => by rw [map_smul, hv, smul_eq_mul, _root_.mul_one]
  ⟨_, h _ (formP R q i).lin (words R q (i + 2) (i + 1) id) ((formP_words R q i id).trans (quantumForm_id R q i))⟩

/-- The same for a strand of a datum. -/
theorem StrandDatum.exists_fundamentalStrand [Nontrivial R] (s : StrandDatum R) (hs : s.Regular) :
    letI := slBraided s.q s.r s.det
    letI := slBalanced s.q s.r s.det
    ∃ S : FundamentalStrand (𝟭 (SLCat R s.q s.k)) (Comod.forget (ofBialgebra R (OqSL R s.q s.k))) (strand R s.q s.k),
      S.degree = s.k ∧ S.turn = s.r * s.q ^ s.k ∧ S.crossing = -(s.r * (s.q⁻¹ : Rˣ) : R) ∧
        Function.Surjective S.form.topProj.lin := by
  obtain ⟨k, hk, q, r, hr⟩ := s
  obtain ⟨i, rfl⟩ : ∃ i, k = i + 2 := ⟨k - 2, by omega⟩
  exact ⟨slFundamentalStrand i q r hr hs.chiral hs.loop fun hi => hs.crossing (Nat.lt_add_of_pos_left hi), rfl, rfl, rfl,
    formP_surjective q i⟩

namespace UniverseDatum

variable (D : UniverseDatum R) (j : Fin D.n)

/-- **A strand of the datum is a fundamental strand of its quantum universe**: N0, N1, N2, W2 and W3 hold, in degree `k`. -/
theorem exists_fundamentalStrand [Nontrivial R] (hs : (D.strand j).Regular) :
    letI := Comod.balanced D.ribbon.time
    ∃ S : FundamentalStrand (𝟭 D.Cat) (Comod.forget (ofBialgebra R D.ribbon.H)) (D.Y j),
      S.degree = (D.strand j).k ∧ S.turn = (D.strand j).r * (D.strand j).q ^ (D.strand j).k ∧
        S.crossing = -((D.strand j).r * ((D.strand j).q⁻¹ : Rˣ) : R) := by
  obtain ⟨S, h1, h2, h3, h4⟩ := (D.strand j).exists_fundamentalStrand hs
  exact ⟨Comod.alongStrand (slBalancing (D.strand j).q (D.strand j).r (D.strand j).det) D.ribbon.time
    (D.strandIncl_crossing j) (RibbonHopf.incl_time D.factor j.succ) (RibbonHopf.proj_incl D.factor j.succ) S h4, h1, h2, h3⟩

/-- The same, for the model of the datum: its transcription and its fibre functor. The object is the strand `D.Y j`. -/
theorem exists_fundamentalStrand_model [Nontrivial R] (hs : (D.strand j).Regular) :
    ∃ S : FundamentalStrand D.model.transcribe D.model.fibre (show D.model.base.C from D.Y j),
      S.degree = (D.strand j).k ∧ S.crossing = (D.strand j).antiScalar :=
  let ⟨S, h, _, h'⟩ := D.exists_fundamentalStrand j hs
  ⟨S, h, h'⟩

end UniverseDatum

/-- **Over a domain** the conditions hold if `q` is not a root of unity. -/
theorem StrandDatum.Generic.regular [IsDomain R] {s : StrandDatum R} (h : s.Generic) : s.Regular where
  chiral c hc := h.not_zero_divisor c (by rw [mul_comm]; exact hc)
  loop c hc := by
    refine (mul_eq_zero.1 hc).resolve_right fun h0 => h.not_root (2 * s.k) (by have := s.two_le; omega) ?_
    have h1 : ∑ j ∈ Finset.range s.k, (s.q : R) ^ (2 * j + 1) =
        (∑ j ∈ Finset.range s.k, ((s.q : R) ^ 2) ^ j) * s.q := by
      rw [Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ => by rw [pow_succ, pow_mul]
    rw [h1, s.q.mul_left_eq_zero] at h0
    have h2 := geom_sum_mul ((s.q : R) ^ 2) s.k
    rw [h0, zero_mul, ← pow_mul] at h2
    exact (sub_eq_zero.1 h2.symm)
  crossing _ c hc := by
    refine (mul_eq_zero.1 hc).resolve_left fun h0 => h.not_root (2 * (s.k + 1)) (by omega) ?_
    have hqq : (s.q : R) * ((s.q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv s.q
    have h1 : (s.r : R) = -s.q := by linear_combination (s.q : R) * h0 - (s.r : R) * hqq
    have h2 := s.det
    rw [h1] at h2
    have h3 : ((-(s.q : R)) ^ s.k * s.q) ^ 2 = 1 := by rw [h2, one_pow]
    rw [mul_pow, ← pow_mul, mul_comm s.k 2, pow_mul, neg_sq, ← pow_mul, ← pow_add] at h3
    exact h3

end QOU.QuantumUniverse
