import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Finset.Powerset

open scoped BigOperators

/-- Adjacency in the Cartesian product of the m-vertex path and n-vertex cycle. -/
def hardSquareAdj (m n : ℕ) (u v : Fin m × Fin n) : Prop :=
  (u.2 = v.2 ∧
    (u.1.val + 1 = v.1.val ∨ v.1.val + 1 = u.1.val)) ∨
  (u.1 = v.1 ∧
    ((u.2.val + 1) % n = v.2.val ∨ (v.2.val + 1) % n = u.2.val))

/-- The alternating sum over independent vertex sets, including the empty set. -/
noncomputable def hardSquareIndex (m n : ℕ) : ℤ := by
  classical
  exact ∑ S ∈ (Finset.univ : Finset (Fin m × Fin n)).powerset.filter
      (fun S => ∀ u ∈ S, ∀ v ∈ S, ¬ hardSquareAdj m n u v),
    (-1 : ℤ) ^ S.card

/-- The ordinary generating series of the Witten indices by path length. -/
noncomputable def hardSquareSeries (n : ℕ) : PowerSeries ℂ :=
  PowerSeries.mk fun m => (hardSquareIndex m n : ℂ)

/-- Conjecture 1.5, second bullet, using the multiplicity bound consistent with Table 2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∃ P Q : Polynomial ℂ,
      Q.coeff 0 = 1 ∧ IsCoprime P Q ∧
      Q.toPowerSeries * hardSquareSeries (4 * n) = P.toPowerSeries ∧
      ∀ z : ℂ, Polynomial.rootMultiplicity z Q ≤ 2
