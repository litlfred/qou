import HeckeTemperleyLieb.OcneanuTraceAnyRing
import HeckeTemperleyLieb.MarkovTraceQuotient
import MathlibExt.WeakBialgebraCounit

/-!
# When the Markov trace is the counit of a weak bialgebra

Let `T` be a Markov trace with parameter `z` on the Hecke algebras over a commutative ring `K`, with
quadratic relation `σ² = (q - q⁻¹) σ + 1`, and let `A_n` be the quotient of the Hecke algebra on
`n + 1` strands by the radical of `(x, y) ↦ T(xy)`. For `n ≥ 1`:

* `exists_isWeakBialgebra_iff`: the trace on `A_n` is the counit of a weak bialgebra structure on the
  algebra `A_n` if and only if `(z - q)(z + q⁻¹) = 0`;
* `tr_mul`: in that case the trace is multiplicative and `A_n` is spanned by `1`.

So for the parameter `z = q³/(q² + 1)`, where the product is minus a unit times `q⁴ + q² + 1`, no weak
Hopf algebra structure on the quotient has the Markov trace as its counit.

-- Ref: [bohm-nill-szlachanyi1999-weak-hopf] Weak Hopf algebras I, J. Algebra 221 (1999) 385-438
-- Ref: [jones1987] Hecke algebra representations of braid groups and link polynomials
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovQuotientWeakCounit

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset Hecke HeckeInclusion _root_.MathlibExt
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient

-- The scalar action on the quotient is the one of its algebra structure.
attribute [-instance] RingCon.instSMulQuotient

variable {K : Type*} [CommRing K] {q qi z : K}

section Values

variable (T : MarkovTraceFamily K q qi z) (hqi : q * qi = 1)
include hqi

/-- `T(σ) = z` and `T(σ²) = (q - q⁻¹) z + 1` for the last generator. -/
theorem tr_last (n : ℕ) : T.tr (n + 1) (σ K q qi (n + 1) (Fin.last n)) = z ∧
    T.tr (n + 1) (σ K q qi (n + 1) (Fin.last n) * σ K q qi (n + 1) (Fin.last n))
      = (q - qi) * z + 1 := by
  have h := T.tr_markov n 1
  rw [map_one, one_mul, T.tr_one, mul_one] at h
  refine ⟨h, ?_⟩
  rw [σ_quadratic_qou K q qi (n + 1) hqi, map_add, map_smul, h, T.tr_one, smul_eq_mul]

/-- On three or more strands: `T(s t s t) - T(t s · s t)`, with `s, t` the last two generators, is
`(z - q)(z + q⁻¹)`. -/
theorem tr_commutator (n : ℕ) :
    ∃ s t y : Hecke K q qi (n + 2),
      T.tr (n + 2) (s * t * y) - T.tr (n + 2) (t * s * y) = (z - q) * (z + qi) := by
  set s₀ := σ K q qi (n + 1) (Fin.last n) with hs₀
  set t := σ K q qi (n + 2) (Fin.last (n + 1)) with ht
  set s := heckeIncl K q qi (n + 1) s₀ with hs
  obtain ⟨v1, v2⟩ := tr_last T hqi n
  have hs2 : s * s = (q - qi) • s + 1 := by
    rw [hs, ← map_mul, σ_quadratic_qou K q qi (n + 1) hqi, map_add, map_smul, map_one]
  have ht2 : t * t = (q - qi) • t + 1 := σ_quadratic_qou K q qi (n + 2) hqi _
  have hb : s * t * s = t * s * t := by
    have h := σ_braid K q qi (n + 2) ⟨n, by omega⟩ (by simp)
    have e1 : s = σ K q qi (n + 2) ⟨n, by omega⟩ := by rw [hs, hs₀, heckeIncl_σ]; rfl
    rw [e1]; exact h
  have hst : T.tr (n + 2) (s * t) = z * z := by rw [hs, T.tr_markov, v1]
  have hs2t : T.tr (n + 2) (s * s * t) = z * ((q - qi) * z + 1) := by
    rw [hs, ← map_mul, T.tr_markov, v2]
  have hss : T.tr (n + 2) (s * s) = (q - qi) * z + 1 := by rw [hs, ← map_mul, T.tr_incl, v2]
  refine ⟨s, t, s * t, ?_⟩
  have a1 : T.tr (n + 2) (s * t * (s * t)) = z * ((q - qi) * ((q - qi) * z + 1) + z) := by
    have : s * t * (s * t) = s * (s * t * s) := by rw [hb]; noncomm_ring
    rw [this, T.tr_cyclic, show s * t * s * s = s * t * (s * s) by noncomm_ring, T.tr_cyclic, hs2]
    rw [add_mul, one_mul, smul_mul_assoc, map_add, map_smul, ← mul_assoc, hs2t, hst, smul_eq_mul]
    ring
  have a2 : T.tr (n + 2) (t * s * (s * t)) = ((q - qi) * z + 1) * ((q - qi) * z + 1) := by
    rw [T.tr_cyclic, show s * t * (t * s) = s * (t * t) * s by noncomm_ring, T.tr_cyclic,
      ← mul_assoc, ht2, mul_add, mul_one, mul_smul_comm, map_add, map_smul, hs2t, hss, smul_eq_mul]
    ring
  rw [a1, a2]
  linear_combination hqi

end Values

/-- The descended trace as a linear form. -/
def quotTraceLin (T : MarkovTraceFamily K q qi z) (n : ℕ) :
    TraceQuot (T.tr n) (T.tr_cyclic n) →ₗ[K] K where
  toFun := quotTrace (T.tr n) (T.tr_cyclic n)
  map_add' x y := by
    induction x using Quotient.inductionOn with | h a => ?_
    induction y using Quotient.inductionOn with | h b => ?_
    exact map_add (T.tr n) a b
  map_smul' c x := by
    induction x using Quotient.inductionOn with | h a => ?_
    show quotTrace (T.tr n) (T.tr_cyclic n) (c • quotMk (T.tr n) (T.tr_cyclic n) a) = _
    rw [← map_smul]
    exact map_smul (T.tr n) c a

theorem quotTraceLin_mk (T : MarkovTraceFamily K q qi z) (n : ℕ) (x : Hecke K q qi n) :
    quotTraceLin T n (x : TraceQuot (T.tr n) (T.tr_cyclic n)) = T.tr n x := rfl

/-- The descended pairing is non-degenerate on the right. -/
theorem quotTraceLin_nondeg (T : MarkovTraceFamily K q qi z) (n : ℕ)
    (w : TraceQuot (T.tr n) (T.tr_cyclic n)) (hw : ∀ x, quotTraceLin T n (x * w) = 0) : w = 0 := by
  induction w using Quotient.inductionOn with
  | h a =>
    refine (quot_eq_zero_iff (T.tr n) (T.tr_cyclic n) a).2 fun b => ?_
    rw [T.tr_cyclic]
    exact hw (b : TraceQuot (T.tr n) (T.tr_cyclic n))

/-- If the trace is the counit of a weak bialgebra, then `(z - q)(z + q⁻¹) = 0`. -/
theorem eq_zero_of_isWeakBialgebra (T : MarkovTraceFamily K q qi z) (hqi : q * qi = 1) (n : ℕ)
    {Δ} (h : IsWeakBialgebra Δ (quotTraceLin T (n + 1))) : (z - q) * (z + qi) = 0 := by
  have hnd := quotTraceLin_nondeg T (n + 1)
  rcases n with _ | n
  · obtain ⟨v1, v2⟩ := tr_last T hqi 0
    have key := h.gram_eq_zero hnd
      ((σ K q qi 1 (Fin.last 0) : Hecke K q qi 1) : TraceQuot (T.tr 1) (T.tr_cyclic 1)) ?_
    · have e : quotTraceLin T 1 1 = 1 := T.tr_one 1
      have e1 : quotTraceLin T 1 ((σ K q qi 1 (Fin.last 0) : Hecke K q qi 1) :
        TraceQuot (T.tr 1) (T.tr_cyclic 1)) = z := v1
      have e2 : quotTraceLin T 1 (((σ K q qi 1 (Fin.last 0) : Hecke K q qi 1) :
        TraceQuot (T.tr 1) (T.tr_cyclic 1)) * ((σ K q qi 1 (Fin.last 0) : Hecke K q qi 1) :
        TraceQuot (T.tr 1) (T.tr_cyclic 1))) = (q - qi) * z + 1 := v2
      rw [e, e1, e2] at key
      linear_combination key - hqi
    · intro a
      induction a using Quotient.inductionOn with | h a => ?_
      have ha : a ∈ Submodule.span K
          (Set.range (cosetFam (K := K) (q := q) (qi := qi) 1)) := by
        rw [span_cosetFam_eq_top]; trivial
      obtain ⟨α, β, rfl⟩ : ∃ α β : K, a = α • 1 + β • σ K q qi 1 (Fin.last 0) := by
        induction ha using Submodule.span_induction with
        | mem y hy =>
          obtain ⟨p, rfl⟩ := hy
          rw [cosetFam_succ, show cosetFam (K := K) (q := q) (qi := qi) 0 p.1 = 1 from rfl, map_one,
            one_mul]
          obtain ⟨_, j, hj⟩ := p
          rcases j with _ | _ | j
          · exact ⟨1, 0, by simp⟩
          · exact ⟨0, 1, by simp [descProd_succ]⟩
          · exact absurd hj (by simp)
        | zero => exact ⟨0, 0, by simp⟩
        | add x y _ _ hx hy =>
          obtain ⟨a, b, rfl⟩ := hx
          obtain ⟨c, d, rfl⟩ := hy
          exact ⟨a + c, b + d, by module⟩
        | smul c x _ hx =>
          obtain ⟨a, b, rfl⟩ := hx
          exact ⟨c * a, c * b, by module⟩
      refine ⟨α, β, ?_⟩
      show quotMk (T.tr 1) (T.tr_cyclic 1) (α • 1 + β • σ K q qi 1 (Fin.last 0)) = _
      rw [map_add, map_smul, map_smul, map_one]
      rfl
  · obtain ⟨s, t, y, e⟩ := tr_commutator T hqi n
    have hc := h.mul_comm hnd (s : TraceQuot (T.tr (n + 2)) (T.tr_cyclic (n + 2)))
      (t : TraceQuot (T.tr (n + 2)) (T.tr_cyclic (n + 2)))
    rw [← e]
    exact sub_eq_zero.2 (congrArg (fun x => quotTraceLin T (n + 2)
      (x * (y : TraceQuot (T.tr (n + 2)) (T.tr_cyclic (n + 2))))) hc)

/-- If `(z - q)(z + q⁻¹) = 0`, the Markov trace is multiplicative: it is the character `σᵢ ↦ z`. -/
theorem tr_mul (T : MarkovTraceFamily K q qi z)
    (hz : (z - q) * (z + qi) = 0) (n : ℕ) (x y : Hecke K q qi n) :
    T.tr n (x * y) = T.tr n x * T.tr n y := by
  let χ : (n : ℕ) → Hecke K q qi n →ₐ[K] K := fun n =>
    Hecke.lift K q qi n (fun _ => z)
      (fun _ => by rw [smul_eq_mul, smul_eq_mul]; linear_combination hz)
      (fun _ _ => rfl) (fun _ _ _ => rfl)
  have hσ : ∀ n i, χ n (σ K q qi n i) = z := fun n i => Hecke.lift_σ K q qi n _ _ _ _ i
  have hincl : ∀ n x, χ (n + 1) (heckeIncl K q qi n x) = χ n x := fun n x => by
    have : (χ (n + 1)).comp (heckeIncl K q qi n) = χ n := by
      refine Hecke.hom_ext K q qi n fun i => ?_
      rw [AlgHom.comp_apply, heckeIncl_σ, hσ, hσ]
    exact DFunLike.congr_fun this x
  let S : MarkovTraceFamily K q qi z :=
    { tr := fun n => (χ n).toLinearMap
      tr_one := fun n => map_one (χ n)
      tr_cyclic := fun n x y => by
        show χ n (x * y) = χ n (y * x)
        rw [map_mul, map_mul, mul_comm]
      tr_incl := hincl
      tr_markov := fun n x => by
        show χ (n + 1) _ = z * χ n x
        rw [map_mul, hincl, hσ, mul_comm] }
  rw [markovTrace_unique T S, markovTrace_unique T S, markovTrace_unique T S]
  exact map_mul (χ n) x y

/-- **The Markov trace on the quotient by its radical is the counit of a weak bialgebra exactly when
`(z - q)(z + q⁻¹) = 0`**, on two or more strands, over any commutative ring. -/
theorem exists_isWeakBialgebra_iff (T : MarkovTraceFamily K q qi z) (hqi : q * qi = 1) (n : ℕ) :
    (∃ Δ, IsWeakBialgebra Δ (quotTraceLin T (n + 1))) ↔ (z - q) * (z + qi) = 0 := by
  refine ⟨fun ⟨Δ, h⟩ => eq_zero_of_isWeakBialgebra T hqi n h, fun hz => ⟨_,
    isWeakBialgebra_of_multiplicative _ (T.tr_one _) (fun x y => ?_) (quotTraceLin_nondeg T _)⟩⟩
  induction x using Quotient.inductionOn with | h a => ?_
  induction y using Quotient.inductionOn with | h b => ?_
  exact tr_mul T hz _ a b

end QOU.SchurWeyl.MarkovQuotientWeakCounit
