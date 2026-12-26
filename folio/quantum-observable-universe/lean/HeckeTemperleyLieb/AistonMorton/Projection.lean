/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.SkewHowe.CautisKamnitzerMorrison
import HeckeTemperleyLieb.AistonMorton.Central
import HeckeTemperleyLieb.AistonMorton.TraceOne
import HeckeTemperleyLieb.HeckeCarrierEquiv

/-!
# The Young symmetrisers as projections (Aiston-Morton, Proposition 6.2)

* `exists_factor`: let `s` and every `1 - s^k`, `k ≠ 0`, be units of the commutative ring `K`. Then
  `e_λ = α • a b` with a unit `α`, where `b a` is the idempotent `t` of the row reading tableau of `λ`, and
  `a t = a`, `t b = b`. So `α⁻¹ e_λ` is an idempotent that is equivalent to `t`.
* `aiston_morton_proposition_6_2`: over a field, for `q` not a root of unity, `e_λ` acts on the tensor power
  `V^{⊗(n+1)}` of the vector module as a nonzero multiple of a projection onto one copy of the simple
  `U_q(sl_d)`-module of `λ`.

The proof: `rowSum λ` is a joint eigenvector of the Murphy elements modulo the elements that kill the
columns (`rowSum_murphy_mem`), so the Lagrange product `t` in the Murphy elements acts on it as `1`. The
element `t` is a primitive idempotent, which gives `b a = c t`, and `c` is a unit because the symmetrising
trace of `e_λ` is `1` (`tau_eLam`).

## References

* A. K. Aiston, H. R. Morton, *Idempotents of Hecke algebras of type A* (1998), Proposition 6.2.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.AistonMorton

open QOU.BraidKnot QOU.Hecke.TwBasis Equiv Finset QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep
open QOU.SkewHowe QOU.SchurWeyl.GenericParameter QOU.Mathlib QOU.SchurWeyl.QuantumGLRing
open MathlibExt.QuantumExterior

variable {K : Type*} [CommRing K] {n : ℕ}

/-! ## The two presentations -/

/-- The Hecke algebra with `T² = (s² - 1) T + s²` and the one with `σ² = (s - s⁻¹) σ + 1`:
`s⁻¹ T_i ↦ σ_i`. -/
noncomputable def toSkein (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (n : ℕ) :
    QOU.Hecke.IwahoriHecke K (qs s) n ≃ₐ[K] Hecke K (s : K) si n :=
  (carrierEquiv K (s : K) si (qs s) si (s : K) n
    (by rw [qs_eq]; linear_combination (s : K) * hs)
    (by rw [qs_eq]; linear_combination ((s : K) * si) * hs) hs).symm

theorem si_eq {s : Kˣ} {si : K} (hs : (s : K) * si = 1) : ((s⁻¹ : Kˣ) : K) = si :=
  Units.inv_eq_of_mul_eq_one_right hs

theorem toSkein_symm_σ (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (i : Fin n) :
    (toSkein s si hs n).symm (Hecke.σ K (s : K) si n i) = br s n i := by
  rw [br, gen_of_lt K _ i.isLt, si_eq hs]
  simp [toSkein, carrierEquiv, toIwahori, Hecke.lift_σ]

theorem toSkein_symm_qJM (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (k : ℕ) (hk : k ≤ n) :
    (toSkein s si hs n).symm (qJM K (s : K) si n k) = BraidMonoidTwist.murphy (br s n) k := by
  induction k with
  | zero => rw [qJM_zero, map_one]; rfl
  | succ k ih =>
    rw [qJM_succ K _ _ n (show k < n by omega), map_mul, map_mul, ih (by omega), toSkein_symm_σ]
    rfl

/-! ## The idempotent of the row reading tableau -/

/-- The row reading tableau. -/
noncomputable def rowTab (lam : Nat.Partition (n + 1)) : Tab lam := rowSuperstandardStd (partitionShape lam)

theorem contentVec_rowTab (lam : Nat.Partition (n + 1)) (x : Fin (n + 1)) :
    JMProjector.contentVec (rowTab lam) x = contentF (partitionShape_card_succ lam) x := by
  have h1 := cell_mem (partitionShape_card_succ lam) x
  have h2 := val_eq (partitionShape_card_succ lam) x
  have h3 : TableauCells.cellOf (rowTab lam) ((x : ℕ) + 1)
      = (rowF (partitionShape_card_succ lam) x, colF (partitionShape_card_succ lam) x) := by
    have h4 : (rowTab lam).entry (rowF (partitionShape_card_succ lam) x) (colF (partitionShape_card_succ lam) x)
        = (x : ℕ) + 1 := (rowSuperstandardSsyt_entry_of_mem _ h1).trans (by rw [← h2])
    obtain ⟨h5, h6⟩ := TableauCells.cellOf_spec (rowTab lam) (k := (x : ℕ) + 1)
      (Set.mem_Icc.mpr ⟨by omega, by rw [partitionShape_card_succ]; exact x.isLt⟩)
    exact (rowTab lam).injOn_cells (Finset.mem_coe.mpr h5) (Finset.mem_coe.mpr ((YoungDiagram.mem_cells _).2 h1))
      (h6.trans h4.symm)
  rw [JMProjector.contentVec, h3]
  rfl

theorem mul_prod_mem {A : Type*} [Ring A] [Algebra K A] {Z : Submodule K A}
    (hZ : ∀ a ∈ Z, ∀ b, a * b ∈ Z) {x : A} (l : List A) (h : ∀ f ∈ l, x * f - x ∈ Z) :
    x * l.prod - x ∈ Z := by
  induction l with
  | nil => rw [List.prod_nil, mul_one, sub_self]; exact Z.zero_mem
  | cons f l ih =>
    have h1 := hZ _ (h f List.mem_cons_self) l.prod
    have h2 := ih fun g hg => h g (List.mem_cons_of_mem _ hg)
    have h3 : x * (f :: l).prod - x = (x * f - x) * l.prod + (x * l.prod - x) := by
      rw [List.prod_cons]; noncomm_ring
    rw [h3]
    exact Z.add_mem h1 h2

theorem node_eq (s : Kˣ) (d : ℤ) : node (s : K) d = ((s ^ (2 * d) : Kˣ) : K) := by
  rw [node, rzpow_eq_units s.isUnit]
  congr 2
  exact Units.ext s.isUnit.unit_spec

/-- The idempotent of the row reading tableau, in the first presentation. -/
noncomputable def rowIdem (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (lam : Nat.Partition (n + 1)) :
    QOU.Hecke.IwahoriHecke K (qs s) n := (toSkein s si hs n).symm (tabIdem (s : K) si n (rowTab lam))

theorem rowSum_mul_rowIdem (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (hq : GenericUnits (s : K))
    (lam : Nat.Partition (n + 1)) :
    rowSum K (qs s) (partitionShape_card_succ lam) * rowIdem s si hs lam
      - rowSum K (qs s) (partitionShape_card_succ lam) ∈ annCol s (partitionShape_card_succ lam) := by
  set h := partitionShape_card_succ lam
  set x := rowSum K (qs s) h
  have e : rowIdem s si hs lam = lagrange n (fun k => (toSkein s si hs n).symm (qJM K (s : K) si n k))
      (node (s : K)) (JMProjector.contentVec (rowTab lam)) :=
    map_lagrange (toSkein s si hs n).symm.toAlgHom n _ _ _
  rw [e, lagrange]
  refine mul_prod_mem (fun a ha b => annCol_mul s h ha b) _ fun f hf => ?_
  obtain ⟨⟨k, d⟩, hp, rfl⟩ := List.mem_map.1 hf
  obtain ⟨hk, -, hd⟩ := mem_nodes.1 hp
  have hk' := Finset.mem_range.1 hk
  set y : Fin (n + 1) := ⟨k, hk'⟩
  have hc : JMProjector.contentVec (rowTab lam) k = contentF h y := contentVec_rowTab lam y
  have h1 : x * BraidMonoidTwist.murphy (br s n) k - node (s : K) (contentF h y) • x ∈ annCol s h := by
    have h2 := (annCol s h).smul_mem ((s : K) - ((s⁻¹ : Kˣ) : K)) (rowSum_murphy_mem s h y)
    have h3 := sub_mul_contentVal s (contentF h y)
    have h4 : ((s ^ (2 * contentF h y) : Kˣ) : K)
        = ((s : K) - ((s⁻¹ : Kˣ) : K)) * contentVal s (contentF h y) + 1 := by rw [h3]; ring
    have h5 : zH s n * RowStep.murphyAdd (br s n) k
        = ((s : K) - ((s⁻¹ : Kˣ) : K)) • RowStep.murphyAdd (br s n) k := (Algebra.smul_def _ _).symm
    rw [RowStep.murphy_eq (br_quad' s) (fun _ => zH_comm s _) k (by omega), node_eq, h4, h5]
    convert h2 using 1
    rw [mul_add, mul_one, mul_smul_comm, smul_sub, smul_smul]
    module
  have h6 : Ring.inverse (node (s : K) (contentF h y) - node (s : K) d)
      * (node (s : K) (contentF h y) - node (s : K) d) = 1 :=
    Ring.inverse_mul_cancel _ (isUnit_node_sub (s : K) si hs hq (fun e => hd (e.symm.trans hc.symm)))
  have h7 := (annCol s h).smul_mem (Ring.inverse (node (s : K) (contentF h y) - node (s : K) d)) h1
  simp only [hc, toSkein_symm_qJM (n := n) s si hs k (by omega)]
  set i := Ring.inverse (node (s : K) (contentF h y) - node (s : K) d)
  convert h7 using 1
  rw [mul_smul_comm, mul_sub, Algebra.algebraMap_eq_smul_one, mul_smul_comm, mul_one]
  linear_combination (norm := module) h6 • x

theorem rowIdem_mul_mul (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (hq : GenericUnits (s : K))
    (lam : Nat.Partition (n + 1)) (a : QOU.Hecke.IwahoriHecke K (qs s) n) :
    ∃ c : K, rowIdem s si hs lam * a * rowIdem s si hs lam = c • rowIdem s si hs lam := by
  set T := rowTab lam
  set B := heckeBlocks (s : K) si hs hq n
  set A := B (toSkein s si hs n a)
  refine ⟨A lam (Pi.single T 1) T, (toSkein s si hs n).injective (B.injective ?_)⟩
  rw [map_mul, map_mul, map_smul, map_mul, map_mul, map_smul]
  have h1 : B (toSkein s si hs n (rowIdem s si hs lam)) = Pi.single lam (coordUnit K T T) := by
    rw [rowIdem, AlgEquiv.apply_symm_apply]
    exact heckeBlocks_tabIdem (s : K) si hs hq n T
  rw [h1]
  funext mu
  by_cases hmu : mu = lam
  · subst hmu
    simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_same]
    exact coordUnit_mul_mul _ T T T T
  · simp only [Pi.mul_apply, Pi.smul_apply, Pi.single_eq_of_ne hmu, zero_mul, smul_zero]

theorem rowIdem_mul_self (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (hq : GenericUnits (s : K))
    (lam : Nat.Partition (n + 1)) : rowIdem s si hs lam * rowIdem s si hs lam = rowIdem s si hs lam := by
  refine (toSkein s si hs n).injective ((heckeBlocks (s : K) si hs hq n).injective ?_)
  have h1 : heckeBlocks (s : K) si hs hq n (toSkein s si hs n (rowIdem s si hs lam))
      = Pi.single lam (coordUnit K (rowTab lam) (rowTab lam)) := by
    rw [rowIdem, AlgEquiv.apply_symm_apply]
    exact heckeBlocks_tabIdem (s : K) si hs hq n (rowTab lam)
  rw [map_mul, map_mul, h1, ← Pi.single_mul, coordUnit_mul]

/-- **`e_λ` is a unit times an idempotent that is equivalent to the idempotent of a tableau.** -/
theorem exists_factor (s : Kˣ) (si : K) (hs : (s : K) * si = 1) (hq : GenericUnits (s : K))
    (lam : Nat.Partition (n + 1)) : ∃ (α : Kˣ) (a b : QOU.Hecke.IwahoriHecke K (qs s) n),
      eLam K (qs s) (partitionShape_card_succ lam) = (α : K) • (a * b) ∧ b * a = rowIdem s si hs lam ∧
        a * rowIdem s si hs lam = a ∧ rowIdem s si hs lam * b = b := by
  set h := partitionShape_card_succ lam
  set t := rowIdem s si hs lam
  have ht : t * t = t := rowIdem_mul_self s si hs hq lam
  set x := rowSum K (qs s) h
  set w := Tw K (qs s) n (piLam h)
  set y := colSum K (qs s) h
  have h1 := rowSum_mul_rowIdem s si hs hq lam w
  rw [sub_mul, sub_mul, sub_eq_zero] at h1
  set a := x * t with ha
  set b := t * w * y * Ring.inverse w with hb
  have hab : eLam K (qs s) h = a * b := by
    calc eLam K (qs s) h = x * w * y * Ring.inverse w := rfl
      _ = x * t * w * y * Ring.inverse w := by rw [← h1]
      _ = x * (t * t) * w * y * Ring.inverse w := by rw [ht]
      _ = a * b := by rw [ha, hb]; simp only [mul_assoc]
  obtain ⟨c, hc⟩ := rowIdem_mul_mul s si hs hq lam (w * y * Ring.inverse w * x)
  have hba : b * a = c • t := by
    rw [← hc, ha, hb]; simp only [mul_assoc]; rfl
  have hu : c * tau K (qs s) n t = 1 := by
    rw [← smul_eq_mul, ← map_smul, ← hba, tau_mul_comm, ← hab, tau_eLam]
  refine ⟨⟨c, tau K (qs s) n t, hu, by rw [mul_comm, hu]⟩, tau K (qs s) n t • a, b, ?_, ?_, ?_, ?_⟩
  · change _ = c • _
    rw [smul_mul_assoc, smul_smul, hu, one_smul, hab]
  · rw [mul_smul_comm, hba, smul_smul, mul_comm, hu, one_smul]
  · rw [smul_mul_assoc, ha, mul_assoc, ht]
  · rw [hb, ← mul_assoc, ← mul_assoc, ← mul_assoc, ht]

/-! ## The tensor power of the vector module -/

section Tensor

variable {L : Type*} [CommRing L] {d r : ℕ} {q : Lˣ}

/-- A projection equivalent to the projection of a tableau has the same simple module as range. -/
theorem isWeyl_of_factor (hL : IsField L) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1) {G : Set (Fin d → L)}
    {lam : Nat.Partition (r + 1)} {T : Tab lam}
    (hT : IsWeyl q G (partitionShape lam) (tabPart (rhoInv q d r) T))
    {a b : Hecke L ((q⁻¹ : Lˣ) : L) q r} (hba : b * a = tabIdem _ _ r T) (hat : a * tabIdem _ _ r T = a)
    (htb : tabIdem _ _ r T * b = b) :
    IsWeyl q G (partitionShape lam) (LinearMap.range (rhoInv q d r (a * b))) := by
  letI := hL.toField
  have hg : GenericUnits ((q⁻¹ : Lˣ) : L) :=
    notRootOfUnity_iff_genericUnits.1 fun k hk => notRoot_inv hq k hk
  set ρ := rhoInv q d r
  set t := tabIdem ((q⁻¹ : Lˣ) : L) q r T
  have hP : a * b * (a * b) = a * b := by
    calc a * b * (a * b) = a * (b * a) * b := by simp only [mul_assoc]
      _ = a * b := by rw [hba, hat]
  have hN : ∀ z ∈ LinearMap.range (ρ (a * b)), ρ (a * b) z = z := by
    rintro _ ⟨z, rfl⟩
    rw [← Module.End.mul_apply, ← map_mul, hP]
  have hB : ∀ z, ρ b z ∈ tabPart ρ T := fun z => ⟨ρ b z, by
    rw [← Module.End.mul_apply, ← map_mul, htb]⟩
  have hA : ∀ m ∈ tabPart ρ T, ρ a m ∈ LinearMap.range (ρ (a * b)) := by
    rintro _ ⟨z, rfl⟩
    refine ⟨ρ a z, ?_⟩
    rw [← Module.End.mul_apply, ← map_mul, ← Module.End.mul_apply, ← map_mul]
    congr 2
    rw [mul_assoc, hba]
  have hAB : ∀ z ∈ LinearMap.range (ρ (a * b)), ρ a (ρ b z) = z := fun z hz => by
    rw [← Module.End.mul_apply, ← map_mul]; exact hN z hz
  have hBA : ∀ m ∈ tabPart ρ T, ρ b (ρ a m) = m := by
    rintro _ ⟨z, rfl⟩
    rw [← Module.End.mul_apply, ← map_mul, hba, ← Module.End.mul_apply, ← map_mul, tabIdem_mul_self hg]
  have hcomm : ∀ u ∈ uqTensor q r G, ∀ (c) (z), u (ρ c z) = ρ c (u z) := fun u hu c z =>
    LinearMap.congr_fun ((mem_braidComm q).1 (uqTensor_le q G hu) c) z
  refine ⟨fun u hu z hz => ?_, fun z hz hne z' hz' => ?_, ?_, fun c h => ?_⟩
  · rw [← hN z hz, hcomm u hu]
    exact ⟨_, rfl⟩
  · have h1 : ρ b z ≠ 0 := fun h => hne (by rw [← hAB z hz, h, map_zero])
    obtain ⟨u, hu, e⟩ := hT.simple _ (hB z) h1 _ (hB z')
    refine ⟨u, hu, ?_⟩
    rw [← hAB z hz, hcomm u hu, e, hAB z' hz']
  · rw [← hT.eq_bot_iff, Submodule.eq_bot_iff, Submodule.eq_bot_iff]
    constructor
    · intro h m hm
      rw [← hBA m hm, h _ (hA m hm), map_zero]
    · intro h z hz
      rw [← hAB z hz, h _ (hB z), map_zero]
  · have hc : cartanEnd (n := r + 1) c ∈ braidComm q d r := cartanEnd_mem q c
    refine (QuantumGL.trace_restrict_range_of_idempotent (ρ (a * b)) (cartanEnd c) (by rw [← map_mul, hP])
      ((mem_braidComm q).1 hc _) h).trans ?_
    rw [← trace_cartan_tabIdem q.inv_mul hg T c]
    calc LinearMap.trace L _ (cartanEnd c * ρ (a * b))
        = LinearMap.trace L _ ((ρ a * cartanEnd c) * ρ b) := by
          rw [map_mul ρ, ← mul_assoc, (mem_braidComm q).1 hc a]
      _ = LinearMap.trace L _ (ρ (b * a) * cartanEnd c) := by
          rw [LinearMap.trace_mul_comm, ← mul_assoc, map_mul ρ]
      _ = _ := by rw [hba, LinearMap.trace_mul_comm]

variable (q) in
/-- The action of the Hecke algebra on the tensor power `V^{⊗(r+1)}` of the vector module of `U_q(sl_d)`:
`q T_i` goes to the Jimbo R-matrix with the parameter `q⁻¹` in the places `i`, `i + 1`. -/
noncomputable def tensorAction (d r : ℕ) :
    QOU.Hecke.IwahoriHecke L (qs q⁻¹) r →ₐ[L] Module.End L (Tensor L d (r + 1)) :=
  (rhoInv q d r).comp (toSkein q⁻¹ (q : L) q.inv_mul r : _ →ₐ[L] Hecke L ((q⁻¹ : Lˣ) : L) q r)

/-- **Aiston-Morton, Proposition 6.2.** Let `L` be a field and `q` a nonzero element that is not a root of
unity. For every Young diagram `λ` with `r + 1` cells the endomorphism of `V^{⊗(r+1)}` given by `e_λ` is a
nonzero multiple of a projection `P` onto one copy of the simple `U_q(sl_d)`-module of `λ`. The projection
commutes with `U_q(sl_d)`, and the module is `0` exactly when `λ` has more than `d` rows.

Cited result: hecidem#proposition:6.2 -/
theorem aiston_morton_proposition_6_2 (hL : IsField L) (hq : ∀ k : ℕ, 0 < k → (q : L) ^ k ≠ 1)
    (d : ℕ) (lam : Nat.Partition (r + 1)) :
    ∃ (α : L) (P : Module.End L (Tensor L d (r + 1))), α ≠ 0 ∧ P * P = P ∧
      (∀ u ∈ uqTensor q r (slWeights q d), u * P = P * u) ∧
      IsWeyl q (slWeights q d) (partitionShape lam) (LinearMap.range P) ∧
      tensorAction q d r (eLam L (qs q⁻¹) (partitionShape_card_succ lam)) = α • P := by
  have hg : GenericUnits ((q⁻¹ : Lˣ) : L) := by
    letI := hL.toField
    exact notRootOfUnity_iff_genericUnits.1 fun k hk => notRoot_inv hq k hk
  haveI : Nontrivial L := hL.nontrivial
  obtain ⟨α, a, b, h1, h2, h3, h4⟩ := exists_factor q⁻¹ (q : L) q.inv_mul hg lam
  set ψ := toSkein q⁻¹ (q : L) q.inv_mul r
  have ht : ψ (rowIdem q⁻¹ (q : L) q.inv_mul lam) = tabIdem ((q⁻¹ : Lˣ) : L) q r (rowTab lam) :=
    AlgEquiv.apply_symm_apply _ _
  have e2 : ψ b * ψ a = tabIdem ((q⁻¹ : Lˣ) : L) q r (rowTab lam) := by rw [← map_mul, h2, ht]
  have e3 : ψ a * tabIdem ((q⁻¹ : Lˣ) : L) q r (rowTab lam) = ψ a := by rw [← ht, ← map_mul, h3]
  have e4 : tabIdem ((q⁻¹ : Lˣ) : L) q r (rowTab lam) * ψ b = ψ b := by rw [← ht, ← map_mul, h4]
  refine ⟨α, rhoInv q d r (ψ a * ψ b), α.ne_zero, ?_, fun u hu => ?_,
    isWeyl_of_factor hL hq (isWeyl_tabPart hL hq (cartanEnd_mem_sl q hL hq) _) e2 e3 e4, ?_⟩
  · rw [← map_mul]
    congr 1
    calc ψ a * ψ b * (ψ a * ψ b) = ψ a * (ψ b * ψ a) * ψ b := by simp only [mul_assoc]
      _ = ψ a * ψ b := by rw [e2, e3]
  · exact (mem_braidComm q).1 (uqTensor_le q _ hu) _
  · rw [h1, map_smul]
    congr 1
    change rhoInv q d r (ψ (a * b)) = _
    rw [map_mul]

end Tensor

end QOU.BraidKnot.AistonMorton
