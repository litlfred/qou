import QOU.Observations.QCltMarkovShift

/-!
# A Markov trace on the Temperley–Lieb tower factorises across a strand gap

Fix a Markov trace `T : MarkovTower δ ε` on the Temperley–Lieb tower (level `k` is `TL` on
`k` generators `e_0, …, e_{k-1}`, i.e. `k + 1` strands). For `a` at level `n + 1`
(generators `e_0, …, e_n`, strands `0, …, n + 1`) pushed up by `up`, and `y` at level `m`
placed by the right shift `sh δ n m` on the generators `e_{n+1}, …, e_{n+m}`
(strands `n + 1, …, n + m + 1`), the theorem is

* `tau_up_mul_sh`: **`τ_{n+m+1}(up a · sh y) = τ_{n+1}(a) · τ_m(y)`**.

The two factors share exactly one strand (`n + 1`); their generator windows are adjacent
(`e_n` and `e_{n+1}`), i.e. the index gap is `1`, not `2`. This is the sharpest window
bookkeeping available with `sh δ n m`: the gap-`2` (disjoint strands) statement is the
special case `a = incl b`, `b ∈ TL_n` (`tau_up_incl_mul_sh`). No commutation between the
two factors is used — only cyclicity and the Markov axiom — and no case split on the two
branches of `ε(δε − 1) = 0` is needed.

Proof: induction on `m`. Level `m + 1` is `ι(TL_m) + span{ι p · e_last · ι q}` (Jones,
`sup_eq_top`). On `ι c` both sides reduce to level `m` by `sh_incl`. On `ι p · e · ι q`,
`sh` gives `ι(sh p) · e_last · ι(sh q)` (`sh_incl`, `sh_last`), and
`τ(ι U · ι P · e · ι Q) = ε · τ(Q · U · P) = ε · τ(U · P · Q) = ε · τ(U · sh(p q))`, which the
induction hypothesis factorises; the right side is `τ(a) · ε · τ(q p)`.

Shared generators would break factorisation: `τ(e_i · e_i) = δ · τ(e_i)`, which differs
from `τ(e_i)²` (`tau_e_mul_self` records the left side).

Corollary: `tau_prod_X_gap` — joint moments of the centred generators `X_i = e_i − ε` on two
windows with index gap `≥ 1` factorise.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovGapFactor

open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLCable QOU.Observations.QCltMarkovSecondMoment
open QOU.Observations.QCltMarkovShift

variable {K : Type*} [CommRing K] {δ ε : K}

variable (δ) in
/-- Push level `n + 1` up to level `n + m + 1` by iterated `incl`. -/
noncomputable def up (n : ℕ) : ∀ m : ℕ, TLFin K δ (n + 1) →ₐ[K] TLFin K δ (n + m + 1)
  | 0 => AlgHom.id K _
  | m + 1 => (incl δ (n + m + 1)).comp (up n m)

theorem up_succ (n m : ℕ) (a : TLFin K δ (n + 1)) :
    up δ n (m + 1) a = incl δ (n + m + 1) (up δ n m a) := rfl

/-- `up` sends `e_i` to `e_i`. -/
theorem up_e (n : ℕ) : ∀ (m : ℕ) (i : Fin (n + 1)),
    up δ n m (e K δ adjFin i) = e K δ adjFin (Fin.castLE (by omega) i : Fin (n + m + 1))
  | 0, i => by simp only [up, AlgHom.id_apply]; rfl
  | m + 1, i => by rw [up_succ, up_e n m i, incl_e]; rfl

theorem tau_up (T : MarkovTower δ ε) (n : ℕ) : ∀ (m : ℕ) (a : TLFin K δ (n + 1)),
    T.τ (n + m + 1) (up δ n m a) = T.τ (n + 1) a
  | 0, _ => rfl
  | m + 1, a => (T.tr_incl (n + m + 1) (up δ n m a)).trans (tau_up T n m a)

/-- `τ(ι a · e_last · ι b) = ε · τ(b a)`. -/
theorem tau_incl_e_incl (T : MarkovTower δ ε) (k : ℕ) (a b : TLFin K δ k) :
    T.τ (k + 1) (incl δ k a * e K δ adjFin (Fin.last k) * incl δ k b) = ε * T.τ k (b * a) := by
  rw [T.tr_comm, ← mul_assoc, ← map_mul, T.tr_markov]

/-- **Gap factorisation of the Markov trace.** For `a ∈ TL_{n+1}` (generators
`e_0, …, e_n`) and `y ∈ TL_m` shifted onto `e_{n+1}, …, e_{n+m}`,
`τ_{n+m+1}(up a · sh y) = τ_{n+1}(a) · τ_m(y)`. -/
theorem tau_up_mul_sh (T : MarkovTower δ ε) (n : ℕ) (a : TLFin K δ (n + 1)) :
    ∀ (m : ℕ) (y : TLFin K δ m),
      T.τ (n + m + 1) (up δ n m a * sh δ n m y) = T.τ (n + 1) a * T.τ m y
  | 0, y => by
    have hy : y ∈ Submodule.span K {(1 : TLFin K δ 0)} := by
      rw [span_one_eq_top]; exact Submodule.mem_top
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hy
    rw [map_smul, map_one, mul_smul_comm, mul_one, map_smul, map_smul, T.tr_one]
    show c • T.τ (n + 1) a = T.τ (n + 1) a * (c • 1)
    rw [smul_eq_mul, smul_eq_mul, mul_one, mul_comm]
  | m + 1, y => by
    have ih := tau_up_mul_sh T n a m
    let L₁ : TLFin K δ (m + 1) →ₗ[K] K :=
      (T.τ (n + (m + 1) + 1)).comp
        ((LinearMap.mulLeft K (up δ n (m + 1) a)).comp (sh δ n (m + 1)).toLinearMap)
    let L₂ : TLFin K δ (m + 1) →ₗ[K] K := T.τ (n + 1) a • T.τ (m + 1)
    have hL₁ : ∀ z, L₁ z = T.τ (n + (m + 1) + 1) (up δ n (m + 1) a * sh δ n (m + 1) z) :=
      fun _ => rfl
    have hL₂ : ∀ z, L₂ z = T.τ (n + 1) a * T.τ (m + 1) z := fun _ => rfl
    have hle : LinearMap.range (incl δ m).toLinearMap ⊔ JJ δ m ≤ LinearMap.eqLocus L₁ L₂ := by
      refine sup_le ?_ ?_
      · rintro _ ⟨c, rfl⟩
        show T.τ (n + m + 1 + 1) (up δ n (m + 1) a * sh δ n (m + 1) (incl δ m c))
          = T.τ (n + 1) a * T.τ (m + 1) (incl δ m c)
        rw [sh_incl, up_succ, ← map_mul, T.tr_incl, ih, T.tr_incl]
      · refine Submodule.span_le.mpr ?_
        rintro _ ⟨p, q, rfl⟩
        have h : (up δ n (m + 1) a * sh δ n (m + 1)
              (incl δ m p * e K δ adjFin (Fin.last m) * incl δ m q) : TLFin K δ (n + m + 1 + 1))
            = incl δ (n + m + 1) (up δ n m a * sh δ n m p) *
              e K δ adjFin (Fin.last (n + m + 1)) * incl δ (n + m + 1) (sh δ n m q) := by
          rw [map_mul (sh δ n (m + 1)), map_mul (sh δ n (m + 1)), sh_incl, sh_last, sh_incl,
            up_succ, ← mul_assoc, ← mul_assoc, ← map_mul (incl δ (n + m + 1))]
        show T.τ (n + m + 1 + 1) (up δ n (m + 1) a * sh δ n (m + 1)
            (incl δ m p * e K δ adjFin (Fin.last m) * incl δ m q))
          = T.τ (n + 1) a * T.τ (m + 1) (incl δ m p * e K δ adjFin (Fin.last m) * incl δ m q)
        rw [h, tau_incl_e_incl, tau_incl_e_incl, T.tr_comm, mul_assoc, ← map_mul (sh δ n m), ih,
          T.tr_comm m q p]
        ring
    rw [sup_eq_top δ m (hProp δ m)] at hle
    exact hle Submodule.mem_top

/-- **Gap-2 (disjoint strands) factorisation.** For `b ∈ TL_n` (generators
`e_0, …, e_{n-1}`) and `y ∈ TL_m` on `e_{n+1}, …, e_{n+m}`,
`τ_{n+m+1}(up (ι b) · sh y) = τ_n(b) · τ_m(y)`. -/
theorem tau_up_incl_mul_sh (T : MarkovTower δ ε) (n m : ℕ) (b : TLFin K δ n)
    (y : TLFin K δ m) :
    T.τ (n + m + 1) (up δ n m (incl δ n b) * sh δ n m y) = T.τ n b * T.τ m y := by
  rw [tau_up_mul_sh, T.tr_incl]

/-- The left side of the overlap obstruction: `τ(e_i e_i) = δ · τ(e_i)`. -/
theorem tau_e_mul_self (T : MarkovTower δ ε) {k : ℕ} (i : Fin k) :
    T.τ k (e K δ adjFin i * e K δ adjFin i) = δ * T.τ k (e K δ adjFin i) := by
  rw [e_sq', map_smul, smul_eq_mul]

/-- `up` sends the centred generator `X_i` to `X_i`. -/
theorem up_X (n m : ℕ) (i : Fin (n + 1)) :
    up δ n m (X (δ := δ) ε i) = X (δ := δ) ε (Fin.castLE (by omega) i : Fin (n + m + 1)) := by
  rw [X, X, map_sub, AlgHom.commutes, gen, gen, up_e]

/-- **Decorrelation of centred moments across a gap.** For words `l₁` in the generators
`e_0, …, e_n` and `l₂` in `e_0, …, e_{m-1}`, the joint moment of
`X_{l₁}` with the shifted `X_{n+1+l₂}` factorises:
`τ(X_{i₁} ⋯ X_{i_r} · X_{n+1+j₁} ⋯ X_{n+1+j_s}) = τ(X_{i₁} ⋯ X_{i_r}) · τ(X_{j₁} ⋯ X_{j_s})`. -/
theorem tau_prod_X_gap (T : MarkovTower δ ε) (n m : ℕ) (l₁ : List (Fin (n + 1)))
    (l₂ : List (Fin m)) :
    T.τ (n + m + 1)
        ((l₁.map fun i => X (δ := δ) ε (Fin.castLE (by omega) i : Fin (n + m + 1))).prod *
          (l₂.map fun j => X (δ := δ) ε (shIdx n j)).prod)
      = T.τ (n + 1) ((l₁.map fun i => X (δ := δ) ε i).prod)
          * T.τ m ((l₂.map fun j => X (δ := δ) ε j).prod) := by
  rw [← tau_up_mul_sh T n _ m, map_list_prod (up δ n m), map_list_prod (sh δ n m),
    List.map_map, List.map_map]
  congr 3
  · exact List.map_congr_left (fun i _ => (up_X n m i).symm)
  · exact List.map_congr_left (fun j _ => (sh_X n m j).symm)

end QOU.Observations.QCltMarkovGapFactor
