import BraidKnotOctonion.MassTraceMarkovClass
import MathlibExt.KashaevJones.ColouredJones

/-!
# Two colours of the coloured trace give the ring mass

`colouredJones N r b` is the coloured trace of a braid `b` at dimension `N` (coloured Jones polynomial, `s = r²`,
value `1` on the unknot). `jonesFn` is the framing-corrected Markov trace of `def:mass-identity`, before it is
divided by one loop `[2] = q + q⁻¹` per component of the closed braid.

* `jonesOp_two`: at `N = 2` the crossing of the coloured trace is `r⁻¹` times the Hecke crossing of the mass, with
  `q = r²`, in the same basis.
* `mat_rep`: so the two braid representations agree up to `r⁻¹` per crossing, on any number of strands.
* `jonesFn_eq_colouredJones`: for every braid, `jonesFn b = [2] · colouredJones 2 r b`.
* `massClass_eq_colouredJones`: the same for the mass of a braid class.
* `mass_eq_colouredJones`: if the closure of `b` has `n + 1` components, its mass is the two-dimensional coloured
  trace divided by `[2]ⁿ`. For a knot the mass is the coloured trace at `N = 2`.

*Why.* Both numbers are full traces of a braid representation on `V^{⊗(m+1)}`, `dim V = 2`, weighted by a diagonal
operator. The crossings agree up to `r⁻¹`, the weights agree up to `q⁻¹` per strand, and the two framing
corrections, `r⁻³` and `q⁻² = r⁻⁴` per crossing, differ by the same `r⁻¹`. ∎

Everything holds over a commutative ring in which `q = r²` and `1 + q²` are units. No measured value enters.

-- Ref: [murakami-murakami2001] §2, Lemma 4.5 (the coloured trace)
-- Ref: [jones1987] the Markov trace
-/

set_option autoImplicit false
-- Strand states are read both as nested pairs and as functions.
set_option backward.isDefEq.respectTransparency false

namespace QOU.MassTheory.ColouredTraceRingMass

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

/-- The matrix of an operator in the strand basis. -/
noncomputable def mat {n : ℕ} (f : Op R (Strand (Fin 2) n)) : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R :=
  Matrix.of fun a b => f (single ((toFn n).symm b) 1) ((toFn n).symm a)

theorem mat_apply {n : ℕ} (f : Op R (Strand (Fin 2) n)) (a b : Strand (Fin 2) n) :
    mat f (toFn n a) (toFn n b) = f (single b 1) a := by
  simp [mat]

theorem mat_ext {n : ℕ} (f : Op R (Strand (Fin 2) n)) (M : Matrix (Fin n → Fin 2) (Fin n → Fin 2) R)
    (h : ∀ a b, f (single b 1) a = M (toFn n a) (toFn n b)) : mat f = M := by
  ext a b
  obtain ⟨a, rfl⟩ := (toFn n).surjective a
  obtain ⟨b, rfl⟩ := (toFn n).surjective b
  rw [mat_apply, h]

theorem mat_mul {n : ℕ} (f g : Op R (Strand (Fin 2) n)) : mat (f * g) = mat f * mat g := by
  refine mat_ext _ _ fun a b => ?_
  rw [mul_single_apply, Matrix.mul_apply, ← (toFn n).sum_comp]
  exact Finset.sum_congr rfl fun c _ => by rw [mat_apply, mat_apply, mul_comm]

theorem mat_one {n : ℕ} : mat (1 : Op R (Strand (Fin 2) n)) = 1 := by
  refine mat_ext _ _ fun a b => ?_
  classical
  rw [Module.End.one_apply, Finsupp.single_apply, Matrix.one_apply]
  simp [(toFn n).injective.eq_iff, eq_comm]

theorem mat_smul {n : ℕ} (c : R) (f : Op R (Strand (Fin 2) n)) : mat (c • f) = c • mat f := rfl

theorem trace_mat {n : ℕ} (f : Op R (Strand (Fin 2) n)) : (mat f).trace = tr f := by
  rw [Matrix.trace, tr_apply, ← (toFn n).sum_comp]
  exact Finset.sum_congr rfl fun a _ => mat_apply f a a

/-! ## One crossing -/

theorem map_entry {J K : Type*} [DecidableEq J] (x y : K) (v : J →₀ R) (c : J) [Decidable (x = y)] :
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
  classical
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
theorem mat_gen {q qi c : R} (B : (Op R (Fin 2 × Fin 2))ˣ)
    (hB : ∀ p p', B.1 (single p 1) p' = c * rCheck q qi p' p) (n : ℕ) :
    ∀ i : Fin n, mat (gen B (n + 1) i).1 = c • strandBraid q qi i := by
  classical
  induction n with
  | zero => exact fun i => i.elim0
  | succ n ih =>
    intro i
    refine mat_ext _ _ fun a b => ?_
    obtain ⟨⟨a, x⟩, y⟩ := (a : (Strand (Fin 2) n × Fin 2) × Fin 2)
    obtain ⟨⟨b, z⟩, w⟩ := (b : (Strand (Fin 2) n × Fin 2) × Fin 2)
    rw [Matrix.smul_apply, smul_eq_mul, strandBraid, braidAt, embedPair_apply]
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
      have := congrFun (congrFun (ih i) (toFn (n + 1) ((a, x) : Strand (Fin 2) n × Fin 2)))
        (toFn (n + 1) ((b, z) : Strand (Fin 2) n × Fin 2))
      rw [mat_apply, Matrix.smul_apply, smul_eq_mul, strandBraid, braidAt, embedPair_apply] at this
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

/-- The matrix of an invertible operator. -/
noncomputable def matU (n : ℕ) : (Op R (Strand (Fin 2) n))ˣ →* (Matrix (Fin n → Fin 2) (Fin n → Fin 2) R)ˣ :=
  Units.map { toFun := mat, map_one' := mat_one, map_mul' := mat_mul }

/-- The braid representation of the mass, as invertible matrices. -/
noncomputable def massRep {q qi : R} (hqi : q * qi = 1) (m : ℕ) :
    BraidGroup m →* (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R)ˣ :=
  ((Units.map (heckeActionN q qi hqi).toMonoidHom).comp (heckeRep (coxA m) hqi coxA_symm)).comp (toMass m)

/-- `massRep` rescaled by `c` per crossing. -/
noncomputable def scaledRep {q qi : R} (hqi : q * qi = 1) (c : Rˣ) (m : ℕ) :
    BraidGroup m →* (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R)ˣ where
  toFun b := Units.map (algebraMap R _).toMonoidHom (c ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m b) * massRep hqi m b
  map_one' := by simp [QOU.MathlibExt.MarkovMoveInvariance.writhe]
  map_mul' a b := by
    have h : ∀ (u : Rˣ) (x : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R)ˣ),
        Commute (Units.map (algebraMap R (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) R)).toMonoidHom u) x :=
      fun u x => Units.ext (Algebra.commutes _ _)
    rw [QOU.MathlibExt.MarkovMoveInvariance.writhe_mul, zpow_add, map_mul, map_mul, (h _ _).mul_mul_mul_comm]

/-- **The braid representation of the coloured trace at two colours is the one of the mass**, times
`r⁻¹` per crossing. -/
theorem mat_rep (r : Rˣ) {q qi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R)) (m : ℕ) (b : BraidGroup m) :
    mat ((jonesEnh 2 r).rep m b).1 =
      (((r⁻¹) ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m b : Rˣ) : R) •
        heckeActionN q qi hqi (heckeRep (coxA m) hqi coxA_symm (toMass m b)).1 := by
  have h : (matU (m + 1)).comp ((jonesEnh 2 r).rep m) = scaledRep hqi r⁻¹ m :=
    PresentedGroup.ext fun i => Units.ext <| by
      change mat ((jonesEnh 2 r).rep m (σ i)).1 = algebraMap R _
        (((r⁻¹) ^ QOU.MathlibExt.MarkovMoveInvariance.writhe m (σ i) : Rˣ) : R) *
        heckeActionN q qi hqi (heckeRep (coxA m) hqi coxA_symm (toMass m (σ i))).1
      rw [toMass_σ, heckeRep_braidGen_val, heckeActionN_sigma,
        QOU.MathlibExt.MarkovMoveInvariance.writhe_σ, zpow_one, ← Algebra.smul_def]
      change mat (braidRep _ _ m (σ i)).1 = _
      rw [braidRep_σ]
      refine mat_gen _ (fun p p' => ?_) m i
      rw [jonesEnh_br, jonesOp_two, hq, hq']
  have := congrArg Units.val (DFunLike.congr_fun h b)
  refine this.trans ?_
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

theorem mat_tens (r : Rˣ) {q qi : R} (hq : q = ((r ^ 2 : Rˣ) : R)) (hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R))
    {w : Fin 2 → R} (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (n : ℕ) :
    mat (tens (jonesMu r 2) n) = qi ^ n • siteWeight w := by
  classical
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
  refine mat_ext _ _ fun a b => ?_
  rw [jonesMu, tens_single (fun i : Fin 2 => zp r (2 * (2 * (i : ℤ) - (2 : ℕ) + 1)))]
  simp only [hg, Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, Finsupp.smul_apply,
    Finsupp.single_apply, smul_eq_mul, Matrix.smul_apply, siteWeight, Matrix.diagonal_apply, (toFn n).injective.eq_iff]
  by_cases h : a = b
  · subst h; simp
  · simp [h, Ne.symm h]

/-- **Two colours give the ring mass.** For every braid `b` on `m + 1` strands, over every commutative ring, with
`q = r²` and `1 + q²` invertible: the framing-corrected trace of `b` (the ring mass before the division by one
`[2] = q + q⁻¹` per component) is `[2]` times the coloured trace of `b` at dimension `2`. -/
theorem jonesFn_eq_colouredJones (r : Rˣ) {q qi wi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (m : ℕ) (b : BraidGroup m) :
    jonesFn q qi wi hqi w hw (toMass m b) = (q + qi) * colouredJones 2 r ⟨m, b⟩ := by
  have hq' : qi = (((r ^ 2)⁻¹ : Rˣ) : R) := by
    have : qi = ((r ^ 2)⁻¹ : Rˣ) * (q * qi) := by rw [← mul_assoc, hq, Units.inv_mul, one_mul]
    rw [this, hqi, mul_one]
  have hμ : tr (tens (jonesMu r 2) 1) = q + qi := by
    rw [← trace_mat, mat_tens r hq hq' h0 h1, Matrix.trace_smul, siteWeight, Matrix.trace_diagonal]
    have : ∑ a : Fin 1 → Fin 2, ∏ k, w (a k) = 1 + q ^ 2 := by
      rw [← (Equiv.funUnique (Fin 1) (Fin 2)).symm.sum_comp, Fin.sum_univ_two]; simp [h0, h1]
    rw [this, smul_eq_mul]; linear_combination q * hqi
  have hT := congrArg (fun f => tr (f * tens (jonesMu r 2) 1)) (jonesEnh_openInv 2 r m b)
  simp only [smul_mul_assoc, one_mul, map_smul, smul_eq_mul, hμ] at hT
  rw [mul_comm, ← hT, Enhanced.openInv, smul_mul_assoc, map_smul, jonesEnh_mu, ← tr_openTr, ← trace_mat, mat_mul,
    mat_rep r hqi hq hq', mat_tens r hq hq' h0 h1, jonesFn, braidTrace, markovTr, qTrace, braidWritheZ_toMass,
    jonesEnh_al, jonesEnh_be, one_zpow, mul_one, smul_mul_assoc, mul_smul_comm, Matrix.trace_smul, Matrix.trace_smul,
    Matrix.trace_mul_comm (siteWeight w)]
  generalize Matrix.trace (_ * siteWeight w) = t
  set e := QOU.MathlibExt.MarkovMoveInvariance.writhe m b
  have hA : ((strandFactor q qi wi hqi hw : Rˣ) : R) * wi = qi := by
    rw [val_strandFactor]; linear_combination qi * hw
  have hB : writheFactor q qi hqi = r⁻¹ ^ 4 := Units.ext <| by
    rw [val_writheFactor, hq', ← Units.val_pow_eq_pow_val]; congr 1; group
  have hC : ((writheFactor q qi hqi ^ e : Rˣ) : R) =
      (((r ^ (((2 : ℕ) : ℤ) ^ 2 - 1)) ^ (-e) : Rˣ) : R) * (((r⁻¹) ^ e : Rˣ) : R) := by
    rw [← Units.val_mul, hB]; congr 1
    rw [inv_pow, inv_zpow', inv_zpow', ← zpow_mul, ← zpow_natCast, ← zpow_mul, ← zpow_add]; congr 1; push_cast; ring
  rw [hC, Units.val_pow_eq_pow_val, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  have hA' := congrArg (· ^ (m + 1)) hA
  simp only [mul_pow] at hA'
  linear_combination (((r ^ (((2 : ℕ) : ℤ) ^ 2 - 1)) ^ (-e) : Rˣ) : R) * (((r⁻¹) ^ e : Rˣ) : R) * t * hA'

/-- **The mass of a braid class is the coloured trace at two colours**, times `[2]`. -/
theorem massClass_eq_colouredJones (r : Rˣ) {q qi wi : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (m : ℕ) (b : BraidGroup m) :
    QOU.Torsion.MassTraceMarkovClass.massClass q qi wi hqi w hw h0 h1
        (QOU.MathlibExt.MarkovMoves.classOf QOU.Torsion.MassTraceMarkovClass.artinTower ⟨m, toMass m b⟩) =
      (q + qi) * colouredJones 2 r ⟨m, b⟩ :=
  jonesFn_eq_colouredJones r hqi hq hw h0 h1 m b

/-- **The ring mass.** With one division by `[2]` for each of the `n + 1` components of the closed braid, the mass is
the coloured trace at two colours divided by `[2]ⁿ`; here `u = [2]⁻¹`. For a knot, `n = 0`, it is the coloured trace. -/
theorem mass_eq_colouredJones (r : Rˣ) {q qi wi u : R} (hqi : q * qi = 1) (hq : q = ((r ^ 2 : Rˣ) : R))
    {w : Fin 2 → R} (hw : (1 + q ^ 2) * wi = 1) (h0 : w 0 = 1) (h1 : w 1 = q ^ 2) (hu : (q + qi) * u = 1)
    (m n : ℕ) (b : BraidGroup m) :
    u ^ (n + 1) * jonesFn q qi wi hqi w hw (toMass m b) = u ^ n * colouredJones 2 r ⟨m, b⟩ := by
  rw [jonesFn_eq_colouredJones r hqi hq hw h0 h1 m b]
  linear_combination (u ^ n * colouredJones 2 r ⟨m, b⟩) * hu

end QOU.MassTheory.ColouredTraceRingMass
