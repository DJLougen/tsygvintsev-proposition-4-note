/-- The algebraic step in Proposition 4: an additive map with `(S - I)^2 = 0`
cannot exchange distinct vectors in an additive group without 2-torsion.
Only the square-zero identity at `w` is needed. -/
theorem eq_of_unipotent_swap {V : Type u} [Lean.Grind.IntModule V]
    (noTwoTorsion : ∀ x : V, x + x = 0 → x = 0)
    (S : V → V) (map_sub : ∀ x y, S (x - y) = S x - S y)
    (w u : V) (squareZero : S (S w - w) - (S w - w) = 0)
    (swap_w : S w = u) (swap_u : S u = w) : w = u := by
  have twice : (w - u) + (w - u) = 0 := by
    rw [swap_w, map_sub, swap_u, swap_w] at squareZero
    grind
  calc
    w = (w - u) + u := by grind
    _ = 0 + u := by rw [noTwoTorsion (w - u) twice]
    _ = u := Lean.Grind.AddCommMonoid.zero_add u

#print axioms eq_of_unipotent_swap
