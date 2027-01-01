The idea is that $2\bar\partial^*\bar\partial$ and $\nabla^*\nabla$ have the same second-order part and differ only in the order of $\nabla'$ and $\nabla''$. The difference is a commutator, and the commutator of a connection is multiplication by its curvature.

*The commutator.* For any connection $(a, b)$ the terms with second derivatives of $s$ cancel, because $\partial$ and $\bar\partial$ commute, and so do the terms with first derivatives. What remains is
$$
  \nabla'\nabla'' s - \nabla''\nabla' s = (\partial b - \bar\partial a)\, s .
$$

*Item 1, on $E$.* Here $\nabla'' = \bar\partial$ and $\bar\partial^* = -2\rho^{-1}\nabla'$, so $2\bar\partial^*\bar\partial s = -4\rho^{-1}\nabla'\nabla'' s$. Writing $2\nabla'\nabla'' = (\nabla'\nabla'' + \nabla''\nabla') + [\nabla', \nabla'']$ gives
$$
  2\,\bar\partial^*\bar\partial s = \nabla^*\nabla s - 2\rho^{-1}(-\bar\partial\,\partial\log h)\, s = \nabla^*\nabla s - \Theta_E\, s .
$$

*Item 1, on $E \otimes \bar K$.* Now $\nabla'' t = \bar\partial t - (\bar\partial\log\rho)\,t = \rho\,\bar\partial(\rho^{-1} t)$, and $\nabla' t = \partial t + (\partial\log h)\,t$ as before. So $2\,\bar\partial\bar\partial^* t = -4\,\bar\partial(\rho^{-1}\nabla' t) = -4\rho^{-1}\nabla''\nabla' t$. The order is the opposite one, so the commutator enters with the other sign:
$$
  2\,\bar\partial\bar\partial^* t = \nabla^*\nabla t + 2\rho^{-1}(-\partial\,\bar\partial\log\rho - \bar\partial\,\partial\log h)\,t .
$$
Since $\partial\,\bar\partial\log\rho = \bar\partial\,\partial\log\rho$, the last factor is $\kappa + \Theta_E$. The operator $\bar\partial + \bar\partial^*$ exchanges the two summands, so its square is $\bar\partial^*\bar\partial$ on the first and $\bar\partial\bar\partial^*$ on the second.

*Items 2 and 3.* The logarithmic derivative turns products into sums, so $\Theta$ is additive. The frame $dz^n$ of $K^n$ has squared length $\rho^{-n}$ up to a constant factor, which $\partial$ does not see, and $\partial\log\rho^{-n} = -n\,\partial\log\rho$ gives $\Theta_{K^n} = -n\kappa$. Item 2 follows by inserting $\Theta_E = -n\kappa + \Theta_L$ in item 1. For item 3, $\Theta_{\det} = 2\Theta_E - (-\kappa)$ by additivity, so $\kappa - \Theta_{\det} = -2\Theta_E$ and $\kappa + \Theta_{\det} = 2(\kappa + \Theta_E)$. If $E^2 = K$ then $2\Theta_E = -\kappa$, so $\Theta_{\det} = 0$.

*Item 4.* The two inner products are $2 h\,(\bar\partial s)\,\bar t$ and $\rho h\, s\,\overline{\bar\partial^* t} = -2 s\,\bigl(h\,\bar\partial\bar t + (\bar\partial h)\,\bar t\bigr) = -2 s\,\bar\partial(h\bar t)$, because $h$ and $\rho$ are fixed by the involution. Their difference is $\bar\partial(2 h s \bar t)$ by the product rule. For $\nabla^*\nabla$ let $H$ be the squared length of the frame, $h$ or $2h\rho^{-1}$. In both cases the connection preserves the metric, $\partial H = (a + \bar b) H$. Hence $\partial(H f\bar g) = H\,(\nabla' f)\,\bar g + H f\,\overline{\nabla'' g}$, and the same with the two derivatives exchanged. Apply this to $f = \nabla'' s$ and to $f = \nabla' s$, with $g = s'$, and add:
$$
  \rho H\,(\nabla^*\nabla s)\,\bar s' - 2H\bigl(\nabla' s\,\overline{\nabla' s'} + \nabla'' s\,\overline{\nabla'' s'}\bigr)
  = -\partial\bigl(2H\,\nabla'' s\,\bar s'\bigr) - \bar\partial\bigl(2H\,\nabla' s\,\bar s'\bigr) .
$$

*Item 5.* With $\rho = y^{-2}$, $\partial\log\rho = -2y^{-1}\partial y$. As $\bar\partial\partial y = 0$, its $\bar\partial$-derivative is $2y^{-2}\,\partial y\,\bar\partial y$, and $-2\rho^{-1} = -2y^2$ turns this into $-4\,\partial y\,\bar\partial y$. $\square$
