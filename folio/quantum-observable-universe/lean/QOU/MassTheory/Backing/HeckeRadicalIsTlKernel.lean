import BraidKnotOctonion.MarkovRadicalTL
import BraidKnotOctonion.TLKernelEquality

/-!
# The Hecke trace radical is the Temperley–Lieb kernel, after the twist `θ`

Backs `thm:hecke-radical-is-tl-kernel`, over a commutative ring `R` in which `q` is a unit,
`z (q + q⁻¹) = q²` (so `[2]` is a unit and `z = q³/(q²+1)`), and `[k] = 1 + q² + ⋯ + q^{2(k-1)}` is not a
zero divisor for `3 ≤ k ≤ n + 2`.  `H_n(q)` has `n` generators.  `rad` is the radical of the Markov
trace with parameter `z`; `π = skeinToTLOf` is the skein quotient `H_n(q) → TL_{n+1}(q + q⁻¹)`,
`π(σ_i) = e_i - q⁻¹`, i.e. `π(qσ_i + 1) = q e_i`; `θ` is the involution `σ_i ↦ (q - q⁻¹) - σ_i`.

1. `ker π = θ(rad)`, as `y ∈ ker π ↔ θ y ∈ rad` (`θ` is an involution);
2. `H_n(q)/rad ≃ₐ TL_{n+1}(q + q⁻¹)`, sending the class of `σ_i` to `q - e_i`;
3. at `n = 2`, `ker π ⊄ rad` if `R ≠ 0`.

The radical is computed in `MarkovRadical.rad_iff_toTL`; `π ∘ θ` is the map `σ_i ↦ q - e_i`
(`skeinToTLOf_theta`).

-- Ref: [leitner2026] quantum-observable-universe/mass-endomorphism/hecke-radical-is-tl-kernel.md
-/

namespace QOU.MassTheory.Backing.HeckeRadicalIsTlKernel

open QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.MarkovRadical
open QOU.MathlibExt.TemperleyLieb QOU.PhotonInaudibleTL
open QOU.IwahoriHecke.TLKernelEquality
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient
open scoped nonZeroDivisors

variable {R : Type*} [CommRing R]

/-- `π ∘ θ` is `σ_i ↦ q - e_i`. -/
theorem skeinToTLOf_theta {q qi : R} (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    skeinToTLOf hqi n (thetaOf hqi n x) = toTL n hqi x := by
  have h : (skeinToTLOf hqi n).comp (thetaOf hqi n) = toTL n hqi := by
    apply Hecke.hom_ext
    intro i
    rw [AlgHom.comp_apply, skeinToTLOf_theta_σ, toTL_σ, Algebra.algebraMap_eq_smul_one]
  exact AlgHom.congr_fun h x

/-- The character `e_i ↦ 0` of the Temperley–Lieb algebra. -/
noncomputable def counit (δ : R) (n : ℕ) : TLFin R δ n →ₐ[R] R :=
  lift R δ adjFin (fun _ => 0) (fun _ => by simp) (fun _ _ _ => by simp) (fun _ _ _ => by simp)

theorem counit_toTL_σ {q qi : R} (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    counit (q + qi) n (toTL n hqi (Hecke.σ R q qi n i)) = q := by
  have h : counit (q + qi) n (e R (q + qi) adjFin i) = 0 := lift_e _ _ _ _ _ _ _ _
  rw [toTL_σ, map_sub, map_smul, map_one, h, sub_zero, smul_eq_mul, mul_one]

/-- `e_i ↦ 0` sends the image of the relator to `[2]·[3]`. -/
theorem counit_relator {q qi : R} (hqi : q * qi = 1) :
    counit (q + qi) 2 (toTL 2 hqi (skeinRelatorOf q qi))
      = (q ^ 2 + 1) * ∑ i ∈ Finset.range 3, (q ^ 2) ^ i := by
  simp only [skeinRelatorOf, map_sub, map_mul, map_add, map_smul, map_one, AlgHom.commutes,
    counit_toTL_σ, smul_eq_mul, Algebra.algebraMap_self, RingHom.id_apply, Finset.sum_range_succ,
    Finset.sum_range_zero]
  ring

/-- **Theorem (`thm:hecke-radical-is-tl-kernel`).**  `T` is the Markov trace with parameter `z`,
`z (q + q⁻¹) = q²`, and `δ = q + q⁻¹`.  Then: `π(σ_i) = e_i - q⁻¹`; `y ∈ ker π ↔ θ y ∈ rad` and
`θ ∘ θ = id` (so `ker π = θ(rad)`); an algebra isomorphism `H_n(q)/rad ≃ₐ TL_{n+1}(δ)` sends
`σ_i + rad ↦ q - e_i`, where the quotient map kills exactly `rad`; and at `n = 2`, over a non-zero
ring, some element of `ker π` is not in `rad`. -/
theorem hecke_radical_is_tl_kernel {q : Rˣ} {z : R}
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) (n : ℕ)
    (h : ∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰) :
    (∀ i : Fin n, skeinToTLOf q.mul_inv n (Hecke.σ R _ _ n i)
        = e R _ adjFin i - algebraMap R _ ((q⁻¹ : Rˣ) : R))
    ∧ (∀ y : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n, y ∈ tlKernelPulledOf q.mul_inv n
        ↔ thetaOf q.mul_inv n y ∈ traceRadical (⇑(T.tr n)))
    ∧ (∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n, thetaOf q.mul_inv n (thetaOf q.mul_inv n x) = x)
    ∧ (∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n,
        quotMk (T.tr n) (T.tr_cyclic n) x = 0 ↔ x ∈ traceRadical (⇑(T.tr n)))
    ∧ (∃ Φ : TraceQuot (T.tr n) (T.tr_cyclic n) ≃ₐ[R] TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n,
        ∀ i : Fin n, Φ (quotMk (T.tr n) (T.tr_cyclic n) (Hecke.σ R _ _ n i))
          = algebraMap R _ (q : R) - e R _ adjFin i)
    ∧ (n = 2 → Nontrivial R → ∃ x ∈ tlKernelPulledOf q.mul_inv 2, x ∉ traceRadical (⇑(T.tr 2))) := by
  have hrad : ∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n,
      x ∈ traceRadical (⇑(T.tr n)) ↔ toTL n q.mul_inv x = 0 := fun x => rad_iff_toTL h hz T x
  have hker : ∀ x, quotMk (T.tr n) (T.tr_cyclic n) x = 0 ↔ x ∈ traceRadical (⇑(T.tr n)) :=
    quot_eq_zero_iff (T.tr n) (T.tr_cyclic n)
  have hqs : Function.Surjective (quotMk (T.tr n) (T.tr_cyclic n)) := by
    rintro ⟨x⟩; exact ⟨x, rfl⟩
  refine ⟨skeinToTLOf_σ q.mul_inv n, fun y => ?_, thetaOf_theta q.mul_inv n, hker, ?_, ?_⟩
  · rw [hrad, ← skeinToTLOf_theta, thetaOf_theta, tlKernelPulledOf, TwoSidedIdeal.mem_ker]
    rfl
  · have hle : RingHom.ker (quotMk (T.tr n) (T.tr_cyclic n)) = RingHom.ker (toTL n q.mul_inv) := by
      ext x
      rw [RingHom.mem_ker, RingHom.mem_ker, hker, hrad]
    let A := (Ideal.quotientKerAlgEquivOfSurjective hqs).symm.trans
      ((Ideal.quotientEquivAlgOfEq R hle).trans
        (Ideal.quotientKerAlgEquivOfSurjective (toTL_surjective n q.mul_inv)))
    have hA : ∀ x, A (quotMk (T.tr n) (T.tr_cyclic n) x) = toTL n q.mul_inv x := fun x => by
      have e1 : (Ideal.quotientKerAlgEquivOfSurjective hqs).symm (quotMk (T.tr n) (T.tr_cyclic n) x)
          = Ideal.Quotient.mk _ x := by
        rw [AlgEquiv.symm_apply_eq]; rfl
      show (Ideal.quotientKerAlgEquivOfSurjective (toTL_surjective n q.mul_inv))
        (Ideal.quotientEquivAlgOfEq R hle ((Ideal.quotientKerAlgEquivOfSurjective hqs).symm _)) = _
      rw [e1]; rfl
    exact ⟨A, fun i => by rw [hA, toTL_σ, Algebra.algebraMap_eq_smul_one]⟩
  · rintro rfl _
    refine ⟨skeinRelatorOf _ _, skeinRelatorOf_mem q.mul_inv, fun hx => ?_⟩
    have e := counit_relator (R := R) q.mul_inv
    rw [(hrad _).1 hx, map_zero] at e
    have h3 := h 3 le_rfl (by norm_num)
    have h2 := (param_eq q.mul_inv hz).1
    exact zero_notMem_nonZeroDivisors (e ▸ mul_mem h2.mem_nonZeroDivisors h3)

end QOU.MassTheory.Backing.HeckeRadicalIsTlKernel
