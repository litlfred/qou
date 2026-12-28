import MathlibExt.LinkHolonomy
import MathlibExt.LocalWeightRatio

set_option autoImplicit false

/-!
# A holonomy as a function of one of its links

If the word `w` uses the link `l` exactly once, then multiplying that link by `g` turns the holonomy
into `X g Y` or `X g⁻¹ Y`, where `X` and `Y` do not depend on `g` (`hol_upd`).
-/

namespace PeelingAreaBound

open LocalWeightRatio

variable {E G : Type*} [DecidableEq E] [Group G]

theorem hol_upd {l : E} (U : E → G) {w : List (E × Bool)} (hw : (w.map Prod.fst).Nodup)
    (hl : l ∈ w.map Prod.fst) :
    ∃ X Y : G, (∀ g, hol w (upd l g U) = X * g * Y) ∨ ∀ g, hol w (upd l g U) = X * g⁻¹ * Y := by
  have cons : ∀ (s : E × Bool) (w : List (E × Bool)) (W : E → G),
      hol (s :: w) W = (if s.2 then W s.1 else (W s.1)⁻¹) * hol w W := fun s w W => by
    rw [hol, List.map_cons, List.prod_cons]; rfl
  induction w with
  | nil => simp at hl
  | cons s w ih =>
    rw [List.map_cons, List.nodup_cons] at hw
    by_cases hs : s.1 = l
    · have hc : ∀ g, hol w (upd l g U) = hol w U := fun g => by
        unfold hol
        congr 1
        refine List.map_congr_left fun x hx => ?_
        have hx' : x.1 ≠ l := fun e => hw.1 (by rw [hs, ← e]; exact List.mem_map_of_mem hx)
        rw [upd_ne hx']
      have hu : ∀ g, upd l g U s.1 = g * U l := fun g => by rw [hs, upd, if_pos rfl]
      cases hb : s.2
      · refine ⟨(U l)⁻¹, hol w U, Or.inr fun g => ?_⟩
        rw [cons, hc, hu, hb]; simp
      · refine ⟨1, U l * hol w U, Or.inl fun g => ?_⟩
        rw [cons, hc, hu, hb]; simp [mul_assoc]
    · have hl' : l ∈ w.map Prod.fst := by
        rw [List.map_cons, List.mem_cons] at hl
        exact hl.resolve_left fun e => hs e.symm
      obtain ⟨X, Y, h⟩ := ih hw.2 hl'
      refine ⟨(if s.2 then U s.1 else (U s.1)⁻¹) * X, Y, h.imp (fun h g => ?_) fun h g => ?_⟩ <;>
        rw [cons, h, upd_ne hs] <;> simp only [mul_assoc]

end PeelingAreaBound
