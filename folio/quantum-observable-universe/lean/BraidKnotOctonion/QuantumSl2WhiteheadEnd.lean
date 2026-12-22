import BraidKnotOctonion.QuantumSl2FlypeEnd
import BraidKnotOctonion.QuantumSl2MarkovTraceEnd

/-!
# The Whitehead link as a braid closure, over a commutative ring

Stage G6b of the ring-first redo. The belt is the hook of the monodromy, `X(Ř²) = B`
(`hookE_mono_eq_beltT`). In the site model on three strands, closing the third strand of
`σ₂ (Y ⊗ 1) σ₂ (Z ⊗ 1)` with `K^{⊗3}` is the `K ⊗ K` trace of `X(Y) · Z` (`wtrace_hook`, through
the coordinates `phi3` of `V³`). With the flype (`QuantumSl2FlypeEnd`) and van der Veen's
Lemma 1 (`QuantumSl2ZhengEnd`) this gives, for the Whitehead braid `β = σ₁⁻² σ₂ σ₁⁻¹ σ₂` and
`N = m + 1`,

`τ(β) = (−1)^m s^{m(m+2)} Σ_{n<N} [N(2n+1)] C(n)`     (`qtrace_whitehead_vdv`),

with `C(n)` van der Veen's clasp sum `Σ_k vdvRing k (m−n−k) n`. This replaces the field-and-matrix
files `QuantumSl2BeltBraid` and `WhiteheadBraidClosure`.

-- Ref: [vanderveen2008] van der Veen, AGT 8 (2008) 603–624, Lemma 1 and Section 4
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII and XIV
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct

variable {R : Type*} [CommRing R]

section Belt

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

theorem repr_ctr (p : Fin (m + 1)) (w : V3 R m) (y : Fin (m + 1) × Fin (m + 1)) :
    (tbasis m m).repr (ctr m p w) y = (tbasis3 m).repr w (y, p) := by
  have h : (Finsupp.lapply y) ∘ₗ (tbasis m m).repr.toLinearMap ∘ₗ ctr (R := R) (W := V R m ⊗[R] V R m) m p
      = (Finsupp.lapply (y, p)) ∘ₗ (tbasis3 (R := R) m).repr.toLinearMap := by
    refine (tbasis3 m).ext fun z => ?_
    obtain ⟨⟨a, b⟩, c⟩ := z
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, Finsupp.lapply_apply]
    rw [(tbasis3 m).repr_self, tbasis3_apply, ctr_tmul, LinearEquiv.map_smul, ← tbasis_apply m m (a, b),
      (tbasis m m).repr_self, Finsupp.smul_apply, Finsupp.single_apply, Finsupp.single_apply, vb_apply,
      smul_eq_mul]
    by_cases hc : p = c
    · subst hc
      by_cases hy : (a, b) = y
      · subst hy; simp
      · rw [if_neg hy, if_neg (fun h => hy (Prod.mk.inj h).1)]; simp
    · rw [if_neg hc, zero_mul, if_neg (fun h => hc (Prod.mk.inj h).2.symm)]
  exact LinearMap.congr_fun h w

theorem ent_trRW (Z : Module.End R (V3 R m)) (y x : Fin (m + 1) × Fin (m + 1)) :
    ent (trRW hsi m Z) y x = ∑ p : Fin (m + 1), cupA hsi m p * capB hsi m p * ent3 Z (y, p) (x, p) := by
  unfold ent
  rw [tbasis_apply, trRW_apply, map_sum]
  simp only [LinearEquiv.map_smul, Finsupp.coe_finset_sum, Finset.sum_apply, Finsupp.smul_apply,
    smul_eq_mul, repr_ctr]
  refine Finset.sum_congr rfl fun p _ => ?_
  unfold ent3
  rw [tbasis3_apply]

theorem sum_rev3 {ι M : Type*} [Fintype ι] [AddCommMonoid M] (f : ι → ι → ι → M) :
    ∑ v, ∑ w, ∑ u, f u w v = ∑ u, ∑ w, ∑ v, f u w v := by
  rw [Finset.sum_comm]
  calc _ = ∑ w, ∑ u, ∑ v, f u w v := Finset.sum_congr rfl fun w _ => Finset.sum_comm
    _ = _ := Finset.sum_comm

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The belt is the hook of the monodromy**: `X(Ř²) = B`. -/
theorem hookE_mono_eq_beltT : hookE hsi m (Ř * Ř) = beltT hsi m := by
  refine ext_ent m fun ⟨y1, y2⟩ ⟨x1, x2⟩ => ?_
  have hB : beltM hsi m = leg23 m Ř * leg12 m (Ř * Ř) * leg23 m Ř := by
    rw [beltM, map_mul]; simp only [mul_assoc]
  rw [beltT, ent_smul, ent_trRW, hB, hookE, ent_endOf, hookK, Finset.mul_sum]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [ent3_212, cupA_mul_capB hsi m hu hfact, ← sum_rev3, Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => ?_
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun u _ => ?_
  have hsq := neg_one_pow_sq (R := R) m
  dsimp only
  linear_combination (-((Kw p) * ent Ř (y2, p) (u, w) * ent (Ř * Ř) (y1, u) (x1, v)
    * ent Ř (v, w) (x2, p))) * hsq

end Belt

section Closure

variable (m : ℕ)

/-- The triple `(a, b, c)` as a state of three sites. -/
def vec3 {ι : Type*} (a b c : ι) : Fin 3 → ι :=
  fun i => if (i : ℕ) = 0 then a else if (i : ℕ) = 1 then b else c

theorem vec3_eq_iff {ι : Type*} {a b c a' b' c' : ι} :
    vec3 a b c = vec3 a' b' c' ↔ a = a' ∧ b = b' ∧ c = c' := by
  constructor
  · intro h
    exact ⟨congrFun h 0, congrFun h 1, congrFun h 2⟩
  · rintro ⟨rfl, rfl, rfl⟩; rfl

/-- `V³` coordinates as states of three sites. -/
def e3 : ((Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) ≃ (Fin 3 → Fin (m + 1)) where
  toFun z := vec3 z.1.1 z.1.2 z.2
  invFun a := ((a 0, a 1), a 2)
  left_inv z := rfl
  right_inv a := by funext i; fin_cases i <;> rfl

/-- Coordinates of `V³` in the site model. -/
noncomputable def phi3 : V3 R m →ₗ[R] ((Fin 3 → Fin (m + 1)) → R) :=
  LinearMap.pi fun a => (Finsupp.lapply ((e3 m).symm a)) ∘ₗ (tbasis3 m).repr.toLinearMap

theorem phi3_apply (w : V3 R m) (a : Fin 3 → Fin (m + 1)) :
    phi3 m w a = (tbasis3 m).repr w ((e3 m).symm a) := rfl

theorem phi3_tbasis3 (z : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    phi3 (R := R) m (tbasis3 m z) = Pi.single (e3 m z) 1 := by
  funext a
  rw [phi3_apply, (tbasis3 m).repr_self, Finsupp.single_apply, Pi.single_apply]
  exact if_congr ((Equiv.eq_symm_apply _).trans eq_comm) rfl rfl

theorem upd2_01 {ι : Type*} (a : Fin 3 → ι) (x : ι × ι) : upd2 0 1 a x = vec3 x.1 x.2 (a 2) := by
  funext i; fin_cases i <;> rfl

theorem upd2_12 {ι : Type*} (a : Fin 3 → ι) (x : ι × ι) : upd2 1 2 a x = vec3 (a 0) x.1 x.2 := by
  funext i; fin_cases i <;> rfl

theorem phi3_leg12 (f : Module.End R (V R m ⊗[R] V R m)) (w : V3 R m) :
    phi3 m (leg12 m f w) = site 0 1 (ent f) (phi3 m w) := by
  have h : phi3 m ∘ₗ leg12 m f = site 0 1 (ent f) ∘ₗ phi3 m := by
    refine (tbasis3 m).ext fun z => ?_
    obtain ⟨⟨z1, z2⟩, z3⟩ := z
    funext a
    rw [LinearMap.comp_apply, LinearMap.comp_apply, phi3_tbasis3, site_apply]
    change ent3 (leg12 m f) ((a 0, a 1), a 2) ((z1, z2), z3) = _
    rw [ent3_leg12, Fintype.sum_eq_single (z1, z2)]
    · rw [upd2_01, Pi.single_apply]
      change _ = ent f (a 0, a 1) (z1, z2) * if vec3 z1 z2 (a 2) = vec3 z1 z2 z3 then 1 else 0
      simp only [vec3_eq_iff, true_and]
    · intro x hx
      rw [upd2_01, Pi.single_apply, if_neg, mul_zero]
      intro h
      obtain ⟨h1, h2, -⟩ := vec3_eq_iff.mp h
      exact hx (Prod.ext h1 h2)
  exact LinearMap.congr_fun h w

theorem phi3_leg23 (f : Module.End R (V R m ⊗[R] V R m)) (w : V3 R m) :
    phi3 m (leg23 m f w) = site 1 2 (ent f) (phi3 m w) := by
  have h : phi3 m ∘ₗ leg23 m f = site 1 2 (ent f) ∘ₗ phi3 m := by
    refine (tbasis3 m).ext fun z => ?_
    obtain ⟨⟨z1, z2⟩, z3⟩ := z
    funext a
    rw [LinearMap.comp_apply, LinearMap.comp_apply, phi3_tbasis3, site_apply]
    change ent3 (leg23 m f) ((a 0, a 1), a 2) ((z1, z2), z3) = _
    rw [ent3_leg23, Fintype.sum_eq_single (z2, z3)]
    · rw [upd2_12, Pi.single_apply]
      change _ = ent f (a 1, a 2) (z2, z3) * if vec3 (a 0) z2 z3 = vec3 z1 z2 z3 then 1 else 0
      simp only [vec3_eq_iff, and_true]
      ring
    · intro x hx
      rw [upd2_12, Pi.single_apply, if_neg, mul_zero]
      intro h
      obtain ⟨-, h1, h2⟩ := vec3_eq_iff.mp h
      exact hx (Prod.ext h1 h2)
  exact LinearMap.congr_fun h w

theorem ent3_mul_leg12 (H : Module.End R (V3 R m)) (Z : Module.End R (V R m ⊗[R] V R m))
    (z : (Fin (m + 1) × Fin (m + 1)) × Fin (m + 1)) :
    ent3 (H * leg12 m Z) z z = ∑ x : Fin (m + 1) × Fin (m + 1), ent3 H z (x, z.2) * ent Z x z.1 := by
  rw [ent3_mul, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun x _ => ?_
  obtain ⟨⟨z1, z2⟩, z3⟩ := z
  obtain ⟨x1, x2⟩ := x
  simp only [ent3_leg12]
  rw [Fintype.sum_eq_single z3 (fun y hy => by rw [if_neg hy, mul_zero, mul_zero])]
  rw [if_pos rfl, mul_one]

end Closure

section WhiteheadClosure

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m
local notation "Kw" i => zpowOf s si hsi (2 * wt m (i : ℕ))

/-- **Closing the third strand.** In the site model on three strands, the weighted trace of
`σ₂ (Y ⊗ 1) σ₂ (Z ⊗ 1)` is the `K ⊗ K` trace of the hook `X(Y)` against `Z`. -/
theorem wtrace_hook (Y Z : Module.End R (V R m ⊗[R] V R m)) :
    wtrace (qWt hsi m) (site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Y) * site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Z))
      = LinearMap.trace R _ (kk s si m * hookE hsi m Y * Z) := by
  set B := leg23 m Ř * leg12 m Y * leg23 m Ř * leg12 m Z with hBdef
  have hI : ∀ w, phi3 m (B w)
      = (site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Y) * site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Z)) (phi3 m w) := by
    intro w; simp only [B, Module.End.mul_apply, phi3_leg12, phi3_leg23]
  have hc : ∀ a, coef (site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Y) * site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent Z)) a a
      = ent3 B ((e3 m).symm a) ((e3 m).symm a) := by
    intro a
    unfold coef
    rw [show (Pi.single a 1 : (Fin 3 → Fin (m + 1)) → R) = phi3 m (tbasis3 m ((e3 m).symm a)) by
      rw [phi3_tbasis3, Equiv.apply_symm_apply], ← hI, phi3_apply]
    rfl
  rw [wtrace]
  simp only [hc]
  rw [← (e3 m).sum_comp]
  simp only [Equiv.symm_apply_apply]
  rw [trace_eq_sum_ent, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun y _ => ?_
  obtain ⟨y1, y2⟩ := y
  rw [mul_assoc, ent_kk_mul hsi m, ent_mul, Fintype.sum_prod_type]
  simp only [hBdef, ent3_mul_leg12, hookE, ent_endOf, hookK, siteWt, Fin.prod_univ_three]
  simp only [Fintype.sum_prod_type, ent3_212, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x1 _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun x2 _ => ?_
  refine Finset.sum_congr rfl fun r _ => ?_
  refine Eq.trans (sum_rev3 _) ?_
  refine Finset.sum_congr rfl fun u _ => Finset.sum_congr rfl fun w _ =>
    Finset.sum_congr rfl fun v _ => ?_
  have e0 : (e3 m) ((y1, y2), r) 0 = y1 := rfl
  have e1 : (e3 m) ((y1, y2), r) 1 = y2 := rfl
  have e2 : (e3 m) ((y1, y2), r) 2 = r := rfl
  rw [e0, e1, e2]
  simp only [qWt]
  ring

end WhiteheadClosure

section Whitehead

open QOU.IwahoriHecke.TensorEmbed (coxA)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)

/-- The Whitehead braid `σ₁⁻² σ₂ σ₁⁻¹ σ₂` in `B₃`. -/
def whiteheadBraidWord : BraidGroupN 2 :=
  (braidGen (coxA 2) 0)⁻¹ * (braidGen (coxA 2) 0)⁻¹ * braidGen (coxA 2) 1
    * (braidGen (coxA 2) 0)⁻¹ * braidGen (coxA 2) 1

variable {s si : R} (hsi : s * si = 1) (m : ℕ)

local notation "Ř" => rCheck s si hsi m

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))
include hu hfact

/-- **The Whitehead braid closed with `K^{⊗3}`** is `c` times the belt–clasp trace, with
`c = (−1)^m s^{m(m+2)}`: `τ(σ₁⁻² σ₂ σ₁⁻¹ σ₂) = c · tr((K ⊗ K) · B · X)`. -/
theorem qtrace_whitehead :
    qtrace hsi m hu hfact ⟨2, whiteheadBraidWord⟩
      = ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2)))
        * LinearMap.trace R _ (kk s si m * (beltT hsi m * claspX hsi m)) := by
  rw [whiteheadBraidWord, qtrace_conj]
  simp only [qtrace, map_mul, Units.val_mul, rCheckRep_braidGen, rCheckRep_braidGen_inv, strand]
  change wtrace (qWt hsi m) (site (1 : Fin 3) 2 (ent Ř) * site (0 : Fin 3) 1 (ent (Ring.inverse Ř))
    * site (0 : Fin 3) 1 (ent (Ring.inverse Ř)) * site (1 : Fin 3) 2 (ent Ř)
    * site (0 : Fin 3) 1 (ent (Ring.inverse Ř))) = _
  rw [mul_assoc (site (1 : Fin 3) 2 (ent Ř)), site_mul (by decide), kmul_ent, wtrace_hook,
    trace_flype hsi m hu hfact, hookE_mono_eq_beltT hsi m hu hfact, mul_assoc (kk s si m)]

/-- **The Whitehead link from its braid, over a commutative ring.** With `N = m + 1`,
`τ(σ₁⁻² σ₂ σ₁⁻¹ σ₂) = (−1)^m s^{m(m+2)} Σ_{n<N} [N(2n+1)] C(n)`, where
`C(n) = Σ_k vdvRing k (m−n−k) n` is van der Veen's clasp sum. -/
theorem qtrace_whitehead_vdv :
    qtrace hsi m hu hfact ⟨2, whiteheadBraidWord⟩
      = ((-1) ^ m * zpowOf s si hsi ((m : ℤ) * (m + 2)))
        * ∑ n ∈ Finset.range (m + 1), qintOf (s ^ 2) (si ^ 2) ((2 * n + 1) * (m + 1))
          * ∑ k ∈ Finset.range (m - n + 1), vdvRing hsi k (m - n - k) n := by
  have hsi' : si * s = 1 := by rw [mul_comm]; exact hsi
  have h := lemma1_ring hsi m hu hfact hsi' 0 1 1 0 1 1
  simp only [pow_zero, pow_one, one_smul, one_mul, mul_one] at h
  rw [qtrace_whitehead hsi m hu hfact, h]
  congr 1
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn' := Finset.mem_range.mp hn
  have hb := beltEig_value hsi m hu (m - n) (by omega)
  rw [show m - (m - n) = n by omega] at hb
  rw [hb]

end Whitehead

end QOU.Mass.QuantumSl2.Alg
