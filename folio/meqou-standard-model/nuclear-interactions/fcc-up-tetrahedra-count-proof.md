Write $D = \{(0,0,0), (1,1,0), (1,0,1), (0,1,1)\}$, so $t(v) = v + D$. The twelve differences $s - s'$ of two different elements of $D$ are $\pm(1,1,0)$, $\pm(1,0,1)$, $\pm(0,1,1)$, $\pm(0,1,-1)$, $\pm(1,0,-1)$, $\pm(1,-1,0)$. They are all different.

*(a)* Let $a \ne b$ lie in $t(v)$ and in $t(w)$: $a = v + s = w + r$ and $b = v + s' = w + r'$ with $s, s', r, r' \in D$. Then $s - s' = a - b = r - r' \ne 0$. By the remark on differences $s = r$, so $v = w$. A point $p$ lies in $t(v)$ if and only if $v \in p - D$, and $p - D$ has four elements.

*(b)* If $t(v) \subseteq X$, then $v \in X$. So $v$ takes at most $|X|$ values. Each tetrahedron has four faces of three points. A common face of $t(v)$ and $t(w)$ has at least two points, so $v = w$ by (a). Hence the $4T$ faces are different. $\square$
