import MathlibExt.ResolutionHomology
import Mathlib.Algebra.Homology.HomologySequenceLemmas

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Comparison of two resolutions by complexes

Let `φ` be a map of resolutions `… → C 1 → C 0 → Z 0 → 0` and `… → C' 1 → C' 0 → Z' 0 → 0` by nonnegative
chain complexes that is an isomorphism on the homology of `Z 0`. This file has a criterion for `φ` to
be an isomorphism on the homology of `C 0` (`ChainComplex.Resolution.Hom.isConnected_c`).

Call a map `j`-connected if it is injective on homology below degree `j` and surjective up to degree `j`.
Suppose that there are maps `s : C 0 → C 1` and `s' : C' 0 → C' 1`, compatible with `φ`, whose composites
with the boundaries `C 1 → C 0` and `C' 1 → C' 0` vanish on homology. Suppose further that whenever
`C 0 → C' 0` is `j`-connected, then so are all `C q → C' q`, and that then the kernel of `φ` on
`H_j(C 1)` and the cokernel on `H_(j+1)(C' 1)` come from `C 0` and `C' 0` by `s` and `s'`. Then
`C 0 → C' 0` is `j`-connected for all `j`.

This is the comparison theorem for the fibres of a fibration with connected structure group, without
spectral sequences.
-/

set_option autoImplicit false

open CategoryTheory HomologicalComplex

universe u

namespace ChainComplex

variable {k : Type u} [Ring k]

/-- The map on homology, on elements. -/
noncomputable def hm {A B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (n : ℕ) :
    A.homology n →ₗ[k] B.homology n := (homologyMap f n).hom

theorem hm_comp {A B C : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (g : B ⟶ C) (n : ℕ)
    (x : A.homology n) : hm (f ≫ g) n x = hm g n (hm f n x) := homologyMap_comp_apply f g n x

theorem hm_zero {A B : ChainComplex (ModuleCat.{u} k) ℕ} (n : ℕ) (x : A.homology n) :
    hm (0 : A ⟶ B) n x = 0 := by
  rw [hm, homologyMap_zero]
  rfl

/-- Injective on homology below degree `j` and surjective up to degree `j`. -/
def IsConnected {A B : ChainComplex (ModuleCat.{u} k) ℕ} (f : A ⟶ B) (j : ℕ) : Prop :=
  (∀ n < j, Function.Injective (hm f n)) ∧ ∀ n ≤ j, Function.Surjective (hm f n)

section Connecting

variable {A B C A' B' C' : ChainComplex (ModuleCat.{u} k) ℕ} {f : A ⟶ B} {g : B ⟶ C} {w : f ≫ g = 0}
  {f' : A' ⟶ B'} {g' : B' ⟶ C'} {w' : f' ≫ g' = 0}
  (h : (ShortComplex.mk f g w).ShortExact) (h' : (ShortComplex.mk f' g' w').ShortExact)

/-- The connecting homomorphism, on elements. -/
noncomputable def con (n : ℕ) : C.homology (n + 1) →ₗ[k] A.homology n := (h.δ (n + 1) n rfl).hom

theorem con_eq_zero {n : ℕ} {x : C.homology (n + 1)} (hx : con h n x = 0) : ∃ y, hm g (n + 1) y = x :=
  (ShortComplex.moduleCat_exact_iff _).mp (h.homology_exact₃ (n + 1) n rfl) x hx

theorem exists_con {n : ℕ} {x : A.homology n} (hx : hm f n x = 0) : ∃ y, con h n y = x :=
  (ShortComplex.moduleCat_exact_iff _).mp (h.homology_exact₁ (n + 1) n rfl) x hx

theorem con_hm (n : ℕ) (x : B.homology (n + 1)) : con h n (hm g (n + 1) x) = 0 :=
  congrArg (fun φ => φ.hom x) (h.comp_δ (n + 1) n rfl)

theorem hm_con (n : ℕ) (x : C.homology (n + 1)) : hm f n (con h n x) = 0 :=
  congrArg (fun φ => φ.hom x) (h.δ_comp (n + 1) n rfl)

include h in
theorem exists_hm {n : ℕ} {x : B.homology n} (hx : hm g n x = 0) : ∃ y, hm f n y = x :=
  exists_of_homologyMap_eq_zero h n hx

theorem hm_hm_eq_zero (n : ℕ) (x : A.homology n) (w : f ≫ g = 0) : hm g n (hm f n x) = 0 := by
  rw [← hm_comp, w, hm_zero]

theorem con_naturality (a : A ⟶ A') (b : B ⟶ B') (c : C ⟶ C') (h₁ : a ≫ f' = f ≫ b)
    (h₂ : b ≫ g' = g ≫ c) (n : ℕ) (x : C.homology (n + 1)) :
    hm a n (con h n x) = con h' n (hm c (n + 1) x) := by
  let φ : ShortComplex.mk f g w ⟶ ShortComplex.mk f' g' w' := { τ₁ := a, τ₂ := b, τ₃ := c }
  exact congrArg (fun ψ : C.homology (n + 1) ⟶ A'.homology n => ψ.hom x)
    (HomologySequence.δ_naturality φ h h' (n + 1) n rfl)

end Connecting

namespace Resolution

variable {C Z C' Z' : ℕ → ChainComplex (ModuleCat.{u} k) ℕ}

/-- A map of resolutions. -/
structure Hom (R : Resolution C Z) (R' : Resolution C' Z') where
  /-- The maps on the resolution. -/
  c (q : ℕ) : C q ⟶ C' q
  /-- The maps on the cycles. -/
  z (q : ℕ) : Z q ⟶ Z' q
  hi (q : ℕ) : z (q + 1) ≫ R'.i q = R.i q ≫ c q
  hp (q : ℕ) : c q ≫ R'.p q = R.p q ≫ z q

variable {R : Resolution C Z} {R' : Resolution C' Z'} (φ : Hom R R')

namespace Hom

theorem z_i (q n : ℕ) (x : (Z (q + 1)).homology n) :
    hm (R'.i q) n (hm (φ.z (q + 1)) n x) = hm (φ.c q) n (hm (R.i q) n x) := by
  rw [← hm_comp, φ.hi, hm_comp]

theorem c_p (q n : ℕ) (x : (C q).homology n) :
    hm (R'.p q) n (hm (φ.c q) n x) = hm (φ.z q) n (hm (R.p q) n x) := by
  rw [← hm_comp, φ.hp, hm_comp]

theorem z_con (q n : ℕ) (x : (Z q).homology (n + 1)) :
    hm (φ.z (q + 1)) n (con (R.exact q) n x) = con (R'.exact q) n (hm (φ.z q) (n + 1) x) :=
  con_naturality (R.exact q) (R'.exact q) _ _ _ (φ.hi q) (φ.hp q) n x

/-- The maps on the cycles are as connected as the maps on the resolution. -/
theorem isConnected_z (j : ℕ) : ∀ q, (∀ r, IsConnected (φ.c (q + r)) j) → IsConnected (φ.z q) j := by
  induction j with
  | zero =>
    refine fun q h => ⟨fun n hn => absurd hn (by omega), fun n hn y => ?_⟩
    obtain rfl : n = 0 := by omega
    obtain ⟨y, rfl⟩ := homologyMap_zero_surjective (R'.exact q) y
    obtain ⟨x, rfl⟩ := (h 0).2 0 le_rfl y
    exact ⟨hm (R.p q) 0 x, (φ.c_p q 0 x).symm⟩
  | succ j ih =>
    intro q h
    have h₀ : IsConnected (φ.c q) (j + 1) := h 0
    have h₁ : IsConnected (φ.z (q + 1)) j := ih (q + 1) fun r => by
      have := h (r + 1)
      rw [show q + (r + 1) = q + 1 + r by omega] at this
      exact ⟨fun n hn => this.1 n (by omega), fun n hn => this.2 n (by omega)⟩
    have h₂ : IsConnected (φ.z q) j := ih q fun r =>
      ⟨fun n hn => (h r).1 n (by omega), fun n hn => (h r).2 n (by omega)⟩
    have hs : Function.Surjective (hm (φ.z q) (j + 1)) := fun y => by
      obtain ⟨x, hx⟩ := h₁.2 j le_rfl (con (R'.exact q) j y)
      have hx' : hm (R.i q) j x = 0 := (injective_iff_map_eq_zero _).mp (h₀.1 j (by omega)) _ (by
        rw [← φ.z_i, hx, hm_con])
      obtain ⟨t, rfl⟩ := exists_con (R.exact q) hx'
      obtain ⟨b, hb⟩ := con_eq_zero (R'.exact q) (x := y - hm (φ.z q) (j + 1) t) (by
        rw [map_sub, ← φ.z_con, hx, sub_self])
      obtain ⟨b, rfl⟩ := h₀.2 (j + 1) le_rfl b
      refine ⟨t + hm (R.p q) (j + 1) b, ?_⟩
      rw [map_add, ← φ.c_p]
      exact (congrArg _ hb).trans (add_sub_cancel _ _)
    have hi : Function.Injective (hm (φ.z q) j) := (injective_iff_map_eq_zero _).mpr fun x hx => by
      obtain ⟨b, rfl⟩ : ∃ b, hm (R.p q) j b = x := by
        rcases j with _ | j
        · exact homologyMap_zero_surjective (R.exact q) x
        · refine con_eq_zero (R.exact q) ((injective_iff_map_eq_zero _).mp (h₁.1 j (by omega)) _ ?_)
          rw [φ.z_con, hx, map_zero]
      rw [← φ.c_p] at hx
      obtain ⟨e, he⟩ := exists_hm (R'.exact q) hx
      obtain ⟨e, rfl⟩ := h₁.2 j le_rfl e
      rw [φ.z_i] at he
      have : hm (R.i q) j e = b := h₀.1 j (by omega) he
      rw [← this]
      exact hm_hm_eq_zero j e (R.w q)
    exact ⟨fun n hn => (Nat.lt_succ_iff_lt_or_eq.mp hn).elim (h₂.1 n) (fun h => h ▸ hi),
      fun n hn => (Nat.le_succ_iff.mp hn).elim (h₂.2 n) (fun h => h ▸ hs)⟩

/-- A class of cycles that `φ` kills lifts to a class of `C 1` that `φ` kills. -/
theorem exists_lift {j : ℕ} (h : IsConnected (φ.z 2) j) (x : (Z 1).homology j)
    (hx : hm (φ.z 1) j x = 0) : ∃ b, hm (φ.c 1) j b = 0 ∧ hm (R.p 1) j b = x := by
  obtain ⟨b, rfl⟩ : ∃ b, hm (R.p 1) j b = x := by
    rcases j with _ | j
    · exact homologyMap_zero_surjective (R.exact 1) x
    · refine con_eq_zero (R.exact 1) ((injective_iff_map_eq_zero _).mp (h.1 j (by omega)) _ ?_)
      rw [φ.z_con, hx, map_zero]
  rw [← φ.c_p] at hx
  obtain ⟨e, he⟩ := exists_hm (R'.exact 1) hx
  obtain ⟨e, rfl⟩ := h.2 j le_rfl e
  rw [φ.z_i] at he
  refine ⟨b - hm (R.i 1) j e, by rw [map_sub, he, sub_self], ?_⟩
  rw [map_sub, sub_eq_self]
  exact hm_hm_eq_zero j e (R.w 1)

/-- **The comparison theorem.** -/
theorem isConnected_c (hD : ∀ n, Function.Bijective (hm (φ.z 0) n)) (s : C 0 ⟶ C 1) (s' : C' 0 ⟶ C' 1)
    (hs : ∀ n x, hm (R.i 0) n (hm (R.p 1) n (hm s n x)) = 0)
    (hs' : ∀ n x, hm (R'.i 0) n (hm (R'.p 1) n (hm s' n x)) = 0)
    (h₁ : ∀ j, IsConnected (φ.c 0) j → ∀ q, IsConnected (φ.c q) j)
    (h₂ : ∀ j, IsConnected (φ.c 0) j → ∀ b, hm (φ.c 1) j b = 0 → ∃ u, hm (φ.c 0) j u = 0 ∧ hm s j u = b)
    (h₃ : ∀ b, ∃ a u, hm (φ.c 1) 0 a + hm s' 0 u = b)
    (h₃' : ∀ j, IsConnected (φ.c 0) j → ∀ b, ∃ a u, hm (φ.c 1) (j + 1) a + hm s' (j + 1) u = b)
    (j : ℕ) : IsConnected (φ.c 0) j := by
  induction j with
  | zero =>
    refine ⟨fun n hn => absurd hn (by omega), fun n hn y => ?_⟩
    obtain rfl : n = 0 := by omega
    obtain ⟨t, ht⟩ := (hD 0).2 (hm (R'.p 0) 0 y)
    obtain ⟨v, rfl⟩ := homologyMap_zero_surjective (R.exact 0) t
    obtain ⟨e, he⟩ := exists_hm (R'.exact 0) (x := y - hm (φ.c 0) 0 v) (by
      rw [map_sub, φ.c_p, sub_eq_zero]
      exact ht.symm)
    obtain ⟨b, rfl⟩ := homologyMap_zero_surjective (R'.exact 1) e
    obtain ⟨a, u, rfl⟩ := h₃ b
    refine ⟨v + hm (R.i 0) 0 (hm (R.p 1) 0 a), ?_⟩
    change hm (R'.i 0) 0 (hm (R'.p 1) 0 _) = _ at he
    rw [map_add, map_add, hs', add_zero, φ.c_p, φ.z_i] at he
    rw [map_add, he, add_sub_cancel]
  | succ j ih =>
    have hz : ∀ q, IsConnected (φ.z q) j := fun q => φ.isConnected_z j q fun r => h₁ j ih _
    have hi : Function.Injective (hm (φ.c 0) j) := (injective_iff_map_eq_zero _).mpr fun x hx => by
      obtain ⟨z, rfl⟩ := exists_hm (R.exact 0) (x := x) ((hD j).1 (by
        rw [← φ.c_p, hx, map_zero, map_zero]))
      rw [← φ.z_i] at hx
      obtain ⟨y, hy⟩ := exists_con (R'.exact 0) hx
      obtain ⟨y, rfl⟩ := (hD (j + 1)).2 y
      rw [← φ.z_con] at hy
      obtain ⟨b, hb, hb'⟩ := φ.exists_lift (hz 2) (z - con (R.exact 0) j y) (by
        rw [map_sub, hy, sub_self])
      obtain ⟨u, -, rfl⟩ := h₂ j ih b hb
      have := hs j u
      rwa [hb', map_sub, hm_con, sub_zero] at this
    have hk : ∀ b, hm (φ.c 1) j b = 0 → b = 0 := fun b hb => by
      obtain ⟨u, hu, rfl⟩ := h₂ j ih b hb
      rw [(injective_iff_map_eq_zero _).mp hi u hu, map_zero]
    refine ⟨fun n hn => (Nat.lt_succ_iff_lt_or_eq.mp hn).elim (ih.1 n) (fun h => h ▸ hi),
      fun n hn => (Nat.le_succ_iff.mp hn).elim (ih.2 n) (fun h => h ▸ fun y => ?_)⟩
    subst h
    obtain ⟨t, ht⟩ := (hD (j + 1)).2 (hm (R'.p 0) (j + 1) y)
    have ht' : con (R.exact 0) j t = 0 := by
      obtain ⟨b, hb, hb'⟩ := φ.exists_lift (hz 2) (con (R.exact 0) j t) (by
        rw [φ.z_con, ht, con_hm])
      rw [← hb', hk b hb, map_zero]
    obtain ⟨v, rfl⟩ := con_eq_zero (R.exact 0) ht'
    obtain ⟨e, he⟩ := exists_hm (R'.exact 0) (x := y - hm (φ.c 0) (j + 1) v) (by
      rw [map_sub, φ.c_p, sub_eq_zero]
      exact ht.symm)
    obtain ⟨r, hr⟩ := (hz 2).2 j le_rfl (con (R'.exact 1) j e)
    have hr' : hm (R.i 1) j r = 0 := hk _ (by rw [← φ.z_i, hr, hm_con])
    obtain ⟨e', rfl⟩ := exists_con (R.exact 1) hr'
    obtain ⟨b, hb⟩ := con_eq_zero (R'.exact 1) (x := e - hm (φ.z 1) (j + 1) e') (by
      rw [map_sub, ← φ.z_con, hr, sub_self])
    obtain ⟨a, u, rfl⟩ := h₃' j ih b
    have hb := congrArg (hm (R'.i 0) (j + 1)) hb
    rw [map_add, map_add, hs', add_zero, φ.c_p, φ.z_i, map_sub, he, φ.z_i] at hb
    refine ⟨v + hm (R.i 0) (j + 1) e' + hm (R.i 0) (j + 1) (hm (R.p 1) (j + 1) a), ?_⟩
    rw [map_add, map_add, hb]
    abel

section OfExact

variable {C C' : ℕ → ChainComplex (ModuleCat.{u} k) ℕ} {D D' : ChainComplex (ModuleCat.{u} k) ℕ}
  {d : ∀ q, C (q + 1) ⟶ C q} {ε : C 0 ⟶ D} {d' : ∀ q, C' (q + 1) ⟶ C' q} {ε' : C' 0 ⟶ D'}

/-- A map of augmented exact complexes of complexes gives a map of the resolutions. -/
noncomputable def ofExact (w₀ : d 0 ≫ ε = 0) (w : ∀ q, d (q + 1) ≫ d q = 0)
    (hε : ∀ n, Function.Surjective (ε.f n))
    (h₀ : ∀ n (x : (C 0).X n), ε.f n x = 0 → ∃ y, (d 0).f n y = x)
    (h : ∀ q n (x : (C (q + 1)).X n), (d q).f n x = 0 → ∃ y, (d (q + 1)).f n y = x)
    (w₀' : d' 0 ≫ ε' = 0) (w' : ∀ q, d' (q + 1) ≫ d' q = 0)
    (hε' : ∀ n, Function.Surjective (ε'.f n))
    (h₀' : ∀ n (x : (C' 0).X n), ε'.f n x = 0 → ∃ y, (d' 0).f n y = x)
    (h' : ∀ q n (x : (C' (q + 1)).X n), (d' q).f n x = 0 → ∃ y, (d' (q + 1)).f n y = x)
    (c : ∀ q, C q ⟶ C' q) (e : D ⟶ D') (hc : ∀ q, c (q + 1) ≫ d' q = d q ≫ c q)
    (he : c 0 ≫ ε' = ε ≫ e) :
    Hom (Resolution.ofExact C D d ε w₀ w hε h₀ h) (Resolution.ofExact C' D' d' ε' w₀' w' hε' h₀' h') where
  c := c
  z
    | 0 => e
    | 1 => Limits.kernel.map ε ε' (c 0) e he.symm
    | q + 2 => Limits.kernel.map (d q) (d' q) (c (q + 1)) (c q) (hc q).symm
  hi
    | 0 => Limits.kernel.lift_ι _ _ _
    | q + 1 => Limits.kernel.lift_ι _ _ _
  hp
    | 0 => he
    | 1 => by
      rw [← cancel_mono (Limits.kernel.ι ε')]
      change (c 1 ≫ Limits.kernel.lift ε' (d' 0) w₀') ≫ _ =
        (Limits.kernel.lift ε (d 0) w₀ ≫ Limits.kernel.map ε ε' (c 0) e he.symm) ≫ _
      rw [Category.assoc, Category.assoc, Limits.kernel.lift_ι, Limits.kernel.lift_ι,
        Limits.kernel.lift_ι_assoc, hc]
    | q + 2 => by
      rw [← cancel_mono (Limits.kernel.ι (d' q))]
      change (c (q + 2) ≫ Limits.kernel.lift (d' q) (d' (q + 1)) (w' q)) ≫ _ =
        (Limits.kernel.lift (d q) (d (q + 1)) (w q) ≫
          Limits.kernel.map (d q) (d' q) (c (q + 1)) (c q) (hc q).symm) ≫ _
      rw [Category.assoc, Category.assoc, Limits.kernel.lift_ι, Limits.kernel.lift_ι,
        Limits.kernel.lift_ι_assoc, hc]

end OfExact

end Hom

end Resolution

end ChainComplex
