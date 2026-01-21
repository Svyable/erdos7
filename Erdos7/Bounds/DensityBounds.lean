/-!
# Density Bounds for Covering Systems

This file contains bounds on the covering density and related quantities.
-/

import Erdos7.Defs
import Mathlib.Data.Real.Basic

/-- The density of a covering system is the sum of reciprocals of moduli. -/
def CoveringSystem.density (S : CoveringSystem) : ℝ :=
  ∑ m in S.moduli, (1 : ℝ)/m

/-- Every covering system has density at least 1. -/
theorem covering_density_lower_bound (S : CoveringSystem) :
  S.density ≥ 1 := by
  sorry

/-- Upper bound on density for antichains with constrained size. -/
theorem density_upper_bound_antichain {A : Finset ℕ}
  (antichain : IsAntichain A) (size_bound : A.card ≤ 42) :
  ∑ m in A, (1 : ℝ)/m ≤ 2 := by
  sorry