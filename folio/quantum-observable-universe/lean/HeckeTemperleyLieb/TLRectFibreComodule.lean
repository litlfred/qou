import HeckeTemperleyLieb.TLRectFibreFunctor
import QOU.LiftingDescent.OqSU2FRTCoend

/-!
# Every Temperley–Lieb diagram is an `O(SU_p(2))`-comodule map (milestone M8, first part)

The fibre functor `ρ = rhoF : TLCat K δ ⥤ ModuleCat K` of `TLRectFibreFunctor.lean` sends `n`
strands to `(K²)^{⊗n}`. This file shows that every `ρ(f)` commutes with the coaction of the
corpus quantum group `O(SU_p(2)) = OqSU2 K p` on the tensor powers, with `p = q⁻¹`.

**Why `p = q⁻¹`.** The corpus presents `O(SU_p(2))` as the Tannaka coend of the fundamental data
`fundData p`, whose cup and cap both have the matrix `qForm p = ((0, 1), (−p, 0))`
(`OqSU2FRTCoend.lean`). The weights of `ρ` use the cap form `capE q = ((0, 1), (−q⁻¹, 0))` and the
cup tensor `cupX q = ((0, −q), (1, 0))`. So `capE q = qForm p` and `cupX q = −q · qForm p` exactly
when `p = q⁻¹` (`qForm_eq_capE`, `cupX_eq_qForm`); the scalar `−q` does not affect invariance.

**Why the statement reduces to the cap and the cup.** For a `K`-linear map
`F : (K²)^{⊗n} → (K²)^{⊗m}` and a corepresentation `M` (a `2 × 2` array of elements of a
`K`-algebra `A`), `IsComod A M F` says that `F` commutes with the coactions,
`(F ⊗ id) ∘ coact n = coact m ∘ F`; on the word basis this is `F · M^{⊗n} = M^{⊗m} · F`
(`isComod_iff`), with the tensor power `tpow` of the corpus Tannaka files, an ordered product
(the entries of `M` do not commute, and no step reorders them). The property is closed under sums, scalars, composition and the
identity, and under adding a through strand on the right (the last tensor factor sits on the
right in both products). The intertwining equations of `fundData p` say precisely that the cap
and the cup on the last two strands are comodule maps (`CapInv`, `CupInv`). Every generator
`Uᵢ` is a cap followed by a cup, with strands added (`Cap_comp_Cup`, `addD_U`), every square
diagram is a product of generators (`dg_mem_range`), and a rectangular diagram `n → m` is reached
by bending: for `n < m`, precompose with the cap, whose `ρ` has a right inverse over `K` (its
entry `E[0, 1] = 1`); for `n > m`, postcompose with the cup, whose `ρ` has a left inverse (its
entry `X[0, 1] = −q` is a unit). Unlike the functoriality proof of M7, no non-zero-divisor
hypothesis on `δ` and no passage through `ℤ[T, T⁻¹]` is needed: functoriality `rhoM_comp` is
already available over every commutative ring.

## Main statements

* `isComod_rhoM_of_intertwines` — for every `M` intertwining `fundData p` (`p = q⁻¹`, `q` a unit,
  `δ = −(q + q⁻¹)`) and every morphism `f` of `TLCat K δ`: `IsComod A M (rhoM q f)`.
* `isComod_rho_oqSU2`, `isComod_rho_coend` — every diagram `d : n → m` is a comodule map for
  the generating matrix `oqMatrix p` of `OqSU2 K p` and for the universal matrix of the coend.
* `coact`, `coact_natural`, `isComod_iff` — the coaction `e_w ↦ ∑_v e_v ⊗ M^{⊗n}_{v w}` (the
  corpus `coaction` formula) on `(Fin n → Fin 2) → K`; a comodule map commutes with it, and on
  the word basis this is the intertwining equation `F · M^{⊗n} = M^{⊗m} · F`.
* `rhoF_map_comodule` — **the functor `rhoF` lands in comodules**: for every `f : X ⟶ Y`,
  `(ρ(f) ⊗ id) ∘ coact = coact ∘ ρ(f)` for `O(SU_p(2))`.

No R-matrix, braiding or vertex operator occurs; only the cap and the cup, and the entries of the
corepresentation matrix are never assumed to commute.

## Not proved here

* **Fullness** (quantum Schur–Weyl / first fundamental theorem for `U_q(sl₂)`): that every
  comodule map `(K²)^{⊗n} → (K²)^{⊗m}` is `ρ(f)` for some `f`. The missing ingredient is the
  upper bound `rank Hom_comod((K²)^{⊗n}, (K²)^{⊗m}) ≤ #TLDiagram n m` (a Catalan number), which
  needs the PBW basis of `OqSU2` (`OqSU2PBW`) to read the comodule equations coefficientwise,
  and over a ring a statement about free summands; faithfulness (`rhoF_faithful`, over a domain)
  supplies the matching lower bound.
* The comodule category itself as a Mathlib category, and the factorisation of `rhoF` through
  its forgetful functor as a functor (stated here morphism by morphism).
* The link to the corpus `coaction` of `MathlibExt/TannakaFibreFunctor.lean` as stated there:
  that one needs a monoidal source category, and `TLCat` has no `MonoidalCategory` instance yet
  (milestone M4b). `coact` here is the same formula on the same word basis.
* Milestones M9 and M10.
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.TLRectFibre

open CategoryTheory RTL RTL.Assoc QOU.HeckeTemperleyLieb.TLRect
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open Coproduct

-- Lean v4.32: restore the pre-v4.32 defeq behaviour for definitional synonyms inside
-- `simp`/`rw` (Mathlib idiom).
set_option backward.isDefEq.respectTransparency false

universe u

variable {K : Type u} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-! ## The coaction and the comodule-map property -/

open TensorProduct in
/-- The coaction of the corepresentation matrix `M` on `(K²)^{⊗n} = (Fin n → Fin 2) → K`, in the
corpus form `coaction`: `e_w ↦ ∑_v e_v ⊗ M^{⊗n}_{v w}`. -/
noncomputable def coact (M : Fin 2 → Fin 2 → A) (n : ℕ) :
    ((Fin n → Fin 2) → K) →ₗ[K] ((Fin n → Fin 2) → K) ⊗[K] A :=
  (Pi.basisFun K (Fin n → Fin 2)).constr K fun w => ∑ v, Pi.single v 1 ⊗ₜ[K] tpow M n v w

open TensorProduct in
theorem coact_single (M : Fin 2 → Fin 2 → A) (n : ℕ) (w : Fin n → Fin 2) :
    coact M n (Pi.single w 1) = ∑ v, Pi.single v 1 ⊗ₜ[K] tpow M n v w := by
  rw [coact, ← Pi.basisFun_apply, Module.Basis.constr_basis]

variable (A) in
/-- `F : (K²)^{⊗n} → (K²)^{⊗m}` is a **comodule map** for the corepresentation matrix `M`: it
commutes with the coactions, `(F ⊗ id) ∘ coact n = coact m ∘ F`. On the word basis this says
`F · M^{⊗n} = M^{⊗m} · F` (`isComod_iff`), the single-morphism form of the corpus
`Intertwines`; the entries of `M` need not commute with each other, so the order of the two
products matters and is never changed. -/
def IsComod (M : Fin 2 → Fin 2 → A) {n m : ℕ}
    (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) : Prop :=
  LinearMap.rTensor A F ∘ₗ coact M n = coact M m ∘ₗ F

variable {M : Fin 2 → Fin 2 → A}

section Iff

open TensorProduct

/-- Read the `A`-component at the word `u`: `e_v ⊗ a ↦ δ_{u v} a`. -/
noncomputable def evW {n : ℕ} (u : Fin n → Fin 2) : ((Fin n → Fin 2) → K) ⊗[K] A →ₗ[K] A :=
  TensorProduct.lid K A ∘ₗ LinearMap.rTensor A (LinearMap.proj u)

theorem evW_sum {n : ℕ} (a : (Fin n → Fin 2) → A) (u : Fin n → Fin 2) :
    evW u (∑ v, Pi.single v (1 : K) ⊗ₜ[K] a v) = a u := by
  simp [evW, map_sum, Pi.single_apply]

theorem comodL_single {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (w' : Fin n → Fin 2) :
    (LinearMap.rTensor A F ∘ₗ coact M n) (Pi.single w' 1) =
      ∑ u, Pi.single u (1 : K) ⊗ₜ[K] ∑ v, coeff F u v • tpow M n v w' := by
  have hcol : ∀ v : Fin n → Fin 2, F (Pi.single v 1) = ∑ u, coeff F u v • Pi.single u 1 :=
    fun v => vec_eq_sum _
  simp only [LinearMap.comp_apply, coact_single, map_sum, LinearMap.rTensor_tmul, hcol,
    TensorProduct.sum_tmul]
  rw [Finset.sum_comm]
  simp only [TensorProduct.tmul_sum, TensorProduct.smul_tmul]

theorem comodR_single {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (w' : Fin n → Fin 2) :
    (coact M m ∘ₗ F) (Pi.single w' 1) =
      ∑ u, Pi.single u (1 : K) ⊗ₜ[K] ∑ v, coeff F v w' • tpow M m u v := by
  rw [LinearMap.comp_apply, vec_eq_sum (F (Pi.single w' 1))]
  simp only [map_sum, map_smul, coact_single, Finset.smul_sum]
  rw [Finset.sum_comm]
  simp only [TensorProduct.tmul_sum, TensorProduct.tmul_smul]
  rfl

/-- **The comodule property on the word basis**: `F · M^{⊗n} = M^{⊗m} · F`, entry by entry, with
the products in this order. -/
theorem isComod_iff {n m : ℕ} (F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) :
    IsComod A M F ↔
      ∀ w w', ∑ v, coeff F w v • tpow M n v w' = ∑ v, coeff F v w' • tpow M m w v := by
  unfold IsComod
  constructor
  · intro h w w'
    have := congrArg (fun G => evW w (G (Pi.single w' 1))) h
    simp only [comodL_single, comodR_single, evW_sum] at this
    exact this
  · intro h
    apply (Pi.basisFun K (Fin n → Fin 2)).ext
    intro w'
    rw [Pi.basisFun_apply, comodL_single, comodR_single]
    exact Finset.sum_congr rfl fun u _ => congrArg _ (h u w')

end Iff

theorem isComod_one (n : ℕ) :
    IsComod A M (LinearMap.id : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin n → Fin 2) → K)) := by
  unfold IsComod
  rw [LinearMap.rTensor_id, LinearMap.id_comp, LinearMap.comp_id]

theorem isComod_zero {n m : ℕ} :
    IsComod A M (0 : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)) := by
  rw [isComod_iff]; intro w w'; simp

theorem isComod_add {n m : ℕ} {F G : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) (hG : IsComod A M G) : IsComod A M (F + G) := by
  rw [isComod_iff] at *
  intro w w'
  simp only [coeff_add, add_smul, Finset.sum_add_distrib, hF w w', hG w w']

theorem isComod_smul {n m : ℕ} (r : K) {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) : IsComod A M (r • F) := by
  rw [isComod_iff] at *
  intro w w'
  simp only [coeff_smul, mul_smul, ← Finset.smul_sum, hF w w']

theorem isComod_sum {n m : ℕ} {ι : Type*} [DecidableEq ι] (s : Finset ι)
    (F : ι → ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K))
    (hF : ∀ j ∈ s, IsComod A M (F j)) : IsComod A M (∑ j ∈ s, F j) := by
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact isComod_zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact isComod_add (hF a (Finset.mem_insert_self a s))
      (ih fun j hj => hF j (Finset.mem_insert_of_mem hj))

/-- **Comodule maps compose.** -/
theorem isComod_mul {n m k : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    {G : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin k → Fin 2) → K)} (hF : IsComod A M F)
    (hG : IsComod A M G) : IsComod A M (G ∘ₗ F) := by
  unfold IsComod at *
  rw [LinearMap.rTensor_comp, LinearMap.comp_assoc, hF, ← LinearMap.comp_assoc, hG,
    LinearMap.comp_assoc]

/-- **Right cancellation.** If `G ∘ F` and `F` are comodule maps and `F` has a right inverse
over `K`, then `G` is a comodule map. -/
theorem isComod_of_mul_right {n m k : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    {G : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin k → Fin 2) → K)} (hGF : IsComod A M (G ∘ₗ F))
    (hF : IsComod A M F) {S : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin n → Fin 2) → K)}
    (hS : F ∘ₗ S = LinearMap.id) : IsComod A M G := by
  unfold IsComod at *
  have h1 : LinearMap.rTensor A G ∘ₗ coact M m ∘ₗ F = coact M k ∘ₗ G ∘ₗ F := by
    rw [← hF, ← LinearMap.comp_assoc, ← LinearMap.rTensor_comp, hGF]
  have h2 := congrArg (· ∘ₗ S) h1
  simp only [LinearMap.comp_assoc, hS, LinearMap.comp_id] at h2
  exact h2

/-- **Left cancellation.** If `F` and `F ∘ G` are comodule maps and `F` has a left inverse over
`K`, then `G` is a comodule map. -/
theorem isComod_of_mul_left {n m k : ℕ} {F : ((Fin m → Fin 2) → K) →ₗ[K] ((Fin k → Fin 2) → K)}
    {G : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)} (hFG : IsComod A M (F ∘ₗ G))
    (hF : IsComod A M F) {S : ((Fin k → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hS : S ∘ₗ F = LinearMap.id) : IsComod A M G := by
  unfold IsComod at *
  have h1 : LinearMap.rTensor A F ∘ₗ LinearMap.rTensor A G ∘ₗ coact M n =
      LinearMap.rTensor A F ∘ₗ coact M m ∘ₗ G := by
    rw [← LinearMap.comp_assoc, ← LinearMap.rTensor_comp, hFG, ← LinearMap.comp_assoc, ← hF,
      LinearMap.comp_assoc]
  have h2 := congrArg (LinearMap.rTensor A S ∘ₗ ·) h1
  simp only [← LinearMap.comp_assoc, ← LinearMap.rTensor_comp, hS, LinearMap.rTensor_id,
    LinearMap.id_comp] at h2
  exact h2

/-! ## Words with one or two more letters -/

/-- Append a letter to a word. -/
abbrev sn {n : ℕ} (u : Fin n → Fin 2) (a : Fin 2) : Fin (n + 1) → Fin 2 := Fin.snoc u a

theorem sum_sn {N : Type*} [AddCommMonoid N] {n : ℕ} (g : (Fin (n + 1) → Fin 2) → N) :
    ∑ v, g v = ∑ u, ∑ a, g (sn u a) := by
  rw [← (splitW n).symm.sum_comp, Fintype.sum_prod_type]
  rfl

theorem exists_sn {n : ℕ} (v : Fin (n + 1) → Fin 2) : ∃ u a, v = sn u a :=
  ⟨Fin.init v, v (Fin.last n), (Fin.snoc_init_self v).symm⟩

@[simp] theorem init_sn {n : ℕ} (u : Fin n → Fin 2) (a : Fin 2) : Fin.init (sn u a) = u :=
  Fin.init_snoc _ _

@[simp] theorem sn_last {n : ℕ} (u : Fin n → Fin 2) (a : Fin 2) : sn u a (Fin.last n) = a :=
  Fin.snoc_last _ _

theorem sn_inj {n : ℕ} {u u' : Fin n → Fin 2} {a a' : Fin 2} : sn u a = sn u' a' ↔ u = u' ∧ a = a' := by
  constructor
  · intro h
    exact ⟨by simpa [sn] using congrArg Fin.init h, by simpa [sn] using congrFun h (Fin.last n)⟩
  · rintro ⟨rfl, rfl⟩; rfl

/-- **Tensor powers peel off their last factor, on the right.** The order of the product is kept:
the entries of `M` are not assumed to commute. -/
theorem tpow_sn (M : Fin 2 → Fin 2 → A) {n : ℕ} (u u' : Fin n → Fin 2) (a a' : Fin 2) :
    tpow M (n + 1) (sn u a) (sn u' a') = tpow M n u u' * M a a' := by
  unfold tpow
  rw [List.ofFn_succ', List.prod_concat]
  simp [sn, Fin.snoc_castSucc, Fin.snoc_last]

theorem restr_sn2 {N : ℕ} (u : Fin N → Fin 2) (a b : Fin 2) : restr (sn (sn u a) b) = u := by
  funext j
  simp only [restr, sn]
  have h1 : (⟨j.val, by omega⟩ : Fin (N + 2)) = Fin.castSucc (Fin.castSucc j) := rfl
  rw [h1, Fin.snoc_castSucc, Fin.snoc_castSucc]

theorem wordAt_sn2_N {N : ℕ} (u : Fin N → Fin 2) (a b : Fin 2) : wordAt (sn (sn u a) b) N = a := by
  rw [wordAt_of_lt _ (by omega)]
  have h1 : (⟨N, by omega⟩ : Fin (N + 2)) = Fin.castSucc (Fin.last N) := rfl
  simp only [sn]
  rw [h1, Fin.snoc_castSucc, Fin.snoc_last]

theorem wordAt_sn2_N1 {N : ℕ} (u : Fin N → Fin 2) (a b : Fin 2) :
    wordAt (sn (sn u a) b) (N + 1) = b := by
  rw [wordAt_of_lt _ (by omega)]
  have h1 : (⟨N + 1, by omega⟩ : Fin (N + 2)) = Fin.last (N + 1) := rfl
  simp only [sn]
  rw [h1, Fin.snoc_last]

theorem extW_eq {N : ℕ} (x : Fin N → Fin 2) : extW x = sn (sn x 0) 1 := by
  obtain ⟨u, a, b, h⟩ : ∃ u a b, extW x = sn (sn u a) b := by
    obtain ⟨v, b, hv⟩ := exists_sn (extW x)
    obtain ⟨u, a, rfl⟩ := exists_sn v
    exact ⟨u, a, b, hv⟩
  have hu : u = x := by
    rw [← restr_sn2 u a b, ← h]; funext j; simp [restr, extW, j.isLt]
  have ha : a = 0 := by
    rw [← wordAt_sn2_N u a b, ← h, wordAt_of_lt _ (by omega)]; simp [extW]
  have hb : b = 1 := by
    rw [← wordAt_sn2_N1 u a b, ← h, wordAt_of_lt _ (by omega)]; simp [extW]
  rw [h, hu, ha, hb]

/-! ## The cap and the cup -/

/-- ρ of the cap `N + 2 → N` on words split as `u a b`. -/
theorem rho_Cap_sn (q : K) {N : ℕ} (x u : Fin N → Fin 2) (a b : Fin 2) :
    rho q (TLRect.Cap N) x (sn (sn u a) b) = (if x = u then 1 else 0) * capE q a b := by
  rw [rho_Cap, restr_sn2, wordAt_sn2_N, wordAt_sn2_N1]

/-- ρ of the cup `N → N + 2` on words split as `u a b`: the cup tensor `X = cupX q` on the two new
letters, in their order. It is read off from `∩ ≫ ∪ = U_N` (`Cap_comp_Cup`, no loop) and the
generator formula `rho_Ugen`, by evaluating at a word ending in `0, 1`, where `E[0, 1] = 1`. -/
theorem rho_Cup_sn (q : K) (hq : IsUnit q) {N : ℕ} (u x : Fin N → Fin 2) (a b : Fin 2) :
    rho q (TLRect.Cup N) (sn (sn u a) b) x = (if u = x then 1 else 0) * cupX q a b := by
  have h := rho_comp q hq (Cap_comp_Cup (N := N))
  rw [pow_zero, one_smul] at h
  have e := congrArg (fun F => coeff F (sn (sn u a) b) (extW x)) h
  simp only [coeff_comp, coeff_rhoL] at e
  rw [sum_mul_rhoCap q (rho q (TLRect.Cup N)), rho_Ugen, extW_eq, restr_sn2, wordAt_sn2_N, wordAt_sn2_N1,
    wordAt_sn2_N, wordAt_sn2_N1] at e
  have hE : capE q 0 1 = 1 := by simp [capE]
  rw [hE, mul_one, one_mul] at e
  rw [e, mul_comm]
  congr 1
  have hiff : (∀ p ∈ offI (N + 2) N, wordAt (sn (sn x 0) 1) p = wordAt (sn (sn u a) b) p) ↔
      u = x := by
    rw [← forall_wordAt_iff]
    constructor
    · intro hh p hp
      have hpN := Finset.mem_range.mp hp
      have := hh p (by simp [offI]; omega)
      rw [← restr_sn2 x 0 1, ← restr_sn2 u a b]
      simpa [restr, wordAt, hpN, show p < N + 2 by omega] using this
    · intro hh p hp
      have hpN : p < N := by simp [offI] at hp; omega
      have := hh p (Finset.mem_range.mpr hpN)
      rw [← restr_sn2 x 0 1, ← restr_sn2 u a b] at this
      simpa [restr, wordAt, hpN, show p < N + 2 by omega] using this
  simp only [hiff]

/-- `ρ(∩)` has a right inverse over `K`: the map `e_x ↦ e_{x 0 1}`. -/
theorem rho_Cap_rinv (q : K) (N : ℕ) :
    rhoL q (TLRect.Cap N) ∘ₗ ofCoeff (fun (y : Fin (N + 2) → Fin 2) (x : Fin N → Fin 2) =>
      if y = sn (sn x 0) 1 then (1 : K) else 0) = LinearMap.id := by
  refine ext_coeff fun x x' => ?_
  rw [coeff_comp, coeff_id]
  simp_rw [coeff_rhoL, coeff_ofCoeff, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _), rho_Cap_sn]
  simp [capE]

/-- `ρ(∪)` has a left inverse over `K`: read the word `x 0 1` and divide by `X[0, 1] = −q`. -/
theorem rho_Cup_linv (q : K) (hq : IsUnit q) (N : ℕ) :
    ofCoeff (fun (x : Fin N → Fin 2) (z : Fin (N + 2) → Fin 2) =>
      if z = sn (sn x 0) 1 then -Ring.inverse q else (0 : K)) ∘ₗ rhoL q (TLRect.Cup N) =
      LinearMap.id := by
  refine ext_coeff fun x x' => ?_
  rw [coeff_comp, coeff_id]
  simp_rw [coeff_rhoL, coeff_ofCoeff, ite_mul, zero_mul]
  rw [Finset.sum_ite_eq' Finset.univ, if_pos (Finset.mem_univ _), rho_Cup_sn q hq]
  simp only [cupX]
  split_ifs <;> simp [Ring.inverse_mul_cancel q hq]

/-! ## The cap and the cup are comodule maps -/

section CapCup

/-- The **cap equations**: `∑_{a,b} E[a,b] M[a,a'] M[b,b'] = E[a',b']`, i.e. the cap form is
invariant under the corepresentation matrix. -/
def CapInv (q : K) (M' : Fin 2 → Fin 2 → A) : Prop :=
  ∀ a' b' : Fin 2, ∑ a, ∑ b, capE q a b • (M' a a' * M' b b') = algebraMap K A (capE q a' b')

/-- The **cup equations**: `∑_{a',b'} M[a,a'] M[b,b'] X[a',b'] = X[a,b]`, i.e. the cup tensor is
invariant. -/
def CupInv (q : K) (M' : Fin 2 → Fin 2 → A) : Prop :=
  ∀ a b : Fin 2, ∑ a', ∑ b', cupX q a' b' • (M' a a' * M' b b') = algebraMap K A (cupX q a b)

variable {q : K}

/-- **The cap is a comodule map** once the cap form is invariant. The tensor power on `N + 2`
letters is the one on `N` letters times the last two factors, in that order, so the cap
equations apply to the last two factors and the first `N` are left alone. -/
theorem isComod_Cap (hcap : CapInv q M) (N : ℕ) : IsComod A M (rhoL q (TLRect.Cap N)) := by
  rw [isComod_iff]
  intro w w'
  simp only [coeff_rhoL]
  obtain ⟨v', b', rfl⟩ := exists_sn w'
  obtain ⟨u', a', rfl⟩ := exists_sn v'
  rw [sum_sn]
  simp_rw [sum_sn (n := N), rho_Cap_sn, tpow_sn, ite_mul, one_mul, zero_mul, ite_smul, zero_smul]
  simp_rw [Finset.sum_ite_irrel, Finset.sum_const_zero]
  rw [Finset.sum_ite_eq Finset.univ w, if_pos (Finset.mem_univ _)]
  rw [Finset.sum_ite_eq' Finset.univ u', if_pos (Finset.mem_univ _)]
  have h := hcap a' b'
  calc ∑ a, ∑ b, capE q a b • (tpow M N w u' * M a a' * M b b')
      = tpow M N w u' * ∑ a, ∑ b, capE q a b • (M a a' * M b b') := by
        simp only [Finset.mul_sum, mul_smul_comm, mul_assoc]
    _ = capE q a' b' • tpow M N w u' := by
        rw [h, Algebra.smul_def, Algebra.commutes]

/-- **The cup is a comodule map** once the cup tensor is invariant. -/
theorem isComod_Cup (hcup : CupInv q M) (hq : IsUnit q) (N : ℕ) :
    IsComod A M (rhoL q (TLRect.Cup N)) := by
  rw [isComod_iff]
  intro w w'
  simp only [coeff_rhoL]
  obtain ⟨v, b, rfl⟩ := exists_sn w
  obtain ⟨u, a, rfl⟩ := exists_sn v
  rw [sum_sn]
  simp_rw [sum_sn (n := N), rho_Cup_sn q hq, tpow_sn, ite_mul, one_mul, zero_mul, ite_smul,
    zero_smul]
  simp_rw [Finset.sum_ite_irrel, Finset.sum_const_zero]
  rw [Finset.sum_ite_eq Finset.univ u, if_pos (Finset.mem_univ _)]
  rw [Finset.sum_ite_eq' Finset.univ w', if_pos (Finset.mem_univ _)]
  have h := hcup a b
  calc cupX q a b • tpow M N u w'
      = tpow M N u w' * algebraMap K A (cupX q a b) := by
        rw [Algebra.smul_def, Algebra.commutes]
    _ = ∑ a', ∑ b', cupX q a' b' • (tpow M N u w' * M a a' * M b b') := by
        rw [← h]
        simp only [Finset.mul_sum, mul_smul_comm, mul_assoc]

end CapCup

/-! ## Adding a strand on the right -/

/-- **Adding a through strand keeps the comodule property.** `F ⊗ 1 = addR F` acts on the last
letter by the identity; the last factor of the tensor power sits on the right in both products,
so it passes through unchanged. -/
theorem isComod_addStrand {n m : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) : IsComod A M (addR F) := by
  rw [isComod_iff] at *
  intro w w'
  obtain ⟨u, a, rfl⟩ := exists_sn w
  obtain ⟨u', a', rfl⟩ := exists_sn w'
  rw [sum_sn, sum_sn]
  simp only [coeff_addR, tpow_sn, init_sn, sn_last, mul_ite, mul_one, mul_zero,
    ite_smul, zero_smul]
  simp only [Finset.sum_ite_eq' Finset.univ a, Finset.sum_ite_eq Finset.univ a',
    Finset.mem_univ, if_true, ← smul_mul_assoc]
  rw [← Finset.sum_mul, ← Finset.sum_mul, hF u u']

/-- `ρ(d ⊔ |) = ρ(d) ⊗ 1`. -/
theorem rhoL_addD (q : K) {n m : ℕ} (d : TLDiagram n m) : rhoL q (addD d) = addR (rhoL q d) :=
  ext_coeff fun x y => by rw [coeff_rhoL, coeff_addR, coeff_rhoL, rho_addD]

theorem isComod_addD (q : K) {n m : ℕ} {d : TLDiagram n m} (hd : IsComod A M (rhoL q d)) :
    IsComod A M (rhoL q (addD d)) := by
  rw [rhoL_addD]; exact isComod_addStrand hd

/-! ## The generators `Uᵢ` -/

/-- **Every generator `Uᵢ` is a comodule map.** On `i + 2` strands, `Uᵢ` is the cap followed by the
cup (`Cap_comp_Cup`); on more strands it is that diagram with through strands added on the right
(`addD_U`). -/
theorem isComod_U {q : K} (hq : IsUnit q) (hcap : CapInv q M) (hcup : CupInv q M) {N i : ℕ}
    (h : i + 1 < N) : IsComod A M (rhoL q (TLRect.U N i h)) := by
  obtain ⟨k, rfl⟩ : ∃ k, N = i + 2 + k := ⟨N - (i + 2), by omega⟩
  induction k with
  | zero =>
    have e := rho_comp q hq (Cap_comp_Cup (N := i))
    rw [pow_zero, one_smul] at e
    have := isComod_mul (isComod_Cap hcap i) (isComod_Cup hcup hq i)
    rw [e] at this
    exact this
  | succ k ih =>
    have := isComod_addD q (ih (by omega))
    rw [addD_U] at this
    exact this

/-! ## Every morphism of `TLCat` is a comodule map -/

section AllMorphisms

variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q))
  (hcap : CapInv q M) (hcup : CupInv q M)

/-- The property is linear in the morphism: it suffices to check the basis diagrams. -/
theorem isComod_rhoM_of_dg {n m : ℕ} (h : ∀ d : TLDiagram n m, IsComod A M (rhoL q d))
    (f : obj δ n ⟶ obj δ m) : IsComod A M (rhoM q f) :=
  isComod_sum _ _ fun d _ => isComod_smul _ (h d)

include hq hδ in
theorem isComod_rhoM_comp {X Y Z : TLCat K δ} {f : X ⟶ Y} {g : Y ⟶ Z}
    (hf : IsComod A M (rhoM q f)) (hg : IsComod A M (rhoM q g)) : IsComod A M (rhoM q (f ≫ g)) := by
  rw [rhoM_comp hq hδ]; exact isComod_mul hf hg

include hq hδ hcap hcup in
/-- The image of the Temperley–Lieb algebra in `End(n + 1)` consists of comodule maps: it is
generated by the `Uᵢ`. -/
theorem isComod_toEnd (n : ℕ) (x : TLFin K δ n) : IsComod A M (rhoM q (toEnd δ n x)) := by
  induction mem_adjoin_e x using Algebra.adjoin_induction with
  | mem y hy =>
    obtain ⟨i, rfl⟩ := hy
    rw [toEnd_e, rhoM_dg]
    exact isComod_U hq hcap hcup _
  | algebraMap r =>
    rw [AlgHom.commutes, Algebra.algebraMap_eq_smul_one, rhoM_smul]
    refine isComod_smul r ?_
    rw [show (1 : End (obj δ (n + 1))) = 𝟙 _ from rfl, rhoM_id]
    exact isComod_one _
  | add x y _ _ hx hy => rw [map_add, rhoM_add]; exact isComod_add hx hy
  | mul x y _ _ hx hy => rw [toEnd_mul]; exact isComod_rhoM_comp hq hδ hy hx

include hq hδ hcap hcup in
/-- **Square diagrams are comodule maps**: each lies in the image of the algebra
(`dg_mem_range`). -/
theorem isComod_square (N : ℕ) (d : TLDiagram N N) : IsComod A M (rhoL q d) := by
  cases N with
  | zero =>
    have : d = TLDiagram.id 0 := TLDiagram.ext' (by
      have h1 := d.len; have h2 := (TLDiagram.id 0).len
      rw [List.length_eq_zero_iff.mp h1, List.length_eq_zero_iff.mp h2])
    rw [this, rho_id]; exact isComod_one 0
  | succ n =>
    obtain ⟨x, hx⟩ := dg_mem_range δ n d
    rw [← rhoM_dg q (δ := δ), ← hx]
    exact isComod_toEnd hq hδ hcap hcup n x

include hq hδ hcap hcup in
/-- **Morphisms `n → m` with `n ≤ m`.** Induction on `m − n`: `∩ ≫ f` is a comodule map
(`n + 2 ≤ m`), `ρ(∩ ≫ f) = ρ(f) ρ(∩)`, `ρ(∩)` is a comodule map with a right inverse, so `ρ(f)` is
one. -/
theorem isComod_le : ∀ (k n m : ℕ), m - n = k → n ≤ m → ∀ f : obj δ n ⟶ obj δ m,
    IsComod A M (rhoM q f) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hnm f
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f, rhoM_zero]; exact isComod_zero
    by_cases heq : n = m
    · subst heq; exact isComod_rhoM_of_dg (isComod_square hq hδ hcap hcup n) f
    have hC := ih (m - (n + 2)) (by omega) (n + 2) m rfl (by omega) (dg (TLRect.Cap n) ≫ f)
    rw [rhoM_comp hq hδ, rhoM_dg] at hC
    exact isComod_of_mul_right hC (isComod_Cap hcap n) (rho_Cap_rinv q n)

include hq hδ hcap hcup in
/-- **Morphisms `n → m` with `m ≤ n`.** Induction on `n − m`: `f ≫ ∪` is a comodule map
(`m + 2 ≤ n`), `ρ(f ≫ ∪) = ρ(∪) ρ(f)`, and `ρ(∪)` is a comodule map with a left inverse (its entry
`X[0, 1] = −q` is a unit). No non-zero-divisor hypothesis on `δ` is needed. -/
theorem isComod_ge : ∀ (k n m : ℕ), n - m = k → m ≤ n → ∀ f : obj δ n ⟶ obj δ m,
    IsComod A M (rhoM q f) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    intro n m hk hnm f
    by_cases hpar : (n + m) % 2 = 1
    · rw [hom_eq_zero_of_odd hpar f, rhoM_zero]; exact isComod_zero
    by_cases heq : n = m
    · subst heq; exact isComod_rhoM_of_dg (isComod_square hq hδ hcap hcup n) f
    have hU := ih (n - (m + 2)) (by omega) n (m + 2) rfl (by omega) (f ≫ dg (TLRect.Cup m))
    rw [rhoM_comp hq hδ, rhoM_dg] at hU
    exact isComod_of_mul_left hU (isComod_Cup hcup hq m) (rho_Cup_linv q hq m)

include hq hδ hcap hcup in
/-- **Every morphism of `TLCat K δ` is a comodule map**, for a corepresentation matrix `M` under
which the cap form and the cup tensor are invariant. -/
theorem isComod_rhoM {X Y : TLCat K δ} (f : X ⟶ Y) : IsComod A M (rhoM q f) := by
  change obj δ X.n ⟶ obj δ Y.n at f
  rcases le_total X.n Y.n with h | h
  · exact isComod_le hq hδ hcap hcup _ X.n Y.n rfl h f
  · exact isComod_ge hq hδ hcap hcup _ X.n Y.n rfl h f

end AllMorphisms

/-- **Every Temperley–Lieb diagram is a comodule map.** -/
theorem isComod_rho {q : K} (hq : IsUnit q) (hcap : CapInv q M) (hcup : CupInv q M) {n m : ℕ}
    (d : TLDiagram n m) : IsComod A M (rhoL q d) := by
  have := isComod_rhoM hq rfl hcap hcup (dg (δ := -(q + Ring.inverse q)) d)
  rwa [rhoM_dg] at this

/-! ## The corpus `O(SU_q(2))` side: `qForm p` at `p = q⁻¹` -/

section Corpus

variable {q : K} (p : Kˣ) (hp : (p : K) = Ring.inverse q)
include hp

/-- **The corpus form at `p = q⁻¹` is the cap form**: `qForm p = ((0, 1), (−p, 0)) = capE q`. -/
theorem qForm_eq_capE (a b : Fin 2) : qForm p a b = capE q a b := by
  fin_cases a <;> fin_cases b <;> simp [qForm, capE, hp]

/-- The cup tensor is `−q` times the corpus form: `X = ((0, −q), (1, 0)) = −q · qForm p`. -/
theorem cupX_eq_qForm (hq : IsUnit q) (a b : Fin 2) : cupX q a b = -q * qForm p a b := by
  fin_cases a <;> fin_cases b <;> simp [qForm, cupX, hp, Ring.mul_inverse_cancel q hq]

variable {p}

/-- The cap equations of `fundData p` are `CapInv q`. -/
theorem capInv_of_intertwines {M : Fin 2 → Fin 2 → A}
    (hM : Intertwines (fundData p) M) : CapInv q M := by
  obtain ⟨-, hc⟩ := (intertwines_fund_iff p M).1 hM
  intro a' b'
  rw [← qForm_eq_capE p hp, ← hc a' b']
  simp [Fin.sum_univ_two, capE, hp, sub_eq_add_neg, neg_smul]

/-- The cup equations of `fundData p` are, after scaling by `−q`, `CupInv q`. -/
theorem cupInv_of_intertwines (hq : IsUnit q) {M : Fin 2 → Fin 2 → A}
    (hM : Intertwines (fundData p) M) : CupInv q M := by
  obtain ⟨hc, -⟩ := (intertwines_fund_iff p M).1 hM
  intro a b
  rw [cupX_eq_qForm p hp hq, map_mul, ← hc a b, ← Algebra.smul_def, hp]
  simp only [Fin.sum_univ_two, cupX, smul_sub, smul_smul]
  simp [Ring.mul_inverse_cancel q hq, neg_mul]

end Corpus

/-! ## Main statements -/

section Main

open TensorProduct

variable {q δ : K} (hq : IsUnit q) (hδ : δ = -(q + Ring.inverse q)) {p : Kˣ}
  (hp : (p : K) = Ring.inverse q)

include hq hδ hp in
/-- **M8, first part.** Let `M` be any `2 × 2` array of elements of a `K`-algebra `A` that
intertwines the corpus fundamental data `fundData p` with `p = q⁻¹` (equivalently, a point of
`O(SU_p(2))` in `A`). Then for every morphism `f` of `TLCat K δ`, `ρ(f)` intertwines the tensor
powers of `M`: `(ρ(f) ⊗ id) ∘ coact n = coact m ∘ ρ(f)`, i.e. `ρ(f) · M^{⊗n} = M^{⊗m} · ρ(f)` on
the word basis. The entries of `M` are never commuted past each
other; only the scalars of `K` move. -/
theorem isComod_rhoM_of_intertwines {M : Fin 2 → Fin 2 → A}
    (hM : Intertwines (fundData p) M) {X Y : TLCat K δ} (f : X ⟶ Y) :
    IsComod A M (rhoM q f) :=
  isComod_rhoM hq hδ (capInv_of_intertwines hp hM) (cupInv_of_intertwines hp hq hM) f

include hq hp in
/-- **M8, first part, for the corpus quantum group.** Every Temperley–Lieb diagram `n → m` is an
`O(SU_p(2))`-comodule map, `p = q⁻¹`, for the generating matrix `((α, β), (γ, δ))`. -/
theorem isComod_rho_oqSU2 {n m : ℕ} (d : TLDiagram n m) :
    IsComod (QOU.AlgebraicSubstrate.OqSU2 K p) (oqMatrix p) (rhoL q d) :=
  isComod_rho hq (capInv_of_intertwines hp (oqMatrix_intertwines p))
    (cupInv_of_intertwines hp hq (oqMatrix_intertwines p)) d

include hq hp in
/-- The same for the universal matrix of the Tannaka coend of `fundData p` (`≃ O(SU_p(2))` by
`coendEquiv`). -/
theorem isComod_rho_coend {n m : ℕ} (d : TLDiagram n m) :
    IsComod (Coend (fundData p)) (coendMat (fundData p)) (rhoL q d) :=
  isComod_rho hq (capInv_of_intertwines hp (coendMat_intertwines _))
    (cupInv_of_intertwines hp hq (coendMat_intertwines _)) d

/-! ### The coaction on `(K²)^{⊗n}` -/

/-- **A comodule map commutes with the coactions**, `(F ⊗ id) ∘ coact n = coact m ∘ F`: this is
the definition of `IsComod`; on the word basis it is `isComod_iff`. -/
theorem coact_natural {n m : ℕ} {F : ((Fin n → Fin 2) → K) →ₗ[K] ((Fin m → Fin 2) → K)}
    (hF : IsComod A M F) :
    LinearMap.rTensor A F ∘ₗ coact M n = coact M m ∘ₗ F := hF

include hq hδ hp in
/-- **M8, first part: the fibre functor lands in comodules.** For every morphism `f : X ⟶ Y` of
`TLCat K δ`, the linear map `ρ(f) = rhoF.map f` commutes with the coactions of `O(SU_p(2))`,
`p = q⁻¹`, on `(K²)^{⊗X.n}` and `(K²)^{⊗Y.n}`: `(ρ(f) ⊗ id) ∘ coact = coact ∘ ρ(f)`. -/
theorem rhoF_map_comodule {X Y : TLCat K δ} (f : X ⟶ Y) :
    LinearMap.rTensor (QOU.AlgebraicSubstrate.OqSU2 K p) ((rhoF hq hδ).map f).hom ∘ₗ
        coact (oqMatrix p) X.n =
      coact (oqMatrix p) Y.n ∘ₗ ((rhoF hq hδ).map f).hom :=
  coact_natural (isComod_rhoM_of_intertwines hq hδ hp (oqMatrix_intertwines p) f)

end Main

/-! ## Non-vacuity -/

/-- Over `ℚ` at `q = 2` (so `p = 1/2`, `δ = −(2 + 1/2)`), the cap `2 → 0` is an
`O(SU_{1/2}(2))`-comodule map. -/
example : IsComod (QOU.AlgebraicSubstrate.OqSU2 ℚ (Units.mk0 (Ring.inverse 2) (by norm_num)))
    (oqMatrix _) (rhoL (2 : ℚ) (TLRect.Cap 0)) :=
  isComod_rho_oqSU2 (by norm_num) rfl _

/-- The functor statement is satisfiable: over `ℚ` at `q = 2`, every morphism of `TLCat` commutes
with the coactions. -/
example {X Y : TLCat ℚ (-(2 + Ring.inverse 2))} (f : X ⟶ Y) :
    LinearMap.rTensor (QOU.AlgebraicSubstrate.OqSU2 ℚ (Units.mk0 (Ring.inverse 2) (by norm_num)))
        ((rhoF (q := (2 : ℚ)) (by norm_num) rfl).map f).hom ∘ₗ coact (oqMatrix _) X.n =
      coact (oqMatrix _) Y.n ∘ₗ ((rhoF (q := (2 : ℚ)) (by norm_num) rfl).map f).hom :=
  rhoF_map_comodule _ _ rfl f

end QOU.HeckeTemperleyLieb.TLRectFibre
