import BraidKnotOctonion.HeckeBranchedBasis

/-!
# The branching trace decomposition for every split of the strands

`HeckeBranchedBasis.branchedEquiv` restricts the seminormal module `V_ν` of `H_{M+1}(q)`,
`M + 1 = (m + 1) + (m' + 1)`, to `H_{m+1}(q) ⊗ H_{m'+1}(q)`:
`Φ : Π_{μ, μ'} E_{μμ'} ≃ V_ν`, with block `E_{μμ'} = V_μ ⊗ V_{μ'} ⊗ M_{μμ'}`, on which the left
factor acts by `ρ_μ(x) ⊗ 1 ⊗ 1` and the right factor by `1 ⊗ ρ_{μ'}(y) ⊗ 1`. In characteristic
`0`, `dim M_{μμ'} = c^ν_{μμ'}` (`finrank_M_eq_lrCoeff`).

This file proves the trace decomposition that this branching rule gives, without
coordinates:

  `tr ρ_ν(x · I · y) = Σ_{μ, μ'} tr(A_{μμ'}(I) ∘ (ρ_μ(x) ⊗ ρ_{μ'}(y) ⊗ 1))`

for every interface element `I`, where `A_{μμ'}(I) = π_{μμ'} ∘ ρ_ν(I) ∘ ι_{μμ'}` is the
diagonal block of `ρ_ν(I)` at `(μ, μ')` (`branching_trace`), and `χ^ν(I) = Σ tr A_{μμ'}(I)`
(`branching_character`).

The linear algebra is one lemma, `trace_comp_eq_sum_blocks`, over any commutative ring: if
`Σ ι_i π_i = 1` and `D ι_i = ι_i D_i`, then `tr(X D) = Σ_i tr(π_i X ι_i D_i)`.

Over a field, `q ≠ 0` not a root of unity (the Wedderburn split `heckeWedderburnF` is proved
only over fields).

-- Ref: [halverson_ram_1998] Halverson–Ram, Theorem 2.4
-/

/-! ## The block trace lemma, over any commutative ring -/

namespace LinearMap

variable {R : Type*} [CommRing R] {V : Type*} [AddCommGroup V] [Module R V]
  [Module.Free R V] [Module.Finite R V]
  {ι : Type*} [Fintype ι] {E : ι → Type*} [∀ i, AddCommGroup (E i)] [∀ i, Module R (E i)]
  [∀ i, Module.Free R (E i)] [∀ i, Module.Finite R (E i)]

/-- **Trace against a block-diagonal operator.** If `Σ_i ι_i π_i = 1` and `D ι_i = ι_i D_i`
for every `i`, then `tr(X D) = Σ_i tr(π_i X ι_i D_i)`: only the diagonal blocks of `X`
contribute. -/
theorem trace_comp_eq_sum_blocks (inc : ∀ i, E i →ₗ[R] V) (proj : ∀ i, V →ₗ[R] E i)
    (hsum : ∑ i, inc i ∘ₗ proj i = LinearMap.id) (D : V →ₗ[R] V) (Dblk : ∀ i, E i →ₗ[R] E i)
    (hD : ∀ i, D ∘ₗ inc i = inc i ∘ₗ Dblk i) (X : V →ₗ[R] V) :
    trace R V (X ∘ₗ D) = ∑ i, trace R (E i) (proj i ∘ₗ X ∘ₗ inc i ∘ₗ Dblk i) := by
  have h : X ∘ₗ D = ∑ i, (X ∘ₗ inc i ∘ₗ Dblk i) ∘ₗ proj i := by
    refine LinearMap.ext fun v => ?_
    have hv : v = ∑ i, inc i (proj i v) := by
      have := congrArg (fun f : V →ₗ[R] V => f v) hsum
      simpa using this.symm
    conv_lhs => rw [hv]
    refine (map_sum (X ∘ₗ D) _ _).trans ((Finset.sum_congr rfl fun i _ => ?_).trans
      (LinearMap.sum_apply _ _ _).symm)
    exact congrArg X (LinearMap.congr_fun (hD i) (proj i v))
  rw [h]
  refine (map_sum (LinearMap.trace R V) _ _).trans (Finset.sum_congr rfl fun i _ => ?_)
  rw [trace_comp_comm']

end LinearMap

namespace QOU.SchurWeyl.HeckeBranched

open Finset Hecke QOU.Mathlib Module.CommutingUnits
open QOU.SchurWeyl.QuantumGL (baseTab)
open QOU.SchurWeyl.SeminormalRep (seminormalRep)

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q)
variable (m m' : ℕ) (nu : Nat.Partition (m + 1 + m' + 1))

/-- The multiplicity space of `V_μ ⊠ V_{μ'}` in `V_ν`. -/
noncomputable abbrev Mult (μ : Nat.Partition (m + 1)) (μ' : Nat.Partition (m' + 1)) :
    Submodule K (StandardYoungTableau (partitionShape nu) → K) :=
  M (units q hq hq2 (leftRep q hq hq2 m m' nu)) (units q hq hq2 (rightRep q hq hq2 m m' nu))
    (fun μ => baseTab m μ) (fun μ' => baseTab m' μ') μ μ'

/-- The block `E_{μμ'} = V_μ ⊗ V_{μ'} ⊗ M_{μμ'}`. -/
abbrev Blk (pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1)) :=
  StandardYoungTableau (partitionShape pp.1) → StandardYoungTableau (partitionShape pp.2) →
    Mult q hq hq2 m m' nu pp.1 pp.2

/-- `Φ` with the blocks indexed by pairs. -/
noncomputable def phi :
    (Π μ μ', StandardYoungTableau (partitionShape μ) → StandardYoungTableau (partitionShape μ')
      → Mult q hq hq2 m m' nu μ μ') ≃ₗ[K] (StandardYoungTableau (partitionShape nu) → K) :=
  branchedEquiv q hq hq2 m m' nu (fun μ => baseTab m μ) (fun μ' => baseTab m' μ')

/-- The inclusion of the block `(μ, μ')`. -/
noncomputable def incB (pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1)) :
    Blk q hq hq2 m m' nu pp →ₗ[K] (StandardYoungTableau (partitionShape nu) → K) :=
  (phi q hq hq2 m m' nu).toLinearMap ∘ₗ LinearMap.single K _ pp.1 ∘ₗ
    LinearMap.single K (fun μ' => StandardYoungTableau (partitionShape pp.1) →
      StandardYoungTableau (partitionShape μ') → Mult q hq hq2 m m' nu pp.1 μ') pp.2

/-- The projection onto the block `(μ, μ')`. -/
noncomputable def projB (pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1)) :
    (StandardYoungTableau (partitionShape nu) → K) →ₗ[K] Blk q hq hq2 m m' nu pp :=
  LinearMap.proj (φ := fun μ' => StandardYoungTableau (partitionShape pp.1) →
      StandardYoungTableau (partitionShape μ') → Mult q hq hq2 m m' nu pp.1 μ') pp.2
    ∘ₗ LinearMap.proj pp.1 ∘ₗ (phi q hq hq2 m m' nu).symm.toLinearMap

/-- `x` on the block: `ρ_μ(x) ⊗ 1 ⊗ 1`. -/
noncomputable def leftBlk (pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1))
    (x : Hecke K q q⁻¹ m) : Module.End K (Blk q hq hq2 m m' nu pp) where
  toFun g k l := ∑ k', seminormalRep q hq hq2 m (partitionShape_card_succ pp.1) x k k' • g k' l
  map_add' g h := by funext k l; simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib]
  map_smul' r g := by
    funext k l; simp only [Pi.smul_apply, RingHom.id_apply, Finset.smul_sum, smul_comm r]

/-- `y` on the block: `1 ⊗ ρ_{μ'}(y) ⊗ 1`. -/
noncomputable def rightBlk (pp : Nat.Partition (m + 1) × Nat.Partition (m' + 1))
    (y : Hecke K q q⁻¹ m') : Module.End K (Blk q hq hq2 m m' nu pp) where
  toFun g k l := ∑ l', seminormalRep q hq hq2 m' (partitionShape_card_succ pp.2) y l l' • g k l'
  map_add' g h := by funext k l; simp only [Pi.add_apply, smul_add, Finset.sum_add_distrib]
  map_smul' r g := by
    funext k l; simp only [Pi.smul_apply, RingHom.id_apply, Finset.smul_sum, smul_comm r]

set_option synthInstance.maxHeartbeats 200000 in
theorem sum_incB_projB :
    ∑ pp, incB q hq hq2 m m' nu pp ∘ₗ projB q hq hq2 m m' nu pp = LinearMap.id := by
  refine LinearMap.ext fun v => ?_
  obtain ⟨w, rfl⟩ := (phi q hq hq2 m m' nu).surjective v
  have h1 : ∀ pp, (incB q hq hq2 m m' nu pp ∘ₗ projB q hq hq2 m m' nu pp) (phi q hq hq2 m m' nu w) =
      (phi q hq hq2 m m' nu).toLinearMap (Pi.single pp.1 (Pi.single pp.2 (w pp.1 pp.2))) := fun pp => by
    simp only [LinearMap.comp_apply, incB, projB, LinearEquiv.coe_coe, LinearEquiv.symm_apply_apply,
      LinearMap.coe_single, LinearMap.proj_apply]
  refine ((LinearMap.sum_apply _ _ _).trans (Finset.sum_congr rfl fun pp _ => h1 pp)).trans ?_
  refine (map_sum ((phi q hq hq2 m m' nu).toLinearMap :
      _ →ₗ[K] (StandardYoungTableau (partitionShape nu) → K)) _ _).symm.trans ?_
  refine congrArg (phi q hq hq2 m m' nu) ?_
  funext μ μ'
  rw [Finset.sum_apply, Finset.sum_apply, Fintype.sum_prod_type, Finset.sum_eq_single μ]
  · rw [Finset.sum_eq_single μ']
    · simp
    · intro b _ hb
      dsimp only
      rw [Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hb)]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro b _ hb
    refine Finset.sum_eq_zero fun c _ => ?_
    rw [Pi.single_eq_of_ne (Ne.symm hb)]; rfl
  · intro h; exact absurd (Finset.mem_univ _) h

theorem left_comp_incB (x : Hecke K q q⁻¹ m) (pp) :
    leftRep q hq hq2 m m' nu x ∘ₗ incB q hq hq2 m m' nu pp
      = incB q hq hq2 m m' nu pp ∘ₗ leftBlk q hq hq2 m m' nu pp x := by
  refine LinearMap.ext fun g => ?_
  simp only [LinearMap.comp_apply, incB, LinearEquiv.coe_coe, phi]
  rw [branchedEquiv_left]
  congr 1
  funext μ μ' k l
  by_cases h1 : μ = pp.1
  · subst h1
    by_cases h2 : μ' = pp.2
    · subst h2; simp [leftBlk]
    · simp [Pi.single_eq_of_ne h2]
  · simp [Pi.single_eq_of_ne h1]

theorem right_comp_incB (y : Hecke K q q⁻¹ m') (pp) :
    rightRep q hq hq2 m m' nu y ∘ₗ incB q hq hq2 m m' nu pp
      = incB q hq hq2 m m' nu pp ∘ₗ rightBlk q hq hq2 m m' nu pp y := by
  refine LinearMap.ext fun g => ?_
  simp only [LinearMap.comp_apply, incB, LinearEquiv.coe_coe, phi]
  rw [branchedEquiv_right]
  congr 1
  funext μ μ' k l
  by_cases h1 : μ = pp.1
  · subst h1
    by_cases h2 : μ' = pp.2
    · subst h2; simp [rightBlk]
    · simp [Pi.single_eq_of_ne h2]
  · simp [Pi.single_eq_of_ne h1]

/-- **The branching trace decomposition, for every split of the strands.** For `x` on the
first `m + 1` strands, `y` on the last `m' + 1` and every interface element `I`,
`tr ρ_ν(x I y) = Σ_{μ, μ'} tr(A_{μμ'}(I) ∘ (ρ_μ(x) ⊗ ρ_{μ'}(y) ⊗ 1))`, with
`A_{μμ'}(I) = π_{μμ'} ρ_ν(I) ι_{μμ'}`. -/
theorem branching_trace (x : Hecke K q q⁻¹ m) (y : Hecke K q q⁻¹ m')
    (I : Hecke K q q⁻¹ (m + 1 + m')) :
    LinearMap.trace K _ (leftRep q hq hq2 m m' nu x * rhoEnd q hq hq2 m m' nu I
        * rightRep q hq hq2 m m' nu y)
      = ∑ pp, LinearMap.trace K _ (projB q hq hq2 m m' nu pp ∘ₗ rhoEnd q hq hq2 m m' nu I
          ∘ₗ incB q hq hq2 m m' nu pp
          ∘ₗ (rightBlk q hq hq2 m m' nu pp y ∘ₗ leftBlk q hq hq2 m m' nu pp x)) := by
  have hD : ∀ pp, (rightRep q hq hq2 m m' nu y ∘ₗ leftRep q hq hq2 m m' nu x)
      ∘ₗ incB q hq hq2 m m' nu pp = incB q hq hq2 m m' nu pp
        ∘ₗ (rightBlk q hq hq2 m m' nu pp y ∘ₗ leftBlk q hq hq2 m m' nu pp x) := fun pp => by
    rw [LinearMap.comp_assoc, left_comp_incB, ← LinearMap.comp_assoc, right_comp_incB,
      LinearMap.comp_assoc]
  rw [← LinearMap.trace_comp_eq_sum_blocks (incB q hq hq2 m m' nu) (projB q hq hq2 m m' nu)
    (sum_incB_projB q hq hq2 m m' nu) _ _ hD (rhoEnd q hq hq2 m m' nu I),
    mul_assoc, LinearMap.trace_mul_comm, mul_assoc]
  rfl

/-- **The character**: `χ^ν(I) = Σ_{μ, μ'} tr A_{μμ'}(I)`. -/
theorem branching_character (I : Hecke K q q⁻¹ (m + 1 + m')) :
    LinearMap.trace K _ (rhoEnd q hq hq2 m m' nu I)
      = ∑ pp, LinearMap.trace K _ (projB q hq hq2 m m' nu pp ∘ₗ rhoEnd q hq hq2 m m' nu I
          ∘ₗ incB q hq hq2 m m' nu pp) := by
  have h := LinearMap.trace_comp_eq_sum_blocks _ _ (sum_incB_projB q hq hq2 m m' nu)
    LinearMap.id (fun _ => LinearMap.id) (fun _ => by simp) (rhoEnd q hq hq2 m m' nu I)
  simpa using h

end QOU.SchurWeyl.HeckeBranched
