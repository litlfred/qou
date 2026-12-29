import BraidKnotOctonion.JimboImageTowerHighestWeight
import BraidKnotOctonion.LaurentHeckeMonodromy
import HeckeTemperleyLieb.SeparatedLevelRelations

/-!
# The Jimbo image tower over `ℤ[q, q⁻¹, (q²+1)⁻¹]`, with a shadow over `q ↦ 1`

`JimboImageTower.tower` is the Temperley–Lieb tower `H_∞(q)/rad(tr_D)` over a field, with its
convention-D trace. Over a field with `q ≠ 1` the only ring map with `q ↦ 1` lands in the zero
ring, so that tower has no classical shadow. Here it is cut down to the coupling ring
`R = ℤ[q, q⁻¹, (q²+1)⁻¹]` of `LaurentHeckeMonodromy`, inside the tower over its fraction field `K`.

* `ρ n : H_n(R; q) → A_K` — base change, then the Jimbo image tower over `K`.
* `AR` — the `R`-subalgebra of `A_K` spanned by all the `ρ n`; `towerR : MarkovTrace R AR`, the
  restriction of the tower, with the trace **valued in `R`** (`trR`, by
  `MarkovTraceFamily.tr_baseMap_mem_range`, no choice) and `z = z_D`.
* `hwR : AR →ₐ[R] R` — the highest-weight character (`hwA`) is `R`-valued on `AR`: it is the
  trivial character `σ ↦ q` (`trivR`).
* `εAR = εR ∘ hwR : AR → ℤ[1/2]` — **the shadow**, a ring map onto a nonzero ring with
  `εAR (q · 1) = 1`. It sends every generator to `1`.

So the convention-D Temperley–Lieb tower has a classical shadow once `q` is a variable, as the
Hecke colimit has in `LaurentHeckeMonodromy`. The shadow is the trivial character at `q = 1`, not
a transposition: that the classical colour-cubic monodromy is a transposition is a separate,
measured fact, not a consequence of the tower.

Base ring §7c: everything over `R` and its fraction field; nothing archimedean.
-/

namespace QOU.SchurWeyl.JimboImageTower.Laurent

open QOU.Mass.LaurentHecke QOU.SchurWeyl JimboActionKernel AlgebraTowerColimit
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeCoset QOU.MathlibExt.OcneanuTrace

theorem intCast_injective_L : Function.Injective (Int.castRingHom L) := fun a b h => by
  have := congrArg evalOne h
  simpa using this

instance charZeroK : CharZero K := by
  have h : algebraMap ℤ K = (algebraMap R K).comp ((algebraMap L R).comp (Int.castRingHom L)) :=
    RingHom.ext_int _ _
  refine charZero_of_injective_algebraMap (R := ℤ) ?_
  rw [h]
  exact φ_injective.comp (algebraMap_injective.comp intCast_injective_L)

/-- The Jimbo image tower over the fraction field. -/
abbrev AK : Type := A qK qK_ne_zero

noncomputable instance algRAK : Algebra R AK := Algebra.compHom AK (algebraMap R K)

theorem algebraMap_RAK (r : R) : algebraMap R AK r = algebraMap K AK (algebraMap R K r) := rfl

instance : IsScalarTower R K AK := IsScalarTower.of_algebraMap_eq (R := R) (S := K) (A := AK) (fun _ => rfl)

/-- `qK⁻¹` written as the image of `q⁻¹ ∈ R`. -/
noncomputable abbrev qiK : K := algebraMap R K ((qU⁻¹ : Rˣ) : R)

theorem qiK_eq : qiK = qK⁻¹ := φ_qinv

/-- Rename the inverse parameter: `H_n(K; q, φ(q⁻¹)) → H_n(K; q, q⁻¹)`, `σ ↦ σ`. -/
noncomputable def cK (n : ℕ) : Hecke K qK qiK n →ₐ[K] Hecke K qK qK⁻¹ n :=
  Hecke.lift K qK qiK n (Hecke.σ K qK qK⁻¹ n)
    (fun i => by rw [qiK_eq]; exact Hecke.σ_quadratic K qK qK⁻¹ n i)
    (fun i hi => Hecke.σ_braid K qK qK⁻¹ n i hi)
    (fun i j h => Hecke.σ_commute K qK qK⁻¹ n i j h)

@[simp] theorem cK_σ (n : ℕ) (i : Fin n) : cK n (Hecke.σ K qK qiK n i) = Hecke.σ K qK qK⁻¹ n i :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

/-- **Level `n` over `R`**: base change to `K`, then `ψ`. -/
noncomputable def ρ (n : ℕ) : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] AK :=
  { ((ψ qK qK_ne_zero n).toRingHom.comp (cK n).toRingHom).comp
      (baseMap (algebraMap R K) (qU : R) ((qU⁻¹ : Rˣ) : R) n).toRingHom with
    commutes' := fun r => by
      change ψ qK qK_ne_zero n (cK n (baseMap _ _ _ n (algebraMap R _ r))) = _
      rw [baseMap_algebraMap, AlgHom.commutes, AlgHom.commutes]
      rfl }

theorem ρ_apply (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    ρ n x = ψ qK qK_ne_zero n (cK n (baseMap (algebraMap R K) _ _ n x)) := rfl

@[simp] theorem ρ_σ (n : ℕ) (i : Fin n) :
    ρ n (Hecke.σ R (qU : R) ((qU⁻¹ : Rˣ) : R) n i) = ψ qK qK_ne_zero n (Hecke.σ K qK qK⁻¹ n i) := by
  rw [ρ_apply, baseMap_σ, cK_σ]

theorem cK_heckeIncl (n : ℕ) (y : Hecke K qK qiK n) :
    cK (n + 1) (heckeIncl K qK qiK n y) = heckeIncl K qK qK⁻¹ n (cK n y) := by
  have h : (cK (n + 1)).comp (heckeIncl K qK qiK n) = (heckeIncl K qK qK⁻¹ n).comp (cK n) :=
    Hecke.hom_ext K qK qiK n (fun i => by simp [heckeIncl_σ])
  exact congrArg (fun f => f y) h

theorem ρ_incl (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    ρ (n + 1) (heckeIncl R _ _ n x) = ρ n x := by
  rw [ρ_apply, ρ_apply, baseMap_heckeIncl, cK_heckeIncl, ψ_incl]

theorem ρ_range_mono : Monotone (fun n => (ρ n).range) := by
  refine monotone_nat_of_le_succ (fun n => ?_)
  rintro _ ⟨x, rfl⟩
  exact ⟨heckeIncl R _ _ n x, ρ_incl n x⟩

/-- **The tower over `R`**, as a subalgebra of the tower over `K`. -/
noncomputable def AR : Subalgebra R AK := ⨆ n, (ρ n).range

theorem mem_AR_iff (a : AK) : a ∈ AR ↔ ∃ n x, ρ n x = a := by
  rw [AR, ← SetLike.mem_coe, Subalgebra.coe_iSup_of_directed ρ_range_mono.directed_le]
  simp [Set.mem_iUnion]

theorem ρ_mem_AR (n : ℕ) (x) : ρ n x ∈ AR := (mem_AR_iff _).2 ⟨n, x, rfl⟩

/-! ## The trace is `R`-valued -/

/-- The convention-D Jimbo trace family at the parameters of `R`. -/
noncomputable def UK : MarkovTraceFamily K qK qiK (algebraMap R K zD) :=
  QOU.Mass.LaurentHecke.MarkovTraceFamily.recast φ_qinv.symm φ_zD.symm
    (jimboMarkov qK qK_ne_zero qK_sq_add_one_ne_zero)

theorem recast_tr {qi' z' : K} (h1 : qK⁻¹ = qi') (h2 : qK ^ 3 / (qK ^ 2 + 1) = z') (n : ℕ)
    (c : Hecke K qK qi' n →ₐ[K] Hecke K qK qK⁻¹ n)
    (hc : ∀ i, c (Hecke.σ K qK qi' n i) = Hecke.σ K qK qK⁻¹ n i) (y : Hecke K qK qi' n) :
    (QOU.Mass.LaurentHecke.MarkovTraceFamily.recast h1 h2
      (jimboMarkov qK qK_ne_zero qK_sq_add_one_ne_zero)).tr n y =
      jimboTrace qK qK_ne_zero n (c y) := by
  subst h1; subst h2
  have : c = AlgHom.id K _ := Hecke.hom_ext _ _ _ _ (fun i => by rw [hc]; rfl)
  subst this
  rfl

set_option maxHeartbeats 1000000 in
theorem trA_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    trA qK qK_ne_zero qK_sq_add_one_ne_zero (ρ n x) =
      UK.tr n (baseMap (algebraMap R K) _ _ n x) := by
  rw [ρ_apply, trA_ψ, UK, recast_tr φ_qinv.symm φ_zD.symm n (cK n) (cK_σ n)]

set_option maxHeartbeats 4000000 in
theorem trA_mem_range (a : AK) (ha : a ∈ AR) :
    trA qK qK_ne_zero qK_sq_add_one_ne_zero a ∈ LinearMap.range (Algebra.linearMap R K) := by
  obtain ⟨n, x, rfl⟩ := (mem_AR_iff a).1 ha
  rw [trA_ρ]
  obtain ⟨r, hr⟩ := UK.tr_baseMap_mem_range n x
  exact ⟨r, hr⟩

/-- `R ≃ₗ` its image in `K`. -/
noncomputable def RtoRange : R ≃ₗ[R] LinearMap.range (Algebra.linearMap R K) :=
  LinearEquiv.ofInjective (Algebra.linearMap R K) φ_injective

/-- **The `R`-valued trace.** -/
noncomputable def trR : AR →ₗ[R] R :=
  RtoRange.symm.toLinearMap.comp
    ((((trA qK qK_ne_zero qK_sq_add_one_ne_zero).restrictScalars R).comp
      AR.val.toLinearMap).codRestrict _ (fun a => trA_mem_range a.1 a.2))

theorem trR_spec (a : AR) :
    algebraMap R K (trR a) = trA qK qK_ne_zero qK_sq_add_one_ne_zero a.1 := by
  have h := RtoRange.apply_symm_apply
    (⟨trA qK qK_ne_zero qK_sq_add_one_ne_zero a.1, trA_mem_range a.1 a.2⟩ :
      LinearMap.range (Algebra.linearMap R K))
  exact congrArg Subtype.val h

/-! ## The tower over `R` -/

/-- Level `n` over `R`. -/
noncomputable def HR (n : ℕ) : Subalgebra R AR := (ρ n).range.comap AR.val

theorem mem_HR (n : ℕ) (a : AR) : a ∈ HR n ↔ ∃ x, ρ n x = a.1 := Iff.rfl

theorem HR_le_H (n : ℕ) (a : AR) (ha : a ∈ HR n) :
    a.1 ∈ H (GT qK qK_ne_zero) (step qK qK_ne_zero) n := by
  obtain ⟨x, hx⟩ := ha
  exact (mem_H_iff _ _ n _).2 ⟨_, (ρ_apply n x).symm.trans hx⟩

theorem gA_eq_ρ (n : ℕ) :
    gA qK qK_ne_zero n = ρ (n + 1) (Hecke.σ R (qU : R) ((qU⁻¹ : Rˣ) : R) (n + 1) (Fin.last n)) := by
  rw [ρ_σ]; rfl

theorem ginvA_eq_ρ (n : ℕ) :
    ginvA qK qK_ne_zero n = ρ (n + 1) (Hecke.σ R (qU : R) ((qU⁻¹ : Rˣ) : R) (n + 1) (Fin.last n) -
      ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • 1) := by
  rw [ginvA, map_sub, map_sub, ρ_σ, map_smul, map_smul, map_one, map_one]
  congr 1
  rw [← algebraMap_smul K ((qU : R) - ((qU⁻¹ : Rˣ) : R)) (1 : AK), map_sub, φ_qinv]

/-- The generators, in `AR`. -/
noncomputable def gR (n : ℕ) : AR := ⟨gA qK qK_ne_zero n, by rw [gA_eq_ρ]; exact ρ_mem_AR _ _⟩

noncomputable def ginvR (n : ℕ) : AR :=
  ⟨ginvA qK qK_ne_zero n, by rw [ginvA_eq_ρ]; exact ρ_mem_AR _ _⟩

/-- **The convention-D Markov trace tower over `R`.** -/
noncomputable def towerR : MarkovTrace R AR where
  H := HR
  H_mono := fun _ _ hij _ ha => ρ_range_mono hij ha
  g := gR
  g_mem n := ⟨_, (gA_eq_ρ n).symm⟩
  ginv := ginvR
  ginv_mem n := ⟨_, (ginvA_eq_ρ n).symm⟩
  ginv_mul n := Subtype.ext ((tower qK qK_ne_zero qK_sq_add_one_ne_zero).ginv_mul n)
  mul_ginv n := Subtype.ext ((tower qK qK_ne_zero qK_sq_add_one_ne_zero).mul_ginv n)
  tr := trR
  tr_mul_comm a b := φ_injective (by
    rw [trR_spec, trR_spec]
    exact trA_mul_comm qK qK_ne_zero qK_sq_add_one_ne_zero a.1 b.1)
  tr_one := φ_injective (by
    rw [trR_spec, map_one]
    exact (tower qK qK_ne_zero qK_sq_add_one_ne_zero).tr_one)
  z := zD
  zinv := zD - ((qU : R) - ((qU⁻¹ : Rˣ) : R))
  markov n a ha := φ_injective (by
    rw [trR_spec, map_mul, trR_spec, φ_zD]
    exact trA_markov qK qK_ne_zero qK_sq_add_one_ne_zero n a.1 (HR_le_H n a ha))
  markov_inv n a ha := φ_injective (by
    rw [trR_spec, map_mul, trR_spec, map_sub, map_sub, φ_zD, φ_qinv]
    exact trA_markov_inv qK qK_ne_zero qK_sq_add_one_ne_zero n a.1 (HR_le_H n a ha))

@[simp] theorem towerR_z : towerR.z = zD := rfl

/-- **The `R`-tower satisfies `HeckeMonodromy`** for every shadow over `q ↦ 1`: its generators are
those of the Jimbo image tower over `K`. Purely algebraic (no coupling, no KZ). -/
theorem towerR_heckeMonodromy {Bε : Type*} [Ring Bε] (ε : AR →+* Bε)
    (hε : ε (algebraMap R AR (qU : R)) = 1) : QOU.Mass.HeckeMonodromy towerR qU ε where
  quad i := Subtype.ext (by
    have hs : ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • gA qK qK_ne_zero i =
        (qK - qK⁻¹) • gA qK qK_ne_zero i := by
      rw [← qiK_eq]
      change (algebraMap R K ((qU : R) - ((qU⁻¹ : Rˣ) : R))) • (gA qK qK_ne_zero i : AK) = _
      rw [map_sub]
    change gA qK qK_ne_zero i * gA qK qK_ne_zero i =
      ((qU : R) - ((qU⁻¹ : Rˣ) : R)) • gA qK qK_ne_zero i + 1
    rw [hs]
    exact gA_quad qK qK_ne_zero i)
  braid i := Subtype.ext (gA_braid qK qK_ne_zero i)
  far_comm i j hij := Subtype.ext (gA_far_comm qK qK_ne_zero i j hij)
  shadow_at_one := hε

/-! ## The highest-weight character is `R`-valued, and the shadow -/

/-- The trivial character `σ ↦ q` over `R`. -/
noncomputable def trivR (n : ℕ) : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n →ₐ[R] R :=
  Hecke.lift R (qU : R) ((qU⁻¹ : Rˣ) : R) n (fun _ => (qU : R))
    (fun _ => by simp only [smul_eq_mul]; ring)
    (fun _ _ => rfl) (fun _ _ _ => mul_comm _ _)

/-- `hwA` as an `R`-algebra map. -/
noncomputable def hwAR : AK →ₐ[R] K :=
  { hwA qK qK_ne_zero with
    commutes' := fun r => hwA_algebraMap qK qK_ne_zero (algebraMap R K r) }

theorem hwA_ρ (n : ℕ) (x : Hecke R (qU : R) ((qU⁻¹ : Rˣ) : R) n) :
    hwA qK qK_ne_zero (ρ n x) = algebraMap R K (trivR n x) := by
  have h : (hwAR.comp (ρ n)) = (Algebra.ofId R K).comp (trivR n) :=
    Hecke.hom_ext _ _ _ _ (fun i => by
      rw [AlgHom.comp_apply, AlgHom.comp_apply, Algebra.ofId_apply]
      change hwA qK qK_ne_zero (ρ n _) = algebraMap R K (trivR n _)
      rw [ρ_σ, hwA_ψ_σ, trivR, Hecke.lift_σ])
  exact congrArg (fun f => f x) h

theorem hwA_mem_range (a : AK) (ha : a ∈ AR) : hwAR a ∈ (Algebra.ofId R K).range := by
  obtain ⟨n, x, rfl⟩ := (mem_AR_iff a).1 ha
  exact ⟨trivR n x, (hwA_ρ n x).symm⟩

/-- **The highest-weight character, valued in `R`.** -/
noncomputable def hwR : AR →ₐ[R] R :=
  (AlgEquiv.ofInjective (Algebra.ofId R K) φ_injective).symm.toAlgHom.comp
    ((hwAR.comp AR.val).codRestrict _ (fun a => hwA_mem_range a.1 a.2))

theorem hwR_spec (a : AR) : algebraMap R K (hwR a) = hwA qK qK_ne_zero a.1 := by
  have h := (AlgEquiv.ofInjective (Algebra.ofId R K) φ_injective).apply_symm_apply
    (⟨hwAR a.1, hwA_mem_range a.1 a.2⟩ : (Algebra.ofId R K).range)
  exact congrArg Subtype.val h

theorem hwR_g (n : ℕ) : hwR (gR n) = (qU : R) :=
  φ_injective (by rw [hwR_spec]; exact hwA_gA qK qK_ne_zero n)

/-- **The shadow** `AR → ℤ[1/2]`, lying over `q ↦ 1`. -/
noncomputable def εAR : AR →+* B := εR.comp hwR.toRingHom

theorem εAR_algebraMap (r : R) : εAR (algebraMap R AR r) = εR r := by
  simp [εAR]

theorem εAR_q : εAR (algebraMap R AR (qU : R)) = 1 := by rw [εAR_algebraMap, εR_q]

theorem εAR_g (n : ℕ) : εAR (towerR.g n) = 1 := by
  change εR (hwR (gR n)) = 1
  rw [hwR_g, εR_q]

/-- The shadow ring is not the zero ring. -/
theorem shadow_nontrivial : Nontrivial B := inferInstance

end QOU.SchurWeyl.JimboImageTower.Laurent

/-! ## Specialising `q` to a transcendental element of a field -/

namespace QOU.SchurWeyl.JimboImageTower.Laurent

open QOU.Mass.LaurentHecke LaurentPolynomial QOU.SchurWeyl JimboActionKernel AlgebraTowerColimit
open QOU.MathlibExt.SeparatedLevel

variable {F : Type*} [Field F] (x : F) (hx : Transcendental ℤ x)
include hx

theorem ne_zero_of_transcendental : x ≠ 0 := by
  intro h
  have := (transcendental_iff.1 hx) Polynomial.X (by simp [h])
  exact Polynomial.X_ne_zero this

theorem sq_add_one_ne_zero_of_transcendental : x ^ 2 + 1 ≠ 0 := by
  intro h
  have := (transcendental_iff.1 hx) (Polynomial.X ^ 2 + 1) (by simp [h])
  have h2 := congrArg (Polynomial.eval 0) this
  simp at h2

theorem notRootOfUnity_of_transcendental : GenericParameter.NotRootOfUnity x := by
  intro m hm h
  have := (transcendental_iff.1 hx) (Polynomial.X ^ m - 1) (by simp [h])
  have h2 := congrArg (Polynomial.eval 0) this
  simp [Nat.pos_iff_ne_zero.mp hm] at h2

/-- `x` as a unit. -/
def xU : Fˣ := Units.mk0 x (ne_zero_of_transcendental x hx)

/-- Evaluation `ℤ[q, q⁻¹] → F` at `q = x`. -/
noncomputable def evL : L →+* F := eval₂ (Int.castRingHom F) (xU x hx)

theorem evL_T (n : ℤ) : evL x hx (T n) = x ^ n := by
  rw [evL, eval₂_T, Units.val_zpow_eq_zpow_val]; rfl

theorem evL_injective : Function.Injective (evL x hx) := by
  rw [injective_iff_map_eq_zero]
  intro p hp
  obtain ⟨n, f, hf⟩ := exists_T_pow p
  have h1 : evL x hx (Polynomial.toLaurent f) = 0 := by rw [hf, map_mul, hp, zero_mul]
  rw [evL, eval₂_toLaurent] at h1
  have hf0 : f = 0 := (transcendental_iff.1 hx) f (by
    rw [Polynomial.aeval_def, ← h1]; rfl)
  rw [hf0, map_zero] at hf
  have hT : IsUnit (T (n : ℤ) : L) := isUnit_T _
  exact (hT.mul_left_eq_zero).1 hf.symm

theorem evL_d : IsUnit (evL x hx d) := by
  have h : evL x hx d = x ^ 2 + 1 := by
    show evL x hx (T 2 + 1) = _
    rw [map_add, evL_T, map_one]; norm_cast
  rw [h]
  exact (sq_add_one_ne_zero_of_transcendental x hx).isUnit

/-- **Evaluation `R → F` at `q = x`.** -/
noncomputable def χR : R →+* F := IsLocalization.Away.lift d (evL_d x hx)

theorem χR_algebraMap (p : L) : χR x hx (algebraMap L R p) = evL x hx p :=
  IsLocalization.lift_eq _ _

theorem χR_q : χR x hx (qU : R) = x := by
  rw [qU_val, χR_algebraMap, evL_T, zpow_one]

theorem χR_injective : Function.Injective (χR x hx) := by
  rw [injective_iff_map_eq_zero]
  intro r hr
  obtain ⟨⟨a, s⟩, rfl⟩ := IsLocalization.mk'_surjective (Submonoid.powers d) r
  rw [χR, IsLocalization.Away.lift, IsLocalization.lift_mk'] at hr
  have ha : evL x hx a = 0 := by
    rcases mul_eq_zero.1 hr with h | h
    · exact h
    · exact absurd h (Units.ne_zero _)
  rw [evL_injective x hx (ha.trans (map_zero _).symm)]
  first | rw [IsLocalization.mk'_zero] | (dsimp only; rw [IsLocalization.mk'_zero]) | simp

/-- **Its extension to the fraction field.** -/
noncomputable def χK : K →+* F := IsFractionRing.lift (χR_injective x hx)

theorem χK_algebraMap (r : R) : χK x hx (algebraMap R K r) = χR x hx r :=
  IsFractionRing.lift_algebraMap _ _

theorem χK_qK : χK x hx qK = x := by rw [χK_algebraMap, χR_q]

theorem χK_qiK : χK x hx qK⁻¹ = x⁻¹ := by rw [map_inv₀, χK_qK]

/-- Entrywise evaluation carries the Jimbo generator over `K` to the one over `F`. -/
theorem mapMatrix_jimbo_σ (m : ℕ) (j : Fin m) :
    (χK x hx).mapMatrix (jimbo qK qK_ne_zero m (Hecke.σ K qK qK⁻¹ m j)) =
      jimbo x (ne_zero_of_transcendental x hx) m (Hecke.σ F x x⁻¹ m j) := by
  rw [jimbo_σ, jimbo_σ, RingHom.mapMatrix_apply, strandBraid_map, χK_qiK, χK_qK]

theorem mapMatrix_algebraMap (m : ℕ) (r : K) :
    (χK x hx).mapMatrix (algebraMap K (MatT (K := K) m) r) =
      algebraMap F (MatT (K := F) m) (χK x hx r) := by
  ext a b
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, Algebra.algebraMap_eq_smul_one,
    Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
  split_ifs <;> simp

theorem mapMatrix_injective (N : Type*) [Fintype N] [DecidableEq N] :
    Function.Injective ((χK x hx).mapMatrix (m := N)) := fun _ _ h =>
  Matrix.ext fun i j => (χK x hx).injective (congrFun (congrFun h i) j)

omit hx in
/-- Read an element of level `m` of the `R`-tower in level `m` of the tower over `K`. -/
noncomputable def inclLevel (m : ℕ) :
    towerR.H m →+* H (GT qK qK_ne_zero) (step qK qK_ne_zero) m where
  toFun a := ⟨a.1.1, HR_le_H m a.1 a.2⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl

omit hx in
theorem inclLevel_injective (m : ℕ) : Function.Injective (inclLevel m) := fun _ _ h =>
  Subtype.ext (Subtype.ext (congrArg (fun x => x.1) h))

omit hx in
theorem inclLevel_algebraMap (m : ℕ) (r : R) :
    inclLevel m (algebraMap R (towerR.H m) r) =
      algebraMap K (H (GT qK qK_ne_zero) (step qK qK_ne_zero) m) (algebraMap R K r) := rfl

omit hx in
theorem inclLevel_genAt (m : ℕ) (j : Fin m) :
    inclLevel m (genAt towerR j) =
      ⟨ψ qK qK_ne_zero m (Hecke.σ K qK qK⁻¹ m j), (mem_H_iff _ _ m _).2 ⟨_, rfl⟩⟩ :=
  Subtype.ext (ψ_σ qK qK_ne_zero j m j.2).symm

end QOU.SchurWeyl.JimboImageTower.Laurent
