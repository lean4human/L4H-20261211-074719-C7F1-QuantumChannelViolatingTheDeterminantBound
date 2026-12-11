import Mathlib

def wishpool_target_prop : Prop :=
  ∃ d : ℕ, 0 < d ∧
    let Superoperator := Matrix (Fin d × Fin d) (Fin d × Fin d) ℂ
    let IsChannel : Superoperator → Prop := fun A =>
      ∃ (r : ℕ) (K : Fin r → Matrix (Fin d) (Fin d) ℂ),
        Finset.sum Finset.univ (fun j => (K j).conjTranspose * K j) = 1 ∧
        ∀ a b c e : Fin d,
          A (a, b) (c, e) = Finset.sum Finset.univ (fun j => K j a c * star (K j b e))
    let IsSemigroupFactor : Superoperator → Prop := fun A =>
      ∃ F : ℝ → Superoperator,
        F 0 = 1 ∧ F 1 = A ∧
        (∀ t : ℝ, 0 ≤ t → IsChannel (F t)) ∧
        (∀ t u : ℝ, 0 ≤ t → 0 ≤ u → F (t + u) = F t * F u) ∧
        (∀ i j, ContinuousOn (fun t : ℝ => F t i j) (Set.Ici (0 : ℝ)))
    let IsInfinitesimallyDivisible : Superoperator → Prop := fun A =>
      ∀ ε : ℝ, 0 < ε →
        ∃ factors : List Superoperator,
          (∀ B ∈ factors, IsSemigroupFactor B) ∧
          ∀ i j, ‖factors.prod i j - A i j‖ < ε
    let provedCutoff : ℕ := Nat.floor (2 * (d : ℝ) - 2 * Real.sqrt (2 * (d : ℝ)) + 1)
    let proposedCutoff : ℕ := 2 * d - 2
    ∃ (T : Superoperator) (s : Fin (d * d) → ℝ),
      IsChannel T ∧ ¬ IsInfinitesimallyDivisible T ∧
      (∀ i, 0 ≤ s i) ∧ Monotone s ∧
      Matrix.charpoly (T.conjTranspose * T) =
        Finset.prod Finset.univ (fun i : Fin (d * d) => Polynomial.X - Polynomial.C ((s i : ℂ) ^ 2)) ∧
      let SmallestProduct : ℕ → ℝ := fun k =>
        Finset.prod (Finset.univ.filter (fun i : Fin (d * d) => i.val < k)) s
      (SmallestProduct provedCutoff < (T.det).re ∨
        SmallestProduct proposedCutoff < (T.det).re)
