import BraidKnotOctonion.QuantumSl2BraidActionEnd
import BraidKnotOctonion.QuantumSl2CrossingEnd
import BraidKnotOctonion.MassTraceMarkovClass

/-!
# Both Markov moves for the `U_q(sl₂)` quantum trace on `V^{⊗(n+1)}`, over a commutative ring

Let `ρ_n : B_{n+1} → GL(V^{⊗(n+1)})` be the braid action `rCheckRep` of
`QuantumSl2BraidActionEnd`, and let

    τ_n(β) = tr(K^{⊗(n+1)} ρ_n(β)),   K = q^H, q = s²,

be the quantum trace, read on the monomial basis of the coordinate module. Then

* **Markov I** (`qtrace_conj`): `τ_n(xy) = τ_n(yx)`, because `K^{⊗(n+1)}` commutes with every
  `ρ_n(β)`: each `Ř` commutes with `K ⊗ K` (`rCheck_kk`).
* **Markov II** (`qtrace_stab`, `qtrace_stabInv`): `τ_{n+1}(β σ_n^{±1}) = θ^{±1} τ_n(β)`,
  `θ = s^{m(m+2)}`, from the first Reidemeister move in coefficients
  (`rCheck_kink_right`, `rCheckInv_kink_right` of `QuantumSl2CrossingEnd`).

So `τ` is a scaled Markov functional on the Artin tower (`qtrace_isScaledMarkov`), and its
writhe normalisation `θ^{−w(β)} τ(β)` is a Markov invariant (`jonesSl2_isMarkovInvariant`).

The generic part works for any weight `c : ι → R` and any weight-conserving kernel. An
endomorphism `A` of the coordinate module is read through its coefficients
`coef A a b = (A δ_b)(a)`, and every step is an identity of endomorphisms.

## Base ring (§7c)

`[CommRing R]` with `s * si = 1`, `IsUnit (s² − si²)` and `IsUnit [2m]!`.

-- Ref: [turaev1988] Turaev, "The Yang–Baxter equation and invariants of links"
-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. X.6 and XIV.3
-/

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open QOU.IwahoriHecke.TensorEmbed (coxA coxA_symm)
open QOU.IwahoriHecke.BraidGroup (BraidGroupN braidGen)
open scoped TensorProduct

set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false

/-! ### Coefficients of an endomorphism of the coordinate module -/

section Coef

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ℕ}

/-- The coefficient of `δ_a` in `A δ_b`. -/
def coef (A : Module.End R ((Fin n → ι) → R)) (a b : Fin n → ι) : R := A (Pi.single b 1) a

theorem apply_eq_sum_coef (A : Module.End R ((Fin n → ι) → R)) (f : (Fin n → ι) → R)
    (a : Fin n → ι) : A f a = ∑ b, coef A a b * f b := by
  have hf : f = ∑ b, f b • (Pi.single b 1 : (Fin n → ι) → R) := by
    funext x
    simp [Finset.sum_apply, Pi.single_apply]
  conv_lhs => rw [hf]
  simp only [map_sum, LinearMap.map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, coef]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

theorem coef_mul (A B : Module.End R ((Fin n → ι) → R)) (a b : Fin n → ι) :
    coef (A * B) a b = ∑ c, coef A a c * coef B c b := by
  rw [coef, Module.End.mul_apply, apply_eq_sum_coef]
  rfl

theorem coef_one (a b : Fin n → ι) :
    coef (1 : Module.End R ((Fin n → ι) → R)) a b = if a = b then 1 else 0 := by
  simp [coef, Pi.single_apply]

theorem coef_site {i j : Fin n} (hij : i ≠ j) (K : ι × ι → ι × ι → R) (a b : Fin n → ι) :
    coef (site i j K) a b
      = if (∀ k, k ≠ i → k ≠ j → a k = b k) then K (a i, a j) (b i, b j) else 0 := by
  rw [coef, site_apply]
  have key : ∀ x : ι × ι, (Pi.single b 1 : (Fin n → ι) → R) (upd2 i j a x)
      = if upd2 i j a x = b then 1 else 0 := fun x => by simp [Pi.single_apply]
  simp only [key, mul_ite, mul_one, mul_zero]
  by_cases hab : ∀ k, k ≠ i → k ≠ j → a k = b k
  · rw [if_pos hab, Finset.sum_eq_single (b i, b j)]
    · rw [if_pos]
      funext l
      by_cases hlj : l = j
      · subst hlj; rw [upd2_right]
      · by_cases hli : l = i
        · subst hli; rw [upd2_left hij]
        · rw [upd2_of_ne _ _ hli hlj]; exact hab l hli hlj
    · intro x _ hx
      rw [if_neg]
      intro h
      apply hx
      rw [← h, upd2_left hij, upd2_right]
    · simp
  · rw [if_neg hab]
    refine Finset.sum_eq_zero fun x _ => if_neg fun h => hab fun k hki hkj => ?_
    rw [← h, upd2_of_ne _ _ hki hkj]

end Coef

/-! ### The weighted trace and Markov I -/

section Generic

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ι → R)

/-- The product weight `∏_k c(a_k)` of a basis vector of `ι^{⊗n}`. -/
def siteWt {n : ℕ} (a : Fin n → ι) : R := ∏ k, c (a k)

/-- The weighted trace `tr(K^{⊗n} A) = Σ_a (∏_k c(a_k)) A_{aa}`. -/
def wtrace {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) : R := ∑ a, siteWt c a * coef A a a

/-- The diagonal operator `K^{⊗n}`: multiplication by the product weight. -/
def wdiag (n : ℕ) : Module.End R ((Fin n → ι) → R) where
  toFun f a := siteWt c a * f a
  map_add' f g := by funext a; simp only [Pi.add_apply, mul_add]
  map_smul' r f := by funext a; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]; ring

theorem coef_wdiag_mul {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) (a b : Fin n → ι) :
    coef (wdiag c n * A) a b = siteWt c a * coef A a b := rfl

theorem coef_mul_wdiag {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) (a b : Fin n → ι) :
    coef (A * wdiag c n) a b = coef A a b * siteWt c b := by
  rw [coef_mul]
  rw [Finset.sum_eq_single b]
  · congr 1
    simp [coef, wdiag, Pi.single_apply]
  · intro x _ hx
    simp [coef, wdiag, Pi.single_apply, hx]
  · simp

/-- **Markov I, abstractly.** If `K^{⊗n}` commutes with `A`, the weighted trace is cyclic on
`A, B`. -/
theorem wtrace_mul_comm {n : ℕ} {A B : Module.End R ((Fin n → ι) → R)}
    (hA : Commute (wdiag c n) A) : wtrace c (A * B) = wtrace c (B * A) := by
  have hw : ∀ a b, siteWt c a * coef A a b = coef A a b * siteWt c b := fun a b => by
    rw [← coef_wdiag_mul, ← coef_mul_wdiag, hA.eq]
  unfold wtrace
  simp only [coef_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun a _ => ?_
  rw [← mul_assoc, hw]
  ring

/-- A kernel conserves the weight `c`. -/
def Conserves (K : ι × ι → ι × ι → R) : Prop :=
  ∀ x y, c x.1 * c x.2 * K x y = K x y * (c y.1 * c y.2)

theorem siteWt_split {n : ℕ} {i j : Fin n} (hij : i ≠ j) (a : Fin n → ι) :
    siteWt c a = c (a i) * c (a j) * ∏ k ∈ (Finset.univ.erase i).erase j, c (a k) := by
  have hj : j ∈ (Finset.univ : Finset (Fin n)).erase i :=
    Finset.mem_erase.2 ⟨hij.symm, Finset.mem_univ j⟩
  unfold siteWt
  rw [← Finset.mul_prod_erase _ _ (Finset.mem_univ i), ← Finset.mul_prod_erase _ _ hj, mul_assoc]

/-- `K^{⊗n}` commutes with a weight-conserving kernel on two sites. -/
theorem commute_wdiag_site {n : ℕ} {i j : Fin n} (hij : i ≠ j) {K : ι × ι → ι × ι → R}
    (hK : Conserves c K) : Commute (wdiag c n) (site i j K) := by
  refine LinearMap.ext fun f => funext fun a => ?_
  show siteWt c a * site i j K f a = site i j K (wdiag c n f) a
  rw [site_apply, site_apply, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  show siteWt c a * (K (a i, a j) x * f (upd2 i j a x))
    = K (a i, a j) x * (siteWt c (upd2 i j a x) * f (upd2 i j a x))
  have hrest : ∏ k ∈ (Finset.univ.erase i).erase j, c (upd2 i j a x k)
      = ∏ k ∈ (Finset.univ.erase i).erase j, c (a k) := by
    refine Finset.prod_congr rfl fun k hk => ?_
    obtain ⟨hkj, hk'⟩ := Finset.mem_erase.1 hk
    rw [upd2_of_ne _ _ (Finset.mem_erase.1 hk').1 hkj]
  rw [siteWt_split c hij a, siteWt_split c hij (upd2 i j a x), hrest, upd2_left hij, upd2_right]
  have h := hK (a i, a j) x
  simp only at h
  linear_combination (∏ k ∈ (Finset.univ.erase i).erase j, c (a k)) * f (upd2 i j a x) * h

/-! ### Adding a strand on the right -/

/-- Sum over `ι^{⊗(n+1)}` as a sum over the first `n` sites and the last one. -/
theorem sum_snoc {n : ℕ} (F : (Fin (n + 1) → ι) → R) :
    ∑ a, F a = ∑ u : Fin n → ι, ∑ r : ι, F (Fin.snoc u r) := by
  rw [← (Fin.snocEquiv fun _ => ι).sum_comp, Fintype.sum_prod_type, Finset.sum_comm]
  rfl

theorem siteWt_snoc {n : ℕ} (u : Fin n → ι) (r : ι) :
    siteWt c (Fin.snoc u r : Fin (n + 1) → ι) = siteWt c u * c r := by
  simp [siteWt, Fin.prod_univ_castSucc]

end Generic

section ExtLast

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- `A ⊗ 1`: `A` on the first `n` sites, the identity on a new last site. -/
def extLast {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) :
    Module.End R ((Fin (n + 1) → ι) → R) :=
  LinearMap.pi fun a => LinearMap.proj (Fin.init a) ∘ₗ A ∘ₗ
    LinearMap.funLeft R R (fun v : Fin n → ι => (Fin.snoc v (a (Fin.last n)) : Fin (n + 1) → ι))

theorem extLast_apply {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) (f : (Fin (n + 1) → ι) → R)
    (a : Fin (n + 1) → ι) :
    extLast A f a = A (fun v => f (Fin.snoc v (a (Fin.last n)))) (Fin.init a) := rfl

theorem extLast_one {n : ℕ} : extLast (1 : Module.End R ((Fin n → ι) → R)) = 1 := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [extLast_apply, Module.End.one_apply, Module.End.one_apply, Fin.snoc_init_self]

theorem extLast_mul {n : ℕ} (A B : Module.End R ((Fin n → ι) → R)) :
    extLast (A * B) = extLast A * extLast B := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [Module.End.mul_apply, extLast_apply, extLast_apply, Module.End.mul_apply]
  refine congrArg (fun g => A g (Fin.init a)) (funext fun v => ?_)
  rw [extLast_apply, Fin.snoc_last, Fin.init_snoc]

/-- `A ↦ A ⊗ 1` as a monoid homomorphism. -/
def extLastHom (n : ℕ) :
    Module.End R ((Fin n → ι) → R) →* Module.End R ((Fin (n + 1) → ι) → R) where
  toFun := extLast
  map_one' := extLast_one
  map_mul' := extLast_mul

theorem coef_extLast {n : ℕ} (A : Module.End R ((Fin n → ι) → R)) (u v : Fin n → ι) (r r' : ι) :
    coef (extLast A) (Fin.snoc u r) (Fin.snoc v r') = if r = r' then coef A u v else 0 := by
  rw [coef, extLast_apply, Fin.snoc_last, Fin.init_snoc]
  by_cases h : r = r'
  · subst h
    rw [if_pos rfl, coef]
    refine congrArg (fun g => A g u) (funext fun w => ?_)
    simp only [Pi.single_apply]
    exact if_congr ⟨fun e => by simpa using congrArg Fin.init e, fun e => e ▸ rfl⟩ rfl rfl
  · rw [if_neg h]
    have : (fun w : Fin n → ι => (Pi.single (Fin.snoc v r' : Fin (n + 1) → ι) (1 : R) :
        (Fin (n + 1) → ι) → R) (Fin.snoc w r)) = 0 := by
      funext w
      simp only [Pi.single_apply, Pi.zero_apply]
      rw [if_neg]
      intro e
      exact h (by simpa using congrArg (fun g => g (Fin.last n)) e)
    rw [this, LinearMap.map_zero]
    rfl

theorem extLast_site {n : ℕ} {i j : Fin n} (K : ι × ι → ι × ι → R) :
    extLast (site i j K) = site i.castSucc j.castSucc K := by
  refine LinearMap.ext fun f => funext fun a => ?_
  rw [extLast_apply, site_apply, site_apply]
  refine Finset.sum_congr rfl fun x _ => ?_
  congr 2
  funext t
  induction t using Fin.lastCases with
  | last =>
      simp only [upd2, Fin.snoc_last, Function.update_apply,
        (Fin.castSucc_ne_last _).symm, if_false]
  | cast k =>
      simp only [upd2, Fin.snoc_castSucc, Function.update_apply, Fin.castSucc_inj]
      rfl

end ExtLast

/-! ### Markov II, abstractly -/

section MarkovTwo

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] (c : ι → R)

/-- The partial trace of the kernel `K` over its second site is `t · 1`. -/
def PtrScalar (K : ι × ι → ι × ι → R) (t : R) : Prop :=
  ∀ x y, ∑ r, c r * K (x, r) (y, r) = if x = y then t else 0

theorem last_cs_ne (n : ℕ) : (Fin.last n).castSucc ≠ Fin.last (n + 1) :=
  Fin.castSucc_ne_last _

theorem sum_site_last {n : ℕ} {K : ι × ι → ι × ι → R} {t : R} (hM : PtrScalar c K t)
    (u v : Fin (n + 1) → ι) :
    ∑ r, c r * coef (site (Fin.last n).castSucc (Fin.last (n + 1)) K)
        (Fin.snoc v r) (Fin.snoc u r)
      = if v = u then t else 0 := by
  have key : ∀ r, coef (site (Fin.last n).castSucc (Fin.last (n + 1)) K)
        (Fin.snoc v r) (Fin.snoc u r)
      = if (∀ k : Fin (n + 1), k ≠ Fin.last n → v k = u k)
        then K (v (Fin.last n), r) (u (Fin.last n), r) else 0 := by
    intro r
    rw [coef_site (last_cs_ne n), Fin.snoc_castSucc, Fin.snoc_castSucc, Fin.snoc_last,
      Fin.snoc_last]
    have hiff : (∀ k, k ≠ (Fin.last n).castSucc → k ≠ Fin.last (n + 1) →
        Fin.snoc (α := fun _ => ι) v r k = Fin.snoc (α := fun _ => ι) u r k)
        ↔ ∀ k : Fin (n + 1), k ≠ Fin.last n → v k = u k := by
      constructor
      · intro h k hk
        have := h k.castSucc (fun e => hk (Fin.castSucc_inj.1 e)) (Fin.castSucc_ne_last k)
        simpa only [Fin.snoc_castSucc] using this
      · intro h k hk1 hk2
        induction k using Fin.lastCases with
        | last => exact absurd rfl hk2
        | cast k =>
          rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
          exact h k (fun e => hk1 (by rw [e]))
    by_cases hag : ∀ k : Fin (n + 1), k ≠ Fin.last n → v k = u k
    · rw [if_pos (hiff.2 hag), if_pos hag]
    · rw [if_neg (fun h => hag (hiff.1 h)), if_neg hag]
  simp_rw [key, mul_ite, mul_zero]
  by_cases hag : ∀ k : Fin (n + 1), k ≠ Fin.last n → v k = u k
  · simp only [if_pos hag]
    rw [hM]
    by_cases hl : v (Fin.last n) = u (Fin.last n)
    · rw [if_pos hl, if_pos]
      funext k
      by_cases hk : k = Fin.last n
      · subst hk; exact hl
      · exact hag k hk
    · rw [if_neg hl, if_neg]
      rintro rfl; exact hl rfl
  · simp only [if_neg hag, Finset.sum_const_zero]
    rw [if_neg]
    rintro rfl; exact hag fun _ _ => rfl

/-- **Markov II, abstractly.** If the partial trace of `K` over its second site is `t · 1`, then
adding a strand and crossing it with `K` multiplies the weighted trace by `t`. -/
theorem wtrace_extLast_mul_site {n : ℕ} (A : Module.End R ((Fin (n + 1) → ι) → R))
    {K : ι × ι → ι × ι → R} {t : R} (hM : PtrScalar c K t) :
    wtrace c (extLast A * site (Fin.last n).castSucc (Fin.last (n + 1)) K)
      = t * wtrace c A := by
  set P := site (Fin.last n).castSucc (Fin.last (n + 1)) K with hP
  have step : ∀ (u : Fin (n + 1) → ι) (r : ι),
      coef (extLast A * P) (Fin.snoc u r) (Fin.snoc u r)
        = ∑ v, coef A u v * coef P (Fin.snoc v r) (Fin.snoc u r) := by
    intro u r
    rw [coef_mul, sum_snoc]
    refine Finset.sum_congr rfl fun v _ => ?_
    simp_rw [coef_extLast, ite_mul, zero_mul]
    rw [Finset.sum_ite_eq]
    simp
  unfold wtrace
  rw [sum_snoc]
  simp_rw [siteWt_snoc, step]
  calc ∑ u, ∑ r, siteWt c u * c r * ∑ v, coef A u v * coef P (Fin.snoc v r) (Fin.snoc u r)
      = ∑ u, siteWt c u * ∑ v, coef A u v * ∑ r, c r * coef P (Fin.snoc v r) (Fin.snoc u r) := by
        refine Finset.sum_congr rfl fun u _ => ?_
        simp_rw [Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun v _ => Finset.sum_congr rfl fun r _ => ?_
        ring
    _ = ∑ u, siteWt c u * (coef A u u * t) := by
        refine Finset.sum_congr rfl fun u _ => ?_
        simp_rw [hP, sum_site_last c hM, mul_ite, mul_zero]
        rw [Finset.sum_ite_eq']
        simp
    _ = t * ∑ u, siteWt c u * coef A u u := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun u _ => ?_
        ring

end MarkovTwo

/-! ## The `U_q(sl₂)` quantum trace on the Artin tower -/

section Sl2

open QOU.IwahoriHecke.BraidTower (braidTower braidTower_gen)
open QOU.IwahoriHecke.JonesNormalisation (writhe writhe_braidGen braidWritheZ_braidTower)
open QOU.Torsion.MassTraceMarkovClass (artinTower)
open QOU.MathlibExt.MarkovMoves

variable {R : Type*} [CommRing R] {s si : R} (hsi : s * si = 1) (m : ℕ)
  (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : IsUnit (qfactOf (s ^ 2) (si ^ 2) (2 * m)))

local notation "Ř" => rCheck s si hsi m

/-- The weight `K = q^H` on `V`: `r ↦ s^{2(m−2r)}`. -/
noncomputable def qWt (r : Fin (m + 1)) : R := zpowOf s si hsi (2 * wt m r)

theorem conserves_rCheck : Conserves (qWt hsi m) (ent Ř) := by
  intro x y
  have h := ent_weight hsi m (rCheck_kk hsi m) x y
  simp only [kU2, Units.val_mul] at h
  exact h

include hu hfact in
theorem ptrScalar_rCheck :
    PtrScalar (qWt hsi m) (ent Ř) (zpowOf s si hsi ((m : ℤ) * (m + 2))) := by
  intro x y
  have h := rCheck_kink_right hsi m hu hfact x y
  simp only [mul_ite, mul_one, mul_zero] at h
  rw [← h]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

include hu hfact in
theorem ptrScalar_rCheckInv :
    PtrScalar (qWt hsi m) (ent (Ring.inverse Ř)) (zpowOf s si hsi (-((m : ℤ) * (m + 2)))) := by
  intro x y
  have h := rCheckInv_kink_right hsi m hu hfact x y
  simp only [mul_ite, mul_one, mul_zero] at h
  rw [← h]
  exact Finset.sum_congr rfl fun _ _ => mul_comm _ _

/-- The quantum trace `τ_n(β) = tr(K^{⊗(n+1)} ρ_n(β))` on the whole tower. -/
noncomputable def qtrace (p : Tot BraidGroupN) : R :=
  wtrace (qWt hsi m) ((rCheckRep hsi m hu hfact p.1 p.2 :
    (Module.End R ((Fin (p.1 + 1) → Fin (m + 1)) → R))ˣ) :
      Module.End R ((Fin (p.1 + 1) → Fin (m + 1)) → R))

/-- `τ_0(1) = Σ_r q^{m−2r}`, the quantum dimension of `V`. -/
theorem qtrace_one : qtrace hsi m hu hfact ⟨0, 1⟩ = ∑ r : Fin (m + 1), qWt hsi m r := by
  rw [qtrace]
  dsimp only
  rw [map_one, Units.val_one, wtrace]
  simp only [coef_one, if_true, mul_one, siteWt, Finset.univ_unique, Fin.default_eq_zero,
    Finset.prod_singleton]
  rw [← (Equiv.funUnique (Fin 1) (Fin (m + 1))).sum_comp (qWt hsi m)]
  exact Finset.sum_congr rfl fun x _ => by rw [Fin.prod_univ_one]; rfl

/-- `K^{⊗(n+1)}` commutes with the whole braid group action. -/
theorem commute_rCheckRep (n : ℕ) (x : BraidGroupN n) :
    Commute (wdiag (qWt hsi m) (n + 1))
      ((rCheckRep hsi m hu hfact n x : (Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))ˣ) :
        Module.End R ((Fin (n + 1) → Fin (m + 1)) → R)) := by
  have hx : x ∈ Subgroup.closure (Set.range (PresentedGroup.of : Fin n → BraidGroupN n)) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hx using Subgroup.closure_induction with
  | mem y hy =>
      obtain ⟨a, rfl⟩ := hy
      rw [show (PresentedGroup.of a : BraidGroupN n) = braidGen (coxA n) a from rfl,
        rCheckRep_braidGen, strand]
      exact commute_wdiag_site _ (cs_ne_succ a) (conserves_rCheck hsi m)
  | one => simp
  | mul y z _ _ hy hz => rw [map_mul, Units.val_mul]; exact hy.mul_right hz
  | inv y _ hy => rw [map_inv]; exact hy.units_inv_right

/-- **The tower square.** Adding an inert strand to a braid acts as `A ↦ A ⊗ 1`. -/
theorem rCheckRep_braidTower (n : ℕ) (x : BraidGroupN n) :
    ((rCheckRep hsi m hu hfact (n + 1) (braidTower x) :
      (Module.End R ((Fin (n + 2) → Fin (m + 1)) → R))ˣ) :
        Module.End R ((Fin (n + 2) → Fin (m + 1)) → R))
      = extLast ((rCheckRep hsi m hu hfact n x :
          (Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))ˣ) :
            Module.End R ((Fin (n + 1) → Fin (m + 1)) → R)) := by
  have h : (rCheckRep hsi m hu hfact (n + 1)).comp (braidTower (m := n))
      = (Units.map (extLastHom (n + 1))).comp (rCheckRep hsi m hu hfact n) := by
    refine PresentedGroup.ext fun a => Units.ext ?_
    simp only [MonoidHom.comp_apply, Units.coe_map]
    rw [show (PresentedGroup.of a : BraidGroupN n) = braidGen (coxA n) a from rfl,
      braidTower_gen, rCheckRep_braidGen, rCheckRep_braidGen, strand, strand]
    change _ = extLast _
    rw [extLast_site]
    rfl
  exact congrArg Units.val (DFunLike.congr_fun h x)

/-- `ρ(σ_a^{-1})` is `Ř⁻¹` on strands `a, a+1`. -/
theorem rCheckRep_braidGen_inv (n : ℕ) (a : Fin n) :
    ((rCheckRep hsi m hu hfact n (braidGen (coxA n) a)⁻¹ :
      (Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))ˣ) :
        Module.End R ((Fin (n + 1) → Fin (m + 1)) → R))
      = strand (ent (Ring.inverse Ř)) a := by
  rw [map_inv, rCheckRep, braidRep_braidGen]
  rfl

/-- **Markov I.** `τ_n(xy) = τ_n(yx)`. -/
theorem qtrace_conj (n : ℕ) (x y : BraidGroupN n) :
    qtrace hsi m hu hfact ⟨n, x * y⟩ = qtrace hsi m hu hfact ⟨n, y * x⟩ := by
  simp only [qtrace, map_mul, Units.val_mul]
  exact wtrace_mul_comm _ (commute_rCheckRep hsi m hu hfact n x)

/-- The framing factor `θ = s^{m(m+2)}` as a unit. -/
noncomputable def thetaU : Rˣ := Units.mkOfMulEqOne s si hsi ^ ((m : ℤ) * (m + 2))

theorem coe_thetaU : ((thetaU hsi m : Rˣ) : R) = zpowOf s si hsi ((m : ℤ) * (m + 2)) := rfl

theorem coe_thetaU_inv :
    (((thetaU hsi m)⁻¹ : Rˣ) : R) = zpowOf s si hsi (-((m : ℤ) * (m + 2))) := by
  rw [thetaU, zpowOf, zpow_neg]

/-- **Markov II, positive.** `τ_{n+1}(β σ_n) = θ · τ_n(β)`. -/
theorem qtrace_stab (n : ℕ) (x : BraidGroupN n) :
    qtrace hsi m hu hfact ⟨n + 1, artinTower.incl n x * artinTower.gen n⟩
      = zpowOf s si hsi ((m : ℤ) * (m + 2)) * qtrace hsi m hu hfact ⟨n, x⟩ := by
  simp only [qtrace]
  rw [show artinTower.incl n x = braidTower x from rfl,
    show artinTower.gen n = braidGen (coxA (n + 1)) (Fin.last n) from rfl,
    map_mul, Units.val_mul, rCheckRep_braidTower, rCheckRep_braidGen, strand, Fin.succ_last]
  exact wtrace_extLast_mul_site _ _ (ptrScalar_rCheck hsi m hu hfact)

/-- **Markov II, negative.** `τ_{n+1}(β σ_n⁻¹) = θ⁻¹ · τ_n(β)`. -/
theorem qtrace_stabInv (n : ℕ) (x : BraidGroupN n) :
    qtrace hsi m hu hfact ⟨n + 1, artinTower.incl n x * (artinTower.gen n)⁻¹⟩
      = zpowOf s si hsi (-((m : ℤ) * (m + 2))) * qtrace hsi m hu hfact ⟨n, x⟩ := by
  simp only [qtrace]
  rw [show artinTower.incl n x = braidTower x from rfl,
    show artinTower.gen n = braidGen (coxA (n + 1)) (Fin.last n) from rfl,
    map_mul, Units.val_mul, rCheckRep_braidTower, rCheckRep_braidGen_inv, strand,
    Fin.succ_last]
  exact wtrace_extLast_mul_site _ _ (ptrScalar_rCheckInv hsi m hu hfact)

/-- **The quantum trace is a scaled Markov functional** on the Artin tower, with Markov
parameters `θ` and `θ⁻¹`. -/
theorem qtrace_isScaledMarkov :
    IsScaledMarkov artinTower (qtrace hsi m hu hfact) (thetaU hsi m) (thetaU hsi m)⁻¹ where
  conj := qtrace_conj hsi m hu hfact
  stab _ _ := by rw [qtrace_stab, coe_thetaU]
  stabInv _ _ := by rw [qtrace_stabInv, coe_thetaU_inv]

/-- **The writhe framing** of the Artin tower: exponent sum, unchanged by adding a strand, and
`1` on the new generator. -/
def artinFraming : Framing artinTower where
  w n := writhe (coxA n) coxA_symm
  w_incl _ x := Multiplicative.toAdd.injective (braidWritheZ_braidTower x)
  w_gen _ := writhe_braidGen _ _ _

/-- **The `U_q(sl₂)` link invariant, colour `m+1`, over a commutative ring.** `θ^{−w(β)} τ_n(β)`
is unchanged by both Markov moves. -/
theorem jonesSl2_isMarkovInvariant :
    IsMarkovInvariant artinTower
      (normalise artinFraming (thetaU hsi m)⁻¹ 1 (qtrace hsi m hu hfact)) :=
  (qtrace_isScaledMarkov hsi m hu hfact).normalise_isMarkovInvariant _
    (by rw [mul_one, inv_mul_cancel]) (one_mul _)

end Sl2

end QOU.Mass.QuantumSl2.Alg
