Multiply every mass by $16$ and write $4d = 4I(I+1) - Y^2$, so that no denominator appears; the scaling is uniform
and cancels from every combination. Each state's $(4d, Y)$ is read off its isospin and hypercharge: $(8, 0)$ for the pion,
$(0, 0)$ for the eta, $(2, \pm1)$ for the kaons, and along the decuplet $4d = 8 + 6Y$.

Parts 1 and 2 are polynomial identities in the coefficients (`gmo_second_order`, `gmo_baryon_second_order`,
`decuplet_second_order`, `decuplet_second_differences_equal`); the $g$ term is odd in $Y$ and cancels in the kaon average
(`gmo_blind_to_Yd`). Part 3 is two integer witnesses, $(e, f, g) = (3, 4, 0)$ and $(3, -4, 4)$
(`gmo_zero_decuplet_nonzero`, `decuplet_zero_gmo_nonzero`). For part 4, $Y \cdot 4d = 2Y$ on every octet state, so
$b \mapsto b + g/2$ removes $g$; on the decuplet $Y \cdot 4d = 8Y + 6Y^2$, so $b \mapsto b + 2g$, $e \mapsto e + 3g/2$
removes it (`meson_octet_g_absorbedR`, `decuplet_g_absorbedR`).

For part 5 the coefficients are written explicitly; the only denominators are powers of $2$. For targets $p, h, k$, which are $16$ times the masses, take $b = c = g = 0$,
$a = h/16$, $f = (p - h)/64$ and $e = (k - h)/16 - (p - h)/256$; these reproduce the pion, eta and both kaons
(`meson_octet_second_order_surjectiveR`). The baryon octet has a fourth independent mass because $N$ and $\Xi$ are not
charge-conjugate, and the odd coefficient $b$ supplies the matching fourth parameter
(`baryon_octet_second_order_surjectiveR`). Surjectivity of each combination follows (`gmo_combination_surjectiveR`,
`gmo_baryon_surjectiveR`).
