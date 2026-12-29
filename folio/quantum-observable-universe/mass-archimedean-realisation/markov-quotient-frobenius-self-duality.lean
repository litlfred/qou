import QOU.MassTheory.Backing.HeckeRadicalIsTlKernel

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Markov quotient `H/rad ≅ TL_{n+1}` is a Frobenius algebra, self-dual through `τ`

`prop:markov-quotient-frobenius-self-duality`.  `R` is a commutative ring, `q` a unit,
`z (q + q⁻¹) = q²` (so `[2]` is a unit and `z = q³/(q²+1)`), `[k] = 1 + q² + ⋯ + q^{2(k-1)}`, and
`τ` is the Markov trace with parameter `z` on the Hecke algebra with `n` generators.

1. If `[2], …, [n+1]` are units and `[n+2]` is not a zero divisor, `a` is in the radical exactly
   when it acts as `0` on every block with at most two rows (`MarkovRadical.rad_iff_of_units`).
2. If `[3], …, [n+2]` are not zero divisors, `H/rad ≃ₐ[R] TL_{n+1}(q + q⁻¹)`
   (`HeckeRadicalIsTlKernel.hecke_radical_is_tl_kernel`).
3. The trace descends to `TL_{n+1}` over every such `R`, and is symmetric; under the hypothesis of
   item 2 the descended form is non-degenerate (`exists_tlTrace`, `tlTrace_nondegenerate`).
4. If `[2], …, [n+2]` are units, `a ↦ τ(a · −)` is a bijection of `TL_{n+1}` onto its `R`-linear dual
   (`tlTrace_perfect`).

Proof of 4.  A functional `f` on `TL_{n+1}` pulls back to `H`, where it is `y ↦ s(a y)` for the
symmetrising trace `s`.  As `f` vanishes on the kernel, `a` acts as `0` on the blocks with three or
more rows.  On the other blocks the Jucys–Murphy product `P` acts by an invertible diagonal operator,
so `a = P b`, and `s(P b y) = τ(b y)`.

-- Ref: [leitner2026] mass-endomorphism/hecke-radical-is-tl-kernel.md
-/

namespace QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality

open QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.HeckeSeparable
open QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.UniformSplitting
open QOU.SchurWeyl.MarkovTraceJucysMurphy QOU.SchurWeyl.MarkovRadical
open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral
open QOU.MathlibExt.TemperleyLieb QOU.PhotonInaudibleTL
open QOU.QBeta.TemperleyLiebTower QOU.QBeta.MarkovTraceQuotient
open QOU.SchurWeyl.TraceQuotGeneric (TwoRowIdx)
open scoped nonZeroDivisors

section Descent

variable {R : Type*} [CommRing R] {q qi z : R}

/-- **The Markov trace descends to `TL_{n+1}(q + q⁻¹)`** along `σ_i ↦ q - e_i`, as a symmetric
`R`-linear functional, over every commutative ring with `z (q + q⁻¹) = q²`. -/
theorem exists_tlTrace (hqi : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (T : MarkovTraceFamily R q qi z) (n : ℕ) :
    ∃ t : TLFin R (q + qi) n →ₗ[R] R, (∀ x, t (toTL n hqi x) = T.tr n x)
      ∧ ∀ x y, t (x * y) = t (y * x) := by
  have hs := toTL_surjective n hqi
  haveI := Module.Free.of_basis (HeckeTemperleyLieb.TLRect.normalBasis (q + qi) n)
  obtain ⟨s, hs'⟩ := Module.projective_lifting_property (toTL n hqi).toLinearMap LinearMap.id hs
  have ht : ∀ x, (T.tr n ∘ₗ s) (toTL n hqi x) = T.tr n x := fun x => by
    have h0 : toTL n hqi (s (toTL n hqi x) - x) = 0 := by
      rw [map_sub, sub_eq_zero]; exact LinearMap.congr_fun hs' _
    have h1 := tr_eq_zero_of_toTL hqi hz T n h0 1
    rwa [mul_one, map_sub, sub_eq_zero] at h1
  refine ⟨T.tr n ∘ₗ s, ht, fun x y => ?_⟩
  obtain ⟨x, rfl⟩ := hs x
  obtain ⟨y, rfl⟩ := hs y
  rw [← map_mul, ← map_mul, ht, ht, T.tr_cyclic]

end Descent

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {z : R}

/-- **The descended form is non-degenerate** when `[3], …, [n+2]` are not zero divisors. -/
theorem tlTrace_nondegenerate
    (h : ∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰)
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z)
    {t : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n →ₗ[R] R}
    (ht : ∀ x, t (toTL n q.mul_inv x) = T.tr n x) {a : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n}
    (ha : ∀ b, t (a * b) = 0) : a = 0 := by
  obtain ⟨x, rfl⟩ := toTL_surjective n q.mul_inv a
  exact (rad_iff_toTL h hz T x).1 fun b => by rw [← ht, map_mul, ha]

/-- On a block with at most two rows the Jucys–Murphy product has a right inverse, when
`[2], …, [n+2]` are units. -/
theorem exists_rep_jmFactor_inv (h : QIntUnits q (n + 2))
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2) {μ : YoungDiagram}
    (hN : μ.cells.card = n + 1) (h2 : μ.rowLen 2 = 0) :
    ∃ D : Module.End R (SeminormalGeneral.SYT μ (n + 1) → R),
      rep (fun k h1 hk => h k h1 (hk.trans (Nat.le_succ _))) μ
        (jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n) * D = 1 := by
  have hu : ∀ T : SeminormalGeneral.SYT μ (n + 1),
      IsUnit (∏ k : Fin (n + 1), (1 + z * ((q : R) * qz q (cont (T.1 k).1)))) := fun T => by
    refine IsUnit.prod_univ_iff.2 fun k => ?_
    have hc := cont_mem_range hN h2 (T.1 k)
    obtain ⟨j, hj⟩ : ∃ j : ℕ, cont (T.1 k).1 + 2 = j := ⟨(cont (T.1 k).1 + 2).toNat, by omega⟩
    have hb : IsUnit (qz q (cont (T.1 k).1 + 2)) := by
      rw [hj, qz_natCast]
      exact h j (by omega) (by omega)
    have hm := (q⁻¹).isUnit.mul hb
    rw [← q_add_mul_factor hz] at hm
    exact isUnit_of_mul_isUnit_right hm
  refine ⟨LinearMap.pi fun T => Ring.inverse
    (∏ k : Fin (n + 1), (1 + z * ((q : R) * qz q (cont (T.1 k).1)))) • LinearMap.proj T,
    LinearMap.ext fun f => funext fun T => ?_⟩
  rw [Module.End.mul_apply, rep_jmFactor, LinearMap.pi_apply, LinearMap.smul_apply,
    LinearMap.proj_apply, smul_eq_mul, ← mul_assoc, Ring.mul_inverse_cancel _ (hu T), one_mul,
    Module.End.one_apply]

/-- **The descended form is perfect** when `[2], …, [n+2]` are units: every functional on
`TL_{n+1}(q + q⁻¹)` is `t(a · −)` for some `a`. -/
theorem tlTrace_perfect (h : QIntUnits q (n + 2))
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z)
    {t : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n →ₗ[R] R}
    (ht : ∀ x, t (toTL n q.mul_inv x) = T.tr n x)
    (f : Module.Dual R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n)) :
    ∃ a, ∀ y, f y = t (a * y) := by
  have h' : QIntUnits q (n + 1) := fun k h1 hk => h k h1 (hk.trans (Nat.le_succ _))
  have htop := (h (n + 2) (by omega) le_rfl).mem_nonZeroDivisors
  set Φ := toTL (q := (q : R)) (qi := ((q⁻¹ : Rˣ) : R)) n q.mul_inv with hΦ
  set P := jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n with hP
  obtain ⟨a, ha⟩ := (MarkovTraceGram.symForm_bijective q.mul_inv n).2 (f ∘ₗ Φ.toLinearMap)
  have ha' : ∀ y, symTrace (q : R) ((q⁻¹ : Rˣ) : R) n (a * y) = f (Φ y) :=
    fun y => LinearMap.congr_fun ha y
  -- `a` acts as `0` on the blocks with three or more rows
  obtain ⟨e, he⟩ := (splitting h').surjective
    (fun lam => if (partitionShape lam).rowLen 2 = 0 then 0 else 1)
  have he' : ∀ lam, rep h' (partitionShape lam) e
      = if (partitionShape lam).rowLen 2 = 0 then 0 else 1 := fun lam => by
    rw [← splitting_apply, he]
  have heΦ : Φ e = 0 := (rad_iff_of_units h' htop hz T e).1.1
    ((rad_iff_of_units h' htop hz T e).2.2 fun lam => by rw [he', if_pos lam.2])
  have hae : a * e = 0 := eq_zero_of_symTrace_mul_eq_zero _ _ (q.mul_inv ▸ isUnit_one) n _
    fun y => by rw [mul_assoc, ha', map_mul, heΦ, zero_mul, map_zero]
  -- divide `a` by `P`
  obtain ⟨b, hb⟩ := (splitting h').surjective (fun lam =>
    if h2 : (partitionShape lam).rowLen 2 = 0 then
      (exists_rep_jmFactor_inv h hz (partitionShape_card_succ lam) h2).choose
        * rep h' (partitionShape lam) a
    else 0)
  have hPb : P * b = a := by
    refine (splitting h').injective (funext fun lam => ?_)
    rw [splitting_apply, splitting_apply, map_mul, ← splitting_apply h' b, hb]
    by_cases h2 : (partitionShape lam).rowLen 2 = 0
    · simp only [dif_pos h2]
      rw [← mul_assoc,
        (exists_rep_jmFactor_inv h hz (partitionShape_card_succ lam) h2).choose_spec, one_mul]
    · simp only [dif_neg h2, mul_zero]
      have h3 := congrArg (rep h' (partitionShape lam)) hae
      rw [map_mul, he', if_neg h2, mul_one, map_zero] at h3
      exact h3.symm
  refine ⟨Φ b, fun y => ?_⟩
  obtain ⟨y, rfl⟩ := toTL_surjective n q.mul_inv y
  rw [← map_mul, ht, OcneanuTraceAnyRing.eq_ocneanuTrace, tr_eq_symTrace_mul_jmFactor z q.mul_inv,
    symTrace_mul_comm, ← mul_assoc, ← hP, hPb, ha']

/-- **The Markov trace at `z = q³/(q²+1)` and its Frobenius quotient.**  `R` is a commutative ring,
`q` a unit, `z (q + q⁻¹) = q²`, `[k] = 1 + q² + ⋯ + q^{2(k-1)}`; `Hecke R q q⁻¹ n` has `n` generators and
`T.tr n` is its Markov trace with parameter `z`.
1. if `[2], …, [n+1]` are units and `[n+2]` is not a zero divisor, an element is in the radical of the
   trace form exactly when it acts as `0` on every block with at most two rows;
2. if `[3], …, [n+2]` are not zero divisors, `H/rad ≃ₐ[R] TL_{n+1}(q + q⁻¹)`, `σ_i ↦ q - e_i`;
3. there is exactly one functional `t` on `TL_{n+1}` with `t(Φ x) = T.tr n x`, `Φ(σ_i) = q - e_i`, and it
   is symmetric; its form is non-degenerate under the hypothesis of 2;
4. if `[2], …, [n+2]` are units, every `R`-linear functional on `TL_{n+1}` is `t(a · −)` for exactly
   one `a`. -/
theorem markov_quotient_frobenius_self_duality
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) :
    (∀ h : QIntUnits q (n + 1), ∑ i ∈ Finset.range (n + 2), ((q : R) ^ 2) ^ i ∈ R⁰ →
        ∀ x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n, (∀ b, T.tr n (x * b) = 0)
          ↔ ∀ lam : TwoRowIdx n, rep h (partitionShape lam.1) x = 0)
    ∧ ((∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰) →
        ∃ Φ : TraceQuot (T.tr n) (T.tr_cyclic n) ≃ₐ[R] TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n,
          ∀ i : Fin n, Φ (quotMk (T.tr n) (T.tr_cyclic n) (Hecke.σ R _ _ n i))
            = algebraMap R _ (q : R) - e R _ adjFin i)
    ∧ ∃! t : TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n →ₗ[R] R,
        (∀ x, t (toTL n q.mul_inv x) = T.tr n x)
        ∧ (∀ x y, t (x * y) = t (y * x))
        ∧ ((∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰) →
            ∀ a, a ≠ 0 → ∃ b, t (a * b) ≠ 0)
        ∧ (QIntUnits q (n + 2) → ∀ f : Module.Dual R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n),
            ∃! a, ∀ y, f y = t (a * y)) := by
  refine ⟨fun h htop x => (rad_iff_of_units h htop hz T x).2,
    fun h => (Backing.HeckeRadicalIsTlKernel.hecke_radical_is_tl_kernel hz T n h).2.2.2.2.1, ?_⟩
  obtain ⟨t, ht, hcomm⟩ := exists_tlTrace q.mul_inv hz T n
  refine ⟨t, ⟨ht, hcomm, fun h a ha => ?_, fun h f => ?_⟩, fun t' ht' => ?_⟩
  · by_contra hb
    push_neg at hb
    exact ha (tlTrace_nondegenerate h hz T ht hb)
  · obtain ⟨a, ha⟩ := tlTrace_perfect h hz T ht f
    refine ⟨a, ha, fun a' ha' => ?_⟩
    refine sub_eq_zero.1 (tlTrace_nondegenerate
      (fun k h1 hk => (h k (by omega) hk).mem_nonZeroDivisors) hz T ht fun b => ?_)
    rw [sub_mul, map_sub, ← ha', ← ha, sub_self]
  · refine LinearMap.ext fun y => ?_
    obtain ⟨y, rfl⟩ := toTL_surjective n q.mul_inv y
    rw [ht'.1, ht]

end QOU.MassTheory.MarkovQuotientFrobeniusSelfDuality
