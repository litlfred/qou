*Part 1* (`even_power_departure`, `higgs_leg_departure`, `leg_departure`). Induction on $k$: $(x^2)^{k+1} = (1 + h(kx + hc))(1 + hx)$ and $x^2 = 1 + hx$ again puts the $h^2$ terms into the new $c$.

*Part 2* (`three_leg_connected_leading`, `leading_scalar_mul`). Expand the product; every term other than $h^3a_1a_2a_3$ has at least four factors of $h$, and $h$ is central.

*Part 3* (`chain_order`, `chain_order_range`). Induction on the list using part 1 for each leg.
