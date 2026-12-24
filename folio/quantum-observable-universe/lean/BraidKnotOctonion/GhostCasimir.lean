import BraidKnotOctonion.CasimirSites
import BraidKnotOctonion.WeightCorner

/-!
# The Casimir tensor of a tensor power of `V₁ ⊕ V₀`

The letters are `0, 1` (the module `V₁`) and `2` (the trivial module `V₀`), and `e, f, h` act on one letter.

* `sRes_eq_casR`: the residue `(P_{xy} − ½) p_x p_y` of two strands is the Casimir tensor of the two letters;
* `totS X = Σ_i X_i`, and `sum_casR`: the sum of the Casimir tensors over the pairs of strands of two blocks is the
  Casimir tensor of the two blocks;
* `pt_casT`: a family of `𝔰𝔩₂`-maps, one at each point, intertwines the Casimir tensors;
* `inn_mv`, `inn_tot`, `out_tot`: `(R²)^{⊗r}` sits in `(V₁ ⊕ V₀)^{⊗n}` as a submodule and a quotient, with the weights.

Base ring: any commutative ring in which `2` is a unit.

-- Ref: [kassel1995] Ch. XIX.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.CasimirSites

open QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.SiteEmbedding QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteRMatrix
  QOU.SchurWeyl.SymPowerModel QOU.SchurWeyl.SiteFamily QOU.SchurWeyl.WeightCorner QuantumWeight KZHolonomy.General
open scoped TensorProduct

variable {R : Type*} [CommRing R] {d n k l r : ℕ}

/-! ### Two strands -/

section Strands

variable [Invertible (2 : R)]

/-- The weight of a letter, as a scalar. -/
def lh (R : Type*) [CommRing R] (u : Fin 3) : R := (lw u : ℤ)

theorem sRes_eq_casR {x y : Fin n} (hxy : x ≠ y) :
    sRes (permHom R 3 n) (realE R 2) (⅟2 : R) x y = casR (mv 0 0 1) (mv 0 1 0) (dg 0 (lh R)) n x y := by
  have h2 : (⅟2 : R) + ⅟2 = 1 := by rw [← two_mul, mul_invOf_self]
  have hreal : ∀ (ψ : Tensor R 3 n) c, (realE R 2 x * realE R 2 y) ψ c = if c x = 2 ∨ c y = 2 then 0 else ψ c := by
    intro ψ c
    rw [Module.End.mul_apply, realE_apply, realE_apply]
    change (if c x = 2 then 0 else if c y = 2 then 0 else ψ c) = _
    by_cases h1 : c x = 2 <;> by_cases h2 : c y = 2 <;> simp [h1, h2]
  refine LinearMap.ext fun ψ => funext fun c => ?_
  have e : ∀ u v, c x = u → c y = v → c ∘ Equiv.swap x y = Function.update (Function.update c x v) y u := by
    rintro _ _ rfl rfl
    funext z
    rw [Function.comp_apply]
    by_cases h1 : z = y
    · subst h1; rw [Equiv.swap_apply_right, Function.update_self]
    by_cases h2 : z = x
    · subst h2; rw [Equiv.swap_apply_left, Function.update_of_ne h1, Function.update_self]
    · rw [Equiv.swap_apply_of_ne_of_ne h2 h1, Function.update_of_ne h1, Function.update_of_ne h2]
  have hid : ∀ u, c x = u → c y = u → c ∘ Equiv.swap x y = c := fun u h h' => by
    rw [e u u h h', ← h, Function.update_eq_self, h, ← h', Function.update_eq_self]
  rw [casR, if_neg hxy, siteEnd_dg, siteEnd_dg, siteEnd_mv, siteEnd_mv, siteEnd_mv, siteEnd_mv, sRes, gRes, permHom_apply]
  change (realE R 2 x * realE R 2 y) ψ (c ∘ Equiv.swap x y) - ⅟2 * (realE R 2 x * realE R 2 y) ψ c =
    ⅟2 * (lh R (c x) * (lh R (c y) * ψ c)) +
      (if c x = 1 then if Function.update c x 0 y = 0 then ψ (Function.update (Function.update c x 0) y 1) else 0 else 0) +
      (if c x = 0 then if Function.update c x 1 y = 1 then ψ (Function.update (Function.update c x 1) y 0) else 0 else 0)
  rw [hreal, hreal, Function.comp_apply, Function.comp_apply, Equiv.swap_apply_left, Equiv.swap_apply_right,
    Function.update_of_ne hxy.symm, Function.update_of_ne hxy.symm]
  have hf : ∀ u : Fin 3, u = 0 ∨ u = 1 ∨ u = 2 := by decide
  rcases hf (c x) with hx | hx | hx <;> rcases hf (c y) with hy | hy | hy <;>
    simp only [hx, hy, lh, lw]
  · rw [hid 0 hx hy]; simp; linear_combination -ψ c * h2
  · rw [e _ _ hx hy]; simp; ring
  · simp
  · rw [e _ _ hx hy]; simp; ring
  · rw [hid 1 hx hy]; simp; linear_combination -ψ c * h2
  all_goals simp

end Strands

/-! ### Sums over a block -/

section Blocks

/-- `Σ_i X_i`. -/
noncomputable def totS (k : ℕ) (X : Module.End R (Tensor R d 1)) : Module.End R (Tensor R d k) :=
  ∑ i, siteEnd (one i) X

theorem siteEnd_totS (ι : Fin k ↪ Fin n) (X : Module.End R (Tensor R d 1)) :
    siteEnd ι (totS k X) = ∑ i, siteEnd (one (ι i)) X := by
  rw [totS, map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [siteEnd_siteEnd]; rfl

variable [Invertible (2 : R)]

/-- **The Casimir tensor of two blocks.** -/
theorem sum_casR (e f h : Module.End R (Tensor R d 1)) {ι : Fin k ↪ Fin n} {ι' : Fin k ↪ Fin n} (hd : Disj ι ι') :
    ∑ i, ∑ j, casR e f h n (ι i) (ι' j) = pairHom ι ι' hd (casT R (totS k e) (totS k f) (totS k h)) := by
  have hp : ∀ X Y : Module.End R (Tensor R d 1), siteEnd ι (totS k X) * siteEnd ι' (totS k Y) =
      ∑ i, ∑ j, siteEnd (one (ι i)) X * siteEnd (one (ι' j)) Y := fun X Y => by
    rw [siteEnd_totS, siteEnd_totS, Finset.sum_mul_sum]
  rw [casT, map_add, map_add, map_smul, pairHom_tmul, pairHom_tmul, pairHom_tmul, hp, hp, hp, Finset.smul_sum,
    ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.smul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun j _ => by rw [casR, if_neg (hd i j)]

end Blocks

theorem totS_mv (u v : Fin d) : totS k (mv 0 u v : Module.End R (Tensor R d 1)) = tot k u v :=
  Finset.sum_congr rfl fun _ _ => siteEnd_mv _ _ _

theorem totS_lh : totS k (dg 0 (lh R)) = (dw fun a => ((wtW lw a : ℤ) : R) : Module.End R (Tensor R 3 k)) :=
  LinearMap.ext fun ψ => funext fun a => by
    rw [totS, LinearMap.sum_apply, Finset.sum_apply, dw_apply, wtW, Int.cast_sum, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by rw [siteEnd_dg, dg_apply]; rfl

/-- `h = [e, f]` on the letters `0, 1, 2`. -/
theorem totS_ef : tot k 0 1 * tot k 1 0 - tot k 1 0 * tot k 0 1 = totS k (dg 0 (lh R)) := by
  rw [totS_lh, tot_commutator]
  refine congrArg dw (funext fun a => ?_)
  rw [wtW, Int.cast_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  generalize a x = u
  fin_cases u <;> simp [lw]

/-! ### Intertwining the Casimir tensors -/

section Intertwine

variable [Invertible (2 : R)] {d' r' N N' : ℕ} {ι : Fin n → (Fin r ↪ Fin N)} {ι' : Fin n → (Fin r' ↪ Fin N')}

/-- **A family of `𝔰𝔩₂`-maps intertwines the Casimir tensors.** -/
theorem pt_casT (hs : IsSplit ι) (hs' : IsSplit ι') (T : Fin n → (Tensor R d r →ₗ[R] Tensor R d' r')) {a b : Fin n}
    (hab : Disj (ι a) (ι b)) (hab' : Disj (ι' a) (ι' b)) {e f : Module.End R (Tensor R d r)}
    {e' f' : Module.End R (Tensor R d' r')} (he : ∀ c, T c ∘ₗ e = e' ∘ₗ T c) (hf : ∀ c, T c ∘ₗ f = f' ∘ₗ T c) :
    pt ι ι' T ∘ₗ pairHom (ι a) (ι b) hab (casT R e f (e * f - f * e)) =
      pairHom (ι' a) (ι' b) hab' (casT R e' f' (e' * f' - f' * e')) ∘ₗ pt ι ι' T := by
  have hh : ∀ c, T c ∘ₗ (e * f - f * e) = (e' * f' - f' * e') ∘ₗ T c := fun c => by
    have h1 : T c ∘ₗ (e * f) = (e' * f') ∘ₗ T c := by
      change (T c ∘ₗ e) ∘ₗ f = e' ∘ₗ (f' ∘ₗ T c); rw [he, ← hf]; rfl
    have h2 : T c ∘ₗ (f * e) = (f' * e') ∘ₗ T c := by
      change (T c ∘ₗ f) ∘ₗ e = f' ∘ₗ (e' ∘ₗ T c); rw [hf, ← he]; rfl
    rw [LinearMap.comp_sub, LinearMap.sub_comp, h1, h2]
  rw [casT, casT, map_add, map_add, map_smul, map_add, map_add, map_smul, LinearMap.comp_add, LinearMap.comp_add,
    LinearMap.comp_smul, LinearMap.add_comp, LinearMap.add_comp, LinearMap.smul_comp,
    pt_tmul hs hs' T hab hab' (hh a) (hh b), pt_tmul hs hs' T hab hab' (he a) (hf b),
    pt_tmul hs hs' T hab hab' (hf a) (he b)]

end Intertwine

/-! ### Real words with trivial letters added -/

section Inn

variable (ι : Fin r ↪ Fin n)

theorem wd_update (w : Fin r → Fin d) (t : Fin r) (u : Fin d) :
    wd ι (Function.update w t u) = Function.update (wd ι w) (ι t) u.castSucc := by
  funext x
  by_cases hx : ∃ s, ι s = x
  · obtain ⟨s, rfl⟩ := hx
    rw [wd_site]
    by_cases hs : s = t
    · subst hs; rw [Function.update_self, Function.update_self]
    · rw [Function.update_of_ne hs, Function.update_of_ne fun h => hs (ι.injective h), wd_site]
  · rw [wd_off ι _ fun s hs => hx ⟨s, hs⟩, Function.update_of_ne fun h => hx ⟨t, h.symm⟩,
      wd_off ι _ fun s hs => hx ⟨s, hs⟩]

theorem inn_mv (t : Fin r) (u v : Fin d) (φ : Tensor R d r) :
    mv (ι t) u.castSucc v.castSucc (inn R ι φ) = inn R ι (mv t u v φ) := by
  refine eq_inn ι (fun w => ?_) fun a ha => ?_
  · rw [mv_apply, mv_apply, wd_site, ← wd_update, inn_wd]
    exact if_congr (Fin.castSucc_injective d).eq_iff rfl rfl
  · rw [mv_apply]
    split_ifs with h
    · refine inn_off ι φ fun ⟨w, hw⟩ => ha ⟨Function.update w t v, ?_⟩
      rw [wd_update, hw, Function.update_idem, ← h, Function.update_eq_self]
    · rfl

theorem inn_mv_off {x : Fin n} (hx : ∀ s, ι s ≠ x) (u v : Fin d) (φ : Tensor R d r) :
    mv x u.castSucc v.castSucc (inn R ι φ) = 0 := funext fun a => by
  rw [mv_apply]
  split_ifs
  · refine inn_off ι φ fun ⟨w, hw⟩ => ?_
    have := congrFun hw x
    rw [wd_off ι w hx, Function.update_self] at this
    exact (Fin.castSucc_lt_last u).ne' this
  · rfl

theorem out_mv (t : Fin r) (u v : Fin d) (ψ : Tensor R (d + 1) n) :
    out R ι (mv (ι t) u.castSucc v.castSucc ψ) = mv t u v (out R ι ψ) := funext fun w => by
  rw [out_apply, mv_apply, mv_apply, wd_site, ← wd_update]
  exact if_congr (Fin.castSucc_injective d).eq_iff rfl rfl

theorem out_mv_off {x : Fin n} (hx : ∀ s, ι s ≠ x) (u v : Fin d) (ψ : Tensor R (d + 1) n) :
    out R ι (mv x u.castSucc v.castSucc ψ) = 0 := funext fun w => by
  rw [out_apply, mv_apply, wd_off ι w hx, if_neg (Fin.castSucc_lt_last v).ne']; rfl

theorem sum_over {M : Type*} [AddCommMonoid M] (g : Fin n → M) (hg : ∀ x, (∀ s, ι s ≠ x) → g x = 0) :
    ∑ x, g x = ∑ t, g (ι t) :=
  (Fintype.sum_of_injective ι ι.injective _ _ (fun x hx => hg x fun s hs => hx ⟨s, hs⟩) fun _ => rfl).symm

theorem inn_tot (u v : Fin d) : inn R ι ∘ₗ tot r u v = tot n u.castSucc v.castSucc ∘ₗ inn R ι :=
  LinearMap.ext fun φ => by
    change inn R ι (tot r u v φ) = tot n u.castSucc v.castSucc (inn R ι φ)
    rw [tot, tot, LinearMap.sum_apply, LinearMap.sum_apply, map_sum, sum_over ι _ fun x hx => inn_mv_off ι hx u v φ]
    exact Finset.sum_congr rfl fun t _ => (inn_mv ι t u v φ).symm

theorem out_tot (u v : Fin d) : out R ι ∘ₗ tot n u.castSucc v.castSucc = tot r u v ∘ₗ out R ι :=
  LinearMap.ext fun ψ => by
    change out R ι (tot n u.castSucc v.castSucc ψ) = tot r u v (out R ι ψ)
    rw [tot, tot, LinearMap.sum_apply, LinearMap.sum_apply, map_sum, sum_over ι _ fun x hx => out_mv_off ι hx u v ψ]
    exact Finset.sum_congr rfl fun t _ => out_mv ι t u v ψ

theorem wtW_wd (ι : Fin r ↪ Fin n) (w : Fin r → Fin 2) : wtW lw (wd ι w) = wtW w2 w := by
  rw [wtW, wtW, sum_over ι _ fun x hx => by rw [wd_off ι w hx]; rfl]
  refine Finset.sum_congr rfl fun t _ => ?_
  rw [wd_site]
  generalize w t = u
  fin_cases u <;> rfl

theorem inn_pw (ι : Fin r ↪ Fin n) (μ : ℤ) : inn R ι ∘ₗ pw w2 μ = pw lw μ ∘ₗ inn R ι :=
  LinearMap.ext fun φ => (eq_inn ι (fun w => by
    change pw lw μ (inn R ι φ) (wd ι w) = _; rw [pw_apply, pw_apply, wtW_wd, inn_wd]) fun a ha => by
    change pw lw μ (inn R ι φ) a = 0; rw [pw_apply, inn_off ι φ ha, ite_self]).symm

theorem out_pw (ι : Fin r ↪ Fin n) (μ : ℤ) : out R ι ∘ₗ pw lw μ = pw w2 μ ∘ₗ out R ι :=
  LinearMap.ext fun ψ => funext fun w => by
    change pw lw μ ψ (wd ι w) = pw w2 μ (out R ι ψ) w
    rw [pw_apply, pw_apply, wtW_wd]; rfl

end Inn

end QOU.SchurWeyl.CasimirSites
