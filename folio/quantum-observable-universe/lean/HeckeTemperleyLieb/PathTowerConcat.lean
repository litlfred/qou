import HeckeTemperleyLieb.PathTower

/-!
# Concatenation of paths, and the generators in the middle of a path

A path that returns to the base vertex can be followed by any other path (`app`). A generator that
moves a vertex of the second part acts on the long path as it acts on the second part alone
(`restricts_app`), and a generator that moves a vertex before the last step does not see the last
step (`restricts_st`). So a word in the generators of a segment that starts at the base vertex acts
in the same way wherever the segment stands. All statements hold over any commutative ring.
-/

namespace QOU.PathTower

open Finset

universe u v
variable {K : Type v} [CommRing K] {V : Type u} [Fintype V] [DecidableEq V] {D : Data K V}

/-- A path from the base vertex to itself, followed by a second path. -/
def app {n : ℕ} (p : P D n D.base) : ∀ {s : ℕ} {c : V}, P D s c → P D (n + s) c
  | 0, _, u => u.2.symm ▸ p
  | _ + 1, _, u => st D u.1.2 (app p u.2)

theorem app_st {n s : ℕ} (p : P D n D.base) {a c : V} (h : D.A a c) (u : P D s a) :
    app p (st D h u) = st D h (app p u) := rfl

theorem app_injective {n : ℕ} (p : P D n D.base) :
    ∀ (s : ℕ) (c : V), Function.Injective (app p : P D s c → P D (n + s) c)
  | 0, _ => fun u v _ => Subtype.ext rfl
  | s + 1, c => fun u v h => by
    induction u using P.cases with | _ a k u =>
    induction v using P.cases with | _ b k' v =>
    rw [app_st, app_st] at h
    by_cases hab : a = b
    · subst hab
      rw [st_inj] at h
      rw [app_injective p s a h]
    · exact absurd h (st_ne k k' hab _ _)

/-- The first part of a concatenation is determined by the whole path. -/
theorem app_left_injective {n : ℕ} {p p' : P D n D.base} :
    ∀ {s : ℕ} {c : V} {u u' : P D s c}, app p u = app p' u' → p = p'
  | 0, c, u, u', h => by
    obtain ⟨u, rfl⟩ := u
    exact h
  | s + 1, c, u, u', h => by
    induction u using P.cases with | _ a k u =>
    induction u' using P.cases with | _ b k' v =>
    rw [app_st, app_st] at h
    by_cases hab : a = b
    · subst hab
      exact app_left_injective (st_inj.1 h)
    · exact absurd h (st_ne k k' hab _ _)

/-- The operator `f` acts on the paths `Φ u` as the operator `g` acts on the paths `u`. -/
def Restricts {n s : ℕ} {c d : V} (Φ : P D s c → P D n d) (f : Alg D n) (g : Alg D s) : Prop :=
  ∀ (v : P D n d → K) (u : P D s c), f d v (Φ u) = g c (fun u => v (Φ u)) u

theorem Restricts.comp {n s t : ℕ} {c d e : V} {Φ : P D s c → P D n d} {Ψ : P D n d → P D t e}
    {f : Alg D n} {g : Alg D s} {h : Alg D t} (h1 : Restricts Ψ h f) (h2 : Restricts Φ f g) :
    Restricts (fun u => Ψ (Φ u)) h g := fun v u => by
  rw [h1 v (Φ u), h2]

theorem Restricts.one {n s : ℕ} {c d : V} (Φ : P D s c → P D n d) : Restricts Φ 1 1 :=
  fun _ _ => rfl

theorem Restricts.mul {n s : ℕ} {c d : V} {Φ : P D s c → P D n d} {f f' : Alg D n} {g g' : Alg D s}
    (h : Restricts Φ f g) (h' : Restricts Φ f' g') : Restricts Φ (f * f') (g * g') := fun v u => by
  show f d (f' d v) (Φ u) = g c (g' c fun u => v (Φ u)) u
  rw [h, show (fun u => f' d v (Φ u)) = g' c fun u => v (Φ u) from funext (h' v)]

theorem Restricts.add {n s : ℕ} {c d : V} {Φ : P D s c → P D n d} {f f' : Alg D n} {g g' : Alg D s}
    (h : Restricts Φ f g) (h' : Restricts Φ f' g') : Restricts Φ (f + f') (g + g') := fun v u =>
  congrArg₂ (· + ·) (h v u) (h' v u)

theorem Restricts.smul {n s : ℕ} {c d : V} {Φ : P D s c → P D n d} {f : Alg D n} {g : Alg D s}
    (h : Restricts Φ f g) (r : K) : Restricts Φ (r • f) (r • g) := fun v u =>
  congrArg (r • ·) (h v u)

/-- The generators of the level below do not see the last step. -/
theorem restricts_st {n : ℕ} {a c : V} (h : D.A a c) (i : Fin n) :
    Restricts (st D h) (gen (D := D) (n + 1) i.castSucc) (gen n i) := fun v u => by
  rw [gen_castSucc, ext_apply]

theorem restricts_last {n s : ℕ} (p : P D n D.base) (c : V) :
    Restricts (app p : P D (s + 2) c → _) (last (D := D) (n + s)) (last s) := fun v u => by
  induction u using P.cases with | _ a h u =>
  induction u using P.cases with | _ b h' u =>
  rw [app_st, app_st]
  by_cases hbc : b = c
  · subst hbc
    exact (last_apply h h' (app p u) v).trans (last_apply h h' u fun u => v (app p u)).symm
  · exact (last_apply_ne hbc h h' (app p u) v).trans (last_apply_ne hbc h h' u fun u => v (app p u)).symm

/-- The generators of the second part of a concatenation do not see the first part. -/
theorem restricts_app {n : ℕ} (p : P D n D.base) : ∀ (s : ℕ) (c : V) (i : Fin s),
    Restricts (app p : P D (s + 1) c → P D (n + (s + 1)) c) (gen (D := D) (n + s) (Fin.natAdd n i))
      (gen s i)
  | s + 1, c, i => by
    induction i using Fin.lastCases with
    | last =>
      rw [gen_last]
      have : Fin.natAdd n (Fin.last s) = Fin.last (n + s) := rfl
      rw [this]
      exact (gen_last (D := D) (n + s)).symm ▸ restricts_last p c
    | cast i =>
      intro v u
      induction u using P.cases with | _ a h u =>
      rw [app_st, gen_castSucc, ext_apply]
      have : Fin.natAdd n i.castSucc = (Fin.natAdd n i).castSucc := rfl
      rw [this]
      exact (congrFun (congrArg (fun f : Alg D (n + s + 1 + 1) => f c v)
        (gen_castSucc (D := D) (n + s) (Fin.natAdd n i))) _).trans
          ((ext_apply _ h v (app p u)).trans (restricts_app p s a i _ u))

end QOU.PathTower
