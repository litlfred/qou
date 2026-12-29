import BraidKnotOctonion.MarkovTraceGramDeterminant
import BraidKnotOctonion.JimboActionKernel
import BraidKnotOctonion.TemperleyLiebDimCatalan
import BraidKnotOctonion.JMProjector
import BraidKnotOctonion.TraceQuotGeneric
import BraidKnotOctonion.PhotonTLKernel
import BraidKnotOctonion.HeckeSplittingUniform
import HeckeTemperleyLieb.TLRectBridge

/-!
# The radical of the Markov trace is the Temperley–Lieb kernel, over a commutative ring

Let `R` be a commutative ring, `q` a unit, `Q = q²`, `[k] = 1 + Q + ⋯ + Q^{k-1}`, and let `z` satisfy
`z (q + q⁻¹) = q²` (so `[2]` is a unit).  Let `tr` be the Markov trace with parameter `z` on
`H_{n+1}(R, q)`, which has `n` generators, and `Φ = toTL : H_{n+1} → TL_{n+1}(q + q⁻¹)`,
`σ_i ↦ q - e_i`.

* `tr_eq_zero_of_toTL` : `ker Φ ⊆ rad tr`, over every such `R`;
* `rad_iff_of_units` : if `[2], …, [n+1]` are units and `[n+2]` is not a zero divisor, then `x` is in
  the radical, or in `ker Φ`, exactly when it acts as `0` on all blocks with at most two rows;
* `rad_iff_toTL` : if `[3], …, [n+2]` are not zero divisors, then `rad tr = ker Φ`.

**Proof.**  The trace factors through `Φ`, because it is the weighted trace of the two-colour
representation.  Conversely `tr x = τ (x P)` with `τ` the symmetrising trace and
`P = ∏_k (1 + z L̃_k)`, so `x` is in the radical exactly when `P x = 0` (`rad_iff_mul_eq_zero`).  On
`v_T` the factor `1 + z L̃_k` is `[c + 2]/[2]`, `c` the content of the cell of `k`
(`q_add_mul_factor`), and `1 ≤ c + 2 ≤ n + 2` for at most two rows.  So `P x = 0` makes `x` vanish on
these blocks.  Their ranks add up to `catalan (n + 1)`, the rank of `TL_{n+1}`, so `Φ` and the
projection to them have the same kernel.  The last item follows by inverting `[2], …, [n+1]`: the
Hecke and the Temperley–Lieb algebra are free, so both embed.

Base ring: `[CommRing R]`, operators in `Module.End`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MarkovRadical

open QOU.SchurWeyl QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSpecialization
open QOU.SchurWeyl.MarkovTraceJucysMurphy QOU.SchurWeyl.HeckeCoset QOU.SchurWeyl.UniformSplitting
open QOU.BraidKnot QOU.BraidKnot.SeminormalGeneral QOU.Mathlib
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebNormalForm QOU.PhotonInaudibleTL
open QOU.SchurWeyl.JimboActionKernel QOU.MathlibExt.TemperleyLiebDimCatalan
open QOU.SchurWeyl.TraceQuotGeneric (TwoRowIdx)
open scoped nonZeroDivisors

/-! ## The trace factors through the Temperley–Lieb algebra -/

section Factor

variable {R : Type*} [CommRing R] {q qi z : R}

theorem jimboOf_eq_tlRep (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    jimboOf q qi hqi n x = tlRep (R := R) q qi n hqi (toTL n hqi x) := by
  have h : jimboOf q qi hqi n = (tlRep (R := R) q qi n hqi).comp (toTL n hqi) := by
    apply Hecke.hom_ext
    intro i
    rw [AlgHom.comp_apply, toTL_σ, jimboOf_σ, strandBraid_eq hqi, Algebra.algebraMap_eq_smul_one,
      neg_one_smul, sub_eq_add_neg]
  exact AlgHom.congr_fun h x

theorem isUnit_two (hqi : q * qi = 1) (hz : z * (q + qi) = q ^ 2) : IsUnit (q + qi) :=
  IsUnit.of_mul_eq_one (a := _) (z * qi ^ 2) (by
    linear_combination qi ^ 2 * hz + (q * qi + 1) * hqi)

/-- `z = q³/(q² + 1)`. -/
theorem param_eq (hqi : q * qi = 1) (hz : z * (q + qi) = q ^ 2) :
    IsUnit (q ^ 2 + 1) ∧ q ^ 3 * Ring.inverse (q ^ 2 + 1) = z := by
  have hu : IsUnit (q ^ 2 + 1) := by
    have e : q ^ 2 + 1 = q * (q + qi) := by linear_combination -hqi
    rw [e]; exact (IsUnit.of_mul_eq_one (a := q) qi hqi).mul (isUnit_two hqi hz)
  refine ⟨hu, hu.mul_left_cancel ?_⟩
  have h1 := Ring.mul_inverse_cancel _ hu
  linear_combination q ^ 3 * h1 - q * hz + z * hqi

/-- **`ker Φ ⊆ rad tr`.** -/
theorem tr_eq_zero_of_toTL (hqi : q * qi = 1) (hz : z * (q + qi) = q ^ 2)
    (T : MarkovTraceFamily R q qi z) (n : ℕ) {x : Hecke R q qi n} (hx : toTL n hqi x = 0)
    (b : Hecke R q qi n) : T.tr n (x * b) = 0 := by
  obtain ⟨hu, rfl⟩ := param_eq hqi hz
  rw [markovTrace_unique T (jimboMarkovOf q qi hqi hu) n]
  show jimboTraceOf q qi hqi n (x * b) = 0
  rw [jimboTraceOf_apply, jimboOf_eq_tlRep, map_mul, hx, zero_mul, map_zero, qtr_zero, mul_zero]

/-- `x` is in the radical exactly when `P x = 0`, over every commutative ring and for every `z`. -/
theorem rad_iff_mul_eq_zero (hqi : q * qi = 1) (T : MarkovTraceFamily R q qi z) (n : ℕ)
    (x : Hecke R q qi n) :
    (∀ b, T.tr n (x * b) = 0) ↔ jmFactor q qi z n * x = 0 := by
  have e : ∀ b, T.tr n (x * b) = symTrace q qi n (jmFactor q qi z n * x * b) := fun b => by
    rw [OcneanuTraceAnyRing.eq_ocneanuTrace, tr_eq_symTrace_mul_jmFactor z hqi,
      symTrace_mul_comm, ← mul_assoc]
  constructor
  · intro h
    exact eq_zero_of_symTrace_mul_eq_zero q qi (hqi ▸ isUnit_one) n _ fun b => (e b).symm.trans (h b)
  · intro h b
    rw [e, h, zero_mul, map_zero]

end Factor

/-! ## The blocks with at most two rows -/

section Blocks

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {z : R}

/-- `(q + q⁻¹)(1 + z q [c]) = q⁻¹ [c + 2]`. -/
theorem q_add_mul_factor (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2) (c : ℤ) :
    ((q : R) + ((q⁻¹ : Rˣ) : R)) * (1 + z * ((q : R) * qz q c)) = ((q⁻¹ : Rˣ) : R) * qz q (c + 2) := by
  have hq := inv_mul_q (q := q)
  have e1 := qz_add q 2 c
  have e2 := qz_add_one q 1
  rw [show (1 : ℤ) + 1 = 2 by norm_num, qz_one, qpow2_one] at e2
  have e3 : qpow2 q 2 = (q : R) ^ 4 := by
    rw [show (2 : ℤ) = 1 + 1 by norm_num, qpow2_add, qpow2_one]; ring
  rw [add_comm c 2, e1, e2, e3]
  linear_combination (q : R) * qz q c * hz - ((q : R) + (q : R) ^ 3 * qz q c) * hq

private theorem map_val_finRange' (n : ℕ) :
    (List.finRange n).map (fun i : Fin n => (i : ℕ)) = List.range n :=
  List.ext_getElem (by simp) fun i _ _ => by simp

/-- `∏_k (1 + z L̃_k)` is diagonal in the basis `v_T`. -/
theorem rep_jmFactor (h : QIntUnits q (n + 1)) (μ : YoungDiagram)
    (f : SeminormalGeneral.SYT μ (n + 1) → R) (T : SeminormalGeneral.SYT μ (n + 1)) :
    rep h μ (jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n) f T
      = (∏ k : Fin (n + 1), (1 + z * ((q : R) * qz q (cont (T.1 k).1)))) * f T := by
  have key : ∀ l : List ℕ, (∀ k ∈ l, k < n + 1) → ∀ f : SeminormalGeneral.SYT μ (n + 1) → R,
      rep h μ ((l.map fun k => 1 + z • jm (q : R) ((q⁻¹ : Rˣ) : R) n k).prod) f T
        = (l.map fun k => if hk : k < n + 1 then
            1 + z * ((q : R) * qz q (cont (T.1 ⟨k, hk⟩).1)) else 1).prod * f T := by
    intro l
    induction l with
    | nil => intro _ f; simp
    | cons a l ih =>
      intro hl f
      have ha : a < n + 1 := hl a (List.mem_cons_self ..)
      rw [List.map_cons, List.prod_cons, map_mul, Module.End.mul_apply, map_add, map_one, map_smul,
        LinearMap.add_apply, LinearMap.smul_apply, Module.End.one_apply, Pi.add_apply, Pi.smul_apply,
        rep_jm h μ a ha, ih (fun k hk => hl k (List.mem_cons_of_mem _ hk)), List.map_cons,
        List.prod_cons, dif_pos ha, smul_eq_mul]
      ring
  rw [jmFactor, key _ fun k hk => List.mem_range.1 hk]
  congr 1
  rw [← List.prod_ofFn, List.ofFn_eq_map, ← map_val_finRange', List.map_map]
  congr 1
  exact List.map_congr_left fun k _ => by simp [show ¬ n < (k : ℕ) by omega]

theorem cont_mem_range {μ : YoungDiagram} (hN : μ.cells.card = n + 1) (h2 : μ.rowLen 2 = 0)
    (c : μ.cells) : -1 ≤ cont c.1 ∧ cont c.1 ≤ n := by
  have hb := JMProjector.cellContent_bound hN c.2
  refine ⟨?_, hb.2⟩
  have hc : (c.1.1, c.1.2) ∈ μ := (YoungDiagram.mem_cells _).1 c.2
  have h1 : c.1.1 < 2 := by
    by_contra hge
    have := μ.up_left_mem (not_lt.1 hge) (Nat.zero_le _) hc
    rw [YoungDiagram.mem_iff_lt_rowLen, h2] at this
    exact Nat.not_lt_zero _ this
  show (-1 : ℤ) ≤ (c.1.2 : ℤ) - (c.1.1 : ℤ)
  omega

/-- An element of the radical acts as `0` on the blocks with at most two rows. -/
theorem rep_eq_zero_of_rad (h : QIntUnits q (n + 1))
    (htop : ∑ i ∈ Finset.range (n + 2), ((q : R) ^ 2) ^ i ∈ R⁰)
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n}
    (hx : jmFactor (q : R) ((q⁻¹ : Rˣ) : R) z n * x = 0) {μ : YoungDiagram}
    (hN : μ.cells.card = n + 1) (h2 : μ.rowLen 2 = 0) : rep h μ x = 0 := by
  refine LinearMap.ext fun f => funext fun T => ?_
  have e := congrFun (congrArg (fun y => rep h μ y f) hx) T
  simp only [map_mul, Module.End.mul_apply, map_zero, LinearMap.zero_apply, Pi.zero_apply] at e
  rw [rep_jmFactor] at e
  have hmem : ∏ k : Fin (n + 1), (1 + z * ((q : R) * qz q (cont (T.1 k).1))) ∈ R⁰ := by
    refine prod_mem fun k _ => ?_
    have hc := cont_mem_range hN h2 (T.1 k)
    obtain ⟨j, hj⟩ : ∃ j : ℕ, cont (T.1 k).1 + 2 = j := ⟨(cont (T.1 k).1 + 2).toNat, by omega⟩
    have hb : qz q (cont (T.1 k).1 + 2) ∈ R⁰ := by
      rw [hj, qz_natCast]
      rcases Nat.lt_or_ge j (n + 2) with hl | hg
      · exact (h j (by omega) (by omega)).mem_nonZeroDivisors
      · obtain rfl : j = n + 2 := by omega
        exact htop
    have hm := mul_mem (q⁻¹).isUnit.mem_nonZeroDivisors hb
    rw [← q_add_mul_factor hz] at hm
    exact (mul_mem_nonZeroDivisors.1 hm).2
  exact (mul_left_mem_nonZeroDivisors_eq_zero_iff hmem).1 e

/-- The projection of `H_{n+1}(q)` to the blocks with at most two rows. -/
noncomputable def twoRowProj (h : QIntUnits q (n + 1)) :
    Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n →ₐ[R]
      ∀ lam : TwoRowIdx n, Module.End R (SeminormalGeneral.SYT (partitionShape lam.1) (n + 1) → R) :=
  Pi.algHom _ _ fun lam => rep h (partitionShape lam.1)

theorem twoRowProj_surjective (h : QIntUnits q (n + 1)) : Function.Surjective (twoRowProj h) := by
  intro f
  obtain ⟨b, hb⟩ := (splitting h).surjective
    (fun lam => if hl : (partitionShape lam).rowLen 2 = 0 then f ⟨lam, hl⟩ else 0)
  refine ⟨b, funext fun lam => ?_⟩
  show rep h (partitionShape lam.1) b = f lam
  rw [← splitting_apply, hb]
  simp only [dif_pos lam.2]

theorem finrank_blocks [Nontrivial R] :
    Module.finrank R (∀ lam : TwoRowIdx n,
      Module.End R (SeminormalGeneral.SYT (partitionShape lam.1) (n + 1) → R)) = catalan (n + 1) := by
  rw [Module.finrank_pi_fintype]
  have h := TraceQuotGeneric.sum_twoRow_card_sq_eq_catalan n
  rw [← (by exact_mod_cast h : (∑ lam : TwoRowIdx n,
      Fintype.card (QOU.Mathlib.StandardYoungTableau (partitionShape lam.1))
        * Fintype.card (QOU.Mathlib.StandardYoungTableau (partitionShape lam.1))) = catalan (n + 1))]
  refine Finset.sum_congr rfl fun lam _ => ?_
  have e := Fintype.card_congr (SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam.1))
  rw [Module.finrank_linearMap, Module.finrank_fintype_fun_eq_card, e]

/-- `Φ` and the projection to the blocks with at most two rows have the same kernel, once the kernel of
`Φ` is contained in the other. -/
theorem toTL_eq_zero_of_twoRowProj (h : QIntUnits q (n + 1))
    (hle : ∀ x, toTL n q.mul_inv x = 0 → twoRowProj h x = 0)
    {x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n} (hx : twoRowProj h x = 0) :
    toTL n q.mul_inv x = 0 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · haveI := Module.subsingleton R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n)
    exact Subsingleton.elim _ _
  set Φ := (toTL n q.mul_inv).toLinearMap with hΦ
  set Ψ := (twoRowProj h).toLinearMap with hΨ
  have hΦs : Function.Surjective Φ := toTL_surjective n q.mul_inv
  have b := HeckeTemperleyLieb.TLRect.normalBasis ((q : R) + ((q⁻¹ : Rˣ) : R)) n
  haveI := Module.Free.of_basis b
  haveI := Module.Finite.of_basis b
  obtain ⟨s, hs⟩ := Module.projective_lifting_property Φ LinearMap.id hΦs
  have hs' : ∀ y, Φ (s y) = y := fun y => LinearMap.congr_fun hs y
  have hψ : ∀ y, Ψ y = Ψ (s (Φ y)) := fun y => by
    have h0 : Φ (y - s (Φ y)) = 0 := by rw [map_sub, hs', sub_self]
    have h1 : Ψ (y - s (Φ y)) = 0 := hle _ h0
    rwa [map_sub, sub_eq_zero] at h1
  have hsurj : Function.Surjective (Ψ ∘ₗ s) := fun c => by
    obtain ⟨y, rfl⟩ := twoRowProj_surjective h c
    exact ⟨Φ y, (hψ y).symm⟩
  have hrank : Module.finrank R (∀ lam : TwoRowIdx n,
      Module.End R (SeminormalGeneral.SYT (partitionShape lam.1) (n + 1) → R))
      = Module.finrank R (TLFin R ((q : R) + ((q⁻¹ : Rˣ) : R)) n) := by
    rw [finrank_blocks, HeckeTemperleyLieb.TLRect.finrank_eq_catalan]
  let E := LinearEquiv.ofFinrankEq _ _ hrank
  have hinj := OrzechProperty.injective_of_surjective_endomorphism (E.toLinearMap ∘ₗ Ψ ∘ₗ s)
    (E.surjective.comp hsurj)
  refine hinj ?_
  show E (Ψ (s (Φ x))) = E (Ψ (s 0))
  rw [← hψ x, show Ψ x = 0 from hx, map_zero, map_zero, map_zero, map_zero]

/-- **The radical, the kernel of `Φ`, and the two-row blocks**, when `[2], …, [n+1]` are units and
`[n+2]` is not a zero divisor. -/
theorem rad_iff_of_units (h : QIntUnits q (n + 1))
    (htop : ∑ i ∈ Finset.range (n + 2), ((q : R) ^ 2) ^ i ∈ R⁰)
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    ((∀ b, T.tr n (x * b) = 0) ↔ toTL n q.mul_inv x = 0) ∧
      ((∀ b, T.tr n (x * b) = 0) ↔ ∀ lam : TwoRowIdx n, rep h (partitionShape lam.1) x = 0) := by
  have h1 : ∀ y, toTL n q.mul_inv y = 0 → ∀ b, T.tr n (y * b) = 0 := fun y hy =>
    tr_eq_zero_of_toTL q.mul_inv hz T n hy
  have h2 : ∀ y, (∀ b, T.tr n (y * b) = 0) → twoRowProj h y = 0 := fun y hy => funext fun lam =>
    rep_eq_zero_of_rad h htop hz ((rad_iff_mul_eq_zero q.mul_inv T n y).1 hy)
      (partitionShape_card_succ lam.1) lam.2
  have h3 : ∀ y, twoRowProj h y = 0 → toTL n q.mul_inv y = 0 := fun y =>
    toTL_eq_zero_of_twoRowProj h fun y hy => h2 y (h1 y hy)
  exact ⟨⟨fun hx => h3 x (h2 x hx), h1 x⟩,
    ⟨fun hx lam => congrFun (h2 x hx) lam, fun hx => h1 x (h3 x (funext hx))⟩⟩

end Blocks

/-! ## Change of rings -/

section Change

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (q qi : R) (n : ℕ)

/-- `e_i ↦ e_i` along a ring map. -/
noncomputable def tlMap : TLFin R (q + qi) n →+* TLFin S (φ q + φ qi) n :=
  letI : Algebra R (TLFin S (φ q + φ qi) n) := Algebra.compHom _ φ
  (lift R (q + qi) adjFin (fun i => e S (φ q + φ qi) adjFin i)
    (fun i => by
      rw [e_sq]
      exact congrArg (fun r => algebraMap S (TLFin S (φ q + φ qi) n) r * e S (φ q + φ qi) adjFin i)
        (map_add φ q qi).symm)
    (fun i j h => e_adjacent h) (fun i j h => e_farCommute h)).toRingHom

@[simp] theorem tlMap_e (i : Fin n) :
    tlMap φ q qi n (e R (q + qi) adjFin i) = e S (φ q + φ qi) adjFin i := by
  letI : Algebra R (TLFin S (φ q + φ qi) n) := Algebra.compHom _ φ
  exact lift_e _ _ _ _ _ _ _ _

theorem tlMap_smul (r : R) (x : TLFin R (q + qi) n) :
    tlMap φ q qi n (r • x) = φ r • tlMap φ q qi n x := by
  letI : Algebra R (TLFin S (φ q + φ qi) n) := Algebra.compHom _ φ
  exact map_smul (lift R (q + qi) adjFin (A := TLFin S (φ q + φ qi) n) _ _ _ _) r x

theorem tlMap_elt (p : NormalIdx n) :
    tlMap φ q qi n (NormalIdx.elt (q + qi) p) = NormalIdx.elt (φ q + φ qi) p := by
  rw [NormalIdx.elt, NormalIdx.elt, map_list_prod, List.map_map]
  congr 1
  exact List.map_congr_left fun i _ => tlMap_e φ q qi n i

theorem tlMap_injective (hφ : Function.Injective φ) : Function.Injective (tlMap φ q qi n) := by
  refine (injective_iff_map_eq_zero _).2 fun x hx => ?_
  let b := HeckeTemperleyLieb.TLRect.normalBasis (q + qi) n
  have hb : ∀ p, b p = NormalIdx.elt (q + qi) p := fun p => Module.Basis.mk_apply _ _ p
  have e := b.sum_repr x
  rw [← e, map_sum] at hx
  simp only [tlMap_smul, hb, tlMap_elt] at hx
  have h0 := Fintype.linearIndependent_iff.1
    (HeckeTemperleyLieb.TLRect.linearIndependent_elt (φ q + φ qi) n) _ hx
  rw [← e]
  exact Finset.sum_eq_zero fun p _ => by
    rw [hφ ((h0 p).trans (map_zero φ).symm), zero_smul]

theorem tlMap_toTL (hqi : q * qi = 1) (hqi' : φ q * φ qi = 1) (x : Hecke R q qi n) :
    tlMap φ q qi n (toTL n hqi x) = toTL n hqi' (heckeMap φ q qi n x) := by
  letI i1 : Algebra R (TLFin S (φ q + φ qi) n) := Algebra.compHom _ φ
  let f : Hecke R q qi n →ₐ[R] TLFin S (φ q + φ qi) n :=
    { (tlMap φ q qi n).comp (toTL n hqi).toRingHom with
      commutes' := fun r => by
        show tlMap φ q qi n (toTL n hqi (algebraMap R _ r)) = _
        rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, tlMap_smul, map_one,
          ← Algebra.algebraMap_eq_smul_one]
        rfl }
  let g : Hecke R q qi n →ₐ[R] TLFin S (φ q + φ qi) n :=
    { (toTL n hqi').toRingHom.comp (heckeMap φ q qi n) with
      commutes' := fun r => by
        show toTL n hqi' (heckeMap φ q qi n (algebraMap R _ r)) = _
        rw [Algebra.algebraMap_eq_smul_one, heckeMap_smul, map_one, map_smul, map_one,
          ← Algebra.algebraMap_eq_smul_one]
        rfl }
  have h : f = g := by
    apply Hecke.hom_ext
    intro i
    show tlMap φ q qi n (toTL n hqi (Hecke.σ R q qi n i))
      = toTL n hqi' (heckeMap φ q qi n (Hecke.σ R q qi n i))
    rw [toTL_σ, heckeMap_σ, toTL_σ, map_sub, tlMap_smul, map_one, tlMap_e]
  exact AlgHom.congr_fun h x

end Change

/-! ## The radical when the quantum integers are not zero divisors -/

section Main

variable {R : Type*} [CommRing R] {q : Rˣ} {n : ℕ} {z : R}

/-- **`rad tr = ker (H_{n+1}(q) → TL_{n+1}(q + q⁻¹))`**, `σ_i ↦ q - e_i`, over every commutative ring
in which `q` and `[2]` are units and `[3], …, [n+2]` are not zero divisors. -/
theorem rad_iff_toTL
    (h : ∀ k : ℕ, 3 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰)
    (hz : z * ((q : R) + ((q⁻¹ : Rˣ) : R)) = (q : R) ^ 2)
    (T : MarkovTraceFamily R (q : R) ((q⁻¹ : Rˣ) : R) z) (x : Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n) :
    (∀ b, T.tr n (x * b) = 0) ↔ toTL n q.mul_inv x = 0 := by
  refine ⟨fun hx => ?_, tr_eq_zero_of_toTL q.mul_inv hz T n⟩
  have h' : ∀ k : ℕ, 1 ≤ k → k ≤ n + 2 → ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i ∈ R⁰ := by
    intro k h1 hk
    rcases Nat.lt_or_ge k 3 with hl | hg
    · obtain rfl | rfl : k = 1 ∨ k = 2 := by omega
      · simp
      · have hu := (param_eq q.mul_inv hz).1
        rw [Finset.sum_range_succ, Finset.sum_range_one, pow_zero, pow_one, add_comm]
        exact hu.mem_nonZeroDivisors
    · exact h k hg hk
  set d : R := ∏ k ∈ Finset.Icc 1 (n + 1), ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i with hd
  have hdm : d ∈ R⁰ := prod_mem fun k hk => by
    rw [Finset.mem_Icc] at hk
    exact h' k hk.1 (by omega)
  have hM : Submonoid.powers d ≤ R⁰ := Submonoid.powers_le.2 hdm
  let S := Localization (Submonoid.powers d)
  let φ : R →+* S := algebraMap R S
  have hφ : Function.Injective φ := IsLocalization.injective S hM
  let v : Sˣ := Units.map φ.toMonoidHom q
  have hsum : ∀ k : ℕ, ∑ i ∈ Finset.range k, ((v : S) ^ 2) ^ i
      = φ (∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i) := fun k => by
    rw [map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_pow, map_pow]; rfl
  have hv : QIntUnits v (n + 1) := by
    intro k h1 hk
    rw [hsum]
    have hdu : IsUnit (φ d) := IsLocalization.map_units S (⟨d, Submonoid.mem_powers d⟩)
    exact isUnit_of_dvd_unit
      (map_dvd φ (Finset.dvd_prod_of_mem (fun k => ∑ i ∈ Finset.range k, ((q : R) ^ 2) ^ i)
        (Finset.mem_Icc.2 ⟨h1, hk⟩))) hdu
  have htop : ∑ i ∈ Finset.range (n + 2), ((v : S) ^ 2) ^ i ∈ S⁰ := by
    rw [hsum]
    exact IsLocalization.map_nonZeroDivisors_le (Submonoid.powers d) S
      (Submonoid.mem_map_of_mem _ (h' (n + 2) (by omega) le_rfl))
  have hz' : φ z * ((v : S) + ((v⁻¹ : Sˣ) : S)) = (v : S) ^ 2 := by
    have := congrArg φ hz
    rw [map_mul, map_add, map_pow] at this
    exact this
  let y : Hecke S (v : S) ((v⁻¹ : Sˣ) : S) n := heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) n x
  have hP : jmFactor (v : S) ((v⁻¹ : Sˣ) : S) (φ z) n * y = 0 := by
    have h1 := congrArg (heckeMap φ (q : R) ((q⁻¹ : Rˣ) : R) n)
      ((rad_iff_mul_eq_zero q.mul_inv T n x).1 hx)
    rw [map_mul, map_zero, MarkovTraceGram.heckeMap_jmFactor] at h1
    exact h1
  have h3 := (rad_iff_of_units hv htop hz' (OcneanuTraceAnyRing.ocneanuTraceFamily _ _ _) y).1.1
    ((rad_iff_mul_eq_zero v.mul_inv _ n _).2 hP)
  exact tlMap_injective φ (q : R) ((q⁻¹ : Rˣ) : R) n hφ
    ((tlMap_toTL φ (q : R) ((q⁻¹ : Rˣ) : R) n q.mul_inv v.mul_inv x).trans
      (h3.trans (map_zero _).symm))

end Main

end QOU.SchurWeyl.MarkovRadical
