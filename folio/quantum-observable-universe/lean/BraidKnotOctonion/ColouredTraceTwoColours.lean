import BraidKnotOctonion.MassTraceMarkovClass
import MathlibExt.KashaevJones.ColouredJones

/-!
# The coloured trace at two colours is the framing-corrected trace of the mass

`colouredJones N r b` is the coloured trace of a braid `b` at dimension `N`. `jonesFn` is the framing-corrected
Markov trace of a braid. Both are full traces of a braid representation on `V^{⊗(m+1)}`, `dim V = 2`, weighted by a
diagonal operator. Here the two representations are compared as operators on strand states, for `q = r²`.

* `jonesOp_two`: the crossing of the coloured trace is `r⁻¹` times the Hecke crossing of the mass.
* `rep_two`: so the two representations agree up to `r⁻¹` per crossing, on any number of strands.
* `tr_mul_tens`: the weights agree up to `q⁻¹` per strand. `tr_loop`: one strand gives `[2] = q + q⁻¹`.
* `jonesFn_eq_colouredJones`: for every braid, `jonesFn b = [2] · colouredJones 2 r b`, because the framing
  corrections `r⁻³` and `q⁻² = r⁻⁴` per crossing differ by the same `r⁻¹`.

The mass is defined on these representations, so this comparison lies after the fibre functor. The statement for the
ring mass is in `QOU/MassTheory/ColouredTraceRingMass.lean`. Everything holds over a commutative ring in which
`q = r²` and `1 + q²` are units.

-- Ref: [murakami-murakami2001] §2, Lemma 4.5 (the coloured trace)
-- Ref: [jones1987] the Markov trace
-/

set_option autoImplicit false
-- Strand states are read both as nested pairs and as functions.
set_option backward.isDefEq.respectTransparency false

namespace QOU.Torsion.ColouredTraceTwoColours

open MathlibExt.KashaevJones QOU.MathlibExt.Braid QOU.IwahoriHecke.RMatrix
open QOU.IwahoriHecke.TensorEmbed
open Finsupp (single mapDomain)

variable {R : Type*} [CommRing R]

/-! ## Strands as functions -/

/-- A strand state, read as a function on positions. -/
def toFn : (n : ℕ) → Strand (Fin 2) n ≃ (Fin n → Fin 2)
  | 0 => Equiv.ofUnique PUnit (Fin 0 → Fin 2)
  | n + 1 => ((toFn n).prodCongr (Equiv.refl _)).trans
      ((Equiv.prodComm _ _).trans (Fin.snocEquiv fun _ => Fin 2))

theorem toFn_succ (n : ℕ) (a : Strand (Fin 2) n) (x : Fin 2) :
    toFn (n + 1) ((a, x) : Strand (Fin 2) n × Fin 2) = Fin.snoc (α := fun _ => Fin 2) (toFn n a) x := rfl

theorem toFn_succ_succ (n : ℕ) (a : Strand (Fin 2) n) (x y : Fin 2) :
    toFn (n + 2) (((a, x), y) : (Strand (Fin 2) n × Fin 2) × Fin 2) =
      Fin.snoc (α := fun _ => Fin 2) (Fin.snoc (α := fun _ => Fin 2) (toFn n a) x) y := rfl

instance (n : ℕ) : DecidableEq (Strand (Fin 2) n) := (toFn n).decidableEq

/-- The basis of strand states, indexed by functions. -/
noncomputable def strandBasis (n : ℕ) : Module.Basis (Fin n → Fin 2) R (Strand (Fin 2) n →₀ R) :=
  Finsupp.basisSingleOne.reindex (toFn n)

/-- The coordinates of an operator in the strand basis, an isomorphism of algebras. -/
noncomputable def coords (n : ℕ) := LinearMap.toMatrixAlgEquiv (strandBasis (R := R) n)

theorem coords_apply {n : ℕ} (f : Op R (Strand (Fin 2) n)) (a b : Strand (Fin 2) n) :
    coords n f (toFn n a) (toFn n b) = f (single b 1) a := by
  simp [coords, strandBasis, LinearMap.toMatrixAlgEquiv_apply]

theorem op_ext {n : ℕ} (f g : Op R (Strand (Fin 2) n))
    (h : ∀ a b, f (single b 1) a = g (single b 1) a) : f = g :=
  Finsupp.lhom_ext' fun b => LinearMap.ext_ring (Finsupp.ext fun a => h a b)

/-! ## One crossing -/

theorem map_entry {J K : Type*} (x y : K) (v : J →₀ R) (c : J) [Decidable (x = y)] :
    mapDomain (fun a => (a, x)) v (c, y) = if x = y then v c else 0 := by
  split_ifs with h
  · subst h
    exact Finsupp.mapDomain_apply_of_injective (f := fun a : J => (a, x)) (fun a b h => (Prod.mk.inj h).1) v c
  · exact Finsupp.mapDomain_of_notMem_range _ _ (by rintro ⟨a, ha⟩; exact h (Prod.mk.inj ha).2)

theorem map2_entry {J K L : Type*} (a c : J) (v : K × L →₀ R) (z : K) (w : L) [Decidable (a = c)] :
    mapDomain (fun p : K × L => ((a, p.1), p.2)) v ((c, z), w) = if a = c then v (z, w) else 0 := by
  split_ifs with h
  · subst h
    exact Finsupp.mapDomain_apply_of_injective (f := fun p : K × L => ((a, p.1), p.2))
      (fun p p' h => by simpa [Prod.ext_iff] using h) v (z, w)
  · exact Finsupp.mapDomain_of_notMem_range _ _ (by rintro ⟨p, hp⟩; simp at hp; exact h hp.1.1)

/-- **At two colours the coloured crossing is the Hecke crossing**, `R_J = r⁻¹ Ř` with `q = r²`. -/
theorem jonesOp_two (r : Rˣ) (p p' : Fin 2 × Fin 2) :
    jonesOp r 2 (single p 1) p' = ((r⁻¹ : Rˣ) : R) * rCheck ((r ^ 2 : Rˣ) : R) (((r ^ 2)⁻¹ : Rˣ) : R) p' p := by
  obtain ⟨k, l⟩ := p
  obtain ⟨i, j⟩ := p'
  rw [jonesOp, Finsupp.linearCombination_single, one_smul, Finsupp.finsetSum_apply]
  simp only [Fin.sum_univ_two, Finset.sum_range_succ, Finset.sum_range_zero, rCheck_apply]
  have e : ∀ a b : ℤ, zp r a * zp r b = zp r (a + b) := fun a b => by
    rw [zp, zp, zp, ← Units.val_mul, ← zpow_add]
  have e1 : ((r⁻¹ : Rˣ) : R) = zp r (-1) := by rw [zp, zpow_neg_one]
  have e2 : ((r ^ 2 : Rˣ) : R) = zp r 2 := rfl
  have e3 : (((r ^ 2)⁻¹ : Rˣ) : R) = zp r (-2) := by rw [zp, zpow_neg]; rfl
  rw [e1, e2, e3]
  fin_cases k <;> fin_cases l <;> fin_cases i <;> fin_cases j <;>
    simp [jonesCoef, sBinom, QuantumWeight.qBinom, mul_sub, e]

/-- `f ⊗ 1` in coordinates. -/
theorem up_entry {n : ℕ} (f : Op R (Strand (Fin 2) n)) (a c : Strand (Fin 2) n) (x z : Fin 2) :
    up f (single ((a, x) : Strand (Fin 2) n × Fin 2) 1) ((c, z) : Strand (Fin 2) n × Fin 2) =
      if x = z then f (single a 1) c else 0 := by
  refine (congrArg (fun v : Strand (Fin 2) n × Fin 2 →₀ R => v (c, z))
    (ampL_single (J := Strand (Fin 2) n) f a x)).trans ?_
  exact map_entry x z _ c

/-- `1 ⊗ g`, with `g` on the last two strands, in coordinates. -/
theorem lst2_entry {n : ℕ} (g : Op R (Fin 2 × Fin 2)) (a c : Strand (Fin 2) n) (x y z w : Fin 2)
    [Decidable (a = c)] :
    lst2 (n := n) g (single (((a, x), y) : (Strand (Fin 2) n × Fin 2) × Fin 2) 1)
        (((c, z), w) : (Strand (Fin 2) n × Fin 2) × Fin 2) =
      if a = c then g (single (x, y) 1) (z, w) else 0 := by
  refine (congrArg (fun v : (Strand (Fin 2) n × Fin 2) × Fin 2 →₀ R => v ((c, z), w))
    (last2_single (J := Strand (Fin 2) n) g a x y)).trans ?_
  exact map2_entry a c _ z w

theorem forall_castSucc_last {n : ℕ} (P : Fin (n + 1) → Prop) :
    (∀ k, P k) ↔ (∀ k : Fin n, P k.castSucc) ∧ P (Fin.last n) :=
  ⟨fun h => ⟨fun _ => h _, h _⟩, fun h k => Fin.lastCases h.2 h.1 k⟩

/-- **A crossing of the coloured trace at two colours is the crossing of the mass**, on any number of
strands. -/
theorem gen_entry {q qi c : R} (B : (Op R (Fin 2 × Fin 2))ˣ)
    (hB : ∀ p p', B.1 (single p 1) p' = c * rCheck q qi p' p) (n : ℕ) :
    ∀ (i : Fin n) (a b : Strand (Fin 2) (n + 1)),
      (gen B (n + 1) i).1 (single b 1) a = c * strandBraid q qi i (toFn (n + 1) a) (toFn (n + 1) b) := by
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i a b
    obtain ⟨⟨a, x⟩, y⟩ := (a : (Strand (Fin 2) n × Fin 2) × Fin 2)
    obtain ⟨⟨b, z⟩, w⟩ := (b : (Strand (Fin 2) n × Fin 2) × Fin 2)
    rw [strandBraid, braidAt, embedPair_apply]
    induction i using Fin.lastCases with
    | last =>
      rw [Fin.val_last, gen_last]
      refine (lst2_entry B.1 b a z w x y).trans ?_
      have h : (∀ k : Fin (n + 2), k ≠ (Fin.last n).castSucc → k ≠ (Fin.last n).succ →
          toFn (n + 2) (((a, x), y) : (Strand (Fin 2) n × Fin 2) × Fin 2) k =
            toFn (n + 2) (((b, z), w) : (Strand (Fin 2) n × Fin 2) × Fin 2) k) ↔ b = a := by
        rw [toFn_succ_succ, toFn_succ_succ]
        simp only [forall_castSucc_last, Fin.snoc_castSucc, Fin.snoc_last, Fin.succ_last]
        have h1 : ∀ k : Fin n, k.castSucc.castSucc ≠ (Fin.last n).castSucc := fun k h =>
          (Fin.castSucc_lt_last k).ne (Fin.castSucc_injective _ h)
        have h2 : ∀ k : Fin (n + 1), k.castSucc ≠ Fin.last (n + 1) := fun k => (Fin.castSucc_lt_last k).ne
        simp only [ne_eq, h1, h2, not_false_eq_true, not_true_eq_false, true_implies, false_implies, and_true,
          implies_true]
        rw [← funext_iff, (toFn n).injective.eq_iff, eq_comm]
      rw [if_congr h rfl rfl, mul_ite, mul_zero, hB, toFn_succ_succ, toFn_succ_succ]
      simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.succ_last]
    | cast i =>
      rw [gen_lt B n _ (by simpa using i.2.ne)]
      refine (up_entry (gen B (n + 1) i).1 ((b, z) : Strand (Fin 2) n × Fin 2) ((a, x) : Strand (Fin 2) n × Fin 2) w y).trans ?_
      have := ih i ((a, x) : Strand (Fin 2) n × Fin 2) ((b, z) : Strand (Fin 2) n × Fin 2)
      rw [strandBraid, braidAt, embedPair_apply] at this
      rw [this, ← mul_ite_zero, ← ite_and]
      congr 1
      have h : (w = y ∧ ∀ k : Fin (n + 1), k ≠ i.castSucc → k ≠ i.succ →
          toFn (n + 1) ((a, x) : Strand (Fin 2) n × Fin 2) k = toFn (n + 1) ((b, z) : Strand (Fin 2) n × Fin 2) k) ↔
          ∀ k : Fin (n + 2), k ≠ i.castSucc.castSucc → k ≠ i.castSucc.succ →
          toFn (n + 2) (((a, x), y) : (Strand (Fin 2) n × Fin 2) × Fin 2) k =
            toFn (n + 2) (((b, z), w) : (Strand (Fin 2) n × Fin 2) × Fin 2) k := by
        rw [forall_castSucc_last (n := n + 1), toFn_succ (n + 1), toFn_succ (n + 1)]
        simp only [Fin.snoc_castSucc, Fin.snoc_last, Fin.succ_castSucc, ne_eq, Fin.castSucc_inj,
          (Fin.castSucc_lt_last _).ne', not_false_eq_true, true_implies]
        rw [and_comm, eq_comm (a := w)]
      rw [if_congr h rfl rfl, toFn_succ (n + 1), toFn_succ (n + 1)]
      simp only [Fin.snoc_castSucc, Fin.succ_castSucc]

/-! ## Braids -/

open QOU.IwahoriHecke.BraidGroup QOU.IwahoriHecke.Balanced QOU.IwahoriHecke.JonesNormalisation
open QOU.IwahoriHecke.BraidTower QOU.IwahoriHecke.QuantumTrace QOU.IwahoriHecke.MarkovNormalized
open QOU.MathlibExt.IwahoriHecke (altProd_two altProd_three)

/-- The braid group in the presentation of the mass, `σᵢ ↦ σᵢ`. -/
def toMass (m : ℕ) : BraidGroup m →* BraidGroupN m :=
  PresentedGroup.toGroup (f := fun i : Fin m => braidGen (coxA m) i) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, h, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have e := braidGen_braid (coxA m) i j
      have h0 : i ≠ j := fun e => by subst e; omega
      have h1 : ¬ (i.val + 1 = j.val ∨ j.val + 1 = i.val) := by omega
      have h2 : ¬ (j.val + 1 = i.val ∨ i.val + 1 = j.val) := by omega
      rw [show coxA m i j = 2 by simp [coxA, h0, h1], show coxA m j i = 2 by
        simp [coxA, h0.symm, h2], altProd_two, altProd_two] at e
      rw [e]; group
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      have e := braidGen_braid (coxA m) i ⟨i + 1, h⟩
      have h0 : i ≠ ⟨i + 1, h⟩ := fun e => by have := congrArg Fin.val e; simp at this
      rw [show coxA m i ⟨i + 1, h⟩ = 3 by simp [coxA, h0], show coxA m ⟨i + 1, h⟩ i = 3 by
        simp [coxA, h0.symm], altProd_three, altProd_three] at e
      rw [mul_inv_eq_one]
      simpa [mul_assoc] using e)

@[simp] theorem toMass_σ (m : ℕ) (i : Fin m) : toMass m (σ i) = braidGen (coxA m) i :=
  PresentedGroup.toGroup.of _

theorem braidWritheZ_toMass (m : ℕ) (b : BraidGroup m) :
    braidWritheZ (toMass m b) = QOU.MathlibExt.MarkovMoveInvariance.writhe m b := by
  have h : (QOU.IwahoriHecke.JonesNormalisation.writhe (coxA m) coxA_symm).comp (toMass m) = exponentSum m :=
    PresentedGroup.ext fun i => by
      change QOU.IwahoriHecke.JonesNormalisation.writhe (coxA m) coxA_symm (toMass m (σ i)) = exponentSum m (σ i)
      rw [toMass_σ, writhe_braidGen, exponentSum_σ]
  exact congrArg Multiplicative.toAdd (DFunLike.congr_fun h b)

/-- The Hecke action of the mass, as operators on strand states. -/
noncomputable def massOp {q qi : R} (hqi : q * qi = 1) (m : ℕ) :
    BalancedHecke (coxA m) q →ₐ[R] Op R (Strand (Fin 2) (m + 1)) :=
  (coords (R := R) (m + 1)).symm.toAlgHom.comp (heckeActionN q qi hqi)

theorem massOp_entry {q qi : R} (hqi : q * qi = 1) (m : ℕ) (x : BalancedHecke (coxA m) q)
    (a b : Strand (Fin 2) (m + 1)) :
    massOp hqi m x (single b 1) a = heckeActionN q qi hqi x (toFn (m + 1) a) (toFn (m + 1) b) := by
  rw [← coords_apply]
  exact congrFun (congrFun ((coords (m + 1)).apply_symm_apply (heckeActionN q qi hqi x)) _) _

/-- The braid representation of the mass, as invertible operators. -/
noncomputable def massRep {q qi : R} (hqi : q * qi = 1) (m : ℕ) :
    BraidGroup m →* (Op R (Strand (Fin 2) (m + 1)))ˣ :=
  ((Units.map (massOp hqi m).toMonoidHom).comp (heckeRep (coxA m) hqi coxA_symm)).comp (toMass m)

/-- `massRep` rescaled by `c` per crossing. -/
noncomputable def scaledRep {q qi : R} (hqi : q * qi = 1) (c : Rˣ) (m : ℕ) :
    BraidGroup m →* (Op R (Strand (Fin 2) (m + 1)))ˣ where
  toFun b := Units.map (algebraMap R _).toMonoidHom (c ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m b) * massRep hqi m b
  map_one' := by simp [QOU.MathlibExt.MarkovMoveInvariance.writhe]
  map_mul' a b := by
    have h : ∀ (u : Rˣ) (x : (Op R (Strand (Fin 2) (m + 1)))ˣ),
        Commute (Units.map (algebraMap R (Op R (Strand (Fin 2) (m + 1)))).toMonoidHom u) x :=
      fun u x => Units.ext (Algebra.commutes _ _)
    rw [QOU.MathlibExt.MarkovMoveInvariance.writhe_mul, zpow_add, map_mul, map_mul, (h _ _).mul_mul_mul_comm]

/-- **The braid representation of the coloured trace at two colours is the one of the mass**, times
`r⁻¹` per crossing. -/
theorem rep_two (r : Rˣ) {q qi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R)) (m : ℕ) (b : BraidGroup m) :
    ((jonesEnh 2 r).rep m b).1 =
      (((r⁻¹) ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m b : Rˣ) : R) •
        massOp hqi m (heckeRep (coxA m) hqi coxA_symm (toMass m b)).1 := by
  have h : (jonesEnh 2 r).rep m = scaledRep hqi r⁻¹ m :=
    PresentedGroup.ext fun i => Units.ext <| by
      change ((jonesEnh 2 r).rep m (σ i)).1 = algebraMap R _
        (((r⁻¹) ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m (σ i) : Rˣ) : R) *
        massOp hqi m (heckeRep (coxA m) hqi coxA_symm (toMass m (σ i))).1
      rw [toMass_σ, heckeRep_braidGen_val, QOU.MathlibExt.MarkovMoveInvariance.writhe_σ, zpow_one,
        ← Algebra.smul_def]
      change (braidRep _ _ m (σ i)).1 = _
      rw [braidRep_σ]
      refine op_ext _ _ fun a b => ?_
      rw [LinearMap.smul_apply, Finsupp.smul_apply, massOp_entry, heckeActionN_sigma, smul_eq_mul]
      refine gen_entry _ (fun p p' => ?_) m i a b
      rw [jonesEnh_br, jonesOp_two, hq, hq']
  refine (congrArg Units.val (DFunLike.congr_fun h b)).trans ?_
  change algebraMap R _ _ * _ = _
  rw [← Algebra.smul_def]; rfl

/-! ## The trace -/

/-- The enhancement on `n` strands is diagonal. -/
theorem tens_single (g : Fin 2 → R) (n : ℕ) (b : Strand (Fin 2) n) :
    tens (Finsupp.linearCombination R fun i => single i (g i)) n (single b 1) =
      (∏ k, g (toFn n b k)) • single b 1 := by
  induction n with
  | zero => rw [Fin.prod_univ_zero, one_smul]; rfl
  | succ n ih =>
    obtain ⟨b, x⟩ := (b : Strand (Fin 2) n × Fin 2)
    rw [tens, Module.End.mul_apply, toFn_succ, Fin.prod_univ_castSucc]
    simp only [Fin.snoc_castSucc, Fin.snoc_last]
    have h1 : lst (Finsupp.linearCombination R fun i => single i (g i)) (single ((b, x) : Strand (Fin 2) n × Fin 2) (1 : R))
        = g x • single ((b, x) : Strand (Fin 2) n × Fin 2) 1 := by
      refine (ampR_single (J := Strand (Fin 2) n) _ b x).trans ?_
      rw [Finsupp.linearCombination_single, one_smul, Finsupp.mapDomain_single, Finsupp.smul_single, smul_eq_mul, mul_one]
    have h2 : up (tens (Finsupp.linearCombination R fun i => single i (g i)) n)
        (single ((b, x) : Strand (Fin 2) n × Fin 2) (1 : R)) =
        (∏ k, g (toFn n b k)) • single ((b, x) : Strand (Fin 2) n × Fin 2) 1 := by
      refine (ampL_single (J := Strand (Fin 2) n) _ b x).trans ?_
      rw [ih, Finsupp.mapDomain_smul, Finsupp.mapDomain_single]
    refine (congrArg _ h1).trans ?_
    rw [map_smul, h2, smul_smul, mul_comm]

/-- **The weighted trace at two colours**: the weight is `q⁻¹` per strand times the weight of the mass. -/
theorem tr_mul_tens (r : Rˣ) {q qi : R} (hq : q = ((r ^ 2 : Rˣ) : R)) (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R))
    {w : Fin 2 → R} (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (n : ℕ) (f : Op R (Strand (Fin 2) n)) :
    tr (f * tens (jonesMu r 2) n) = qi ^ n * ∑ b, (∏ k, w (toFn n b k)) * f (single b 1) b := by
  have hg : ∀ i : Fin 2, zp r (2 * (2 * (i : ℤ) - (2 : ℕ) + 1)) = qi * w i := by
    have e : zp r 2 = ((r ^ 2 : Rˣ) : R) := rfl
    have e' : zp r (-2) = (((r ^ 2)⁻¹ : Rˣ) : R) := by rw [zp, zpow_neg]; rfl
    intro i
    fin_cases i
    · simp [h0, hq', ← e']
    · have : qi * q ^ 2 = q := by
        rw [hq, hq', sq ((r ^ 2 : Rˣ) : R), ← mul_assoc, Units.inv_mul, one_mul]
      simp only [Fin.mk_one, h1, this]
      rw [hq, ← e]; norm_num
  rw [tr_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Module.End.mul_apply, jonesMu, tens_single (fun i : Fin 2 => zp r (2 * (2 * (i : ℤ) - (2 : ℕ) + 1))), map_smul,
    Finsupp.smul_apply, smul_eq_mul]
  simp only [hg, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, mul_assoc]

/-- The loop: one strand has weighted trace `[2] = q + q⁻¹`. -/
theorem tr_loop (r : Rˣ) {q qi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R)) {w : Fin 2 → R} (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) :
    tr (tens (jonesMu r 2) 1) = q + qi := by
  have h := tr_mul_tens r hq hq' h0 h1 1 1
  rw [one_mul] at h
  simp only [Module.End.one_apply, Finsupp.single_eq_same, mul_one] at h
  rw [h, (toFn 1).sum_comp fun a => ∏ k, w (a k), ← (Equiv.funUnique (Fin 1) (Fin 2)).symm.sum_comp, Fin.sum_univ_two]
  simp only [Fin.prod_univ_one, Equiv.funUnique_symm_apply, uniqueElim_const, h0, h1]
  linear_combination q * hqi

/-- The weighted trace of a braid at two colours is the site-weighted trace of the mass. -/
theorem tr_rep_two (r : Rˣ) {q qi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R)) {w : Fin 2 → R} (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (m : ℕ) (b : BraidGroup m) :
    tr (((jonesEnh 2 r).rep m b).1 * tens (jonesMu r 2) (m + 1)) =
      (((r⁻¹) ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m b : Rˣ) : R) *
        (qi ^ (m + 1) * qTrace q qi hqi w (heckeRep (coxA m) hqi coxA_symm (toMass m b)).1) := by
  rw [rep_two r hqi hq hq', smul_mul_assoc, map_smul, smul_eq_mul, tr_mul_tens r hq hq' h0 h1, qTrace,
    QOU.IwahoriHecke.MarkovPeel.trace_siteWeight_mul, ← (toFn (m + 1)).sum_comp]
  simp only [massOp_entry]

/-- **Two colours give the ring mass.** For every braid `b` on `m + 1` strands, over every commutative ring, with
`q = r²` and `1 + q²` invertible: the framing-corrected trace of `b` (the ring mass before the division by one
`[2] = q + q⁻¹` per component) is `[2]` times the coloured trace of `b` at dimension `2`. -/
theorem jonesFn_eq_colouredJones (r : Rˣ) {q qi wi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (m : ℕ) (b : BraidGroup m) :
    jonesFn q qi wi hqi w hw (toMass m b) = (q + qi) * colouredJones 2 r ⟨m, b⟩ := by
  have hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R) := by
    have : qi = ((r ^ 2)⁻¹ : Rˣ) * (q * qi) := by rw [← mul_assoc, hq, Units.inv_mul, one_mul]
    rw [this, hqi, mul_one]
  have hμ := tr_loop r hqi hq hq' h0 h1
  have hT := congrArg (fun f => tr (f * tens (jonesMu r 2) 1)) (jonesEnh_openInv 2 r m b)
  simp only [smul_mul_assoc, one_mul, map_smul, smul_eq_mul, hμ] at hT
  rw [mul_comm, ← hT, Enhanced.openInv, smul_mul_assoc, map_smul, jonesEnh_mu, ← tr_openTr,
    tr_rep_two r hqi hq hq' h0 h1, jonesFn, braidTrace, markovTr, braidWritheZ_toMass, jonesEnh_al, jonesEnh_be,
    one_zpow, mul_one]
  generalize qTrace q qi hqi w _ = t
  set e := QOU.MathlibExt.MarkovMoveInvariance.writhe m b
  have hA : ((strandFactor q qi wi hqi hw : Rˣ) : R) * wi = qi := by
    rw [val_strandFactor]; linear_combination qi * hw
  have hB : writheFactor q qi hqi = r⁻¹ ^ 4 := Units.ext <| by
    rw [val_writheFactor, hq', ← Units.val_pow_eq_pow_val]; congr 1; group
  have hC : ((writheFactor q qi hqi ^ e : Rˣ) : R) =
      (((r ^ (((2 : ℕ) : ℤ) ^ 2 - 1)) ^ (-e) : Rˣ) : R) * (((r⁻¹) ^ e : Rˣ) : R) := by
    rw [← Units.val_mul, hB]; congr 1
    rw [inv_pow, inv_zpow', inv_zpow', ← zpow_mul, ← zpow_natCast, ← zpow_mul, ← zpow_add]; congr 1; push_cast; ring
  rw [hC, Units.val_pow_eq_pow_val, smul_eq_mul]
  have hA' := congrArg (· ^ (m + 1)) hA
  simp only [mul_pow] at hA'
  linear_combination (((r ^ (((2 : ℕ) : ℤ) ^ 2 - 1)) ^ (-e) : Rˣ) : R) * (((r⁻¹) ^ e : Rˣ) : R) * t * hA'

end QOU.Torsion.ColouredTraceTwoColours
