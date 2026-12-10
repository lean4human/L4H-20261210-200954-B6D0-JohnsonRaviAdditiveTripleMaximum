import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Bounds.Basic

/-- The ordered triples in \(A \times B \times B\) with \(a + b = b'\). -/
def johnsonRaviOrderedTripleCount {n : ℕ}
    (A B : Finset (Fin n → ZMod 3)) : ℕ :=
  ((A.product (B.product B)).filter fun p => p.1 + p.2.1 = p.2.2).card

/-- Johnson–Ravi, arXiv:2611.37848v1, Problem 7.1 in its full parameter range. -/
def wishpool_target_prop : Prop :=
  ∀ n s t k : ℕ,
    let N : ℕ := 3 ^ n
    let h : ℕ := 3 ^ k
    let r : ℕ := t % h
    let c : ℤ := max 0 (max ((r : ℤ) - ((h / 3 : ℕ) : ℤ))
      (2 * (r : ℤ) - (h : ℤ)))
    1 ≤ n → 4 ≤ s → s < N / 3 → 0 < t → t < N →
      3 ^ (k - 1) < s → s ≤ h → 0 < r →
      IsGreatest
        {z : ℤ | ∃ A B : Finset (Fin n → ZMod 3),
          A.card = s ∧ B.card = t ∧ (johnsonRaviOrderedTripleCount A B : ℤ) = z}
        ((s : ℤ) * ((t : ℤ) - (r : ℤ)) + (r : ℤ) ^ 2 -
          ((h : ℤ) - (s : ℤ)) * c)
