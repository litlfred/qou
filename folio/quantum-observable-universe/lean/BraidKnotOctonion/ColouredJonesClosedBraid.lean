import BraidKnotOctonion.EnhancedClosureValue
import MathlibExt.KashaevJones.LHopital
import QOU.MassTheory.ColouredJonesIntegralHolonomic

/-!
# The coloured Jones polynomial of a braid is that of its closed diagram

For every colour `d` and every braid word `ℓs`, the unnormalised coloured Jones polynomial of the braid, defined as the full
trace of the enhanced Yang–Baxter operator `S_J` on `(ℤ[T^{±1}]^{d+1})^{⊗ n}`, equals the coloured Jones polynomial `cj` of
the closed diagram, defined as a state sum over the diagram with the entries of the `R`-matrix of quantum `sl₂`
(`unnorm_eq_cj`). The variables are matched by `q = T²`.

*Why it holds.* The two `R`-matrices are the same up to a change of basis. Write `{k} = T^{2k} - T^{-2k}`,
`{k}! = {1}⋯{k}`. Reverse the order of the basis, `v_k ↦ v_{d-k}`, and rescale by `g(k) = T^{-k²} {k}! {d-k}!`: this carries
the operator `R_J` of Murakami–Murakami to `Ř` (`rz_gauge`), and `μ_J` to the turn weights. A change of basis on `V` acts by
conjugation on `V^{⊗ n}`, so the trace does not see it; and the state sum of a closed braid is the trace
(`normValue_eq_tr`).

-- Ref: [murakami-murakami2001] §3
-/

namespace MathlibExt.KashaevJones

open Finset LaurentPolynomial PLDiagram QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance
open Finsupp (single mapDomain linearCombination linearCombination_single)
open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.Mass.QuantumSl2.LinkDiagramRing
open QOU.Mass.QuantumSl2.StateSumHolonomic

/-! ### Operators -/

section Operators

variable {R : Type*} [CommRing R] {N : ℕ}

theorem jonesOp_entry (r : Rˣ) (p : Fin N × Fin N) (i j : Fin N) :
    jonesOp r N (single p 1) (i, j) =
      ∑ n ∈ range N, if (p.2 : ℕ) = i + n ∧ (j : ℕ) = p.1 + n then jonesCoef r N i j n else 0 := by
  rw [jonesOp, linearCombination_single, one_smul, Finsupp.finset_sum_apply, sum_eq_single i, Finsupp.finset_sum_apply,
    sum_eq_single j, Finsupp.finset_sum_apply]
  · exact sum_congr rfl fun n _ => by split_ifs <;> simp
  · intro j' _ hj
    rw [Finsupp.finset_sum_apply]
    refine sum_eq_zero fun n _ => ?_
    split_ifs
    · exact Finsupp.single_eq_of_ne fun h => hj (Prod.mk.inj h).2.symm
    · rfl
  · intro h; exact absurd (mem_univ _) h
  · intro i' _ hi
    rw [Finsupp.finset_sum_apply]
    refine sum_eq_zero fun j' _ => ?_
    rw [Finsupp.finset_sum_apply]
    refine sum_eq_zero fun n _ => ?_
    split_ifs
    · exact Finsupp.single_eq_of_ne fun h => hi (Prod.mk.inj h).1.symm
    · rfl
  · intro h; exact absurd (mem_univ _) h

variable (g : Fin N → Rˣ)

/-- Reverse the basis and rescale: `e_k ↦ g(d-k) e_{d-k}`. -/
noncomputable def flipU : (Op R (Fin N))ˣ where
  val := linearCombination R fun k => single k.rev (g k.rev : R)
  inv := linearCombination R fun k => single k.rev (((g k)⁻¹ : Rˣ) : R)
  val_inv := op_ext fun k => by
    rw [Module.End.mul_apply, linearCombination_single, one_smul, linearCombination_single, Finsupp.smul_single, Fin.rev_rev,
      smul_eq_mul, Units.inv_mul, Module.End.one_apply]
  inv_val := op_ext fun k => by
    rw [Module.End.mul_apply, linearCombination_single, one_smul, linearCombination_single, Finsupp.smul_single, Fin.rev_rev,
      smul_eq_mul, Units.mul_inv, Module.End.one_apply]

theorem flipU_apply (v : Fin N →₀ R) (k : Fin N) : (flipU g).1 v k = g k * v k.rev := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
  | single i c =>
    change linearCombination R (fun k : Fin N => single k.rev (g k.rev : R)) (single i c) k = _
    rw [linearCombination_single, Finsupp.smul_single, smul_eq_mul, Finsupp.single_apply, Finsupp.single_apply]
    by_cases h : i = k.rev
    · subst h; rw [if_pos (Fin.rev_rev k), if_pos rfl, Fin.rev_rev, mul_comm]
    · rw [if_neg fun h' => h (by rw [← h', Fin.rev_rev]), if_neg h, mul_zero]

theorem flipU_tensor (B : Op R (Fin N × Fin N)) (x x' y y' : Fin N) :
    ((twU (flipU g) 1).1 * B * ((twU (flipU g) 1)⁻¹).1) (single (x, x') 1) (y, y') =
      g y * g y' * (((g x)⁻¹ : Rˣ) : R) * (((g x')⁻¹ : Rˣ) : R) * B (single (x.rev, x'.rev) 1) (y.rev, y'.rev) := by
  have h1 : ((twU (flipU g) 1)⁻¹).1 (single (x, x') 1) =
      ((((g x)⁻¹ : Rˣ) : R) * (((g x')⁻¹ : Rˣ) : R)) • single (x.rev, x'.rev) 1 := by
    rw [twU_inv, mul_one, Module.End.mul_apply, ampL_single]
    have e : ∀ k : Fin N, ((flipU g)⁻¹).1 (single k 1) = single k.rev (((g k)⁻¹ : Rˣ) : R) := fun k => by
      change linearCombination R (fun k : Fin N => single k.rev (((g k)⁻¹ : Rˣ) : R)) (single k 1) = _
      rw [linearCombination_single, one_smul]
    rw [e, Finsupp.mapDomain_single, ← mul_one (((g x)⁻¹ : Rˣ) : R), ← smul_eq_mul, ← Finsupp.smul_single, map_smul,
      ampR_single, e, Finsupp.mapDomain_single]
    simp only [Finsupp.smul_single, smul_eq_mul, mul_one]
  have h2 : ∀ v : Fin N × Fin N →₀ R, (twU (flipU g) 1).1 v (y, y') = g y * g y' * v (y.rev, y'.rev) := by
    intro v
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add u v hu hv => rw [map_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply, mul_add]
    | single p c =>
      obtain ⟨a, b⟩ := p
      have e : (single (a, b) c : Fin N × Fin N →₀ R) = tp (single a c) (single b 1) := by rw [tp_single, mul_one]
      rw [e, twU_val, mul_one, Module.End.mul_apply]
      have hR : ampR (J := Fin N) (flipU g).1 (tp (single a c) (single b 1)) = tp (single a c) ((flipU g).1 (single b 1)) := by
        rw [tp_single, mul_one, ← mul_one c, ← smul_eq_mul, ← Finsupp.smul_single, map_smul, ampR_single,
          ← Finsupp.smul_single, map_smul, LinearMap.smul_apply]
        congr 1
        change _ = tp (single a 1) (linearCombination R (fun k : Fin N => single k.rev (g k.rev : R)) (single b 1))
        change mapDomain _ (linearCombination R (fun k : Fin N => single k.rev (g k.rev : R)) (single b 1)) = _
        rw [linearCombination_single, one_smul, Finsupp.mapDomain_single, tp_single, one_mul]
      rw [hR]
      change ampL (flipU g).1 (tp (single a c) (linearCombination R (fun k : Fin N => single k.rev (g k.rev : R))
        (single b 1))) (y, y') = _
      rw [linearCombination_single, one_smul, tp_single, ← mul_one (c * _), ← smul_eq_mul, ← Finsupp.smul_single, map_smul,
        ampL_single, tp_single, mul_one, Finsupp.smul_apply]
      change _ • mapDomain _ (linearCombination R (fun k : Fin N => single k.rev (g k.rev : R)) (single a 1)) (y, y') = _
      rw [linearCombination_single, one_smul, Finsupp.mapDomain_single, Finsupp.single_apply, Finsupp.single_apply,
        smul_eq_mul]
      by_cases h : a = y.rev ∧ b = y'.rev
      · obtain ⟨rfl, rfl⟩ := h
        rw [if_pos (by rw [Fin.rev_rev, Fin.rev_rev]), if_pos rfl, Fin.rev_rev, Fin.rev_rev]; ring
      · rw [if_neg fun h' => h ⟨by rw [← (Prod.mk.inj h').1, Fin.rev_rev], by rw [← (Prod.mk.inj h').2, Fin.rev_rev]⟩,
          if_neg fun h' => h (Prod.mk.inj h'), mul_zero, mul_zero]
  rw [Module.End.mul_apply, Module.End.mul_apply, h1, map_smul, h2, Finsupp.smul_apply, smul_eq_mul]
  ring

theorem flipU_mu (z : ℤ → R) (d : ℕ) (g : Fin (d + 1) → Rˣ) :
    (linearCombination R fun i : Fin (d + 1) => single i (z ((d : ℤ) - 2 * i))) * (flipU g * 1 : (Op R (Fin (d + 1)))ˣ).1 =
      (flipU g * 1 : (Op R (Fin (d + 1)))ˣ).1 * linearCombination R fun i : Fin (d + 1) => single i (z (2 * i - d)) := by
  refine op_ext fun k => ?_
  rw [mul_one, Module.End.mul_apply, Module.End.mul_apply, linearCombination_single, one_smul]
  change linearCombination R _ (linearCombination R (fun k : Fin (d + 1) => single k.rev (g k.rev : R)) (single k 1)) =
    linearCombination R (fun k : Fin (d + 1) => single k.rev (g k.rev : R)) _
  rw [linearCombination_single, one_smul, linearCombination_single, linearCombination_single, Finsupp.smul_single,
    Finsupp.smul_single, smul_eq_mul, smul_eq_mul, mul_comm]
  congr 3
  rw [Fin.val_rev]; omega

end Operators

/-! ### The gauge -/

section Gauge

/-- `T` as a unit of `ℚ(T)`. -/
noncomputable abbrev sU : Qsˣ := sUnit sq sq⁻¹ sq_mul_inv

theorem zp_sU (k : ℤ) : zp sU k = sq ^ k := by rw [zp, Units.val_zpow_eq_zpow_val]; rfl

theorem sFact_sU (n : ℕ) : sFact sU n = dq sq ^ n * qfactOf (sq ^ 2) (sq⁻¹ ^ 2) n := by
  induction n with
  | zero => simp [sFact, qfactOf]
  | succ n ih =>
    have h := qintOf_mul_sub (sq ^ 2) (sq⁻¹ ^ 2) (n + 1)
    have e1 : zp sU (2 * (n + 1)) = (sq ^ 2) ^ (n + 1) := by
      rw [zp_sU, ← pow_mul, ← zpow_natCast]; push_cast; rfl
    have e2 : zp sU (-2 * (n + 1)) = (sq⁻¹ ^ 2) ^ (n + 1) := by
      rw [zp_sU, ← pow_mul, inv_pow, ← zpow_natCast, ← zpow_neg]; push_cast; congr 1
    rw [sFact_succ, ih, qfactOf_succ, e1, e2, ← h, dq]
    ring

theorem sFact_ne_zero (n : ℕ) : sFact sU n ≠ 0 := by
  rw [sFact_sU]; exact mul_ne_zero (pow_ne_zero _ (dq_ne_zero nr_sq)) (qfactOf_ne_zero nr_sq n)

/-- `g(k) = T^{-k²} {k}! {d-k}!`. -/
noncomputable def gg (d : ℕ) (k : Fin (d + 1)) : Qsˣ :=
  sU ^ (-(k : ℤ) ^ 2) * Units.mk0 _ (sFact_ne_zero k) * Units.mk0 _ (sFact_ne_zero (d - k))

theorem gg_val (d : ℕ) (k : Fin (d + 1)) : (gg d k : Qs) = zp sU (-(k : ℤ) ^ 2) * sFact sU k * sFact sU (d - k) := rfl

theorem prod_sFact (b n : ℕ) :
    (∏ t ∈ range n, (zp sU (2 * ((b : ℤ) + 1 + t)) - zp sU (-2 * ((b : ℤ) + 1 + t)))) * sFact sU b = sFact sU (b + n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [prod_range_succ, ← add_assoc, sFact_succ, ← ih]
    push_cast
    rw [show (b : ℤ) + 1 + n = b + n + 1 by ring]
    ring

/-- The entries of `Ř`, cleared of denominators. -/
theorem rz_clear (d a b n : ℕ) (hb : b + n ≤ d) :
    rz sq d ((a + n : ℕ) : ℤ) (b : ℤ) ((b + n : ℕ) : ℤ) (a : ℤ) * (sFact sU n * sFact sU (d - (b + n)) * sFact sU a) =
      zp sU (((d : ℤ) - 2 * b) * (d - 2 * (a + n)) + n * (n - 1)) * (sFact sU (d - b) * sFact sU (a + n)) := by
  have hn : ((a + n : ℕ) : ℤ) - a = (n : ℕ) := by push_cast; ring
  have h1 : (d : ℤ) - b = ((d - b : ℕ) : ℤ) := by omega
  have h2 : (d : ℤ) - ((b + n : ℕ) : ℤ) = ((d - (b + n) : ℕ) : ℤ) := by omega
  have hq := qfactOf_ne_zero nr_sq
  have hs := nr_sq.1
  rw [rz, if_pos (by push_cast; ring), hn, h1, h2, iqf_natCast, iqf_natCast, iqf_natCast, qf_natCast, qf_natCast,
    sFact_sU, sFact_sU, sFact_sU, sFact_sU, sFact_sU, zp_sU, zpow_add₀ hs, ← _root_.QHolonomic.two_mul_tri, two_mul (QHolonomic.tri _), zpow_add₀ hs,
    zpow_natCast, show d - b = d - (b + n) + n by omega, pow_add, pow_add]
  have e1 := mul_inv_cancel₀ (hq n)
  have e2 := mul_inv_cancel₀ (hq (d - (b + n)))
  have e3 := mul_inv_cancel₀ (hq a)
  push_cast
  rw [show ((d : ℤ) - 2 * b) * (d - 2 * (a + n)) = (d - 2 * b) * (d - 2 * (a + n)) from rfl]
  generalize qfactOf (sq ^ 2) (sq⁻¹ ^ 2) n = Fn at *
  generalize qfactOf (sq ^ 2) (sq⁻¹ ^ 2) (d - (b + n)) = Fd at *
  generalize qfactOf (sq ^ 2) (sq⁻¹ ^ 2) a = Fa at *
  generalize Fn⁻¹ = Gn at *
  generalize Fd⁻¹ = Gd at *
  generalize Fa⁻¹ = Ga at *
  generalize sq ^ (((d : ℤ) - 2 * b) * (d - 2 * (a + n))) = E
  generalize StateSumHolonomic.sq ^ QHolonomic.tri (n : ℤ) = t
  generalize dq sq = D
  generalize qfactOf (StateSumHolonomic.sq ^ 2) (StateSumHolonomic.sq⁻¹ ^ 2) (d - (b + n) + n) = A
  generalize qfactOf (StateSumHolonomic.sq ^ 2) (StateSumHolonomic.sq⁻¹ ^ 2) (a + n) = B
  linear_combination (E * t * t * D ^ n * D ^ n * D ^ (d - (b + n)) * D ^ a * A * B) *
    (Fd * Gd * (Fa * Ga) * e1 + Fa * Ga * e2 + e3)

/-- **The two `R`-matrices differ by the change of basis.** -/
theorem rz_gauge (d : ℕ) (x x' y y' : Fin (d + 1)) :
    gg d y * gg d y' * (((gg d x)⁻¹ : Qsˣ) : Qs) * (((gg d x')⁻¹ : Qsˣ) : Qs) *
      jonesOp sU (d + 1) (single (x.rev, x'.rev) 1) (y.rev, y'.rev) = rz sq d y y' x x' := by
  have key : gg d y * gg d y' * jonesOp sU (d + 1) (single (x.rev, x'.rev) 1) (y.rev, y'.rev) =
      rz sq d y y' x x' * (gg d x * gg d x') := by
    rw [jonesOp_entry]
    have hx := x.2; have hx' := x'.2; have hy := y.2; have hy' := y'.2
    by_cases h : ∃ n : ℕ, (y : ℕ) = x' + n ∧ (x : ℕ) = y' + n
    · obtain ⟨n, h1, h2⟩ := h
      rw [sum_eq_single n]
      · rw [if_pos (by simp only [Fin.val_rev]; omega)]
        have c := rz_clear d x' y' n (by omega)
        rw [← h1, ← h2] at c
        have b := sBinom_fact sU (show n ≤ d - x' by omega)
        have p := prod_sFact y' n
        rw [show d - x' - n = d - y by omega] at b
        rw [← h2] at p
        rw [jonesCoef, gg_val, gg_val, gg_val, gg_val]
        have ej : ∀ t : ℕ, ((d + 1 : ℕ) : ℤ) - ((y'.rev : Fin (d + 1)) : ℕ) + t = (y' : ℤ) + 1 + t := fun t => by
          rw [Fin.val_rev]; omega
        simp only [ej]
        rw [show ((y.rev : Fin (d + 1)) : ℕ) + n = d - x' by rw [Fin.val_rev]; omega]
        have ee : zp sU (-(y : ℤ) ^ 2) * zp sU (-(y' : ℤ) ^ 2) *
            zp sU ((2 * ((y.rev : Fin (d + 1)) : ℕ) - ((d + 1 : ℕ) : ℤ) + 1) *
              (2 * ((y'.rev : Fin (d + 1)) : ℕ) - ((d + 1 : ℕ) : ℤ) + 1)
              - 2 * n * ((((y.rev : Fin (d + 1)) : ℕ) : ℤ) - ((y'.rev : Fin (d + 1)) : ℕ)) - n * (n + 1)) =
            zp sU (((d : ℤ) - 2 * y') * (d - 2 * (x' + n)) + n * (n - 1)) * zp sU (-(x : ℤ) ^ 2) *
              zp sU (-(x' : ℤ) ^ 2) := by
          have r1 : (((y.rev : Fin (d + 1)) : ℕ) : ℤ) = d - x' - n := by rw [Fin.val_rev]; omega
          have r2 : (((y'.rev : Fin (d + 1)) : ℕ) : ℤ) = d - y' := by rw [Fin.val_rev]; omega
          have r3 : (y : ℤ) = x' + n := by omega
          have r4 : (x : ℤ) = y' + n := by omega
          rw [r1, r2, r3, r4]
          simp only [← zp_add]
          congr 1; push_cast; ring
        refine mul_right_cancel₀ (sFact_ne_zero n) ?_
        generalize zp sU (-(y : ℤ) ^ 2) = z1 at *
        generalize zp sU (-(y' : ℤ) ^ 2) = z2 at *
        generalize zp sU (-(x : ℤ) ^ 2) = z3 at *
        generalize zp sU (-(x' : ℤ) ^ 2) = z4 at *
        generalize zp sU (((d : ℤ) - 2 * y') * (d - 2 * (x' + n)) + n * (n - 1)) = z5 at *
        generalize zp sU _ = z6 at *
        generalize rz sq _ _ _ _ _ = Z at *
        generalize sBinom sU _ _ = S at *
        generalize ∏ t ∈ range n, (zp sU (2 * ((y' : ℤ) + 1 + t)) - zp sU (-2 * ((y' : ℤ) + 1 + t))) = Pr at *
        linear_combination (sFact sU y * sFact sU (d - y') * sFact sU (d - x') * sFact sU x) * ee
          + (z1 * z2 * z6 * sFact sU y * sFact sU (d - y')) * (Pr * sFact sU y' * b + sFact sU (d - x') * p)
          - (z3 * z4 * sFact sU x * sFact sU (d - x')) * c
      · intro k _ hk
        exact if_neg fun h => hk (by simp only [Fin.val_rev] at h; omega)
      · intro h; exact absurd (mem_range.2 (by omega)) h
    · rw [sum_eq_zero fun n _ => if_neg fun h' => h ⟨n, by simp only [Fin.val_rev] at h'; omega⟩, mul_zero, rz]
      by_cases h1 : (y : ℤ) + y' = x + x'
      · rw [show iqf sq ((y : ℤ) - x') = 0 from if_neg fun h2 => h ⟨((y : ℤ) - x').toNat, by omega⟩]; ring
      · rw [if_neg h1]; ring
  rw [show ∀ a b c e f : Qs, a * b * c * e * f = a * b * f * (c * e) from fun a b c e f => by ring, key, mul_assoc,
    show ∀ a b c e : Qs, a * b * (c * e) = (a * c) * (b * e) from fun a b c e => by ring, Units.mul_inv, Units.mul_inv,
    mul_one, mul_one]

theorem slEnh_mu_twist (d : ℕ) :
    (linearCombination Qs fun i : Fin (d + 1) => single i (zp sU (2 * ((d : ℤ) - 2 * i)))) *
        (flipU (gg d) * 1 : (Op Qs (Fin (d + 1)))ˣ).1 =
      (flipU (gg d) * 1 : (Op Qs (Fin (d + 1)))ˣ).1 * (jonesEnh (d + 1) sU).mu := by
  rw [jonesEnh_mu, jonesMu, flipU_mu (fun k => zp sU (2 * k)) d (gg d)]
  congr 3
  funext i
  congr 3
  push_cast; ring

/-- `S_J` in the basis of quantum `sl₂`. -/
noncomputable def slEnh (d : ℕ) : Enhanced Qs (Fin (d + 1)) :=
  (jonesEnh (d + 1) sU).twisted (flipU (gg d)) 1 1
    (linearCombination Qs fun i : Fin (d + 1) => single i (zp sU (2 * ((d : ℤ) - 2 * i)))) (Commute.one_left _)
    (slEnh_mu_twist d)
    (by rw [Units.val_one, map_one, map_one, one_mul]; exact Commute.one_left _)

theorem slEnh_br (d : ℕ) (x x' y y' : Fin (d + 1)) : (slEnh d).br.1 (single (x, x') 1) (y, y') = rz sq d y y' x x' := by
  refine (congrArg (fun f : Op Qs (Fin (d + 1) × Fin (d + 1)) => f (single (x, x') 1) (y, y'))
    (twBr_val (jonesEnh (d + 1) sU) (flipU (gg d)) 1 1)).trans ?_
  dsimp only
  rw [Units.val_one, one_smul, jonesEnh_br, flipU_tensor, rz_gauge]

/-- An operator on `V ⊗ V` in the basis of the `v_i ⊗ v_j`. -/
noncomputable def toOp (d : ℕ) :
    Module.End Qs (TensorProduct Qs (Fin (d + 1) → Qs) (Fin (d + 1) → Qs)) ≃ₐ[Qs] Op Qs (Fin (d + 1) × Fin (d + 1)) :=
  (tbasis d d).repr.conjAlgEquiv Qs

theorem toOp_ent (d : ℕ) (f : Module.End Qs (TensorProduct Qs (Fin (d + 1) → Qs) (Fin (d + 1) → Qs)))
    (i j : Fin (d + 1) × Fin (d + 1)) : toOp d f (single j 1) i = ent f i j := by
  change (tbasis d d).repr (f ((tbasis d d).repr.symm (single j 1))) i = _
  rw [Module.Basis.repr_symm_single_one]; rfl

theorem toOp_rCheck (d : ℕ) : toOp d (rCheck sq sq⁻¹ sq_mul_inv d) = (slEnh d).br.1 :=
  op_ext fun ⟨x, x'⟩ => Finsupp.ext fun ⟨y, y'⟩ => by rw [toOp_ent, ent_rCheck_eq nr_sq, slEnh_br]

theorem slEnh_matches (d : ℕ) : Matches (slEnh d) (rModelOf sq sq⁻¹ sq_mul_inv d) where
  pos x x' y y' := by rw [← toOp_rCheck, toOp_ent]; rfl
  neg x x' y y' := by
    obtain ⟨u, hu⟩ := isUnit_rCheck sq sq⁻¹ sq_mul_inv d
    have h : toOp d (rCheckInvOf sq sq⁻¹ sq_mul_inv d) = ((slEnh d).br⁻¹).1 := by
      rw [rCheckInvOf, ← hu, Ring.inverse_unit]
      refine (Units.mul_right_inj (slEnh d).br).1 ?_
      rw [Units.mul_inv, ← toOp_rCheck, ← hu, ← map_mul, Units.mul_inv, map_one]
    rw [← h, toOp_ent]; rfl
  turn i := by
    change linearCombination Qs _ (single i 1) = _
    rw [linearCombination_single, one_smul, Finsupp.smul_single, smul_eq_mul, mul_one]
    rfl

theorem slEnh_openInv (d n : ℕ) (b : BraidGroup n) : (slEnh d).openInv n b = colouredJones (d + 1) sU ⟨n, b⟩ • 1 := by
  have h := openInv_twist (S := jonesEnh (d + 1) sU) (S' := slEnh d) (P := flipU (gg d)) (D := 1) (c := 1)
    (Commute.one_left _) (show (slEnh d).mu * _ = _ * (jonesEnh (d + 1) sU).mu from slEnh_mu_twist d)
    (by rw [Units.val_one, map_one, map_one, one_mul]; exact Commute.one_left _)
    (twBr_mul (jonesEnh (d + 1) sU) (flipU (gg d)) 1 1) rfl rfl rfl rfl n b
  rw [h, jonesEnh_openInv, mul_smul_comm, smul_mul_assoc, mul_one, Units.mul_inv]

end Gauge

/-! ### The comparison -/

section Compare

theorem spec_sU (p : ℤ[T;T⁻¹]) : spec sU p = algebraMap Zq Qs p := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq => rw [map_add, map_add, hp, hq]
  | C_mul_T n a =>
    have e : (C a : ℤ[T;T⁻¹]) = (a : ℤ[T;T⁻¹]) := (map_intCast (C : ℤ →+* ℤ[T;T⁻¹]) a).symm ▸ by simp
    rw [e, map_mul, map_mul, map_intCast, map_intCast, spec_T, zp_sU, algebraMap_T]

/-- The dimension of the colour, from the turn weights. -/
theorem tr_slMu (d : ℕ) : tr (tens (slEnh d).mu 1) = spec sU (qdim (d + 1)) := by
  rw [tr_apply, qdim_eq, map_sum, sum_congr rfl fun v _ => show tens (slEnh d).mu 1 (single v 1) v =
    ∏ p, (((rModelOf sq sq⁻¹ sq_mul_inv d).K (stE 1 v p) : Qsˣ) : Qs) by
      rw [tens_entry (slEnh_matches d) 1 v, Finsupp.smul_apply, Finsupp.single_eq_same, smul_eq_mul, mul_one],
    (stE 1).sum_comp fun f : Fin 1 → Fin (d + 1) => ∏ p, (((rModelOf sq sq⁻¹ sq_mul_inv d).K (f p) : Qsˣ) : Qs),
    ← (Equiv.funUnique (Fin 1) (Fin (d + 1))).symm.sum_comp,
    ← Fin.sum_univ_eq_sum_range fun i : ℕ => spec sU (T (2 * (2 * (i : ℤ) - ((d + 1 : ℕ) : ℤ) + 1))), ← Equiv.sum_comp Fin.revPerm]
  refine sum_congr rfl fun i _ => ?_
  rw [Fin.prod_univ_one, spec_T]
  change zp sU (2 * ((d : ℤ) - 2 * ((i.rev : Fin (d + 1)) : ℕ))) = _
  congr 1
  rw [Fin.val_rev]; omega

/-- `q ↦ T²`. -/
noncomputable def dbl : Zq →+* ℤ[T;T⁻¹] := AddMonoidAlgebra.mapDomainRingHom ℤ (AddMonoidHom.mulLeft (2 : ℤ))

/-- **The coloured Jones polynomial of a braid is that of its closed diagram.** For every colour `d` and every braid word
`ℓs`, the trace of the braid operator of `S_J` in dimension `d + 1` is the state sum `cj` of the closure of `ℓs`, with
`q = T²`. -/
theorem unnorm_eq_cj (d : ℕ) {m : ℕ} (ℓs : List (Fin m × Bool)) :
    unnorm (d + 1) ⟨m, spell ℓs⟩ = dbl (cj ⟨_, braidClosure ℓs⟩ d) := by
  refine IsFractionRing.injective Zq Qs ?_
  have h1 : algebraMap Zq Qs (dbl (cj ⟨_, braidClosure ℓs⟩ d)) = cjField ⟨_, braidClosure ℓs⟩ d := cj_spec _ d
  have h2 : (slEnh d).al = thetaUOf sq sq⁻¹ sq_mul_inv d := by
    change 1 * (jonesEnh (d + 1) sU).al = _
    rw [one_mul, jonesEnh_al, thetaUOf]
    congr 1; push_cast; ring
  rw [h1, cjField, ← h2, normValue_eq_tr (slEnh_matches d) (jonesEnh_be (d + 1) sU), slEnh_openInv, smul_mul_assoc, one_mul,
    map_smul, tr_slMu, ← spec_sU, unnorm_eq, map_mul, smul_eq_mul]
  rfl

/-- **Kashaev's invariant from a diagram.** At a unit `r` with `Φ_{4N}(r) = 0`, `N` invertible, Kashaev's invariant of a
closed braid is the quotient of the derivatives at `r` of the diagram's state sum `cj` and of the value of the unknot. -/
theorem kashaev_eq_cj {R : Type*} [CommRing R] (d : ℕ) [Invertible ((d + 1 : ℕ) : R)] {r : Rˣ}
    (hr : (Polynomial.cyclotomic (4 * (d + 1)) R).IsRoot (r : R)) (hd : 2 ≤ d + 1) {m : ℕ} (ℓs : List (Fin m × Bool)) :
    spec r (eul (dbl (cj ⟨_, braidClosure ℓs⟩ d))) • (1 : Op R (Strand (Fin (d + 1)) 1)) =
      spec r (eul (qdim (d + 1))) • (kashaevEnh hr).openInv m (spell ℓs) := by
  rw [← unnorm_eq_cj]
  exact (kashaev_lhopital hr hd m (spell ℓs)).symm

end Compare

end MathlibExt.KashaevJones
