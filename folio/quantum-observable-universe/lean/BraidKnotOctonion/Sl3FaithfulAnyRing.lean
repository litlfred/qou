import BraidKnotOctonion.Sl3TensorWord
import BraidKnotOctonion.Sl3RSKFamily
import BraidKnotOctonion.Sl3AltIwahori

/-!
# The `𝔰𝔩₃` tower is faithful over any commutative ring: `ker ρ₃ = ⟨Alt₄⟩`

Step 3 of the any-ring faithfulness proof (bean `qou-phir`, PR #14505). The field version is
`HeckeTemperleyLieb.Sl3JimboFaithful.jHom_eq_zero_iff_toA2`, over a linearly ordered field with
`q` not a root of unity. This file proves it over **any commutative ring with `q · qi = 1`**,
with no field, order or root-of-unity hypothesis.

**The argument.** Work in the Iwahori presentation at `Q = qi²`, where `ρ(Tᵢ) = −qi · gᵢ`
(`rhoI_σ`), so `ρ(T_v)` is `(−qi)^{ℓ(v)}` times the Jimbo generators along a reduced word of `v`
(`rhoI_Tw`).

1. **A unitriangular block.** Take a family of permutations `w_y`, each sorted for a colouring
   `b_y` (increasing on each colour class), and read the coordinate `(b_y ∘ w_y, b_y)` of
   `ρ(h)`: this is `Ψ h`. By `Sl3TensorWord.jWord_top` and
   `PermColourCoset.length_lt_of_isSorted`, `Ψ(T_v)_y = (−qi)^{ℓ(v)}·[v = w_y]` whenever
   `ℓ(v) ≤ ℓ(w_y)` (`psi_Tw_of_length_le`). So by induction on `ℓ(w_y)`, every coordinate vector
   is in the range of `Ψ` (`psi_surjective`).
2. **The family.** For the Murphy indices with first row `ν₁ ≤ 3`, the permutations
   `RSK⁻¹(x) ∘ rev` with their Mirsky colourings form such a family
   (`Sl3RSKFamily.isSorted_lowCol`), injectively in `x`.
3. **Orzech.** `Ψ` kills `H · x₄ · H` and `H/⟨x₄⟩` is free on exactly those Murphy indices
   (`MurphyFirstRowIdeal.quotientBasis`). So `Ψ` induces a surjective endomorphism of a finite
   free module, which is injective; hence `ρ(z) = 0 ⇒ z ∈ H · x₄ · H` (`mem_idealFirst_of_rhoI`).
4. Transport through `σ ↦ −q·T` (`Sl3AltIwahori.toA2_eq_zero_iff`).

* **`jHom_eq_zero_iff_toA2`**: `ker ρ₃ = ⟨Alt₄⟩` over any commutative ring with `q · qi = 1`.
* **`a2Jimbo_injective`**: `H_{m+4}/⟨Alt₄⟩` acts faithfully on `V^{⊗(m+4)}`, over any such ring.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.Sl3FaithfulAnyRing

open Equiv
open QOU.SchurWeyl QOU.MassTheory.BridgeASl3Tower
open HeckeTemperleyLieb.Sl3JimboTower HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.TwBasis
open QOU.BraidKnot.Sl3TensorWord QOU.BraidKnot.Sl3AltIwahori
open QOU.BraidKnot.MurphyFirstRowIdeal (idealFirst lowIdx quotientBasis)
open QOU.BraidKnot.PermColourCoset (IsSorted length_lt_of_isSorted)

variable {R : Type*} [CommRing R] {q qi : R}

/-! ### 1. The Jimbo action in the Iwahori presentation -/

/-- The Jimbo action of the Iwahori presentation at `qi²`. -/
noncomputable def rhoI (hqi : q * qi = 1) (n : ℕ) :
    QOU.Hecke.IwahoriHecke R (qi ^ 2) n →ₐ[R] Module.End R (V R n 3) :=
  (jHom R hqi n 3).comp (toIwahoriSq R n hqi).symm.toAlgHom

theorem rhoI_apply (hqi : q * qi = 1) (n : ℕ) (x : Hecke R q qi n) :
    rhoI hqi n (toIwahoriSq R n hqi x) = jHom R hqi n 3 x := by
  simp [rhoI]

theorem toIwahoriSq_symm_σ (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    (toIwahoriSq R n hqi).symm (QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i)
      = (-qi) • Hecke.σ R q qi n i := by
  apply (toIwahoriSq R n hqi).injective
  rw [AlgEquiv.apply_symm_apply, map_smul, toIwahoriSq_σ, smul_neg, neg_smul, neg_neg,
    smul_smul, mul_comm qi q, hqi, one_smul]

theorem rhoI_σ (hqi : q * qi = 1) (n : ℕ) (i : Fin n) :
    rhoI hqi n (QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i) = (-qi) • jEnd R q qi 3 i := by
  simp only [rhoI, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, AlgEquiv.coe_algHom,
    toIwahoriSq_symm_σ, map_smul, jHom_σ]

theorem jWord_smul {n : ℕ} (ω : List (Fin n)) (c : R) (f : V R n 3) :
    jWord R q qi ω (c • f) = c • jWord R q qi ω f := by
  induction ω generalizing f with
  | nil => rfl
  | cons i ω ih =>
      change jWord R q qi ω (jEnd R q qi 3 i (c • f)) = c • jWord R q qi ω (jEnd R q qi 3 i f)
      rw [map_smul, ih]

theorem rhoI_foldl (hqi : q * qi = 1) {n : ℕ} (ω : List (Fin n))
    (h : QOU.Hecke.IwahoriHecke R (qi ^ 2) n) (f : V R n 3) :
    rhoI hqi n (ω.foldl (fun a i => QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i * a) h) f
      = (-qi) ^ ω.length • jWord R q qi ω (rhoI hqi n h f) := by
  induction ω generalizing h with
  | nil => simp
  | cons i ω ih =>
      rw [List.foldl_cons, ih, map_mul, Module.End.mul_apply, rhoI_σ, LinearMap.smul_apply,
        jWord_smul, smul_smul, List.length_cons, pow_succ (-qi) ω.length]
      rfl

/-- `ρ(T_v)` is `(−qi)^{ℓ(v)}` times the Jimbo generators along a reduced word of `v`. -/
theorem rhoI_Tw (hqi : q * qi = 1) {n : ℕ} (v : Perm (Fin (n + 1))) (f : V R n 3) :
    rhoI hqi n (Tw R (qi ^ 2) n v) f
      = (-qi) ^ (permCoxeterSystem n).length v • jWord R q qi (reducedWord n v) f := by
  rw [Tw, TwOf, rhoI_foldl, map_one, Module.End.one_apply]
  congr 2
  rw [← (reducedWord_isReduced n v), wordProd_reducedWord]

/-! ### 2. A unitriangular block -/

section Block

variable (hqi : q * qi = 1) {n : ℕ} {ι : Type*} (w : ι → Perm (Fin (n + 1)))
  (b : ι → ColorConfig n 3)

/-- The coordinates `(b_y ∘ w_y, b_y)` of the action. -/
noncomputable def psi : QOU.Hecke.IwahoriHecke R (qi ^ 2) n →ₗ[R] (ι → R) where
  toFun h y := rhoI hqi n h (δ (b y)) (b y ∘ ⇑(w y))
  map_add' x y := by funext; simp
  map_smul' c x := by funext; simp

theorem psi_apply (h : QOU.Hecke.IwahoriHecke R (qi ^ 2) n) (y : ι) :
    psi hqi w b h y = rhoI hqi n h (δ (b y)) (b y ∘ ⇑(w y)) := rfl

variable {w b}

/-- **The block is unitriangular**: below or at the length of `w_y`, the `y`-coordinate of
`ρ(T_v)` is `(−qi)^{ℓ(v)}` if `v = w_y` and `0` otherwise. -/
theorem psi_Tw_of_length_le (hs : ∀ y, IsSorted (b y) (w y)) (y : ι)
    (v : Perm (Fin (n + 1)))
    (hv : (permCoxeterSystem n).length v ≤ (permCoxeterSystem n).length (w y)) :
    psi hqi w b (Tw R (qi ^ 2) n v) y
      = if v = w y then (-qi) ^ (permCoxeterSystem n).length v else 0 := by
  rw [psi_apply, rhoI_Tw, Pi.smul_apply, smul_eq_mul]
  have hlen : (reducedWord n v).length = (permCoxeterSystem n).length v := by
    rw [← (reducedWord_isReduced n v), wordProd_reducedWord]
  rw [jWord_top R q qi (b y) (reducedWord n v) _ (fun u hu => by
    rw [hlen]
    by_cases he : u = w y
    · subst he; exact hv
    · exact hv.trans (length_lt_of_isSorted (hs y) u hu.symm he).le),
    wordProd_reducedWord]
  by_cases he : v = w y
  · subst he; simp
  · rw [if_neg he, if_neg (fun h => ?_), mul_zero]
    exact absurd (length_lt_of_isSorted (hs y) v h.symm he) (not_lt.2 hv)

/-- **Every coordinate vector is in the range**, by induction on `ℓ(w_y)`. -/
theorem single_mem_range [Fintype ι] [DecidableEq ι] (hw : Function.Injective w)
    (hs : ∀ y, IsSorted (b y) (w y)) (y : ι) :
    Pi.single y 1 ∈ LinearMap.range (psi hqi w b) := by
  induction hk : (permCoxeterSystem n).length (w y) using Nat.strong_induction_on
    generalizing y with
  | _ k ih =>
    set g := psi hqi w b (Tw R (qi ^ 2) n (w y)) with hg
    have hdiff : g - (-qi) ^ k • Pi.single y 1
        = ∑ z, (if (permCoxeterSystem n).length (w z) < k then g z else 0) • Pi.single z 1 := by
      funext z
      simp only [Pi.sub_apply, Pi.smul_apply, Finset.sum_apply, Pi.single_apply, smul_eq_mul,
        mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, if_true]
      by_cases hz : (permCoxeterSystem n).length (w z) < k
      · have hzy : z ≠ y := fun e => by rw [e] at hz; omega
        rw [if_pos hz, if_neg hzy, sub_zero]
      · rw [if_neg hz, hg, psi_Tw_of_length_le hqi hs z (w y) (by omega)]
        by_cases hzy : z = y
        · subst hzy; simp [hk]
        · rw [if_neg (fun e => hzy (hw e).symm), if_neg hzy, sub_zero]
    have hmem : (-qi) ^ k • Pi.single y (1 : R) ∈ LinearMap.range (psi hqi w b) := by
      have h1 : g ∈ LinearMap.range (psi hqi w b) := ⟨_, rfl⟩
      have h2 : g - (-qi) ^ k • Pi.single y 1 ∈ LinearMap.range (psi hqi w b) := by
        rw [hdiff]
        refine Submodule.sum_mem _ fun z _ => ?_
        by_cases hz : (permCoxeterSystem n).length (w z) < k
        · rw [if_pos hz]
          exact Submodule.smul_mem _ _ (ih _ hz z rfl)
        · rw [if_neg hz, zero_smul]
          exact Submodule.zero_mem _
      simpa using Submodule.sub_mem _ h1 h2
    have hunit : (-q) ^ k * (-qi) ^ k = 1 := by
      rw [← mul_pow, neg_mul_neg, hqi, one_pow]
    have := Submodule.smul_mem _ ((-q) ^ k) hmem
    rwa [smul_smul, hunit, one_smul] at this

theorem psi_surjective [Finite ι] (hw : Function.Injective w)
    (hs : ∀ y, IsSorted (b y) (w y)) : Function.Surjective (psi hqi w b) := by
  have : DecidableEq ι := fun y z => decidable_of_iff (w y = w z) hw.eq_iff
  have : Fintype ι := Fintype.ofFinite ι
  rw [← LinearMap.range_eq_top, eq_top_iff]
  intro f _
  rw [← Finset.univ_sum_single f]
  refine Submodule.sum_mem _ fun y _ => ?_
  have := Submodule.smul_mem _ (f y) (single_mem_range hqi hw hs y)
  rwa [← Pi.single_smul, smul_eq_mul, mul_one] at this

end Block

/-! ### 3. The family, and Orzech -/

section Faithful

open QOU.BraidKnot.Sl3RSKFamily

variable (hqi : q * qi = 1) (m : ℕ)

/-- The permutations of the Murphy indices with `ν₁ ≤ 3`. -/
abbrev LowPerms (m : ℕ) : Set (Perm (Fin (m + 3 + 1))) :=
  Set.range fun x : lowIdx m => lowPerm x.1

theorem lowPerm_val_injective :
    Function.Injective fun x : lowIdx m => lowPerm (m := m) x.1 :=
  fun _ _ h => Subtype.ext (lowPerm_injective h)

/-- Murphy indices with `ν₁ ≤ 3` and their permutations. -/
noncomputable def lowEquiv : lowIdx m ≃ LowPerms m :=
  Equiv.ofInjective _ (lowPerm_val_injective m)

/-- The colouring attached to a permutation of the family. -/
noncomputable def lowB (y : LowPerms m) : ColorConfig (m + 3) 3 :=
  lowCol ((lowEquiv m).symm y).1 ((lowEquiv m).symm y).2

theorem lowB_sorted (y : LowPerms m) : IsSorted (lowB m y) y.1 := by
  have h := isSorted_lowCol ((lowEquiv m).symm y).1 ((lowEquiv m).symm y).2
  have e : lowPerm ((lowEquiv m).symm y).1 = y.1 :=
    Equiv.apply_ofInjective_symm (lowPerm_val_injective m) y
  rw [e] at h
  exact h

/-- The coordinate map of the family. -/
noncomputable abbrev psiLow : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3) →ₗ[R] (LowPerms m → R) :=
  psi hqi (fun y : LowPerms m => y.1) (lowB m)

theorem psiLow_surjective : Function.Surjective (psiLow hqi m) :=
  psi_surjective hqi Subtype.val_injective (lowB_sorted m)

/-- `ρ` kills `H · x₄ · H`. -/
theorem rhoI_eq_zero_of_mem {z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)}
    (hz : z ∈ idealFirst R (qi ^ 2) m) : rhoI hqi (m + 3) z = 0 := by
  obtain ⟨x, rfl⟩ := (toIwahoriSq R (m + 3) hqi).surjective z
  rw [rhoI_apply]
  have hx : toA2 R q qi m x = 0 := (toA2_eq_zero_iff hqi m x).2 hz
  have := congrArg (a2Jimbo R hqi m) hx
  simpa [a2Jimbo] using this

theorem idealFirst_le_ker : idealFirst R (qi ^ 2) m ≤ LinearMap.ker (psiLow hqi m) := by
  intro z hz
  rw [LinearMap.mem_ker]
  funext y
  simp [psi_apply, rhoI_eq_zero_of_mem hqi m hz]

/-- **`ρ(z) = 0 ⇒ z ∈ H · x₄ · H`**, over any commutative ring with `q · qi = 1`. -/
theorem mem_idealFirst_of_rhoI {z : QOU.Hecke.IwahoriHecke R (qi ^ 2) (m + 3)}
    (hz : rhoI hqi (m + 3) z = 0) : z ∈ idealFirst R (qi ^ 2) m := by
  letI := invertibleSq R hqi
  set I := idealFirst R (qi ^ 2) m
  let L := I.liftQ (psiLow hqi m) (idealFirst_le_ker hqi m)
  let B := quotientBasis R (qi ^ 2) m
  let F : (lowIdx m → R) →ₗ[R] (lowIdx m → R) :=
    (LinearEquiv.funCongrLeft R R (lowEquiv m)).toLinearMap ∘ₗ L ∘ₗ B.equivFun.symm.toLinearMap
  have hL : Function.Surjective L := by
    intro f
    obtain ⟨h, rfl⟩ := psiLow_surjective hqi m f
    exact ⟨I.mkQ h, rfl⟩
  have hF : Function.Surjective F :=
    (LinearEquiv.funCongrLeft R R (lowEquiv m)).surjective.comp
      (hL.comp B.equivFun.symm.surjective)
  have hFi := OrzechProperty.injective_of_surjective_endomorphism F hF
  have hLi : Function.Injective L := by
    intro a c hac
    have := hFi (a₁ := B.equivFun a) (a₂ := B.equivFun c) (by
      have ha : B.equivFun.symm (B.equivFun a) = a := B.equivFun.symm_apply_apply a
      have hc : B.equivFun.symm (B.equivFun c) = c := B.equivFun.symm_apply_apply c
      show (LinearEquiv.funCongrLeft R R (lowEquiv m)) (L (B.equivFun.symm (B.equivFun a))) =
        (LinearEquiv.funCongrLeft R R (lowEquiv m)) (L (B.equivFun.symm (B.equivFun c)))
      rw [ha, hc, hac])
    exact B.equivFun.injective this
  have h0 : L (I.mkQ z) = 0 := by
    change psiLow hqi m z = 0
    funext y
    simp [psi_apply, hz]
  have h1 : I.mkQ z = 0 := hLi (h0.trans (map_zero L).symm)
  exact (Submodule.Quotient.mk_eq_zero I).1 h1

/-- **`𝔰𝔩₃` Schur–Weyl, kernel form, over any commutative ring.** With `q · qi = 1`, the
`𝔰𝔩₃` Jimbo representation of `H_{m+4}` kills exactly the ideal generated by `Alt₄`. -/
theorem jHom_eq_zero_iff_toA2 (x : Hecke R q qi (m + 3)) :
    jHom R hqi (m + 3) 3 x = 0 ↔ toA2 R q qi m x = 0 := by
  constructor
  · intro h
    rw [toA2_eq_zero_iff hqi m x]
    exact mem_idealFirst_of_rhoI hqi m (by rw [rhoI_apply]; exact h)
  · intro h
    have := congrArg (a2Jimbo R hqi m) h
    simpa [a2Jimbo] using this

/-- **The `A₂` quotient acts faithfully over any commutative ring**: with `q · qi = 1`,
`H_{m+4}/⟨Alt₄⟩ → End(V^{⊗(m+4)})` is injective. -/
theorem a2Jimbo_injective : Function.Injective (a2Jimbo R hqi m) := by
  rw [injective_iff_map_eq_zero]
  intro y hy
  obtain ⟨x, rfl⟩ := toA2_surjective (R := R) (q := q) (qi := qi) m y
  rw [← jHom_eq_zero_iff_toA2 hqi m x]
  simpa [a2Jimbo] using hy

end Faithful

end QOU.BraidKnot.Sl3FaithfulAnyRing
