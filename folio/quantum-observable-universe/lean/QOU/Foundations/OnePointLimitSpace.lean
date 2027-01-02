/-!
# A one-point limit space makes "there is a space and maps such that … converges" empty

Suppose a statement asks for a space and maps from the partitions of `n` such
that the images of the `q`-Plancherel measures converge, with the space and the
maps left free. Take the one-point space. Every map into it is the constant map,
so whatever is transported along the maps is a constant sequence, and a constant
sequence converges in every topology. The two facts below are the whole content;
no measure theory is needed for them and none is imported. So the limit shape has
content only once the space and the maps are fixed, as they are in
`thm:q-plancherel-asymptotic-skeleton`: real sequences, and the rescaled rows or
columns.
-/

namespace QOU.Foundations.OnePointLimitSpace

/-- Any two maps into the one-point space take the same value everywhere. -/
theorem map_unit_eq {α β : Type} (f : α → Unit) (g : β → Unit) (a : α) (b : β) :
    f a = g b := rfl

/-- Every sequence in the one-point space is constant. -/
theorem seq_unit_const (x : Nat → Unit) (m n : Nat) : x m = x n := rfl

end QOU.Foundations.OnePointLimitSpace
