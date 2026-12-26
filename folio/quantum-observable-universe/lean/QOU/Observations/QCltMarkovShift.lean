import HeckeTemperleyLieb.TLCableLoop
import QOU.Observations.QCltMarkovSecondMoment

/-!
# A Markov trace on the Temperley–Lieb tower does not see an offset

Step 1 of 3 toward "every cumulant `κ_r(S_n)` is affine in `n`". Fix a Markov trace
`T : MarkovTower δ ε` on the Temperley–Lieb tower (level `m` is `TL` on `m` generators,
`m + 1` strands). The right shift `sh δ n m : TL_m → TL_{n+m+1}`, `e_i ↦ e_{n+1+i}`
(`TLCableLoop`), adds `n + 1` idle strands on the left. The theorem here is

* `tau_sh`: **`τ_{n+m+1}(sh x) = τ_m(x)`** for every `x`, every `n`, every `m`, and every
  Markov tower — in particular in both branches `ε = 1/δ` and `ε = 0` of
  `ε(δε − 1) = 0`, so no case split is needed.

Route (not the Hecke conjugation route of `BraidedBlockShiftTrace`, which needs invertible
generators):

* `tau_ext`: **a Markov tower is determined by `(δ, ε)`** — two towers with the same
  parameters agree on every level. Level `0` is `K · 1`; on level `n + 1` Jones' lemma
  `sup_eq_top` writes everything as `ι(c) + Σ ι(a) e_last ι(b)`, and the trace of the second
  kind is forced: `τ(ι a · e · ι b) = τ(ι(b a) · e) = ε · τ_n(b a)`.
* `shTower`: `x ↦ τ_{n+m+1}(sh x)` is itself a Markov tower, by `sh_incl` and `sh_last`.

Corollaries: `tau_sh_X` (`sh` sends `X_i = e_i − ε` to `X_{n+1+i}`) and
`tau_prod_X_shift`, translation invariance of every joint moment of the centred generators.
-/

namespace QOU.Observations.QCltMarkovShift

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment

variable {K : Type*} [CommRing K] {δ ε : K}

/-- Level `0` of the tower is spanned by `1`. -/
theorem span_one_eq_top : Submodule.span K {(1 : TLFin K δ 0)} = ⊤ :=
  submodule_eq_top (Submodule.subset_span rfl) (fun _ _ i => i.elim0)

/-- **Uniqueness of the Markov trace.** Two Markov towers with the same `(δ, ε)` agree on
every level. -/
theorem tau_ext (T T' : MarkovTower δ ε) : ∀ (n : ℕ) (x : TLFin K δ n), T.τ n x = T'.τ n x
  | 0, x => by
    have hx : x ∈ Submodule.span K {(1 : TLFin K δ 0)} := by
      rw [span_one_eq_top]; exact Submodule.mem_top
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
    rw [map_smul, map_smul, T.tr_one, T'.tr_one]
  | n + 1, x => by
    have ih := tau_ext T T' n
    have hle : LinearMap.range (incl δ n).toLinearMap ⊔ JJ δ n
        ≤ LinearMap.eqLocus (T.τ (n + 1)) (T'.τ (n + 1)) := by
      refine sup_le ?_ ?_
      · rintro _ ⟨c, rfl⟩
        simp only [LinearMap.mem_eqLocus, AlgHom.toLinearMap_apply, T.tr_incl, T'.tr_incl]
        exact ih c
      · refine Submodule.span_le.mpr ?_
        rintro _ ⟨a, b, rfl⟩
        have key : ∀ U : MarkovTower δ ε,
            U.τ (n + 1) (incl δ n a * e K δ adjFin (Fin.last n) * incl δ n b)
              = ε * U.τ n (b * a) := fun U => by
          rw [U.tr_comm, ← mul_assoc, ← map_mul, U.tr_markov]
        show T.τ (n + 1) _ = T'.τ (n + 1) _
        rw [key T, key T', ih]
    rw [sup_eq_top δ n (hProp δ n)] at hle
    exact hle Submodule.mem_top

/-- **The shifted trace is a Markov tower**: `x ↦ τ_{n+m+1}(sh x)`. -/
noncomputable def shTower (T : MarkovTower δ ε) (n : ℕ) : MarkovTower δ ε where
  τ m := (T.τ (n + m + 1)).comp (sh δ n m).toLinearMap
  tr_one := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_one]
    exact tau_one T (n + 0 + 1)
  tr_incl m x := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply]
    rw [sh_incl]
    exact T.tr_incl (n + m + 1) (sh δ n m x)
  tr_comm m x y := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_mul]
    exact T.tr_comm _ _ _
  tr_markov m x := by
    simp only [LinearMap.coe_comp, Function.comp_apply, AlgHom.toLinearMap_apply, map_mul]
    rw [sh_incl, sh_last]
    exact T.tr_markov (n + m + 1) (sh δ n m x)

/-- **Shift invariance of the Markov trace**: `τ_{n+m+1}(sh x) = τ_m(x)`. -/
theorem tau_sh (T : MarkovTower δ ε) (n m : ℕ) (x : TLFin K δ m) :
    T.τ (n + m + 1) (sh δ n m x) = T.τ m x :=
  tau_ext (shTower T n) T m x

/-- The index `i ↦ n + 1 + i` of the shift. -/
def shIdx (n : ℕ) {m : ℕ} (i : Fin m) : Fin (n + m + 1) := ⟨n + 1 + i, by omega⟩

/-- The shift sends the centred generator `X_i` to `X_{n+1+i}`. -/
theorem sh_X (n m : ℕ) (i : Fin m) :
    sh δ n m (X (δ := δ) ε i) = X (δ := δ) ε (shIdx n i) := by
  rw [X, X, map_sub, AlgHom.commutes, gen, gen, sh_e]
  rfl

/-- `τ(X_{n+1+i}) = τ(X_i)`. -/
theorem tau_sh_X (T : MarkovTower δ ε) (n m : ℕ) (i : Fin m) :
    T.τ (n + m + 1) (X (δ := δ) ε (shIdx n i)) = T.τ m (X (δ := δ) ε i) := by
  rw [← sh_X, tau_sh]

/-- **Translation invariance of joint moments**: for every word `i₁ ⋯ i_k` in the
generators of level `m`, `τ(X_{n+1+i₁} ⋯ X_{n+1+i_k}) = τ(X_{i₁} ⋯ X_{i_k})`. -/
theorem tau_prod_X_shift (T : MarkovTower δ ε) (n m : ℕ) (l : List (Fin m)) :
    T.τ (n + m + 1) ((l.map fun i => X (δ := δ) ε (shIdx n i)).prod)
      = T.τ m ((l.map fun i => X (δ := δ) ε i).prod) := by
  rw [← tau_sh T n m, map_list_prod (sh δ n m), List.map_map]
  congr 2
  exact List.map_congr_left (fun i _ => (sh_X n m i).symm)

end QOU.Observations.QCltMarkovShift

