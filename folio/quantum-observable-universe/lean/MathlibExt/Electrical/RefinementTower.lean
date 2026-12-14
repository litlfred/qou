import MathlibExt.Electrical.StellarMany
import MathlibExt.Electrical.Harmonic
import MathlibExt.DirichletInverseSystem

/-!
# Effective resistance along a Kron-exact refinement tower

* `effRes_equiv`: an isomorphism of networks preserves effective resistance (and the Liouville
  property, `liouville_equiv`).
* `effRes_refine`: if the Kron reduction of a finer network `N'` onto `S` is (isomorphic to) `N`,
  then `N'` and `N` have the same effective resistance between old vertices.
* `effRes_tower`: along a tower of such refinements, every level has the same effective resistance
  between vertices of level `0`.

Any refinement whose new vertices are eliminated exactly (`stellar_refine_exact`) therefore keeps
every effective resistance of the coarse level; for Bring's graph (`bringNet`) this gives `29/60`
between the ends of an original edge at every level (`QOU.Brings.Electrical.bring_tower_edge`).

**The limit of the tower.** `Network.kron_energy`: the Dirichlet energy of a Kron reduction at
`g` is the energy of the harmonic extension of `g`. Hence restriction down the tower never raises
energy (`KronTower.Exact.energy_res_le`) and the harmonic lift keeps it
(`KronTower.Exact.energy_lift`), so a Kron-exact tower is a `DirichletInverseSystem`
(`KronTower.Exact.toDirichlet`) and its limit has the **trace property**
(`KronTower.Exact.trace_property`): every compatible extension of level-`m` data has energy at
least `E_m` at every higher level, and the harmonic tower attains `E_m` at every level (Kigami,
*Analysis on Fractals*, CUP 2001, Ch. 2).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]

theorem lap_equiv (N : Network V K) (M : Network W K) (e : V ≃ W)
    (he : ∀ x y, M.c (e x) (e y) = N.c x y) (f : W → K) (x : V) :
    M.lap f (e x) = N.lap (f ∘ e) x := by
  simp only [lap, Function.comp]
  rw [← e.sum_comp]
  simp [he]

theorem liouville_equiv (N : Network V K) (M : Network W K) (e : V ≃ W)
    (he : ∀ x y, M.c (e x) (e y) = N.c x y) (hL : N.Liouville) : M.Liouville := by
  intro f hf a b
  have h0 : N.lap (f ∘ e) = 0 := by
    funext x; rw [← lap_equiv N M e he]; simp [hf]
  have := hL _ h0 (e.symm a) (e.symm b)
  simpa using this

/-- **Isomorphic networks have the same effective resistance.** -/
theorem effRes_equiv [Nonempty V] (N : Network V K) (M : Network W K) (e : V ≃ W)
    (he : ∀ x y, M.c (e x) (e y) = N.c x y) (hL : N.Liouville) (a b : V) :
    M.effRes (e a) (e b) = N.effRes a b := by
  obtain ⟨φ, hφ⟩ := N.exists_unit_potential hL a b
  have hM : M.lap (φ ∘ e.symm) = unitSrc (e a) (e b) := by
    funext w
    obtain ⟨x, rfl⟩ := e.surjective w
    rw [lap_equiv N M e he]
    have : (φ ∘ e.symm) ∘ e = φ := by funext y; simp
    rw [this, hφ]
    simp [unitSrc]
  rw [M.effRes_eq (liouville_equiv N M e he hL) hM, N.effRes_eq hL hφ]
  simp

/-- **A Kron-exact refinement keeps every old effective resistance.** -/
theorem effRes_refine [Nonempty W] (N' : Network W K) (hL : N'.Liouville) (hN : N'.Connected)
    {S : Finset W} (hS : S.Nonempty) (N : Network V K) (e : V ≃ S)
    (he : ∀ x y, (N'.kron hL hS hN).c (e x) (e y) = N.c x y) (a b : V) :
    N'.effRes (e a : W) (e b) = N.effRes a b := by
  haveI : Nonempty S := hS.to_subtype
  rw [← N'.kron_effRes hL hS hN (e a) (e b)]
  have he' : ∀ s t : S, N.c (e.symm s) (e.symm t) = (N'.kron hL hS hN).c s t := by
    intro s t; rw [← he]; simp
  have := effRes_equiv (N'.kron hL hS hN) N e.symm he' (N'.kron_liouville hL hS hN) (e a) (e b)
  simpa using this.symm

end Network

/-- A tower of Kron-exact refinements: level `n` is the Kron reduction of level `n + 1` onto the
image of `e n`. -/
structure KronTower (K : Type*) [Field K] [LinearOrder K] [IsStrictOrderedRing K] where
  V : ℕ → Type*
  fin : ∀ n, Fintype (V n)
  dec : ∀ n, DecidableEq (V n)
  net : ∀ n, Network (V n) K
  ne : ∀ n, Nonempty (V n)

namespace KronTower

attribute [instance] KronTower.fin KronTower.dec KronTower.ne

/-- The data making `T` Kron-exact: old vertices `S n ⊆ V (n+1)`, identified with `V n`. -/
structure Exact (T : KronTower K) where
  liouville : ∀ n, (T.net n).Liouville
  S : ∀ n, Finset (T.V (n + 1))
  hS : ∀ n, (S n).Nonempty
  conn : ∀ n, (T.net (n + 1)).Connected
  e : ∀ n, T.V n ≃ S n
  exact : ∀ n x y, ((T.net (n + 1)).kron (liouville (n + 1)) (hS n) (conn n)).c (e n x) (e n y)
    = (T.net n).c x y

variable {T : KronTower K} (X : T.Exact)

/-- The image of a level-`0` vertex at level `n`. -/
def Exact.ι (Y : T.Exact) : ∀ n, T.V 0 → T.V n
  | 0 => id
  | n + 1 => fun x => (Y.e n (Exact.ι Y n x) : T.V (n + 1))

/-- **Effective resistance is constant up the tower.** -/
theorem effRes_tower (a b : T.V 0) :
    ∀ n, (T.net n).effRes (X.ι n a) (X.ι n b) = (T.net 0).effRes a b
  | 0 => rfl
  | n + 1 => by
    rw [← effRes_tower a b n]
    exact (T.net (n + 1)).effRes_refine (X.liouville (n + 1)) (X.conn n) (X.hS n) (T.net n)
      (X.e n) (X.exact n) (X.ι n a) (X.ι n b)

end KronTower

/-! ## The limit of a Kron tower: energy identity and the trace property -/

namespace Network

variable {V W : Type*} [Fintype V] [DecidableEq V] [Fintype W] [DecidableEq W]

/-- **Isomorphic networks have the same Dirichlet energy.** -/
theorem energy_equiv (N : Network V K) (M : Network W K) (e : V ≃ W)
    (he : ∀ x y, M.c (e x) (e y) = N.c x y) (f : W → K) :
    N.energy (f ∘ e) = M.energy f := by
  unfold energy
  refine Fintype.sum_equiv e _ _ fun x => ?_
  rw [lap_equiv N M e he]
  rfl

variable (N : Network V K) {S : Finset V} (hL : N.Liouville) (hS : S.Nonempty)
  (hN : N.Connected)

/-- **Energy identity.** The Dirichlet energy of the Kron reduction at `g` is the energy of the
harmonic extension of `g`. -/
theorem kron_energy (g : S → K) :
    (N.kron hL hS hN).energy g = N.energy (N.hext hL hS (liftS g)) := by
  set φ := N.hext hL hS (liftS g) with hφ
  unfold energy
  have h0 : ∀ x ∈ (univ : Finset V), x ∉ S → φ x * N.lap φ x = 0 := fun x _ hx => by
    rw [N.hext_harm hL hS _ x hx, mul_zero]
  rw [← Finset.sum_subset (subset_univ S) h0, ← Finset.sum_coe_sort S]
  refine sum_congr rfl fun a _ => ?_
  have hga : φ a = g a := by
    rw [hφ, N.hext_eq hL hS _ _ a.2]; simp [liftS]
  rw [N.kron_lap hL hS hN, hga]
  rfl

/-- The harmonic extension depends only on the boundary values. -/
theorem hext_liftS_restrict (ψ : V → K) :
    N.hext hL hS (liftS (fun s : S => ψ s)) = N.hext hL hS ψ :=
  N.hext_unique hL hS (fun x hx => by rw [N.hext_eq hL hS ψ x hx]; simp [liftS, hx])
    (N.hext_harm hL hS ψ)

end Network

namespace KronTower

variable {T : KronTower K} (X : T.Exact)

/-- Restriction of a level-`(n+1)` function to level `n`, through the identification `e n`. -/
def Exact.res (n : ℕ) (ψ : T.V (n + 1) → K) : T.V n → K := fun x => ψ (X.e n x)

/-- The energy of a restriction is the energy of the harmonic extension of its values. -/
theorem Exact.energy_res_eq_hext (n : ℕ) (ψ : T.V (n + 1) → K) :
    (T.net n).energy (X.res n ψ) =
      (T.net (n + 1)).energy ((T.net (n + 1)).hext (X.liouville (n + 1)) (X.hS n) ψ) := by
  have h1 := Network.energy_equiv (T.net n)
    ((T.net (n + 1)).kron (X.liouville (n + 1)) (X.hS n) (X.conn n)) (X.e n) (X.exact n)
    (fun s : X.S n => ψ s)
  rw [show X.res n ψ = (fun s : X.S n => ψ s) ∘ X.e n from rfl, h1,
    Network.kron_energy, Network.hext_liftS_restrict]

/-- **One step.** Restriction to the coarser level never raises the energy. -/
theorem Exact.energy_res_le (n : ℕ) (ψ : T.V (n + 1) → K) :
    (T.net n).energy (X.res n ψ) ≤ (T.net (n + 1)).energy ψ := by
  rw [X.energy_res_eq_hext]
  exact (T.net (n + 1)).dirichlet_principle (X.liouville (n + 1)) (X.hS n) ψ

/-- The harmonic lift of level-`n` data to level `n + 1`. -/
noncomputable def Exact.lift (n : ℕ) (v : T.V n → K) : T.V (n + 1) → K :=
  (T.net (n + 1)).hext (X.liouville (n + 1)) (X.hS n)
    (Network.liftS (fun s : X.S n => v ((X.e n).symm s)))

theorem Exact.res_lift (n : ℕ) (v : T.V n → K) : X.res n (X.lift n v) = v := by
  funext x
  simp only [Exact.res, Exact.lift]
  rw [(T.net (n + 1)).hext_eq (X.liouville (n + 1)) (X.hS n) _ _ (X.e n x).2]
  simp [Network.liftS]

/-- **The harmonic lift keeps the energy.** -/
theorem Exact.energy_lift (n : ℕ) (v : T.V n → K) :
    (T.net (n + 1)).energy (X.lift n v) = (T.net n).energy v := by
  have h := X.energy_res_eq_hext n (X.lift n v)
  rw [X.res_lift] at h
  rw [h]
  congr 1
  exact ((T.net (n + 1)).hext_unique (X.liouville (n + 1)) (X.hS n) (fun _ _ => rfl)
    ((T.net (n + 1)).hext_harm (X.liouville (n + 1)) (X.hS n) _)).symm

/-- **A Kron-exact tower is a Dirichlet inverse system**: restriction is Kron reduction,
the lift is harmonic extension. Its limit therefore has the trace property
(`DirichletInverseSystem.trace_property`): the trace of the limit energy on every level is
that level's energy. -/
noncomputable def Exact.toDirichlet : DirichletInverseSystem K where
  F n := T.V n → K
  E n := (T.net n).energy
  res := X.res
  lift := X.lift
  res_le := X.energy_res_le
  res_lift := X.res_lift
  energy_lift := X.energy_lift

/-- **Trace property of the limit of a Kron tower.** -/
theorem Exact.trace_property (m : ℕ) (v : T.V m → K) :
    (∀ u : ∀ k, T.V (m + k) → K, u 0 = v → (∀ k, X.res (m + k) (u (k + 1)) = u k) →
        ∀ k, (T.net m).energy v ≤ (T.net (m + k)).energy (u k)) ∧
      (∀ k, X.res (m + k) (X.toDirichlet.harmTower m v (k + 1)) = X.toDirichlet.harmTower m v k) ∧
      (∀ k, (T.net (m + k)).energy (X.toDirichlet.harmTower m v k) = (T.net m).energy v) :=
  X.toDirichlet.trace_property m v

end KronTower

end MathlibExt.Electrical
