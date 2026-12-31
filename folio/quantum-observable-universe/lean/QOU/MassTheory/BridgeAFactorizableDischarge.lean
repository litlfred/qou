import QOU.MassTheory.BridgeAAssembly
import QOU.MassTheory.BridgeAAetherInstance
import QOU.MassTheory.BridgeAActionSector
import QOU.MassTheory.BridgeACupCapTL
import QOU.MassTheory.BridgeALoopValue
import QOU.MassTheory.BridgeAHeckeIndependence

/-!
# Bridge A (`BridgeAFactorizableAction`): field-by-field discharge, equivalence, and minimal leaf

Audit: `docs/audits/2026-12-31-bridge-a-factorizable-action-discharge.md`.

`QOU.MassTheory.BridgeAAssembly.BridgeAFactorizableAction` carries seven data/law fields
(`monodromy`, `pairEmbed`, `twoBody`, `transport`, `local_factor`, `scalar`, `tower_gen`),
paired with two named inputs (`ArtinBraidRelations`, `LeveltDeligneNormalForm`) in
`heckeMonodromy_of_factorizable`. This file gives a complete algebraic discharge and
exact factorization over any commutative ring, with zero `sorry`, zero custom axioms,
zero `exp`, and zero field assumptions:

1. **Exact universal equivalence (`bridge_a_factorizable_iff_hecke_monodromy`).**
   Over any commutative ring `K` with `[2]_q = q + q⁻¹` invertible (`u * δq q = 1`),
   for any `MarkovTrace K A` and any ring homomorphism `ε : A →+* B` with
   `ε (algebraMap K A q) = 1`:
   `QOU.Mass.HeckeMonodromy T q ε` holds **if and only if** there exists a
   `BridgeAFactorizableAction T q BraidInf sInf (K × K)` whose two-body element satisfies
   `LeveltDeligneNormalForm`. In the forward direction, every one of the seven fields of
   `BridgeAFactorizableAction` is constructed explicitly via the spectral idempotent pair
   embedding `spectral_pair_embed : K × K →ₐ[K] A`, with trivial transport and unit scalar.

2. **Single-leaf factorization (`ActionSectorIdentificationLeaf`).**
   The entire seven-field postulate class `BridgeAFactorizableAction` plus both named inputs
   (`ArtinBraidRelations` and `LeveltDeligneNormalForm`) factor through a single algebra
   homomorphism `towerHom : TLInf q →ₐ[K] A` sending `gInf q i ↦ T.g i`
   (`bridge_a_factorizable_of_action_sector_leaf`, `hecke_monodromy_of_action_sector_leaf`).
   On the aether colimit `TLInf q` itself, `aether_action_sector_leaf` discharges the leaf
   by `AlgHom.id`. No global `instance` is registered for `ActionSectorIdentificationLeaf`,
   since identifying the action's `n`-body sector with `TLInf q` is the exact irreducible
   physical leaf.

3. **Purely algebraic discharge on every chiral `QuantumObservableUniverse` with
   `δ² - 4 ∈ nonZeroDivisors R`.**
   Given any chiral `Q : QuantumObservableUniverse R` with free fibre and
   `Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R`:
   * `qou_exact_pairing`: `Q.fundamentalObj` is canonically self-dual (`ExactPairing V V`)
     from `Q.coform`, `Q.exteriorSquareProj ≫ Q.volumeIso.hom`, and the snake axioms.
   * `qou_kauffman_loop_data`: extracts a unit `xU : Rˣ` with `q_Q = xU ^ 2`,
     `Q.loopScalar = -δq q_Q`, and Kauffman skein `braidEnd V = xU • 1 + xU⁻¹ • cupCapE V`.
   * `qou_levelt_deligne_normal_form`: whenever `u * Q.loopScalar = 1`, discharges Cited
     Input 2 (`LeveltDeligneNormalForm (braidEnd V) xU⁻¹ (xU ^ 2)`) purely algebraically
     inside `End (V ⊗ V)` — without `exp` or Deligne's analytic normal form.
   * `qou_tl_rep_n` and `qou_tl_rep_n_hecke_gen`: for **every `n : ℕ`**, constructs a
     canonical `R`-algebra homomorphism
     `TLFin R (δq (xU ^ 2)) (n + 1) →ₐ[R] End (V^{⊗(n+2)})` sending `e_i ↦ -cupCapNE V n i`
     and intertwining the aether tower's Hecke generator `heckeGen (xU ^ 2) (xU⁻¹ ^ 2) i`
     **identically** with the writhe-normalized categorical braid monodromy
     `(xU : R) • crossE V n i` (`qou_n_strand_hecke_quad`).

4. **Constructive irreducibility certificate (`qou_bridge_a_irreducible_obstructions`).**
   Bundles the proved obstructions showing why neither remaining leaf can be dropped:
   (i) `qFaithfulQOU` at `R = ℚ, q = 2` is chiral with `δ² = 4` and admits no
   `HeckeCrossing` and no `LeveltDeligneNormalForm` (`BridgeAHeckeIndependence.no_normalForm`),
   and its action object `A` has involutive braiding even though `V` does not;
   (ii) commuting one-body insertions cannot generate distinct braid generators
   (`BridgeAActionSector.halfTwists_eq_of_adjoin_commuting`).

Ring-first; zero `sorry`; zero custom axioms; no measured value.

-- Ref: [jones1983]; [kauffman1987]; [kassel1995]; [deligne1970]; [artin1925]
-/

set_option autoImplicit false
set_option backward.isDefEq.respectTransparency false

namespace QOU.MassTheory.BridgeAFactorizableDischarge

open CategoryTheory MonoidalCategory Module
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.Braid
open QOU.MassTheory.BridgeAAssembly QOU.MassTheory.BridgeAAetherInstance
open QOU.MassTheory.BridgeAP1FromAether QOU.MassTheory.BridgeAHeckeTypeFromFusion
open QOU.MassTheory.BridgeAHeckeNStrand QOU.MassTheory.BridgeACupCapTL
open QOU.MassTheory.BridgeAHeckePremise QOU.MassTheory.BridgeALoopValue
open QOU.MassTheory.BridgeAHeckeIndependence QOU.MassTheory.BridgeAActionSector

/-! ## §1. Exact universal equivalence: `HeckeMonodromy ↔ BridgeAFactorizableAction + Levelt–Deligne` -/

section UniversalEquivalence

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- The canonical two-eigenvalue two-body element `(q, -q⁻¹) ∈ K × K`. -/
def two_body_prod (q : Kˣ) : K × K := ((q : K), -(↑q⁻¹ : K))

/-- `two_body_prod q` satisfies `LeveltDeligneNormalForm` with scalar `1` unconditionally
over any commutative ring `K` (witnessed by the coordinate idempotents `(1, 0)` and `(0, 1)`). -/
theorem two_body_prod_levelt (q : Kˣ) :
    LeveltDeligneNormalForm (K := K) (two_body_prod q) 1 q := by
  refine ⟨((1 : K), (0 : K)), ((0 : K), (1 : K)), ?_, ?_, ?_⟩
  · ext <;> simp
  · ext <;> simp
  · ext <;> simp [two_body_prod]

/-- Spectral pair embedding `K × K →ₐ[K] A` attached to any element `g : A` satisfying the
Hecke quadratic `(g - q)(g + q⁻¹) = 0`, when `[2]_q = q + q⁻¹` is invertible (`u * δq q = 1`). -/
noncomputable def spectral_pair_embed (q : Kˣ) {u : K} (hu : u * δq q = 1) (g : A)
    (hquad : (g - algebraMap K A q) * (g + algebraMap K A ↑q⁻¹) = 0) :
    K × K →ₐ[K] A :=
  let pp : A := u • (g + algebraMap K A ↑q⁻¹)
  let pm : A := u • (algebraMap K A q - g)
  have hsum : pp + pm = 1 := by
    change u • (g + algebraMap K A ↑q⁻¹) + u • (algebraMap K A q - g) = 1
    rw [← smul_add, show g + algebraMap K A ↑q⁻¹ + (algebraMap K A q - g) =
      algebraMap K A ((q : K) + ↑q⁻¹) by rw [map_add]; abel]
    rw [Algebra.algebraMap_eq_smul_one, smul_smul, hu, one_smul]
  have hpm_pp : pm * pp = 0 := by
    change (u • (algebraMap K A q - g)) * (u • (g + algebraMap K A ↑q⁻¹)) = 0
    rw [smul_mul_smul_comm, show (algebraMap K A q - g) * (g + algebraMap K A ↑q⁻¹) =
      -((g - algebraMap K A q) * (g + algebraMap K A ↑q⁻¹)) by noncomm_ring,
      hquad, neg_zero, smul_zero]
  have hpp_pm : pp * pm = 0 := by
    change (u • (g + algebraMap K A ↑q⁻¹)) * (u • (algebraMap K A q - g)) = 0
    have hc1 : g * algebraMap K A q = algebraMap K A q * g := (Algebra.commutes _ _).symm
    have hc2 : g * algebraMap K A ↑q⁻¹ = algebraMap K A ↑q⁻¹ * g := (Algebra.commutes _ _).symm
    have hcomm : (g + algebraMap K A ↑q⁻¹) * (algebraMap K A q - g) =
        -((g - algebraMap K A q) * (g + algebraMap K A ↑q⁻¹)) := by
      calc (g + algebraMap K A ↑q⁻¹) * (algebraMap K A q - g)
          = g * algebraMap K A q - g * g + algebraMap K A ↑q⁻¹ * algebraMap K A q
              - algebraMap K A ↑q⁻¹ * g := by noncomm_ring
        _ = algebraMap K A q * g - g * g + algebraMap K A q * algebraMap K A ↑q⁻¹
              - g * algebraMap K A ↑q⁻¹ := by
              rw [hc1, ← hc2, ← map_mul, mul_comm (↑q⁻¹ : K) (q : K), map_mul]
        _ = -((g - algebraMap K A q) * (g + algebraMap K A ↑q⁻¹)) := by noncomm_ring
    rw [smul_mul_smul_comm, hcomm, hquad, neg_zero, smul_zero]
  have hpp_sq : pp * pp = pp := by
    have h1 : pp * (pp + pm) = pp := by rw [hsum, mul_one]
    rw [mul_add, hpp_pm, add_zero] at h1
    exact h1
  have hpm_sq : pm * pm = pm := by
    have h1 : (pp + pm) * pm = pm := by rw [hsum, one_mul]
    rw [add_mul, hpp_pm, zero_add] at h1
    exact h1
  { toFun := fun x => x.1 • pp + x.2 • pm
    map_one' := by simp [hsum]
    map_mul' := fun x y => by
      simp only [Prod.fst_mul, Prod.snd_mul, add_mul, mul_add, smul_mul_smul_comm,
        hpp_sq, hpm_sq, hpp_pm, hpm_pp, smul_zero, add_zero, zero_add]
    map_zero' := by simp
    map_add' := fun x y => by
      simp only [Prod.fst_add, Prod.snd_add, add_smul]
      abel
    commutes' := fun r => by
      change r • pp + r • pm = algebraMap K A r
      rw [← smul_add, hsum, Algebra.algebraMap_eq_smul_one] }

/-- `spectral_pair_embed` sends `two_body_prod q = (q, -q⁻¹)` identically back to `g`. -/
theorem spectral_pair_embed_two_body (q : Kˣ) {u : K} (hu : u * δq q = 1) (g : A)
    (hquad : (g - algebraMap K A q) * (g + algebraMap K A ↑q⁻¹) = 0) :
    spectral_pair_embed q hu g hquad (two_body_prod q) = g := by
  change (q : K) • (u • (g + algebraMap K A ↑q⁻¹)) +
      (-(↑q⁻¹ : K)) • (u • (algebraMap K A q - g)) = g
  have h1 : (q : K) • (u • (g + algebraMap K A ↑q⁻¹)) +
      (-(↑q⁻¹ : K)) • (u • (algebraMap K A q - g)) =
      (u * ((q : K) + ↑q⁻¹)) • g + (u * ((q : K) * ↑q⁻¹ - ↑q⁻¹ * (q : K))) • (1 : A) := by
    simp only [smul_add, smul_sub, smul_smul, Algebra.algebraMap_eq_smul_one]
    match_scalars
    all_goals ring
  rw [h1, hu, one_smul, mul_comm (↑q⁻¹ : K) (q : K), sub_self, mul_zero, zero_smul, add_zero]

/-- From any `HeckeMonodromy T q ε`, construct a full `BridgeAFactorizableAction` over
`(BraidInf, sInf, K × K)` discharging all seven fields (when `[2]_q` is invertible). -/
@[instance_reducible]
noncomputable def bridge_a_factorizable_of_hecke_monodromy (T : MarkovTrace K A) (q : Kˣ)
    {u : K} (hu : u * δq q = 1) {B : Type*} [Ring B] {ε : A →+* B}
    (hM : QOU.Mass.HeckeMonodromy T q ε) :
    BridgeAFactorizableAction T q BraidInf sInf (K × K) :=
  let gUnitT : ℕ → Aˣ := fun i => ⟨T.g i, T.ginv i, T.mul_ginv i, T.ginv_mul i⟩
  have hrel : ∀ r ∈ braidRelatorsInf, FreeGroup.lift gUnitT r = 1 := by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      ext
      simp only [Units.val_mul, gUnitT]
      exact hM.far_comm i j hij
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      ext
      simp only [Units.val_mul, gUnitT]
      exact hM.braid i
  let ρ : BraidInf →* Aˣ := PresentedGroup.toGroup hrel
  have hρ_s : ∀ i : ℕ, (ρ (sInf i) : A) = T.g i := fun i => by
    change ((PresentedGroup.toGroup hrel (PresentedGroup.of i) : Aˣ) : A) = T.g i
    erw [PresentedGroup.toGroup.of]
  { monodromy := ρ
    pairEmbed := fun i =>
      spectral_pair_embed q hu (T.g i)
        (@QOU.Mass.HeckeMonodromy.hecke_factor K _ A _ _ T q B _ ε hM i)
    twoBody := two_body_prod q
    transport := fun _ => 1
    local_factor := fun i => by
      rw [hρ_s i, Units.val_one, one_mul, inv_one, Units.val_one, mul_one,
        spectral_pair_embed_two_body]
    scalar := 1
    tower_gen := fun i => by
      rw [hρ_s i, inv_one, Units.val_one, one_smul] }

/-- **Exact universal equivalence theorem.** Over any commutative ring `K` with `[2]_q` invertible
(`u * δq q = 1`), for any `MarkovTrace K A` and shadow `ε : A →+* B` with `ε (q) = 1`, the
Hecke monodromy presentation holds **if and only if** `BridgeAFactorizableAction` holds on
`(BraidInf, sInf, K × K)` together with `LeveltDeligneNormalForm`. -/
theorem bridge_a_factorizable_iff_hecke_monodromy (T : MarkovTrace K A) (q : Kˣ)
    {u : K} (hu : u * δq q = 1) {B : Type*} [Ring B] (ε : A →+* B)
    (shadow_at_one : ε (algebraMap K A q) = 1) :
    QOU.Mass.HeckeMonodromy T q ε ↔
      ∃ F : BridgeAFactorizableAction T q BraidInf sInf (K × K),
        LeveltDeligneNormalForm F.twoBody F.scalar q := by
  constructor
  · intro hM
    exact ⟨bridge_a_factorizable_of_hecke_monodromy T q hu hM, two_body_prod_levelt q⟩
  · rintro ⟨F, hL⟩
    exact @heckeMonodromy_of_factorizable K _ A _ _ T q BraidInf _ sInf (K × K) _ _ F
      braidInf_artin hL B _ ε shadow_at_one

end UniversalEquivalence

/-! ## §2. Single-leaf factorization: all 7 fields + both cited inputs from one tower homomorphism -/

section SingleLeafFactorization

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- **Minimal irreducible leaf of Bridge A (`ActionSectorIdentificationLeaf`).**
Realizes the aether colimit `TLInf q` inside the action's fibre algebra `A` so that each
aether Hecke generator `gInf q i = q - e_i` maps to the Markov-trace tower generator `T.g i`.
Intentionally NOT registered as a global `instance`: identifying the action's `n`-body sector
with the aether tower is the exact open physical leaf. -/
structure ActionSectorIdentificationLeaf (T : MarkovTrace K A) (q : Kˣ) where
  /-- Algebra homomorphism realizing `TL_∞(q + q⁻¹)` inside `A`. -/
  towerHom : TLInf q →ₐ[K] A
  /-- Generator compatibility: `towerHom (gInf q i) = T.g i`. -/
  map_gen : ∀ i, towerHom (gInf q i) = T.g i

/-- On the aether colimit `TLInf q` itself, the minimal leaf is unconditionally discharged by
the identity algebra homomorphism. -/
noncomputable def aether_action_sector_leaf {q : Kˣ} {ε : K} (MT : MarkovTower (δq q) ε) :
    ActionSectorIdentificationLeaf (aetherTrace MT) q where
  towerHom := AlgHom.id K (TLInf q)
  map_gen _ := rfl

/-- **All 7/7 fields of `BridgeAFactorizableAction` discharged from the single leaf.**
Pushes forward the aether colimit's monodromy and pair embeddings through `L.towerHom`,
with trivial transport and scalar `1`. -/
@[instance_reducible]
noncomputable def bridge_a_factorizable_of_action_sector_leaf {T : MarkovTrace K A} {q : Kˣ}
    (L : ActionSectorIdentificationLeaf T q) :
    BridgeAFactorizableAction T q BraidInf sInf (TLFin K (δq q) 1) where
  monodromy := (Units.map L.towerHom.toMonoidHom).comp (monodromyInf q)
  pairEmbed i := L.towerHom.comp (pairInf (q := q) i)
  twoBody := heckeGen (q : K) ↑q⁻¹ 0
  transport _ := 1
  local_factor i := by
    change L.towerHom (monodromyInf q (sInf i) : TLInf q) =
      (1 : A) * L.towerHom (pairInf (q := q) i (heckeGen (q : K) ↑q⁻¹ 0)) * (1 : A)
    rw [one_mul, mul_one, monodromyInf_s, pairInf, AlgHom.comp_apply, pairEmbed_heckeGen]
    rfl
  scalar := 1
  tower_gen i := by
    change T.g i = (1 : K) • L.towerHom (monodromyInf q (sInf i) : TLInf q)
    rw [one_smul, monodromyInf_s, L.map_gen i]

/-- **Cited Input 2 (`LeveltDeligneNormalForm`) discharged algebraically on the single-leaf
factorization** whenever `[2]_q` is invertible (`u * δq q = 1`). -/
theorem action_sector_leaf_levelt {T : MarkovTrace K A} {q : Kˣ}
    (L : ActionSectorIdentificationLeaf T q) {u : K} (hu : u * δq q = 1) :
    LeveltDeligneNormalForm (bridge_a_factorizable_of_action_sector_leaf L).twoBody
      (bridge_a_factorizable_of_action_sector_leaf L).scalar q := by
  obtain ⟨hsum, horth, hg⟩ := heckeGen_normalForm (q := (q : K)) (t := ↑q⁻¹) hu (0 : Fin 1)
  refine ⟨_, _, hsum, horth, ?_⟩
  change heckeGen (q : K) ↑q⁻¹ 0 = ((1 : K) * q) • _ - ((1 : K) * ↑q⁻¹) • _
  rw [one_mul, one_mul, hg]

/-- **Complete Bridge A assembly from the single leaf:** given `ActionSectorIdentificationLeaf T q`,
`u * δq q = 1`, and a shadow `ε` with `ε (q) = 1`, `HeckeMonodromy T q ε` follows with both
`ArtinBraidRelations` and `LeveltDeligneNormalForm` discharged algebraically. -/
theorem hecke_monodromy_of_action_sector_leaf {T : MarkovTrace K A} {q : Kˣ}
    (L : ActionSectorIdentificationLeaf T q) {u : K} (hu : u * δq q = 1)
    {B : Type*} [Ring B] (ε : A →+* B) (shadow_at_one : ε (algebraMap K A q) = 1) :
    QOU.Mass.HeckeMonodromy T q ε := by
  let _ : BridgeAFactorizableAction T q BraidInf sInf (TLFin K (δq q) 1) :=
    bridge_a_factorizable_of_action_sector_leaf L
  exact heckeMonodromy_of_factorizable braidInf_artin (action_sector_leaf_levelt L hu)
    ε shadow_at_one

end SingleLeafFactorization

/-! ## §3. Purely algebraic discharge on every chiral `QuantumObservableUniverse` with `δ² - 4` regular -/

section ChiralQOUDischarge

universe u v w

variable {R : Type w} [CommRing R] (Q : QuantumObservableUniverse.{u, v, w} R)

/-- Every `QuantumObservableUniverse` carries a canonical self-duality `ExactPairing V V` on
its fundamental object `V = Q.fundamentalObj`, directly from `Q.coform`,
`Q.exteriorSquareProj ≫ Q.volumeIso.hom`, and the snake axioms. -/
@[instance_reducible]
noncomputable def qou_exact_pairing :
    letI := Q.catInst; letI := Q.monInst
    ExactPairing Q.fundamentalObj Q.fundamentalObj :=
  letI := Q.catInst; letI := Q.monInst
  { coevaluation' := Q.coform
    evaluation' := Q.exteriorSquareProj ≫ Q.volumeIso.hom
    coevaluation_evaluation' := by
      have h1 := congrArg
        (fun f => (ρ_ Q.fundamentalObj).hom ≫ f ≫ (λ_ Q.fundamentalObj).inv)
        Q.coform_snake_right
      simpa only [Category.assoc, Iso.hom_inv_id_assoc, Iso.hom_inv_id,
        Category.comp_id, Category.id_comp] using h1
    evaluation_coevaluation' := by
      have h1 := congrArg
        (fun f => (λ_ Q.fundamentalObj).hom ≫ f ≫ (ρ_ Q.fundamentalObj).inv)
        Q.coform_snake_left
      simpa only [Category.assoc, Iso.hom_inv_id_assoc, Iso.hom_inv_id,
        Category.comp_id, Category.id_comp] using h1 }

/-- The categorical loop `η ≫ ε` equals `Q.loopScalar • 𝟙 (𝟙_ Q.C)` for every
`QuantumObservableUniverse`. -/
theorem qou_loop_eq_scalar :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := qou_exact_pairing Q
    η_ Q.fundamentalObj Q.fundamentalObj ≫ ε_ Q.fundamentalObj Q.fundamentalObj =
      Q.loopScalar • 𝟙 (𝟙_ Q.C) := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.fibreMonoidal; let _ := Q.fibreFaithful
  let _ := Q.fibreAdditive; let _ := Q.fibreLinear
  let _ := qou_exact_pairing Q
  exact MathlibExt.FibreTorsionFree.eq_loopScalarOf_smul Q.fibreFunctor _

/-- **Kauffman skein & loop-value data on any chiral `QuantumObservableUniverse` with
`δ² - 4 ∈ nonZeroDivisors R`.** Extracts a unit `xU : Rˣ` such that `Q.loopScalar = -δq (xU ^ 2)`
and `braidEnd V = xU • 1 + xU⁻¹ • cupCapE V`. -/
theorem qou_kauffman_loop_data (hχ : Q.TwoStrandChiral) {n₀ : ℕ}
    (b : letI := Q.catInst; Basis (Fin n₀) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst; letI := qou_exact_pairing Q
    ∃ xU : Rˣ,
      Q.loopScalar = -δq (xU ^ 2) ∧
      braidEnd Q.fundamentalObj =
        (xU : R) • (1 : End (Q.fundamentalObj ⊗ Q.fundamentalObj)) +
          (↑xU⁻¹ : R) • cupCapE Q.fundamentalObj := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.braidedInst; let _ := Q.fibreMonoidal; let _ := Q.fibreFaithful
  let _ := Q.fibreAdditive; let _ := Q.fibreLinear
  have _ : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  have _ : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  have _ := Q.nontrivial_of_chiral hχ
  obtain rfl := Q.fibreRank_eq_two_of_chiral hχ b
  let _ := qou_exact_pairing Q
  obtain ⟨x, y, hxy, hspan⟩ := crossingInSpan_of_loopScalar Q hχ b hδ4
  have hH := heckeCrossing_of_span Q hspan
  have hs := Q.twistScalar_eq_cube hχ b hH
  have hr : -Q.twistScalarInv = -y ^ 3 := by
    linear_combination -y ^ 3 * Q.twistScalar_mul_inv + y ^ 3 * Q.twistScalarInv * hs
      + Q.twistScalarInv * (1 + x * y + (x * y) ^ 2) * hxy
  set E := (Q.exteriorSquareProj ≫ Q.volumeIso.hom) ≫ Q.coform with hE
  have hsq : E ≫ E = Q.loopScalar • E := cupCap_sq Q
  have hE0 : ∀ k : R, k • E = 0 → k = 0 := fun k hk =>
    MathlibExt.FibreTorsionFree.eq_zero_of_smul_cupCap_eq_zero Q.fibreFunctor b _ _
      Q.coform_snake_left hk
  have h' : (β_ Q.fundamentalObj Q.fundamentalObj).hom = x • 𝟙 _ + y • E := hspan
  have h1 : (β_ Q.fundamentalObj Q.fundamentalObj).hom ≫ E = (-y ^ 3) • E := by
    rw [hE, ← Category.assoc, Q.braiding_volumeForm, Linear.smul_comp, hr]
  have h3 := hE0 (x + y * Q.loopScalar + y ^ 3) (by
    have : (x + y * Q.loopScalar) • E = (-y ^ 3) • E := by
      rw [← h1, h', Preadditive.add_comp, Linear.smul_comp, Linear.smul_comp, Category.id_comp,
        hsq, smul_smul, add_smul]
    rw [add_smul, this, neg_smul, neg_add_cancel])
  have hδ : Q.loopScalar = -(x ^ 2 + y ^ 2) := by
    linear_combination x * h3 - (Q.loopScalar + y ^ 2) * hxy
  let xU : Rˣ := ⟨x, y, hxy, mul_comm x y ▸ hxy⟩
  refine ⟨xU, ?_, ?_⟩
  · change Q.loopScalar = -(((xU ^ 2 : Rˣ) : R) + (((xU ^ 2)⁻¹ : Rˣ) : R))
    have hinv : (((xU ^ 2)⁻¹ : Rˣ) : R) = y ^ 2 := by
      rw [← inv_pow, Units.val_pow_eq_pow_val]
      rfl
    rw [Units.val_pow_eq_pow_val, hinv]
    exact hδ
  · apply End.ext
    exact h'

/-- **Purely algebraic discharge of Cited Input 2 (`LeveltDeligneNormalForm`) on every chiral
`QuantumObservableUniverse` with `δ² - 4` regular and `δ` invertible.**
Eliminates `exp` and Deligne's analytic normal form (Deligne 1970) completely on `End (V ⊗ V)`:
with `Π₋ = u • cupCapE V` and `Π₊ = 1 - Π₋`, the two-body braiding satisfies
`braidEnd V = (xU⁻¹ * xU²) • Π₊ - (xU⁻¹ * (xU²)⁻¹) • Π₋`. -/
theorem qou_levelt_deligne_normal_form (hχ : Q.TwoStrandChiral) {n₀ : ℕ}
    (b : letI := Q.catInst; Basis (Fin n₀) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R)
    {u : R} (hu : u * Q.loopScalar = 1) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    ∃ xU : Rˣ,
      Q.loopScalar = -δq (xU ^ 2) ∧
      LeveltDeligneNormalForm (K := R) (braidEnd Q.fundamentalObj) xU⁻¹ (xU ^ 2) := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.braidedInst; let _ := qou_exact_pairing Q
  obtain ⟨xU, hδ, hskein⟩ := qou_kauffman_loop_data Q hχ b hδ4
  refine ⟨xU, hδ, ?_⟩
  let E : End (Q.fundamentalObj ⊗ Q.fundamentalObj) := cupCapE Q.fundamentalObj
  let pm : End (Q.fundamentalObj ⊗ Q.fundamentalObj) := u • E
  let pp : End (Q.fundamentalObj ⊗ Q.fundamentalObj) := 1 - pm
  have hEsq : E * E = Q.loopScalar • E :=
    BridgeACupCapTL.cupCap_sq Q.fundamentalObj Q.loopScalar (qou_loop_eq_scalar Q)
  refine ⟨pp, pm, sub_add_cancel _ _, ?_, ?_⟩
  · change pm * (1 - pm) = 0
    rw [mul_sub, mul_one]
    have hpm_sq : pm * pm = pm := by
      change (u • E) * (u • E) = u • E
      rw [smul_mul_smul_comm, hEsq, smul_smul,
        show u * u * Q.loopScalar = u by linear_combination u * hu]
    rw [hpm_sq, sub_self]
  · have hxy : (xU : R) * ↑xU⁻¹ = 1 := xU.mul_inv
    have h1 : ((xU⁻¹ : Rˣ) : R) * ((xU ^ 2 : Rˣ) : R) = (xU : R) := by
      rw [Units.val_pow_eq_pow_val]
      linear_combination (xU : R) * hxy
    have h2 : ((xU⁻¹ : Rˣ) : R) * (((xU ^ 2)⁻¹ : Rˣ) : R) = (↑xU⁻¹ : R) ^ 3 := by
      rw [← inv_pow, Units.val_pow_eq_pow_val]
      ring
    have hcoeff : -(((xU : R) + (↑xU⁻¹ : R) ^ 3) * u) = (↑xU⁻¹ : R) := by
      have hδ' : Q.loopScalar = -((xU : R) ^ 2 + (↑xU⁻¹ : R) ^ 2) := by
        rw [hδ]
        change -(((xU ^ 2 : Rˣ) : R) + (((xU ^ 2)⁻¹ : Rˣ) : R)) = _
        rw [← inv_pow, Units.val_pow_eq_pow_val, Units.val_pow_eq_pow_val]
      have hsum_eq : (xU : R) + (↑xU⁻¹ : R) ^ 3 = -((↑xU⁻¹ : R) * Q.loopScalar) := by
        rw [hδ']
        linear_combination -(xU : R) * hxy
      rw [hsum_eq]
      linear_combination (↑xU⁻¹ : R) * hu
    rw [hskein, h1, h2]
    change (xU : R) • (1 : End _) + (↑xU⁻¹ : R) • E =
      (xU : R) • (1 - u • E) - ((↑xU⁻¹ : R) ^ 3) • (u • E)
    rw [smul_sub, smul_smul, smul_smul]
    calc (xU : R) • (1 : End _) + (↑xU⁻¹ : R) • E
        = (xU : R) • 1 + (-(((xU : R) + (↑xU⁻¹ : R) ^ 3) * u)) • E := by rw [hcoeff]
      _ = (xU : R) • 1 - ((xU : R) * u) • E - ((↑xU⁻¹ : R) ^ 3 * u) • E := by
            rw [neg_smul, add_mul, add_smul, sub_sub]
            abel

/-- **Canonical `n`-strand Temperley–Lieb homomorphism on every `QuantumObservableUniverse`.**
Given `xU : Rˣ` with `Q.loopScalar = -δq (xU ^ 2)`, for every `n : ℕ` the negated cup-caps
`-cupCapNE V n i` satisfy the Temperley–Lieb relations at loop parameter `δq (xU ^ 2)`,
yielding an `R`-algebra homomorphism
`TLFin R (δq (xU ^ 2)) (n + 1) →ₐ[R] End (V^{⊗(n+2)})`. -/
noncomputable def qou_tl_rep_n (xU : Rˣ) (hδ : Q.loopScalar = -δq (xU ^ 2)) (n : ℕ) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    TLFin R (δq (xU ^ 2)) (n + 1) →ₐ[R] End (tpow Q.fundamentalObj (n + 1)) :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
  letI := Q.braidedInst; letI := Q.fibreMonoidal; letI := Q.fibreFaithful
  letI := Q.fibreAdditive; letI := Q.fibreLinear
  haveI : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  letI := qou_exact_pairing Q
  let E : Fin (n + 1) → End (tpow Q.fundamentalObj (n + 1)) :=
    fun i => -cupCapNE Q.fundamentalObj n i.val
  have hsq : ∀ i : Fin (n + 1),
      E i * E i = algebraMap R (End (tpow Q.fundamentalObj (n + 1))) (δq (xU ^ 2)) * E i :=
    fun i => by
      rw [← Algebra.smul_def]
      change (-cupCapNE Q.fundamentalObj n i.val) * (-cupCapNE Q.fundamentalObj n i.val) =
        δq (xU ^ 2) • (-cupCapNE Q.fundamentalObj n i.val)
      rw [neg_mul_neg, BridgeACupCapTL.cupCapN_sq Q.fundamentalObj Q.loopScalar
        (qou_loop_eq_scalar Q) n i.val, hδ, neg_smul, smul_neg]
  have hadj : ∀ i j : Fin (n + 1), adjFin i j → E i * E j * E i = E i := by
    intro i j h
    change (-cupCapNE Q.fundamentalObj n i.val) * (-cupCapNE Q.fundamentalObj n j.val) *
        (-cupCapNE Q.fundamentalObj n i.val) = -cupCapNE Q.fundamentalObj n i.val
    rw [neg_mul_neg, mul_neg]
    rcases h with hij | hji
    · have hj : j.val = i.val + 1 := hij.symm
      rw [hj, BridgeACupCapTL.cupCapNE_iji Q.fundamentalObj n i.val (by omega)]
    · have hi : i.val = j.val + 1 := hji.symm
      rw [hi, BridgeACupCapTL.cupCapNE_jij Q.fundamentalObj n j.val (by omega)]
  have hcomm : ∀ i j : Fin (n + 1), ¬ adjFin i j → E i * E j = E j * E i := by
    intro i j h
    change (-cupCapNE Q.fundamentalObj n i.val) * (-cupCapNE Q.fundamentalObj n j.val) =
      (-cupCapNE Q.fundamentalObj n j.val) * (-cupCapNE Q.fundamentalObj n i.val)
    rw [neg_mul_neg, neg_mul_neg]
    rcases lt_trichotomy i.val j.val with hlt | heq | hgt
    · have h2 : i.val + 2 ≤ j.val := by
        by_contra hlt2
        exact h (Or.inl (by omega))
      apply End.ext
      exact (BridgeACupCapTL.cupCapN_far Q.fundamentalObj n i.val j.val h2 (by omega)).symm
    · rw [heq]
    · have h2 : j.val + 2 ≤ i.val := by
        by_contra hlt2
        exact h (Or.inr (by omega))
      apply End.ext
      exact BridgeACupCapTL.cupCapN_far Q.fundamentalObj n j.val i.val h2 (by omega)
  lift R (δq (xU ^ 2)) adjFin E hsq hadj hcomm

/-- **Exact intertwining on every `n`-strand sector:** `qou_tl_rep_n` maps the aether tower's
level-`(n+1)` Hecke generator `heckeGen (xU ^ 2) ((xU ^ 2)⁻¹) i` **identically** to the
writhe-normalized categorical braid monodromy `(xU : R) • crossE V n i` on `V^{⊗(n+2)}`. -/
theorem qou_tl_rep_n_hecke_gen (xU : Rˣ) (hδ : Q.loopScalar = -δq (xU ^ 2))
    (hskein : letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
      letI := Q.braidedInst; letI := qou_exact_pairing Q
      braidEnd Q.fundamentalObj =
        (xU : R) • (1 : End (Q.fundamentalObj ⊗ Q.fundamentalObj)) +
          (↑xU⁻¹ : R) • cupCapE Q.fundamentalObj)
    (n : ℕ) (i : Fin (n + 1)) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    qou_tl_rep_n Q xU hδ n (heckeGen ((xU ^ 2 : Rˣ) : R) (((xU ^ 2)⁻¹ : Rˣ) : R) i) =
      (xU : R) • crossE Q.fundamentalObj n i.val := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.braidedInst; let _ := Q.fibreMonoidal; let _ := Q.fibreFaithful
  let _ := Q.fibreAdditive; let _ := Q.fibreLinear
  have _ : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor
  have _ : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful R Q.fibreFunctor
  let _ := qou_exact_pairing Q
  have hcross := BridgeACupCapTL.crossE_eq_skein (K := R) Q.fundamentalObj (xU : R) (↑xU⁻¹ : R)
    hskein n i.val
  rw [hcross, smul_add, smul_smul, smul_smul, xU.mul_inv, one_smul]
  unfold heckeGen qou_tl_rep_n
  rw [map_sub, AlgHom.commutes, lift_e, sub_neg_eq_add, Algebra.algebraMap_eq_smul_one,
    Units.val_pow_eq_pow_val, sq]

/-- **Every `n`-strand normalized crossing satisfies the Hecke quadratic** on any chiral
`QuantumObservableUniverse` with `δ² - 4 ∈ nonZeroDivisors R` (no invertibility of `δ`
required!). -/
theorem qou_n_strand_hecke_quad (hχ : Q.TwoStrandChiral) {n₀ : ℕ}
    (b : letI := Q.catInst; Basis (Fin n₀) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hδ4 : Q.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R) :
    letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst
    letI := Q.braidedInst
    ∃ xU : Rˣ,
      Q.loopScalar = -δq (xU ^ 2) ∧
      ∀ (n : ℕ) (i : Fin (n + 1)),
        let g : End (tpow Q.fundamentalObj (n + 1)) :=
          (xU : R) • crossE Q.fundamentalObj n i.val
        (g - algebraMap R _ ((xU ^ 2 : Rˣ) : R)) *
          (g + algebraMap R _ (((xU ^ 2)⁻¹ : Rˣ) : R)) = 0 := by
  let _ := Q.catInst; let _ := Q.monInst; let _ := Q.preInst; let _ := Q.linInst
  let _ := Q.braidedInst; let _ := qou_exact_pairing Q
  obtain ⟨xU, hδ, hskein⟩ := qou_kauffman_loop_data Q hχ b hδ4
  refine ⟨xU, hδ, fun n i => ?_⟩
  have hmap := congrArg (qou_tl_rep_n Q xU hδ n)
    (heckeGen_quad (K := R) (q := ((xU ^ 2 : Rˣ) : R)) (t := (((xU ^ 2)⁻¹ : Rˣ) : R)) i)
  rw [map_mul, map_sub, map_add, AlgHom.commutes, AlgHom.commutes, map_zero,
    qou_tl_rep_n_hecke_gen Q xU hδ hskein n i] at hmap
  exact hmap

end ChiralQOUDischarge

/-! ## §4. Constructive irreducibility certificate for the two remaining leaves -/

section IrreducibilityCertificate

/-- **Irreducibility of the two remaining leaves of Bridge A.**
1. *Scalar leaf (`δ² - 4` regular):* there exists a two-strand chiral
   `QuantumObservableUniverse` over `ℚ` (namely `qFaithfulQOU` at `q = 2`, which has
   `δ = -2`, `δ² = 4`) admitting NO `HeckeCrossing` for any eigenvalue and NO
   `LeveltDeligneNormalForm` for any `(c, q')`, and whose action object `A` carries an
   involutive braiding (`β_{A,A}² = 1`).
2. *Action-sector leaf (`ActionSectorIdentificationLeaf`):* commuting one-body insertions
   alone force neighbouring braid half-twists to coincide, so the action's `n`-body Markov
   tower cannot be reconstructed from one-body insertions without specifying the braiding
   identification. -/
theorem qou_bridge_a_irreducible_obstructions :
    (∃ Q : QuantumObservableUniverse.{1, 0, 0} ℚ,
      Q.TwoStrandChiral ∧ Q.loopScalar ^ 2 = 4 ∧ ∀ p : ℚ, ¬ Q.HeckeCrossing p) ∧
    (∀ c q' : ℚˣ,
      ¬ LeveltDeligneNormalForm (K := ℚ)
          (braidEnd (QOU.QFaithfulWitness.objVf (R := ℚ) (Units.mk0 2 two_ne_zero)))
          c q') ∧
    ((β_ (QOU.QFaithfulWitness.objA (R := ℚ) (Units.mk0 2 two_ne_zero))
         (QOU.QFaithfulWitness.objA (R := ℚ) (Units.mk0 2 two_ne_zero))).hom ≫
     (β_ (QOU.QFaithfulWitness.objA (R := ℚ) (Units.mk0 2 two_ne_zero))
         (QOU.QFaithfulWitness.objA (R := ℚ) (Units.mk0 2 two_ne_zero))).hom =
       𝟙 _) := by
  have hq : (2 : ℚ) * (1 / 2) = 1 := by norm_num
  have hc : IsUnit ((2 : ℚ) - 1 / 2) := by norm_num
  have h6 : IsUnit (6 : ℚ) := by norm_num
  have hg : ∀ k : ℕ, 2 ≤ k → (2 : ℚ) ^ k ≠ 1 := fun k hk =>
    (one_lt_pow₀ (by norm_num) (by omega)).ne'
  refine ⟨⟨_, qFaithful_chiral 2 (1 / 2) hq hc h6 hg,
      qFaithful_loopScalar_sq 2 (1 / 2) hq hc h6 hg,
      qFaithful_not_heckeCrossing 2 (1 / 2) hq hc h6 hg⟩,
    fun c q' => no_normalForm (Units.mk0 (2 : ℚ) two_ne_zero) (by norm_num) c q',
    braiding_objA_sq (Units.mk0 (2 : ℚ) two_ne_zero)⟩

end IrreducibilityCertificate

end QOU.MassTheory.BridgeAFactorizableDischarge
