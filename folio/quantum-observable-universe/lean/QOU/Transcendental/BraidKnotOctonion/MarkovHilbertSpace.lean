import BraidKnotOctonion.HeckeStarComplex
import QOU.Transcendental.MathlibExt.HilbertCompletion

/-!
# The Hilbert space of the Markov trace on the Hecke tower

`q` is a real number, `q ≠ 0`, and `H_∞(q)` is the union of the Hecke algebras `H_n(q)` over `ℂ`. The star of `H_∞(q)` is
conjugate-linear and anti-multiplicative and fixes the generators. The Markov trace with parameter `q³ / (q² + 1)` is positive for this
star. The null elements are the kernel of the maps to the Temperley–Lieb algebras. The completion of the quotient is a separable Hilbert
space on which `H_∞(q)` acts by bounded operators, and the kernel of this action is the ideal of null elements.

Archimedean step: T1 markov_hilbert_space_every_item — the completion of the quotient for the norm of the trace.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeStar

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeMarkovGns QOU.SchurWeyl.HeckeLimitTraceUnique
open QOU.SchurWeyl.TwoRow QOU.SchurWeyl.SemisimpleCriterion QOU.Mathlib
open QOU.PhotonInaudibleTL (toTL antisym)
open QOU.SchurWeyl.SeparatedRing (act)
open QOU.SchurWeyl.HeckeColimitFamilyTrace QOU.SchurWeyl.HeckeDirectedSystem
open ComplexConjugate

/-- The factor `q^{±1} / (q + q⁻¹)` of a letter. -/
noncomputable def letterWeight (q : ℝ) (i : Fin 2) : ℝ := (if i = 0 then q⁻¹ else q) / (q + q⁻¹)

theorem letterWeight_pos {q : ℝ} (hq : q ≠ 0) (i : Fin 2) : 0 < letterWeight q i := by
  have h : (0 : ℝ) < q ^ 2 := by positivity
  have h1 : letterWeight q i = (if i = 0 then 1 else q ^ 2) / (q ^ 2 + 1) := by
    unfold letterWeight; split_ifs <;> field_simp
  rw [h1]; split_ifs <;> positivity

set_option maxHeartbeats 1000000 in
/-- **The GNS completion of the Markov trace, every item.** `Q` is the real number `q` as a unit of `ℂ`. -/
theorem markov_hilbert_space_every_item (q : ℝ) (hq : q ≠ 0) (Q : ℂˣ) (hQ : (Q : ℂ) = q) :
    ∃ (s : Hlim Q → Hlim Q) (τ : Hlim Q →ₗ[ℂ] ℂ),
      -- THE STAR: the only conjugate-linear anti-multiplicative map that fixes the generators. It is an involution and respects the levels
      ((s 1 = 1 ∧ (∀ x y, s (x + y) = s x + s y) ∧ (∀ (r : ℂ) x, s (r • x) = conj r • s x) ∧ (∀ x y, s (x * y) = s y * s x) ∧
          ∀ n, s (gLim ℂ _ _ n) = gLim ℂ _ _ n) ∧
        (∀ s' : Hlim Q → Hlim Q, s' 1 = 1 → (∀ x y, s' (x + y) = s' x + s' y) → (∀ (r : ℂ) x, s' (r • x) = conj r • s' x) →
          (∀ x y, s' (x * y) = s' y * s' x) → (∀ n, s' (gLim ℂ _ _ n) = gLim ℂ _ _ n) →
          s' = s) ∧
        (∀ x, s (s x) = x) ∧ ∀ n, ∀ x ∈ H ℂ _ _ n, s x ∈ H ℂ _ _ n) ∧
      -- THE TRACE: the only normalised trace with `τ(x σₙ) = q³/(q² + 1) τ(x)` for `x` in `H_n(q)`
      (IsLimitTrace ((q : ℂ) ^ 3 / ((q : ℂ) ^ 2 + 1)) τ ∧ ∀ τ', IsLimitTrace ((q : ℂ) ^ 3 / ((q : ℂ) ^ 2 + 1)) τ' → τ' = τ) ∧
      -- without this condition it is not the only one: `σₙ ↦ q` is a character with `ε(x* x) = |ε(x)|²`
      (∃ ε : Hlim Q →ₐ[ℂ] ℂ, (∀ n, ε (gLim ℂ _ _ n) = q) ∧ (∀ x, ε (s x) = conj (ε x)) ∧ (∀ x, ε (s x * x) = Complex.normSq (ε x)) ∧
        ε.toLinearMap ≠ τ) ∧
      -- POSITIVITY
      ((∀ x, τ (s x) = conj (τ x)) ∧ (∀ x, ∃ r : ℝ, 0 ≤ r ∧ τ (s x * x) = r) ∧
        -- the formula for it: `act` is Jimbo's action of `H_n(q)` on the functions on the words in two letters, and the weight of a word is
        -- the product of the positive factors `q^{±1} / (q + q⁻¹)` of its letters
        (∀ i : Fin 2, 0 < letterWeight q i) ∧
        ∀ n (x : Hn Q n), τ (ofLimₐ ℂ _ _ n x) = ∑ a, ((∏ k, letterWeight q (a k) : ℝ) : ℂ) * act 2 n Q x (Pi.single a 1) a ∧
          τ (s (ofLimₐ ℂ _ _ n x) * ofLimₐ ℂ _ _ n x) =
            ((∑ a, (∏ k, letterWeight q (a k)) * ∑ b, Complex.normSq (act 2 n Q x (Pi.single a 1) b) : ℝ) : ℂ)) ∧
      -- THE WEIGHTS, for `q² ≠ 1`: the trace is a sum over the shapes with at most two rows, with positive weights
      (q ^ 2 ≠ 1 → ∀ m : ℕ, ∃ h : SeparatedUpTo Q (m + 1), ∃ w : Nat.Partition (m + 1) → ℝ,
        (∀ x : Hn Q m, τ (ofLimₐ ℂ _ _ m x) = ∑ lam, (w lam : ℂ) * character h lam x) ∧
        (∀ lam, (w lam : ℂ) * ((q : ℂ) + (q : ℂ)⁻¹) ^ (m + 1) = weight Q lam) ∧
        (∀ lam, (partitionShape lam).colLen 0 ≤ 2 → 0 < w lam) ∧ ∀ lam, 2 < (partitionShape lam).colLen 0 → w lam = 0) ∧
      -- THE NULL ELEMENTS are the elements that act as zero, and the kernels of the surjections `H_n(q) → TL_n(q + q⁻¹)`
      ((∀ n (x : Hn Q n), τ (s (ofLimₐ ℂ _ _ n x) * ofLimₐ ℂ _ _ n x) = 0 ↔ toTL n Q.mul_inv x = 0) ∧
        (∀ n (x : Hn Q n), τ (s (ofLimₐ ℂ _ _ n x) * ofLimₐ ℂ _ _ n x) = 0 ↔ act 2 n Q x = 0) ∧
        (∀ n, Function.Surjective (toTL (R := ℂ) n Q.mul_inv)) ∧
        -- the element `∑_w (-q)^{-ℓ(w)} T_w` of `H_3(q)` is null, and the character `σᵢ ↦ -q⁻¹` is not zero on it
        (let g := fun i => Hecke.σ ℂ (Q : ℂ) ((Q⁻¹ : ℂˣ) : ℂ) 2 i
          let x : Hn Q 2 := 1 - (q : ℂ)⁻¹ • g 0 - (q : ℂ)⁻¹ • g 1 + (q : ℂ)⁻¹ ^ 2 • (g 0 * g 1) + (q : ℂ)⁻¹ ^ 2 • (g 1 * g 0) -
            (q : ℂ)⁻¹ ^ 3 • (g 0 * g 1 * g 0)
          τ (s (ofLimₐ ℂ _ _ 2 x) * ofLimₐ ℂ _ _ 2 x) = 0 ∧ ofLimₐ ℂ _ _ 2 x ≠ 0 ∧
            ∃ χ : Hn Q 2 →ₐ[ℂ] ℂ, (∀ i, χ (g i) = -(q : ℂ)⁻¹) ∧
              χ x = ((1 + 2 * q⁻¹ ^ 2 + 2 * q⁻¹ ^ 4 + q⁻¹ ^ 6 : ℝ) : ℂ) ∧ 0 < 1 + 2 * q⁻¹ ^ 2 + 2 * q⁻¹ ^ 4 + q⁻¹ ^ 6)) ∧
      -- THE HILBERT SPACE
      ∃ (E : Type) (_ : NormedAddCommGroup E) (_ : InnerProductSpace ℂ E) (_ : CompleteSpace E) (Λ : Hlim Q →ₗ[ℂ] E)
        (π : Hlim Q →ₐ[ℂ] (E →L[ℂ] E)),
        TopologicalSpace.SeparableSpace E ∧ DenseRange Λ ∧ (∀ x y, inner ℂ (Λ x) (Λ y) = τ (s x * y)) ∧
        (∀ x, Λ x = 0 ↔ τ (s x * x) = 0) ∧
        -- left multiplication extends to bounded operators, the star goes to the adjoint, and the kernel is the ideal of null elements
        (∀ a x, π a (Λ x) = Λ (a * x)) ∧ (∀ a, π (s a) = ContinuousLinearMap.adjoint (π a)) ∧ ∀ a, π a = 0 ↔ τ (s a * a) = 0 := by
  have hpos : (0 : ℝ) < q ^ 2 + 1 := by positivity
  have hq1 : ((q : ℂ) ^ 2 + 1) ≠ 0 := by exact_mod_cast hpos.ne'
  have hq0 : (q : ℂ) ≠ 0 := by exact_mod_cast hq
  let q' : ℝˣ := Units.mk0 q hq
  have hur : q + q⁻¹ ≠ 0 := fun h => hpos.ne' (by field_simp at h; linarith)
  let u : ℝˣ := Units.mk0 (q + q⁻¹) hur
  let U : ℂˣ := Units.mk0 ((q + q⁻¹ : ℝ) : ℂ) (by exact_mod_cast hur)
  have h2 : (U : ℂ) = (u : ℝ) := rfl
  have hu : (u : ℝ) = (q' : ℝ) + ((q'⁻¹ : ℝˣ) : ℝ) := rfl
  have h1 : (Q : ℂ) = (q' : ℝ) := hQ
  have hU : (U : ℂ) = (Q : ℂ) + ((Q⁻¹ : ℂˣ) : ℂ) := by
    rw [Units.val_inv_eq_inv_val, hQ]; exact (Complex.ofReal_add _ _).trans (by rw [Complex.ofReal_inv])
  have hc : starRingEnd ℂ Q = Q := by rw [hQ]; exact Complex.conj_ofReal q
  have hQi : ((Q⁻¹ : ℂˣ) : ℂ) = (q : ℂ)⁻¹ := by rw [Units.val_inv_eq_inv_val, hQ]
  let s : Hlim Q → Hlim Q := fun x => (starLim (starRingEnd ℂ) Q hc x).unop
  let τ : Hlim Q →ₗ[ℂ] ℂ := markovLim Q U hU
  have s1 : s 1 = 1 := by change (starLim _ Q hc 1).unop = 1; rw [map_one]; rfl
  have sadd : ∀ x y, s (x + y) = s x + s y := fun x y => by change (starLim _ Q hc _).unop = _; rw [map_add]; rfl
  have smul : ∀ x y, s (x * y) = s y * s x := fun x y => by change (starLim _ Q hc _).unop = _; rw [map_mul]; rfl
  have ssm : ∀ (r : ℂ) x, s (r • x) = conj r • s x := fun r x => by
    rw [Algebra.smul_def, smul]
    change s x * (starLim _ Q hc _).unop = _
    rw [starLim_scalar, MulOpposite.unop_op, ← Algebra.commutes, ← Algebra.smul_def]
  have sg : ∀ n, s (gLim ℂ _ _ n) = gLim ℂ _ _ n := fun n => by change (starLim _ Q hc _).unop = _; rw [starLim_gLim]; rfl
  have ss : ∀ x, s (s x) = x := starLim_starLim (starRingEnd ℂ) Q hc Complex.conj_conj
  have herm : ∀ x, τ (s x) = conj (τ x) := markovLim_star (starRingEnd ℂ) Q hc U hU
  have pos : ∀ x, ∃ r : ℝ, 0 ≤ r ∧ τ (s x * x) = r := exists_nonneg Q U q' u h1 h2 hc hU hu
  have null : ∀ n (x : Hn Q n), τ (s (ofLimₐ ℂ _ _ n x) * ofLimₐ ℂ _ _ n x) = 0 ↔ toTL n Q.mul_inv x = 0 :=
    null_iff_toTL Q U q' u h1 h2 hc hU hu
  have kap : ∀ (n : ℕ) (a : Fin n → Fin 2), kappa q' u a = ∏ k, letterWeight q (a k) := fun n a =>
    Finset.prod_congr rfl fun k _ => by
      unfold letterWeight QOU.SchurWeyl.QuantumGLRing.kSl2
      rw [Units.val_inv_eq_inv_val, Units.val_inv_eq_inv_val, div_eq_inv_mul]; rfl
  have hz : ((U⁻¹ : ℂˣ) : ℂ) * (Q : ℂ) ^ 2 = (q : ℂ) ^ 3 / ((q : ℂ) ^ 2 + 1) := by
    rw [Units.val_inv_eq_inv_val, hU, hQi, hQ]
    field_simp
  have tr : IsLimitTrace ((q : ℂ) ^ 3 / ((q : ℂ) ^ 2 + 1)) τ := by
    rw [← hz]; exact ⟨trFam_one _, trFam_cyclic _, trFam_markov _⟩
  have root : (q : ℂ) * q = ((Q : ℂ) - ((Q⁻¹ : ℂˣ) : ℂ)) * q + 1 := by rw [hQ, hQi]; field_simp; ring
  have root' : (-((Q⁻¹ : ℂˣ) : ℂ)) * (-((Q⁻¹ : ℂˣ) : ℂ)) = ((Q : ℂ) - ((Q⁻¹ : ℂˣ) : ℂ)) * (-((Q⁻¹ : ℂˣ) : ℂ)) + 1 := by
    linear_combination Q.mul_inv
  have es : ∀ x, charLim Q (q : ℂ) root (s x) = conj (charLim Q (q : ℂ) root x) :=
    charLim_star (starRingEnd ℂ) Q hc (q : ℂ) root (Complex.conj_ofReal q)
  refine ⟨s, τ,
    ⟨⟨s1, sadd, ssm, smul, sg⟩, fun s' a1 a2 a3 a4 a5 => funext (starLim_unique (starRingEnd ℂ) Q hc s' a1 a2 a3 a4 a5), ss, ?_⟩,
    ⟨tr, fun τ' h => limitTrace_unique h tr⟩,
    ⟨charLim Q q root, charLim_gLim Q _ root, es, fun x => ?_, fun h => ?_⟩, ⟨herm, pos, letterWeight_pos hq, fun n x => ⟨?_, ?_⟩⟩,
    fun hq2 m => ?_, ⟨null, null_iff_act Q U q' u h1 h2 hc hU hu, fun n => QOU.PhotonInaudibleTL.toTL_surjective n Q.mul_inv, ?_⟩, ?_⟩
  · rintro n _ ⟨x, rfl⟩
    change (starLim _ Q hc (ofLimₐ ℂ _ _ n x)).unop ∈ _
    rw [starLim_ofLim]; exact ⟨_, rfl⟩
  · rw [map_mul, es]; exact (Complex.normSq_eq_conj_mul_self).symm
  · have h' := LinearMap.congr_fun h (1 * gLim ℂ _ _ 0)
    rw [tr.markov 0 1 (Subalgebra.one_mem _), tr.one, one_mul] at h'
    have h3 : (q : ℂ) = (q : ℂ) ^ 3 / ((q : ℂ) ^ 2 + 1) * 1 := (charLim_gLim Q _ root 0).symm.trans h'
    rw [mul_one, eq_div_iff hq1] at h3
    exact hq0 (by linear_combination h3)
  · rw [show τ (ofLimₐ ℂ _ _ n x) = (markovFamily Q U hU).tr n x from markovLim_ofLim Q U hU n x, markovFamily_apply]
    exact Finset.sum_congr rfl fun a _ => by rw [kappa_ofReal Q U q' u h1 h2, kap]
  · refine (star_mul_self Q U q' u h1 h2 hc hU n x).trans ?_
    simp only [kap]
  · have hs := separated Q q' h1 hq2 (m + 1)
    have key : ∀ lam : Nat.Partition (m + 1), ∃ r : ℝ, ((U⁻¹ : ℂˣ) : ℂ) ^ (m + 1) * weight Q lam = r ∧
        ((partitionShape lam).colLen 0 ≤ 2 → 0 < r) ∧ (2 < (partitionShape lam).colLen 0 → r = 0) := fun lam => by
      by_cases hl : (partitionShape lam).colLen 0 ≤ 2
      · obtain ⟨r, r0, hr⟩ := weight_pos Q U q' u h1 h2 hu lam hl
        exact ⟨r, hr, fun _ => r0, fun h => absurd hl (not_le.2 h)⟩
      · exact ⟨0, by rw [weight_eq_zero (not_le.1 hl), mul_zero]; rfl, fun h => absurd h hl, fun _ => rfl⟩
    choose w w1 w2 w3 using key
    refine ⟨hs, w, fun x => ?_, fun lam => ?_, w2, w3⟩
    · rw [show τ (ofLimₐ ℂ _ _ m x) = ((U⁻¹ : ℂˣ) : ℂ) ^ (m + 1) * qtr Q m x from markovLim_ofLim Q U hU m x,
        qtr_eq_sum hs (hU ▸ U.isUnit), Finset.mul_sum]
      exact Finset.sum_congr rfl fun lam _ => by rw [← w1, mul_assoc]
    · rw [← w1, ← hQi, ← hQ, ← hU, mul_right_comm, ← mul_pow, Units.inv_mul, one_pow, one_mul]
  · have ex : ∀ a b : Hn Q 2, 1 - (q : ℂ)⁻¹ • a - (q : ℂ)⁻¹ • b + (q : ℂ)⁻¹ ^ 2 • (a * b) + (q : ℂ)⁻¹ ^ 2 • (b * a) -
        (q : ℂ)⁻¹ ^ 3 • (a * b * a) = antisym ((Q⁻¹ : ℂˣ) : ℂ) a b := fun a b => by
      simp only [antisym, hQi, smul_add]; abel
    have h4 : (0 : ℝ) < 1 + 2 * q⁻¹ ^ 2 + 2 * q⁻¹ ^ 4 + q⁻¹ ^ 6 := by positivity
    have h3 := charN_anti Q _ root' rfl
    intro g x
    have hx : x = anti Q := ex _ _
    rw [hx]
    refine ⟨(null 2 _).2 (toTL_anti Q), fun h => ?_, charN Q _ root' 2, fun i => ?_, ?_, h4⟩
    · rw [← charLim_ofLim Q _ root' 2, h, map_zero, hQi] at h3
      exact h4.ne (by exact_mod_cast h3)
    · rw [charN_σ, hQi]
    · rw [h3, hQi]; push_cast; rfl
  · letI : StarRing (Hlim Q) := { star := s, star_involutive := ss, star_mul := smul, star_add := sadd }
    haveI : StarModule ℂ (Hlim Q) := ⟨ssm⟩
    obtain ⟨E, i1, i2, i3, Λ, π, a1, a2, a3, a4, a5, a6⟩ := MathlibExt.HilbertCompletion.exists_hilbert_completion τ herm
      (fun x => by obtain ⟨r, r0, hr⟩ := pos x; exact (congrArg Complex.re hr).symm ▸ r0) _ (adjoin_gLim (R := ℂ) Q) (by
        rintro _ ⟨n, rfl⟩
        have e1 : (Q : ℂ) - ((Q⁻¹ : ℂˣ) : ℂ) = ((q - q⁻¹ : ℝ) : ℂ) := by rw [hQi, hQ]; push_cast; rfl
        have e2 : (Q : ℂ) * ((Q⁻¹ : ℂˣ) : ℂ) = ((1 : ℝ) : ℂ) := by rw [Units.mul_inv, Complex.ofReal_one]
        exact ⟨sg n, q - q⁻¹, 1, (gLim_quadratic ℂ _ _ n).trans (congrArg₂ (fun r r' : ℂ => r • gLim ℂ _ _ n + r' • 1) e1 e2)⟩)
    refine ⟨E, i1, i2, i3, Λ, π.toAlgHom, a6 ⟨Set.range fun p : Σ n, Equiv.Perm (Fin (n + 1)) =>
      ofLimₐ ℂ _ _ p.1 (HeckeCoset.stdBasisAny (Q : ℂ) ((Q⁻¹ : ℂˣ) : ℂ) p.1 p.2), Set.countable_range _, top_le_iff.1 fun x _ => ?_⟩,
      a1, a2, a3, a4, fun a => map_star π a, fun a => (a5 a).trans ⟨fun h => ?_, fun h x => ?_⟩⟩
    · induction x using DirectLimit.induction with
      | _ n x =>
        change ofLimₐ ℂ _ _ n x ∈ _
        rw [← (HeckeCoset.stdBasisAny (Q : ℂ) ((Q⁻¹ : ℂˣ) : ℂ) n).sum_repr x, map_sum]
        refine Submodule.sum_mem _ fun w _ => ?_
        rw [map_smul]
        exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨n, w⟩, rfl⟩)
    · have h' := h 1
      rwa [mul_one] at h'
    · induction a, x using DirectLimit.induction₂ (f := QOU.SchurWeyl.HeckeColimit.heckeF ℂ (Q : ℂ) ((Q⁻¹ : ℂˣ) : ℂ)) with
      | _ n a x =>
        have h' := (null n a).1 h
        change τ (s (ofLimₐ ℂ _ _ n a * ofLimₐ ℂ _ _ n x) * (ofLimₐ ℂ _ _ n a * ofLimₐ ℂ _ _ n x)) = 0
        rw [← map_mul (ofLimₐ ℂ _ _ n) a x]
        exact (null n _).2 (by rw [map_mul, h', zero_mul])

end QOU.SchurWeyl.HeckeStar
