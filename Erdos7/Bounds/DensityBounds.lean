/-!
# Density Bounds for Covering Systems

This file contains bounds on the covering density and related quantities.
-/

import Erdos7.Defs

/-- Every covering system has density at least 1. -/
theorem covering_density_lower_bound {S : CoveringSystem} :
  ∑ m in S.moduli, (1 : ℝ)/m ≥ 1 := by
  sorry

/-- Upper bound on density for systems with constrained moduli. -/
theorem density_upper_bound_antichain {S : OddCoveringSystem} {A : Finset ℕ}
  (antichain : A ⊆ S.moduli ∧ IsAntichain A) :
  ∑ m in A, (1 : ℝ)/m ≤ 2 := by
  sorry