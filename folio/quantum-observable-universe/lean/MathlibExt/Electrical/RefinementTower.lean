import MathlibExt.Electrical.StellarMany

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

end MathlibExt.Electrical
