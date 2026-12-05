import BraidKnotOctonion.JimboImageTowerLaurent

/-!
# A transposition shadow for the convention-D tower over `ℤ[q, q⁻¹, (q²+1)⁻¹]`

`JimboImageTowerLaurent.εAR` is a shadow over `q ↦ 1` that sends every generator to `1`: the
trivial character. This file builds a shadow that sends every generator to a **transposition**.

At `q = 1` the Jimbo braiding `Ř` is the flip of two tensor factors (`rCheck_one`), so Jimbo's
action specialises to the permutation action of the symmetric group on `(ℚ²)^{⊗N}`. Concretely:

* `jR n : H_n(R; q) → End((R²)^{⊗(n+1)})` — the Jimbo action over the coupling ring itself,
  `σ_i ↦ Ř_{i,i+1}` with entries in `R`; its relations are read off over the fraction field
  (`mapK_jR`, entrywise evaluation is injective).
* `A1 = JimboImageTower.A 1` — the Jimbo image tower at `q = 1` over `ℚ`: the colimit of the
  images of `ℚ[S_{n+1}]` acting on `(ℚ²)^{⊗(n+1)}` by permuting factors. Its generators are the
  flips (`gA1_matrix`).
* `εP : AR →ₐ[R] A1` — **the transposition shadow**: level `n` sends `ρ_n(x)` to the image of
  `x` at `q = 1` (well defined because the `R`-matrix `jR n x` determines both), glued over the
  tower by `Subalgebra.iSupLift`. It lies over `q ↦ 1` (`εP_q`).
* `εP_g` — `εP(g_n)` is the generator of `A1`, whose level-`(n+1)` matrix is the flip of the
  factors `n` and `n+1`; `εP_g_sq` — it squares to `1`; `εP_g_ne_one` — it is **not** `1`
  (its trace is `z(1) = 1/2`, while `tr 1 = 1`). So this shadow is not the trivial character.

Base ring §7c: `R`, its fraction field `K`, and `ℚ` for the shadow; nothing archimedean.

-- Ref: [jimbo1986] Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang–Baxter
--      equation, Lett. Math. Phys. 11 (1986) 247–252.
-/

namespace QOU.SchurWeyl.JimboImageTower.Laurent

open QOU.Mass.LaurentHecke QOU.SchurWeyl JimboActionKernel AlgebraTowerColimit
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset QOU.IwahoriHecke.TensorEmbed

/-! ## Evaluation at `q = 1` -/

theorem evalOneQ_d : IsUnit (((Int.castRingHom ℚ).comp evalOne) d) := by
  rw [RingHom.comp_apply, evalOne_d]
  exact isUnit_iff_ne_zero.2 (by norm_num)

/-- `R → ℚ`, `q ↦ 1`. -/
noncomputable def εQ : R →+* ℚ := IsLocalization.Away.lift d evalOneQ_d

theorem εQ_algebraMap (p : L) : εQ (algebraMap L R p) = (evalOne p : ℚ) :=
  IsLocalization.lift_eq _ _

theorem εQ_q : εQ (qU : R) = 1 := by rw [qU_val, εQ_algebraMap, evalOne_T]; rfl

theorem εQ_qinv : εQ ((qU⁻¹ : Rˣ) : R) = 1 := by rw [qU_inv, εQ_algebraMap, evalOne_T]; rfl

noncomputable instance algRQ : Algebra R ℚ := εQ.toAlgebra

/-! ## The Jimbo action over `R` -/

/-- `Mat_N(R) → Mat_N(K)`, entrywise, as an `R`-algebra map. -/
noncomputable abbrev mapK (N : ℕ) :
    Matrix (Fin N → Fin 2) (Fin N → Fin 2) R →ₐ[R] Matrix (Fin N → Fin 2) (Fin N → Fin 2) K :=
  (Algebra.ofId R K).mapMatrix

theorem mapK_injective (N : ℕ) : Function.Injective (mapK N) := fun _ _ h =>
  Matrix.ext fun i j => φ_injective (congrFun (congrFun h i) j)

theorem mapK_strandBraid {m : ℕ} (a : Fin m) :
    mapK (m + 1) (strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) a) = strandBraid qK qK⁻¹ a := by
  change (strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) a).map (algebraMap R K) = _
  rw [show ((strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) a).map (algebraMap R K)) =
      (strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) a).map (algebraMap R K : R →+* K) from rfl,
    strandBraid_map, φ_qinv]

/-- **Jimbo's action over the coupling ring**, `σ_i ↦ Ř_{i,i+1}`. -/
noncomputable def jR (n : ℕ) :
    Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) R :=
  Hecke.lift R (qU : R) ((qU⁻¹ : Rˣ) : R) n (fun i => strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) i)
    (fun i => mapK_injective _ (by
      have h := congrArg (jimbo qK qK_ne_zero n) (Hecke.σ_quadratic K qK qK⁻¹ n i)
      simp only [map_mul, map_add, map_smul, map_one, jimbo_σ] at h
      rw [map_mul, map_add, map_smul, map_smul, map_one, mapK_strandBraid, h,
        ← algebraMap_smul K ((qU : R) - ((qU⁻¹ : Rˣ) : R)),
        ← algebraMap_smul K ((qU : R) * ((qU⁻¹ : Rˣ) : R)), map_sub, map_mul, φ_qinv]))
    (fun i hi => mapK_injective _ (by
      have h := congrArg (jimbo qK qK_ne_zero n) (Hecke.σ_braid K qK qK⁻¹ n i hi)
      simp only [map_mul, jimbo_σ] at h
      simp only [map_mul, mapK_strandBraid]
      exact h))
    (fun i j hij => mapK_injective _ (by
      have h := congrArg (jimbo qK qK_ne_zero n) (Hecke.σ_commute K qK qK⁻¹ n i j hij)
      simp only [map_mul, jimbo_σ] at h
      simp only [map_mul, mapK_strandBraid]
      exact h))

@[simp] theorem jR_σ (n : ℕ) (i : Fin n) :
    jR n (Hecke.σ R (qU : R) ((qU⁻¹ : Rˣ) : R) n i) = strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) i :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

/-- The Jimbo matrix of `x` over `K`, as an `R`-algebra map. -/
noncomputable def jK (n : ℕ) :
    Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) K :=
  { ((jimbo qK qK_ne_zero n).toRingHom.comp (cK n).toRingHom).comp
      (baseMap (algebraMap R K) (qU : R) ((qU⁻¹ : Rˣ) : R) n).toRingHom with
    commutes' := fun r => by
      change jimbo qK qK_ne_zero n (cK n (baseMap _ _ _ n (algebraMap R _ r))) = _
      rw [baseMap_algebraMap, AlgHom.commutes, AlgHom.commutes]
      rfl }

theorem mapK_jR (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    mapK (n + 1) (jR n x) = jimbo qK qK_ne_zero n (cK n (baseMap (algebraMap R K) _ _ n x)) := by
  have h : (mapK (n + 1)).comp (jR n) = jK n :=
    Hecke.hom_ext _ _ _ _ (fun i => by
      rw [AlgHom.comp_apply, jR_σ, mapK_strandBraid]
      change _ = jimbo qK qK_ne_zero n (cK n (baseMap _ _ _ n _))
      rw [baseMap_σ, cK_σ, jimbo_σ])
  exact congrArg (fun f => f x) h

/-- `ρ_n x` determines the `R`-matrix `jR n x`. -/
theorem jR_eq_zero_of_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) (hx : ρ n x = 0) :
    jR n x = 0 := by
  apply mapK_injective
  rw [mapK_jR, map_zero]
  have h0 : ofₐ (GT qK qK_ne_zero) (step qK qK_ne_zero) n
      (jr qK qK_ne_zero n (cK n (baseMap (algebraMap R K) _ _ n x))) = 0 := hx
  have h1 := ofₐ_injective qK qK_ne_zero qK_notRootOfUnity n (h0.trans (map_zero _).symm)
  exact congrArg Subtype.val h1

/-! ## The tower at `q = 1` and the level maps -/

/-- The Jimbo image tower at `q = 1` over `ℚ`: the permutation action of `S_{n+1}` on
`(ℚ²)^{⊗(n+1)}`, level by level. -/
noncomputable abbrev A1 : Type := A (1 : ℚ) one_ne_zero

noncomputable instance algRA1 : Algebra R A1 := Algebra.compHom A1 εQ

theorem algebraMap_RA1 (r : R) : algebraMap R A1 r = algebraMap ℚ A1 (εQ r) := rfl

/-- Rename the parameters: `H_n(ℚ; εQ q, εQ q⁻¹) → H_n(ℚ; 1, 1⁻¹)`. -/
noncomputable def c1 (n : ℕ) : Hecke ℚ (εQ (qU : R)) (εQ ((qU⁻¹ : Rˣ) : R)) n →ₐ[ℚ] Hecke ℚ 1 1⁻¹ n :=
  Hecke.lift ℚ _ _ n (Hecke.σ ℚ 1 1⁻¹ n)
    (fun i => by rw [εQ_q, εQ_qinv]; simpa using Hecke.σ_quadratic ℚ (1 : ℚ) 1⁻¹ n i)
    (fun i hi => Hecke.σ_braid ℚ 1 1⁻¹ n i hi)
    (fun i j h => Hecke.σ_commute ℚ 1 1⁻¹ n i j h)

@[simp] theorem c1_σ (n : ℕ) (i : Fin n) :
    c1 n (Hecke.σ ℚ (εQ (qU : R)) (εQ ((qU⁻¹ : Rˣ) : R)) n i) = Hecke.σ ℚ 1 1⁻¹ n i :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

/-- Level `n` at `q = 1`: base change along `εQ`, then the tower `A1`. -/
noncomputable def ρ1 (n : ℕ) : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] A1 :=
  { ((ψ (1 : ℚ) one_ne_zero n).toRingHom.comp (c1 n).toRingHom).comp
      (baseMap εQ (qU : R) ((qU⁻¹ : Rˣ) : R) n).toRingHom with
    commutes' := fun r => by
      change ψ (1 : ℚ) one_ne_zero n (c1 n (baseMap _ _ _ n (algebraMap R _ r))) = _
      rw [baseMap_algebraMap, AlgHom.commutes, AlgHom.commutes]
      rfl }

theorem ρ1_apply (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    ρ1 n x = ψ (1 : ℚ) one_ne_zero n (c1 n (baseMap εQ _ _ n x)) := rfl

theorem c1_heckeIncl (n : ℕ) (y : Hecke ℚ (εQ (qU : R)) (εQ ((qU⁻¹ : Rˣ) : R)) n) :
    c1 (n + 1) (heckeIncl ℚ _ _ n y) = heckeIncl ℚ 1 1⁻¹ n (c1 n y) := by
  have h : (c1 (n + 1)).comp (heckeIncl ℚ _ _ n) = (heckeIncl ℚ 1 1⁻¹ n).comp (c1 n) :=
    Hecke.hom_ext _ _ _ n (fun i => by simp [heckeIncl_σ])
  exact congrArg (fun f => f y) h

theorem ρ1_incl (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    ρ1 (n + 1) (heckeIncl R _ _ n x) = ρ1 n x := by
  rw [ρ1_apply, ρ1_apply, baseMap_heckeIncl, c1_heckeIncl, ψ_incl]

/-- The `q = 1` Jimbo matrix of `x`, as an `R`-algebra map. -/
noncomputable def j1 (n : ℕ) :
    Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) ℚ :=
  { ((jimbo (1 : ℚ) one_ne_zero n).toRingHom.comp (c1 n).toRingHom).comp
      (baseMap εQ (qU : R) ((qU⁻¹ : Rˣ) : R) n).toRingHom with
    commutes' := fun r => by
      change jimbo (1 : ℚ) one_ne_zero n (c1 n (baseMap _ _ _ n (algebraMap R _ r))) = _
      rw [baseMap_algebraMap, AlgHom.commutes, AlgHom.commutes]
      rfl }

/-- The `q = 1` matrix is the entrywise specialisation of `jR`. -/
theorem jimbo1_eq (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    jimbo (1 : ℚ) one_ne_zero n (c1 n (baseMap εQ _ _ n x)) = (jR n x).map εQ := by
  have h : j1 n = ((Algebra.ofId R ℚ).mapMatrix).comp (jR n) :=
    Hecke.hom_ext _ _ _ _ (fun i => by
      rw [AlgHom.comp_apply, jR_σ]
      change jimbo (1 : ℚ) one_ne_zero n (c1 n (baseMap εQ _ _ n _)) =
        (strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) i).map εQ
      rw [baseMap_σ, c1_σ, jimbo_σ,
        show ((strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) i).map εQ) =
          (strandBraid (qU : R) ((qU⁻¹ : Rˣ) : R) i).map (εQ : R →+* ℚ) from rfl,
        strandBraid_map, εQ_q, εQ_qinv, inv_one])
  exact congrArg (fun f => f x) h

theorem ρ1_eq_zero_of_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) (hx : ρ n x = 0) :
    ρ1 n x = 0 := by
  have hj : jimbo (1 : ℚ) one_ne_zero n (c1 n (baseMap εQ _ _ n x)) = 0 := by
    rw [jimbo1_eq, jR_eq_zero_of_ρ n x hx, Matrix.map_zero _ (map_zero εQ)]
  have hjr : jr (1 : ℚ) one_ne_zero n (c1 n (baseMap εQ _ _ n x)) = 0 := Subtype.ext hj
  rw [ρ1_apply, ψ, AlgHom.comp_apply, hjr, map_zero]

/-- Level `n` of the shadow, on the image of `ρ n`. -/
noncomputable def εLev (n : ℕ) : (ρ n).range →ₐ[R] A1 :=
  { (ρ n).rangeRestrict.toRingHom.liftOfRightInverse
      (Function.surjInv (ρ n).rangeRestrict_surjective)
      (Function.rightInverse_surjInv _)
      ⟨(ρ1 n).toRingHom, fun x hx => by
        have h : ρ n x = 0 := congrArg Subtype.val ((RingHom.mem_ker).1 hx)
        exact (RingHom.mem_ker).2 (ρ1_eq_zero_of_ρ n x h)⟩ with
    commutes' := fun r => by
      have h := RingHom.liftOfRightInverse_comp_apply (ρ n).rangeRestrict.toRingHom
        (Function.surjInv (ρ n).rangeRestrict_surjective) (Function.rightInverse_surjInv _)
        ⟨(ρ1 n).toRingHom, fun x hx => by
          have h : ρ n x = 0 := congrArg Subtype.val ((RingHom.mem_ker).1 hx)
          exact (RingHom.mem_ker).2 (ρ1_eq_zero_of_ρ n x h)⟩ (algebraMap R _ r)
      simp only [AlgHom.toRingHom_eq_coe, RingHom.coe_coe, AlgHom.commutes] at h
      exact h }

theorem εLev_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    εLev n ((ρ n).rangeRestrict x) = ρ1 n x :=
  RingHom.liftOfRightInverse_comp_apply _ _ _ _ x

theorem εLev_compat (i j : ℕ) (h : (ρ i).range ≤ (ρ j).range) :
    εLev i = (εLev j).comp (Subalgebra.inclusion h) := by
  rcases le_total i j with hij | hji
  · ext a
    obtain ⟨x, rfl⟩ := (ρ i).rangeRestrict_surjective a
    have hinc : ∀ k, i ≤ k → ∃ y, ρ k y = ρ i x ∧ ρ1 k y = ρ1 i x := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => exact ⟨x, rfl, rfl⟩
      | succ k _ ih =>
          obtain ⟨y, hy1, hy2⟩ := ih
          exact ⟨heckeIncl R _ _ k y, by rw [ρ_incl, hy1], by rw [ρ1_incl, hy2]⟩
    obtain ⟨y, hy1, hy2⟩ := hinc j hij
    have e : Subalgebra.inclusion h ((ρ i).rangeRestrict x) = (ρ j).rangeRestrict y :=
      Subtype.ext hy1.symm
    rw [AlgHom.comp_apply, e, εLev_ρ, εLev_ρ, hy2]
  · ext a
    obtain ⟨x, rfl⟩ := (ρ i).rangeRestrict_surjective a
    obtain ⟨y, hy0⟩ := h ⟨x, rfl⟩
    have hy : ρ j y = ρ i x := hy0
    -- `ρ j y = ρ i x` with `j ≤ i`: compare after lifting `y` to level `i`
    have hinc : ∀ k, j ≤ k → ∃ y', ρ k y' = ρ j y ∧ ρ1 k y' = ρ1 j y := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => exact ⟨y, rfl, rfl⟩
      | succ k _ ih =>
          obtain ⟨y', hy1, hy2⟩ := ih
          exact ⟨heckeIncl R _ _ k y', by rw [ρ_incl, hy1], by rw [ρ1_incl, hy2]⟩
    obtain ⟨y', hy1, hy2⟩ := hinc i hji
    have hdiff : ρ i (y' - x) = 0 := by rw [map_sub, hy1, hy, sub_self]
    have h1 := ρ1_eq_zero_of_ρ i _ hdiff
    rw [map_sub, sub_eq_zero] at h1
    have e : Subalgebra.inclusion h ((ρ i).rangeRestrict x) = (ρ j).rangeRestrict y :=
      Subtype.ext hy.symm
    rw [AlgHom.comp_apply, e, εLev_ρ, εLev_ρ, ← hy2, h1]

/-- **The transposition shadow** `AR → A1`, over `q ↦ 1`. -/
noncomputable def εP : AR →ₐ[R] A1 :=
  Subalgebra.iSupLift (fun n => (ρ n).range) ρ_range_mono.directed_le εLev εLev_compat AR rfl

theorem εP_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    εP ⟨ρ n x, ρ_mem_AR n x⟩ = ρ1 n x := by
  have h := Subalgebra.iSupLift_inclusion (K := fun n => (ρ n).range)
    (dir := ρ_range_mono.directed_le) (f := εLev) (hf := εLev_compat) (T := AR) (hT := rfl)
    ((ρ n).rangeRestrict x) (le_iSup (fun n => (ρ n).range) n)
  rw [εLev_ρ] at h
  exact h

theorem εP_q : εP (algebraMap R AR (qU : R)) = 1 := by
  rw [AlgHom.commutes, algebraMap_RA1, εQ_q, map_one]

/-- **`εP` sends the generator `g_n` to the generator of the permutation tower.** -/
theorem εP_g (n : ℕ) : εP (towerR.g n) = gA (1 : ℚ) one_ne_zero n := by
  have e : towerR.g n = ⟨ρ (n + 1) (Hecke.σ R _ _ (n + 1) (Fin.last n)), ρ_mem_AR _ _⟩ :=
    Subtype.ext (gA_eq_ρ n)
  rw [e, εP_ρ, ρ1_apply, baseMap_σ, c1_σ]
  rfl

/-- The generator of `A1` acts at level `n + 1` as the flip of the factors `n` and `n + 1`. -/
theorem gA1_matrix (n : ℕ) :
    jimbo (1 : ℚ) one_ne_zero (n + 1) (Hecke.σ ℚ 1 1⁻¹ (n + 1) (Fin.last n)) =
      embedPair (Fin.last n).castSucc (Fin.last n).succ (QOU.IwahoriHecke.RMatrix.flip) := by
  rw [jimbo_σ, inv_one]
  change embedPair _ _ (QOU.IwahoriHecke.RMatrix.rCheck (1 : ℚ) 1) = _
  rw [QOU.IwahoriHecke.RMatrix.rCheck_one]

/-- **`εP(g_n)` is an involution.** -/
theorem εP_g_sq (n : ℕ) : εP (towerR.g n) * εP (towerR.g n) = 1 := by
  rw [εP_g, gA, ← map_mul, Hecke.σ_quadratic]
  simp

/-- **`εP(g_n) ≠ 1`**: its convention-D trace at `q = 1` is `1/2`. So `εP` is not the trivial
character. -/
theorem εP_g_ne_one (n : ℕ) : εP (towerR.g n) ≠ 1 := by
  intro h
  have h21 : (1 : ℚ) ^ 2 + 1 ≠ 0 := by norm_num
  have hm := trA_markov (1 : ℚ) one_ne_zero h21 n 1 (one_mem _)
  rw [one_mul, ← εP_g n, h] at hm
  have h1 : trA (1 : ℚ) one_ne_zero h21 1 = 1 := (tower (1 : ℚ) one_ne_zero h21).tr_one
  rw [h1] at hm
  norm_num at hm

end QOU.SchurWeyl.JimboImageTower.Laurent
