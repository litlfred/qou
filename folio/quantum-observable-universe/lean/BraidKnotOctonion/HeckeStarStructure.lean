import BraidKnotOctonion.HeckeMarkovGns

/-!
# The conjugate-linear star of the Hecke tower, and the positive Markov trace

`R` is a commutative ring with an involution `c`, and `q` is a unit with `c(q) = q`. For `R = ℂ`, `c` is the complex conjugation and `q` is
real. With `c` the identity everything is linear.

* `starOp`, `starLim`: the anti-multiplicative `c`-semilinear map `*` of `H_n(q)` and of the limit `H_∞(q)` that fixes the generators.
* `starLim_unique`: it is the only such map on `H_∞(q)`.
* `act_star`: the operator of `x*` on `(R²)^{⊗(n+1)}` is the adjoint of the operator of `x` for the form `∑ₐ c(vₐ) wₐ`.
* `markovLim_star_mul`: `tr(x* y) = ∑ₐ κₐ ∑_c c((x eₐ)_c) (y eₐ)_c`, and `markovLim_star`: `tr(x*) = c(tr x)`.

*Proof.* The generators are symmetric for the bilinear form `∑ₐ vₐ wₐ` and their coefficients are fixed by `c`. The Markov trace is the
sum of the diagonal coefficients with weights `κₐ`, so `tr(x* y) = ∑ₐ κₐ ⟨eₐ, x* y eₐ⟩ = ∑ₐ κₐ ⟨x eₐ, y eₐ⟩`. ∎
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeStar

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem QOU.SchurWeyl.HeckeColimit
open QOU.SchurWeyl.HeckeMarkovGns QOU.SchurWeyl.HeckeColimitFamilyTrace QOU.SchurWeyl.HeckeLimitTraceUnique
open QOU.SchurWeyl.QuantumGLRing (Tensor braidEnd rhoGL_σ kSl2)
open QOU.SchurWeyl.QuantumGL (braidEnd_apply_word)
open QOU.SchurWeyl.SeparatedRing (act)
open QOU.SchurWeyl.TwoRow

universe u

variable {R : Type u} [CommRing R] (c : R →+* R) (q : Rˣ)

/-- `H_n(q)`. -/
abbrev Hn (n : ℕ) : Type u := Hecke R (q : R) ((q⁻¹ : Rˣ) : R) n

/-- `H_∞(q)`. -/
abbrev Hlim : Type u := HeckeLim R (q : R) ((q⁻¹ : Rˣ) : R)

theorem c_inv (hq : c q = q) : c ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) := by
  have h : (q : R) * c ((q⁻¹ : Rˣ) : R) = 1 := by rw [← map_one c, ← Units.mul_inv q, map_mul, hq]
  calc c ((q⁻¹ : Rˣ) : R) = ((q⁻¹ : Rˣ) : R) * ((q : R) * c ((q⁻¹ : Rˣ) : R)) := by rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = _ := by rw [h, mul_one]

section Level

variable (hq : c q = q) (n : ℕ)

/-- The star of `H_n(q)`, as a map to the opposite algebra. -/
noncomputable def starOp : Hn q n →+* (Hn q n)ᵐᵒᵖ :=
  letI : Algebra R (Hn q n)ᵐᵒᵖ := Algebra.compHom _ c
  (Hecke.lift R (q : R) ((q⁻¹ : Rˣ) : R) n (A := (Hn q n)ᵐᵒᵖ) (fun i => MulOpposite.op (Hecke.σ R _ _ n i))
    (fun i => MulOpposite.unop_injective (by
      have e : c ((q : R) - ((q⁻¹ : Rˣ) : R)) = (q : R) - ((q⁻¹ : Rˣ) : R) := by rw [map_sub, hq, c_inv c q hq]
      have e' : c ((q : R) * ((q⁻¹ : Rˣ) : R)) = (q : R) * ((q⁻¹ : Rˣ) : R) := by rw [map_mul, hq, c_inv c q hq]
      change Hecke.σ R _ _ n i * Hecke.σ R _ _ n i = c ((q : R) - ((q⁻¹ : Rˣ) : R)) • Hecke.σ R _ _ n i + c ((q : R) * ((q⁻¹ : Rˣ) : R)) • 1
      rw [e, e']
      exact Hecke.σ_quadratic R _ _ n i))
    (fun i hi => MulOpposite.unop_injective (by
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op]
      simpa only [mul_assoc] using Hecke.σ_braid R (q : R) ((q⁻¹ : Rˣ) : R) n i hi))
    (fun i j hij => MulOpposite.unop_injective (by
      simp only [MulOpposite.unop_mul, MulOpposite.unop_op]
      exact (Hecke.σ_commute R _ _ n i j hij).symm))).toRingHom

theorem starOp_σ (i : Fin n) : starOp c q hq n (Hecke.σ R _ _ n i) = MulOpposite.op (Hecke.σ R _ _ n i) := by
  letI : Algebra R (Hn q n)ᵐᵒᵖ := Algebra.compHom _ c
  exact Hecke.lift_σ R _ _ n _ _ _ _ i

theorem starOp_scalar (r : R) : starOp c q hq n (algebraMap R _ r) = MulOpposite.op (algebraMap R _ (c r)) := by
  letI : Algebra R (Hn q n)ᵐᵒᵖ := Algebra.compHom _ c
  exact (Hecke.lift R (q : R) ((q⁻¹ : Rˣ) : R) n (A := (Hn q n)ᵐᵒᵖ) _ _ _ _).commutes r

variable {q n} in
/-- Two ring homomorphisms on `H_n(q)` that agree on scalars and generators are equal. -/
theorem ringHom_ext {B : Type*} [Ring B] {f g : Hn q n →+* B} (h : ∀ r : R, f (algebraMap R _ r) = g (algebraMap R _ r))
    (h' : ∀ i, f (Hecke.σ R _ _ n i) = g (Hecke.σ R _ _ n i)) : f = g := RingHom.ext fun x => by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n)) := by
    rw [adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hx using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact h' i
  | algebraMap r => exact h r
  | add y z _ _ hy hz => rw [map_add, map_add, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, map_mul, hy, hz]

theorem incl_starOp (x : Hn q n) :
    starOp c q hq (n + 1) (heckeIncl R _ _ n x) = MulOpposite.op (heckeIncl R _ _ n (starOp c q hq n x).unop) := by
  refine RingHom.congr_fun (f := (starOp c q hq (n + 1)).comp (heckeIncl R (q : R) ((q⁻¹ : Rˣ) : R) n).toRingHom)
    (g := (RingHom.op (heckeIncl R (q : R) ((q⁻¹ : Rˣ) : R) n).toRingHom).comp (starOp c q hq n)) (ringHom_ext (fun r => ?_) fun i => ?_) x
  · change starOp c q hq (n + 1) (heckeIncl R _ _ n (algebraMap R _ r)) = MulOpposite.op (heckeIncl R _ _ n (starOp c q hq n _).unop)
    rw [AlgHom.commutes, starOp_scalar, starOp_scalar, MulOpposite.unop_op, AlgHom.commutes]
  · change starOp c q hq (n + 1) (heckeIncl R _ _ n (Hecke.σ R _ _ n i)) = MulOpposite.op (heckeIncl R _ _ n (starOp c q hq n _).unop)
    rw [starOp_σ, MulOpposite.unop_op, heckeIncl_σ, starOp_σ]

theorem inclLE_starOp (i j : ℕ) (hij : i ≤ j) (x : Hn q i) :
    starOp c q hq j (heckeInclLE R _ _ i j hij x) = MulOpposite.op (heckeInclLE R _ _ i j hij (starOp c q hq i x).unop) := by
  induction j, hij using Nat.le_induction with
  | base => rw [heckeInclLE_self]; rfl
  | succ n hn ih => rw [heckeInclLE_succ, AlgHom.comp_apply, incl_starOp, ih]; rfl

end Level

variable (hq : c q = q)

/-- **The star of `H_∞(q)`**: anti-multiplicative, `c`-semilinear, and the identity on the generators. -/
noncomputable def starLim : Hlim q →+* (Hlim q)ᵐᵒᵖ :=
  DirectLimit.Ring.lift (Hn q) (heckeF R (q : R) ((q⁻¹ : Rˣ) : R)) (Hlim q)ᵐᵒᵖ
    (fun n => (RingHom.op (ofLimₐ R (q : R) ((q⁻¹ : Rˣ) : R) n).toRingHom).comp (starOp c q hq n))
    (fun i j hij x => by
      change MulOpposite.op (ofLimₐ R _ _ j (starOp c q hq j (heckeInclLE R _ _ i j hij x)).unop) =
        MulOpposite.op (ofLimₐ R _ _ i (starOp c q hq i x).unop)
      rw [inclLE_starOp, MulOpposite.unop_op, ofLimₐ_comp])

theorem starLim_ofLim (n : ℕ) (x : Hn q n) :
    starLim c q hq (ofLimₐ R _ _ n x) = MulOpposite.op (ofLimₐ R _ _ n (starOp c q hq n x).unop) :=
  rfl

theorem starLim_scalar (r : R) : starLim c q hq (algebraMap R _ r) = MulOpposite.op (algebraMap R _ (c r)) := by
  rw [← (ofLimₐ R (q : R) ((q⁻¹ : Rˣ) : R) 0).commutes r, starLim_ofLim, starOp_scalar, MulOpposite.unop_op, AlgHom.commutes]

theorem starLim_gLim (n : ℕ) : starLim c q hq (gLim R _ _ n) = MulOpposite.op (gLim R _ _ n) := by
  rw [gLim, starLim_ofLim, starOp_σ, MulOpposite.unop_op]

theorem adjoin_gLim : Algebra.adjoin R (Set.range (gLim R (q : R) ((q⁻¹ : Rˣ) : R))) = ⊤ := by
  refine top_le_iff.1 fun x _ => ?_
  induction x using DirectLimit.induction with
  | _ n x =>
    change ofLimₐ R _ _ n x ∈ _
    have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) n)) := by
      rw [adjoin_range_σ_eq_top]; exact Algebra.mem_top
    refine (Algebra.adjoin_le (S := (Algebra.adjoin R (Set.range (gLim R (q : R) ((q⁻¹ : Rˣ) : R)))).comap (ofLimₐ R _ _ n)) ?_) hx
    rintro _ ⟨i, rfl⟩
    exact Algebra.subset_adjoin ⟨i, gLim_eq R _ _ i n i.2⟩

/-- Two ring homomorphisms on `H_∞(q)` that agree on scalars and generators are equal. -/
theorem ringHom_ext_lim {B : Type*} [Ring B] {f g : Hlim q →+* B} (h : ∀ r : R, f (algebraMap R _ r) = g (algebraMap R _ r))
    (h' : ∀ i, f (gLim R _ _ i) = g (gLim R _ _ i)) : f = g := RingHom.ext fun x => by
  have hx : x ∈ Algebra.adjoin R (Set.range (gLim R (q : R) ((q⁻¹ : Rˣ) : R))) := by rw [adjoin_gLim]; exact Algebra.mem_top
  induction hx using Algebra.adjoin_induction with
  | mem y hy => obtain ⟨i, rfl⟩ := hy; exact h' i
  | algebraMap r => exact h r
  | add y z _ _ hy hz => rw [map_add, map_add, hy, hz]
  | mul y z _ _ hy hz => rw [map_mul, map_mul, hy, hz]

theorem starLim_starLim (hc : ∀ r, c (c r) = r) (x : Hlim q) : (starLim c q hq (starLim c q hq x).unop).unop = x := by
  let f : Hlim q →+* Hlim q :=
    { toFun := fun x => (starLim c q hq (starLim c q hq x).unop).unop
      map_one' := by rw [map_one, MulOpposite.unop_one, map_one, MulOpposite.unop_one]
      map_mul' := fun x y => by rw [map_mul, MulOpposite.unop_mul, map_mul, MulOpposite.unop_mul]
      map_zero' := by rw [map_zero, MulOpposite.unop_zero, map_zero, MulOpposite.unop_zero]
      map_add' := fun x y => by rw [map_add, MulOpposite.unop_add, map_add, MulOpposite.unop_add] }
  refine RingHom.congr_fun (f := f) (g := RingHom.id _) (ringHom_ext_lim q (fun r => ?_) fun i => ?_) x
  · change (starLim c q hq (starLim c q hq (algebraMap R _ r)).unop).unop = algebraMap R _ r
    rw [starLim_scalar, MulOpposite.unop_op, starLim_scalar, hc]; rfl
  · change (starLim c q hq (starLim c q hq (gLim R _ _ i)).unop).unop = gLim R _ _ i
    rw [starLim_gLim, MulOpposite.unop_op, starLim_gLim]; rfl

/-- **The star is determined by its values on the generators.** -/
theorem starLim_unique (s : Hlim q → Hlim q) (h1 : s 1 = 1) (hadd : ∀ x y, s (x + y) = s x + s y) (hsm : ∀ (r : R) x, s (r • x) = c r • s x)
    (hmul : ∀ x y, s (x * y) = s y * s x) (hg : ∀ n, s (gLim R _ _ n) = gLim R _ _ n) (x : Hlim q) : s x = (starLim c q hq x).unop := by
  let f : Hlim q →+* (Hlim q)ᵐᵒᵖ :=
    { toFun := fun x => MulOpposite.op (s x)
      map_one' := by rw [h1]; rfl
      map_mul' := fun x y => by rw [hmul]; rfl
      map_zero' := by rw [← zero_smul R (1 : Hlim q), hsm, map_zero, zero_smul]; rfl
      map_add' := fun x y => by rw [hadd]; rfl }
  have e : f = starLim c q hq := ringHom_ext_lim q (fun r => by
    rw [starLim_scalar]
    change MulOpposite.op (s _) = _
    rw [Algebra.algebraMap_eq_smul_one, hsm, h1, Algebra.algebraMap_eq_smul_one]) fun i => by
    rw [starLim_gLim]; exact congrArg MulOpposite.op (hg i)
  exact congrArg MulOpposite.unop (RingHom.congr_fun e x)

/-- **The operator of `x*` is the adjoint of the operator of `x`** for the form `∑ₐ c(vₐ) wₐ`. -/
theorem act_star (m : ℕ) (x : Hn q m) (v w : Tensor R 2 (m + 1)) :
    ∑ a, c (act 2 m q x v a) * w a = ∑ a, c (v a) * act 2 m q (starOp c q hq m x).unop w a := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R (q : R) ((q⁻¹ : Rˣ) : R) m)) := by
    rw [adjoin_range_σ_eq_top]; exact Algebra.mem_top
  induction hx using Algebra.adjoin_induction generalizing v w with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    have e : act 2 m q (Hecke.σ R _ _ m i) = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) i := rhoGL_σ _ _ _ m i
    rw [starOp_σ, MulOpposite.unop_op, e]
    have k : ∀ a, c (braidEnd (q : R) ((q⁻¹ : Rˣ) : R) i v a) = braidEnd (q : R) ((q⁻¹ : Rˣ) : R) i (fun b => c (v b)) a := fun a => by
      rw [braidEnd_apply_word, braidEnd_apply_word]
      split_ifs <;> simp only [map_mul, map_add, map_sub, hq, c_inv c q hq, map_zero]
    simp only [k]
    exact braidEnd_symm _ _ i _ w
  | algebraMap r =>
    rw [starOp_scalar, MulOpposite.unop_op]
    simp only [Algebra.algebraMap_eq_smul_one, map_smul, map_one]
    refine Finset.sum_congr rfl fun a _ => ?_
    change c (r * v a) * w a = c (v a) * (c r * w a)
    rw [map_mul]; ring
  | add y z _ _ hy hz =>
    rw [map_add, map_add, MulOpposite.unop_add, map_add]
    simp only [LinearMap.add_apply, Pi.add_apply, map_add, add_mul, mul_add, Finset.sum_add_distrib]
    rw [hy, hz]
  | mul y z _ _ hy hz =>
    rw [map_mul, map_mul, MulOpposite.unop_mul, map_mul]
    simp only [Module.End.mul_apply]
    rw [hy, hz]

variable (u : Rˣ) (hu : (u : R) = (q : R) + ((q⁻¹ : Rˣ) : R))

/-- **`tr (x* y) = ∑ₐ κₐ ⟨x eₐ, y eₐ⟩`** at every level. -/
theorem markovLim_star_mul (n : ℕ) (x y : Hn q n) :
    markovLim q u hu ((starLim c q hq (ofLimₐ R _ _ n x)).unop * ofLimₐ R _ _ n y) =
      ∑ a, kappa q u a * ∑ b, c (act 2 n q x (Pi.single a 1) b) * act 2 n q y (Pi.single a 1) b := by
  rw [starLim_ofLim, MulOpposite.unop_op, ← map_mul, markovLim_ofLim, markovFamily_apply]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [act_star c q hq, map_mul, Module.End.mul_apply]
  congr 1
  rw [Finset.sum_eq_single a (fun b _ hb => by rw [Pi.single_eq_of_ne hb, map_zero, zero_mul]) (fun h => absurd (Finset.mem_univ a) h),
    Pi.single_eq_same, map_one, one_mul]

include hq hu in
theorem c_kappa {n : ℕ} (a : Fin n → Fin 2) : c (kappa q u a) = kappa q u a := by
  have hcu : c u = u := by rw [hu, map_add, hq, c_inv c q hq]
  rw [kappa, map_prod]
  refine Finset.prod_congr rfl fun k _ => ?_
  rw [map_mul, c_inv c u hcu, kSl2]
  split_ifs <;> simp only [hq, c_inv c q hq]

/-- The trace is hermitian. -/
theorem markovLim_star (x : Hlim q) : markovLim q u hu (starLim c q hq x).unop = c (markovLim q u hu x) := by
  induction x using DirectLimit.induction with
  | _ n x =>
    change markovLim q u hu (starLim c q hq (ofLimₐ R _ _ n x)).unop = c (markovLim q u hu (ofLimₐ R _ _ n x))
    have h := markovLim_star_mul c q hq u hu n x 1
    rw [map_one, mul_one] at h
    rw [h, markovLim_ofLim, markovFamily_apply, map_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [map_mul, c_kappa c q hq u hu, map_one, Module.End.one_apply]
    congr 1
    rw [Finset.sum_eq_single a (fun b _ hb => by rw [Pi.single_eq_of_ne hb, mul_zero]) (fun h => absurd (Finset.mem_univ a) h),
      Pi.single_eq_same, mul_one]

end QOU.SchurWeyl.HeckeStar
