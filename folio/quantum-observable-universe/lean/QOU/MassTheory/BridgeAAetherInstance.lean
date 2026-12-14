import QOU.MassTheory.BridgeAAssembly
import QOU.MassTheory.BridgeAP1FromAether
import HeckeTemperleyLieb.MarkovColimitState
import HeckeTemperleyLieb.TLSpinChainMarkovTrace

/-!
# Bridge A's postulate has an instance on the aether colimit

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §2d (bean `qou-xp08`).

`BridgeAAssembly.BridgeAFactorizableAction` (#13161) is the one postulate of Bridge A. Its model
in #13161 was a two-eigenvalue toy. Here it is instantiated on the **aether** itself: the
Temperley–Lieb colimit `TL_∞ = colim_n TL_{n+1}(q + q⁻¹)` with the Markov state of any Markov
tower (`MarkovColimitState`, #13145).

* `aetherTrace`: the Markov state of a `MarkovTower (q + q⁻¹) ε` is an Ocneanu `MarkovTrace` on
  `TL_∞`, with tower `H n` the image of level `n`, generator `g n = q − e_n` (from
  `BridgeAP1FromAether.heckeGen`), inverse `q⁻¹ − e_n`, Markov parameters `q − ε`, `q⁻¹ − ε`.
* `BraidInf`: the Artin group on generators `ℕ` (the stable braid group), and `braidInf_artin`:
  its generators satisfy `ArtinBraidRelations`.
* `aetherFactorizable`: an instance of `BridgeAFactorizableAction` on `aetherTrace`, with
  `Γ = BraidInf`, the monodromy `σᵢ ↦ gᵢ`, the pair embedding `TL_2 → TL_∞` at strands `i, i+1`,
  the one two-body element `g₀ ∈ TL_2`, trivial transport and scalar `1`.
* `aether_levelt`: when `[2] = q + q⁻¹` is a unit, the two-body element has the
  Levelt–Deligne normal form, derived algebraically (`heckeGen_normalForm`).
* `aether_heckeMonodromy`: `heckeMonodromy_of_factorizable` applied to this instance: the aether
  colimit carries `HeckeMonodromy`, for any shadow `ε'` with `ε'(q) = 1`.

So on the aether colimit the postulate is not a postulate: every field is constructed and both
cited inputs of #13161 are proved here. What stays open is whether the action's `n`-body sector
is this tower (the audit's §4; siblings are on its parts).

Ring-first: `K` a commutative ring, `q : Kˣ`; the only inverse is `u` with `u · [2] = 1`, for the
normal form. No measured value.
-/

namespace QOU.MassTheory.BridgeAAetherInstance

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov AlgebraTowerColimit
open QOU.MathlibExt.OcneanuTrace QOU.MassTheory.BridgeAAssembly QOU.MassTheory.BridgeAP1FromAether

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The aether's loop value `[2] = q + q⁻¹`. -/
abbrev δq : K := (q : K) + ↑q⁻¹

/-- The aether colimit `TL_∞`. -/
abbrev TLInf := Lim (TLFin K (δq q)) (incl (δq q))

/-- Level `n` into the colimit. -/
noncomputable abbrev lv (n : ℕ) : TLFin K (δq q) n →ₐ[K] TLInf q :=
  ofₐ (TLFin K (δq q)) (incl (δq q)) n

theorem hqt : (q : K) * ↑q⁻¹ = 1 := q.mul_inv

/-- The generator `gᵢ` of the colimit: `q − eᵢ` on level `i + 1`. -/
noncomputable def gInf (i : ℕ) : TLInf q := lv q (i + 1) (heckeGen (q : K) ↑q⁻¹ (Fin.last i))

/-- Its inverse `q⁻¹ − eᵢ`. -/
noncomputable def gInvInf (i : ℕ) : TLInf q :=
  lv q (i + 1) (heckeGenInv (q : K) ↑q⁻¹ (Fin.last i))

/-- `gᵢ` read at any level that contains it. -/
theorem lv_heckeGen (i : ℕ) : ∀ n (h : i < n),
    lv q n (heckeGen (q : K) ↑q⁻¹ ⟨i, h⟩) = gInf q i := by
  intro n h
  induction n, (show i + 1 ≤ n from h) using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have := incl_heckeGen (q := (q : K)) (t := ↑q⁻¹) (⟨i, hm⟩ : Fin m)
    rw [show (⟨i, h⟩ : Fin (m + 1)) = Fin.castSucc ⟨i, hm⟩ from rfl, ← this]
    simp only [lv]; rw [ofₐ_step]; exact ih hm

theorem lv_heckeGenInv (i : ℕ) : ∀ n (h : i < n),
    lv q n (heckeGenInv (q : K) ↑q⁻¹ ⟨i, h⟩) = gInvInf q i := by
  intro n h
  induction n, (show i + 1 ≤ n from h) using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    have : incl ((q : K) + ↑q⁻¹) m (heckeGenInv (q : K) ↑q⁻¹ (⟨i, hm⟩ : Fin m)) =
        heckeGenInv (q : K) ↑q⁻¹ (Fin.castSucc ⟨i, hm⟩) := by
      simp [heckeGenInv, map_sub, AlgHom.commutes, incl_e]
    rw [show (⟨i, h⟩ : Fin (m + 1)) = Fin.castSucc ⟨i, hm⟩ from rfl, ← this]
    simp only [lv]; rw [ofₐ_step]; exact ih hm

variable {q} {ε : K} (MT : MarkovTower (δq q) ε)

/-- **The aether's Markov state as an Ocneanu trace.** -/
noncomputable def aetherTrace : MarkovTrace K (TLInf q) where
  H := H (TLFin K (δq q)) (incl (δq q))
  H_mono := H_mono _ _
  g := gInf q
  g_mem n := ⟨_, rfl⟩
  ginv := gInvInf q
  ginv_mem n := ⟨_, rfl⟩
  ginv_mul n := by
    rw [gInf, gInvInf, ← map_mul, heckeGenInv_mul (hqt q), map_one]
  mul_ginv n := by
    rw [gInf, gInvInf, ← map_mul, heckeGen_mul_inv (hqt q), map_one]
  tr := MT.markovState
  tr_mul_comm := MT.markovState_comm
  tr_one := MT.markovState_one
  z := (q : K) - ε
  zinv := ↑q⁻¹ - ε
  markov n a ha := by
    obtain ⟨x, rfl⟩ := ha
    show MT.markovState (lv q n x * gInf q n) = ((q : K) - ε) * MT.markovState (lv q n x)
    rw [gInf, show lv q n x = lv q (n + 1) (incl _ n x) from (ofₐ_step _ _ n x).symm, ← map_mul,
      MT.markovState_of, MT.markovState_of, heckeGen, mul_sub, map_sub,
      ← Algebra.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, map_smul,
      MT.tr_incl, MT.tr_markov, smul_eq_mul, sub_mul]
  markov_inv n a ha := by
    obtain ⟨x, rfl⟩ := ha
    show MT.markovState (lv q n x * gInvInf q n) = (↑q⁻¹ - ε) * MT.markovState (lv q n x)
    rw [gInvInf, show lv q n x = lv q (n + 1) (incl _ n x) from (ofₐ_step _ _ n x).symm,
      ← map_mul, MT.markovState_of, MT.markovState_of, heckeGenInv, mul_sub, map_sub,
      ← Algebra.commutes, Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, map_smul,
      MT.tr_incl, MT.tr_markov, smul_eq_mul, sub_mul]

/-! ## The stable braid group -/

open FreeGroup in
/-- Artin relators on generators `ℕ`. -/
def braidRelatorsInf : Set (FreeGroup ℕ) :=
  {r | (∃ i j : ℕ, i + 2 ≤ j ∧ r = of i * of j * (of i)⁻¹ * (of j)⁻¹) ∨
    (∃ i : ℕ, r = of i * of (i + 1) * of i * (of (i + 1) * of i * of (i + 1))⁻¹)}

/-- The stable braid group `B_∞`. -/
abbrev BraidInf := PresentedGroup braidRelatorsInf

/-- The generator `σᵢ` of `B_∞`. -/
def sInf (i : ℕ) : BraidInf := PresentedGroup.of i

/-- **Artin's relations hold in `B_∞`** (by construction, so the cited input is proved). -/
theorem braidInf_artin : ArtinBraidRelations sInf where
  braid i := by
    have h := PresentedGroup.one_of_mem (rels := braidRelatorsInf) (Or.inr ⟨i, rfl⟩)
    simp only [map_mul, map_inv] at h
    exact mul_inv_eq_one.mp h
  far_comm i j hij := by
    have h := PresentedGroup.one_of_mem (rels := braidRelatorsInf) (Or.inl ⟨i, j, hij, rfl⟩)
    simp only [map_mul, map_inv] at h
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h
    exact h

/-! ## The monodromy and the instance -/

theorem gInf_mul_inv (i : ℕ) : gInf q i * gInvInf q i = 1 := by
  rw [gInf, gInvInf, ← map_mul, heckeGen_mul_inv (hqt q), map_one]

theorem gInvInf_mul (i : ℕ) : gInvInf q i * gInf q i = 1 := by
  rw [gInf, gInvInf, ← map_mul, heckeGenInv_mul (hqt q), map_one]

variable (q) in
/-- `gᵢ` as a unit of the colimit. -/
noncomputable def gUnit (i : ℕ) : (TLInf q)ˣ := ⟨gInf q i, gInvInf q i, gInf_mul_inv i, gInvInf_mul i⟩

/-- Two generators read at a common level. -/
theorem gInf_pair (i j : ℕ) (hi : i < j + 1) :
    gInf q i = lv q (j + 1) (heckeGen (q : K) ↑q⁻¹ ⟨i, hi⟩) ∧
      gInf q j = lv q (j + 1) (heckeGen (q : K) ↑q⁻¹ ⟨j, by omega⟩) :=
  ⟨(lv_heckeGen q i (j + 1) hi).symm, (lv_heckeGen q j (j + 1) (by omega)).symm⟩

theorem gUnit_relators : ∀ r ∈ braidRelatorsInf, FreeGroup.lift (gUnit q) r = 1 := by
  rintro r (⟨i, j, hij, rfl⟩ | ⟨i, rfl⟩)
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
    ext
    simp only [Units.val_mul, gUnit]
    obtain ⟨h1, h2⟩ := gInf_pair (q := q) i j (by omega)
    rw [h1, h2, ← map_mul, ← map_mul, heckeGen_far_comm (Or.inl (by simp; omega))]
  · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
    rw [mul_inv_eq_one]
    ext
    simp only [Units.val_mul, gUnit]
    obtain ⟨h1, h2⟩ := gInf_pair (q := q) i (i + 1) (by omega)
    rw [h1, h2, ← map_mul, ← map_mul, ← map_mul, ← map_mul,
      heckeGen_braid (hqt q) (Or.inl (by simp))]

variable (q) in
/-- **P1 on the aether colimit.** The stable braid group acts by `σᵢ ↦ gᵢ`. -/
noncomputable def monodromyInf : BraidInf →* (TLInf q)ˣ := PresentedGroup.toGroup gUnit_relators

theorem monodromyInf_s (i : ℕ) : (monodromyInf q (sInf i) : TLInf q) = gInf q i := by
  simp only [monodromyInf, sInf]
  erw [PresentedGroup.toGroup.of]
  rfl

/-- The pair embedding `TL_2 → TL_∞` at strands `i, i + 1`. -/
noncomputable def pairInf (i : ℕ) : TLFin K (δq q) 1 →ₐ[K] TLInf q :=
  (lv q (i + 1)).comp (pairEmbed (q : K) ↑q⁻¹ (Fin.last i))

/-- **Bridge A's postulate, instantiated on the aether colimit.** -/
noncomputable def aetherFactorizable :
    BridgeAFactorizableAction (aetherTrace MT) q BraidInf sInf (TLFin K (δq q) 1) where
  monodromy := monodromyInf q
  pairEmbed := pairInf
  twoBody := heckeGen (q : K) ↑q⁻¹ 0
  transport _ := 1
  local_factor i := by
    rw [monodromyInf_s, Units.val_one, one_mul, inv_one, Units.val_one, mul_one, pairInf,
      AlgHom.comp_apply, pairEmbed_heckeGen]
    rfl
  scalar := 1
  tower_gen i := by
    rw [monodromyInf_s, inv_one, Units.val_one, one_smul]
    rfl

/-- **The Levelt–Deligne normal form, derived.** With `u [2] = 1`, the two-body element is
`q Π₊ − q⁻¹ Π₋`. -/
theorem aether_levelt {u : K} (hu : u * δq q = 1) :
    LeveltDeligneNormalForm (aetherFactorizable MT).twoBody (aetherFactorizable MT).scalar q := by
  obtain ⟨hsum, horth, hg⟩ := heckeGen_normalForm (q := (q : K)) (t := ↑q⁻¹) hu (0 : Fin 1)
  refine ⟨_, _, hsum, horth, ?_⟩
  show heckeGen (q : K) ↑q⁻¹ 0 = _
  rw [hg]
  simp [aetherFactorizable]

/-- **The aether colimit carries the Hecke presentation, through Bridge A's assembly.** -/
theorem aether_heckeMonodromy {u : K} (hu : u * δq q = 1) {B : Type*} [Ring B]
    (ε' : TLInf q →+* B) (shadow_at_one : ε' (algebraMap K (TLInf q) q) = 1) :
    QOU.Mass.HeckeMonodromy (aetherTrace MT) q ε' :=
  @heckeMonodromy_of_factorizable _ _ _ _ _ (aetherTrace MT) q _ _ sInf _ _ _
    (aetherFactorizable MT) braidInf_artin (aether_levelt MT hu) _ _ ε' shadow_at_one

/-- **Non-vacuity.** Over any field, at every `q` with `[2] ≠ 0`, the `U_q(𝔰𝔩₂)` spin-chain
Markov tower gives an instance of Bridge A's postulate on the aether colimit. -/
noncomputable example {F : Type*} [Field F] (q : Fˣ) (h2 : δq q ≠ 0) :
    BridgeAFactorizableAction
      (aetherTrace (QOU.HeckeTemperleyLieb.TLSpinChainMarkov.spinMarkovTower (q : F) q.ne_zero
        (δ := δq q) (by simp [δq]) h2)) q BraidInf sInf (TLFin F (δq q) 1) :=
  aetherFactorizable _

end QOU.MassTheory.BridgeAAetherInstance
