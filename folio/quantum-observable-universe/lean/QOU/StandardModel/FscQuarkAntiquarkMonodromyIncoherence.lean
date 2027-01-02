import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Quark–Antiquark Monodromy Incoherence (`q⁴` vs `q⁶`)

Formalizes Test 4A-i of `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md`
(`docs/audits/scripts/fsc_phase4_bridge_audit.py` §4A) and Test 5D item 1 of
`docs/audits/2027-01-02-fsc-phase5-synthesis.md`.

On the alternating Bring chain, adjacent quark (`Q = V ⊗ W*`) and antiquark (`Q̄ = W ⊗ V*`)
curves share either a weak doublet `V` (`N = 2`, `U_q(sl_2)`) or a colour triplet `W` (`N = 3`,
`U_q(sl_3)`). Constructing the exact Jimbo `R`-check operator `jimboRCheck N q qi` on
`U ⊗ U` (`Fin N × Fin N → R`, zero `Matrix`) and bending it via pivotal weights
`d_k = q^{N - 1 - 2k}` yields the dual braidings `betaUUStar` and `betaUStarU` and the exact
double-braiding monodromy `monodromyUUStar N q qi = betaUStarU ∘ₗ betaUUStar ∈ End_R(U ⊗ U*)`.

## Main results (pure `[CommRing R]` with `q * qi = 1`, zero `Matrix`)

* `jimboRCheck_hecke`: `(Ř - q·1) ∘ (Ř + qi·1) = 0` for every `N : ℕ`.
* `jimboRCheck_mul_inv` and `jimboRCheckInv_mul`: `Ř⁻¹ = Ř - (q - qi)·1`.
* `monodromyUUStar_apply`: closed-form rank-1 perturbation formula valid for EVERY `N : ℕ`:
  `M_{U,U*}(v)(e, f) = v(e, f) - (if e = f then (1 - qi²) · ∑_k qi^{2k} v(k, k) else 0)`.
* `monodromyUUStar_singlet`: on `vSinglet N = ∑_i e_i ⊗ e_i*`, `M_{U,U*}` acts by `qi^{2N}`
  (`qi⁴` for `N = 2` on `V ⊗ V*`; `qi⁶` for `N = 3` on `W ⊗ W*`).
* `monodromyUUStar_adjoint`: on every vector in `ker(ev_R^{norm})` (in particular every
  off-diagonal basis vector `e_a ⊗ e_b*`, `a ≠ b`), `M_{U,U*}` acts by `1`.
* `monodromyUUStar_minpoly`: `(M_{U,U*} - qi^{2N}·1) ∘ (M_{U,U*} - 1) = 0` on all of `U ⊗ U*`.
* `monodromy_ratio_V_W_incoherence`: `q⁶ - q⁴ = q⁴ (q² - 1) ≠ 0` whenever `q² ≠ 1` (and
  `qi⁶ ≠ qi⁴`), ruling out a uniform ratio `b / a = q²` across alternating `V`/`W` junctions.

## Base ring (§7c)

Generic `[CommRing R]` with `q * qi = 1`; zero `Matrix`, zero `Field`, zero `ℝ`, zero `sorry`.

-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247–252; `docs/audits/2027-01-02-fsc-phase4-bridge-synthesis.md` §2.1
-/

namespace QOU.StandardModel.FscQuarkAntiquarkMonodromyIncoherence

open Finset

section GeneralN

variable {R : Type*} [CommRing R]

/-- Signed even power `q^{2(c - b)}` via `q` and `qi` (for `q * qi = 1`): equals `q^{2(c-b)}`
when `b ≤ c` and `qi^{2(b-c)}` when `c < b`. -/
def pivRatio (q qi : R) (b c : ℕ) : R :=
  if b ≤ c then q ^ (2 * (c - b)) else qi ^ (2 * (b - c))

/-- Matrix-free entry function of `Ř_{U,U}` on `Fin N × Fin N`:
`(Ř v)(i, j) = q·v(i, i)` if `i = j`, `v(j, i)` if `i < j`, and `v(j, i) + (q - qi)·v(i, j)`
if `j < i`. -/
def jimboRCheck (N : ℕ) (q qi : R) : Module.End R (Fin N × Fin N → R) where
  toFun v p :=
    if p.1 = p.2 then q * v p
    else if p.1 < p.2 then v (p.2, p.1)
    else v (p.2, p.1) + (q - qi) * v p
  map_add' u v := by
    funext ⟨i, j⟩
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' c v := by
    funext ⟨i, j⟩
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

/-- Inverse Jimbo `R`-check `Ř⁻¹ = Ř - (q - qi)·1`:
`(Ř⁻¹ v)(i, j) = qi·v(i, i)` if `i = j`, `v(j, i) - (q - qi)·v(i, j)` if `i < j`, and
`v(j, i)` if `j < i`. -/
def jimboRCheckInv (N : ℕ) (q qi : R) : Module.End R (Fin N × Fin N → R) where
  toFun v p :=
    if p.1 = p.2 then qi * v p
    else if p.1 < p.2 then v (p.2, p.1) - (q - qi) * v p
    else v (p.2, p.1)
  map_add' u v := by
    funext ⟨i, j⟩
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' c v := by
    funext ⟨i, j⟩
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs <;> ring

/-- **Hecke quadratic relation** `(Ř - q·1)(Ř + qi·1) = 0` on `U ⊗ U` for every `N : ℕ`. -/
theorem jimboRCheck_hecke (N : ℕ) (q qi : R) (hqi : q * qi = 1) :
    (jimboRCheck N q qi - q • LinearMap.id) ∘ₗ (jimboRCheck N q qi + qi • LinearMap.id) = 0 := by
  refine LinearMap.ext fun v => funext fun ⟨i, j⟩ => ?_
  simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.id_apply, LinearMap.zero_apply, Pi.zero_apply, Pi.sub_apply, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul, jimboRCheck, LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h1 : i = j
  · subst h1
    simp only [↓reduceIte]
    ring
  · by_cases h2 : i < j
    · have hji : ¬ j = i := Ne.symm h1
      have hlt : ¬ j < i := not_lt.mpr (le_of_lt h2)
      simp only [h1, h2, hji, hlt, ↓reduceIte]
      linear_combination (-v (i, j)) * hqi
    · have hlt : j < i := lt_of_le_of_ne (not_lt.mp h2) (Ne.symm h1)
      have hji : ¬ j = i := Ne.symm h1
      simp only [h1, h2, hji, hlt, ↓reduceIte]
      linear_combination (-v (i, j)) * hqi

/-- `Ř⁻¹ = Ř - (q - qi)·1` as endomorphisms of `U ⊗ U`. -/
theorem jimboRCheckInv_eq_sub (N : ℕ) (q qi : R) :
    jimboRCheckInv N q qi = jimboRCheck N q qi - (q - qi) • LinearMap.id := by
  refine LinearMap.ext fun v => funext fun ⟨i, j⟩ => ?_
  simp only [LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul, jimboRCheck, jimboRCheckInv, LinearMap.coe_mk, AddHom.coe_mk]
  split_ifs <;> ring

/-- Right inverse: `Ř ∘ Ř⁻¹ = 1` on `U ⊗ U` for every `N : ℕ`. -/
theorem jimboRCheck_mul_inv (N : ℕ) (q qi : R) (hqi : q * qi = 1) :
    jimboRCheck N q qi ∘ₗ jimboRCheckInv N q qi = LinearMap.id := by
  refine LinearMap.ext fun v => funext fun ⟨i, j⟩ => ?_
  simp only [LinearMap.comp_apply, LinearMap.id_apply, jimboRCheck, jimboRCheckInv,
    LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h1 : i = j
  · subst h1
    simp only [↓reduceIte]
    linear_combination v (i, i) * hqi
  · by_cases h2 : i < j
    · have hji : ¬ j = i := Ne.symm h1
      have hlt : ¬ j < i := not_lt.mpr (le_of_lt h2)
      simp only [h1, h2, hji, hlt, ↓reduceIte]
    · have hlt : j < i := lt_of_le_of_ne (not_lt.mp h2) (Ne.symm h1)
      have hji : ¬ j = i := Ne.symm h1
      simp only [h1, h2, hji, hlt, ↓reduceIte]
      ring

/-- Left inverse: `Ř⁻¹ ∘ Ř = 1` on `U ⊗ U` for every `N : ℕ`. -/
theorem jimboRCheckInv_mul (N : ℕ) (q qi : R) (hqi : q * qi = 1) :
    jimboRCheckInv N q qi ∘ₗ jimboRCheck N q qi = LinearMap.id := by
  refine LinearMap.ext fun v => funext fun ⟨i, j⟩ => ?_
  simp only [LinearMap.comp_apply, LinearMap.id_apply, jimboRCheck, jimboRCheckInv,
    LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h1 : i = j
  · subst h1
    simp only [↓reduceIte]
    linear_combination v (i, i) * hqi
  · by_cases h2 : i < j
    · have hji : ¬ j = i := Ne.symm h1
      have hlt : ¬ j < i := not_lt.mpr (le_of_lt h2)
      simp only [h1, h2, hji, hlt, ↓reduceIte]
      ring
    · have hlt : j < i := lt_of_le_of_ne (not_lt.mp h2) (Ne.symm h1)
      have hji : ¬ j = i := Ne.symm h1
      simp only [h1, h2, hji, hlt, ↓reduceIte]

/-- Entry `(d, b; c, a)` of `Ř⁻¹` (so `(Ř⁻¹ v)(d, b) = ∑_{c,a} rInvEntry d b c a * v(c, a)`). -/
def rInvEntry {N : ℕ} (q qi : R) (d b c a : Fin N) : R :=
  if c = a then (if d = c ∧ b = a then qi else 0)
  else if c < a then
    (if d = a ∧ b = c then 1 else 0) - (if d = c ∧ b = a then q - qi else 0)
  else if d = a ∧ b = c then 1 else 0

/-- Dual braiding `β_{U, U*} : U ⊗ U* → U* ⊗ U` bent from `Ř⁻¹` with pivotal weights
`d_k = q^{N - 1 - 2k}` (`d_b / d_c = q^{2(c - b)}`). -/
def betaUUStar (N : ℕ) (q qi : R) : Module.End R (Fin N × Fin N → R) where
  toFun v cd :=
    ∑ ab : Fin N × Fin N, pivRatio q qi ab.2.val cd.1.val * rInvEntry q qi cd.2 ab.2 cd.1 ab.1 * v ab
  map_add' u v := by
    funext cd
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r v := by
    funext cd
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun ab _ => by ring

/-- Dual braiding `β_{U*, U} : U* ⊗ U → U ⊗ U*` bent from `Ř⁻¹` via left evaluation/coevaluation. -/
def betaUStarU (N : ℕ) (q qi : R) : Module.End R (Fin N × Fin N → R) where
  toFun v ef :=
    ∑ cd : Fin N × Fin N, rInvEntry q qi cd.1 ef.1 cd.2 ef.2 * v cd
  map_add' u v := by
    funext ef
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' r v := by
    funext ef
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun cd _ => by ring

/-- Double-braiding monodromy `M_{U, U*} = β_{U*, U} ∘ β_{U, U*} ∈ End_R(U ⊗ U*)`. -/
def monodromyUUStar (N : ℕ) (q qi : R) : Module.End R (Fin N × Fin N → R) :=
  betaUStarU N q qi ∘ₗ betaUUStar N q qi

/-- Explicit action of `β_{U, U*}` obtained by contracting the Kronecker deltas in `rInvEntry`. -/
theorem betaUUStar_apply (N : ℕ) (q qi : R) (v : Fin N × Fin N → R) (c d : Fin N) :
    betaUUStar N q qi v (c, d) =
      if c = d then
        qi * v (c, c) - (q - qi) * ∑ b : Fin N, if c < b then pivRatio q qi b.val c.val * v (b, b) else 0
      else if c < d then v (d, c)
      else v (d, c) := by
  have hsplit : betaUUStar N q qi v (c, d) =
      ∑ a : Fin N, ∑ b : Fin N, pivRatio q qi b.val c.val * rInvEntry q qi d b c a * v (a, b) := by
    simp only [betaUUStar, LinearMap.coe_mk, AddHom.coe_mk, Fintype.sum_prod_type]
  rw [hsplit]
  by_cases hcd : c = d
  · subst hcd
    simp only [↓reduceIte]
    have hterm : ∀ a : Fin N,
        (∑ b : Fin N, pivRatio q qi b.val c.val * rInvEntry q qi c b c a * v (a, b)) =
        if a = c then qi * v (c, c)
        else if c < a then -(q - qi) * (pivRatio q qi a.val c.val * v (a, a))
        else 0 := by
      intro a
      by_cases hac : a = c
      · subst hac
        rw [Finset.sum_eq_single a]
        · simp [rInvEntry, pivRatio]
        · intro b _ hba; simp [rInvEntry, hba]
        · intro h; exact absurd (Finset.mem_univ a) h
      · by_cases hca : c < a
        · have hne : ¬ c = a := Ne.symm hac
          simp only [hac, hca, ↓reduceIte]
          rw [Finset.sum_eq_single a]
          · simp only [rInvEntry, hne, hca, ↓reduceIte, true_and, false_and, zero_sub]
            ring
          · intro b _ hba
            simp only [rInvEntry, hne, hca, ↓reduceIte, false_and, hba, and_false, sub_self,
              mul_zero, zero_mul]
          · intro h; exact absurd (Finset.mem_univ a) h
        · have hne : ¬ c = a := Ne.symm hac
          simp only [hac, hca, ↓reduceIte]
          refine Finset.sum_eq_zero fun b _ => ?_
          simp only [rInvEntry, hne, hca, ↓reduceIte, false_and, mul_zero, zero_mul]
    simp_rw [hterm]
    have hsplit_sum :
        (∑ a : Fin N, if a = c then qi * v (c, c)
          else if c < a then -(q - qi) * (pivRatio q qi a.val c.val * v (a, a)) else 0)
        = qi * v (c, c) + ∑ a : Fin N, if c < a then -(q - qi) * (pivRatio q qi a.val c.val * v (a, a)) else 0 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ c)]
      congr 1
      · simp
      · rw [← Finset.add_sum_erase _ _ (Finset.mem_univ c)]
        simp only [lt_irrefl, ↓reduceIte, zero_add]
        refine Finset.sum_congr rfl fun a ha => ?_
        have hne : a ≠ c := (Finset.mem_erase.mp ha).1
        simp [hne]
    rw [hsplit_sum, Finset.mul_sum, sub_eq_add_neg (qi * v (c, c))]
    congr 1
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun b _ => ?_
    split_ifs <;> ring
  · have hterm : ∀ a : Fin N,
        (∑ b : Fin N, pivRatio q qi b.val c.val * rInvEntry q qi d b c a * v (a, b)) =
        if a = d then v (d, c) else 0 := by
      intro a
      by_cases had : a = d
      · subst had
        have hne_cd : ¬ c = a := hcd
        have hne_ac : ¬ a = c := Ne.symm hcd
        simp only [↓reduceIte]
        rw [Finset.sum_eq_single c]
        · simp only [rInvEntry, hne_cd, hne_ac, false_and, true_and, ↓reduceIte, pivRatio,
            le_refl, Nat.sub_self, mul_zero, pow_zero, one_mul]
          split_ifs <;> ring
        · intro b _ hbc
          simp only [rInvEntry, hne_cd, hne_ac, false_and, hbc, and_false, ↓reduceIte, sub_self]
          split_ifs <;> simp
        · intro h; exact absurd (Finset.mem_univ c) h
      · simp only [had, ↓reduceIte]
        refine Finset.sum_eq_zero fun b _ => ?_
        have hd_ne_c : d ≠ c := Ne.symm hcd
        have hd_ne_a : d ≠ a := Ne.symm had
        simp only [rInvEntry, hd_ne_c, hd_ne_a, false_and, ↓reduceIte, sub_self]
        split_ifs <;> simp
    simp_rw [hterm]
    simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, hcd]
    split_ifs <;> rfl

/-- Explicit action of `β_{U*, U}` obtained by contracting the Kronecker deltas in `rInvEntry`. -/
theorem betaUStarU_apply (N : ℕ) (q qi : R) (w : Fin N × Fin N → R) (e f : Fin N) :
    betaUStarU N q qi w (e, f) =
      if e = f then
        qi * w (e, e) - (q - qi) * ∑ d : Fin N, if d < e then w (d, d) else 0
      else w (f, e) := by
  have hsplit : betaUStarU N q qi w (e, f) =
      ∑ c : Fin N, ∑ d : Fin N, rInvEntry q qi c e d f * w (c, d) := by
    simp only [betaUStarU, LinearMap.coe_mk, AddHom.coe_mk, Fintype.sum_prod_type]
  rw [hsplit]
  by_cases hef : e = f
  · subst hef
    simp only [↓reduceIte]
    have hterm : ∀ d : Fin N,
        (∑ c : Fin N, rInvEntry q qi c e d e * w (c, d)) =
        if d = e then qi * w (e, e)
        else if d < e then -(q - qi) * w (d, d)
        else 0 := by
      intro d
      by_cases hde : d = e
      · subst hde
        simp only [↓reduceIte, rInvEntry, and_true, ite_mul, zero_mul, Finset.sum_ite_eq',
          Finset.mem_univ]
      · by_cases hlt : d < e
        · have hed : ¬ e = d := Ne.symm hde
          simp only [hde, hlt, ↓reduceIte]
          rw [Finset.sum_eq_single d]
          · simp only [rInvEntry, hde, hlt, hed, ↓reduceIte, and_self, zero_sub, neg_mul]
          · intro c _ hcd
            simp only [rInvEntry, hde, hlt, hed, hcd, ↓reduceIte, and_false, false_and, sub_self,
              zero_mul]
          · intro h; exact absurd (Finset.mem_univ d) h
        · have hed : ¬ e = d := Ne.symm hde
          simp only [hde, hlt, ↓reduceIte]
          refine Finset.sum_eq_zero fun c _ => ?_
          simp only [rInvEntry, hde, hlt, hed, ↓reduceIte, and_false, zero_mul]
    rw [Finset.sum_comm]
    simp_rw [hterm]
    have hsplit_sum :
        (∑ d : Fin N, if d = e then qi * w (e, e)
          else if d < e then -(q - qi) * w (d, d) else 0)
        = qi * w (e, e) + ∑ d : Fin N, if d < e then -(q - qi) * w (d, d) else 0 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ e)]
      congr 1
      · simp
      · rw [← Finset.add_sum_erase _ _ (Finset.mem_univ e)]
        simp only [lt_irrefl, ↓reduceIte, zero_add]
        refine Finset.sum_congr rfl fun d hd => ?_
        have hne : d ≠ e := (Finset.mem_erase.mp hd).1
        simp [hne]
    rw [hsplit_sum, Finset.mul_sum, sub_eq_add_neg (qi * w (e, e))]
    congr 1
    rw [← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun d _ => ?_
    split_ifs <;> ring
  · simp only [hef, ↓reduceIte]
    have hterm : ∀ c : Fin N,
        (∑ d : Fin N, rInvEntry q qi c e d f * w (c, d)) =
        if c = f then w (f, e) else 0 := by
      intro c
      by_cases hcf : c = f
      · subst hcf
        have hne_fe : ¬ c = e := Ne.symm hef
        have hinner : ∀ d : Fin N, rInvEntry q qi c e d c * w (c, d) =
            if d = e then w (c, e) else 0 := by
          intro d
          by_cases hde : d = e
          · subst hde
            have hne_dc : ¬ d = c := hef
            simp only [↓reduceIte, rInvEntry, hne_dc, hne_fe, and_self, sub_zero]
            split_ifs <;> ring
          · have hne_ed : e ≠ d := Ne.symm hde
            have hne_ec : e ≠ c := hef
            have hne_ce : c ≠ e := Ne.symm hef
            simp only [hde, ↓reduceIte, rInvEntry]
            by_cases hdc : d = c
            · subst hdc; simp [hef]
            · by_cases hlt : d < c <;> simp [hdc, hlt, hne_ed, hne_ec]
        simp_rw [hinner]
        simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      · simp only [hcf, ↓reduceIte]
        refine Finset.sum_eq_zero fun d _ => ?_
        simp only [rInvEntry]
        by_cases hdf : d = f
        · subst hdf; simp [hcf, hef]
        · by_cases hlt : d < f <;> simp [hdf, hlt, hcf, hef]
    simp_rw [hterm]
    simp only [Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]

/-- Pivotal right-evaluation linear form `ev_R^{norm}(v) = ∑_{k=0}^{N-1} qi^{2k} · v(k, k)`. -/
def evRightNorm (N : ℕ) (qi : R) : (Fin N × Fin N → R) →ₗ[R] R where
  toFun v := ∑ k : Fin N, qi ^ (2 * k.val) * v (k, k)
  map_add' u v := by simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => by ring

/-- Singlet vector `coev(1) = ∑_i e_i ⊗ e_i*` in `U ⊗ U*`. -/
def vSinglet (N : ℕ) : Fin N × Fin N → R :=
  fun p => if p.1 = p.2 then 1 else 0

private theorem pivRatio_of_lt {q qi : R} {c b : ℕ} (h : c < b) :
    pivRatio q qi b c = qi ^ (2 * (b - c)) := by
  unfold pivRatio
  exact ite_eq_right (not_le.mpr h)

private theorem geom_telescope_piv {q qi : R} (hqi : q * qi = 1) (b : ℕ) :
    ∀ m : ℕ, m ≤ b →
      (q - qi) * ((q - qi) * ∑ d ∈ range m, qi ^ (2 * (b - d)))
        = (1 - qi ^ 2) * (qi ^ (2 * (b - m)) - qi ^ (2 * b))
  | 0, _ => by simp
  | m + 1, hm => by
      rw [Finset.sum_range_succ, mul_add, mul_add, geom_telescope_piv hqi b m (by omega)]
      have hexp : 2 * (b - m) = 2 * (b - (m + 1)) + 2 := by omega
      rw [hexp, pow_add]
      have hsq : (q - qi) * (q - qi) * qi ^ 2 = (1 - qi ^ 2) * (1 - qi ^ 2) := by
        have h1 : (q - qi) * qi = 1 - qi ^ 2 := by linear_combination hqi
        calc (q - qi) * (q - qi) * qi ^ 2 = ((q - qi) * qi) * ((q - qi) * qi) := by ring
          _ = (1 - qi ^ 2) * (1 - qi ^ 2) := by rw [h1]
      linear_combination qi ^ (2 * (b - (m + 1))) * hsq

private theorem sum_fin_lt_min_piv {N : ℕ} (q qi : R) (e b : Fin N) :
    (∑ d : Fin N, if d < e then if d < b then pivRatio q qi b.val d.val else 0 else 0)
      = ∑ d ∈ range (min e.val b.val), qi ^ (2 * (b.val - d)) := by
  have h1 : (∑ d : Fin N, if d < e then if d < b then pivRatio q qi b.val d.val else 0 else 0)
      = ∑ d ∈ range N, if d < min e.val b.val then qi ^ (2 * (b.val - d)) else 0 := by
    rw [← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun d _ => ?_
    by_cases hde : d < e
    · by_cases hdb : d < b
      · have hmin : d.val < min e.val b.val := lt_min hde hdb
        simp [hde, hdb, hmin, pivRatio_of_lt hdb]
      · have hmin : ¬ d.val < min e.val b.val := by
          simp only [lt_min_iff, not_and]; intro _; exact hdb
        simp [hde, hdb, hmin]
    · have hmin : ¬ d.val < min e.val b.val := by
        simp only [lt_min_iff, not_and]; intro h; exact absurd h hde
      simp [hde, hmin]
  rw [h1, ← Finset.sum_filter]
  congr 1
  ext d
  simp only [Finset.mem_filter, Finset.mem_range, and_iff_right_iff_imp]
  intro hd
  exact lt_of_lt_of_le hd ((min_le_left _ _).trans e.isLt.le)

/-- **Exact closed-form monodromy theorem (all `N : ℕ`, any `[CommRing R]` with `q * qi = 1`).**
The double-braiding monodromy `M_{U, U*} = β_{U*, U} ∘ β_{U, U*}` is the exact rank-1 perturbation
of the identity along the singlet vector `vSinglet N` and right evaluation `evRightNorm N qi`:

    M_{U, U*}(v)(e, f) = v(e, f) - (if e = f then (1 - qi²) · ∑_k qi^{2k} v(k, k) else 0). -/
theorem monodromyUUStar_apply (N : ℕ) (q qi : R) (hqi : q * qi = 1)
    (v : Fin N × Fin N → R) (e f : Fin N) :
    monodromyUUStar N q qi v (e, f) =
      v (e, f) - if e = f then (1 - qi ^ 2) * evRightNorm N qi v else 0 := by
  simp only [monodromyUUStar, LinearMap.comp_apply, betaUStarU_apply]
  by_cases hef : e = f
  · subst hef
    simp only [↓reduceIte, betaUUStar_apply, evRightNorm, LinearMap.coe_mk, AddHom.coe_mk]
    have hqqi : (q - qi) * qi = 1 - qi ^ 2 := by linear_combination hqi
    have hdouble :
        (q - qi) * ∑ d : Fin N, (if d < e then
            qi * v (d, d) - (q - qi) * ∑ b : Fin N, if d < b then pivRatio q qi b.val d.val * v (b, b) else 0
          else 0)
        = ∑ b : Fin N,
            ((if b < e then (1 - qi ^ 2) else 0)
              - (1 - qi ^ 2) * (qi ^ (2 * (b.val - min e.val b.val)) - qi ^ (2 * b.val))) * v (b, b) := by
      have hsplit :
          (∑ d : Fin N, if d < e then
              qi * v (d, d) - (q - qi) * ∑ b : Fin N, if d < b then pivRatio q qi b.val d.val * v (b, b) else 0
            else 0)
          = (∑ d : Fin N, if d < e then qi * v (d, d) else 0)
            - (q - qi) * ∑ b : Fin N,
                (∑ d : Fin N, if d < e then if d < b then pivRatio q qi b.val d.val else 0 else 0) * v (b, b) := by
        have hswap :
            (q - qi) * ∑ b : Fin N,
                (∑ d : Fin N, if d < e then if d < b then pivRatio q qi b.val d.val else 0 else 0) * v (b, b)
            = ∑ d : Fin N, if d < e then
                (q - qi) * ∑ b : Fin N, if d < b then pivRatio q qi b.val d.val * v (b, b) else 0
              else 0 := by
          rw [Finset.mul_sum]
          simp_rw [Finset.sum_mul, Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun d _ => ?_
          by_cases hde : d < e
          · simp only [hde, ↓reduceIte]
            refine Finset.sum_congr rfl fun b _ => ?_
            split_ifs <;> ring
          · simp [hde]
        rw [hswap, ← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun d _ => ?_
        split_ifs <;> ring
      rw [hsplit, mul_sub, Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [sum_fin_lt_min_piv q qi e b]
      have htel := geom_telescope_piv hqi b.val (min e.val b.val) (min_le_right _ _)
      by_cases hbe : b < e
      · simp only [hbe, ↓reduceIte]
        calc (q - qi) * (qi * v (b, b)) -
              (q - qi) * ((q - qi) * ((∑ d ∈ range (min e.val b.val), qi ^ (2 * (b.val - d))) * v (b, b)))
            = ((q - qi) * qi) * v (b, b) -
              ((q - qi) * ((q - qi) * ∑ d ∈ range (min e.val b.val), qi ^ (2 * (b.val - d)))) * v (b, b) := by ring
          _ = ((1 - qi ^ 2) - (1 - qi ^ 2) * (qi ^ (2 * (b.val - min e.val b.val)) - qi ^ (2 * b.val))) * v (b, b) := by
              rw [hqqi, htel]; ring
      · simp only [hbe, ↓reduceIte, mul_zero, zero_sub]
        calc -((q - qi) * ((q - qi) * ((∑ d ∈ range (min e.val b.val), qi ^ (2 * (b.val - d))) * v (b, b))))
            = -(((q - qi) * ((q - qi) * ∑ d ∈ range (min e.val b.val), qi ^ (2 * (b.val - d)))) * v (b, b)) := by ring
          _ = -((1 - qi ^ 2) * (qi ^ (2 * (b.val - min e.val b.val)) - qi ^ (2 * b.val))) * v (b, b) := by
              rw [htel]; ring
    rw [hdouble]
    have hfirst :
        qi * (qi * v (e, e) - (q - qi) * ∑ b : Fin N, if e < b then pivRatio q qi b.val e.val * v (b, b) else 0)
        = ∑ b : Fin N,
            ((if b = e then qi ^ 2 else 0)
              - (if e < b then (1 - qi ^ 2) * qi ^ (2 * (b.val - e.val)) else 0)) * v (b, b) := by
      have h1 : qi * (qi * v (e, e)) = ∑ b : Fin N, (if b = e then qi ^ 2 else 0) * v (b, b) := by
        simp only [ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
        ring
      have h2 : qi * ((q - qi) * ∑ b : Fin N, if e < b then pivRatio q qi b.val e.val * v (b, b) else 0)
          = ∑ b : Fin N, (if e < b then (1 - qi ^ 2) * qi ^ (2 * (b.val - e.val)) else 0) * v (b, b) := by
        rw [Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun b _ => ?_
        by_cases heb : e < b
        · simp only [heb, ↓reduceIte, pivRatio_of_lt heb]
          calc qi * ((q - qi) * (qi ^ (2 * (b.val - e.val)) * v (b, b)))
              = ((q - qi) * qi) * qi ^ (2 * (b.val - e.val)) * v (b, b) := by ring
            _ = (1 - qi ^ 2) * qi ^ (2 * (b.val - e.val)) * v (b, b) := by rw [hqqi]
        · simp [heb]
      rw [mul_sub, h1, h2, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun b _ => by ring
    rw [hfirst, ← Finset.sum_sub_distrib]
    have hrhs : v (e, e) - (1 - qi ^ 2) * ∑ b : Fin N, qi ^ (2 * b.val) * v (b, b)
        = ∑ b : Fin N, ((if b = e then (1 : R) else 0) - (1 - qi ^ 2) * qi ^ (2 * b.val)) * v (b, b) := by
      have hv : v (e, e) = ∑ b : Fin N, (if b = e then (1 : R) else 0) * v (b, b) := by
        simp
      rw [hv, Finset.mul_sum, ← Finset.sum_sub_distrib]
      refine Finset.sum_congr rfl fun b _ => by ring
    rw [hrhs]
    refine Finset.sum_congr rfl fun b _ => ?_
    rcases lt_trichotomy b e with hlt | rfl | hgt
    · have hne : b ≠ e := ne_of_lt hlt
      have hnotgt : ¬ e < b := not_lt.mpr (le_of_lt hlt)
      have hmin : min e.val b.val = b.val := min_eq_right (le_of_lt hlt)
      simp only [hlt, hne, hnotgt, hmin, Nat.sub_self, mul_zero, pow_zero, ↓reduceIte]
      ring
    · have hnotlt : ¬ b < b := lt_irrefl _
      have hmin : min b.val b.val = b.val := min_self _
      simp only [hnotlt, hmin, Nat.sub_self, mul_zero, pow_zero, ↓reduceIte]
      ring
    · have hne : b ≠ e := ne_of_gt hgt
      have hnotlt : ¬ b < e := not_lt.mpr (le_of_lt hgt)
      have hmin : min e.val b.val = e.val := min_eq_left (le_of_lt hgt)
      simp only [hgt, hne, hnotlt, hmin, ↓reduceIte]
      ring
  · simp only [hef, ↓reduceIte, sub_zero, betaUUStar_apply, Ne.symm hef]
    split_ifs <;> rfl

/-- On the singlet vector `vSinglet N = ∑_i e_i ⊗ e_i*`, `evRightNorm N qi` evaluates to
`∑_{k < N} qi^{2k}` and `(1 - qi²) · evRightNorm N qi (vSinglet N) = 1 - qi^{2N}`. -/
theorem mul_evRightNorm_vSinglet (N : ℕ) (qi : R) :
    (1 - qi ^ 2) * evRightNorm N qi (vSinglet N) = 1 - qi ^ (2 * N) := by
  simp only [evRightNorm, LinearMap.coe_mk, AddHom.coe_mk, vSinglet, ↓reduceIte, mul_one]
  rw [Fin.sum_univ_eq_sum_range (fun k => qi ^ (2 * k)) N]
  have hpow : ∀ k : ℕ, qi ^ (2 * k) = (qi ^ 2) ^ k := fun k => pow_mul qi 2 k
  simp_rw [hpow]
  rw [mul_neg_geom_sum, ← pow_mul]

/-- **Singlet eigenvalue theorem (all `N : ℕ`):**
`M_{U, U*}(vSinglet N) = qi^{2N} • vSinglet N` (eigenvalue `q^{-2N}`). -/
theorem monodromyUUStar_singlet (N : ℕ) (q qi : R) (hqi : q * qi = 1) :
    monodromyUUStar N q qi (vSinglet N) = qi ^ (2 * N) • vSinglet N := by
  funext ⟨e, f⟩
  rw [monodromyUUStar_apply N q qi hqi, mul_evRightNorm_vSinglet]
  simp only [Pi.smul_apply, smul_eq_mul, vSinglet]
  split_ifs <;> ring

/-- **Adjoint eigenvalue theorem (all `N : ℕ`):**
on every vector `v ∈ ker(evRightNorm N qi)` (the adjoint summand `Ad_U`), `M_{U, U*} v = v`. -/
theorem monodromyUUStar_adjoint (N : ℕ) (q qi : R) (hqi : q * qi = 1)
    {v : Fin N × Fin N → R} (hv : evRightNorm N qi v = 0) :
    monodromyUUStar N q qi v = v := by
  funext ⟨e, f⟩
  rw [monodromyUUStar_apply N q qi hqi, hv, mul_zero, ite_self, sub_zero]

/-- Every off-diagonal basis vector `e_a ⊗ e_b*` (`a ≠ b`) lies in `ker(evRightNorm N qi)`
and hence is fixed by `M_{U, U*}` with eigenvalue `1`. -/
theorem monodromyUUStar_offDiag_fixed (N : ℕ) (q qi : R) (hqi : q * qi = 1)
    {a b : Fin N} (hab : a ≠ b) :
    monodromyUUStar N q qi (Pi.single (a, b) (1 : R)) = Pi.single (a, b) (1 : R) := by
  refine monodromyUUStar_adjoint N q qi hqi ?_
  simp only [evRightNorm, LinearMap.coe_mk, AddHom.coe_mk]
  refine Finset.sum_eq_zero fun k _ => ?_
  have hne : (k, k) ≠ (a, b) := fun h => hab ((Prod.mk.inj h).1.symm.trans (Prod.mk.inj h).2)
  rw [Pi.single_eq_of_ne hne, mul_zero]

/-- **Minimal polynomial of `M_{U, U*}` on ALL of `U ⊗ U*` (all `N : ℕ`):**
`(M_{U, U*} - qi^{2N} · 1) ∘ₗ (M_{U, U*} - 1) = 0`. -/
theorem monodromyUUStar_minpoly (N : ℕ) (q qi : R) (hqi : q * qi = 1) :
    (monodromyUUStar N q qi - qi ^ (2 * N) • LinearMap.id) ∘ₗ
      (monodromyUUStar N q qi - LinearMap.id) = 0 := by
  refine LinearMap.ext fun v => funext fun ⟨e, f⟩ => ?_
  have hdiff : ((monodromyUUStar N q qi - LinearMap.id : Module.End R _) v) =
      (-((1 - qi ^ 2) * evRightNorm N qi v)) • vSinglet N := by
    funext ⟨a, b⟩
    simp only [LinearMap.sub_apply, LinearMap.id_apply, Pi.sub_apply, Pi.smul_apply, smul_eq_mul,
      monodromyUUStar_apply N q qi hqi, vSinglet]
    split_ifs <;> ring
  simp only [LinearMap.comp_apply, LinearMap.zero_apply, Pi.zero_apply]
  rw [hdiff, map_smul, LinearMap.sub_apply, LinearMap.smul_apply, LinearMap.id_apply,
    monodromyUUStar_singlet N q qi hqi, sub_self, smul_zero, Pi.zero_apply]

/-! ### Specializations to `U_q(sl_2)` (`V ⊗ V*`, `N = 2`) and `U_q(sl_3)` (`W ⊗ W*`, `N = 3`) -/

/-- For `V ⊗ V*` (`N = 2`, weak doublet): singlet eigenvalue is `qi⁴`, adjoint eigenvalue is `1`,
and `(M_{V,V*} - qi⁴·1)(M_{V,V*} - 1) = 0`. -/
theorem monodromy_V_eigenvalues (q qi : R) (hqi : q * qi = 1) :
    monodromyUUStar 2 q qi (vSinglet 2) = qi ^ 4 • vSinglet 2 ∧
    monodromyUUStar 2 q qi (Pi.single ((0 : Fin 2), (1 : Fin 2)) 1) =
      Pi.single ((0 : Fin 2), (1 : Fin 2)) 1 ∧
    (monodromyUUStar 2 q qi - qi ^ 4 • LinearMap.id) ∘ₗ
      (monodromyUUStar 2 q qi - LinearMap.id) = 0 ∧
    q ^ 4 * qi ^ 4 = 1 :=
  ⟨monodromyUUStar_singlet 2 q qi hqi,
   monodromyUUStar_offDiag_fixed 2 q qi hqi (by decide),
   monodromyUUStar_minpoly 2 q qi hqi,
   by rw [← mul_pow, hqi, one_pow]⟩

/-- For `W ⊗ W*` (`N = 3`, colour triplet): singlet eigenvalue is `qi⁶`, adjoint eigenvalue is `1`,
and `(M_{W,W*} - qi⁶·1)(M_{W,W*} - 1) = 0`. -/
theorem monodromy_W_eigenvalues (q qi : R) (hqi : q * qi = 1) :
    monodromyUUStar 3 q qi (vSinglet 3) = qi ^ 6 • vSinglet 3 ∧
    monodromyUUStar 3 q qi (Pi.single ((0 : Fin 3), (1 : Fin 3)) 1) =
      Pi.single ((0 : Fin 3), (1 : Fin 3)) 1 ∧
    (monodromyUUStar 3 q qi - qi ^ 6 • LinearMap.id) ∘ₗ
      (monodromyUUStar 3 q qi - LinearMap.id) = 0 ∧
    q ^ 6 * qi ^ 6 = 1 :=
  ⟨monodromyUUStar_singlet 3 q qi hqi,
   monodromyUUStar_offDiag_fixed 3 q qi hqi (by decide),
   monodromyUUStar_minpoly 3 q qi hqi,
   by rw [← mul_pow, hqi, one_pow]⟩

/-- **Monodromy Incoherence Theorem (`q⁴` vs `q⁶`):**
Over ANY `[CommRing R]` with `q * qi = 1`, `q⁶ - q⁴ = q⁴ (q² - 1)`. Whenever `q² ≠ 1`,
the `V ⊗ V*` monodromy ratio (`q⁴`) and `W ⊗ W*` monodromy ratio (`q⁶`) are strictly distinct
(`q⁶ ≠ q⁴` and `qi⁶ ≠ qi⁴`), ruling out a uniform `b / a = q²` along alternating `V`/`W`
quark–antiquark junctions. -/
theorem monodromy_ratio_V_W_incoherence (q qi : R) (hqi : q * qi = 1) (hq2 : q ^ 2 ≠ 1) :
    q ^ 6 - q ^ 4 = q ^ 4 * (q ^ 2 - 1) ∧ q ^ 6 ≠ q ^ 4 ∧ qi ^ 6 ≠ qi ^ 4 := by
  have hfac : q ^ 6 - q ^ 4 = q ^ 4 * (q ^ 2 - 1) := by ring
  have hq_unit : IsUnit q := IsUnit.of_mul_eq_one qi hqi
  have hne_q : q ^ 6 ≠ q ^ 4 := by
    intro heq
    have h0 : (q ^ 2 - 1) * q ^ 4 = 0 := by linear_combination -hfac + (heq : q ^ 6 = q ^ 4)
    have hsub : q ^ 2 - 1 = 0 := (hq_unit.pow 4).mul_left_eq_zero.mp h0
    exact hq2 (sub_eq_zero.mp hsub)
  have hne_qi : qi ^ 6 ≠ qi ^ 4 := by
    intro heq
    have hmul : q ^ 6 * qi ^ 6 = q ^ 6 * qi ^ 4 := congrArg (q ^ 6 * ·) heq
    have h1 : q ^ 6 * qi ^ 6 = 1 := by rw [← mul_pow, hqi, one_pow]
    have h2 : q ^ 6 * qi ^ 4 = q ^ 2 := by
      calc q ^ 6 * qi ^ 4 = q ^ 2 * (q * qi) ^ 4 := by rw [mul_pow]; ring
        _ = q ^ 2 := by rw [hqi, one_pow, mul_one]
    rw [h1, h2] at hmul
    exact hq2 hmul.symm
  exact ⟨hfac, hne_q, hne_qi⟩

end GeneralN

end QOU.StandardModel.FscQuarkAntiquarkMonodromyIncoherence
