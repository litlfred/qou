import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.FiniteType
import MathlibExt.KashaevJones.ChangeOfRing
import MathlibExt.KashaevJones.JonesEnhanced

/-!
# The enhanced Yang–Baxter operator `S_J` and the coloured Jones polynomial, over every commutative ring

For every commutative ring `R`, every unit `r` (`s = r²`) and every `N ≥ 1`:

* `jonesEnh N r`: `S_J = (R_J, μ_J, s^{(N²-1)/2}, 1)` is an enhanced Yang–Baxter operator (Lemma 4.5 of
  Murakami–Murakami). The source prints the constant `s^{N²-1}`; the exponent has to be `(N²-1)/2`
  (`N = 2`: `Sp₂(R_J (1 ⊗ μ_J)) = s^{3/2}`).
* `colouredJones N r`: a number for every braid, with `T_{S_J,1}(b) = colouredJones N r b · id` (`jonesEnh_openInv`), and
  invariant under Markov equivalence (`colouredJones_markov`).

*Proof.* Everything holds over `Λ = ℤ[T, T⁻¹]`, `r = T`, a domain in which `s^k ≠ s^{-k}` for `k ≥ 1`, and is carried to
`R` by `T ↦ r`. Over `Λ`, `T_{S_J,1}(b)` commutes with `X` and `K`, so it is a scalar `J(b)`, and `J(b) · tr μ_J` is the full
trace, which conjugation does not change; `tr μ_J ≠ 0` because it is `N` at `T = 1`. ∎

The invariance is stated here for Markov equivalence of braids. The passage to links in `ℝ³`, by the theorems of Alexander
and Markov, is in `QOU/BraidsAndKnots/KashaevLinkTypes.lean`.

-- Ref: [murakami-murakami2001] §2, §3, Lemma 4.5
-/

namespace MathlibExt.KashaevJones

open Finset QOU.MathlibExt.Braid QOU.MathlibExt.MarkovMoveInvariance LaurentPolynomial
open Finsupp (single linearCombination linearCombination_single smul_single)

/-! ### Naturality in the ring -/

section Map

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) (r : Rˣ) (N : ℕ)

theorem map_jonesCoef (i j n : ℕ) :
    φ (jonesCoef r N i j n) = jonesCoef (Units.map φ.toMonoidHom r) N i j n := by
  simp only [jonesCoef, map_mul, map_prod, map_sub, map_zp, map_sBinom]

theorem mapRange_sum {J κ : Type*} (s : Finset κ) (v : κ → J →₀ R) :
    (∑ i ∈ s, v i).mapRange φ (map_zero φ) = ∑ i ∈ s, (v i).mapRange φ (map_zero φ) :=
  map_sum (Finsupp.mapRange.addMonoidHom φ.toAddMonoidHom) v s

theorem mapE_jonesOp : mapE φ (jonesOp r N) = jonesOp (Units.map φ.toMonoidHom r) N := by
  refine op_ext fun p => ?_
  rw [mapE_single, jonesOp, jonesOp, linearCombination_single, linearCombination_single, one_smul, one_smul]
  simp only [mapRange_sum]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => sum_congr rfl fun n _ => ?_
  split_ifs
  · rw [Finsupp.mapRange_single, map_jonesCoef]
  · exact Finsupp.mapRange_zero

theorem mapE_jonesMu : mapE φ (jonesMu r N) = jonesMu (Units.map φ.toMonoidHom r) N := by
  refine op_ext fun p => ?_
  rw [mapE_single, jonesMu, jonesMu, linearCombination_single, linearCombination_single, one_smul, one_smul,
    Finsupp.mapRange_single, map_zp]

end Map

/-! ### The generic case -/

/-- `T` as a unit of `ℤ[T, T⁻¹]`. -/
noncomputable def tU : (ℤ[T;T⁻¹])ˣ := ⟨T 1, T (-1), by rw [← T_add]; simp, by rw [← T_add]; simp⟩

theorem tU_zpow (k : ℤ) : zp tU k = T k := by
  have h : ∀ n : ℕ, ((tU ^ n : (ℤ[T;T⁻¹])ˣ) : ℤ[T;T⁻¹]) = T n := fun n => by
    rw [Units.val_pow_eq_pow_val]; exact (T_pow 1 n).trans (by rw [mul_one])
  have h' : ∀ n : ℕ, (((tU⁻¹) ^ n : (ℤ[T;T⁻¹])ˣ) : ℤ[T;T⁻¹]) = T (-n) := fun n => by
    rw [Units.val_pow_eq_pow_val]; exact (T_pow (-1) n).trans (by rw [mul_neg_one])
  rw [zp]
  obtain ⟨n, rfl | rfl⟩ := k.eq_nat_or_neg
  · rw [zpow_natCast, h]
  · rw [zpow_neg, zpow_natCast, ← inv_pow, h']

theorem tU_injective : Function.Injective (zp tU) := by
  intro a b h
  rw [tU_zpow, tU_zpow] at h
  exact Finsupp.single_left_injective one_ne_zero h

theorem tU_regular (n : ℕ) : IsRegular (sFact tU n) := by
  refine isRegular_of_ne_zero (prod_ne_zero_iff.mpr fun k _ h => ?_)
  have := tU_injective (sub_eq_zero.mp h)
  omega

variable (N : ℕ)

theorem jonesInv_mul : jonesInv tU N * jonesOp tU N = 1 := by
  have h := jonesOp_mul_inv_of_regular tU N tU_regular
  have h1 : Function.Injective (jonesOp tU N) :=
    OrzechProperty.injective_of_surjective_endomorphism _ fun v => ⟨jonesInv tU N v, LinearMap.congr_fun h v⟩
  refine LinearMap.ext fun v => h1 ?_
  exact LinearMap.congr_fun h (jonesOp tU N v)

variable [NeZero N]

/-- `S_J` over `ℤ[T, T⁻¹]`. -/
noncomputable def jonesGen : Enhanced ℤ[T;T⁻¹] (Fin N) where
  br := ⟨jonesOp tU N, jonesInv tU N, jonesOp_mul_inv_of_regular tU N tU_regular, jonesInv_mul N⟩
  mu := jonesMu tU N
  al := tU ^ ((N : ℤ) ^ 2 - 1)
  be := 1
  yb := jonesOp_yb_of_regular tU N tU_regular
  comm := by rw [jonesMu_eq]; exact (jonesOp_comm_wt tU N 2).eq
  pos := by rw [mul_one]; exact jones_pos tU N tU_injective
  neg := by
    have h : ∀ f, Commute f (jonesOp tU N) → Commute (jonesInv tU N) f := fun f hf =>
      (Commute.units_inv_right (u := ⟨jonesOp tU N, jonesInv tU N, jonesOp_mul_inv_of_regular tU N tU_regular,
        jonesInv_mul N⟩) hf).symm
    rw [mul_one, ← zpow_neg]
    exact jones_neg tU N tU_injective (h _ (jonesOp_comm_wt tU N (-1))) (h _ (jonesOp_comm tU N))

theorem jonesGen_scalar (n : ℕ) (b : BraidGroup n) : ∃ c : ℤ[T;T⁻¹], (jonesGen N).openInv n b = c • 1 := by
  have h1 : Commute ((jonesGen N).rep n b).1 (tens (wt tU N (-1)) (n + 1)) :=
    (braidRep_comm _ (jonesGen N).yb n _ (jones_tens tU N (jonesGen N).br rfl n) b).symm
  have h2 : Commute ((jonesGen N).rep n b).1 (skew (raise tU N) (wt tU N 1) (wt tU N (-1)) (n + 1)) :=
    (braidRep_comm _ (jonesGen N).yb n _ (jones_skew tU N (jonesGen N).br rfl n) b).symm
  obtain ⟨c, hc⟩ := openTr_scalar tU N tU_injective (0 : Fin N) n h1 h2
  rw [Enhanced.openInv, show (jonesGen N).mu = wt tU N 2 from jonesMu_eq tU N, hc, smul_smul]
  exact ⟨_, rfl⟩

/-- The coloured Jones polynomial of a braid, in `ℤ[T, T⁻¹]`, `s = T²`. -/
noncomputable def jonesPoly (b : Σ n, BraidGroup n) : ℤ[T;T⁻¹] :=
  (jonesGen N).openInv b.1 b.2 (single ((PUnit.unit, 0) : Strand (Fin N) 0 × Fin N) 1) (PUnit.unit, 0)

theorem jonesGen_openInv (n : ℕ) (b : BraidGroup n) : (jonesGen N).openInv n b = jonesPoly N ⟨n, b⟩ • 1 := by
  obtain ⟨c, hc⟩ := jonesGen_scalar N n b
  have h : jonesPoly N ⟨n, b⟩ = c := by
    rw [jonesPoly, hc, LinearMap.smul_apply, Module.End.one_apply, Finsupp.smul_apply, smul_eq_mul]
    exact (congrArg (c * ·) Finsupp.single_eq_same).trans (mul_one c)
  rw [h, hc]

instance : Nonempty (Strand (Fin N) 1) := ⟨((PUnit.unit, 0) : Strand (Fin N) 0 × Fin N)⟩

theorem smul_one_injective {J : Type*} [Nonempty J] {R : Type*} [CommRing R] {a b : R}
    (h : a • (1 : Op R J) = b • 1) : a = b := by
  obtain ⟨j⟩ := ‹Nonempty J›
  have := congrArg (fun v : J →₀ R => v j) (LinearMap.congr_fun h (single j 1))
  simpa using this

omit [NeZero N] in
/-- `tr μ_J = ∑_i s^{2i-N+1}`. -/
theorem tr_jonesMu : tr (tens (jonesMu tU N) 1) = ∑ i : Fin N, zp tU (2 * (2 * i - N + 1)) := by
  rw [tens_one, tr_apply]
  refine (Fintype.sum_prod_type (fun p : Strand (Fin N) 0 × Fin N => _)).trans ?_
  refine (Fintype.sum_unique (ι := PUnit) _).trans (sum_congr rfl fun i _ => ?_)
  have h2 := ampR_single (J := Strand (Fin N) 0) (jonesMu tU N) PUnit.unit i
  refine (congrArg (fun v : Strand (Fin N) 0 × Fin N →₀ ℤ[T;T⁻¹] => v (PUnit.unit, i)) h2).trans ?_
  dsimp only
  rw [jonesMu, linearCombination_single, one_smul, Finsupp.mapDomain_single, Finsupp.single_eq_same]

/-- `tr μ_J ≠ 0` over `ℤ[T, T⁻¹]`: at `T = 1` it is `N`. -/
theorem qdim_ne_zero : tr (tens (jonesMu tU N) 1) ≠ 0 := by
  intro h
  rw [tr_jonesMu] at h
  have h3 := congrArg (LaurentPolynomial.eval₂ (Int.castRingHom ℤ) 1) h
  rw [map_sum, map_zero] at h3
  simp only [tU_zpow, LaurentPolynomial.eval₂_T, one_zpow, Units.val_one, sum_const, card_univ, Fintype.card_fin,
    nsmul_eq_mul, mul_one] at h3
  exact NeZero.ne N (by exact_mod_cast h3)

/-- **Markov invariance**, one move at a time. -/
theorem jonesPoly_step {a b : Σ n, BraidGroup n} (h : MarkovStep a b) : jonesPoly N a = jonesPoly N b := by
  induction h with
  | conj n β γ =>
    have h1 := (jonesGen N).tr_openInv_conj n β γ
    rw [jonesGen_openInv, jonesGen_openInv, smul_mul_assoc, smul_mul_assoc, map_smul, map_smul, one_mul, smul_eq_mul,
      smul_eq_mul] at h1
    exact (mul_right_cancel₀ (qdim_ne_zero N) h1).symm
  | stab n β =>
    refine smul_one_injective (J := Strand (Fin N) 1) ?_
    rw [← jonesGen_openInv, ← jonesGen_openInv]; exact ((jonesGen N).openInv_stab n β).symm
  | stabInv n β =>
    refine smul_one_injective (J := Strand (Fin N) 1) ?_
    rw [← jonesGen_openInv, ← jonesGen_openInv]; exact ((jonesGen N).openInv_stabInv n β).symm

/-! ### Every commutative ring -/

variable {R : Type*} [CommRing R] (r : Rˣ)

/-- `ℤ[T, T⁻¹] → R`, `T ↦ r`. -/
noncomputable def spec : ℤ[T;T⁻¹] →+* R := LaurentPolynomial.eval₂ (Int.castRingHom R) r

theorem spec_tU : Units.map (spec r).toMonoidHom tU = r :=
  Units.ext ((LaurentPolynomial.eval₂_T _ r 1).trans (by rw [zpow_one]))

/-- **`S_J = (R_J, μ_J, s^{(N²-1)/2}, 1)`**, over every commutative ring and for every unit `r`, `s = r²`. -/
noncomputable def jonesEnh : Enhanced R (Fin N) := (jonesGen N).map (spec r)

theorem jonesEnh_br : (jonesEnh N r).br.1 = jonesOp r N := (mapE_jonesOp _ _ _).trans (by rw [spec_tU])

theorem jonesEnh_mu : (jonesEnh N r).mu = jonesMu r N := (mapE_jonesMu _ _ _).trans (by rw [spec_tU])

theorem jonesEnh_al : (jonesEnh N r).al = r ^ ((N : ℤ) ^ 2 - 1) := by
  change Units.map _ (tU ^ _) = _
  rw [map_zpow, spec_tU]

theorem jonesEnh_be : (jonesEnh N r).be = 1 := map_one _

/-- **The coloured Jones polynomial** of the closure of a braid (dimension `N`, `s = r²`, value `1` on the unknot). -/
noncomputable def colouredJones (b : Σ n, BraidGroup n) : R := spec r (jonesPoly N b)

/-- **`T_{S_J,1}(b)` is the number `colouredJones N r b`.** -/
theorem jonesEnh_openInv (n : ℕ) (b : BraidGroup n) : (jonesEnh N r).openInv n b = colouredJones N r ⟨n, b⟩ • 1 := by
  rw [jonesEnh, Enhanced.openInv_map, jonesGen_openInv, mapE_smul, map_one]; rfl

/-- **The coloured Jones polynomial depends only on the Markov class of the braid.** -/
theorem colouredJones_markov {a b : Σ n, BraidGroup n} (h : MarkovEquiv a b) :
    colouredJones N r a = colouredJones N r b := by
  refine congrArg (spec r) ?_
  induction h with
  | rel a b h => exact jonesPoly_step N h
  | refl a => rfl
  | symm a b _ ih => exact ih.symm
  | trans a b c _ _ h1 h2 => exact h1.trans h2

end MathlibExt.KashaevJones
