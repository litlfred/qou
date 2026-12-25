import MathlibExt.AlgebraTowerColimit
import BraidKnotOctonion.JimboKernelGeneric
import HeckeTemperleyLieb.OcneanuTrace
import HeckeTemperleyLieb.SeparatedLevelRelations

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Jimbo image tower and its convention-D Markov trace

Over a field `K` of characteristic zero, with `q ≠ 0` not a root of unity, write
`ρ_n = jimbo q n` for Jimbo's action of `H_{n+1}(q)` on `(K²)^{⊗(n+1)}`.

* Level `n` is the image `G n = ρ_n(H_{n+1}(q))`, a subalgebra of `End((K²)^{⊗(n+1)})`.
* The step `G n → G (n+1)` is `X ↦ X ⊗ 1` (`extLast`); `ρ_{n+1}(ι x) = ρ_n(x) ⊗ 1`
  (`jimbo_heckeIncl`) puts it in `G (n+1)`.
* `A = lim G n` (`AlgebraTowerColimit.Lim`), filtered by the images `H n` of the levels.
* `tower` — the Markov trace on `A`: the normalised quantum trace
  `X ↦ Tr(K^{⊗(n+1)} X)/(1 + q²)^{n+1}`, `K = diag(1, q²)`, which is the **convention-D**
  trace, `z = q³/(q² + 1)` (`jimboMarkov`).
* `ofₐ_injective` — each level embeds in the colimit, because the trace form is non-degenerate
  on `G n`: an element of `G n` that the trace cannot see is `ρ_n(y)` with `y` in the radical of
  the convention-D trace, and that radical is `ker ρ_n` (`jimbo_eq_zero_iff_wtrace_generic`;
  no positivity, any field of characteristic zero).
* `ψ_σ` — the generator `g j` is `σ_j` read at any level `m > j`.

So `A` is the Temperley–Lieb tower `H_∞(q)/rad(tr_D)` realised inside `End((K²)^{⊗∞})`. It is
the algebraic half of the KZ monodromy tower instance
(`QOU.Mass.KZGeom.Instance.kzInstance`), which conjugates each level into the KZ picture.

Sorry-free, no new axiom. Pure algebra; no archimedean input.

-- Ref: [jimbo1986] Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-/

namespace QOU.SchurWeyl.JimboImageTower

open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.SchurWeyl.JimboActionKernel AlgebraTowerColimit

/-! ## The Jimbo image tower -/

section Tower

variable {K : Type*} [Field K] (q : K) (hq : q ≠ 0)

/-- `End((K²)^{⊗(n+1)})`. -/
abbrev MatT (n : ℕ) : Type _ := Matrix (Fin (n + 1) → Fin 2) (Fin (n + 1) → Fin 2) K

/-- Level `n`: the image of Jimbo's action of `H_{n+1}(q)` on `(K²)^{⊗(n+1)}`. -/
noncomputable abbrev G (n : ℕ) : Subalgebra K (MatT (K := K) n) := (jimbo q hq n).range

/-- Level `n` as a type. -/
def GT (n : ℕ) : Type _ := ↥(G q hq n)

noncomputable instance (n : ℕ) : Ring (GT q hq n) := inferInstanceAs (Ring ↥(G q hq n))
noncomputable instance (n : ℕ) : Algebra K (GT q hq n) :=
  inferInstanceAs (Algebra K ↥(G q hq n))

/-- Level `n` sits in `End((K²)^{⊗(n+1)})`. -/
noncomputable def ι (n : ℕ) : GT q hq n →ₐ[K] MatT (K := K) n := (G q hq n).val

/-- `ρ_n` as a surjection onto level `n`. -/
noncomputable abbrev jr (n : ℕ) : Hecke K q q⁻¹ n →ₐ[K] GT q hq n := (jimbo q hq n).rangeRestrict

theorem ι_jr (n : ℕ) (y : Hecke K q q⁻¹ n) : ι q hq n (jr q hq n y) = jimbo q hq n y := rfl

theorem jr_surjective (n : ℕ) : Function.Surjective (jr q hq n) :=
  AlgHom.rangeRestrict_surjective _

theorem extLast_mem (n : ℕ) (x : GT q hq n) :
    extLast (n + 1) (ι q hq n x) ∈ G q hq (n + 1) := by
  obtain ⟨y, rfl⟩ := jr_surjective q hq n x
  exact ⟨heckeIncl K q q⁻¹ n y, by
    change jimbo q hq (n + 1) _ = _
    rw [jimbo_heckeIncl]; rfl⟩

/-- The step `X ↦ X ⊗ 1`. -/
noncomputable def step (n : ℕ) : GT q hq n →ₐ[K] GT q hq (n + 1) :=
  ((extLast (n + 1)).comp (ι q hq n)).codRestrict (G q hq (n + 1)) (extLast_mem q hq n)

theorem step_jr (n : ℕ) (y : Hecke K q q⁻¹ n) :
    step q hq n (jr q hq n y) = jr q hq (n + 1) (heckeIncl K q q⁻¹ n y) :=
  Subtype.ext (by
    change extLast (n + 1) (jimbo q hq n y) = jimbo q hq (n + 1) _
    rw [jimbo_heckeIncl])

/-- The colimit of the image tower. -/
abbrev A : Type _ := Lim (GT q hq) (step q hq)

/-- Level `n` of the Hecke tower, through `ρ_n`, into the colimit. -/
noncomputable def ψ (n : ℕ) : Hecke K q q⁻¹ n →ₐ[K] A q hq :=
  (ofₐ (GT q hq) (step q hq) n).comp (jr q hq n)

theorem ψ_incl (n : ℕ) (y : Hecke K q q⁻¹ n) :
    ψ q hq (n + 1) (heckeIncl K q q⁻¹ n y) = ψ q hq n y := by
  simp only [ψ, AlgHom.comp_apply, ← step_jr]
  exact ofₐ_step _ _ n _

theorem mem_H_iff (n : ℕ) (a : A q hq) :
    a ∈ H (GT q hq) (step q hq) n ↔ ∃ y, ψ q hq n y = a := by
  constructor
  · rintro ⟨x, rfl⟩
    obtain ⟨y, rfl⟩ := jr_surjective q hq n x
    exact ⟨y, rfl⟩
  · rintro ⟨y, rfl⟩
    exact ⟨jr q hq n y, rfl⟩

/-! ### The trace -/

variable (hq21 : q ^ 2 + 1 ≠ 0)

/-- The normalised quantum trace on level `n`. -/
noncomputable def τ (n : ℕ) : GT q hq n →ₗ[K] K :=
  ((1 + q ^ 2) ^ (n + 1))⁻¹ • ((qtrLin q (n + 1)).comp (ι q hq n).toLinearMap)

theorem τ_jr (n : ℕ) (y : Hecke K q q⁻¹ n) : τ q hq n (jr q hq n y) = jimboTrace q hq n y := rfl

omit hq21 in
theorem τ_step (hq21 : q ^ 2 + 1 ≠ 0) (n : ℕ) (x : GT q hq n) : τ q hq (n + 1) (step q hq n x) = τ q hq n x := by
  obtain ⟨y, rfl⟩ := jr_surjective q hq n x
  rw [step_jr, τ_jr, τ_jr]
  exact (jimboMarkov q hq hq21).tr_incl n y

omit hq21 in
theorem τ_inclLE (hq21 : q ^ 2 + 1 ≠ 0) (i j : ℕ) (hij : i ≤ j) (x : GT q hq i) :
    τ q hq j (inclLE (GT q hq) (step q hq) i j hij x) = τ q hq i x := by
  induction j, hij using Nat.le_induction with
  | base => rw [inclLE_self]; rfl
  | succ n hn ih =>
      rw [inclLE_succ _ _ i n hn, AlgHom.comp_apply, τ_step q hq hq21, ih]

/-- The trace on the colimit. -/
noncomputable def trA : A q hq →ₗ[K] K :=
  DirectLimit.Module.lift K ℕ (GT q hq) (inclLE (GT q hq) (step q hq))
    (τ q hq) (fun i j hij x => τ_inclLE q hq hq21 i j hij x)

theorem trA_ψ (n : ℕ) (y : Hecke K q q⁻¹ n) : trA q hq hq21 (ψ q hq n y) = jimboTrace q hq n y :=
  DirectLimit.Module.lift_of (f := inclLE (GT q hq) (step q hq)) _ _ _

theorem exists_level₂ (a b : A q hq) : ∃ n y z, ψ q hq n y = a ∧ ψ q hq n z = b := by
  induction a, b using DirectLimit.induction₂ (f := inclLE (GT q hq) (step q hq)) with
  | _ i x x' =>
    obtain ⟨y, rfl⟩ := jr_surjective q hq i x
    obtain ⟨z, rfl⟩ := jr_surjective q hq i x'
    exact ⟨i, y, z, rfl, rfl⟩

theorem trA_mul_comm (a b : A q hq) : trA q hq hq21 (a * b) = trA q hq hq21 (b * a) := by
  obtain ⟨n, y, z, rfl, rfl⟩ := exists_level₂ q hq a b
  rw [← map_mul, ← map_mul, trA_ψ, trA_ψ]
  exact (jimboMarkov q hq hq21).tr_cyclic n y z

/-- The generator `g n` of the tower: `σ_n ∈ H_{n+2}(q)`, through `ρ_{n+1}`. -/
noncomputable def gA (n : ℕ) : A q hq := ψ q hq (n + 1) (Hecke.σ K q q⁻¹ (n + 1) (Fin.last n))

/-- Its inverse `σ_n − (q − q⁻¹)`. -/
noncomputable def ginvA (n : ℕ) : A q hq :=
  ψ q hq (n + 1) (Hecke.σ K q q⁻¹ (n + 1) (Fin.last n) - (q - q⁻¹) • 1)

omit hq21 in
theorem σ_mul_σinv (hq : q ≠ 0) (n : ℕ) (i : Fin n) :
    Hecke.σ K q q⁻¹ n i * (Hecke.σ K q q⁻¹ n i - (q - q⁻¹) • 1) = 1 := by
  rw [mul_sub, Hecke.σ_quadratic_qou (K := K) (q := q) (qi := q⁻¹) (n := n) (mul_inv_cancel₀ hq) i, mul_smul_comm, mul_one]
  abel

omit hq21 in
theorem σinv_mul_σ (hq : q ≠ 0) (n : ℕ) (i : Fin n) :
    (Hecke.σ K q q⁻¹ n i - (q - q⁻¹) • 1) * Hecke.σ K q q⁻¹ n i = 1 := by
  rw [sub_mul, Hecke.σ_quadratic_qou (K := K) (q := q) (qi := q⁻¹) (n := n) (mul_inv_cancel₀ hq) i, smul_mul_assoc, one_mul]
  abel

theorem trA_markov (n : ℕ) (a : A q hq) (ha : a ∈ H (GT q hq) (step q hq) n) :
    trA q hq hq21 (a * gA q hq n) = q ^ 3 / (q ^ 2 + 1) * trA q hq hq21 a := by
  obtain ⟨y, rfl⟩ := (mem_H_iff q hq n a).1 ha
  have h1 : jimboTrace q hq (n + 1)
      (heckeIncl K q q⁻¹ n y * Hecke.σ K q q⁻¹ (n + 1) (Fin.last n)) =
        q ^ 3 / (q ^ 2 + 1) * jimboTrace q hq n y := (jimboMarkov q hq hq21).tr_markov n y
  have h2 : jimboTrace q hq (n + 1) (heckeIncl K q q⁻¹ n y) = jimboTrace q hq n y :=
    (jimboMarkov q hq hq21).tr_incl n y
  rw [gA, ← ψ_incl q hq n y, ← map_mul, trA_ψ, trA_ψ, h2]
  exact h1

theorem trA_markov_inv (n : ℕ) (a : A q hq) (ha : a ∈ H (GT q hq) (step q hq) n) :
    trA q hq hq21 (a * ginvA q hq n) =
      (q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)) * trA q hq hq21 a := by
  have hsplit : a * ginvA q hq n = a * gA q hq n - (q - q⁻¹) • a := by
    rw [ginvA, gA, map_sub, map_smul, map_one, mul_sub, mul_smul_comm, mul_one]
  rw [hsplit, map_sub, map_smul, trA_markov q hq hq21 n a ha, smul_eq_mul]
  ring

/-- **The convention-D Markov trace on the Jimbo image tower.** -/
noncomputable def tower : MarkovTrace K (A q hq) where
  H := H (GT q hq) (step q hq)
  H_mono := H_mono _ _
  g := gA q hq
  g_mem n := (mem_H_iff q hq (n + 1) _).2 ⟨_, rfl⟩
  ginv := ginvA q hq
  ginv_mem n := (mem_H_iff q hq (n + 1) _).2 ⟨_, rfl⟩
  ginv_mul n := by rw [ginvA, gA, ← map_mul, σinv_mul_σ q hq, map_one]
  mul_ginv n := by rw [ginvA, gA, ← map_mul, σ_mul_σinv q hq, map_one]
  tr := trA q hq hq21
  tr_mul_comm := trA_mul_comm q hq hq21
  tr_one := by
    have h1 : (1 : A q hq) = ψ q hq 0 1 := (map_one _).symm
    rw [h1, trA_ψ]
    exact (jimboMarkov q hq hq21).tr_one 0
  z := q ^ 3 / (q ^ 2 + 1)
  zinv := q ^ 3 / (q ^ 2 + 1) - (q - q⁻¹)
  markov := trA_markov q hq hq21
  markov_inv := trA_markov_inv q hq hq21

@[simp] theorem tower_z : (tower q hq hq21).z = q ^ 3 / (q ^ 2 + 1) := rfl

/-! ### The trace form separates each level -/

open QOU.SchurWeyl.JimboKernelGeneric QOU.SchurWeyl.TraceQuotGeneric in
/-- **Each level embeds in the colimit.** If `ρ_n(y)` dies in the colimit then the trace of
`ρ_n(y w)` vanishes for every `w`, so `y` is in the radical of the convention-D trace, which is
the kernel of `ρ_n`. -/
theorem ofₐ_injective [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    Function.Injective (ofₐ (GT q hq) (step q hq) n) := by
  have hq21 := hq21_of_notRootOfUnity hq2
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨y, rfl⟩ := jr_surjective q hq n x
  have hψ : ψ q hq n y = 0 := hx
  have hy : jimbo q hq n y = 0 := by
    rw [jimbo_eq_zero_iff_wtrace_generic hq hq2 n y]
    intro w
    rw [← jimboTrace_eq_wtrace q hq hq2 hq21 (hgen_of_notRootOfUnity hq2) n (y * w),
      ← trA_ψ q hq hq21, map_mul, hψ, zero_mul, map_zero]
  exact Subtype.ext hy

/-- Level `n` is isomorphic to its image `H n` in the colimit. -/
noncomputable def levelEquiv [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ) :
    GT q hq n ≃ₐ[K] (ofₐ (GT q hq) (step q hq) n).range :=
  AlgEquiv.ofInjective _ (ofₐ_injective q hq hq2 n)

theorem levelEquiv_symm_ψ [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)
    (y : Hecke K q q⁻¹ n) (h) :
    (levelEquiv q hq hq2 n).symm ⟨ψ q hq n y, h⟩ = jr q hq n y := by
  rw [AlgEquiv.symm_apply_eq]
  rfl

/-- The generator `g j` read at level `m > j`. -/
theorem ψ_σ (j m : ℕ) (hjm : j < m) :
    ψ q hq m (Hecke.σ K q q⁻¹ m ⟨j, hjm⟩) = gA q hq j := by
  induction m, hjm using Nat.le_induction with
  | base => rfl
  | succ k hk ih =>
      have hσ : Hecke.σ K q q⁻¹ (k + 1) ⟨j, by omega⟩ =
          heckeIncl K q q⁻¹ k (Hecke.σ K q q⁻¹ k ⟨j, hk⟩) := by
        rw [heckeIncl_σ]; rfl
      rw [hσ, ψ_incl, ih]

/-! ### The generators satisfy the Hecke relations -/

theorem gA_quad (i : ℕ) : gA q hq i * gA q hq i = (q - q⁻¹) • gA q hq i + 1 := by
  rw [gA, ← map_mul, Hecke.σ_quadratic_qou (K := K) (q := q) (qi := q⁻¹) (n := i + 1)
    (mul_inv_cancel₀ hq), map_add, map_smul, map_one]

theorem gA_braid (i : ℕ) :
    gA q hq i * gA q hq (i + 1) * gA q hq i = gA q hq (i + 1) * gA q hq i * gA q hq (i + 1) := by
  rw [← ψ_σ q hq i (i + 2) (by omega), ← ψ_σ q hq (i + 1) (i + 2) (by omega), ← map_mul,
    ← map_mul, ← map_mul, ← map_mul]
  exact congrArg _ (Hecke.σ_braid K q q⁻¹ (i + 2) ⟨i, by omega⟩ (by simp))

theorem gA_far_comm (i j : ℕ) (hij : i + 2 ≤ j) :
    gA q hq i * gA q hq j = gA q hq j * gA q hq i := by
  rw [← ψ_σ q hq i (j + 1) (by omega), ← ψ_σ q hq j (j + 1) (by omega), ← map_mul, ← map_mul]
  exact congrArg _ (Hecke.σ_commute K q q⁻¹ (j + 1) ⟨j, by omega⟩ ⟨i, by omega⟩ (by simpa using hij)).symm

/-- **The Jimbo image tower satisfies `HeckeMonodromy`** for every shadow over `q ↦ 1`. Purely
algebraic: the generators are images of Hecke generators. -/
theorem tower_heckeMonodromy (hq21 : q ^ 2 + 1 ≠ 0) {B : Type*} [Ring B] (ε : A q hq →+* B)
    (hε : ε (algebraMap K (A q hq) q) = 1) :
    QOU.Mass.HeckeMonodromy (tower q hq hq21) (Units.mk0 q hq) ε where
  quad i := by
    simp only [Units.val_inv_eq_inv_val, Units.val_mk0]
    exact gA_quad q hq i
  braid i := gA_braid q hq i
  far_comm i j hij := gA_far_comm q hq i j hij
  shadow_at_one := hε

/-! ### Conjugated level maps -/

open QOU.MathlibExt.SeparatedLevel QOU.SchurWeyl.TraceQuotGeneric in
/-- Level `m` of the tower, read back in `End((K²)^{⊗(m+1)})` and conjugated by `W m`. -/
noncomputable def φW [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q)
    (W : ∀ m : ℕ, (MatT (K := K) m)ˣ) (m : ℕ) :
    (tower q hq (hq21_of_notRootOfUnity hq2)).H m →+* MatT (K := K) m :=
  (conjHom (W m)).comp ((ι q hq m).toRingHom.comp (levelEquiv q hq hq2 m).symm.toAlgHom.toRingHom)

open QOU.MathlibExt.SeparatedLevel in
theorem φW_ψ [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q)
    (W : ∀ m : ℕ, (MatT (K := K) m)ˣ) (m : ℕ) (y : Hecke K q q⁻¹ m) (h) :
    φW q hq hq2 W m ⟨ψ q hq m y, h⟩ = conjHom (W m) (jimbo q hq m y) := by
  change conjHom _ (ι q hq m ((levelEquiv q hq hq2 m).symm ⟨_, h⟩)) = _
  rw [levelEquiv_symm_ψ]
  rfl

open QOU.MathlibExt.SeparatedLevel in
theorem φW_algebraMap [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q)
    (W : ∀ m : ℕ, (MatT (K := K) m)ˣ) (m : ℕ) (r : K) :
    φW q hq hq2 W m (algebraMap K _ r) = algebraMap K (MatT (K := K) m) r := by
  change conjHom _ (ι q hq m ((levelEquiv q hq hq2 m).symm (algebraMap K _ r))) = _
  rw [AlgEquiv.commutes, AlgHom.commutes, conjHom_algebraMap]

open QOU.MathlibExt.SeparatedLevel in
theorem φW_injective [CharZero K] (hq2 : GenericParameter.NotRootOfUnity q)
    (W : ∀ m : ℕ, (MatT (K := K) m)ˣ) (m : ℕ) : Function.Injective (φW q hq hq2 W m) :=
  (conjHom_injective _).comp (Subtype.val_injective.comp (levelEquiv q hq hq2 m).symm.injective)

end Tower


end QOU.SchurWeyl.JimboImageTower
